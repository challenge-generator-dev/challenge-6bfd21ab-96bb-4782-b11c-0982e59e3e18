# Entradas independientes del modulo baseline. Se mantienen fuera de un objeto
# para que cada prueba pueda variar una sola condicion sin reconstruir toda la
# configuracion del entorno.

variable "expected_account_id" {
  description = "Cuenta AWS autorizada para ejecutar el aprovisionamiento. El modulo compara este valor con la identidad devuelta por AWS STS."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[0-9]{12}$", var.expected_account_id))
    error_message = "La cuenta esperada debe contener exactamente 12 digitos numericos."
  }
}

variable "expected_region" {
  description = "Region AWS autorizada para el despliegue. Debe coincidir con la region activa del proveedor y no se deduce del nombre de una zona de disponibilidad."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = length(trimspace(var.expected_region)) > 0
    error_message = "La region esperada no puede ser una cadena vacia."
  }
}

variable "required_availability_zone_count" {
  description = "Cantidad minima de zonas de disponibilidad regionales, disponibles y sin opt-in que deben existir antes de crear subredes."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition = (
      var.required_availability_zone_count >= 1 &&
      var.required_availability_zone_count <= 10 &&
      floor(var.required_availability_zone_count) == var.required_availability_zone_count
    )
    error_message = "La cantidad requerida de zonas debe ser un entero entre 1 y 10."
  }
}