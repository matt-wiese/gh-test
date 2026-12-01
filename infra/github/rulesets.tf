resource "github_repository_ruleset" "protect_main" {
  enforcement = "active"
  name        = "protect-main"
  repository  = github_repository.site.name
  target      = "branch"
  conditions {
    ref_name {
      exclude = []
      include = ["~DEFAULT_BRANCH"]
    }
  }
  rules {
    creation                      = false
    deletion                      = true
    non_fast_forward              = true
    required_linear_history       = true
    required_signatures           = false
    update                        = false
    update_allows_fetch_and_merge = false
    pull_request {
      allowed_merge_methods             = ["squash"]
      dismiss_stale_reviews_on_push     = false
      require_code_owner_review         = false
      require_last_push_approval        = false
      required_approving_review_count   = 0
      required_review_thread_resolution = false
    }
    required_status_checks {
      do_not_enforce_on_create             = false
      strict_required_status_checks_policy = true
      required_check {
        context        = "ci-passed"
        integration_id = 15368
      }
    }
  }
}
