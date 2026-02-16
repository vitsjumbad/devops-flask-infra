terraform {
  required_version = ">= 1.0"

  backend "s3" {
    bucket         = "devops-flask-terraform-state-vitsjumbad"
    key            = "devops-flask-infra/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
