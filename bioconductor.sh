#!/bin/bash

set -e
set -o pipefail

export BASE=${TUNASYNC_UPSTREAM_URL:-"https://bioconductor.org"}
export DEST=${TUNASYNC_WORKING_DIR}

exec /usr/local/bin/mirror-sync.sh
