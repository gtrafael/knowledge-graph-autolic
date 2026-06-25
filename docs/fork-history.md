# Historia Del Fork

Este documento registra cambios validados y commiteados que diferencian el fork
del proyecto original. No debe incluir cambios staged o no validados.

## 2026-06-22 — Contenedorización Inicial

**Commit:** `13fba55bee870a39369b37d72d59cb01ab39e633`  
**Mensaje:** `feat: add Dockerfile and docker-compose for containerization`

### Contexto

El proyecto original estaba orientado principalmente a ejecución local con Node.
Este fork necesitaba una forma reproducible de ejecutar la herramienta sobre un
vault montado, manteniendo la base de datos fuera de la imagen.

### Cambios

Se añadieron tres archivos:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

### Decisión

Añadir una primera capa de contenedorización para:

- construir una imagen Node;
- montar el vault en `/vault`;
- persistir datos de `knowledge-graph` en un volumen Docker;
- permitir ejecución reproducible sin depender directamente del entorno local.

### Impacto Sobre Upstream

El cambio es aditivo: no modifica código fuente ni documentación del proyecto
original. Esto mantiene baja la divergencia y facilita incorporar cambios
futuros del upstream.

### Estado

Documentado como base inicial del fork.

## 2026-06-22 — Optimización Del Runtime Docker

**Commit:** `8caeb85`  
**Mensaje:** `build: optimize Docker runtime image`

### Contexto

La primera imagen Docker funcionaba, pero ejecutaba TypeScript en runtime con
`tsx` y arrastraba dependencias de desarrollo y herramientas de build. El
objetivo era reducir el tamaño de la imagen y acercar el contenedor a un runtime
de producción.

### Cambios

- `Dockerfile`: pasa a una build multi-etapa con etapas de build,
  dependencias de producción y runtime final.
- `src/lib/embedder.ts`: dirige la cache de Transformers.js mediante
  `TRANSFORMERS_CACHE`/`HF_HOME` para que el cache montado sea efectivo.
- `src/lib/graph.ts`: ajusta la frontera con `graphology` para que TypeScript
  pueda compilar bajo la configuración actual.
- `src/mcp/index.ts`: adapta `z.record` a la firma esperada por Zod v4.
- `tsconfig.json`: activa `skipLibCheck` para no bloquear la build por tipos de
  dependencias externas.

### Decisión

Compilar TypeScript durante la construcción de la imagen y ejecutar
`node dist/cli/index.js` en runtime. Los cambios de código se limitaron a lo
necesario para que `npm run build` pasara y para que la cache del modelo fuera
persistente fuera de la imagen.

### Alternativas Descartadas

- Mantener `tsx` en runtime: reducía menos el tamaño y conservaba dependencias
  de desarrollo en producción.
- Ocultar los errores de compilación: habría mantenido una imagen menos
  reproducible.
- Pre-cargar el modelo en la imagen: se pospone para una decisión separada,
  porque aumenta el tamaño y afecta a la estrategia de despliegue.

### Validación

- `docker build -t knowledge-graph:multistage .`
- `docker run --rm -e KG_VAULT_PATH=/vault knowledge-graph:multistage --help`
- `docker compose build`
- Indexación forzada del vault real en volumen temporal:
  - `nodesIndexed`: 1067
  - `edgesIndexed`: 4433
  - `stubNodesCreated`: 30
- Búsqueda semántica posterior usando cache del modelo.
- Búsqueda con `--network none` tras poblar cache, confirmando uso offline.

### Impacto Sobre Upstream

El cambio toca código original, pero se mantuvo acotado a compatibilidad de
compilación y runtime Docker. La divergencia es mayor que en la contenedorización
inicial, por lo que futuros cambios similares deben seguir justificándose y
documentándose explícitamente.

## 2026-06-22 — Guías De Documentación Del Fork

**Commit:** `18e4a87`

**Mensaje:** `docs: add fork documentation guidelines`

### Contexto

Tras añadir contenedorización y optimizar el runtime Docker, el fork necesitaba
una base documental propia para que humanos y agentes pudieran evolucionarlo sin
mezclar decisiones del fork con documentación upstream.

### Cambios

- `AGENTS.md`: guía operativa para agentes, con énfasis en mínima divergencia
  respecto al proyecto original.
- `docs/README.md`: índice de documentación propia del fork.
- `docs/documentation-guidelines.md`: reglas y plantilla para registrar cambios
  futuros.
- `docs/fork-history.md`: historia inicial de cambios validados y commiteados.

### Decisión

Crear documentación propia del fork en archivos nuevos, sin modificar el
`README.md` raíz. La documentación establece que los cambios staged o no
validados no deben registrarse como historia definitiva y que cualquier cambio
que toque código original debe justificar su impacto sobre futuros merges desde
upstream.

### Alternativas Descartadas

- Modificar el `README.md` raíz: se descartó para preservar la documentación del
  proyecto original.
- Documentar cambios staged antes de commitearlos: se descartó para evitar que
  pruebas o cambios no validados quedaran registrados como historia estable.

### Validación

- `git diff --check` sobre los documentos añadidos.
- Verificación de que `README.md` raíz no tenía cambios.
- Confirmación de que el commit documental quedó separado del commit funcional
  Docker.

### Impacto Sobre Upstream

El cambio es aditivo y vive en documentación propia del fork. No modifica código
fuente ni documentación upstream, por lo que mantiene baja la divergencia y
facilita incorporar cambios futuros del proyecto original.
