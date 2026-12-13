# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/baseline/environment_guard.tf` — La pieza p1 (validación temprana del contexto de ejecución, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/vpc.tf` — La pieza p2 (declaración y validación de una red base, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/public_subnets.tf` — La pieza p3 (despliegue repetible de subredes por zona, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/internet_gateway.tf` — La pieza p4 (habilitación declarativa de conectividad externa, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/default_route_table.tf` — La pieza p5 (administración controlada del enrutamiento por defecto, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/security_group.tf` — La pieza p6 (endurecimiento declarativo de acceso de red, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e agente-3)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de Infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial — objetivo: Configurar el entorno de Terraform para el aprovisionamiento de la infraestructura. — entregable (NO resolver): Baseline de Terraform versionado que valida cuenta, región y disponibilidad de zonas antes de aprovisionar.
- Fase 2: Aprovisionamiento de Red — objetivo: Aprovisionar la red necesaria para el servicio de notificaciones. — entregable (NO resolver): Módulo de red versionado y verificado, compuesto por VPC, subredes públicas, internet gateway y ruta de salida.
- Fase 3: Aprovisionamiento de Computo — objetivo: Aprovisionar el computo necesario para el servicio de notificaciones. — entregable (NO resolver): Módulo de cómputo versionado que crea un security group endurecido y una instancia de notificaciones verificable.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

resource "aws_instance" "notifications" {
  ami           = var.notifications_config.ami_id
  instance_type = var.notifications_config.instance_type
  key_name      = var.notifications_config.key_name

  tags = merge(var.notifications_config.common_tags, {
    Name = "notifications"
  })
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: variables.tf ===
# Configuracion de entrada de la raiz. La raiz compone modulos, pero no declara
# recursos de AWS; estos objetos mantienen separados los controles del entorno y
# los parametros propios del servicio de notificaciones.

variable "baseline_config" {
  description = "Controles de seguridad que deben cumplirse antes de aprovisionar la infraestructura del servicio."
  type = object({
    expected_account_id              = string
    expected_region                  = string
    required_availability_zone_count = optional(number, 2)
  })

  default = {
    expected_account_id              = "123456789012"
    expected_region                  = "us-east-1"
    required_availability_zone_count = 2
  }

  validation {
    condition     = can(regex("^[0-9]{12}$", var.baseline_config.expected_account_id))
    error_message = "expected_account_id debe ser el identificador de una cuenta AWS de exactamente 12 digitos."
  }

  validation {
    condition     = length(trimspace(var.baseline_config.expected_region)) > 0
    error_message = "expected_region no puede estar vacio."
  }

  validation {
    condition = (
      var.baseline_config.required_availability_zone_count >= 1 &&
      var.baseline_config.required_availability_zone_count <= 10 &&
      floor(var.baseline_config.required_availability_zone_count) == var.baseline_config.required_availability_zone_count
    )
    error_message = "required_availability_zone_count debe ser un numero entero entre 1 y 10."
  }
}

variable "notifications_config" {
  description = "Parametros de red, computo y etiquetado del servicio de notificaciones. Los identificadores external_* permiten probar un recurso de forma aislada; cuando son null, el modulo usa los recursos que el mismo compone."
  type = object({
    project     = optional(string, "notifications")
    environment = optional(string, "dev")

    vpc_cidr           = optional(string, "10.20.0.0/16")
    availability_zones = optional(list(string), ["us-east-1a", "us-east-1b"])

    # Fuente preferida para despliegues que necesitan fijar la zona de cada subred.
    public_subnets = optional(map(object({
      cidr_block        = string
      availability_zone = optional(string)
    })), {
      public_a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      public_b = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1b"
      }
    })

    # Alternativa compacta para composiciones que relacionan CIDR y zona por indice.
    public_subnet_cidrs    = optional(list(string), ["10.20.1.0/24", "10.20.2.0/24"])
    map_public_ip_on_launch = optional(bool, true)

    instance_type    = optional(string, "t3.micro")
    ami_id           = optional(string)
    key_name         = optional(string)
    root_volume_size = optional(number, 20)
    root_volume_type = optional(string, "gp3")
    allowed_ssh_cidr = optional(string)

    common_tags = optional(map(string), {})

    external_vpc_id              = optional(string)
    external_internet_gateway_id = optional(string)
    external_subnet_ids          = optional(list(string), [])
    external_public_subnet_ids   = optional(list(string), [])
    external_route_table_id      = optional(string)
    external_security_group_id   = optional(string)
  })

  default = {}

  validation {
    condition     = can(cidrhost(var.notifications_config.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 valido, por ejemplo 10.20.0.0/16."
  }

  validation {
    condition     = coalesce(var.notifications_config.root_volume_size, 0) >= 1
    error_message = "root_volume_size debe ser mayor o igual a 1 GiB."
  }

  validation {
    condition = (
      var.notifications_config.allowed_ssh_cidr == null ||
      can(cidrhost(var.notifications_config.allowed_ssh_cidr, 0))
    )
    error_message = "allowed_ssh_cidr debe ser null o un bloque CIDR valido; no se debe usar una regla SSH abierta sin una decision explicita."
  }
}

// === ARCHIVO: modules/baseline/variables.tf ===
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

// === ARCHIVO: modules/baseline/caller_identity.tf ===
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

// === ARCHIVO: modules/baseline/current_region.tf ===
# Resuelve la region efectiva del proveedor AWS configurado para esta ejecucion.
# Es una consulta de solo lectura y no crea recursos ni fija una region nueva.
#
# La region se obtiene del contexto activo en lugar de duplicarla en cada modulo.
# Asi, la guarda de baseline puede comparar el destino real del plan con la
# region autorizada y las pruebas pueden simular una region inesperada sin
# modificar el provider ni las variables de red.

data "aws_region" "current" {}

// === ARCHIVO: modules/baseline/availability_zones.tf ===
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

// === ARCHIVO: modules/baseline/environment_guard.tf ===
# Punto unico de control del contexto de ejecucion. No crea infraestructura
# administrada: conserva los hechos verificados y detiene el plan cuando la
# cuenta, la region o la capacidad de zonas no cumplen lo esperado.

resource "terraform_data" "environment_guard" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/vpc.tf ===
# VPC base del servicio de notificaciones. La validacion del CIDR vive en el
# recurso dueno para fallar durante el plan, antes de invocar al proveedor.

locals {
  network_base_tags = merge(
    var.common_tags == null ? {} : var.common_tags,
    {
      project     = var.project_name
      environment = var.environment
      Project     = var.project_name
      Environment = var.environment
    }
  )
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/public_subnets.tf ===
# Subredes publicas por zona. Si la raiz compone el modulo, vpc_id llega como
# null y se resuelve contra la VPC interna; si se inyecta, se usa tal cual para
# permitir pruebas aisladas sin crear una VPC real.

locals {
  requested_vpc_id = var.vpc_id
  resolved_vpc_id = (
    local.requested_vpc_id == null
    ? try(aws_vpc.notifications.id, "")
    : local.requested_vpc_id
  )
  subnet_availability_zones = [
    for subnet in var.public_subnets : subnet.availability_zone
  ]
}

resource "aws_subnet" "public" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/internet_gateway.tf ===
# Salida a Internet del servicio. El gateway se adjunta a la VPC inyectada o,
# en la composicion completa, a la VPC interna del modulo.

locals {
  internet_gateway_vpc_id = (
    var.vpc_id == null
    ? try(aws_vpc.notifications.id, "")
    : var.vpc_id
  )
}

resource "aws_internet_gateway" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/default_route_table.tf ===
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

// === ARCHIVO: modules/notifications/security_group.tf ===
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

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
# Pruebas de aceptacion de la fase 1. El proveedor se simula y los data sources
# se sobreescriben: no se requieren credenciales ni acceso de red.

mock_provider "aws" {
  mock_data "aws_caller_identity" {
    defaults = {
      account_id = "123456789012"
      arn        = "arn:aws:iam::123456789012:user/test"
      user_id    = "AIDATEST"
    }
  }

  mock_data "aws_region" {
    defaults = {
      name        = "us-east-1"
      description = "US East (N. Virginia)"
    }
  }

  mock_data "aws_availability_zones" {
    defaults = {
      id      = "us-east-1"
      names   = ["us-east-1a", "us-east-1b", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az2", "use1-az3"]
    }
  }
}

variables {
  expected_account_id              = "123456789012"
  expected_region                  = "us-east-1"
  required_availability_zone_count = 2
}

run "p1-acepta-contexto-esperado" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  assert {
    condition     = terraform_data.environment_guard.input.account_id == "123456789012"
    error_message = "El baseline debe conservar la cuenta verificada en su input."
  }

  assert {
    condition     = terraform_data.environment_guard.input.region == "us-east-1"
    error_message = "El baseline debe conservar la region verificada en su input."
  }

  assert {
    condition = (
      jsonencode(terraform_data.environment_guard.input.availability_zones) ==
      jsonencode(["us-east-1a", "us-east-1b", "us-east-1c"])
    )
    error_message = "El baseline debe exponer las tres zonas disponibles sin perder su orden."
  }
}

run "p1-rechaza-cuenta-distinta" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  override_data {
    target = data.aws_caller_identity.current
    values = {
      account_id = "222222222222"
    }
  }

  expect_failures = [
    terraform_data.environment_guard
  ]
}

run "p1-rechaza-region-distinta" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  override_data {
    target = data.aws_region.current
    values = {
      name = "eu-west-1"
    }
  }

  expect_failures = [
    terraform_data.environment_guard
  ]
}

run "p1-rechaza-zonas-insuficientes" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names = ["us-east-1a"]
    }
  }

  expect_failures = [
    terraform_data.environment_guard
  ]
}

run "p1-replan-sin-cambios" {
  command   = apply
  state_key = "baseline-replan"

  module {
    source = "../../modules/baseline"
  }

  assert {
    condition     = terraform_data.environment_guard.output.account_id == "123456789012"
    error_message = "El baseline aplicado debe conservar la cuenta en su salida persistida."
  }
}

run "p1-replan-sin-cambios-verifica-plan" {
  command   = plan
  state_key = "baseline-replan"

  module {
    source = "../../modules/baseline"
  }

  assert {
    condition = (
      terraform_data.environment_guard.output.account_id == "123456789012" &&
      terraform_data.environment_guard.output.region == "us-east-1" &&
      length(terraform_data.environment_guard.output.availability_zones) == 3
    )
    error_message = "Con el mismo contexto, el nuevo plan debe conservar el estado del baseline sin cambios."
  }
}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {}

variables {
  vpc_cidr     = "10.20.0.0/16"
  project_name = "notifications"
  environment  = "dev"

  common_tags = {
    project     = "notifications"
    environment = "dev"
    managed_by  = "terraform"
  }

  vpc_id = "vpc-01234567"

  public_subnets = {
    public-a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    public-b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  default_route_table_id = "rtb-01234567"
  internet_gateway_id    = "igw-01234567"

  service_port          = 8080
  allowed_ingress_cidrs = ["10.20.0.0/16"]
  egress_cidrs          = ["0.0.0.0/0"]
}

run "p2-crea-vpc-con-dns-y-etiquetas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe usar el bloque CIDR 10.20.0.0/16."
  }

  assert {
    condition = (
      aws_vpc.notifications.enable_dns_support == true &&
      aws_vpc.notifications.enable_dns_hostnames == true
    )
    error_message = "La VPC debe habilitar DNS support y DNS hostnames."
  }

  assert {
    condition = (
      try(aws_vpc.notifications.tags["project"], try(aws_vpc.notifications.tags["Project"], "")) == "notifications" &&
      try(aws_vpc.notifications.tags["environment"], try(aws_vpc.notifications.tags["Environment"], "")) == "dev"
    )
    error_message = "La VPC debe conservar las etiquetas de proyecto notifications y entorno dev."
  }
}

run "p2-rechaza-cidr-invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [aws_vpc.notifications]
}

run "p3-crea-subredes-en-zonas-distintas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    public_subnets = {
      public-a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      public-b = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1b"
      }
    }
  }

  assert {
    condition     = length(aws_subnet.public) == 2
    error_message = "Deben planificarse exactamente dos subredes públicas."
  }

  assert {
    condition = (
      aws_subnet.public["public-a"].cidr_block == "10.20.1.0/24" &&
      aws_subnet.public["public-a"].availability_zone == "us-east-1a" &&
      aws_subnet.public["public-a"].vpc_id == "vpc-01234567" &&
      aws_subnet.public["public-a"].map_public_ip_on_launch == true
    )
    error_message = "La subred public-a debe conservar CIDR, zona, VPC y asignación de IP pública."
  }

  assert {
    condition = (
      aws_subnet.public["public-b"].cidr_block == "10.20.2.0/24" &&
      aws_subnet.public["public-b"].availability_zone == "us-east-1b" &&
      aws_subnet.public["public-b"].vpc_id == "vpc-01234567" &&
      aws_subnet.public["public-b"].map_public_ip_on_launch == true
    )
    error_message = "La subred public-b debe conservar CIDR, zona, VPC y asignación de IP pública."
  }
}

run "p3-rechaza-zonas-duplicadas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    public_subnets = {
      public-a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      public-b = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1a"
      }
    }
  }

  expect_failures = [aws_subnet.public]
}

run "p3-rechaza-vpc-id-vacio" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id = ""
  }

  # El mismo identificador alimenta al gateway; ambas validaciones de red
  # deben detenerse antes de planificar sus recursos.
  expect_failures = [
    aws_subnet.public,
    aws_internet_gateway.notifications,
  ]
}

run "p4-asocia-gateway-a-la-vpc" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_internet_gateway.notifications.vpc_id == "vpc-01234567"
    error_message = "El internet gateway debe adjuntarse a vpc-01234567."
  }

  assert {
    condition     = try(aws_internet_gateway.notifications.tags["environment"], "") == "dev"
    error_message = "El internet gateway debe conservar las etiquetas comunes del entorno."
  }
}

run "p4-rechaza-vpc-id-vacio" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id = ""
  }

  expect_failures = [
    aws_subnet.public,
    aws_internet_gateway.notifications,
  ]
}

run "p5-enruta-trafico-saliente-al-gateway" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_default_route_table.notifications.default_route_table_id == "rtb-01234567"
    error_message = "La pieza debe adoptar la tabla de rutas indicada."
  }

  assert {
    condition     = length(aws_default_route_table.notifications.route) == 1
    error_message = "La tabla por defecto debe administrar una única ruta."
  }

  assert {
    condition = anytrue([
      for route in aws_default_route_table.notifications.route :
      route.cidr_block == "0.0.0.0/0" && route.gateway_id == "igw-01234567"
    ])
    error_message = "La ruta 0.0.0.0/0 debe dirigir el tráfico hacia igw-01234567."
  }

  assert {
    condition     = try(aws_default_route_table.notifications.tags["environment"], "") == "dev"
    error_message = "La tabla por defecto debe quedar etiquetada con las etiquetas comunes."
  }
}

run "p5-rechaza-gateway-id-invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    internet_gateway_id = "gateway-invalido"
  }

  expect_failures = [aws_default_route_table.notifications]
}

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {}

variables {
  vpc_cidr     = "10.20.0.0/16"
  project_name = "notifications"
  environment  = "dev"

  common_tags = {
    project     = "notifications"
    environment = "dev"
    managed_by  = "terraform"
  }

  vpc_id = "vpc-01234567"

  public_subnets = {
    public-a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    public-b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  default_route_table_id = "rtb-01234567"
  internet_gateway_id    = "igw-01234567"

  service_port          = 8080
  allowed_ingress_cidrs = ["10.20.0.0/16"]
  egress_cidrs          = ["0.0.0.0/0"]
}

run "p6-crea-sg-con-ingreso-restringido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id                = "vpc-01234567"
    service_port          = 8080
    allowed_ingress_cidrs = ["10.20.0.0/16"]
  }

  assert {
    condition     = aws_security_group.notifications.vpc_id == "vpc-01234567"
    error_message = "El security group debe crearse dentro de la VPC inyectada."
  }

  assert {
    condition     = length(aws_security_group.notifications.ingress) == 1
    error_message = "El security group debe tener una única regla de ingreso."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.notifications.ingress :
      rule.from_port == 8080 &&
      rule.to_port == 8080 &&
      rule.protocol == "tcp" &&
      contains(rule.cidr_blocks, "10.20.0.0/16") &&
      length(rule.cidr_blocks) == 1
    ])
    error_message = "El ingreso TCP 8080 debe quedar limitado a 10.20.0.0/16."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.notifications.ingress :
      !(rule.from_port <= 22 && rule.to_port >= 22 && contains(rule.cidr_blocks, "0.0.0.0/0"))
    ])
    error_message = "No debe existir una regla pública para el puerto 22."
  }
}

run "p6-rechaza-ssh-expuesto-a-internet" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    service_port          = 22
    allowed_ingress_cidrs = ["0.0.0.0/0"]
  }

  expect_failures = [aws_security_group.notifications]
}

run "p6-rechaza-puerto-invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    service_port = 65536
  }

  expect_failures = [aws_security_group.notifications]
}

// === ARCHIVO: modules/notifications/variables.tf ===
# Entradas del módulo de notificaciones. Las reglas de negocio se validan en el
# recurso que las implementa para que las pruebas aisladas conserven el mismo
# comportamiento que la composición completa.

# -----------------------------------------------------------------------------
# Identidad y etiquetado
# -----------------------------------------------------------------------------

variable "project" {
  description = "Nombre corto del proyecto usado para construir etiquetas y nombres de recursos."
  type        = string
  default     = "notifications"
}

variable "project_name" {
  description = "Alias del nombre del proyecto para composiciones que exponen un identificador descriptivo."
  type        = string
  default     = "notifications"
}

variable "environment" {
  description = "Entorno de despliegue, por ejemplo dev, qa o prod."
  type        = string
  default     = "dev"
}

variable "common_tags" {
  description = "Etiquetas comunes que se combinan, sin modificarlas, con las etiquetas de cada recurso."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Etiquetas adicionales que la composición puede propagar a todos los recursos del módulo."
  type        = map(string)
  default     = {}
}

# -----------------------------------------------------------------------------
# Red
# -----------------------------------------------------------------------------

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio de notificaciones."
  type        = string
  default     = "10.20.0.0/16"
}

variable "vpc_cidr_block" {
  description = "Alias del bloque CIDR de la VPC para mantener compatibilidad con composiciones externas."
  type        = string
  default     = "10.20.0.0/16"
}

variable "vpc_id" {
  description = "Identificador opcional de una VPC existente. Si se omite, se utiliza la VPC declarada por el módulo."
  type        = string
  default     = null
}

variable "public_subnets" {
  description = "Mapa de subredes públicas. Cada entrada declara su bloque CIDR y su zona de disponibilidad."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    "public-a" = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    "public-b" = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "public_subnet_map" {
  description = "Alias del mapa de subredes públicas para pruebas o composiciones que usan esa denominación."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    "public-a" = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    "public-b" = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad de referencia para composiciones que construyen el mapa de subredes externamente."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "internet_gateway_id" {
  description = "Identificador opcional de un internet gateway existente para pruebas aisladas del enrutamiento."
  type        = string
  default     = null
}

variable "default_route_table_id" {
  description = "Identificador opcional de la tabla de rutas por defecto que se desea administrar."
  type        = string
  default     = null
}

# -----------------------------------------------------------------------------
# Seguridad de red
# -----------------------------------------------------------------------------

variable "service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe tráfico."
  type        = number
  default     = 8080
}

variable "allowed_ingress_cidrs" {
  description = "Bloques CIDR autorizados para alcanzar el puerto del servicio."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ingress_cidrs" {
  description = "Alias de los CIDR de ingreso para facilitar la ejecución aislada del módulo."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "egress_cidrs" {
  description = "Bloques CIDR de destino permitidos para el tráfico saliente del servicio."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_egress_cidrs" {
  description = "Alias de los CIDR de egreso admitidos por la composición."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "security_group_ids" {
  description = "Security groups opcionales para asociar al cómputo durante pruebas aisladas."
  type        = list(string)
  default     = []
}

# -----------------------------------------------------------------------------
# Cómputo
# -----------------------------------------------------------------------------

variable "subnet_id" {
  description = "Subred opcional donde se ubicará el cómputo; si se omite, la composición selecciona una subred del módulo."
  type        = string
  default     = null
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizado por el servicio."
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI opcional para el cómputo. Un valor nulo permite que la composición resuelva la imagen por su cuenta."
  type        = string
  default     = null
}

variable "key_name" {
  description = "Nombre opcional del par de claves para acceso administrativo controlado."
  type        = string
  default     = null
}

variable "root_volume_size" {
  description = "Tamaño en GiB del volumen raíz del cómputo."
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raíz."
  type        = string
  default     = "gp3"
}

variable "root_volume_encrypted" {
  description = "Indica si el volumen raíz debe cifrarse en reposo."
  type        = bool
  default     = true
}

variable "metadata_http_tokens" {
  description = "Modo de tokens de IMDS; required obliga a utilizar IMDSv2."
  type        = string
  default     = "required"
}

variable "enable_detailed_monitoring" {
  description = "Habilita el monitoreo detallado de la instancia cuando la composición lo requiera."
  type        = bool
  default     = false
}

variable "associate_public_ip_address" {
  description = "Controla si el cómputo recibe una dirección IPv4 pública al lanzarse."
  type        = bool
  default     = false
}

variable "user_data" {
  description = "Script opcional de inicialización del cómputo, sin credenciales ni secretos embebidos."
  type        = string
  default     = null
}

// === ARCHIVO: modules/notifications/outputs.tf ===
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

// === ARCHIVO: environments/dev/terraform.tfvars ===
# Valores no secretos del entorno de desarrollo. Antes de ejecutar un plan real,
# reemplace la cuenta esperada por la cuenta AWS autorizada y verifique que la
# región coincida con la configuración efectiva del proveedor.

baseline_config = {
  expected_account_id              = "123456789012"
  expected_region                  = "us-east-1"
  required_availability_zone_count = 2
}

notifications_config = {
  project_name   = "notifications"
  environment    = "dev"
  vpc_cidr_block = "10.20.0.0/16"

  public_subnets = {
    "public-a" = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    "public-b" = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  service_port          = 8080
  allowed_ingress_cidrs = ["0.0.0.0/0"]
  egress_cidr_blocks    = ["0.0.0.0/0"]

  instance_type       = "t3.micro"
  root_volume_size_gb = 20

  common_tags = {
    Project     = "notifications"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

// === ARCHIVO: modules/baseline/outputs.tf ===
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

// === ARCHIVO: backend.tf ===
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

// === ARCHIVO: main.tf ===
# La raiz compone, no aprovisiona: baseline resuelve y valida el contexto de
# ejecucion, y notifications recibe ese contexto antes de crear red o computo.
# Cada recurso conserva su archivo de pieza dentro de modules/.

locals {
  baseline_settings = {
    expected_account_id = coalesce(
      try(var.baseline_config.expected_account_id, null),
      "123456789012"
    )
    expected_region = coalesce(
      try(var.baseline_config.expected_region, null),
      "us-east-1"
    )
    required_availability_zone_count = coalesce(
      try(var.baseline_config.required_availability_zone_count, null),
      2
    )
  }

  network_cidr = coalesce(
    try(var.notifications_config.vpc_cidr, null),
    "10.20.0.0/16"
  )

  network_zones = (
    try(var.notifications_config.availability_zones, null) != null
    ? var.notifications_config.availability_zones
    : ["us-east-1a", "us-east-1b"]
  )

  # Reparto determinista cuando el entorno no declara su propio mapa: una
  # subred publica por zona, con CIDR derivado del bloque de la VPC.
  fallback_public_subnets = {
    for index, zone in local.network_zones :
    "public-${index + 1}" => {
      cidr_block        = cidrsubnet(local.network_cidr, 8, index + 1)
      availability_zone = zone
    }
  }

  configured_public_subnets = try(var.notifications_config.public_subnets, null)
  configured_common_tags    = try(var.notifications_config.common_tags, null)
  configured_tags           = try(var.notifications_config.tags, null)
  configured_ingress_cidrs  = try(var.notifications_config.allowed_ingress_cidrs, null)
  configured_egress_cidrs   = try(var.notifications_config.egress_cidrs, null)

  notifications_settings = {
    project     = coalesce(try(var.notifications_config.project, null), "notifications")
    environment = coalesce(try(var.notifications_config.environment, null), "dev")

    vpc_cidr           = local.network_cidr
    availability_zones = local.network_zones
    public_subnets = (
      local.configured_public_subnets != null
      ? local.configured_public_subnets
      : local.fallback_public_subnets
    )

    service_port = coalesce(try(var.notifications_config.service_port, null), 8080)
    allowed_ingress_cidrs = (
      local.configured_ingress_cidrs != null
      ? local.configured_ingress_cidrs
      : ["0.0.0.0/0"]
    )
    egress_cidrs = (
      local.configured_egress_cidrs != null
      ? local.configured_egress_cidrs
      : ["0.0.0.0/0"]
    )

    instance_type = coalesce(try(var.notifications_config.instance_type, null), "t3.micro")
    ami_id        = try(var.notifications_config.ami_id, null)
    key_name      = try(var.notifications_config.key_name, null)

    root_volume_size = coalesce(try(var.notifications_config.root_volume_size, null), 20)
    root_volume_type = coalesce(try(var.notifications_config.root_volume_type, null), "gp3")
    root_volume_encrypted = (
      try(var.notifications_config.root_volume_encrypted, null) != null
      ? var.notifications_config.root_volume_encrypted
      : true
    )
    metadata_http_tokens = coalesce(
      try(var.notifications_config.metadata_http_tokens, null),
      "required"
    )
    enable_detailed_monitoring = (
      try(var.notifications_config.enable_detailed_monitoring, null) != null
      ? var.notifications_config.enable_detailed_monitoring
      : false
    )
    associate_public_ip_address = (
      try(var.notifications_config.associate_public_ip_address, null) != null
      ? var.notifications_config.associate_public_ip_address
      : false
    )
    user_data = try(var.notifications_config.user_data, null)
  }

  composed_common_tags = merge(
    {
      Project     = local.notifications_settings.project
      Environment = local.notifications_settings.environment
      ManagedBy   = "terraform"
    },
    local.configured_common_tags != null ? local.configured_common_tags : {}
  )
}

module "baseline" {
  source = "./modules/baseline"

  expected_account_id              = local.baseline_settings.expected_account_id
  expected_region                  = local.baseline_settings.expected_region
  required_availability_zone_count = local.baseline_settings.required_availability_zone_count
}

module "notifications" {
  source = "./modules/notifications"

  # El guard de baseline se evalua antes de planear red o computo: si la cuenta
  # o la region no son las esperadas, el plan se detiene en este punto.
  depends_on = [module.baseline]

  project      = local.notifications_settings.project
  project_name = local.notifications_settings.project
  environment  = local.notifications_settings.environment

  common_tags = merge(
    local.composed_common_tags,
    {
      ValidatedAccount = module.baseline.account_id
      ValidatedRegion  = module.baseline.region
    }
  )
  tags = local.configured_tags != null ? local.configured_tags : {}

  vpc_cidr           = local.notifications_settings.vpc_cidr
  vpc_cidr_block     = local.notifications_settings.vpc_cidr
  availability_zones = local.notifications_settings.availability_zones
  public_subnets     = local.notifications_settings.public_subnets

  service_port          = local.notifications_settings.service_port
  allowed_ingress_cidrs = local.notifications_settings.allowed_ingress_cidrs
  ingress_cidrs         = local.notifications_settings.allowed_ingress_cidrs
  egress_cidrs          = local.notifications_settings.egress_cidrs
  allowed_egress_cidrs  = local.notifications_settings.egress_cidrs

  instance_type               = local.notifications_settings.instance_type
  ami_id                      = local.notifications_settings.ami_id
  key_name                    = local.notifications_settings.key_name
  root_volume_size            = local.notifications_settings.root_volume_size
  root_volume_type            = local.notifications_settings.root_volume_type
  root_volume_encrypted       = local.notifications_settings.root_volume_encrypted
  metadata_http_tokens        = local.notifications_settings.metadata_http_tokens
  enable_detailed_monitoring  = local.notifications_settings.enable_detailed_monitoring
  associate_public_ip_address = local.notifications_settings.associate_public_ip_address
  user_data                   = local.notifications_settings.user_data
}

// === ARCHIVO: outputs.tf ===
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
```
