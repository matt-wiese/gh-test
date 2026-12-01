data "github_user" "me" {
  username = var.github_owner
}

# --- production ---------------------------------------------------------------
# Only from main, and every deployment waits until you click "Approve".
resource "github_repository_environment" "production" {
  repository  = github_repository.site.name
  environment = "production"

  reviewers {
    users = [tonumber(data.github_user.me.id)]
  }

  prevent_self_review = false
  can_admins_bypass   = true

  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "production_main" {
  repository     = github_repository.site.name
  environment    = github_repository_environment.production.environment
  branch_pattern = "main"
}

resource "github_actions_repository_permissions" "site" {
  repository      = github_repository.site.name
  enabled         = true
  allowed_actions = "selected"

  allowed_actions_config {
    github_owned_allowed = true # actions/checkout, actions/cache, ...
    verified_allowed     = true # Marketplace verified creators.

    # Named explicitly too, so they keep working even if a publisher's
    # verified badge ever changes.
    patterns_allowed = [
      "hashicorp/setup-terraform@*",
      "aws-actions/configure-aws-credentials@*",
    ]
  }
}
