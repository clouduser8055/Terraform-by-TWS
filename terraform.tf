terraform {
  required_providers {
    aws = {
        source  = "hashicorp/aws"
        version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "remote-bucket-for-terraform-tfstate"
    key = "ec2/terraform.tfstate"
    region = "ap-south-1"
    use_lockfile = true
  }
}