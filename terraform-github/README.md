# Terraform GitHub lab

The configuration manages an actual public `devops-terraform-lab` repository, an active `protect-main` repository ruleset (one approval and dismissal of stale reviews), and an issues/pull_request webhook. The webhook was verified and is disabled after the experiment. `collaborator_login` can be set for a distinct reviewer; it is optional when using one GitHub account.

Provider version: 6.7.3. Terraform init/validate, apply, drift recovery and the final full plan (no changes) were verified. The ruleset is used because the older GraphQL branch protection provider needs additional read scopes and its REST v3 resource is organization-only.

Set `GITHUB_TOKEN` in the environment and use private variables for `github_owner`, `webhook_url` and, when available, `collaborator_login`. Do not commit credentials, local variable files, state or saved plans.
