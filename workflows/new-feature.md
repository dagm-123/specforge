# Workflow: NEW FEATURE

1. Identifica el repositorio y lee constitución, especificaciones y ADRs existentes.
2. Comprende el comportamiento actual antes de proponer cambios.
3. Ubica módulos, datos, APIs y pruebas afectados.
4. Define el objetivo, fuera de alcance, actores y permisos.
5. Escribe escenarios BDD y criterios de aceptación.
6. Revisa estados, errores, concurrencia, idempotencia y migraciones.
7. Analiza compatibilidad hacia atrás y consumidores afectados.
8. Actualiza especificación y contratos antes de implementar.
9. Crea ADR si cambia una decisión arquitectónica relevante.
10. Divide en tareas pequeñas con dependencias.
11. Implementa solo con autorización.
12. Ejecuta pruebas relevantes y actualiza documentación.

No introduzcas un segundo sistema para resolver una funcionalidad que encaja en el dominio existente. No cambies contratos públicos sin plan de compatibilidad/migración.
