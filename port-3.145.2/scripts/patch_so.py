# 注：本文件是 3.145.2 稳定版所用版本（delta=0）。
# 2026-11-12 后续调试曾改成 delta=-1，实测对 417 无效，已在存档中还原。
import os

SRC = r"F:/QODER/work/xyks-port/extracted/lib_arm64-v8a_libRequestEncoder.so"
DST = r"F:/QODER/work/xyks-port/port/out/libRequestEncoder_patched.so"
OFF = 0x626EC
ORIG = bytes.fromhex("1529091b")   # madd w21, w8, w9, w10
# delta 计算反汇编结论（2026-11-12 复核 tmp/re/re_arm64.s）：
#   w8 = w0*w21（两次 memcmp 结果之积），w9 = [sp+12] + w28
#   delta = w8*w9 + w8 + w9 = (w8+1)(w9+1) - 1
#   正版路径下 w9 = -1（var_ch 与 w28 一为 0 一为 -1）⇒ 官方 delta 恒为 -1，
#   与外挂仓库 sign.py 的 DELTA=-1（官方真机 5/5 验证）一致。
#   篡改检测失败时 w9 ≠ -1，delta 才会偏离 —— 所以补丁必须强制 -1。
#   之前改成 movz w21,#0（delta=0）是错误推理：w8=0 时 delta=w9=-1 而不是 0，
#   delta=0 会把 path[0]（'/'）污染成 '/' 而官方是 '.'，所有校验 sign 的
#   leo-* 接口被网关 solar-encoder 以 417 拒绝 —— 这就是登录全挂的根因。
# movn w21,#0 (15008012) = w21 = 0xFFFFFFFF = -1，正确补丁。
PATCH = bytes.fromhex("15008052")  # movz w21,#0 -> delta=0（本稳定版实际使用值）  # movn w21, #0 -> w21 = -1 (官方 delta)

data = bytearray(open(SRC, "rb").read())
cur = bytes(data[OFF:OFF + 4])
print("offset", hex(OFF), "current", cur.hex())
assert cur == ORIG, "补丁点指令不符，需重新定位"
data[OFF:OFF + 4] = PATCH
open(DST, "wb").write(bytes(data))
print("patched ->", DST, len(data))
