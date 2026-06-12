# Architecture

## Shape

`l3` is a terminal-first substrate. A user creates a named system, explicitly
places objects into it, retrieves objects from it, and destroys it.

The public surface is intentionally narrow:

- `create`
- `put`
- `get`
- `list`
- `destroy`
- `exec` reserved, disabled until a backend exists

## Current Backend

The foundation backend is a local filesystem registry under `L3_STATE_DIR`, or
`.l3-state` by default. It is useful for CLI shape, tests, and assurance record
development. It is not an isolation mechanism.

## Future Backend Boundary

An execution backend must be separated from the CLI registry and represented by
a capability record before it can run code. Candidate backend work includes:

- process isolation adapters,
- virtual-machine adapters,
- seL4/Microkit research adapters,
- formally constrained SPARK core services.

## Core Invariants

- Names are bounded and path-safe.
- Objects enter only through `put`.
- Objects leave only through `get`.
- Destroy removes the whole system subtree.
- Execution is unavailable by default.
- No backend receives ambient host authority.
