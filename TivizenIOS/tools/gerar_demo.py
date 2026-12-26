#!/usr/bin/env python3
"""Gera Resources/demo.ts: um clipe de teste com a mesma estrutura de um canal 1seg brasileiro
(sem PAT, PMT no PID 0x1FC8, H.264 baseline 320x180, AAC em LATM, NIT/SDT/EIT). Precisa do ffmpeg."""
import os, struct, subprocess, sys, tempfile
SEG, SID, ONID, TSID = 20, 0x0438, 0x0021, 0x0021
FONT = next((f for f in ("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", "/System/Library/Fonts/Helvetica.ttc") if os.path.exists(f)), None)

def crc(b):
    c = 0xFFFFFFFF
    for x in b:
        c ^= x << 24
        for _ in range(8): c = ((c << 1) ^ 0x04C11DB7 if c & 0x80000000 else c << 1) & 0xFFFFFFFF
    return c
def section(tid, ext, body, num=0, last=0):
    d = struct.pack(">HBBB", ext, 0xC1, num, last) + body
    h = struct.pack(">BH", tid, 0xF000 | (len(d) + 4)) + d
    return h + struct.pack(">I", crc(h))
def desc(tag, b): return bytes([tag, len(b)]) + b
def loop(b): return struct.pack(">H", 0xF000 | len(b)) + b
def nit():
    name = "TV Demonstração".encode("latin-1")
    d = desc(0xCD, bytes([5, len(name) << 2 | 1]) + name + bytes([0x0F, 1]) + struct.pack(">H", SID))
    return section(0x40, ONID, loop(desc(0x40, b"Rede Teste")) + loop(struct.pack(">HH", TSID, ONID) + loop(d)))
def sdt():
    n = "TV Demonstração 1seg".encode("latin-1")
    d = desc(0x48, bytes([1, 0, len(n)]) + n)
    return section(0x42, TSID, struct.pack(">HB", ONID, 0xFF) + struct.pack(">HB", SID, 0xE5) + struct.pack(">H", 0x8000 | len(d)) + d)
def eit(num, title, text, hh, mm, dur):
    t, x = title.encode("latin-1"), text.encode("latin-1")
    d = desc(0x4D, b"por" + bytes([len(t)]) + t + bytes([len(x)]) + x)
    ev = struct.pack(">HHBBB", 100 + num, 61400, hh, mm, 0) + bytes([0, dur, 0]) + struct.pack(">H", 0x8000 | len(d)) + d
    return section(0x4E, SID, struct.pack(">HHBB", TSID, ONID, 1, 0x4E) + ev, num, 1)
def packets(pid, sec, cc):
    data, out, first = b"\0" + sec, [], True
    while data:
        c, data = data[:184], data[184:]
        out.append(struct.pack(">BHB", 0x47, (0x4000 if first else 0) | pid, 0x10 | (cc.setdefault(pid, 0) & 15)) + c + b"\xff" * (184 - len(c)))
        cc[pid] += 1; first = False
    return b"".join(out)

def main(out):
    txt = lambda s, y, z: f"drawtext=fontfile={FONT}:text='{s}':x=(w-tw)/2:y={y}:fontsize={z}:fontcolor=white:box=1:boxcolor=black@0.65:boxborderw=5" if FONT else "null"
    vf = ",".join([txt("MODO DEMONSTRAÇÃO", 44, 22), txt("dongle simulado", 80, 14), txt("%{eif\\:t\\:d\\:2} s", 112, 20),
                   "drawbox=x='mod(t*64,320)':y=165:w=14:h=8:color=white:t=fill", "format=yuv420p"])
    with tempfile.TemporaryDirectory() as tmp:
        raw = os.path.join(tmp, "a.ts")
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "lavfi", "-i", "smptebars=size=320x180:rate=30", "-f", "lavfi",
            "-i", "aevalsrc='0.12*sin(880*PI*t)*lt(mod(t,1),0.12)|0.12*sin(880*PI*t)*lt(mod(t,1),0.12)':s=48000", "-t", str(SEG), "-vf", vf,
            "-c:v", "libx264", "-preset", "veryslow", "-profile:v", "baseline", "-level", "1.3", "-g", "30", "-keyint_min", "30", "-sc_threshold", "0",
            "-b:v", "200k", "-maxrate", "240k", "-bufsize", "160k", "-c:a", "aac", "-b:a", "40k", "-mpegts_flags", "latm", "-f", "mpegts",
            "-mpegts_service_id", str(SID), "-mpegts_pmt_start_pid", "0x1fc8", "-mpegts_start_pid", "0x111", raw], check=True)
        d = open(raw, "rb").read()
    pk = [d[i:i + 188] for i in range(0, len(d), 188)]
    pk = [p for p in pk if ((p[1] & 31) << 8 | p[2]) not in (0, 0x11, 0x1FFF)]
    cc, res, every = {}, [], max(1, len(pk) // SEG)
    for i, p in enumerate(pk):
        if i % every == 0:
            res += [packets(0x10, nit(), cc), packets(0x11, sdt(), cc),
                    packets(0x27, eit(0, "Teste de recepção", "Clipe gerado para testar o app sem o dongle.", 0x20, 0x30, 0x30), cc),
                    packets(0x27, eit(1, "Próximo programa de teste", "Programa seguinte.", 0x21, 0x00, 0x45), cc)]
        res.append(p)
    b = b"".join(res); open(out, "wb").write(b); print(f"{out}: {len(b)} bytes, {SEG} s")
if __name__ == "__main__": main(sys.argv[1] if len(sys.argv) > 1 else "Resources/demo.ts")
