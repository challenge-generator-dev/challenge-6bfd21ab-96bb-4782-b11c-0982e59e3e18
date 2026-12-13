locals {
  vpc_id_input    = var.vpc_id == null ? "" : trimspace(var.vpc_id)
  resolved_vpc_id = local.vpc_id_input == "" ? aws_vpc.notifications.id : local.vpc_id_input

  ingress_cidrs = var.allowed_ingress_cidrs == null ? [] : [
    for cidr in var.allowed_ingress_cidrs : trimspace(cidr)
  ]

  egress_cidrs = var.egress_cidrs == null ? [] : [
    for cidr in var.egress_cidrs : trimspace(cidr)
  ]

  service_port_is_valid = (
    var.service_port >= 1 &&
    var.service_port <= 65535 &&
    floor(var.service_port) == var.service_port
  )

  public_cidrs = ["0.0.0.0/0", "::/0"]

  ssh_exposed_to_internet = (
    var.service_port == 22 &&
    length(setintersection(toset(local.ingress_cidrs), toset(local.public_cidrs))) > 0
  )
}

resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}