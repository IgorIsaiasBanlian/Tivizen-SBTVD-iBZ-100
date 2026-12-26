#!/usr/bin/env python3
"""Mostra em hexadecimal a conversa gravada pelo app (captura.bin). Uso: ler_captura.py captura.bin [bytes_por_bloco]"""
import struct, sys
d = open(sys.argv[1], "rb").read(); lim = int(sys.argv[2]) if len(sys.argv) > 2 else 64; p = 0; t0 = None
while p + 9 <= len(d):
    way = chr(d[p]); ms, n = struct.unpack_from("<II", d, p + 1); b = d[p + 9:p + 9 + n]; p += 9 + n
    if way not in "RT": sys.exit("arquivo danificado")
    t0 = ms if t0 is None else t0
    print(f"{((ms - t0) & 0xffffffff) / 1000:9.3f}s {'dongle -> app' if way == 'R' else 'app -> dongle'} [{n:5}] {b[:lim].hex(' ')}{' ..' if n > lim else ''}")
