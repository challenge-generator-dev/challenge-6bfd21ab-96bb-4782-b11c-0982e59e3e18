# Resuelve la region efectiva del proveedor AWS configurado para esta ejecucion.
# Es una consulta de solo lectura y no crea recursos ni fija una region nueva.
#
# La region se obtiene del contexto activo en lugar de duplicarla en cada modulo.
# Asi, la guarda de baseline puede comparar el destino real del plan con la
# region autorizada y las pruebas pueden simular una region inesperada sin
# modificar el provider ni las variables de red.

data "aws_region" "current" {}