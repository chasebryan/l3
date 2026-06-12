# Security

## Current Security Posture

`l3` is not yet a certified high-assurance system, an Authority to Operate
artifact, or a production security boundary. It is an early substrate intended
to grow under high-assurance engineering constraints.

## Fail-Closed Rule

Any command that would cross from registry management into execution must fail
closed until a backend has:

- a documented threat model,
- an authority record,
- a testable cleanup invariant,
- a language-policy review,
- a standards-baseline review.

The current `exec` command is reserved and intentionally disabled.

## Vulnerability Handling

Once the GitHub repository exists, security reports should use GitHub private
vulnerability reporting if enabled. Until then, do not publish sensitive exploit
details in issues or pull requests.

## Dependency Posture

`l3` should avoid runtime dependencies in the trusted path. A dependency cannot
enter the trusted path unless it has an owner, purpose, update path, license
record, and known-exploited-vulnerability review.

## Cryptography Posture

`l3` should not implement cryptography itself. Cryptographic use must be routed
through a reviewed platform or library boundary and tracked against current NIST
guidance, including post-quantum migration status when relevant.
