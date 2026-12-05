# Contratos, APIs e integraciones

## Cuándo formalizar

Usa contratos cuando haya:
- frontend/backend independientes;
- API pública o consumida por terceros;
- integración con proveedor;
- servicios separados;
- eventos asíncronos;
- SDK o generación de clientes.

Herramientas posibles: OpenAPI para HTTP, JSON Schema para datos, AsyncAPI para eventos y TypeSpec como lenguaje de modelado si el equipo lo adopta. No son obligatorias en todos los proyectos.

## Cada operación debe definir

- propósito;
- método y ruta o canal;
- autenticación/autorización;
- parámetros y esquemas;
- respuestas exitosas;
- errores y códigos;
- validaciones;
- idempotencia cuando corresponda;
- límites, paginación y ordenamiento;
- versionado y compatibilidad;
- ejemplos no sensibles.

## Integraciones externas

Documenta:
- proveedor y entorno;
- credenciales requeridas (nunca sus valores);
- límites y cuotas;
- timeouts;
- reintentos con backoff;
- idempotencia;
- webhooks y verificación de firma;
- estados de fallo;
- reconciliación;
- modo sandbox;
- estrategia ante indisponibilidad.

No inventes endpoints, capacidades, precios ni límites de proveedores. Verifica documentación oficial cuando el usuario autorice investigación o cuando la decisión dependa de información vigente.
