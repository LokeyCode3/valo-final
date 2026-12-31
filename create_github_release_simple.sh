#!/bin/bash

echo "============================================"
echo "Creating GitHub Release for Valorant Stealth Cheat"
echo "============================================"
echo ""

REPO="LokeyCode3/valo-final"
RELEASE_TAG="v1.0.0"
RELEASE_NAME="Valorant Stealth Cheat v1.0.0"

echo "📦 Release: $RELEASE_NAME"
echo "🏷️  Tag: $RELEASE_TAG"
echo "📁 Repo: $REPO"
echo ""

# Create release with curl
echo "🚀 Creating release..."
curl -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  -d "{\"tag_name\":\"$RELEASE_TAG\",\"name\":\"$RELEASE_NAME\",\"body\":\"$(cat RELEASE_NOTES.md)\",\"draft\":false,\"prerelease\":false}" \
  "https://api.github.com/repos/$REPO/releases"

echo ""
echo "✅ Release created!"
echo ""

# Upload windows.zip
echo "📤 Uploading windows.zip..."
curl -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  -F "filename=windows.zip" \
  -F "file_content=@release/windows.zip" \
  "https://uploads.github.com/repos/$REPO/releases/latest/assets?name=windows.zip"

echo ""
echo "✅ windows.zip uploaded!"
echo ""

# Upload windows-clean.zip
echo "📤 Uploading windows-clean.zip..."
cd release/windows-clean
zip -r -q ../windows-clean.zip .
cd ..
curl -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  -F "filename=windows-clean.zip" \
  -F "file_content=@release/windows-clean.zip" \
  "https://uploads.github.com/repos/$REPO/releases/latest/assets?name=windows-clean.zip"

echo ""
echo "✅ windows-clean.zip uploaded!"
echo ""

echo "============================================"
echo "✅ Release Complete!"
echo "============================================"
echo ""
echo "📖 View release: https://github.com/LokeyCode3/valo-final/releases"
echo ""
