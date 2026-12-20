# Project 01: ML-KEM-768 Key Encapsulation

## 1. Project Objective

Implement and test post-quantum key establishment using
ML-KEM-768 and OpenSSL.

The objective is to demonstrate practical understanding of:

- Post-quantum public/private key generation
- Key encapsulation and decapsulation
- Shared-secret establishment
- Cryptographic implementation testing
- Basic security assurance controls

## 2. Technical Environment

Operating System: Ubuntu 26.04.1 LTS (WSL 2)
OpenSSL Version: 3.5.5
Algorithm: ML-KEM-768
Automation: Bash Shell Script

## 3. Cryptographic Process

The experiment simulates communication between Alice and Bob.

Step 1: Alice generates an ML-KEM-768 key pair.

Step 2: Alice shares her public key with Bob.

Step 3: Bob uses Alice's public key to encapsulate
a shared secret.

Step 4: Bob sends the ciphertext to Alice.

Step 5: Alice uses her private key to decapsulate
the ciphertext.

Step 6: Both parties compare their shared secrets.

The experiment succeeds when both secrets are identical.

## 4. Implementation

The experiment is automated using:

run-mlkem.sh

Execute using:

    bash run-mlkem.sh

The script performs key generation, encapsulation,
decapsulation and shared-secret verification.

All generated cryptographic material is stored in
the lab-data directory.

## 5. Test Results

Test: ML-KEM-768 Key Establishment

Result: PASS

Observed output:

    Starting ML-KEM-768 Experiment
    SUCCESS: Both shared secrets match
    ML-KEM-768 Experiment Completed

Generated artifacts:

- Private key: 3439 bytes
- Public key: 1686 bytes
- Ciphertext: 1088 bytes
- Shared secret: 32 bytes

The shared secrets generated through encapsulation
and decapsulation were identical.

## 6. Security Assurance Observations

### Observation 1: Private Key Protection

The generated private key has Unix file permissions 600.

This restricts file access to the owner under
standard Unix permission controls.

### Observation 2: Shared Secret Confidentiality

Shared-secret files are stored locally with
restricted file permissions.

### Observation 3: Cryptographic Functionality

The experiment successfully demonstrated
ML-KEM-768 encapsulation and decapsulation.

### Observation 4: Reproducibility

The experiment can be repeated using the
provided Bash script.

## 7. Limitations

This experiment demonstrates functional correctness
of a basic ML-KEM-768 key-establishment workflow.

It does not independently establish:

- Cryptographic implementation security
- Resistance to side-channel attacks
- Secure key storage in production
- Authentication of communicating parties
- Production readiness
- Compliance with all applicable cryptographic standards

The experiment uses a controlled local environment
rather than a production network.

## 8. Future Enhancements

- Negative testing and ciphertext manipulation
- ML-KEM-512 versus ML-KEM-768 versus ML-KEM-1024
- Classical versus post-quantum key establishment
- Hybrid X25519 + ML-KEM-768
- Hybrid TLS 1.3 implementation testing

## 9. Security Notice

All keys, ciphertexts and shared secrets are generated
for laboratory purposes.

The lab-data directory is excluded from Git tracking.

No production cryptographic keys or confidential
organizational information are used.
## 10. Negative Testing: Ciphertext Tampering

### Objective

Evaluate the behaviour of ML-KEM-768 when a ciphertext
is modified before decapsulation.

### Test Procedure

1. Generate a valid ML-KEM-768 ciphertext.
2. Create a copy of the ciphertext.
3. Modify one bit in the copied ciphertext.
4. Decapsulate the modified ciphertext using the original private key.
5. Compare the resulting shared secret with the original shared secret.

### Test Execution

```bash
bash test-ciphertext-tampering.sh
```

### Observed Result

PASS: Modified ciphertext produced a different shared secret.

### Assurance Interpretation

The test demonstrated that modifying one bit of the
ciphertext resulted in a different shared secret.

This behaviour is consistent with ML-KEM's implicit
rejection mechanism.

### Limitations

This test does not independently establish:

- Resistance to all ciphertext manipulation attacks.
- Correctness of the underlying cryptographic implementation.
- Protection against side-channel attacks.
- Security of the complete communication protocol.
