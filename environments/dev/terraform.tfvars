# Valores no secretos del entorno de desarrollo. Antes de ejecutar un plan real,
# reemplace la cuenta esperada por la cuenta AWS autorizada y verifique que la
# región coincida con la configuración efectiva del proveedor.

baseline_config = {
  expected_account_id              = "123456789012"
  expected_region                  = "us-east-1"
  required_availability_zone_count = 2
}

notifications_config = {
  project_name   = "notifications"
  environment    = "dev"
  vpc_cidr_block = "10.20.0.0/16"

  public_subnets = {
    "public-a" = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    "public-b" = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  service_port          = 8080
  allowed_ingress_cidrs = ["0.0.0.0/0"]
  egress_cidr_blocks    = ["0.0.0.0/0"]

  instance_type       = "t3.micro"
  root_volume_size_gb = 20

  common_tags = {
    Project     = "notifications"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}