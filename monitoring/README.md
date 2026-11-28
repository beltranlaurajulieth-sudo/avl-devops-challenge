# Observabilidad

## Objetivo
Definir señales para monitorear la salud de Traccar y PostgreSQL.

## Indicadores

| Indicador | Qué monitorea | Validación |
|---|---|---|
| Disponibilidad | Respuesta HTTP de Traccar en puerto 8082 | Solicitud HTTP |
| Errores | Errores de aplicación y base de datos | Logs de Docker |
| Recursos | CPU y memoria de los contenedores | Docker stats |

## Alertas

Se considera una condición de alerta cuando:
- Traccar no responde por HTTP.
- PostgreSQL presenta errores de conexión.
- El consumo de CPU o memoria supera el umbral definido.

## Limitación
El laboratorio valida disponibilidad y recuperación mediante GitHub Actions. La integración de un servidor Grafana y alertas automáticas queda como evolución de la solución.
