#!/bin/bash

# Project 01: ML-KEM-768 Key Encapsulation Experiment

set -euo pipefail
umask 077

# Move to the directory containing this script
cd "$(dirname "$0")"

# Craete a protected folder for experimental files
mkdir -p lab-data/automated

cd lab-data/automated

echo "Starting ML-KEM-768 Experiment"

# Step 1: Generate private key
openssl genpkey  -algorithm ML-KEM-768 -out private.pem

# Step 2: Extract Public key
openssl pkey -in private.pem -pubout -out public.pem

# Step 3: Bob encapsulates a shared secret
openssl pkeyutl -encap -pubin -inkey public.pem -out ciphertext.bin -secret bob-secret.bin

#Step 4: Alice decapsulates the shared secret
openssl pkeyutl -decap -inkey private.pem -in ciphertext.bin -secret alice-secret.bin

#Step 5: Compare both shared secrets
if cmp -s bob-secret.bin alice-secret.bin; then
echo "SUCCESS: Both shared secrets match"
else
echo "FAILED: Shared secrets do not match"
exit 1
fi

echo "ML-KEM-768 Experiment Completed" 
