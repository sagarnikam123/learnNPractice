terraform {

cloud {
    
    organization = "sagarnikam123"

    workspaces {
      name = "learn-terraform"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

locals {
  project_name = "advanced"
}
