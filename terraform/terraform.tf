terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.9.1"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.4.2"
    }

    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "~> 2.4.1"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.6.0"
    }
  }

  backend "s3" {
    bucket = "vprofileactions3661"
    key    = "terraform.tfstate"
    region = "ap-south-2"
  }

  required_version = "~> 1.17.3"
}
##
##
##
##
##
##
