#!/bin/bash
set -e
cd "$(dirname "$0")"

# Bắt buộc tắt Jekyll của GitHub Pages để không bị chặn các file không có đuôi (.nojekyll)
touch .nojekyll

echo "[1/3] Quét toàn bộ gói .deb trong ./debs ..."
rm -f Packages Packages.gz Packages.bz2 Packages.xz Packages.zst Release
dpkg-scanpackages -m ./debs > Packages

echo "[2/3] Nén danh mục Packages (gz, bz2, xz, zst)..."
gzip -c9 Packages > Packages.gz
bzip2 -c9 Packages > Packages.bz2
xz -c9 Packages > Packages.xz
zstd -c19 Packages > Packages.zst

echo "[3/3] Sinh file Release chuẩn Sileo kèm MD5Sum & SHA256..."
cat << REL > Release
Origin: FarmSuite Repo
Label: FarmSuite
Suite: stable
Version: 1.0
Codename: ios
Architectures: iphoneos-arm64
Components: main
Description: FarmSuite Rootless Repository
REL

apt-ftparchive release . >> Release
echo "✅ Hoàn tất cập nhật chỉ mục Repo!"
