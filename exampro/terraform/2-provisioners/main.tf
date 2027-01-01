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
  region = "us-east-2"
  profile = "dev"
}

# EC2 instance
resource "aws_instance" "devops-test1" {
  ami           = "ami-0f96abf95aafa8434"
  instance_type = "t3.micro"

  # provisioner
  provisioner "local-exec" {
  command = "echo ${self.private_ip} >> private_ips.txt"
  }
  tags = {
    Name = "devops-classified-advanced"
  }
}
