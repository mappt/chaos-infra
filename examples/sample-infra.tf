module "sample-infra" {
  source             = "../"
  org_identifier     = "default"
  project_identifier = "default_project"

  # Kubernetes Configuration
  namespace          = "harness-chaos"
  k8s_connector_name = "eks_tm_playground"
  #delegate_selectors = ["chaos-delegate"]

  # Infrastructure
  environment_identifier = "tf-demo-env"
  infrastructure_name    = "chaos-demo-infra"



  # Tags
  tags = {
    environment = "dev"
    team        = "sre"
    managed_by  = "tofu"
  }
}
