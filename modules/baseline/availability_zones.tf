# Consulta unicamente zonas regionales que AWS reporta como disponibles y que
# no requieren una suscripcion opt-in. El filtro evita contar Local Zones o
# Wavelength Zones como si fueran zonas estandar aptas para cualquier subred.
#
# La consulta es de solo lectura. El orden y la cantidad de nombres devueltos se
# utilizan despues para verificar la capacidad minima del entorno y para ubicar
# las subredes publicas en zonas distintas, sin crear recursos en este archivo.

data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}