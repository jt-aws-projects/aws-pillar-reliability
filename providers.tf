terraform {
  required_version = ">= 1.14.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "tf-state-949474132570"
    key            = "03-reliability/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
    profile        = "management"
  }
}

provider "aws" {
  alias   = "primary"
  region  = var.aws_region
  profile = "management"

  assume_role {
    role_arn = "arn:aws:iam::462634387073:role/OrganizationAccountAccessRole"
  }
}

provider "aws" {
  alias   = "secondary"
  region  = var.secondary_region
  profile = "management"

  assume_role {
    role_arn = "arn:aws:iam::462634387073:role/OrganizationAccountAccessRole"
  }
}
