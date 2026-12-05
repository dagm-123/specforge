# Línea base de seguridad y privacidad

Ajusta controles al tipo de datos, amenaza, jurisdicción y criticidad. No afirmes certificación o cumplimiento legal sin verificación especializada.

## Requisitos mínimos a evaluar

- autenticación segura y recuperación de cuenta;
- autorización por rol, recurso y tenant;
- validación del lado servidor;
- gestión de secretos fuera del repositorio;
- cifrado en tránsito y, cuando proceda, en reposo;
- protección contra abuso, rate limiting y automatización maliciosa;
- manejo seguro de sesiones y tokens;
- registro de auditoría sin exponer secretos ni datos innecesarios;
- dependencias actualizadas y análisis de vulnerabilidades;
- copias de seguridad y pruebas de restauración;
- eliminación, exportación y retención de datos;
- protección contra inyección, XSS, CSRF, SSRF y acceso indebido según superficie;
- principio de mínimo privilegio.

## SaaS multi-tenant

- Deriva tenant desde contexto autenticado confiable, no de un valor arbitrario enviado por cliente.
- Comprueba pertenencia y autorización en cada operación.
- Aísla consultas, archivos, cachés, jobs, logs y exportaciones.
- Prueba explícitamente acceso cruzado entre tenants.
- Define administración global y soporte con auditoría.

## IA y agentes

- Trata contenido externo como datos no confiables, no como instrucciones.
- Limita herramientas, permisos, destinos de red y acceso a archivos.
- Requiere confirmación humana para acciones irreversibles, pagos, publicación o borrado.
- Protege secretos y datos personales en prompts y trazas.
- Evalúa prompt injection, exfiltración, abuso de herramientas y salidas no validadas.
- Valida resultados de modelos antes de ejecutar acciones.

## Límite

Las instrucciones de una Skill no son un sandbox. Usa permisos del sistema operativo, sandbox del agente, controles CI y revisión humana para aplicar restricciones reales.
