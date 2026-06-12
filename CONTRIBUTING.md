# Contributing

`l3` is authored and contributed to only by `chasebryan`.

External issues, notes, audits, or discussions may inform the work, but commits
and merged pull requests must be authored by `chasebryan`. This keeps the early
assurance chain narrow while the substrate is still forming.

## Commit Identity

Use a local Git author identity for `chasebryan` before committing:

```sh
git config user.name chasebryan
git config user.email chasebryan@users.noreply.github.com
```

If GitHub reports a different verified noreply address for `chasebryan`, use
that address instead.

## Acceptance Gate

Every change should run the portable lane:

```sh
make quality-static
```

When an Ada toolchain is available, also run:

```sh
make build
make test
```

## Scope Gate

New trusted-path code must satisfy
[docs/assurance/LANGUAGE_POLICY.md](docs/assurance/LANGUAGE_POLICY.md).
New security claims must update
[docs/assurance/STANDARDS.md](docs/assurance/STANDARDS.md) and
[SECURITY.md](SECURITY.md).
