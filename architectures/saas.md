# Perfil arquitectónico: SaaS

Activa si existen organizaciones/clientes independientes, cuentas, planes o administración central.

## Descubrimiento
- tenant model y propiedad de datos;
- usuarios por organización;
- roles y permisos;
- invitaciones y onboarding;
- planes, límites, trial y ciclo de facturación;
- administración global y soporte;
- personalización por tenant;
- aislamiento, exportación y baja.

## Diseño
- estrategia multi-tenant justificada;
- tenant context confiable en backend;
- RBAC/ABAC según complejidad;
- límites de uso y cuotas;
- auditoría;
- jobs y notificaciones;
- suscripciones y webhooks idempotentes si hay billing;
- observabilidad por tenant sin fuga de datos.

## Pruebas críticas
- aislamiento cruzado;
- usuario sin permisos;
- cambio de plan/límite;
- cancelación y reactivación;
- duplicidad de webhooks;
- exportación y eliminación de tenant.
