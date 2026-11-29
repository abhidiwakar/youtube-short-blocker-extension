#!/bin/sh
# Copies the repo-root WebExtension into the Safari extension bundle.
# The root manifest, content scripts, and icons stay the source of truth.
set -eu

REPO="${SRCROOT}/.."
# macOS appex resources live in Contents/Resources. iOS resources live at the appex root.
DEST="${TARGET_BUILD_DIR}/${UNLOCALIZED_RESOURCES_FOLDER_PATH}"

mkdir -p "${DEST}/content" "${DEST}/icons"

cp "${REPO}/manifest.json" "${DEST}/manifest.json"
cp "${REPO}/content/hide-shorts.css" "${REPO}/content/hide-shorts.js" "${DEST}/content/"
cp \
  "${REPO}/icons/icon16.png" \
  "${REPO}/icons/icon32.png" \
  "${REPO}/icons/icon48.png" \
  "${REPO}/icons/icon128.png" \
  "${DEST}/icons/"
