# Reference — Shared Infrastructure

Some workshops cannot give every learner the full system: it is too large, or everybody investigates the same fault. For those, a training ships **one shared machine for the whole room**, built by its own scripts:

| Script | Runs on | When |
|---|---|---|
| `.devcontainer/workshop-post-create.sh` | the **shared** machine | once, when the trainer's workshop starts |
| `.devcontainer/workshop-post-start.sh` | the shared machine | every start — and after the trainer presses **Refresh tokens** |
| `.devcontainer/post-create.sh` / `post-start.sh` | each **learner seat** (if seats are personal) | as for any hands-on training |

The presence of `workshop-post-create.sh` **is** the declaration of shared infrastructure — Orbital derives it, you never set a flag. And it binds the training: it must declare `workshop-only` **and** `same-tenant` (see [Choose Tenants and Labs](1-tenants-and-labs.md)), or Orbital refuses to start it in shared mode (`400 shared_needs_single_tenancy`).

!!! note "Why this training ships no workshop shell file"
    Shipping one would make this training workshop-only and single-tenant — and it is meant to run in every tenant, self-service. The scripts below are taken from real shared trainings: [test-internal-shared-workshop](https://github.com/dynatrace-wwse/test-internal-shared-workshop) and [Build Your Own Agent](https://github.com/dynatrace-wwse/enablement-build-your-own-agent).

## The shared machine's environment

Orbital runs the workshop scripts **instead of** `post-create.sh` / `post-start.sh` on the shared job, and sets two variables your scripts can read:

- `ORBITAL_SHARED_ROLE=shared`
- `ORBITAL_WORKSHOP_ID=ws_…`

The scripts are a fixed allowlist — Orbital never runs a path taken from a request.

## Shape of the scripts

```bash title=".devcontainer/workshop-post-create.sh"
#!/bin/bash
# Shared box, once. Idempotent: a re-run attaches to what exists.
export SECONDS=0
source .devcontainer/util/source_framework.sh
setUpTerminal
printInfo "ORBITAL_SHARED_ROLE=${ORBITAL_SHARED_ROLE:-unset} ORBITAL_WORKSHOP_ID=${ORBITAL_WORKSHOP_ID:-unset}"
buildSharedBox                       # your function in my_functions.sh: cluster, apps, Dynatrace
checkSharedBoxReady && printInfo "Shared box ready in ${SECONDS}s" || printError "Shared box NOT ready"
finalizePostCreation
```

```bash title=".devcontainer/workshop-post-start.sh"
#!/bin/bash
# Shared box, every start: bring the stopped cluster back.
source .devcontainer/util/source_framework.sh
# Tokens may have been refreshed since the last start: re-read .env so a NEW variable is exported too.
if [[ -f "${ENV_FILE:-}" ]]; then set -a; source "$ENV_FILE"; set +a; fi
dynatraceEvalReadSaveCredentials
buildSharedBox                       # idempotent — attaches to what exists
deployDynatrace                      # re-applies the DynaKube, whose secret carries the token
checkSharedBoxReady
```

Rules that keep a shared box healthy:

- **Idempotent, both scripts.** A restart and a token refresh run `workshop-post-start.sh` on a machine that already has everything.
- **Re-apply what carries a token.** After *Refresh tokens*, anything that read the old token (the DynaKube secret, an app's config) must be re-applied, or it keeps sending with a dead token.
- **The script's exit status is the readiness check's.** End with the check, so a failed refresh is recorded as failed.

## What the trainer controls

The trainer sees the shared machine in the app's **Shared Workspace** tab — build log, terminal, registered apps — and decides what learners see: **share terminal** and **share apps** are off by default. A learner without sharing gets nothing; with apps shared, they get app links only, never the IDE.

## Settings in `delivery.yaml`

```yaml title=".devcontainer/delivery.yaml"
version: 1                   # required
type: same-tenant            # required with a shared machine
availability: workshop-only  # required with a shared machine
seats:
  personal: false            # true only together with mode: dtctl-only
  mode: full                 # full | dtctl-only
shared:
  instance: m6a.4xlarge      # optional: the shared machine's shape
```

- `personal: true` with `mode: dtctl-only` gives each learner a small container of their own beside the shared machine: the command-line tools, no cluster. A full personal lab beside a shared machine is refused. Example: [Build Your Own Agent](https://github.com/dynatrace-wwse/enablement-build-your-own-agent/blob/main/.devcontainer/delivery.yaml).
- An unknown key or a wrong value makes the whole file invalid, and the shared workshop is refused.
- A machine shape outside the allowed list is refused at booking. It is never replaced silently.
