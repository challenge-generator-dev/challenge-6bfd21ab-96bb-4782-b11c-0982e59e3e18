# Subredes publicas por zona. Si la raiz compone el modulo, vpc_id llega como
# null y se resuelve contra la VPC interna; si se inyecta, se usa tal cual para
# permitir pruebas aisladas sin crear una VPC real.

locals {
  requested_vpc_id = var.vpc_id
  resolved_vpc_id = (
    local.requested_vpc_id == null
    ? try(aws_vpc.notifications.id, "")
    : local.requested_vpc_id
  )
  subnet_availability_zones = [
    for subnet in var.public_subnets : subnet.availability_zone
  ]
}

resource "aws_subnet" "public" {
  # TODO(reto): implementa este bloque
}