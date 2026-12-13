# La raiz compone, no aprovisiona: baseline resuelve y valida el contexto de
# ejecucion, y notifications recibe ese contexto antes de crear red o computo.
# Cada recurso conserva su archivo de pieza dentro de modules/.

locals {
  baseline_settings = {
    expected_account_id = coalesce(
      try(var.baseline_config.expected_account_id, null),
      "123456789012"
    )
    expected_region = coalesce(
      try(var.baseline_config.expected_region, null),
      "us-east-1"
    )
    required_availability_zone_count = coalesce(
      try(var.baseline_config.required_availability_zone_count, null),
      2
    )
  }

  network_cidr = coalesce(
    try(var.notifications_config.vpc_cidr, null),
    "10.20.0.0/16"
  )

  network_zones = (
    try(var.notifications_config.availability_zones, null) != null
    ? var.notifications_config.availability_zones
    : ["us-east-1a", "us-east-1b"]
  )

  # Reparto determinista cuando el entorno no declara su propio mapa: una
  # subred publica por zona, con CIDR derivado del bloque de la VPC.
  fallback_public_subnets = {
    for index, zone in local.network_zones :
    "public-${index + 1}" => {
      cidr_block        = cidrsubnet(local.network_cidr, 8, index + 1)
      availability_zone = zone
    }
  }

  configured_public_subnets = try(var.notifications_config.public_subnets, null)
  configured_common_tags    = try(var.notifications_config.common_tags, null)
  configured_tags           = try(var.notifications_config.tags, null)
  configured_ingress_cidrs  = try(var.notifications_config.allowed_ingress_cidrs, null)
  configured_egress_cidrs   = try(var.notifications_config.egress_cidrs, null)

  notifications_settings = {
    project     = coalesce(try(var.notifications_config.project, null), "notifications")
    environment = coalesce(try(var.notifications_config.environment, null), "dev")

    vpc_cidr           = local.network_cidr
    availability_zones = local.network_zones
    public_subnets = (
      local.configured_public_subnets != null
      ? local.configured_public_subnets
      : local.fallback_public_subnets
    )

    service_port = coalesce(try(var.notifications_config.service_port, null), 8080)
    allowed_ingress_cidrs = (
      local.configured_ingress_cidrs != null
      ? local.configured_ingress_cidrs
      : ["0.0.0.0/0"]
    )
    egress_cidrs = (
      local.configured_egress_cidrs != null
      ? local.configured_egress_cidrs
      : ["0.0.0.0/0"]
    )

    instance_type = coalesce(try(var.notifications_config.instance_type, null), "t3.micro")
    ami_id        = try(var.notifications_config.ami_id, null)
    key_name      = try(var.notifications_config.key_name, null)

    root_volume_size = coalesce(try(var.notifications_config.root_volume_size, null), 20)
    root_volume_type = coalesce(try(var.notifications_config.root_volume_type, null), "gp3")
    root_volume_encrypted = (
      try(var.notifications_config.root_volume_encrypted, null) != null
      ? var.notifications_config.root_volume_encrypted
      : true
    )
    metadata_http_tokens = coalesce(
      try(var.notifications_config.metadata_http_tokens, null),
      "required"
    )
    enable_detailed_monitoring = (
      try(var.notifications_config.enable_detailed_monitoring, null) != null
      ? var.notifications_config.enable_detailed_monitoring
      : false
    )
    associate_public_ip_address = (
      try(var.notifications_config.associate_public_ip_address, null) != null
      ? var.notifications_config.associate_public_ip_address
      : false
    )
    user_data = try(var.notifications_config.user_data, null)
  }

  composed_common_tags = merge(
    {
      Project     = local.notifications_settings.project
      Environment = local.notifications_settings.environment
      ManagedBy   = "terraform"
    },
    local.configured_common_tags != null ? local.configured_common_tags : {}
  )
}

module "baseline" {
  source = "./modules/baseline"

  expected_account_id              = local.baseline_settings.expected_account_id
  expected_region                  = local.baseline_settings.expected_region
  required_availability_zone_count = local.baseline_settings.required_availability_zone_count
}

module "notifications" {
  source = "./modules/notifications"

  # El guard de baseline se evalua antes de planear red o computo: si la cuenta
  # o la region no son las esperadas, el plan se detiene en este punto.
  depends_on = [module.baseline]

  project      = local.notifications_settings.project
  project_name = local.notifications_settings.project
  environment  = local.notifications_settings.environment

  common_tags = merge(
    local.composed_common_tags,
    {
      ValidatedAccount = module.baseline.account_id
      ValidatedRegion  = module.baseline.region
    }
  )
  tags = local.configured_tags != null ? local.configured_tags : {}

  vpc_cidr           = local.notifications_settings.vpc_cidr
  vpc_cidr_block     = local.notifications_settings.vpc_cidr
  availability_zones = local.notifications_settings.availability_zones
  public_subnets     = local.notifications_settings.public_subnets

  service_port          = local.notifications_settings.service_port
  allowed_ingress_cidrs = local.notifications_settings.allowed_ingress_cidrs
  ingress_cidrs         = local.notifications_settings.allowed_ingress_cidrs
  egress_cidrs          = local.notifications_settings.egress_cidrs
  allowed_egress_cidrs  = local.notifications_settings.egress_cidrs

  instance_type               = local.notifications_settings.instance_type
  ami_id                      = local.notifications_settings.ami_id
  key_name                    = local.notifications_settings.key_name
  root_volume_size            = local.notifications_settings.root_volume_size
  root_volume_type            = local.notifications_settings.root_volume_type
  root_volume_encrypted       = local.notifications_settings.root_volume_encrypted
  metadata_http_tokens        = local.notifications_settings.metadata_http_tokens
  enable_detailed_monitoring  = local.notifications_settings.enable_detailed_monitoring
  associate_public_ip_address = local.notifications_settings.associate_public_ip_address
  user_data                   = local.notifications_settings.user_data
}