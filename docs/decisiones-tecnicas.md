# Decisiones técnicas – AVL DevOps Challenge

## 1. Objetivo

Implementar una solución de laboratorio para automatizar validaciones, desplegar Traccar con PostgreSQL y comprobar respaldos y recuperación de datos.

## 2. Tecnologías seleccionadas

| Tecnología | Uso |
|---|---|
| GitHub | Control de versiones |
| GitHub Actions | Integración continua y automatización |
| Docker Compose | Orquestación de Traccar y PostgreSQL |
| Terraform | Infraestructura como código |
| LocalStack | Emulación del servicio AWS S3 |
| PostgreSQL | Base de datos |
| Traccar | Aplicación de seguimiento GPS |

## 3. Decisiones de arquitectura

- Se utiliza Docker Compose para ejecutar Traccar y PostgreSQL.
- PostgreSQL utiliza un volumen persistente dentro del entorno Docker.
- Traccar espera a que PostgreSQL esté saludable antes de iniciar.
- Terraform administra un bucket S3 de laboratorio con versionamiento, cifrado y bloqueo de acceso público.
- Se utiliza LocalStack en GitHub Actions para evitar costos de infraestructura real.

## 4. Seguridad

- Las credenciales de laboratorio se suministran mediante variables de entorno.
- Se excluyen archivos `.env` del repositorio mediante `.gitignore`.
- Se proporciona `.env.example` como plantilla.
- Las credenciales de prueba de Terraform se utilizan exclusivamente con LocalStack.

## 5. Respaldo y recuperación

Se implementó una prueba automatizada que:
1. Genera un respaldo lógico mediante `pg_dump`.
2. Comprueba que el archivo no esté vacío.
3. Crea una base de datos independiente.
4. Recupera el respaldo mediante `psql`.
5. Comprueba la existencia y consulta de la tabla de usuarios.

## 6. CI/CD y aprobación

GitHub Actions ejecuta validaciones de estructura, YAML y Terraform. También comprueba el despliegue de Traccar y PostgreSQL.

Se configuró un GitHub Environment llamado `production` con aprobación manual y se comprobó el flujo de autorización.

La promoción de una misma imagen entre Dev, UAT y Prod y el despliegue real en esos ambientes quedan pendientes.

## 7. Limitaciones y mejoras futuras

- LocalStack sustituye a Floci por simplicidad del laboratorio.
- El almacenamiento de LocalStack en GitHub Actions es temporal.
- No se implementó todavía un pipeline completo de promoción Dev-UAT-Prod.
- La estrategia de observabilidad está documentada, pero Grafana y las alertas automáticas no están desplegados.
- Se propone incorporar almacenamiento remoto de estado Terraform, gestión centralizada de secretos y monitoreo con Grafana.

## 8. Conclusión

La solución demuestra automatización de validaciones, infraestructura como código, ejecución de servicios, respaldo y recuperación de PostgreSQL y control de aprobación para producción.
