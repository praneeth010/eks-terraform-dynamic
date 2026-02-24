
provider "aws" {
  region  = var.region
  profile = var.profile
}

terraform {
  required_version = ">= 1.3.0"
}
