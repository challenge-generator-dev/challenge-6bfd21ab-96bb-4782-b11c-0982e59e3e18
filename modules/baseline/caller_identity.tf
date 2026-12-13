# Fuente de datos de solo lectura: consulta AWS STS mediante las credenciales
# que ya utiliza el proveedor. No crea una identidad, un rol ni ningun otro
# recurso dentro de la cuenta.
#
# El account_id resultante se consume en la guarda de entorno para impedir que
# una configuracion preparada para una cuenta se aplique accidentalmente en
# otra. Mantener esta consulta separada permite que las pruebas sustituyan la
# respuesta de STS con override_data y ejerciten tanto el caso autorizado como
# el rechazo de una cuenta distinta.

data "aws_caller_identity" "current" {}