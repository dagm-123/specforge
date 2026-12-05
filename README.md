# ⚒ SpecForge
### Diseña con intención. Especifica antes de construir. Valida con evidencia.

**SpecForge** es una Skill universal, abierta y modular que ayuda a agentes de programación con IA a trabajar como un equipo de ingeniería de software disciplinado: primero entienden el producto, después especifican y diseñan, y solo entonces implementan y validan.

SpecForge es el nombre de la herramienta; su metodología central es **Spec-Driven Development (SDD)** y combina prácticas de **BDD, Contract-Driven Development (CDD), TDD y pruebas basadas en propiedades** cuando el tipo y el riesgo del proyecto lo justifican.

> Una buena instrucción puede acelerar el desarrollo. Una especificación verificable ayuda a que el resultado siga teniendo sentido cuando el proyecto crece.

---

## ¿Por qué existe?

Los agentes de IA pueden producir código rápidamente, pero velocidad no equivale a ingeniería confiable. Sin requisitos claros, límites arquitectónicos, contratos y validaciones, un proyecto puede terminar con funcionalidades inconsistentes, decisiones improvisadas, deuda técnica y pruebas que no representan el comportamiento esperado.

SpecForge busca reducir esos riesgos mediante un proceso explícito, trazable y adaptable. Convierte una idea o una solicitud de cambio en artefactos que el equipo puede revisar, aprobar, implementar y verificar.

## Qué hace

- **Convierte ideas en productos especificados:** objetivos, usuarios, alcance, restricciones, requisitos funcionales y no funcionales.
- **Clasifica el proyecto:** tipo de producto, dominio, patrón arquitectónico, despliegue, complejidad y nivel de rigor.
- **Diseña antes de implementar:** límites de módulos, componentes, flujos, datos, integraciones y decisiones arquitectónicas.
- **Formaliza contratos:** JSON Schema, OpenAPI, AsyncAPI o TypeSpec cuando sean apropiados.
- **Descompone el trabajo:** tareas pequeñas, dependencias, criterios de aceptación y trazabilidad.
- **Orienta la implementación:** cambios alineados con especificaciones y decisiones aprobadas.
- **Exige validación real:** pruebas, linting, análisis de contratos y evidencia de resultados.
- **Se adapta al contexto:** no impone microservicios, Kubernetes, colas o patrones complejos cuando no hacen falta.

## El ciclo SDD

```text
CONSTITUTION
     ↓
  SPECIFY
     ↓
  CLARIFY
     ↓
    PLAN
     ↓
   TASKS
     ↓
 IMPLEMENT
     ↓
  VALIDATE
     ↺
Actualizar especificaciones cuando cambien los requisitos o el diseño.
```

| Fase | Propósito | Resultado esperado |
|---|---|---|
| Constitution | Definir principios, límites y reglas del proyecto | Constitución del proyecto |
| Specify | Describir qué debe hacer el producto | Especificaciones funcionales y no funcionales |
| Clarify | Resolver ambigüedades, riesgos y supuestos | Decisiones y preguntas resueltas |
| Plan | Diseñar la solución técnica | Arquitectura, contratos y ADRs |
| Tasks | Convertir el plan en trabajo ejecutable | Tareas trazables y criterios de aceptación |
| Implement | Construir lo aprobado | Código y pruebas correspondientes |
| Validate | Comprobar el resultado | Evidencia de pruebas y revisión |

Las fases son iterativas: un hallazgo durante la implementación o validación puede requerir actualizar una especificación, un contrato o una decisión.

## Modos de trabajo

| Modo | Cuándo usarlo |
|---|---|
| `NEW PROJECT` | Crear un producto desde cero a partir de una idea |
| `EXISTING PROJECT` | Entender, documentar, auditar o mejorar un repositorio existente |
| `NEW FEATURE` | Añadir o modificar una funcionalidad en un proyecto existente |
| `TECHNICAL REVIEW` | Revisar arquitectura, seguridad, rendimiento o calidad sin implementar necesariamente |

## Niveles de rigor

- **`FAST`** — prototipos y MVPs de bajo riesgo.
- **`PROFESSIONAL`** — productos comerciales y aplicaciones que tendrán mantenimiento y evolución.
- **`ENTERPRISE`** — sistemas complejos, críticos, regulados o con alto impacto.

El rigor debe ser proporcional al riesgo. La Skill recomienda un nivel, explica por qué y permite ajustarlo.

## Arquitecturas contempladas

Incluye guías especializadas para:

- SaaS y plataformas multiempresa.
- E-commerce.
- CRM, ERP y sistemas empresariales.
- Sistemas multiagente e IA.
- Aplicaciones móviles.
- Marketplaces.
- APIs y automatizaciones.
- Videojuegos.

Estas guías son puntos de partida, no recetas rígidas. La arquitectura final debe responder a los requisitos reales.

## Estructura del repositorio

```text
specforge/
├── SKILL.md
├── README.md
├── USAGE.md
├── VERSION
├── adapters/
├── architectures/
├── checklists/
├── references/
├── scripts/
├── templates/
└── workflows/
```

- `SKILL.md`: núcleo operativo y reglas de la Skill.
- `adapters/`: diferencias de instalación e interacción entre herramientas.
- `architectures/`: perfiles por tipo de producto.
- `references/`: metodología, clasificación, seguridad, contratos y pruebas.
- `templates/`: plantillas de especificaciones, arquitectura, ADRs y tareas.
- `checklists/`: controles de preparación, arquitectura y seguridad.
- `workflows/`: flujos para repositorios existentes y nuevas funcionalidades.
- `scripts/`: instaladores disponibles.

---

## Instalación

Descarga el repositorio o el ZIP de la versión publicada y descomprímelo. Ejecuta el instalador desde la carpeta del proyecto.

### Windows — PowerShell

```powershell
.\scripts\install-skill.ps1 -Target codex
```

Cambia `codex` por el destino admitido que corresponda, por ejemplo `claude`, `cursor`, `gemini`, `copilot`, `opencode`, `antigravity` o `agents`.

Para instalación global:

```powershell
.\scripts\install-skill.ps1 -Target codex -Global
```

### macOS / Linux

```bash
chmod +x ./scripts/install-skill.sh
./scripts/install-skill.sh codex project
```

Para instalación global:

```bash
./scripts/install-skill.sh claude global
```

Consulta [`USAGE.md`](USAGE.md) y [`adapters/cli-compatibility.md`](adapters/cli-compatibility.md) para instrucciones y particularidades de cada entorno.

**Importante:** los clientes, sus versiones y sus mecanismos de descubrimiento cambian. Que una herramienta pueda leer `SKILL.md` no significa que implemente todas las funciones de otra. La Skill detecta las capacidades disponibles y debe recurrir a un flujo manual cuando una función —como subagentes, hooks, MCP o sandbox— no esté disponible.

## Primer uso

Una vez instalada, invoca la Skill según el mecanismo de tu agente. Puedes comenzar con una solicitud como esta:

```text
Utiliza specforge.

Quiero crear [DESCRIBE TU IDEA].

Analiza el producto, identifica usuarios, problema, alcance y restricciones.
Clasifica el proyecto y recomienda el nivel de rigor.
Utiliza PROFESSIONAL.

Completa las fases de descubrimiento, Constitution, Specify, Clarify,
Plan y Tasks. Genera las especificaciones, arquitectura, contratos,
decisiones técnicas y tareas que correspondan.

No comiences a programar hasta que revise y apruebe los entregables.
```

Para un proyecto existente, abre primero el repositorio en tu agente y solicita el modo `EXISTING PROJECT`. Para una funcionalidad, usa `NEW FEATURE` y describe el comportamiento esperado.

## Principios de calidad y seguridad

La Skill instruye al agente para que:

1. Inspeccione el repositorio y las instrucciones existentes antes de modificar archivos.
2. Trate las especificaciones aprobadas como fuente de verdad.
3. No invente resultados de comandos, pruebas, investigaciones o despliegues.
4. No modifique pruebas para ocultar fallos ni reduzca aserciones solo para obtener un resultado verde.
5. Mantenga trazabilidad entre requisitos, tareas, contratos, código y pruebas.
6. Registre decisiones arquitectónicas y cambios relevantes.
7. Identifique supuestos, riesgos y decisiones pendientes.
8. No afirme que el sistema es seguro o correcto sin evidencia suficiente.

### Una aclaración importante

**Una Skill es una capa de instrucciones, no una frontera de seguridad.** No puede garantizar por sí sola código perfecto, impedir técnicamente todas las acciones del agente ni reemplazar controles del entorno. Para enforcement real, combina estas instrucciones con permisos mínimos, sandboxing del sistema, protección de ramas, CI/CD, gestión segura de secretos, revisión humana y pruebas independientes.

La Skill tampoco ejecuta herramientas que el CLI no exponga ni garantiza compatibilidad idéntica entre proveedores.

## Filosofía de diseño

- Especificar antes de implementar.
- Preferir soluciones simples que satisfagan los requisitos.
- Diseñar para el dominio y el riesgo, no para seguir modas.
- Mantener contratos y documentación sincronizados.
- Dividir el trabajo en unidades revisables.
- Validar con herramientas deterministas cuando estén disponibles.
- Mantener a una persona responsable de aprobar decisiones y resultados críticos.

## Contribuir

¡Las contribuciones son bienvenidas!

1. Abre un issue describiendo el problema, propuesta o compatibilidad que quieres añadir.
2. Para cambios importantes, explica el impacto sobre el flujo SDD y los adaptadores existentes.
3. Envía un pull request con documentación y ejemplos.
4. Incluye evidencia de las validaciones que hayas podido ejecutar.
5. Evita añadir reglas específicas de un proveedor al núcleo neutral; colócalas en `adapters/`.

No afirmes compatibilidad con un CLI o versión que no hayas probado. Distingue claramente entre compatibilidad documentada, compatibilidad teórica y validación realizada.

## Roadmap sugerido

- Ampliar pruebas de instalación por CLI y sistema operativo.
- Añadir ejemplos completos de proyectos y funcionalidades.
- Mejorar validadores automatizados para especificaciones y contratos.
- Incorporar más perfiles de arquitectura según necesidades reales.
- Documentar flujos de CI y controles de seguridad reproducibles.

Las propuestas de la comunidad ayudarán a priorizar estas mejoras.

## Licencia

Este proyecto se distribuye bajo la licencia **MIT**. Puedes usarlo, copiarlo, modificarlo, combinarlo, publicarlo y distribuirlo, incluso con fines comerciales, siempre que conserves el aviso de copyright y el texto de la licencia.

Consulta el archivo [`LICENSE`](LICENSE) para conocer los términos completos.

## Reconocimientos

SpecForge nace de la convicción de que los agentes de IA pueden participar en ingeniería de software de alto nivel cuando trabajan con contexto, especificaciones, contratos, límites claros y validación verificable.

Si te resulta útil, ⭐ marca el repositorio, comparte mejoras y ayuda a que más personas desarrollen software con disciplina de ingeniería.

---

**SpecForge — Universal SDD Skill**  
*From idea to specification. From specification to validated software.*
