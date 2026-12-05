# Guía de uso

## Flujo recomendado
1. Invoca la skill en tu CLI o describe el trabajo.
2. Indica el nivel `FAST`, `PROFESSIONAL` o `ENTERPRISE`.
3. Aclara si quieres diseño/documentación solamente o implementación autorizada.
4. Revisa Constitución, especificaciones, decisiones, contratos y tareas.
5. Aprueba un hito o tarea concreta.
6. Exige evidencia de validación real antes de cerrar.

## Prompt de inicio sugerido

> Utiliza specforge. Quiero construir [idea]. Analiza el producto, clasifica su complejidad y aplica nivel PROFESSIONAL. Investiga el repositorio antes de modificarlo. Completa las fases Constitution, Specify, Clarify, Plan y Tasks. Genera los artefactos SDD, contratos y criterios de aceptación que correspondan. No escribas código todavía. Señala supuestos, riesgos y decisiones que requieren mi aprobación.

## Modos
- NEW PROJECT: producto desde cero.
- EXISTING PROJECT: auditoría y documentación de un repositorio.
- NEW FEATURE: cambio acotado dentro de un producto existente.
- TECHNICAL REVIEW: evaluación sin implementación.

## Verificación de instalación
Usa el comando/listado de skills propio del CLI. No basta con que la carpeta exista: el agente debe reportar que detectó la skill. Si no aparece, revisa la ruta de `adapters/cli-compatibility.md` y reinicia/recarga el CLI.
