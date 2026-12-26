#!/usr/bin/env python3
"""Prepara o iPhoneOS9.3.sdk para gerar binarios que abrem no iOS 6.
Entre o iOS 6 e o 9 a Apple moveu classes (NSURL, NSUserDefaults...) da Foundation para a CoreFoundation. Um binario ligado
com este SDK procuraria a classe na biblioteca errada e o app fecharia ao abrir. Aqui elas saem da lista da CoreFoundation e
vao para dinamicos.txt; o build.sh pede ao linker que o iOS as procure em todas as bibliotecas carregadas. Uso: ajustar_sdk.py SDK"""
import os, re, sys
sdk = sys.argv[1]; f = os.path.join(sdk, "System/Library/Frameworks/CoreFoundation.framework/CoreFoundation.tbd"); lst = os.path.join(sdk, "dinamicos.txt")
if os.path.exists(lst): sys.exit(0)
s = open(f).read(); out = set()
def strip(m):
    names = [x.strip() for x in m.group(2).split(",")]; keep = []
    for n in names:
        if re.fullmatch(r"_NS\w+", n): out.add(n)
        elif n: keep.append(n)
    return m.group(1) + "[ " + ", ".join(keep) + " ]"
s = re.sub(r"(objc-classes:\s*)\[([^\]]*)\]", strip, s)
classes = sorted(out); syms = []
for n in ("_NSDefaultRunLoopMode", "_NSRunLoopCommonModes"):
    s, k = re.subn(r"(?<=[\s,\[])" + n + r"\s*,\s*", "", s); assert k, n; syms.append(n)
open(f, "w").write(s)
open(lst, "w").write("\n".join([f"_OBJC_CLASS_$_{c[1:]}" for c in classes] + [f"_OBJC_METACLASS_$_{c[1:]}" for c in classes] + syms) + "\n")
print(f"{len(classes)} classes marcadas para busca dinamica")
