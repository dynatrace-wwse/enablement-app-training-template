# 7. Test and Publish

Test in this order. Each level proves more and takes longer.

| In the editor | Runs | Proves |
|---|---|---|
| **Problems** | While you type | The blocks are written correctly |
| **Run solution** | The open step | Its solution works, and its checks then pass |
| **Recreate container** | A new lab, then every solution up to the open step | A learner who comes back later can continue here |
| **Validate in running environment** | Every step, in the lab you have | The steps work together |
| **Validate in a new container** | Every step, in a new lab from your last commit | The training works from the beginning |

The editor shows two **Validate** buttons. The first uses the lab you have, the one with the box uses a new container. Point at a button to see which is which.

Only **Validate in a new container** marks the commit as validated.

![A passed validation: every stage and step passed, questions are not verified](img/editor-validated.png)

## Publish

1. **Commit** your changes to your branch.
2. **Validate in a new container.**
3. **Preview for learners**, and do the training as a learner.
4. **Create PR.** Someone else reviews and merges it on GitHub.
5. An administrator opens **Administration** and presses **Update** in the training's row. A merge alone does not change what learners see. Details: [Publish and ship](https://dynatrace-wwse.github.io/enablement-app-training-template/06-test-publish-ship/).

## Who gets it

- **Everyone:** the training joins the shared catalog. Ask WW-SE-COE-Enablement@dynatrace.com.
- **One customer:** keep the repository private and import it only in that customer's tenant. Customer names do not belong in a public repository.

## Before you teach it

- [ ] Every step has a check or a question, and every check has failed once
- [ ] Every step that changes the lab has a solution
- [ ] You did the whole training as a learner
- [ ] You ran a practice workshop with a colleague

<!-- LAB_NO_SOLUTION: reading step, nothing in the environment changes -->
