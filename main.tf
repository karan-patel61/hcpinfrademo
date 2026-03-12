provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "one" {
  count                  = 4
  ami                    = "ami-06e3c045d79fd65d9"
  instance_type          = "c7i-flex.large"
  key_name               = "ci-server-key-pair"
  vpc_security_group_ids = ["sg-0bb5208dc76257cdd"]
  tags = {
    Name = var.instance_names[count.index]
  }
}

variable "instance_names" {
  default = ["jenkins-server", "tomcat-1", "tomcat-2", "monitoring-server"]
}
