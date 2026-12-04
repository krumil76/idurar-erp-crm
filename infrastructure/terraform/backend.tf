terraform {
  backend "s3" {
    bucket       = "terraform-state-krumil-1795438779"
    key          = "idurar/terraform.tfstate"
    region       = "us-east-2"
    profile      = "terraform-lab"
    encrypt      = true
    use_lockfile = true
  }
}
