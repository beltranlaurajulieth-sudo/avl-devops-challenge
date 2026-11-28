# Informe de ejecución – AVL DevOps Challenge

## 1. Objetivo

Implementar y validar una solución de laboratorio para Traccar y PostgreSQL mediante automatización, infraestructura como código y pruebas de recuperación.

## 2. Resultados obtenidos

| Componente | Resultado |
|---|---|
| Estructura del repositorio | Validada |
| Configuración YAML | Validada |
| Terraform | Validado |
| Bucket S3 en LocalStack | 4 recursos creados |
| Traccar | Respuesta HTTP validada |
| PostgreSQL | Servicio operativo |
| Backup PostgreSQL | Generado y validado |
| Restauración PostgreSQL | Ejecutada en base independiente |
| Aprobación manual production | Validada |
| Observabilidad | Estrategia documentada |

## 3. Automatización

Se implementó un workflow de GitHub Actions que ejecuta validaciones de archivos, configuración, Terraform y servicios.

Se configuró un GitHub Environment llamado `production` que requiere aprobación manual.

## 4. Respaldo y recuperación

Se generó un respaldo lógico de PostgreSQL mediante `pg_dump`. Posteriormente, se creó una base de datos independiente y se recuperó el contenido mediante `psql`.

La consulta de la tabla `tc_users` permitió verificar que la restauración se ejecutó correctamente.

## 5. Limitaciones identificadas

- LocalStack se utilizó como alternativa a Floci.
- El almacenamiento del emulador es temporal dentro de GitHub Actions.
- Solo se aplicó infraestructura S3 en Dev.
- No se implementó la promoción de una misma imagen SHA entre Dev, UAT y Prod.
- No se realizó un despliegue real en producción.
- Grafana y las alertas automáticas quedaron como trabajo futuro.
- No se ejecutó una prueba formal de rollback en menos de cinco minutos.

## 6. Mejoras futuras

- Implementar promoción de artefactos entre ambientes.
- Configurar infraestructura persistente y estado remoto de Terraform.
- Integrar gestión centralizada de secretos.
- Desplegar Grafana y alertas automáticas.
- Implementar pruebas de rollback.
- Configurar almacenamiento persistente para respaldos.

## 7. Conclusión

El laboratorio permitió demostrar automatización de validaciones, uso de infraestructura como código, ejecución de servicios, pruebas de respaldo y recuperación, y aprobación manual para producción.

Las limitaciones y funcionalidades pendientes se documentaron para distinguir los resultados comprobados de las mejoras propuestas.
