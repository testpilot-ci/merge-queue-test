#!/bin/sh
# Fails where the file fail says so, and on the tries that the file flaky names.
if [ -f fail ]; then echo "fail"; exit 1; fi
if [ -f flaky ] && grep -qx "$GITHUB_RUN_ATTEMPT" flaky; then echo "try $GITHUB_RUN_ATTEMPT fails"; exit 1; fi
echo "ok"
