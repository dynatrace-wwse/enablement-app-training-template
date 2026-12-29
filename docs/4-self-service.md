# 4. Self-Service

People train alone, when they want. There is no booking and no trainer. You are using this way right now, unless your trainer invited you to a workshop.

## What the learner does

1. Open the app and choose a training under **Trainings**.
2. Press **Start Environment**. A light lab is ready in about 3 minutes, a heavy one in 15 to 20.
3. Follow the steps and press the checks.
4. See the results under **Progress**.

![A training before the start, with the Start Environment button](img/self-service-start.png)

![Progress: the learner's trainings with status and progress](img/progress.png)

A lab that nobody uses ends after 2 hours, and every lab ends after 12 hours. These are the defaults. **Progress stays when a lab ends.** The learner can start a new lab and continue.

## Make a training work without a trainer

- **Write hints that help.** Nobody is there to ask. Say what to do when a check fails, not only that it failed.
- **Decide about solutions.** Learners working alone do not see them by default. An administrator can turn them on for the whole tenant.
- **Do not depend on one prepared tenant.** A learner may start in any tenant that has the app. An administrator installs it once, from the [registration page](https://autonomous-enablements.whydevslovedynatrace.com/#register).

## Keep it working

Nobody watches a self-service training, so let a machine do it. The **nightly test** starts a lab, runs every solution and every check, and reports what broke. It finds a change in the product before your learners do.

It can only test steps that have a solution and a check. When your training is in the shared catalog, ask WW-SE-COE-Enablement@dynatrace.com to add it to the nightly test.

## When self-service is not available

- The training is `workshop-only` (step 1).
- The tenant is workshop-only. This is the case in tenants that were created for a workshop: people can read the trainings, but only the workshop starts a lab.

<!-- LAB_NO_SOLUTION: reading step, nothing in the environment changes -->
