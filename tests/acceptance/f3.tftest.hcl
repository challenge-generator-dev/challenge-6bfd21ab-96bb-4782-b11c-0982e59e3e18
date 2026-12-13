mock_provider "aws" {}

variables {
  vpc_cidr     = "10.20.0.0/16"
  project_name = "notifications"
  environment  = "dev"

  common_tags = {
    project     = "notifications"
    environment = "dev"
    managed_by  = "terraform"
  }

  vpc_id = "vpc-01234567"

  public_subnets = {
    public-a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    public-b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  default_route_table_id = "rtb-01234567"
  internet_gateway_id    = "igw-01234567"

  service_port          = 8080
  allowed_ingress_cidrs = ["10.20.0.0/16"]
  egress_cidrs          = ["0.0.0.0/0"]
}

run "p6-crea-sg-con-ingreso-restringido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id                = "vpc-01234567"
    service_port          = 8080
    allowed_ingress_cidrs = ["10.20.0.0/16"]
  }

  assert {
    condition     = aws_security_group.notifications.vpc_id == "vpc-01234567"
    error_message = "El security group debe crearse dentro de la VPC inyectada."
  }

  assert {
    condition     = length(aws_security_group.notifications.ingress) == 1
    error_message = "El security group debe tener una única regla de ingreso."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.notifications.ingress :
      rule.from_port == 8080 &&
      rule.to_port == 8080 &&
      rule.protocol == "tcp" &&
      contains(rule.cidr_blocks, "10.20.0.0/16") &&
      length(rule.cidr_blocks) == 1
    ])
    error_message = "El ingreso TCP 8080 debe quedar limitado a 10.20.0.0/16."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.notifications.ingress :
      !(rule.from_port <= 22 && rule.to_port >= 22 && contains(rule.cidr_blocks, "0.0.0.0/0"))
    ])
    error_message = "No debe existir una regla pública para el puerto 22."
  }
}

run "p6-rechaza-ssh-expuesto-a-internet" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    service_port          = 22
    allowed_ingress_cidrs = ["0.0.0.0/0"]
  }

  expect_failures = [aws_security_group.notifications]
}

run "p6-rechaza-puerto-invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    service_port = 65536
  }

  expect_failures = [aws_security_group.notifications]
}