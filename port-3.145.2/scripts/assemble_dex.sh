#!/usr/bin/env bash
set -euo pipefail
W="F:/QODER/work/xyks-port"
P="$W/port"
CP="C:/Users/gcnff/.m2tool/smali-libs/smali-2.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/dexlib2-2.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/util-2.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/jcommander-1.64.jar;C:/Users/gcnff/.m2tool/smali-libs/guava-27.1-android.jar;C:/Users/gcnff/.m2tool/smali-libs/failureaccess-1.0.1.jar;C:/Users/gcnff/.m2tool/smali-libs/jsr305-3.0.2.jar;C:/Users/gcnff/.m2tool/smali-libs/antlr-runtime-3.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/stringtemplate-3.2.1.jar;C:/Users/gcnff/.m2tool/smali-libs/antlr-3.5.2.jar;C:/Users/gcnff/.m2tool/smali-libs/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar"

for d in classes3 classes6 classes7; do
  echo "=== assemble $d ==="
  java -cp "$CP" org.jf.smali.Main assemble -a 30 "$W/smali-new/$d" -o "$P/out/$d.dex"
  ls -l "$P/out/$d.dex"
done
echo "DONE-ASSEMBLE"
