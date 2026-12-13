# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de Infraestructura con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / Terraform sobre AWS |
| Patron arquitectonico | Infraestructura como código modular con raíz de composición, módulos baseline y notifications, un archivo Terraform por recurso de práctica, validaciones en el recurso dueño, estado remoto S3 y CI sin apply |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración Inicial**: Baseline de Terraform versionado que valida cuenta, región y disponibilidad de zonas antes de aprovisionar.
- **Fase 2 — Aprovisionamiento de Red**: Módulo de red versionado y verificado, compuesto por VPC, subredes públicas, internet gateway y ruta de salida.
- **Fase 3 — Aprovisionamiento de Computo**: Módulo de cómputo versionado que crea un security group endurecido y una instancia de notificaciones verificable.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/baseline/environment_guard.tf` — La pieza p1 (validación temprana del contexto de ejecución, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/vpc.tf` — La pieza p2 (declaración y validación de una red base, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/public_subnets.tf` — La pieza p3 (despliegue repetible de subredes por zona, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/internet_gateway.tf` — La pieza p4 (habilitación declarativa de conectividad externa, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/default_route_table.tf` — La pieza p5 (administración controlada del enrutamiento por defecto, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/security_group.tf` — La pieza p6 (endurecimiento declarativo de acceso de red, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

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

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (23)

- `versions.tf`
- `providers.tf`
- `variables.tf`
- `modules/baseline/variables.tf`
- `modules/baseline/caller_identity.tf`
- `modules/baseline/current_region.tf`
- `modules/baseline/availability_zones.tf`
- `modules/baseline/environment_guard.tf`
- `modules/notifications/vpc.tf`
- `modules/notifications/public_subnets.tf`
- `modules/notifications/internet_gateway.tf`
- `modules/notifications/default_route_table.tf`
- `modules/notifications/security_group.tf`
- `tests/acceptance/f1.tftest.hcl`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `modules/notifications/variables.tf`
- `modules/notifications/outputs.tf`
- `environments/dev/terraform.tfvars`
- `modules/baseline/outputs.tf`
- `backend.tf`
- `main.tf`
- `outputs.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `.` (ausente)
- `.github` (ausente)
- `.github/workflows` (ausente)
- `scripts` (ausente)
- `environments` (presente)
- `environments/dev` (presente)
- `modules` (presente)
- `modules/baseline` (presente)
- `modules/notifications` (presente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/notifications validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **Infraestructura como código modular con raíz de composición, módulos baseline y notifications, un archivo Terraform por recurso de práctica, validaciones en el recurso dueño, estado remoto S3 y CI sin apply**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e agente-3)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
