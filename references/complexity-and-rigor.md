# Complejidad y niveles de rigor

## Complejidad

Evalúa de forma cualitativa y explica la evidencia.

- **SIMPLE:** un flujo principal, pocos roles, sin integraciones críticas, datos de bajo riesgo.
- **MODERATE:** varios módulos relacionados, autenticación, persistencia, algunas integraciones o permisos diferenciados.
- **COMPLEX:** múltiples dominios, multi-tenancy, pagos, sincronización, tiempo real, automatización compleja, alta concurrencia o varias integraciones.
- **CRITICAL:** seguridad o disponibilidad de alto impacto, datos especialmente sensibles, regulación estricta, operaciones financieras críticas o consecuencias físicas.

No uses solo cantidad de funciones como medida de complejidad.

## Niveles de rigor

### FAST
Adecuado para prueba de concepto y MVP de bajo riesgo.
- visión breve y alcance;
- decisiones técnicas mínimas;
- esquema de datos esencial;
- historias y criterios de aceptación prioritarios;
- pruebas del flujo principal;
- riesgos conocidos;
- despliegue sencillo.

No omitas seguridad básica, validación de entradas, secretos ni respaldo cuando haya datos reales.

### PROFESSIONAL
Adecuado para producto comercial.
- especificaciones por módulo;
- arquitectura y ADRs;
- roles y permisos;
- modelo de datos con restricciones;
- contratos de integración cuando proceda;
- pruebas unitarias e integración;
- observabilidad, backups y recuperación;
- documentación de instalación y despliegue;
- revisión de dependencias y seguridad.

### ENTERPRISE
Adecuado para sistemas complejos, regulados o críticos.
- todo lo anterior, con análisis de amenazas y controles formales;
- requisitos de disponibilidad, RTO/RPO y capacidad;
- contratos versionados y compatibilidad;
- pruebas de carga, resiliencia y propiedades cuando sean pertinentes;
- CI/CD con quality gates;
- auditoría y trazabilidad;
- gestión de cambios, migraciones y recuperación;
- revisión humana y aprobación de cambios de alto impacto.

## Selección

Recomienda el nivel más bajo que cubra los riesgos reales. Explica qué controles adicionales justificarían subirlo. No confundas ENTERPRISE con microservicios ni con más documentación: el rigor es verificabilidad y gobierno, no complejidad ornamental.
