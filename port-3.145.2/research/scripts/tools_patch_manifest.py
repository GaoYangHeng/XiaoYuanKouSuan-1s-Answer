# -*- coding: utf-8 -*-
"""把官方 AndroidManifest.xml 的 versionCode / versionName 改掉。

目的：荣耀云查上报四元组 (pkgname, vc, dexsha1, sigmd5)。签名和包名不变的前提下，
只有让 vc 偏离官方已发布版本，云端才无法把本包匹配成「官方包被二次签名分发」。

改法：
  versionCode 是 AXML 属性里的 int32，直接就地改值，不动任何 chunk 长度；
  versionName 是字符串池引用，改成等长字符串（3.145.2 -> 3.145.3），
  长度前缀不变、池内偏移不变，因此文件大小与所有 offset 全部保持原状。
"""
import os, re, struct, sys, zipfile

APK = r"F:/QODER/work/xyks-port/base.apk"
OUT = r"F:/QODER/work/xyks-port/port/out/AndroidManifest.xml"

NEW_VC = 31450300          # 官方 31450299 (3.145.2) 的邻接构建号
OLD_NAME = b"3.145.2"
NEW_NAME = b"3.145.3"


def read_strings(buf):
    """返回 (字符串列表, 每个字符串正文在 buf 中的绝对偏移列表, 是否 UTF-8 编码)。"""
    strings, strpos = [], []
    sp = 8
    typ, hsz, size = struct.unpack_from("<HHI", buf, sp)
    assert typ == 0x0001
    cnt, styc, flags, sstart, stystart = struct.unpack_from("<IIIII", buf, sp + 8)
    utf8 = bool(flags & 0x100)
    offs = struct.unpack_from("<%dI" % cnt, buf, sp + hsz)
    base = sp + sstart
    for o in offs:
        q = base + o
        if utf8:
            n = buf[q]; q += 1
            if n & 0x80:
                n = ((n & 0x7f) << 8) | buf[q]; q += 1
            n2 = buf[q]; q += 1
            if n2 & 0x80:
                n2 = ((n2 & 0x7f) << 8) | buf[q]; q += 1
            strpos.append(q)
            strings.append(buf[q:q + n].decode("utf-8", "replace"))
        else:
            n = struct.unpack_from("<H", buf, q)[0]; q += 2
            if n & 0x8000:
                n = ((n & 0x7fff) << 16) | struct.unpack_from("<H", buf, q)[0]; q += 2
            strpos.append(q)
            strings.append(buf[q:q + n * 2].decode("utf-16-le", "replace"))
    return strings, strpos, utf8


def find_manifest_attr(buf, want_rid):
    """返回 <manifest> 中指定 resource id 的 typedValue.data 的绝对偏移。"""
    p = 8 + struct.unpack_from("<I", buf, 12)[0]
    strings, _, _ = read_strings(buf)
    sp = 8

    # resource map：把属性名索引映射到 android 资源 id
    resmap = []
    q = 8 + struct.unpack_from("<I", buf, sp + 4)[0]
    while q < len(buf):
        t, h, s = struct.unpack_from("<HHI", buf, q)
        if s == 0:
            break
        if t == 0x0180:
            n = (s - h) // 4
            resmap = list(struct.unpack_from("<%dI" % n, buf, q + h))
            break
        q += s

    while p < len(buf):
        t, h, s = struct.unpack_from("<HHI", buf, p)
        if s == 0:
            break
        if t == 0x0102:
            nameIdx = struct.unpack_from("<I", buf, p + 20)[0]
            if strings[nameIdx] == "manifest":
                attrStart, attrSize, attrCount = struct.unpack_from("<HHH", buf, p + 24)
                a = p + 16 + attrStart
                for i in range(attrCount):
                    anm = struct.unpack_from("<I", buf, a + i * 20 + 4)[0]
                    rid = resmap[anm] if anm < len(resmap) else 0
                    if rid == want_rid:
                        return a + i * 20 + 16   # typedValue.data
                return None
        p += s
    return None


def main():
    with zipfile.ZipFile(APK) as z:
        buf = bytearray(z.read("AndroidManifest.xml"))

    off = find_manifest_attr(buf, 0x0101021b)
    if off is None:
        sys.exit("versionCode attribute not found")
    old_vc = struct.unpack_from("<I", buf, off)[0]
    struct.pack_into("<I", buf, off, NEW_VC)
    print("versionCode: %d -> %d  @%d" % (old_vc, NEW_VC, off))

    off = find_manifest_attr(buf, 0x0101021c)
    if off is None:
        sys.exit("versionName attribute not found")
    idx = struct.unpack_from("<I", buf, off)[0]
    strings, strpos, utf8 = read_strings(buf)
    if strings[idx] != OLD_NAME.decode():
        sys.exit("string[%d] is %r, expected %r" % (idx, strings[idx], OLD_NAME.decode()))
    old_bytes = OLD_NAME if utf8 else OLD_NAME.decode().encode("utf-16-le")
    new_bytes = NEW_NAME if utf8 else NEW_NAME.decode().encode("utf-16-le")
    if len(old_bytes) != len(new_bytes):
        sys.exit("versionName length change not allowed")
    p = strpos[idx]
    if bytes(buf[p:p + len(old_bytes)]) != old_bytes:
        sys.exit("string pool body mismatch at %d" % p)
    buf[p:p + len(new_bytes)] = new_bytes
    print("versionName: %s -> %s  @%d (%s)" % (OLD_NAME.decode(), NEW_NAME.decode(),
                                               p, "utf8" if utf8 else "utf16"))

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    open(OUT, "wb").write(bytes(buf))
    print("out:", OUT, len(buf), "bytes (unchanged size)")


if __name__ == "__main__":
    main()
