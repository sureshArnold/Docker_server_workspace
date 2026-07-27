terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
    tls = {
      source = "hashicorp/tls"
    }
  }

  backend "s3" {
    bucket         = "cloud-terraform-basics"
    key            = "Docker/terraform.tfstate"
    region         = "us-east-1"
    use_lockfile = true
    encrypt        = true
  }
}


data "terraform_remote_state" "Jenkins"{
  backend = "s3"
  config = {
    bucket         = "cloud-terraform-basics"
    key            = "EC2/terraform.tfstate"
    region         = "us-east-1"
  }
}