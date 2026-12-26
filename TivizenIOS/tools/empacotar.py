#!/usr/bin/env python3
"""Gera Tivizen.ipa e Tivizen.deb a partir do .app, sem depender de dpkg nem de zip. Uso: empacotar.py App.app pasta"""
import io, os, plistlib, sys, tarfile, time, zipfile
app, out = sys.argv[1].rstrip("/"), sys.argv[2]
name = os.path.basename(app); info = plistlib.load(open(os.path.join(app, "Info.plist"), "rb"))
files = sorted(os.listdir(app)); exe = info["CFBundleExecutable"]; now = int(time.time())
mode = lambda f: 0o755 if f == exe else 0o644

ipa = os.path.join(out, "Tivizen.ipa")
with zipfile.ZipFile(ipa, "w", zipfile.ZIP_DEFLATED) as z:
    for f in files:
        i = zipfile.ZipInfo(f"Payload/{name}/{f}", time.localtime(now)[:6]); i.external_attr = (0o100000 | mode(f)) << 16; i.compress_type = zipfile.ZIP_DEFLATED
        i.create_system = 3; z.writestr(i, open(os.path.join(app, f), "rb").read())

def tar(items):
    b = io.BytesIO()
    with tarfile.open(fileobj=b, mode="w:gz", format=tarfile.USTAR_FORMAT) as t:
        for path, data, m, uid in items:
            i = tarfile.TarInfo(path); i.mode, i.uid, i.gid, i.mtime = m, uid, uid, now; i.uname = i.gname = "mobile" if uid else "root"
            if data is None: i.type = tarfile.DIRTYPE; t.addfile(i)
            else: i.size = len(data); t.addfile(i, io.BytesIO(data))
    return b.getvalue()
size = sum(os.path.getsize(os.path.join(app, f)) for f in files) // 1024
control = f"""Package: {info['CFBundleIdentifier']}
Name: Tivizen SBTVD Dongle (reconstrucao)
Version: {info['CFBundleShortVersionString']}-{info['CFBundleVersion']}
Architecture: iphoneos-arm
Section: Multimedia
Priority: optional
Installed-Size: {size}
Depends: firmware (>= 6.0)
Maintainer: Projeto Tivizen iBZ-100 <tivizen@localhost>
Description: TV digital 1seg no iPhone com o dongle Tivizen SBTVD iBZ-100.
"""
post = "#!/bin/sh\nchown mobile:mobile /Applications/%s/Info.plist 2>/dev/null\nsu mobile -c uicache 2>/dev/null || uicache 2>/dev/null\nexit 0\n" % name
# Info.plist pertence ao mobile para o proprio app poder registrar o protocolo do dongle quando o descobrir
data = [("./", None, 0o755, 0), ("./Applications/", None, 0o755, 0), (f"./Applications/{name}/", None, 0o755, 0)]
data += [(f"./Applications/{name}/{f}", open(os.path.join(app, f), "rb").read(), mode(f), 501 if f == "Info.plist" else 0) for f in files]
parts = [("debian-binary", b"2.0\n"), ("control.tar.gz", tar([("./", None, 0o755, 0), ("./control", control.encode(), 0o644, 0), ("./postinst", post.encode(), 0o755, 0), ("./postrm", b"#!/bin/sh\nsu mobile -c uicache 2>/dev/null\nexit 0\n", 0o755, 0)])), ("data.tar.gz", tar(data))]
deb = os.path.join(out, "Tivizen.deb")
with open(deb, "wb") as d:
    d.write(b"!<arch>\n")
    for n, b in parts: d.write(f"{n:<16}{now:<12}{0:<6}{0:<6}{'100644':<8}{len(b):<10}`\n".encode() + b + (b"\n" if len(b) & 1 else b""))
for f in (ipa, deb): print(f"{f}: {os.path.getsize(f)//1024} KB")
