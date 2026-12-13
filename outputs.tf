# Contexto validado por el baseline: la cuenta, la region y las zonas que
# superaron el guard antes de aprovisionar cualquier recurso.

output "validated_account_id" {
  description = "Cuenta AWS verificada por el guard de contexto de baseline."
  value       = module.baseline.account_id
}

output "validated_region" {
  description = "Region activa confirmada por baseline para el despliegue."
  value       = module.baseline.region
}

output "validated_availability_zones" {
  description = "Zonas de disponibilidad disponibles que habilitan las subredes."
  value       = module.baseline.availability_zones
}

output "environment_guardrail_id" {
  description = "Identificador del recurso que materializa el guard de entorno."
  value       = module.baseline.guardrail_id
}

# Identificadores de red producidos por el modulo notifications.

output "vpc_id" {
  description = "VPC del servicio de notificaciones."
  value       = module.notifications.vpc_id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR asignado a la VPC del servicio."
  value       = module.notifications.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "Subredes publicas disponibles para el computo del servicio."
  value       = module.notifications.public_subnet_ids
}

output "public_subnet_ids_by_availability_zone" {
  description = "Subredes publicas indexadas por zona de disponibilidad."
  value       = module.notifications.public_subnet_ids_by_availability_zone
}

output "internet_gateway_id" {
  description = "Internet gateway adjunto a la VPC del servicio."
  value       = module.notifications.internet_gateway_id
}

output "default_route_table_id" {
  description = "Tabla de rutas por defecto adoptada para la salida a internet."
  value       = module.notifications.default_route_table_id
}

output "route_table_id" {
  description = "Tabla de rutas efectiva asociada a las subredes publicas."
  value       = module.notifications.route_table_id
}

output "security_group_id" {
  description = "Security group que restringe el ingreso al puerto del servicio."
  value       = module.notifications.security_group_id
}

# Datos de la instancia que ejecuta el servicio.

output "instance_id" {
  description = "Identificador de la instancia del servicio de notificaciones."
  value       = module.notifications.instance_id
}

output "instance_private_ip" {
  description = "Direccion privada asignada a la instancia del servicio."
  value       = module.notifications.instance_private_ip
}

output "instance_public_ip" {
  description = "Direccion publica de la instancia cuando el entorno la habilita."
  value       = module.notifications.instance_public_ip
}