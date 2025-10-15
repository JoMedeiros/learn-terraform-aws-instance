terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-west-2"
}

resource "aws_instance" "app_server" {
  ami           = "ami-03aa99ddf5498ceb9"
  instance_type = "t3.micro"
  key_name = "terraform-tutorial"
  tags = {
    Name = "TutorialTerraform"
  }
}
