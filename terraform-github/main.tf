terraform {
  required_version = ">= 1.6.0"
  required_providers {
    github = {
      source  = "integrations/github"
      version = "6.7.3"
    }
  }
}
provider "github" {
  owner = var.github_owner
}
variable "github_owner" {
  type = string
}
variable "collaborator_login" {
  type    = string
  default = ""
}
variable "webhook_url" {
  type      = string
  sensitive = true
}
resource "github_repository" "lab" {
  name        = "devops-terraform-lab"
  description = "Managed by Terraform"
  visibility  = "public"
  auto_init   = true
  has_issues  = true
}
resource "github_repository_ruleset" "main" {
  name        = "protect-main"
  repository  = github_repository.lab.name
  target      = "branch"
  enforcement = "active"
  conditions {
    ref_name {
      include = ["refs/heads/main"]
      exclude = []
    }
  }
  rules {
    pull_request {
      required_approving_review_count = 1
      dismiss_stale_reviews_on_push   = true
    }
  }
}
resource "github_repository_collaborator" "reviewer" {
  count      = var.collaborator_login == "" ? 0 : 1
  repository = github_repository.lab.name
  username   = var.collaborator_login
  permission = "push"
}
resource "github_repository_webhook" "events" {
  repository = github_repository.lab.name
  active     = false
  events     = ["issues", "pull_request"]
  configuration {
    url          = var.webhook_url
    content_type = "json"
    insecure_ssl = false
  }
}
output "repository_url" {
  value = github_repository.lab.html_url
}
