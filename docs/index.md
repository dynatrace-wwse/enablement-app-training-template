---
description: Build a hands-on Dynatrace training and deliver it. Write a step, check it in the shell and in Grail, then run it as self-service or as a workshop.
tags: [interactive, authoring, orbital, enablement-app]
difficulty: beginner
duration: 45
---

# How to Create Trainings

--8<-- "snippets/disclaimer.md"

This training shows you how to make a hands-on training and how to teach it. It is itself such a training: you read a step, do something in a real lab, and the app checks your work.

## What a training is

A training is a **GitHub repository** with two parts:

| Part | Where | What it does |
|---|---|---|
| The steps | `mkdocs.yaml` and `docs/*.md` | Text, commands, checks, questions and solutions |
| The lab | `.devcontainer/` | Scripts that build the learner's environment |

The **Enablement App** shows the steps inside Dynatrace. **Orbital**, the service behind the app, starts the labs. A lab is a container with its own terminal and, in most trainings, its own small Kubernetes cluster. Learners need only a browser.

## What you will do

| Step | You learn |
|---|---|
| [1. Choose tenants and labs](1-tenants-and-labs.md) | Who works in which tenant, and what is shared |
| [2. Write a step](2-write-a-step.md) | The editor, and the parts of a step |
| [3. Check the work](3-check-the-work.md) | Checks in the shell and in Grail, questions, solutions |
| [4. Self-service](4-self-service.md) | People learn alone, at any time |
| [5. Run a workshop](5-run-a-workshop.md) | Book, invite, start, end |
| [6. Follow and help learners](6-follow-and-help.md) | Progress, raised hands, opening a learner's terminal |
| [7. Test and publish](7-test-and-publish.md) | Prove it works, then ship it |

**Start the environment now.** It takes a few minutes, and you need it in step 3. This lab installs no Dynatrace components: only a small cluster and a demo app.

<!-- LAB_NO_SOLUTION: introduction, nothing in the environment changes -->
