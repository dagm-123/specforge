# Principios de arquitectura

## Selección proporcional

Empieza por el diseño más sencillo que cumpla requisitos actuales y previsibles. Evalúa:
- límites de dominio;
- complejidad de despliegue;
- escala y concurrencia;
- consistencia de datos;
- latencia;
- tolerancia a fallos;
- capacidades del equipo;
- costos operativos;
- portabilidad y dependencia de proveedor.

## Patrones posibles

- **Monolito modular:** buen punto de partida para muchos productos; módulos con límites claros.
- **Microservicios:** solo cuando hay necesidad demostrable de despliegue, escalado, autonomía o aislamiento por dominio.
- **Serverless:** útil para cargas variables y servicios administrados; evalúa cold starts, límites y dependencia del proveedor.
- **Event-driven:** útil para desacoplamiento y procesos asíncronos; define idempotencia, orden, reintentos y dead-letter.
- **CQRS:** solo si lecturas/escrituras tienen necesidades realmente distintas.
- **Offline-first:** define resolución de conflictos, sincronización, colas locales y seguridad del dispositivo.
- **Multi-tenant:** selecciona aislamiento por tenant (compartido con tenant_id, esquema o base separada) según riesgo, costo y requisitos.

## Modularidad

Para cada módulo define:
- responsabilidad;
- datos que posee;
- interfaces públicas;
- dependencias permitidas;
- eventos emitidos/consumidos;
- reglas de autorización;
- pruebas de contrato o integración.

Evita dependencias circulares y acceso directo a tablas internas de otros módulos.

## Decisiones arquitectónicas

Registra decisiones relevantes en ADR con contexto, opciones, decisión, consecuencias y estado. No registres cada detalle trivial.

## Stack tecnológico

Compara opciones usando:
- requisitos funcionales y no funcionales;
- experiencia del equipo;
- madurez y soporte;
- ecosistema y seguridad;
- costo total;
- despliegue y operación;
- compatibilidad con sistemas existentes.

Separa stack confirmado por el usuario de recomendación del agente.
