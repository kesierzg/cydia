set -e
cd "$(dirname "$0")"

ORIGIN="kesierzg"
LABEL="kesierzg's repo"
DESCRIPTION="lubie placki"

dpkg-scanpackages -m debs /dev/null > Packages 2>/dev/null
bzip2 -kf Packages
gzip -9kfn Packages
xz -kf Packages 2>/dev/null || true

{
	echo "Origin: $ORIGIN"
	echo "Label: $LABEL"
	echo "Suite: stable"
	echo "Version: 1.0"
	echo "Codename: ios"
	echo "Architectures: iphoneos-arm iphoneos-arm64"
	echo "Components: main"
	echo "Description: $DESCRIPTION"
	for algo in MD5Sum SHA256; do
		echo "$algo:"
		for f in Packages Packages.bz2 Packages.gz Packages.xz; do
			[ -f "$f" ] || continue
			case $algo in
				MD5Sum) sum=$(md5 -q "$f") ;;
				SHA256) sum=$(shasum -a 256 "$f" | cut -d' ' -f1) ;;
			esac
			echo " $sum $(wc -c < "$f" | tr -d ' ') $f"
		done
	done
} > Release

echo "Gotowe: $(grep -c '^Package:' Packages || true) paczek w indeksie."
