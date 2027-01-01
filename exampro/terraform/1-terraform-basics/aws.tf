resource "aws_instance" "devops-test1" {
  ami           = "ami-0f96abf95aafa8434"
  instance_type = var.instance_type

  tags = {
    Name = "devops-classified-${local.project_name}"
  }
}

