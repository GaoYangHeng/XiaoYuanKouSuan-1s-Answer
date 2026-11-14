import os, re

W = r"F:/QODER/XiaoYuanKouSuan-1s-Cheat/work"
dec = os.path.join(W, "decompiled3", "sources")
sm = os.path.join(W, "build", "smali3")


def dec_classes(root):
    s = set()
    for dp, _, fs in os.walk(root):
        for f in fs:
            if not f.endswith(".java"):
                continue
            rel = os.path.relpath(os.path.join(dp, f), root)
            rel = rel[:-5].replace(os.sep, ".").replace("/", ".")
            s.add(rel)
    return s


def smali_classes(root):
    s = set()
    for dp, _, fs in os.walk(root):
        for f in fs:
            if not f.endswith(".smali"):
                continue
            p = os.path.join(dp, f)
            try:
                head = open(p, encoding="utf-8", errors="replace").read(500)
            except Exception:
                continue
            m = re.search(r"^\.class[^\n]*?(L[^;\s]+;)", head, re.M)
            if not m:
                continue
            d = m.group(1)[1:-1].replace("/", ".")
            d = d.split("$")[0]
            s.add(d)
    return s


D = dec_classes(dec)
S = smali_classes(sm)
print("decompiled3 top-level classes:", len(D))
print("smali3 top-level classes:", len(S))
onlyD = sorted(D - S)
onlyS = sorted(S - D)
print("\n只在原始 classes3、不在 v52 工作副本（=当年被删）:", len(onlyD))
for x in onlyD[:100]:
    print("  -", x)
print("\n只在 v52 工作副本、不在原始 classes3（=当年新增）:", len(onlyS))
for x in onlyS[:50]:
    print("  +", x)
