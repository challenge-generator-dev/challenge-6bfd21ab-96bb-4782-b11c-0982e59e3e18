output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = aws_vpc.notifications.id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio."
  value       = aws_vpc.notifications.cidr_block
}

output "public_subnet_ids" {
  description = "Identificadores de las subredes públicas, indexados por la clave declarada en el mapa de subredes."
  value       = { for name, subnet in aws_subnet.public : name => subnet.id }
}

output "public_subnet_ids_by_availability_zone" {
  description = "Identificadores de las subredes públicas indexados por zona de disponibilidad para facilitar su consumo."
  value       = { for name, subnet in aws_subnet.public : subnet.availability_zone => subnet.id }
}

output "internet_gateway_id" {
  description = "Identificador del internet gateway adjunto a la VPC del servicio."
  value       = aws_internet_gateway.notifications.id
}

output "default_route_table_id" {
  description = "Identificador de la tabla de rutas por defecto administrada para la VPC."
  value       = aws_default_route_table.notifications.id
}

output "route_table_id" {
  description = "Alias del identificador de la tabla de rutas por defecto para consumidores que usan el nombre genérico."
  value       = aws_default_route_table.notifications.id
}

output "security_group_id" {
  description = "Identificador del security group que controla el acceso de red al servicio."
  value       = aws_security_group.notifications.id
}

output "instance_id" {
  description = "Identificador de la instancia de cómputo del servicio de notificaciones."
  value       = aws_instance.notifications.id
}

output "instance_private_ip" {
  description = "Dirección IPv4 privada asignada a la instancia dentro de la VPC."
  value       = aws_instance.notifications.private_ip
}

output "instance_public_ip" {
  description = "Dirección IPv4 pública de la instancia cuando la subred y la configuración de red permiten asignarla."
  value       = aws_instance.notifications.public_ip
}