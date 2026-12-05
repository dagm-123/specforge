# Perfil arquitectónico: E-commerce

Evalúa catálogo, variantes, inventario, precios, promociones, carrito, checkout, pagos, pedidos, devoluciones, envíos y administración.

## Reglas de dominio
- El precio del pedido debe quedar como snapshot; no depender del precio actual del catálogo.
- Modela estados de pedido y pago por separado.
- No marques un pedido como pagado solo por redirección del navegador; verifica el proveedor.
- Usa idempotencia para operaciones de pago y webhooks.
- Define reserva/liberación de inventario y concurrencia.
- Registra descuentos, impuestos, moneda y costos de envío de forma trazable.
- Protege datos de compradores y credenciales de pago.

## Pruebas
- stock insuficiente y compras simultáneas;
- pago aprobado, rechazado, pendiente y duplicado;
- webhook repetido o tardío;
- cancelación, devolución y reembolso;
- cálculo de total y descuentos;
- permisos administrativos.
