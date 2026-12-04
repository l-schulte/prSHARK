#!/bin/bash
set -euo pipefail

current=$(pwd)
rm -rf /tmp/prSHARK/
mkdir -p /tmp/prSHARK/
cp -R ../prSHARK /tmp/prSHARK/
cp ../setup.py /tmp/prSHARK/
cp ../smartshark_plugin.py /tmp/prSHARK/
cp ../prSHARK.def /tmp/prSHARK/
cp * /tmp/prSHARK/
cd /tmp/prSHARK/

if [ -f "$current/prSHARK_plugin.tar" ]; then
    rm "$current/prSHARK_plugin.tar"
fi
tar -cvf "$current/prSHARK_plugin.tar" --exclude=*.tar --exclude=build_plugin.sh --exclude=*/tests --exclude=*/__pycache__ --exclude=*.pyc *
