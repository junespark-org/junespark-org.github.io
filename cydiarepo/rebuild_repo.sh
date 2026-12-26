#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
dpkg-scanpackages -m debs /dev/null > Packages
bzip2 -f -k Packages
gzip -f -k Packages

DATE_STR="$(LC_ALL=C date -Ru)"
{
  echo "Origin: JuneSpark Cydia/Sileo Repo"
  echo "Label: JuneSpark Repo"
  echo "Suite: stable"
  echo "Version: 1.0"
  echo "Codename: ios"
  echo "Architectures: iphoneos-arm"
  echo "Components: main"
  echo "Description: iOS 6/10/15 apps and tweaks from JuneSpark (SkeuOrbit, KoitoScrob, RealMusic, Skeufin, SkDialer, LazyMusiCC, JuneFind)"
  echo "Date: $DATE_STR"
  echo "MD5Sum:"
  for f in Packages Packages.bz2 Packages.gz; do
    printf " %s %16d %s\n" "$(md5sum "$f" | awk '{print $1}')" "$(stat -c%s "$f")" "$f"
  done
  echo "SHA1:"
  for f in Packages Packages.bz2 Packages.gz; do
    printf " %s %16d %s\n" "$(sha1sum "$f" | awk '{print $1}')" "$(stat -c%s "$f")" "$f"
  done
  echo "SHA256:"
  for f in Packages Packages.bz2 Packages.gz; do
    printf " %s %16d %s\n" "$(sha256sum "$f" | awk '{print $1}')" "$(stat -c%s "$f")" "$f"
  done
} > Release

echo "Rebuilt Packages, Packages.bz2, Packages.gz, and Release (Sileo/APT2 hashes) in $(pwd)"
