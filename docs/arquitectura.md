
# Arquitectura de la solución

## 1. Diagrama

```mermaid
flowchart TD
    A[Desarrollador] --> B[GitHub Repository]
    B --> C[GitHub Actions CI]
    C --> D[Validación YAML y Terraform]
    D --> E[Terraform]
    E --> F[LocalStack - S3]
    C --> G[Docker Compose]
    G --> H[Traccar]
    G --> I[PostgreSQL]
    I --> J[Backup SQL]
    J --> K[Base de datos de restauración]
    C --> L[Aprobación manual]
    L --> M[Environment production]
```

## 2. Componentes

- GitHub: control de versiones.
- GitHub Actions: automatización y validación.
- Terraform: infraestructura como código.
- LocalStack: emulación del servicio S3.
- Docker Compose: ejecución de Traccar y PostgreSQL.
- PostgreSQL: almacenamiento de datos.
- Backup SQL: respaldo y prueba de restauración.
- GitHub Environment: control de aprobación manual.

## 3. Consideraciones

LocalStack se ejecuta como servicio temporal dentro del workflow de GitHub Actions. Los recursos creados no son persistentes entre ejecuciones.

La aprobación de producción está configurada y validada, pero no existe todavía un despliegue real de la aplicación en producción.

La observabilidad está documentada como estrategia; la integración de Grafana queda pendiente.
