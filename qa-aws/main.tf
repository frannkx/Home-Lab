terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region     = "us-east-1"
  access_key = var.aws_access_key # <- Vinculado a tus secretos
  secret_key = var.aws_secret_key # <- Vinculado a tus secretos
}

# Tu recurso de AWS (como la instancia EC2 para Kali) irá aquí abajo...