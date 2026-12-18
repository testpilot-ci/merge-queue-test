#!/bin/sh
# Fails where a file says so: fail always, fail-in-queue in the merge queue,
# flaky on the event and try it names. slow waits its seconds.
if [ -f fail ]; then echo "fail"; exit 1; fi
if [ -f fail-in-queue ] && [ "$GITHUB_EVENT_NAME" = merge_group ]; then echo "fail in the queue"; exit 1; fi
if [ -f flaky ] && grep -qx "$GITHUB_EVENT_NAME $GITHUB_RUN_ATTEMPT" flaky; then echo "$GITHUB_EVENT_NAME try $GITHUB_RUN_ATTEMPT fails"; exit 1; fi
if [ -f slow ]; then sleep "$(cat slow)"; fi
echo "ok"
