# 1. Choose Tenants and Labs

Two choices shape every training you deliver. They are separate:

1. **Tenant:** in which Dynatrace environment do people work?
2. **Lab:** does each learner have their own lab, or does the class share one machine?

## Tenant: shared or separate

You choose this when you book a workshop, under **Learner environments**.

![The booking form: three choices for learner environments, date, seats and duration](img/workshop-environments.png)

| | Who works where | Tenants created |
|---|---|---|
| **No new environment** | Everyone in the tenant where you book, or each learner in their own tenant with the join code | 0 |
| **One environment for the workshop** | Trainers and learners together in one new tenant | 1 |
| **Own environment per learner** | Each learner alone in a new tenant. The trainers get one too | One per seat, plus spares, plus one for the trainers |

**Who creates the tenants?** Orbital does, before the class. It installs the app in them and sends the invitations. The trainer needs the right *May create environments*, which an administrator gives. Without it, the two creating choices are locked.

Choose **one shared tenant** when people should see the same data or the class is small. Choose **separate tenants** when an exercise changes settings or needs admin rights. For a **customer class**, we currently recommend created tenants.

!!! warning "Created tenants are temporary"
    They are deleted 14 days after they were created. Use demo data only, never customer data.

!!! tip "Many learners in one tenant"
    Everyone can see everyone's data there. Each lab reports under the learner's own session id, so a query can show only that learner's data. Step 3 shows how.

## Lab: personal or shared

This is decided by the training, not by the booking.

| | What the learner gets | Good for |
|---|---|---|
| **Personal lab** (the default) | Their own container with a terminal, and usually their own cluster and apps | Almost every training, including this one |
| **Shared infrastructure** | One machine for the whole class, built once. Learners open its apps when the trainer shares them | Large demo systems, one fault that everybody investigates |
| **Shared infrastructure and a personal terminal** | The shared machine, plus a small container each with the command-line tools and no cluster | A shared system that each learner queries alone |

A training has shared infrastructure when its repository contains `.devcontainer/workshop-post-create.sh`. It can then run only as a workshop, in one tenant. The reference page [Shared infrastructure](https://dynatrace-wwse.github.io/enablement-app-training-template/shared-infrastructure/) has the scripts and the settings.

## Limit how a training is delivered

By default a training can be used alone or in a workshop, in any tenant. To limit it, add one file:

```yaml title=".devcontainer/delivery.yaml"
version: 1
availability: workshop-only   # default: self-service
type: same-tenant             # the class works in one tenant
```

Add it only when you need it. Each limit is one more place where the training cannot run.

<!-- LAB_QUESTION
type: multiple-choice
question: "In your training, every learner changes tenant-wide settings. Which choice fits a workshop best?"
options:
  - "One environment for the workshop"
  - "Own environment per learner"
  - "Shared infrastructure"
correct: 1
explanation: "Tenant-wide settings affect everyone in a tenant, so each learner needs their own. Shared infrastructure is about the lab machine, not about the tenant."
-->

<!-- LAB_NO_SOLUTION: reading step, nothing in the environment changes -->
