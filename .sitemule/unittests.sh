#!/usr/bin/env bash

fileBasename="$4"
relativeFile="$3"
workspaceFolderBasename="$2"
workspaceRoot="$1"

SSH="ssh -Ss -k -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SYSTEM_VAR=$(uname -s)
if ! [ "$SYSTEM_VAR" == "OS400" ]; then
    FOLDER_ROOT="$workspaceRoot" FOLDER_BASE_NAME="$workspaceFolderBasename" "$SCRIPT_DIR/rsync.sh"
fi

echo "Compile..."
$SSH -t MY_IBM_I "PATH=/QOpenSys/pkgs/bin:$PATH; cd ~/projects/'${workspaceFolderBasename}'/unittests/; gmake -f Makefile.unittests compile SRC='${fileBasename}'"