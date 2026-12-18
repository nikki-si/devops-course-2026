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
  type = string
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
resource "github_branch_protection" "main" {
  repository_id  = github_repository.lab.node_id
  pattern        = "main"
  enforce_admins = true
  required_pull_request_reviews {
    required_approving_review_count = 1
    dismiss_stale_reviews           = true
  }
}
resource "github_repository_collaborator" "reviewer" {
  repository = github_repository.lab.name
  username   = var.collaborator_login
  permission = "push"
}
resource "github_repository_webhook" "events" {
  repository = github_repository.lab.name
  active     = true
  events     = ["issues"]
  configuration {
    url          = var.webhook_url
    content_type = "json"
    insecure_ssl = false
  }
}
output "repository_url" {
  value = github_repository.lab.html_url
}
