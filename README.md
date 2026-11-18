# Personal infrastructure · Argus GitOps

Private infrastructure source repository. **Nothing here has been deployed or
imported.** Creating this repository does not put existing AWS resources under
Terraform management or move the existing Argus onboarding stack.

## Ownership

| Path | Purpose | Owner |
| --- | --- | --- |
| `terraform/` | Optional future S3 workload, disabled by default | Terraform |
| `cloudformation/argus-read-role.yaml` | Reference read-only Argus IAM role | CloudFormation |
| `.argus/proposals/` | Human-reviewed remediation proposals | Argus |

Never manage a resource in both systems. The IAM role already deployed in AWS
stays owned by its existing CloudFormation stack. Do not redeploy this reference
template over it without comparing and explicitly approving a change set.
Existing VPCs, buckets and IAM users are **not adopted** by these starter files.

## Terraform (manual only)

Requires Terraform >= 1.6 and < 2.0, AWS provider >= 5.0 and < 7.0.

```sh
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Set aws_profile and expected_account_id to your PERSONAL account.
aws sts get-caller-identity --profile <your-personal-profile>
terraform init
terraform validate
terraform plan
```

The provider refuses accounts other than `expected_account_id`. Use a dedicated
personal profile; never select organization credentials. The default configuration
creates no resources. `create_bucket = true` opts into a new bucket with public
access blocked, AES256 encryption and versioning. Storage/API charges can apply.
Review costs before enabling it. No AWS deployment, import or apply is automated.

State is local initially and ignored by Git. Do not use an existing application's
Terraform state bucket without explicit permission. Plan a separate backend and
state-locking configuration before adopting resources.

## CloudFormation

`cloudformation/argus-read-role.yaml` contains only an external-ID-protected
read-only IAM role. No write role, Config recorder, compute, event bus or billable
monitoring subscription is created. AWS API usage can still incur charges.
Keep the external ID out of Git and use a secret-safe parameter source.

Validate locally with `cfn-lint cloudformation/argus-read-role.yaml`. Deployment
requires separate review, personal-account identity verification and an approved
CloudFormation change set. There is intentionally no deployment workflow.

## Argus connection

Argus uses the developer machine's GitHub CLI keyring for this local integration;
no GitHub token is committed or sent to the browser. Access is bound server-side
to one tenant, GitHub login and explicitly allowed repository.

Remediation proposals are first stored in Argus with `PENDING_APPROVAL`.
An authorized approver must review the exact proposal text before publishing.
Publication creates a **draft** PR containing a Markdown proposal, not executable
Terraform edits. There is no auto-merge, Terraform apply or AWS mutation.
Actual IaC edits and Terraform-to-resource mappings must be reviewed separately.

The connection proves repository/branch/folder access, not that Argus has compared
Terraform state against AWS. Existing drift checks are graph heuristics, not a
Terraform plan.
