#!/bin/bash

# Project 01: ML-KEM-768 Ciphertext Tampering Test

set -euo pipefail
umask 077

cd "$(dirname "$0")"

DATA="lab-data/automated"

echo "Starting ML-KEM-768 Ciphertext Tampering Test"

# Step 1: Copy the original ciphertext
cp "$DATA/ciphertext.bin" "$DATA/tampered-ciphertext.bin"

# Step 2: Modify one bit of the ciphertext
python3 -c "p='$DATA/tampered-ciphertext.bin'; d=bytearray(open(p,'rb').read()); d[0]^=1; open(p,'wb').write(d)"

# Step 3: Decapsulate the modified ciphertext
openssl pkeyutl -decap \
    -inkey "$DATA/private.pem" \
    -in "$DATA/tampered-ciphertext.bin" \
    -secret "$DATA/tampered-secret.bin"

# Step 4: Compare the shared secrets
if cmp -s "$DATA/bob-secret.bin" "$DATA/tampered-secret.bin"; then
    echo "FAIL: Shared secrets unexpectedly match"
    exit 1
else
    echo "PASS: Modified ciphertext produced a different shared secret"
fi

echo "Ciphertext Tampering Test Completed"
