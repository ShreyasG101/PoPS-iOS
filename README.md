# PoPS-iOS

iOS client for the **Privacy-Preserving Proof of Personhood** (PoPS) protocol — an open-source system that lets users prove they are a real human to any website without revealing their identity, using e-Passport NFC chips and zero-knowledge proofs.

## Overview

This app handles the on-device components of the PoPS protocol:

- **NFC Passport Reading** — Authenticates with the e-Passport chip via PACE/BAC and reads signed data groups (DG1, DG2, Document Security Object)
- **MRZ Camera Scanning** — Uses the device camera to scan the Machine Readable Zone on the passport data page for BAC key derivation
- **QR Code Scanning** — Reads verification requests from websites (domain + constraints)
- **ZK Proof Generation** — Generates KZG-PLONK proofs on-device proving passport validity, secret derivation, and pseudonym correctness
- **Epoch-Based Credential Caching** — Caches signed passport data locally (encrypted at rest) for the 30-day epoch duration
- **Background Pre-Computation** — Proactively generates proofs for frequently visited sites

## Architecture

```
┌─────────────────────────────────────────────┐
│                   App UI                     │
│  (Enrollment Flow / Verification Flow)       │
├──────────┬──────────┬───────────┬───────────┤
│  NFC     │  Camera  │  Proof    │  Cache    │
│  Reader  │  Scanner │  Engine   │  Manager  │
│          │  (MRZ/QR)│  (PLONK)  │           │
├──────────┴──────────┴───────────┴───────────┤
│              Core Crypto Layer               │
│  (Poseidon hash, RSA verify, PRF, eTLD+1)   │
└─────────────────────────────────────────────┘
```

## Requirements

- iOS 15.0+
- iPhone 7 or later (NFC reading requires hardware support)
- Physical e-Passport with NFC chip

## Project Structure

```
PoPS-iOS/
├── PoPS/
│   ├── App/                  # App entry point, configuration
│   ├── Core/
│   │   ├── NFC/              # Passport NFC reading (PACE/BAC)
│   │   ├── Camera/           # MRZ scanning, QR code scanning
│   │   ├── Crypto/           # Poseidon, RSA, secret derivation, PRF
│   │   ├── Proof/            # ZK-SNARK proof generation (PLONK)
│   │   └── Cache/            # Encrypted epoch-based credential storage
│   ├── Models/               # Passport data, proof, epoch models
│   ├── Services/             # Coordination: enrollment, verification
│   └── UI/                   # SwiftUI views
│       ├── Enrollment/       # Passport tap + MRZ scan flow
│       └── Verification/     # QR scan + proof generation flow
├── PoPS.xcodeproj/
├── PoPS-iOS.xcworkspace/
├── Tests/
│   ├── NFCTests/
│   ├── CameraTests/
│   ├── CryptoTests/
│   └── ProofTests/
└── Resources/
    ├── ICAORoots/            # Trusted ICAO country signing CA keys
    └── PSL/                  # Public Suffix List Merkle tree snapshot
```

## Protocol Summary

1. **Enrollment** (once per 30-day epoch): User scans MRZ with camera → taps passport on phone NFC → app reads signed data groups → caches locally
2. **Verification** (per site): Website shows QR code → app scans QR → derives pseudonym via `Poseidon(secret, eTLD+1)` → generates PLONK proof → sends proof + pseudonym to site

The ZK proof attests to 7 constraints without revealing any private data — see the [design document](docs/design_doc.md) for full details.

## License

MIT
