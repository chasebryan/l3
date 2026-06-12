# Language Policy

Ada/SPARK first.

`l3` treats language choice as part of the security architecture. The policy is
about the trusted path of this repository; it is not a claim that any government
agency has certified this project.

## Trusted Path

Allowed by default:

- Ada 2022 for initial implementation.
- SPARK-compatible Ada for code that enters the trusted core.

Allowed by documented exception:

- Rust for memory-safe host tools or adapters that remain outside the Ada/SPARK
  core, with `unsafe` forbidden unless a waiver exists.
- C only for tiny ABI or platform bindings where no safer boundary exists.
- Assembly only for platform bring-up boundaries with a written proof or review
  plan.

Allowed for development support only:

- POSIX shell for guards and smoke tests.
- Python only for generated evidence tooling after a waiver is recorded.

## C/C++ Rule

No C or C++ file may enter this repository without a waiver. If a platform
boundary eventually requires C, the C code must be:

- outside the default trusted core,
- smaller than the Ada/SPARK boundary around it,
- compiled with hardening flags,
- covered by tests,
- paired with a memory-safety migration note.

## Waiver Format

Language waivers belong in `docs/assurance/WAIVERS.md` and must include:

- file or module,
- reason,
- trusted-path status,
- reviewer,
- expiration or replacement plan.
