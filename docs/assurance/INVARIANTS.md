# Core Invariants

These are the current invariants that must remain true before `l3` can claim
progress toward a true high-assurance substrate.

## Interface Invariants

- The public command surface remains small and explicit.
- `exec` fails closed until an execution backend has an assurance record.
- Inputs that become filesystem names are bounded and path-safe.
- State mutation happens only through named commands.

## State Invariants

- System metadata is separate from user objects.
- System count is bounded by `L3.Max_Systems`.
- Object content is bounded by `L3.Max_Object_Bytes`.
- `destroy` removes the full system subtree.
- Listing a system shows user objects, not internal manifests.

## Assurance Invariants

- Trusted-path implementation is Ada/SPARK-first.
- C/C++ requires a waiver before entering the tree.
- Security claims require a source, test, and status note.
- Standards guidance is source-tracked and non-claiming.
- Contribution authority stays narrowed to `chasebryan`.

## Release Invariants

A release candidate cannot proceed unless:

- `make quality` passes,
- standards baseline has been refreshed,
- waivers are empty or explicitly accepted,
- no generated artifacts are tracked,
- the security posture still says what the system is not.
