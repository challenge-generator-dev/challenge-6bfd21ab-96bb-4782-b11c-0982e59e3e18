# Salida a Internet del servicio. El gateway se adjunta a la VPC inyectada o,
# en la composicion completa, a la VPC interna del modulo.

locals {
  internet_gateway_vpc_id = (
    var.vpc_id == null
    ? try(aws_vpc.notifications.id, "")
    : var.vpc_id
  )
}

resource "aws_internet_gateway" "notifications" {
  # TODO(reto): implementa este bloque
}