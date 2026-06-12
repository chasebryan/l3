# Quality Gates

`l3` treats quality checks as part of the product, not as optional cleanup.

## Required Local Gates

Run before every commit:

```sh
make quality-static
make build
make test
```

`make quality` runs the full local lane.

## Always-Enforced Measures

- Required files and directories exist.
- Ada source uses GPL-2.0-only SPDX headers.
- Trusted-path code stays Ada/SPARK-first unless a waiver exists.
- C and C++ files are blocked by default.
- Generated build artifacts are not tracked.
- Documentation references current assurance paths.
- Security posture avoids certification, accreditation, and compliance claims.
- `exec` remains fail-closed until backend assurance records exist.
- No hardcoded secrets or default credentials enter the repository.
- Smoke tests prove create, put, get, list, destroy, invalid names, duplicate
  creates, and fail-closed execution.

## Optional Stronger Tools

The portable gates run without extra tools. When available, future gates should
also run:

- `gnatprove` for SPARK proof obligations,
- `gnatcheck` for Ada coding-standard checks,
- `gnatpp` for Ada formatting,
- `shellcheck` for shell scripts,
- dependency/KEV checks for any future third-party dependencies.

Missing optional tools must be reported as skipped, not silently ignored.
