terraform {
  required_version = ">= 1.5.0"
 
  backend "s3" {
    bucket = "madhi-terraform-aws-state-159750416379"
    key    = "terraform-aws-project/terraform.tfstate"
    region = "ap-southeast-1"
    use_lockfile = true
  }
 
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
 
provider "aws" {
  region = "ap-southeast-1"
}
