# Assurance Case

This is a working assurance case, not a certification package.

## Top Claim

`l3` is being built as a minimal, auditable, Ada-first substrate whose trusted
surface can grow toward high-assurance use without accumulating hidden authority.

## Current Supported Claims

| Claim | Evidence |
| --- | --- |
| The command surface is narrow. | `src/l3_cli.adb`, README command list, smoke tests. |
| Execution fails closed. | `src/l3_cli.adb`, `scripts/l3-smoke.sh`, assurance guard. |
| Names are bounded and path-safe. | `src/l3-names.adb`, self-test, smoke test. |
| User objects are separated from metadata. | `src/l3-state.adb`, smoke list check. |
| Language policy is Ada/SPARK-first. | `docs/assurance/LANGUAGE_POLICY.md`, static guard. |
| Standards are tracked without compliance claims. | `docs/assurance/STANDARDS.md`, assurance guard. |

## Unsupported Claims

`l3` does not currently claim:

- certified high assurance,
- production security-boundary status,
- kernel-level isolation,
- formal proof coverage,
- DoD accreditation,
- Authority to Operate readiness.

## Next Evidence Needed

- SPARK proof lane.
- Backend threat model.
- Capability record format.
- Revocation evidence.
- Dependency/KEV automation.
- Reproducible release evidence.
