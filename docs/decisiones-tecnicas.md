# Registro de decisiones técnicas

## 1. Objetivo
Implementar una solución de despliegue de Traccar con PostgreSQL en los ambientes Dev, UAT y Prod.

## 2. Herramientas previstas
- Git y GitHub: control de versiones.
- GitHub Actions: automatización CI/CD.
- Terraform u OpenTofu: infraestructura como código.
- Floci: emulación local de servicios AWS, si los recursos lo permiten.
- PostgreSQL: base de datos.
- Grafana: observabilidad y visualización de métricas.

## 3. Restricciones del entorno
El equipo de desarrollo dispone de 4 GB de RAM. Por esta razón, se priorizarán herramientas ligeras y servicios accesibles desde navegador. Se evitarán instalaciones locales pesadas.

## 4. Estrategia
Se priorizará conseguir un despliegue funcional y verificable, documentando las alternativas utilizadas cuando una herramienta no pueda ejecutarse en el entorno disponible.

## 5. Seguridad
No se almacenarán contraseñas, tokens ni credenciales en el repositorio. Se utilizarán secretos y variables de entorno.

## 6. Estado
Estructura inicial del repositorio creada. Implementación pendiente.
