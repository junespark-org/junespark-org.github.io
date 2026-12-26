#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
dpkg-scanpackages -m debs /dev/null > Packages
bzip2 -f -k Packages
gzip -f -k Packages
echo "Rebuilt Packages, Packages.bz2, and Packages.gz in $(pwd)"
