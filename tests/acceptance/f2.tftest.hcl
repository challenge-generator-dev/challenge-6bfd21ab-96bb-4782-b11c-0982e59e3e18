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

run "p2-crea-vpc-con-dns-y-etiquetas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe usar el bloque CIDR 10.20.0.0/16."
  }

  assert {
    condition = (
      aws_vpc.notifications.enable_dns_support == true &&
      aws_vpc.notifications.enable_dns_hostnames == true
    )
    error_message = "La VPC debe habilitar DNS support y DNS hostnames."
  }

  assert {
    condition = (
      try(aws_vpc.notifications.tags["project"], try(aws_vpc.notifications.tags["Project"], "")) == "notifications" &&
      try(aws_vpc.notifications.tags["environment"], try(aws_vpc.notifications.tags["Environment"], "")) == "dev"
    )
    error_message = "La VPC debe conservar las etiquetas de proyecto notifications y entorno dev."
  }
}

run "p2-rechaza-cidr-invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [aws_vpc.notifications]
}

run "p3-crea-subredes-en-zonas-distintas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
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
  }

  assert {
    condition     = length(aws_subnet.public) == 2
    error_message = "Deben planificarse exactamente dos subredes públicas."
  }

  assert {
    condition = (
      aws_subnet.public["public-a"].cidr_block == "10.20.1.0/24" &&
      aws_subnet.public["public-a"].availability_zone == "us-east-1a" &&
      aws_subnet.public["public-a"].vpc_id == "vpc-01234567" &&
      aws_subnet.public["public-a"].map_public_ip_on_launch == true
    )
    error_message = "La subred public-a debe conservar CIDR, zona, VPC y asignación de IP pública."
  }

  assert {
    condition = (
      aws_subnet.public["public-b"].cidr_block == "10.20.2.0/24" &&
      aws_subnet.public["public-b"].availability_zone == "us-east-1b" &&
      aws_subnet.public["public-b"].vpc_id == "vpc-01234567" &&
      aws_subnet.public["public-b"].map_public_ip_on_launch == true
    )
    error_message = "La subred public-b debe conservar CIDR, zona, VPC y asignación de IP pública."
  }
}

run "p3-rechaza-zonas-duplicadas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    public_subnets = {
      public-a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      public-b = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1a"
      }
    }
  }

  expect_failures = [aws_subnet.public]
}

run "p3-rechaza-vpc-id-vacio" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id = ""
  }

  # El mismo identificador alimenta al gateway; ambas validaciones de red
  # deben detenerse antes de planificar sus recursos.
  expect_failures = [
    aws_subnet.public,
    aws_internet_gateway.notifications,
  ]
}

run "p4-asocia-gateway-a-la-vpc" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_internet_gateway.notifications.vpc_id == "vpc-01234567"
    error_message = "El internet gateway debe adjuntarse a vpc-01234567."
  }

  assert {
    condition     = try(aws_internet_gateway.notifications.tags["environment"], "") == "dev"
    error_message = "El internet gateway debe conservar las etiquetas comunes del entorno."
  }
}

run "p4-rechaza-vpc-id-vacio" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id = ""
  }

  expect_failures = [
    aws_subnet.public,
    aws_internet_gateway.notifications,
  ]
}

run "p5-enruta-trafico-saliente-al-gateway" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_default_route_table.notifications.default_route_table_id == "rtb-01234567"
    error_message = "La pieza debe adoptar la tabla de rutas indicada."
  }

  assert {
    condition     = length(aws_default_route_table.notifications.route) == 1
    error_message = "La tabla por defecto debe administrar una única ruta."
  }

  assert {
    condition = anytrue([
      for route in aws_default_route_table.notifications.route :
      route.cidr_block == "0.0.0.0/0" && route.gateway_id == "igw-01234567"
    ])
    error_message = "La ruta 0.0.0.0/0 debe dirigir el tráfico hacia igw-01234567."
  }

  assert {
    condition     = try(aws_default_route_table.notifications.tags["environment"], "") == "dev"
    error_message = "La tabla por defecto debe quedar etiquetada con las etiquetas comunes."
  }
}

run "p5-rechaza-gateway-id-invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    internet_gateway_id = "gateway-invalido"
  }

  expect_failures = [aws_default_route_table.notifications]
}