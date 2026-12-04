# Mantra test environment

This repository provides isolated Docker test and build environments. It does not define
Mantra's runtime architecture and does not start application services.

## Requirements

- Docker Engine with Docker Compose v2
- GNU Make

Node.js, npm, Python, and project dependencies are installed inside the test images. No host
language runtime, `node_modules`, `.env` file, or host environment variable is required.

## Checkout layout

Clone the repositories into sibling directories:

```text
mantra/
├── LiveAPI-mock/
├── mantra-docker/
├── mantra-engine/
├── mantra-fe/
├── mantra-remote-script/
└── musical-intent-protocol/
```

The local checkout paths are used as Docker build contexts, so the exact checked-out commits are
tested. JavaScript dependencies are installed with each repository's committed `package-lock.json`;
Python test dependencies are pinned in the relevant requirements files.
The frontend installs its Engine and MIP dependencies at the Git commits in its lockfile, not from
the sibling checkouts. Base image tags and operating-system packages are not pinned to immutable
versions.

## Run the suites

From `mantra-docker/`, build the test images and run the complete supported pipeline:

```sh
make test
```

Run an individual suite:

```sh
make test-protocol
make test-engine
make test-frontend
make test-liveapi-mock
make test-remote-script
```

The commands return non-zero on build or test failure and print test output directly. Docker caches
image layers; rerunning a suite rebuilds only when its inputs change.

## What is tested

| Suite | Checks |
| --- | --- |
| `test-protocol` | MIP typecheck, lint, tests, and build |
| `test-engine` | Engine tests and TypeScript build |
| `test-frontend` | Frontend tests and production build |
| `test-liveapi-mock` | Tests for the offline mock of Ableton's `Live` API |
| `test-remote-script` | Remote Script tests with `LiveAPI-mock` mounted into the test container |

Passing mock tests validates behavior against the mock only. They are not Ableton Live integration
tests. For a real integration check, install the Mantra Remote Script in Ableton Live, enable it
as a control surface, start the frontend, and verify the existing WebSocket connection and command
round-trip in Live. See the frontend component README and the
[LiveAPI-mock limitations](https://github.com/jbflow/LiveAPI-mock/blob/main/README.md).

## Runtime architecture

The frontend imports Mantra Engine as an in-process library. Engine interprets/contextualizes
commands and produces MIP intents; the frontend sends them directly to the Ableton Remote Script
using the existing WebSocket integration. MIP is the typed contract. This test environment adds
no Engine server, protocol service, or new runtime communication boundary.
