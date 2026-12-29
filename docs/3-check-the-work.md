# 3. Check the Work

A check tells learners that they did the step, and tells you who is stuck. There are three kinds. Try each one here.

| Check | Runs in | Proves |
|---|---|---|
| **Shell check** | The learner's lab | A file, a pod or an app is in the right state |
| **DQL check** | The learner's tenant | The data arrived in Grail |
| **Question** | The app | The learner understood |

## Check in the shell

A demo app, `todoapp`, runs in your lab with one replica. **First press the check below. It must fail.** Then open the **Terminal** and run:

```bash
kubectl scale deployment todoapp -n todoapp --replicas=2
```

Press the check again.

<!-- LAB_QUESTION
type: shell-verification
question: "Verify that todoapp has two ready replicas"
buttonText: "Check replicas"
command: "checkTodoAppReplicas 2"
expect:
  operator: exit-zero
hint: "Run the command above in the terminal, wait a few seconds, then check again."
explanation: "The check ran a function in your lab, and the function found two ready replicas."
-->

The check calls `checkTodoAppReplicas`, a function in this training's `my_functions.sh`. These are the block's fields:

```yaml
type: shell-verification
question: "Verify that todoapp has two ready replicas"
buttonText: "Check replicas"
command: "checkTodoAppReplicas 2"
expect:
  operator: exit-zero
hint: "Run the command above in the terminal, wait a few seconds, then check again."
```

!!! warning "A check that cannot fail proves nothing"
    Always run your check once **before** the step is done, and see it fail.

A failed check shows what the function printed, and your hint:

![A failed check: the output says one ready replica, expected at least two](img/check-failed.png)

A passed check shows your explanation:

![A passed check: Verified](img/check-passed.png)

## Check in Grail

A DQL check runs a query in the learner's tenant. This one only asks whether Grail answers, so it works in every tenant.

<!-- LAB_QUESTION
type: dql-verification
question: "Verify that Grail answers a query in your tenant"
buttonText: "Ask Grail"
dql: "fetch dt.system.buckets | summarize count = count()"
expect:
  operator: gte
  field: count
  value: 1
hint: "The app could not run the query. Check that you are signed in to the tenant."
explanation: "The query ran in your tenant and returned at least one bucket."
-->

In a real training you check the learner's own data. Write the variable `DT_SESSION_ID` between double curly brackets. The app replaces it with the learner's session id, so people who share a tenant are checked separately. In the app, you see your own id in this query:

```dql
fetch logs, from:now()-15m
| filter endsWith(k8s.cluster.name, "{{DT_SESSION_ID}}")
| limit 1
```

Data needs a minute or two to arrive. Say so in the hint.

## When learners share a tenant

A training that works for one person can fail for thirty in the same tenant. Two rules prevent that:

- **Put the session id in the name of everything a learner creates** in Dynatrace, such as a dashboard. Otherwise learners overwrite each other's work. In shell commands the session id is `$DT_HOSTGROUP`.
- **Limit every DQL check** to the session id and to a short time. Otherwise one learner passes with another learner's data.

To create dashboards or settings for each learner, use [Monaco](https://dynatrace-wwse.github.io/codespaces-framework/dtctl-monaco/). It handles the names for you.

## Ask a question

<!-- LAB_QUESTION
type: multiple-choice
question: "Learners send logs from their cluster to Dynatrace. Which check proves that the logs arrived?"
options:
  - "A shell check that the pod is running"
  - "A DQL check on the logs, limited to the learner's session id"
  - "A question about what a log is"
correct: 1
explanation: "Only a query in Grail shows that the data arrived, and the session id makes sure it is this learner's data."
-->

## Record the solution

A solution lists the commands that complete the step. It is used in four places:

- In a workshop, trainers see it on the step. They can explain it, or press **Run solution** to apply it to their own lab.
- In a workshop, learners see it when the trainer releases solutions. Learners working alone see it when solutions are switched on for the tenant.
- When a learner comes back later and starts a new lab, the solutions of the finished steps run again. The learner continues where they stopped.
- The nightly test uses it to go through the whole training (step 4).

This step has one: it scales `todoapp`. A step where nothing changes says so instead, with *No solution* and a reason.

![What a trainer sees on this step: Show solution and Run solution](img/solution-trainer.png)

<!-- LAB_SOLUTION
reveal: |
  Scale the app to two replicas: `kubectl scale deployment todoapp -n todoapp --replicas=2`
commands:
  - scaleTodoApp 2
verify:
  - checkTodoAppReplicas 2
timeout: 300
-->
