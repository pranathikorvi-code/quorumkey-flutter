<div align="center">

# QuorumKey

**Multi-party banking approval workflow with a tamper-evident audit log.**

![Flutter](https://img.shields.io/badge/Flutter-Web-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Audit Chain](https://img.shields.io/badge/Security-Hash--Chained%20Audit%20Log-0F766E?style=for-the-badge)

</div>

---

## Overview

QuorumKey eliminates single-point-of-failure approvals for critical banking operations. Teams raise structured change requests, generate unique room codes for multi-party review, and record every decision inside a cryptographically linked audit chain starting from `genesis`.

## Key Features

| Feature | What It Does |
| :--- | :--- |
| **Multi-Party Approval Rooms** | Create banking change requests, generate room codes, and review live requests in code mode. |
| **Tamper-Evident Audit Log** | Chains every action sequentially with linked hashes from `genesis`. |
| **Strict Access Control** | Always routes to Login on reload and blocks archived accounts from signing back in. |
| **One-Click Demo Presets** | Cycles through realistic banking scenarios while keeping form fields populated after submission. |

## Architecture

```mermaid
flowchart LR
    A[Login] -->|Active Account| B[Dashboard]
    A -.->|Archived Account| X[Access Denied]
    B --> C[New Request]
    C --> D[Room Code]
    D --> E[Live Room / Code Mode]
    E --> F[Hash-Chained Audit Log]
