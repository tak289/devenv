# devenv

This repository contains build scripts for development environments.

## Devcontainers

- [fomaud](devcontainer/fomaud) - C/C++ + Python development, used also as devcontainer.
- [latex](devcontainer/latex) - Tex & LaTeX environment, for creating reports & thesis documents.
- [java](devcontainer/java) - Some Java development environment.

## Images

Published to `ghcr.io/tak289/devenv` and `takker289/devenv` (Docker Hub):

| Tag | Content |
|---|---|
| `fomaud-ubuntu.resolute`, `fomaud-debian.trixie` | fomaud, rolling |
| `latex-ubuntu.resolute`, `latex-debian.trixie` | LaTeX, rolling |
| `openjdk21-ubuntu.resolute`, `openjdk21-debian.trixie` | Java 21, rolling |
| `openjdk25-ubuntu.resolute`, `openjdk25-debian.trixie` | Java 25, rolling |
| `fomaud-ws2026` | fomaud (Ubuntu) for the winter semester 2026, fixed |

- Rolling tags are rebuilt every night and on every push to `main`, and published only if the
  tests in [test](test) pass. Other branches only build and test.
- A semester tag never changes once it is published. To create one for a new semester, run the
  workflow by hand on `main`:

  ```
  gh workflow run devcontainers.yml --ref main -f semester_tag=fomaud-ss2027
  ```

- Build locally: `docker build -f devcontainer/fomaud/Dockerfile devcontainer`
