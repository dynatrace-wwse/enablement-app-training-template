#!/bin/bash
# ======================================================================
#          ------- Custom Functions -------                            #
#  Your training-specific functions. This file is sourced into every   #
#  shell (Codespaces, Dev Containers and Orbital), so a function here  #
#  can be called from post-create.sh, from the terminal, from a        #
#  shell-verification `command:` and from a LAB_SOLUTION.              #
#                                                                      #
#  Rules:                                                              #
#  - Use `return`, never `exit` — this file is sourced, not run.       #
#  - Use printInfoSection / printInfo / printError from the framework. #
#  - Keep functions idempotent — they may be called many times.        #
#                                                                      #
#  See docs/02-automation.md and docs/04-interactive-blocks.md.        #
# ======================================================================

# A check probes ONCE for a learner's click and answers at once. Automation
# (validation, the nightly test, a rebuilt lab) sets LAB_WAIT=1, and the check
# then waits for the expected state first.

# Scale the todoapp to N replicas and wait for the rollout. Idempotent: scaling
# to the current count is a no-op. Used by the LAB_SOLUTION of
# docs/3-check-the-work.md, which sets its own `timeout:`.
scaleTodoApp() {
  local replicas="${1:-2}"
  printInfoSection "Scaling todoapp to $replicas replicas"
  kubectl scale deployment todoapp -n todoapp --replicas="$replicas" || return 1
  kubectl rollout status deployment todoapp -n todoapp --timeout=240s
}

# The todoapp has at least N ready replicas (default 2).
checkTodoAppReplicas() {
  local want="${1:-2}" ready
  if [ -n "${LAB_WAIT:-}" ]; then
    local i=0
    while [ "$i" -lt 24 ]; do
      ready=$(kubectl get deployment todoapp -n todoapp -o jsonpath='{.status.readyReplicas}' 2>/dev/null)
      [ "${ready:-0}" -ge "$want" ] && break
      i=$((i + 1)); printInfo "todoapp has ${ready:-0}/$want ready replicas ($i/24), waiting 5s"; sleep 5
    done
  fi
  ready=$(kubectl get deployment todoapp -n todoapp -o jsonpath='{.status.readyReplicas}' 2>/dev/null)
  if [ "${ready:-0}" -ge "$want" ]; then
    printInfo "todoapp has ${ready} ready replicas"; return 0
  fi
  printError "todoapp has ${ready:-0} ready replicas, expected at least $want — scale it: kubectl scale deployment todoapp -n todoapp --replicas=$want"
  return 1
}
