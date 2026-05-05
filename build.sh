#!/bin/bash
set -e
swift build -c release
mkdir -p bin
cp .build/release/fledge-plugin-fortune bin/fledge-plugin-fortune
echo "Built bin/fledge-plugin-fortune"
