# Guía Para Agentes Del Fork

Este repositorio es un fork/adaptación de `knowledge-graph`. La prioridad es
evolucionarlo de forma controlada para facilitar futuras incorporaciones de
cambios del proyecto original.

## Filosofía Del Fork

- Mantener la divergencia respecto al upstream al mínimo razonable.
- Preferir documentación, configuración, wrappers o archivos ad hoc antes que
  modificar código original.
- Modificar código del proyecto original solo cuando no haya una alternativa
  razonable y el motivo esté documentado.
- No modificar el `README.md` raíz salvo petición explícita: se trata como
  documentación del proyecto original/upstream.
- La documentación propia del fork vive en `docs/` y este `AGENTS.md`.

## Estado De Cambios

- La historia documentada del fork debe referirse únicamente a cambios ya
  validados y commiteados.
- Los cambios staged o no commiteados no deben documentarse como historia
  definitiva hasta que el usuario los valide.
- Si existen cambios staged al iniciar una tarea, no asumir que forman parte de
  la tarea actual. Revisar `git status --short --branch` y limitar el alcance.

## Flujo Recomendado Para Agentes

1. Revisar `git status --short --branch`.
2. Leer `docs/README.md` para orientarse en la documentación del fork.
3. Antes de tocar código original, comprobar si basta con:
   - documentación;
   - configuración;
   - Docker/compose;
   - variables de entorno;
   - scripts o wrappers externos.
4. Si se toca código original, documentar después:
   - contexto;
   - decisión;
   - alternativas descartadas;
   - archivos afectados;
   - validación;
   - impacto sobre futuros merges desde upstream.

## Comandos Útiles

```bash
git status --short --branch
git diff --stat
git diff --cached --stat
```

Los comandos de build/test dependen del entorno local. Si Node local no está
disponible o está mezclado con Windows/WSL, validar dentro de Docker cuando sea
posible.

## Límites Operativos

- No leer ni exponer secretos, credenciales, claves ni `.env`.
- No modificar el vault real salvo petición explícita.
- Para pruebas de indexación, preferir volúmenes o directorios temporales.
- Diferenciar siempre entre:
  - conteo total de nodos en la DB;
  - `nodesIndexed` de una ejecución incremental;
  - cambios forzados con `index --force`.

## Documentación

- Índice del fork: `docs/README.md`.
- Historia del fork: `docs/fork-history.md`.
- Guía para nuevas entradas: `docs/documentation-guidelines.md`.
