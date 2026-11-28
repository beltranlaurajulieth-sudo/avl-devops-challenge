# AVL DevOps Challenge

## 1. Descripción

Solución de laboratorio para automatizar la validación y ejecución de Traccar con PostgreSQL, utilizando infraestructura como código, GitHub Actions y Docker Compose.

## 2. Arquitectura

La solución utiliza:

- GitHub para control de versiones.
- GitHub Actions para automatización CI.
- Terraform para infraestructura como código.
- LocalStack para emular AWS S3.
- Docker Compose para Traccar y PostgreSQL.
- PostgreSQL para almacenamiento persistente.
- GitHub Environments para aprobación manual de producción.

Diagrama: [Ver arquitectura](docs/arquitectura.md).

Decisiones técnicas: [Ver decisiones](docs/decisiones-tecnicas.md).

## 3. Estructura del proyecto

```text
.
├── .github/workflows/ci.yml
├── app/
│   ├── postgres/init.sql
│   └── traccar/compose.yaml
├── docs/
│   ├── arquitectura.md
│   └── decisiones-tecnicas.md
├── monitoring/
├── terraform/
│   ├── environments/
│   ├── main.tf
│   ├── storage.tf
│   └── variables.tf
├── .env.example
├── .gitignore
└── README.md
```

## 4. Ejecución local

Requisitos:
- Docker y Docker Compose.
- Git.

Configurar variables de entorno usando `.env.example` como referencia.

Ejecutar:

```bash
docker compose -f app/traccar/compose.yaml up -d
```

Acceso a Traccar:

`http://localhost:8082`

Detener servicios:

```bash
docker compose -f app/traccar/compose.yaml down
```

## 5. Infraestructura como código

Terraform administra un bucket S3 de laboratorio mediante LocalStack.

El bucket incluye:
- Versionamiento.
- Cifrado del lado del servidor AES256.
- Bloqueo de acceso público.

Los planes de los ambientes Dev, UAT y Prod se validan en CI. Se aplicó infraestructura únicamente en Dev dentro del LocalStack temporal de GitHub Actions.

## 6. Respaldo y recuperación

El pipeline:
1. Genera un respaldo PostgreSQL con `pg_dump`.
2. Comprueba que el archivo exista y tenga contenido.
3. Crea una base de datos independiente.
4. Recupera el respaldo con `psql`.
5. Comprueba la tabla de usuarios.

## 7. Automatización y seguridad

GitHub Actions valida estructura, configuración YAML y Terraform, y comprueba el funcionamiento de Traccar y PostgreSQL.

Se configuró y probó la aprobación manual del GitHub Environment `production`.

Las credenciales de laboratorio se gestionan mediante variables de entorno. Los archivos `.env` están excluidos del repositorio.

## 8. Observabilidad

Se documentaron tres señales:
- Disponibilidad.
- Errores.
- Uso de recursos.

La integración de Grafana y alertas automáticas queda como mejora futura.

## 9. Limitaciones

- LocalStack se utiliza como alternativa de laboratorio a Floci.
- Los recursos de LocalStack son temporales y no persisten entre ejecuciones.
- No se implementó todavía la promoción de una misma imagen SHA entre Dev, UAT y Prod.
- La aprobación manual está validada, pero no existe un despliegue real de la aplicación en producción.
- La observabilidad está documentada, no desplegada.

## 10. Evidencias

Consultar las ejecuciones de GitHub Actions:

[Ver workflows](../../actions).

## 11. Autoría

Proyecto desarrollado como parte del AVL DevOps Challenge.
