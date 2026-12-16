#!/bin/bash

LENGTH=${1:-16}

if [ "$LENGTH" -lt 8 ]; then
    echo "Error: Password length must be at least 8 characters."
    exit 1
fi

UPPER="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
LOWER="abcdefghijklmnopqrstuvwxyz"
NUMBERS="0123456789"
SYMBOLS="!@#$%^&*()-_=+[]{}|;:,.<>?"
ALL_CHARS="${UPPER}${LOWER}${NUMBERS}${SYMBOLS}"

PASS=""
PASS+="${UPPER:$((RANDOM % ${#UPPER})):1}"
PASS+="${LOWER:$((RANDOM % ${#LOWER})):1}"
PASS+="${NUMBERS:$((RANDOM % ${#NUMBERS})):1}"
PASS+="${SYMBOLS:$((RANDOM % ${#SYMBOLS})):1}"

REMAINING=$((LENGTH - 4))
PASS+=$(LC_ALL=C tr -dc "$ALL_CHARS" < /dev/urandom | head -c "$REMAINING")

FINAL_PASS=$(echo "$PASS" | fold -w1 | shuf | tr -d '\n')

echo "$FINAL_PASS"
