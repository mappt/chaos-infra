resource "harness_chaos_infrastructure_v2" "this" {
  depends_on = [
    harness_platform_infrastructure.this
  ]

  // Required fields
  org_id         = local.org_id
  project_id     = local.project_id
  environment_id = harness_platform_environment.this.id
  infra_id       = harness_platform_infrastructure.this.id
  name           = var.chaos_infra_name
  description    = var.chaos_infra_description

  // Optional fields
  namespace  = var.chaos_infra_namespace
  infra_type = var.chaos_infra_type

  ai_enabled           = var.chaos_ai_enabled
  insecure_skip_verify = var.chaos_insecure_skip_verify

  service_account = var.service_account_name
  tags            = local.tags_set
}

// 9. Create Service Discovery Agent
resource "harness_service_discovery_agent" "this" {
  depends_on = [
    harness_chaos_infrastructure_v2.this
  ]

  name                   = var.service_discovery_agent_name
  org_identifier         = local.org_id
  project_identifier     = local.project_id
  environment_identifier = harness_platform_environment.this.id
  infra_identifier       = harness_platform_infrastructure.this.id
  installation_type      = var.sd_installation_type

  config {
    kubernetes {
      namespace = var.sd_namespace
    }
  }
}
