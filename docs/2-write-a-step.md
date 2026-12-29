# 2. Write a Step

You write a training in the **Editor**, inside the app. You can also use VS Code or a Codespace: the repository is the same. See [Working outside the app](https://dynatrace-wwse.github.io/enablement-app-training-template/outside-the-app/).

## Open a training in the editor

1. Open **Editor** in the app's header. If there is no such entry, the editor is off: see *Switch the editor on or off*, below.
2. Press **Sign in to GitHub**. GitHub decides what you may change.
3. Choose a training and create a branch. If you may not write to the repository, fork it. To start a **new** training, fork *How to Create Trainings* and change it.
4. Press **Start environment**. You get the same lab a learner gets.

![The editor: the steps on the left, Markdown and preview in the middle, Insert on the right](img/editor.png)

Registered trainers can also press **Generate a training** and get a first draft written by AI. Read it and run it yourself before you teach it.

!!! tip "Pro tip: connect your own VS Code"
    Press **Ctrl+Alt+Shift+V** (Mac: **Control+Option+Shift+V**) to open your running lab in VS Code on your computer. It works in a self-service lab, in a workshop lab and in the editor, for learners too. Click into the app first. You need the *Remote - Tunnels* extension and a GitHub account, and the lab must be ready. It does not work in a Codespace. The button **Open in VS Code** does the same.

## Switch the editor on or off

The editor is off by default. The switch is per tenant: it changes the editor for **everyone** in that tenant, and in no other tenant.

| | On | Off |
|---|---|---|
| **By address**, anyone in the tenant | Open the app at `/editor?enable=1` | Open the app at `/editor?enable=0` |
| **In Administration**, administrators | Switch on **Training Creator** | Switch off **Training Creator** |

When it is off, the **Editor** entry disappears from the header. Learners can still take trainings.

## Make the copy your own

Do this before the first learner starts:

1. **Rename the repository** on GitHub. Its name identifies the training: progress and workshops are tied to it, so do not rename it later.
2. In the editor, open **Training details**. Set the name, description, difficulty and duration. Learners see them in the catalog.
3. Replace the steps and the lab with yours.

!!! warning "Your edits are only in this browser until you commit"
    Press **Commit** often. Another browser or computer does not see uncommitted work.

## The parts of a step

One page is one step. The order in `mkdocs.yaml` is the order of the steps. A good step has four parts:

| Part | What you write |
|---|---|
| **Tell** | Why this matters, in a few sentences |
| **Do** | One or two actions for the learner |
| **Check** | A check or a question, so that they know it worked |
| **Solve** | The recorded solution |

Checks, questions and solutions are **blocks**: HTML comments in the page. The app turns them into buttons. Use the editor's **Insert** panel, so you do not have to remember the format. All fields are in [Interactive blocks](https://dynatrace-wwse.github.io/enablement-app-training-template/04-interactive-blocks/).

## Build the lab

| File | Runs | Use it to |
|---|---|---|
| `.devcontainer/post-create.sh` | Once, when the lab is built | Start the cluster and deploy the apps |
| `.devcontainer/util/my_functions.sh` | In every shell | Keep your own functions for checks and solutions |

This training's `post-create.sh` is short:

```bash title=".devcontainer/post-create.sh"
source .devcontainer/util/source_framework.sh

setUpTerminal
startK3dCluster
installK9s
deployTodoApp

finalizePostCreation
```

Does your app have a web page? End its function with `registerApp`. The learner then gets a button that opens it, so never write a web address in a step.

Need Dynatrace in the cluster? Add the framework functions for it. The app creates the tokens in the learner's tenant, so nobody pastes one. See [Automate the environment](https://dynatrace-wwse.github.io/enablement-app-training-template/02-automation/).

Try every command in the editor's **Command center** before you put it in a step. It runs there as it will run for the learner.

!!! tip "Deploy only what the lesson needs"
    Every app you add makes each learner's lab slower to start and more expensive.

<!-- LAB_NO_SOLUTION: reading step, nothing in the environment changes -->
