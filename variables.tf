# Configuracion de entrada de la raiz. La raiz compone modulos, pero no declara
# recursos de AWS; estos objetos mantienen separados los controles del entorno y
# los parametros propios del servicio de notificaciones.

variable "baseline_config" {
  description = "Controles de seguridad que deben cumplirse antes de aprovisionar la infraestructura del servicio."
  type = object({
    expected_account_id              = string
    expected_region                  = string
    required_availability_zone_count = optional(number, 2)
  })

  default = {
    expected_account_id              = "123456789012"
    expected_region                  = "us-east-1"
    required_availability_zone_count = 2
  }

  validation {
    condition     = can(regex("^[0-9]{12}$", var.baseline_config.expected_account_id))
    error_message = "expected_account_id debe ser el identificador de una cuenta AWS de exactamente 12 digitos."
  }

  validation {
    condition     = length(trimspace(var.baseline_config.expected_region)) > 0
    error_message = "expected_region no puede estar vacio."
  }

  validation {
    condition = (
      var.baseline_config.required_availability_zone_count >= 1 &&
      var.baseline_config.required_availability_zone_count <= 10 &&
      floor(var.baseline_config.required_availability_zone_count) == var.baseline_config.required_availability_zone_count
    )
    error_message = "required_availability_zone_count debe ser un numero entero entre 1 y 10."
  }
}

variable "notifications_config" {
  description = "Parametros de red, computo y etiquetado del servicio de notificaciones. Los identificadores external_* permiten probar un recurso de forma aislada; cuando son null, el modulo usa los recursos que el mismo compone."
  type = object({
    project     = optional(string, "notifications")
    environment = optional(string, "dev")

    vpc_cidr           = optional(string, "10.20.0.0/16")
    availability_zones = optional(list(string), ["us-east-1a", "us-east-1b"])

    # Fuente preferida para despliegues que necesitan fijar la zona de cada subred.
    public_subnets = optional(map(object({
      cidr_block        = string
      availability_zone = optional(string)
    })), {
      public_a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      public_b = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1b"
      }
    })

    # Alternativa compacta para composiciones que relacionan CIDR y zona por indice.
    public_subnet_cidrs    = optional(list(string), ["10.20.1.0/24", "10.20.2.0/24"])
    map_public_ip_on_launch = optional(bool, true)

    instance_type    = optional(string, "t3.micro")
    ami_id           = optional(string)
    key_name         = optional(string)
    root_volume_size = optional(number, 20)
    root_volume_type = optional(string, "gp3")
    allowed_ssh_cidr = optional(string)

    common_tags = optional(map(string), {})

    external_vpc_id              = optional(string)
    external_internet_gateway_id = optional(string)
    external_subnet_ids          = optional(list(string), [])
    external_public_subnet_ids   = optional(list(string), [])
    external_route_table_id      = optional(string)
    external_security_group_id   = optional(string)
  })

  default = {}

  validation {
    condition     = can(cidrhost(var.notifications_config.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 valido, por ejemplo 10.20.0.0/16."
  }

  validation {
    condition     = coalesce(var.notifications_config.root_volume_size, 0) >= 1
    error_message = "root_volume_size debe ser mayor o igual a 1 GiB."
  }

  validation {
    condition = (
      var.notifications_config.allowed_ssh_cidr == null ||
      can(cidrhost(var.notifications_config.allowed_ssh_cidr, 0))
    )
    error_message = "allowed_ssh_cidr debe ser null o un bloque CIDR valido; no se debe usar una regla SSH abierta sin una decision explicita."
  }
}