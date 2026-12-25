terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "6.33.0"
      }
    }

    backend "s3" {
      bucket = "thridha9782"
      key = "workspace-demo.tfstate"
      region = "us-east-1"
      encrypt = true
      use_lockfile = true
    }
}

provider "aws" {
  region = "us-east-1"
}