# AVL DevOps Challenge

## 1. Descripción
Implementación de una solución de despliegue y automatización para Traccar utilizando PostgreSQL como base de datos.

## 2. Objetivo
Diseñar una estrategia de despliegue para tres ambientes:
- Development (Dev)
- User Acceptance Testing (UAT)
- Production (Prod)

La solución contempla automatización CI/CD, infraestructura como código, observabilidad, respaldo y recuperación.

## 3. Arquitectura prevista

- Traccar: aplicación de seguimiento GPS.
- PostgreSQL: almacenamiento persistente de datos.
- GitHub: control de versiones.
- GitHub Actions: automatización de pipelines.
- Terraform/OpenTofu: infraestructura como código.
- Floci: emulación de servicios AWS, sujeta a disponibilidad de recursos.
- Grafana: visualización y monitoreo.

## 4. Seguridad
- Las credenciales se gestionan mediante variables de entorno y secretos.
- Los archivos con información sensible no se publican en Git.
- Se utiliza `.env.example` como plantilla de configuración.

## 5. Observabilidad
Se contempla monitoreo de:
- Disponibilidad de los servicios.
- Errores de aplicación.
- Uso de recursos.

## 6. Estructura del repositorio

- `app/`: configuración de Traccar y PostgreSQL.
- `docs/`: documentación y decisiones técnicas.
- `monitoring/`: configuración de observabilidad.
- `terraform/`: infraestructura como código.
- `.github/`: automatización CI/CD.

## 7. Estado del proyecto

- [x] Estructura inicial del repositorio.
- [x] Configuración base de PostgreSQL.
- [x] Configuración de Traccar con PostgreSQL.
- [x] Protección de archivos sensibles.
- [ ] Validación del despliegue.
- [ ] Automatización CI/CD.
- [ ] Infraestructura como código.
- [ ] Observabilidad.
- [ ] Respaldo y recuperación.
- [ ] Pruebas de despliegue y rollback.

## 8. Consideraciones del entorno
El equipo disponible cuenta con 4 GB de RAM. Por esta razón, se priorizarán alternativas ligeras y servicios accesibles desde navegador, documentando las limitaciones técnicas encontradas.
