# Estructura de proyecto y artefactos

La estructura es orientativa. Respeta el repositorio, framework y convenciones existentes.

```text
project/
├── README.md
├── AGENTS.md
├── .specs/
│   ├── constitution.md
│   ├── product/
│   │   ├── vision.md
│   │   └── requirements.md
│   ├── features/
│   ├── architecture/
│   │   ├── system-overview.md
│   │   └── adr/
│   ├── schemas/
│   ├── api/
│   ├── tasks/
│   ├── assumptions.md
│   └── open-questions.md
├── src/
├── tests/
└── docs/
```

## Reglas

- No crees todos los directorios vacíos por apariencia.
- Crea solo artefactos con propósito.
- Mantén especificaciones pequeñas y separadas por feature.
- Usa IDs estables para requisitos, tareas y decisiones.
- En proyectos existentes, adapta o integra la documentación sin duplicar fuentes.
- Conserva archivos de configuración existentes.
- Nunca sobrescribas contenido del usuario sin inspección y justificación.
