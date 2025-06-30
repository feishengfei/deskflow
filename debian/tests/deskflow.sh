#!/usr/bin/bash

TEST_DIR=$(dirname $(realpath $0))
CHANGELOG_VERSION=$(dpkg-parsechangelog -l$TEST_DIR/../changelog | grep Version | cut -d' ' -f2 | cut -d'+' -f1)
PACKAGE_VERSION=$(deskflow --version | head -n 1 | cut -d' ' -f2)

echo "Testing $0"

if [ "$PACKAGE_VERSION" = "$CHANGELOG_VERSION" ]; then
    echo "Pass"
else
    echo "deskflow: package version and changelog version must be matched"
    exit 1
fi
