#!/bin/bash

# Move files and directories older than 30 days from this folder to /tmp.
find .                          \
    -maxdepth 1                 \
    \( -type f -or -type d \)   \
    ! -name "."                 \
    ! -name "cleanup.sh"        \
    -ctime +30                  \
    -mtime +30                  \
    -exec sh -c '
        mv -n "$1" /tmp/ && echo "$1 -> /tmp/" || echo "FAILED: $1" >&2
    ' _ {} \;

