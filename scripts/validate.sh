#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
# These commands validate source only; they do not call terraform plan/apply.
terraform -chdir=terraform fmt -check
terraform -chdir=terraform init -backend=false -input=false
terraform -chdir=terraform validate
cfn-lint cloudformation/argus-read-role.yaml
