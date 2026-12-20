#!/usr/bin/env bash
# genera android/ ios/ ecc. con flutter create, così nel repo resta solo lib/
set -euo pipefail

PIATTAFORME="${1:-android,ios,linux,macos,windows,web}"
APP="tabboz2026"
ORG="it.epnaudio"
NOME="Tabboz 2026"

flutter --version
flutter create --platforms="$PIATTAFORME" --org "$ORG" --project-name "$APP" .
rm -rf test

# Nome visibile dell'app
if [ -f android/app/src/main/AndroidManifest.xml ]; then
  sed -i.bak "s/android:label=\"[^\"]*\"/android:label=\"$NOME\"/" android/app/src/main/AndroidManifest.xml
  rm -f android/app/src/main/AndroidManifest.xml.bak
fi
for plist in ios/Runner/Info.plist; do
  if [ -f "$plist" ]; then
    /usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName $NOME" "$plist" 2>/dev/null || true
  fi
done
if [ -f windows/runner/main.cpp ]; then
  sed -i.bak "s/L\"$APP\"/L\"Tabboz Simulator 2026\"/" windows/runner/main.cpp
  rm -f windows/runner/main.cpp.bak
fi
if [ -f linux/runner/my_application.cc ]; then
  sed -i.bak "s/\"$APP\"/\"Tabboz Simulator 2026\"/g" linux/runner/my_application.cc
  rm -f linux/runner/my_application.cc.bak
fi
if [ -f web/index.html ]; then
  sed -i.bak "s/<title>[^<]*<\/title>/<title>Tabboz Simulator 2026<\/title>/" web/index.html
  rm -f web/index.html.bak
fi

flutter pub get
