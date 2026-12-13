# VPC base del servicio de notificaciones. La validacion del CIDR vive en el
# recurso dueno para fallar durante el plan, antes de invocar al proveedor.

locals {
  network_base_tags = merge(
    var.common_tags == null ? {} : var.common_tags,
    {
      project     = var.project_name
      environment = var.environment
      Project     = var.project_name
      Environment = var.environment
    }
  )
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}