#!/bin/bash
# Builds the learner's lab. Nothing here installs Dynatrace components.
export SECONDS=0
source .devcontainer/util/source_framework.sh

setUpTerminal

startK3dCluster

installK9s

# The demo app that step 3 scales.
deployTodoApp

# Verifies the creation and reports errors in the greeting.
finalizePostCreation

printInfoSection "Your dev container finished creating"
