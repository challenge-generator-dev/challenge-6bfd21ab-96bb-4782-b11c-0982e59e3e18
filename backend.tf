# Estado remoto con configuracion parcial: el bucket y el perfil se inyectan
# en init con -backend-config para no atar el repositorio a una cuenta.
# Init real:
#   terraform init -backend-config="bucket=notifications-tfstate" -backend-config="profile=mi-perfil"
# En CI solo se valida: terraform init -backend=false

terraform {
  backend "s3" {
    key     = "notifications/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true

    # Bloqueo nativo del objeto de estado (Terraform >= 1.1): evita escrituras
    # concurrentes sin aprovisionar una tabla DynamoDB adicional.
    use_lockfile = true

    # Separa el estado de cada workspace bajo un prefijo comun del bucket.
    workspace_key_prefix = "notifications"
  }
}