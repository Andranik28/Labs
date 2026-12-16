#!/bin/bash

ACTION=$1
FILE=$2

if [ -z "$ACTION" ] || [ -z "$FILE" ]; then
    echo "Usage: ./hashcheck.sh [generate|verify] <filename>"
    exit 1
fi

if [ ! -f "$FILE" ]; then
    echo "Error: File '$FILE' not found."
    exit 1
fi

HASH_FILE="${FILE}.sha256"

case "$ACTION" in
    generate)
        sha256sum "$FILE" > "$HASH_FILE"
        echo "Checksum saved to $HASH_FILE"
        ;;
    verify)
        if [ ! -f "$HASH_FILE" ]; then
            echo "Error: Checksum file '$HASH_FILE' not found."
            exit 1
        fi
        sha256sum -c "$HASH_FILE"
        if [ $? -ne 0 ]; then
            echo "WARNING: File integrity compromised or file modified!"
            exit 1
        fi
        ;;
    *)
        echo "Invalid action. Use 'generate' or 'verify'."
        exit 1
        ;;
esac
