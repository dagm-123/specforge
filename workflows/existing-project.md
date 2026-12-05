# Workflow: EXISTING PROJECT

Objetivo: entender y mejorar un repositorio sin destruir ni asumir su arquitectura.

1. Inspecciona estructura, README, manifiestos, configuración, scripts, dependencias y pruebas.
2. Identifica stack real, puntos de entrada, módulos, datos, APIs, despliegue y estado de Git si accesible.
3. No leas indiscriminadamente todo el repositorio: prioriza archivos de configuración y rutas relevantes.
4. Resume arquitectura actual y diferencia hechos de inferencias.
5. Detecta documentación faltante, deuda, riesgos, duplicación, acoplamiento y pruebas ausentes.
6. Construye un mapa de módulos y dependencias.
7. Propón una estrategia incremental: conservar, refactorizar, reemplazar o aislar.
8. Genera `.specs/` solo donde aporte valor; no dupliques documentación existente.
9. No modifiques código durante una auditoría de solo lectura.
10. Antes de implementar, presenta cambios propuestos y riesgos.

Entregables:
- inventario técnico;
- mapa arquitectónico;
- evaluación de calidad;
- riesgos priorizados;
- documentación/contratos faltantes;
- plan incremental;
- preguntas y supuestos.
