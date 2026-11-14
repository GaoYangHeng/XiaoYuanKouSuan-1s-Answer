#!/usr/bin/env bash
set -euo pipefail
W="F:/QODER/work/xyks-port"
P="$W/port"
SRC_REPO="$W/repo_mod_apk/mod_apk/src/com/fenbi/android/leo/pk"
STUB_REPO="$W/repo_mod_apk/mod_apk/stub"
JDK="F:/QODER/tools/reverse/jdk-21.0.12.1+1/bin"
AJ="C:/tools/Android/Sdk/platforms/android-34/android.jar"
D8="C:/tools/Android/Sdk/build-tools/37.0.0/lib/d8.jar"

rm -rf "$P/src" "$P/stubs" "$P/out/stubs" "$P/out/classes" "$P/out/dex"
mkdir -p "$P/src/com/fenbi/android/leo/pk" "$P/stubs" "$P/out/stubs" "$P/out/classes" "$P/out/dex"

cp "$SRC_REPO"/*.java "$P/src/com/fenbi/android/leo/pk/"
cp -r "$STUB_REPO"/* "$P/stubs/"
mkdir -p "$P/stubs/lr" "$P/stubs/zo"
cat > "$P/stubs/lr/i4.java" <<'EOF'
package lr;

public class i4 {
    public static final i4 a = new i4();

    public byte[] a(byte[] data) { return null; }

    public byte[] c(byte[] data) { return null; }
}
EOF
cat > "$P/stubs/zo/i.java" <<'EOF'
package zo;

public class i {
    public static final i a = new i();

    public okhttp3.OkHttpClient s() { return null; }
}
EOF

python - "$P/src" <<'PY'
import os, sys
root = sys.argv[1]
for dp, _, fs in os.walk(root):
    for fn in fs:
        if not fn.endswith('.java'):
            continue
        p = os.path.join(dp, fn)
        s = open(p, encoding='utf-8').read()
        n = (s.replace('nr.i4', 'lr.i4')
              .replace('ds.i4', 'lr.i4')
              .replace('qp.i', 'zo.i'))
        if n != s:
            open(p, 'w', encoding='utf-8', newline='\n').write(n)
            print('rewrote refs:', p)
PY

echo "[1/3] javac stubs"
STUB_SRC=$(find "$P/stubs" -name "*.java" | tr '\n' ' ')
"$JDK/javac.exe" -nowarn -encoding UTF-8 -source 8 -target 8 -bootclasspath "$AJ" -d "$P/out/stubs" $STUB_SRC

echo "[2/3] javac pk"
PK_SRC=$(find "$P/src" -name "*.java" | tr '\n' ' ')
"$JDK/javac.exe" -nowarn -encoding UTF-8 -source 8 -target 8 -bootclasspath "$AJ" -classpath "$P/out/stubs" -d "$P/out/classes" $PK_SRC

echo "[3/3] d8 -> classes9.dex"
CLS=$(find "$P/out/classes" -name "*.class" | tr '\n' ' ')
"$JDK/java.exe" -cp "$D8" com.android.tools.r8.D8 --min-api 24 --lib "$AJ" --output "$P/out/dex" $CLS
mv "$P/out/dex/classes.dex" "$P/out/classes9.dex"
ls -l "$P/out/classes9.dex"
