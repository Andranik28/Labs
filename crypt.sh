#!/bin/bash

ACTION=$1
FILE=$2

if [ -z "$ACTION" ] || [ -z "$FILE" ]; then
    echo "Usage: ./crypt.sh [encrypt|decrypt] <filename>"
    exit 1
fi

if [ ! -f "$FILE" ]; then
    echo "Error: File '$FILE' not found."
    exit 1
fi

case "$ACTION" in
    encrypt)
        openssl enc -aes-256-cbc -salt -pbkdf2 -in "$FILE" -out "${FILE}.enc"
        if [ $? -eq 0 ]; then
            echo "Encrypted successfully: ${FILE}.enc"
        else
            echo "Encryption failed."
            exit 1
        fi
        ;;
    decrypt)
        OUTPUT="${FILE%.enc}"
        if [ "$OUTPUT" == "$FILE" ]; then
            OUTPUT="${FILE}.dec"
        fi
        openssl enc -aes-256-cbc -d -pbkdf2 -in "$FILE" -out "$OUTPUT"
        if [ $? -eq 0 ]; then
            echo "Decrypted successfully: $OUTPUT"
        else
            echo "Decryption failed. Check your password or file."
            rm -f "$OUTPUT"
            exit 1
        fi
        ;;
    *)
        echo "Invalid action. Use 'encrypt' or 'decrypt'."
        exit 1
        ;;
esac
