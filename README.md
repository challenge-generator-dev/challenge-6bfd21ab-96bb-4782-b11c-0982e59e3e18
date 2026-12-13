# Aprovisionamiento de Infraestructura con Terraform

El objetivo de este reto es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform. El sistema debe ser capaz de desplegar la infraestructura en AWS de manera eficiente y versionada.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform sobre AWS
- **Version:** Terraform 1.9.8, AWS Provider ~> 5.0

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial

**Objetivo:** Configurar el entorno de Terraform para el aprovisionamiento de la infraestructura.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Materializa la configuración inicial en la pieza p1; required_version, required_providers, provider y backend son configuración de soporte, no piezas.
- Fija una versión de Terraform compatible con terraform_data y una versión explícita del proveedor AWS.
- Sustituye la comprobación manual del entorno por pruebas con data sources controlados y proveedor AWS simulado.
- La fase termina cuando los casos de p1 pasan sin credenciales ni llamadas a una cuenta AWS real.

**Entregable:** Baseline de Terraform versionado que valida cuenta, región y disponibilidad de zonas antes de aprovisionar.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de variables en Terraform.
- Configuración de proveedores en Terraform.

</details>

### Fase 2: Aprovisionamiento de Red

**Objetivo:** Aprovisionar la red necesaria para el servicio de notificaciones.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa p2, p3, p4 y p5 como dueños independientes de sus recursos; cada recurso debe residir en su propio archivo.
- La composición solo conecta identificadores mediante entradas y salidas: vpc_id, default_route_table_id e internet_gateway_id; no dupliques recursos entre piezas.
- Las subredes públicas usan la tabla de rutas por defecto administrada por p5, por lo que no se requieren asociaciones explícitas adicionales.
- Verifica los casos con planes y apply sobre un proveedor AWS simulado; un apply contra AWS real no es criterio de aceptación.

**Entregable:** Módulo de red versionado y verificado, compuesto por VPC, subredes públicas, internet gateway y ruta de salida.

<details>
<summary>Pistas de conocimiento</summary>

- Creación de recursos de red en Terraform.
- Uso de módulos en Terraform para reutilizar configuraciones.

</details>

### Fase 3: Aprovisionamiento de Computo

**Objetivo:** Aprovisionar el computo necesario para el servicio de notificaciones.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa p6 y p7 en archivos independientes; la instancia recibe subnet_id y security_group_ids como entradas, sin volver a declarar la red.
- Mantén fuera de la pieza la composición de módulos y la selección de credenciales o perfiles AWS.
- Valida los controles de seguridad y los errores con proveedor AWS simulado, incluyendo IMDSv2, cifrado y restricciones de ingreso.
- La fase termina cuando los casos de p6 y p7 demuestran tanto la configuración esperada como el rechazo de entradas inseguras.

**Entregable:** Módulo de cómputo versionado que crea un security group endurecido y una instancia de notificaciones verificable.

<details>
<summary>Pistas de conocimiento</summary>

- Creación de recursos de computo en Terraform.
- Uso de módulos en Terraform para reutilizar configuraciones.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y cómo se utiliza para aprovisionar infraestructura?
- **paraQueSirve**: ¿Para qué sirve aprovisionar la red y el computo con Terraform?
- **comoSeUsa**: ¿Cómo se usa Terraform para crear y aplicar configuraciones de red y computo?
- **erroresComunes**: ¿Cuáles son los errores comunes al aprovisionar infraestructura con Terraform y cómo se pueden evitar?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de infraestructura con Terraform y cómo se pueden justificar?

## Criterios de Evaluacion

- Configuración inicial de Terraform lista para el aprovisionamiento.
- Configuración de red aprovisionada en AWS.
- Configuración de computo aprovisionada en AWS.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial | validación temprana del contexto de ejecución | `modules/baseline/environment_guard.tf:terraform_data.environment_guard` | Un contexto con la cuenta, región y cantidad mínima de zonas esperadas produce un baseline reaplicable sin cambios.; Una cuenta o región distinta, o una cantidad insuficiente de zonas, detiene el plan antes de crear infraestructura. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de Red | declaración y validación de una red base | `modules/notifications/vpc.tf:aws_vpc.notifications` | La red contiene una VPC con DNS, subredes en zonas de disponibilidad distintas, un internet gateway adjunto y una ruta IPv4 de salida.; Los CIDR inválidos, las zonas duplicadas y los identificadores de VPC o gateway inválidos se rechazan sin planificar recursos parciales. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de Red | despliegue repetible de subredes por zona | `modules/notifications/public_subnets.tf:aws_subnet.public` | La red contiene una VPC con DNS, subredes en zonas de disponibilidad distintas, un internet gateway adjunto y una ruta IPv4 de salida.; Los CIDR inválidos, las zonas duplicadas y los identificadores de VPC o gateway inválidos se rechazan sin planificar recursos parciales. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de Red | habilitación declarativa de conectividad externa | `modules/notifications/internet_gateway.tf:aws_internet_gateway.notifications` | La red contiene una VPC con DNS, subredes en zonas de disponibilidad distintas, un internet gateway adjunto y una ruta IPv4 de salida.; Los CIDR inválidos, las zonas duplicadas y los identificadores de VPC o gateway inválidos se rechazan sin planificar recursos parciales. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de Red | administración controlada del enrutamiento por defecto | `modules/notifications/default_route_table.tf:aws_default_route_table.notifications` | La red contiene una VPC con DNS, subredes en zonas de disponibilidad distintas, un internet gateway adjunto y una ruta IPv4 de salida.; Los CIDR inválidos, las zonas duplicadas y los identificadores de VPC o gateway inválidos se rechazan sin planificar recursos parciales. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento de Computo | endurecimiento declarativo de acceso de red | `modules/notifications/security_group.tf:aws_security_group.notifications` | El security group solo admite el puerto del servicio desde CIDR autorizados y nunca SSH abierto a internet.; La instancia usa una AMI, tipo, subred y security group válidos, exige IMDSv2 y cifra su volumen raíz. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento de Computo | aprovisionamiento seguro y validado de cómputo | — | El security group solo admite el puerto del servicio desde CIDR autorizados y nunca SSH abierto a internet.; La instancia usa una AMI, tipo, subred y security group válidos, exige IMDSv2 y cifra su volumen raíz. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
