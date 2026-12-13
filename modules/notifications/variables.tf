# Entradas del módulo de notificaciones. Las reglas de negocio se validan en el
# recurso que las implementa para que las pruebas aisladas conserven el mismo
# comportamiento que la composición completa.

# -----------------------------------------------------------------------------
# Identidad y etiquetado
# -----------------------------------------------------------------------------

variable "project" {
  description = "Nombre corto del proyecto usado para construir etiquetas y nombres de recursos."
  type        = string
  default     = "notifications"
}

variable "project_name" {
  description = "Alias del nombre del proyecto para composiciones que exponen un identificador descriptivo."
  type        = string
  default     = "notifications"
}

variable "environment" {
  description = "Entorno de despliegue, por ejemplo dev, qa o prod."
  type        = string
  default     = "dev"
}

variable "common_tags" {
  description = "Etiquetas comunes que se combinan, sin modificarlas, con las etiquetas de cada recurso."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Etiquetas adicionales que la composición puede propagar a todos los recursos del módulo."
  type        = map(string)
  default     = {}
}

# -----------------------------------------------------------------------------
# Red
# -----------------------------------------------------------------------------

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio de notificaciones."
  type        = string
  default     = "10.20.0.0/16"
}

variable "vpc_cidr_block" {
  description = "Alias del bloque CIDR de la VPC para mantener compatibilidad con composiciones externas."
  type        = string
  default     = "10.20.0.0/16"
}

variable "vpc_id" {
  description = "Identificador opcional de una VPC existente. Si se omite, se utiliza la VPC declarada por el módulo."
  type        = string
  default     = null
}

variable "public_subnets" {
  description = "Mapa de subredes públicas. Cada entrada declara su bloque CIDR y su zona de disponibilidad."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    "public-a" = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    "public-b" = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "public_subnet_map" {
  description = "Alias del mapa de subredes públicas para pruebas o composiciones que usan esa denominación."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    "public-a" = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    "public-b" = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad de referencia para composiciones que construyen el mapa de subredes externamente."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "internet_gateway_id" {
  description = "Identificador opcional de un internet gateway existente para pruebas aisladas del enrutamiento."
  type        = string
  default     = null
}

variable "default_route_table_id" {
  description = "Identificador opcional de la tabla de rutas por defecto que se desea administrar."
  type        = string
  default     = null
}

# -----------------------------------------------------------------------------
# Seguridad de red
# -----------------------------------------------------------------------------

variable "service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe tráfico."
  type        = number
  default     = 8080
}

variable "allowed_ingress_cidrs" {
  description = "Bloques CIDR autorizados para alcanzar el puerto del servicio."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ingress_cidrs" {
  description = "Alias de los CIDR de ingreso para facilitar la ejecución aislada del módulo."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "egress_cidrs" {
  description = "Bloques CIDR de destino permitidos para el tráfico saliente del servicio."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_egress_cidrs" {
  description = "Alias de los CIDR de egreso admitidos por la composición."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "security_group_ids" {
  description = "Security groups opcionales para asociar al cómputo durante pruebas aisladas."
  type        = list(string)
  default     = []
}

# -----------------------------------------------------------------------------
# Cómputo
# -----------------------------------------------------------------------------

variable "subnet_id" {
  description = "Subred opcional donde se ubicará el cómputo; si se omite, la composición selecciona una subred del módulo."
  type        = string
  default     = null
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizado por el servicio."
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI opcional para el cómputo. Un valor nulo permite que la composición resuelva la imagen por su cuenta."
  type        = string
  default     = null
}

variable "key_name" {
  description = "Nombre opcional del par de claves para acceso administrativo controlado."
  type        = string
  default     = null
}

variable "root_volume_size" {
  description = "Tamaño en GiB del volumen raíz del cómputo."
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raíz."
  type        = string
  default     = "gp3"
}

variable "root_volume_encrypted" {
  description = "Indica si el volumen raíz debe cifrarse en reposo."
  type        = bool
  default     = true
}

variable "metadata_http_tokens" {
  description = "Modo de tokens de IMDS; required obliga a utilizar IMDSv2."
  type        = string
  default     = "required"
}

variable "enable_detailed_monitoring" {
  description = "Habilita el monitoreo detallado de la instancia cuando la composición lo requiera."
  type        = bool
  default     = false
}

variable "associate_public_ip_address" {
  description = "Controla si el cómputo recibe una dirección IPv4 pública al lanzarse."
  type        = bool
  default     = false
}

variable "user_data" {
  description = "Script opcional de inicialización del cómputo, sin credenciales ni secretos embebidos."
  type        = string
  default     = null
}