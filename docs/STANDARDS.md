# Standards Baseline

Baseline reviewed: 2026-06-12.

This file tracks official guidance that shapes `l3`. It is not a compliance
claim, certification claim, or Authority to Operate package.

## Official Sources

| Source | Current project use |
| --- | --- |
| CISA, FBI, NSA, and partners, Secure by Design, "Shifting the Balance of Cybersecurity Risk", revision date 2023-10-25, https://www.cisa.gov/resources-tools/resources/secure-by-design | Secure-by-design/default principles, ownership of security outcomes, transparency, leadership accountability. |
| CISA and FBI, "Product Security Bad Practices", revision date 2025-01-17, https://www.cisa.gov/resources-tools/resources/product-security-bad-practices | Memory-safe language preference, no default passwords, KEV release gate, modern cryptography, no hardcoded credentials, support-period clarity. |
| CISA, "The Case for Memory Safe Roadmaps", https://www.cisa.gov/sites/default/files/2023-12/The-Case-for-Memory-Safe-Roadmaps-508c.pdf | Language policy and any future C/C++ waiver requirements. |
| CISA Known Exploited Vulnerabilities Catalog, https://www.cisa.gov/known-exploited-vulnerabilities-catalog | Dependency and release blocking input. |
| NIST SP 800-218 SSDF 1.1, https://csrc.nist.gov/pubs/sp/800/218/final | Secure development lifecycle vocabulary and practice mapping. |
| NIST Cybersecurity Framework 2.0, https://www.nist.gov/cyberframework | Governance, identify/protect/detect/respond/recover framing. |
| NIST SP 800-160 Vol. 1 Rev. 1, https://csrc.nist.gov/pubs/sp/800/160/v1/r1/final | Trustworthy secure systems engineering framing. |
| NIST SP 800-53 Rev. 5 update 1, https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final | Control vocabulary for future assurance evidence, especially assurance and supply-chain controls. |
| NIST Post-Quantum Cryptography project, https://csrc.nist.gov/projects/post-quantum-cryptography | Future cryptographic boundary tracking. |

## Project Rules Derived From The Baseline

- New trusted-path code is Ada/SPARK unless a waiver says otherwise.
- New C/C++ product code is blocked by default.
- Existing or future memory-unsafe code requires a memory-safety roadmap.
- No released dependency may contain an exploitable CISA KEV entry without a
  patch, documented non-exploitability finding, or release block.
- No default credentials, hardcoded credentials, or embedded secrets.
- No deprecated cryptography such as TLS 1.0/1.1, MD5, SHA-1, or DES.
- No security claim may be added without a test, source, and status note.

## Refresh Cadence

Re-check this baseline before public release tags, before adding an execution
backend, and whenever CISA/FBI/NSA/NIST publish materially relevant updates.
