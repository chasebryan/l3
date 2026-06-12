# l3

`l3` is an Ada-first high-assurance system substrate for humans who need small,
auditable execution contexts without ambient authority.

This repository is the successor direction to `l2`, not a copy of it. The first
goal is a minimal command surface that can create, inspect, populate, and destroy
explicit systems. Strong execution backends come later; until then, `l3 exec`
fails closed.

## Status

Early foundation. Not certified, not accredited, and not a security boundary for
production or sensitive work.

## Principles

- Ada/SPARK first for trusted code.
- Tiny public surface.
- No background daemon by default.
- Explicit authority transfer only.
- Total destruction as a design requirement.
- Current official guidance is source-tracked, not claimed as compliance.
- Human usable from a terminal before it grows any other interface.

## Commands

```sh
l3 version
l3 create work
l3 put work note --content 'hello from l3'
l3 get work note
l3 list
l3 list work
l3 destroy work
```

`l3 exec` is reserved and currently refuses to run anything.

## Build And Test

This checkout contains an Ada project file and Alire metadata.

```sh
make quality-static
make build
make test
make quality
```

`make quality-static` runs without an Ada compiler. `make quality` runs the full
local lane and requires an Ada toolchain available through Alire/GNAT.

See [docs/README.md](docs/README.md) and
[docs/assurance/QUALITY_GATES.md](docs/assurance/QUALITY_GATES.md).

## License

`l3` is licensed as `GPL-2.0-only`, matching the Linux kernel's primary license
posture for project code. See [LICENSE](LICENSE).
