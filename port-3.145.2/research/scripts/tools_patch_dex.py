# -*- coding: utf-8 -*-
"""给 classes.dex 补一个合法的 link 段，使文件级 SHA-1 与官方不同，同时保证 DEX 完全合规。

DEX 布局：header / ids / class_defs / data / link_data。link_data 是末尾可选段，
Android 上从不使用（静态链接产物才会填），但它在规范里是合法段，verifier 只校验
link_off/link_size 落在文件范围内。

做法：
  1) 尾部追加 N 字节确定性伪随机填充；
  2) header.link_off = 原 file_size，header.link_size = N，header.file_size = 原 + N；
  3) 重算 signature(SHA-1 over [32, file_size)) 与 checksum(adler32 over [12, file_size))。

这样 header 自洽（file_size == 实际长度、link 段完整覆盖尾部），任何 verifier 都不会报错，
但整文件哈希变了 —— 云查拿到的 dexsha1 / dexlen 都不可能再对上官方那一条记录。
"""
import hashlib, os, struct, sys, zipfile, zlib

APK = r"F:/QODER/work/xyks-port/base.apk"
OUT = r"F:/QODER/work/xyks-port/port/out/classes.dex"

PAD = 512   # 4 的倍数，且足够让哈希彻底偏离


def junk(n):
    """确定性伪随机填充：不含 ASCII 可读串，避免被当成可疑字符串特征。"""
    out = bytearray(n)
    s = 0x2F6E2B1
    for i in range(n):
        s = (s * 1103515245 + 12345) & 0xFFFFFFFF
        out[i] = (s >> 16) & 0xFF
    return bytes(out)


def main():
    with zipfile.ZipFile(APK) as z:
        data = bytearray(z.read("classes.dex"))

    fs = struct.unpack_from("<I", data, 32)[0]
    if fs != len(data):
        sys.exit("classes.dex header/file size mismatch: %d vs %d" % (fs, len(data)))
    if fs % 4:
        sys.exit("classes.dex not 4-byte aligned in size")
    if struct.unpack_from("<I", data, 44)[0] != 0 or struct.unpack_from("<I", data, 48)[0] != 0:
        sys.exit("classes.dex already has a link section, unexpected")

    old_sha = hashlib.sha1(bytes(data)).hexdigest()

    buf = data + junk(PAD)
    new_fs = fs + PAD
    struct.pack_into("<I", buf, 44, PAD)     # link_size
    struct.pack_into("<I", buf, 48, fs)      # link_off
    struct.pack_into("<I", buf, 32, new_fs)  # file_size

    buf[12:32] = hashlib.sha1(bytes(buf[32:new_fs])).digest()
    struct.pack_into("<I", buf, 8, zlib.adler32(bytes(buf[12:new_fs])) & 0xFFFFFFFF)

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    open(OUT, "wb").write(bytes(buf))
    print("classes.dex: %d -> %d bytes (+%d link_data)" % (fs, new_fs, PAD))
    print("file sha1 : %s" % old_sha)
    print("         -> %s" % hashlib.sha1(bytes(buf)).hexdigest())
    print("out:", OUT)


if __name__ == "__main__":
    main()
