# Pruebas y validación

## Pirámide adaptable

- Unitarias: reglas de dominio y funciones puras.
- Integración: base de datos, colas, almacenamiento y proveedores simulados.
- Contrato: compatibilidad entre consumidor y proveedor.
- E2E: flujos críticos de usuario.
- Propiedades/fuzz: invariantes y entradas adversas donde aporten valor.
- Rendimiento/resiliencia: solo según carga y criticidad.

## Cada feature

Define:
- escenarios felices;
- errores y límites;
- permisos;
- estados;
- datos inválidos;
- duplicados y concurrencia;
- criterios observables;
- pruebas correspondientes.

## Validación de cierre

Una tarea solo se completa cuando:
1. criterios de aceptación comprobados;
2. pruebas relevantes ejecutadas;
3. lint/tipos/build ejecutados cuando existan;
4. migraciones revisadas;
5. documentación y especificaciones sincronizadas;
6. limitaciones declaradas.

Nunca cambies el test para que coincida con una implementación defectuosa. Si el requisito era incorrecto, actualiza la especificación con trazabilidad y aprobación.
