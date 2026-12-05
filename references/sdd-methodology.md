# Metodología SDD integrada con BDD, TDD y CDD

## Ciclo de siete fases

1. **Constitution:** reglas globales, límites, stack, seguridad y principios.
2. **Specify:** qué debe hacer el producto, para quién y con qué criterios.
3. **Clarify:** resolver ambigüedades, contradicciones, bordes y dependencias.
4. **Plan:** arquitectura, datos, interfaces, seguridad e infraestructura.
5. **Tasks:** tareas pequeñas, ordenadas y verificables.
6. **Implement:** código y pruebas conforme a especificaciones aprobadas.
7. **Validate:** comprobar contratos, criterios, calidad y sincronización.

Las fases pueden repetirse cuando cambie el alcance. Una nueva decisión puede exigir actualizar especificaciones, plan, tareas y pruebas.

## Relación con otras metodologías

- **BDD:** expresa comportamiento esperado con Given/When/Then.
- **TDD:** guía la implementación mediante pruebas primero cuando aporta valor.
- **CDD:** formaliza contratos entre componentes, APIs y servicios.
- **SDD:** mantiene el contexto y las especificaciones como fuente de verdad.

No conviertas cada frase en un contrato formal. Aplica formalización según el riesgo y las interfaces existentes.

## INVEST y MoSCoW

Las historias deberían ser independientes, negociables, valiosas, estimables, pequeñas y testeables. Prioriza Must, Should, Could y Won't para el alcance de cada entrega.

## Fuente única de verdad

- Cada requisito tiene identificador.
- Cada criterio de aceptación enlaza con pruebas.
- Cada decisión técnica relevante se registra en ADR.
- Los contratos y esquemas versionados gobiernan las interfaces.
- Si la implementación diverge, registra la discrepancia y resuélvela explícitamente.

## Protección contra reward hacking

- No debilites aserciones para lograr verde.
- No elimines ni saltes pruebas fallidas sin justificación aprobada.
- No hardcodees respuestas para satisfacer un test aislado.
- No afirmes validación sin ejecución.
- Separa permisos de escritura de código y pruebas cuando el entorno lo permita.
- La Skill no puede imponer permisos reales por sí sola; usa controles de la plataforma, CI y sandbox.
