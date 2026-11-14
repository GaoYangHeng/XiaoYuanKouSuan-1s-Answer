"""用 r2 反汇编对比 patched / 原始 arm64 库在 0x626ec 附近的 delta 计算。"""
import subprocess, os

R2 = r"C:/tools/radare2/bin/r2.exe"
W = r"F:/QODER/work/xyks-port"
ORIG = os.path.join(W, "extracted", "lib_arm64-v8a_libRequestEncoder.so")
PATCH = os.path.join(W, "port", "out", "libRequestEncoder_patched.so")


def show(path, label):
    print("=" * 70)
    print(label, path)
    for off in (0x626dc, 0x626e0, 0x626e4, 0x626e8, 0x626ec, 0x626f4, 0x626f8, 0x62774, 0x62778, 0x6277c):
        out = subprocess.run([R2, "-q", "-c", "e bin.relocs.apply=true", "-c", "pd 1 @ %d" % off, "-c", "q", path],
                             capture_output=True, text=True, errors="replace").stdout.strip().splitlines()
        line = next((l for l in out if l.strip().startswith("0x")), "")
        print("  ", line.strip())


show(ORIG, "ORIG")
show(PATCH, "PATCHED")
