#!/usr/bin/env bash
set -euo pipefail
W="F:/QODER/work/xyks-port"
APK="$W/base.apk"
CP="C:/Users/gcnff/.m2tool/smali-libs/baksmali-2.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/dexlib2-2.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/util-2.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/jcommander-1.64.jar;C:/Users/gcnff/.m2tool/smali-libs/guava-27.1-android.jar;C:/Users/gcnff/.m2tool/smali-libs/failureaccess-1.0.1.jar;C:/Users/gcnff/.m2tool/smali-libs/jsr305-3.0.2.jar;C:/Users/gcnff/.m2tool/smali-libs/antlr-runtime-3.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/stringtemplate-3.2.1.jar;C:/Users/gcnff/.m2tool/smali-libs/antlr-3.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar"

mkdir -p "$W/dex" "$W/smali-new"
python - "$APK" "$W/dex" <<'PY'
import sys, zipfile, re, os
apk, out = sys.argv[1], sys.argv[2]
z = zipfile.ZipFile(apk)
for n in sorted(x for x in z.namelist() if re.match(r"classes\d*\.dex$", x)):
    open(os.path.join(out, n), "wb").write(z.read(n))
    print("extract", n)
PY

for f in "$W"/dex/*.dex; do
  base=$(basename "$f" .dex)
  echo "=== baksmali $base ==="
  java -cp "$CP" org.jf.baksmali.Main d "$f" -o "$W/smali-new/$base"
done
echo "DONE-ALL"
