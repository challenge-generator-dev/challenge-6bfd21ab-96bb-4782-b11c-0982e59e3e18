output "account_id" {
  description = "Cuenta AWS resuelta por el guardarraíl y validada contra el valor autorizado para el entorno."
  value       = terraform_data.environment_guard.input.account_id
}

output "region" {
  description = "Región activa del proveedor que superó la comparación con la región esperada por el guardarraíl."
  value       = terraform_data.environment_guard.input.region
}

output "availability_zones" {
  description = "Zonas de disponibilidad regionales y disponibles que satisfacen la capacidad mínima requerida por el entorno."
  value       = terraform_data.environment_guard.input.availability_zones
}

output "guardrail_id" {
  description = "Identificador del punto único de validación que permite a las composiciones conservar la dependencia con el guardarraíl."
  value       = terraform_data.environment_guard.id
}