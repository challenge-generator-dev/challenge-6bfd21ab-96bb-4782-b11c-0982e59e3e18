# La tabla de rutas por defecto se adopta como recurso administrado para que el
# enrutamiento quede versionado. No se crean asociaciones explícitas: las
# subredes públicas conservan la asociación implícita con esta tabla.
locals {
  default_route_table_id_input = var.default_route_table_id == null ? "" : trimspace(var.default_route_table_id)
  default_route_table_id = (
    local.default_route_table_id_input == ""
    ? aws_vpc.notifications.default_route_table_id
    : local.default_route_table_id_input
  )

  internet_gateway_id_input = var.internet_gateway_id == null ? "" : trimspace(var.internet_gateway_id)
  internet_gateway_id = (
    local.internet_gateway_id_input == ""
    ? aws_internet_gateway.notifications.id
    : local.internet_gateway_id_input
  )

  default_route_table_tags = merge(
    var.common_tags == null ? {} : var.common_tags,
    {
      Name = "notifications-default-route-table"
    }
  )
}

resource "aws_default_route_table" "notifications" {
  # TODO(reto): implementa este bloque
}