.PHONY: help init-aws init-gcp init-azure plan apply validate fmt clean switch-aws switch-gcp switch-azure

ROOT_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
CLOUD ?= $(shell cat $(ROOT_DIR).cloud-target 2>/dev/null || echo aws)
TF_DIR := $(ROOT_DIR)$(CLOUD)

help:
	@echo "multi-cloud-terraform Makefile"
	@echo ""
	@echo "Targets:"
	@echo "  init-aws / init-gcp / init-azure  Initialize Terraform for a cloud"
	@echo "  plan                              Plan active cloud (CLOUD=aws|gcp|azure)"
	@echo "  apply                             Apply active cloud"
	@echo "  validate                          Validate all roots and modules"
	@echo "  fmt                               Format all Terraform files"
	@echo "  switch-aws / switch-gcp / switch-azure  Set active cloud via script"
	@echo ""
	@echo "Active cloud: $(CLOUD) (override with CLOUD=gcp)"

init-aws:
	terraform -chdir=$(ROOT_DIR)aws init

init-gcp:
	terraform -chdir=$(ROOT_DIR)gcp init

init-azure:
	terraform -chdir=$(ROOT_DIR)azure init

plan:
	terraform -chdir=$(TF_DIR) plan

apply:
	terraform -chdir=$(TF_DIR) apply

validate:
	@for dir in aws gcp azure modules/networking modules/compute modules/storage; do \
		echo "==> validating $$dir"; \
		terraform -chdir=$(ROOT_DIR)$$dir init -backend=false >/dev/null; \
		terraform -chdir=$(ROOT_DIR)$$dir validate; \
	done

fmt:
	terraform fmt -recursive $(ROOT_DIR)

clean:
	@find $(ROOT_DIR) -type d -name ".terraform" -prune -exec rm -rf {} +

switch-aws:
	bash $(ROOT_DIR)scripts/switch-cloud.sh aws

switch-gcp:
	bash $(ROOT_DIR)scripts/switch-cloud.sh gcp

switch-azure:
	bash $(ROOT_DIR)scripts/switch-cloud.sh azure
