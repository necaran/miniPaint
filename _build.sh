#!/bin/sh
set -eux

npm ci
npm run build
find dist -iname '*.br' -exec sh -c 'mv -v $0 ${0%.br}' {} \;
