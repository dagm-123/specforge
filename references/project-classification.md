# Clasificación de proyectos

## Dimensiones de clasificación

Clasifica cada proyecto en varias dimensiones; no lo fuerces a una sola etiqueta.

### Forma de producto
- Web app / PWA
- Aplicación móvil nativa o multiplataforma
- Escritorio
- API / SDK / plataforma de desarrolladores
- E-commerce
- Marketplace
- SaaS / sistema multiempresa
- ERP / CRM / sistema interno
- Automatización / workflow
- IA / RAG / agentes
- Videojuego / experiencia interactiva
- IoT / edge / hardware
- Extensión / plugin
- Híbrido

### Patrón dominante
- CRUD y gestión de datos
- Transaccional
- Workflow / aprobación
- Colaborativo
- Tiempo real
- Offline-first / sincronización
- Data-intensive / analítica
- Event-driven
- IA asistiva
- Multiagente
- Integración / middleware

### Dominio
Identifica requisitos propios de comercio, finanzas, salud, educación, logística, recursos humanos, marketing, contenido, legal, manufactura u otros. No presupongas cumplimiento regulatorio: identifica jurisdicción, datos y obligaciones que deben verificarse.

## Método

1. Extrae sustantivos de dominio, actores, verbos de negocio y resultados.
2. Identifica el canal principal y los sistemas externos.
3. Asigna categoría primaria y hasta cuatro perfiles secundarios relevantes.
4. Explica la clasificación en lenguaje sencillo.
5. Si el proyecto combina categorías, define cuál gobierna el modelo de datos y cuál aporta capacidades.
6. Si no encaja, crea un perfil específico basado en requisitos y registra la razón.

## Señales de clasificación

- Múltiples organizaciones con datos separados, planes y administración → SaaS multi-tenant.
- Vendedores independientes, catálogo agregado, comisiones y liquidaciones → marketplace.
- Catálogo, carrito, checkout, pedidos y pagos → e-commerce.
- Asientos contables, inventario, compras, ventas y operaciones integradas → ERP.
- Contactos, oportunidades, actividades y pipeline → CRM.
- Agentes que planifican/usan herramientas/entregan resultados → sistema de agentes.
- Disparadores, condiciones, acciones, reintentos y ejecución programada → automatización.
- Estados compartidos, presencia, colaboración o mensajes inmediatos → tiempo real.
- Operación sin conexión y sincronización posterior → offline-first.

## Resultado esperado

Documenta:
- categoría primaria;
- categorías secundarias;
- patrón dominante;
- dominio y jurisdicción relevante;
- canales/plataformas;
- sistemas externos;
- clasificación alternativa considerada;
- nivel de confianza y datos faltantes.
