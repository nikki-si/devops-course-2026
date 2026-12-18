# Terraform GitHub lab

The configuration declares a public lab repository, branch protection, collaborator and an issues webhook. Provider version 6.7.3. `terraform init`, `terraform validate` and a local plan of four resources were checked.

Use a personal token through `GITHUB_TOKEN` and supply `github_owner`, `collaborator_login` and `webhook_url` as local variables. Use the actual reviewer and webhook URL only in the private environment. Inspect the plan before applying. State, tokens, local variable files and saved plans are excluded from Git.
