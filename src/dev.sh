#!/bin/bash
if [ ! -d ".devops/bashops" ]; then
  git submodule update --init
fi
source .devops/bashops/dev.main.sh

function configureGit() {
  git config core.hooksPath .devops/githooks
}

function update_pre_hook() {
  configureGit
}

function init_pre_hook() {
  configureGit
  git submodule update --init
}

run "$@"