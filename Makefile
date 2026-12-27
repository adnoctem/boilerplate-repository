# Copyright Ad Noctem Collective
# SPDX-License-Identifier: MIT

DBG_MAKEFILE ?=
ifeq ($(DBG_MAKEFILE),1)
$(warning ***** starting Makefile for goal(s) "$(MAKECMDGOALS)")
$(warning ***** $(shell date))
else
# If we're not debugging the Makefile, don't echo recipes.
MAKEFLAGS += -s
endif

# -------------------------------------
# Configuration
# -------------------------------------

SHELL := /bin/bash

ROOT_DIR := $(shell git rev-parse --show-toplevel)
PROJ_NAME := $(notdir $(ROOT_DIR))

# The recipes print the help texts below from their environment.
export

# ---------------------------
# Constants
# ---------------------------

OUT_DIR := $(ROOT_DIR)/dist
BUILD_DIR := $(ROOT_DIR)/build
SCRIPT_DIR := $(ROOT_DIR)/scripts

# Executables
pre_commit := pre-commit
bun := bun

EXECUTABLES := $(pre_commit) $(bun)

# pre-commit is the one place linters and formatters are configured. These
# lists name the hooks each target runs; an ecosystem appends its own.
LINT_HOOKS := check-yaml check-executables-have-shebangs markdownlint actionlint zizmor typos gitleaks shellcheck
FORMAT_HOOKS := end-of-file-fixer trailing-whitespace mixed-line-ending prettier-format shfmt

define USAGE
$(PROJ_NAME) Makefile

Targets:
--------
env            - Set up the development environment
teardown       - Remove the development environment again
lint           - Run the linting hooks from .pre-commit-config.yaml
format         - Run the formatting hooks from .pre-commit-config.yaml
tools-check    - Check that the required tools are installed
clean          - Remove the build and distribution directories
help           - Show this list

Add PRINT_HELP=y to a target to read what it does, as in: make lint PRINT_HELP=y
endef

# ---------------------------
# User-defined variables
# ---------------------------
PRINT_HELP ?=

# ---------------------------
# Custom functions
# ---------------------------

# Print through libsh, or as plain text where libsh is not installed. The
# message is one quoted argument without commas, which Make would split.
define log
@( . "$(SCRIPT_DIR)/libsh.sh" 2>/dev/null && libsh::require lib::log::$(1) 2>/dev/null && \
  lib::log::$(1) $(2) ) || printf '%s\n' $(2) $(3)
endef

log_info = $(call log,print_info,$(1))
log_success = $(call log,print_success,$(1))
log_notice = $(call log,print_notice,$(1))
log_attention = $(call log,print_error,$(1),>&2)

# ---------------------------
#   Development Environment
# ---------------------------

define ENV_INFO
# Set up the development environment for this repository. The recipe is the
# repository's own; the boilerplate only reports that none is defined.
#
# Arguments:
#   PRINT_HELP: 'y' or 'n'
endef
.PHONY: env
ifeq ($(PRINT_HELP), y)
env:
	echo "$$ENV_INFO"
else
env: tools-check
	$(call log_notice, "No development environment is defined for $(PROJ_NAME) yet.")
endif

define TEARDOWN_INFO
# Remove the development environment that 'env' created.
#
# Arguments:
#   PRINT_HELP: 'y' or 'n'
endef
.PHONY: teardown
ifeq ($(PRINT_HELP), y)
teardown:
	echo "$$TEARDOWN_INFO"
else
teardown:
	$(call log_notice, "No development environment is defined for $(PROJ_NAME) yet.")
endif

# ---------------------------
#   Linting and Formatting
# ---------------------------

define LINT_INFO
# Run the linting hooks listed in LINT_HOOKS, one by one, over all files.
#
# Arguments:
#   PRINT_HELP: 'y' or 'n'
endef
.PHONY: lint
ifeq ($(PRINT_HELP), y)
lint:
	echo "$$LINT_INFO"
else
lint:
	for hook in $(LINT_HOOKS); do $(pre_commit) run --all-files "$$hook" || exit 1; done
endif

define FORMAT_INFO
# Run the formatting hooks listed in FORMAT_HOOKS, one by one, over all files.
#
# Arguments:
#   PRINT_HELP: 'y' or 'n'
endef
.PHONY: format
ifeq ($(PRINT_HELP), y)
format:
	echo "$$FORMAT_INFO"
else
format:
	failed=0; \
	for hook in $(FORMAT_HOOKS); do \
		$(pre_commit) run --all-files "$$hook" || $(pre_commit) run --all-files "$$hook" || failed=1; \
	done; \
	exit "$$failed"
endif

# ---------------------------
#   Housekeeping
# ---------------------------

.PHONY: help
help:
	echo "$$USAGE"

.PHONY: tools-check
tools-check:
	missing=""; \
	for tool in $(EXECUTABLES); do \
		command -v "$$tool" >/dev/null || missing="$$missing $$tool"; \
	done; \
	if [[ -n "$$missing" ]]; then echo "Please install:$$missing" >&2; exit 1; fi
	$(call log_success,"All required tools are installed.")

.PHONY: clean
clean:
	$(call log_notice, "Removing the build and distribution directories..")
	rm -rf "$(OUT_DIR)" "$(BUILD_DIR)"
