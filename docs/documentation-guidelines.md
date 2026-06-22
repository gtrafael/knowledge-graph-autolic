# Guía De Documentación

Esta guía define cómo documentar la evolución del fork sin mezclar cambios
experimentales con historia validada.

## Cuándo Crear O Actualizar Documentación

Crear o actualizar documentos en `docs/` cuando haya:

- una decisión arquitectónica;
- una adaptación específica para el fork;
- cambios de Docker, despliegue o configuración;
- cambios que afecten a indexación, embeddings, modelos o persistencia;
- diferencias relevantes frente al proyecto original.

No documentar como definitivo:

- cambios staged no validados;
- pruebas temporales;
- ideas no aprobadas;
- resultados que dependan de un entorno local no reproducible.

## Dónde Documentar

- `docs/fork-history.md`: solo cambios validados y commiteados.
- Documentos nuevos bajo `docs/`: guías temáticas cuando el tema crezca.
- `AGENTS.md`: instrucciones operativas para agentes.
- No modificar el `README.md` raíz salvo petición explícita.

## Plantilla Para Entradas Futuras

```markdown
## YYYY-MM-DD — Título Del Cambio

**Commit:** `<hash>`  
**Mensaje:** `<mensaje del commit>`

### Contexto

Por qué hizo falta el cambio.

### Cambios

- Archivo o subsistema afectado.
- Comportamiento añadido o ajustado.

### Decisión

Qué se decidió y por qué.

### Alternativas Descartadas

- Alternativa considerada.
- Motivo para descartarla.

### Validación

- Comandos ejecutados.
- Resultados relevantes.

### Impacto Sobre Upstream

Explicar si el cambio es aditivo, invasivo o si puede dificultar futuros merges.
```

## Criterio De Mínima Divergencia

Antes de modificar código original, intentar resolver la necesidad mediante:

1. documentación;
2. configuración;
3. Docker/compose;
4. variables de entorno;
5. scripts o wrappers del fork;
6. cambio mínimo de código, solo si lo anterior no basta.

Si se modifica código original, registrar el motivo y el impacto esperado.
