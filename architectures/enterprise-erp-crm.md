# Perfil arquitectónico: ERP / CRM

## ERP
Identifica dominios como ventas, compras, inventario, almacenes, finanzas, facturación, producción, RR. HH. y reportes. Define propiedad de datos, procesos transaccionales y trazabilidad.

## CRM
Identifica contactos, empresas, oportunidades, pipeline, actividades, comunicaciones, asignaciones, automatizaciones y reportes.

## Reglas
- Mantén límites de módulos y fuente de verdad para cada entidad.
- Define estados y transiciones válidas.
- Usa auditoría para cambios críticos.
- Modela moneda, impuestos, unidades y zonas horarias explícitamente.
- Define permisos por acción y alcance.
- Evita duplicar reglas financieras entre módulos.
- Si hay múltiples empresas/sucursales, modela alcance y aislamiento.

## Pruebas
- invariantes de inventario y saldos;
- concurrencia en reservas/stock;
- permisos por sucursal;
- conciliación y trazabilidad;
- cierres y periodos;
- integridad referencial y migraciones.
