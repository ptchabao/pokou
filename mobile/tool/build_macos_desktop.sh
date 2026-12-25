#!/usr/bin/env bash
# Pokou pour ordinateur — build macOS release, puis Pokou.app et un .dmg
# dans mobile/build-desktop/.
#
#   ./tool/build_macos_desktop.sh            # release (sans démo)
#   ./tool/build_macos_desktop.sh --skip-build   # repaquette le dernier build
#
# Signature : le .app est signé « ad hoc » par Xcode, NON notarisé. Sur un
# autre Mac, Gatekeeper le bloque au premier lancement (clic droit > Ouvrir,
# ou `xattr -dr com.apple.quarantine Pokou.app`). Pour distribuer : signer
# avec un certificat « Developer ID Application » puis `xcrun notarytool`.
set -euo pipefail

cd "$(dirname "$0")/.."
FLUTTER="${FLUTTER:-flutter}"
export PATH="$HOME/development/bin:$PATH"

if [[ "${1:-}" != "--skip-build" ]]; then
  "$FLUTTER" build macos --release
fi

APP="build/macos/Build/Products/Release/Pokou.app"
OUT="build-desktop"
VERSION="$(grep -E '^version:' pubspec.yaml | awk '{print $2}' | cut -d+ -f1)"

rm -rf "$OUT/Pokou.app" "$OUT/dmg"
mkdir -p "$OUT/dmg"
cp -R "$APP" "$OUT/Pokou.app"

# Le .dmg : Pokou.app et un raccourci vers /Applications.
cp -R "$APP" "$OUT/dmg/Pokou.app"
ln -s /Applications "$OUT/dmg/Applications"
DMG="$OUT/Pokou-$VERSION-macos.dmg"
rm -f "$DMG"
hdiutil create -volname "Pokou" -srcfolder "$OUT/dmg" -ov -format UDZO "$DMG" >/dev/null
rm -rf "$OUT/dmg"

echo "✓ $OUT/Pokou.app"
echo "✓ $DMG ($(du -h "$DMG" | cut -f1))"
