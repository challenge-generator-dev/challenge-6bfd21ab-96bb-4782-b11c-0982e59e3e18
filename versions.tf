terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

resource "aws_instance" "notifications" {
  ami           = var.notifications_config.ami_id
  instance_type = var.notifications_config.instance_type
  key_name      = var.notifications_config.key_name

  tags = merge(var.notifications_config.common_tags, {
    Name = "notifications"
  })
}