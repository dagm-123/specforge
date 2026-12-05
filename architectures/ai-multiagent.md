# Perfil arquitectónico: IA, RAG y multiagentes

No asumas que múltiples agentes son necesarios. Compara primero un flujo determinista, un único agente con herramientas y una arquitectura multiagente.

## Descubrimiento
- tarea y resultado esperado;
- entradas y fuentes;
- nivel de autonomía;
- herramientas disponibles;
- datos sensibles;
- necesidad de memoria;
- tolerancia a errores;
- costo/latencia objetivo;
- revisión humana.

## Diseño
- orquestador y responsabilidades;
- contratos de entrada/salida de cada agente;
- selección de modelo por tarea;
- herramientas con permisos mínimos;
- memoria explícita y política de retención;
- RAG: ingestión, chunking, embeddings, recuperación, citas y actualización;
- límites de tokens, tiempo, reintentos y presupuesto;
- trazas, evaluaciones y observabilidad;
- fallback y escalamiento humano.

## Seguridad
- prompt injection y contenido externo no confiable;
- validación de argumentos y resultados;
- aislamiento de herramientas;
- allowlist de destinos;
- confirmación para acciones irreversibles;
- protección contra exfiltración;
- no exponer chain-of-thought privado; registra decisiones y resultados observables.

## Evaluación
- dataset de casos;
- exactitud y groundedness;
- tasa de éxito de herramientas;
- falsos positivos/negativos;
- latencia y costo por tarea;
- robustez ante entradas adversas.
