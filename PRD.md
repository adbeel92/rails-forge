# PRD — RailsForge
**Portal de curaduría para el ecosistema Ruby/Rails — gemas, herramientas y arquitecturas de referencia**

Versión: 0.1 · Fecha: 2026-06-21 · Owner: Eduardo

---

## 1. Visión

Un directorio curado, tipo *docs site*, donde la comunidad Ruby/Rails encuentra y evalúa gemas, herramientas, plantillas de arquitectura y patrones de implementación recomendados — con la estética minimalista, rápida y "sin BS" de prjct.app: navegación lateral tipo documentación, command palette (`Cmd+K`), dark mode por defecto, contenido denso pero escaneable, cero fricción.

No es un agregador genérico (no es "Awesome Ruby" en markdown). Es curado, versionado, con metadata estructurada (mantenimiento activo, compatibilidad con Rails 8, alternativas, trade-offs) y pensado para que un equipo decida rápido "¿qué gema/patrón uso para X?".

### 1.1 Referencia, no copia

prjct.app (de un conocido del owner) es la referencia de *forma*, no de *fondo*: layout tipo docs, fondo casi negro, tarjetas cortas, bloques `$ comando`. RailsForge toma ese lenguaje visual pero el producto es distinto en categoría y propósito:

| | prjct.app | RailsForge |
|---|---|---|
| Qué es | CLI de productividad para Claude Code | Directorio curado de gemas/herramientas/arquitecturas |
| Audiencia | Indie hackers usando Claude Code | Desarrolladores Ruby/Rails tomando decisiones de stack |
| Contenido | Comandos del propio CLI | Curaduría editorial de recursos de terceros |
| Mecánica central | Ejecutar comandos | Buscar, comparar, votar, enviar recursos |

No se reutiliza copy, código ni assets de prjct.app — solo el lenguaje visual (dark, denso, sin fricción) adaptado a un dominio completamente distinto.

### 1.2 Objetivo secundario: marca personal

Además del producto, RailsForge es una pieza de *build in public* para visibilidad del owner en la comunidad Ruby/Rails: repo público en GitHub, documentado, con PRD y decisiones técnicas abiertas (ADRs), pensado para generar interés/contribuciones y posicionar al owner como referente técnico. Esto influye en decisiones como: README cuidado, CONTRIBUTING.md, changelog visible, y posibles posts de avance ("shipping log") en redes.

## 2. Problema

- Las listas "Awesome X" en GitHub están desactualizadas, sin opinión y sin contexto de cuándo usar cada cosa.
- Elegir gemas para Rails 8 (Hotwire-first, sin Webpacker, Solid Queue/Cache/Cable) requiere cruzar varias fuentes.
- No existe un lugar que combine: gemas + arquitecturas de referencia (ej. "Service Objects vs Interactor vs dry-monads") + decisiones documentadas (ADRs) en un solo sitio navegable.

## 3. Usuarios objetivo

- **Rails developers (mid/senior)** evaluando stack para un proyecto nuevo.
- **Tech leads** que necesitan justificar decisiones de arquitectura a su equipo.
- **Maintainers de gemas** que quieren visibilidad curada (no spam de listados).

## 4. Alcance

### MVP (Fase 1)
- Catálogo de **Recursos** (gema, herramienta o patrón de arquitectura) con ficha detallada.
- Categorías y tags; búsqueda full-text.
- Colecciones curadas ("Stack para API-only", "Stack para SaaS multi-tenant").
- Votación/bookmark de usuarios autenticados.
- Página de comparación entre 2-3 recursos.
- Envío de recursos por la comunidad (moderado).
- Admin panel para moderación y edición.

### Fase 2
- Snippets/ejemplos de código ejecutables por recurso.
- ADRs (Architecture Decision Records) enlazables como contenido propio (no solo links externos).
- API pública read-only (JSON) para integraciones / `prjct cli`-style.
- Newsletter semanal generado desde recursos nuevos/trending.
- Scoring automático de "salud" de gema (último release, issues abiertos, vía GitHub API).

### Fuera de alcance (por ahora)
- Foros/discusión extensa (se usa sistema simple de comentarios, no Discourse).
- Marketplace de pago / sponsorships.

## 5. Modelo de datos (alto nivel)

Todas las tablas con PK UUID, soft-delete vía `paranoia`, timestamps.

- **User** — Devise (admin) + auth pública vía JWT/OAuth (GitHub login natural para esta audiencia).
- **Resource** — `name`, `slug`, `kind` (enum string: `gem`, `tool`, `architecture`, `pattern`), `summary`, `repo_url`, `docs_url`, `status` (enum: `active`, `archived`, `pending_review`), `rails_compatibility` (jsonb: `["7.1","8.0"]`).
- **Category** — jerárquica (`parent_id`), ej. Background Jobs > Sidekiq/GoodJob/Solid Queue.
- **Tag** — libre, many-to-many con `Resource` vía `ResourceTag`.
- **Collection** — curaduría editorial ("stacks"), `CollectionResource` con `position`.
- **Comparison** — agrupa N `Resource` con tabla de criterios (`ComparisonCriterion` + `ComparisonScore`).
- **Submission** — recurso enviado por usuario, `status` (`pending`, `approved`, `rejected`), revisada por admin.
- **Vote** — polimórfico (`votable_type`/`votable_id`), un voto por usuario por recurso.
- **Bookmark** — relación user-resource.
- **Comment** — por recurso, moderable, soft-delete.
- **AuditLog** — quién aprobó/editó qué (importante para moderación).

Búsqueda: `pg_search` con tsvector combinado sobre `name`, `summary`, `tags.name`. Vista materializada `resource_search_indices` refrescada por job (Sidekiq-cron) para ranking (votos + recency + salud).

## 6. Arquitectura técnica

Stack base (según convenciones del proyecto):

- **Rails 8** full-stack (no API-only) — Hotwire (Turbo + Stimulus) como capa de interactividad, sin SPA framework.
- **Tailwind CSS** vía `tailwindcss-rails`, con design tokens propios inspirados en prjct.app (tipografía monoespaciada para metadata, paleta dark-first, alto contraste).
- **PostgreSQL** — UUID PKs, `paranoia` para soft-delete, `pg_search` para tsvectors, vistas materializadas para rankings/analytics.
- **Redis + Sidekiq 7** — `sidekiq-cron` para refresh de salud de gemas (GitHub API) y materialized views; `sidekiq-unique-jobs` para evitar duplicados en imports.
- **Pundit** — políticas por rol (`guest`, `member`, `admin`) sobre `Submission`, `Comment`, `Resource`.
- **AASM** — estado de `Submission` (`pending → in_review → approved/rejected`) y `Resource#status`.
- **Pagy** — paginación en listados de catálogo y admin.
- **Draper** — decoradores para presentación de `Resource` (badges de compatibilidad, formato de "última actualización").
- **Active Storage** — logos de gemas/herramientas (local en dev, S3 en prod).
- **Karafka** — no aplica en MVP (no hay eventos externos); se evalúa en Fase 2 si se conecta a un pipeline de eventos de uso/analytics.
- **Sentry** para errores; **JWT** para auth de API pública (Fase 2); **Devise** solo para el panel admin.

Capas de aplicación (siguiendo convenciones no negociables):

- **Service Objects** (`ApplicationService` subclasses) para: `Resources::ApproveSubmission`, `Resources::RefreshHealthScore`, `Search::ReindexResource`, `Collections::Reorder`.
- **Query Objects** (`ActionQuery`/`FiltersActionQuery`) para: `Resources::FilteredQuery` (por categoría, tag, kind, compatibilidad), `Resources::TrendingQuery`.
- Controladores delgados, `rescue_from` centralizado en `ApplicationController`.
- `normalizes` en modelos para sanitizar `slug`, `repo_url`, etc. — sin callbacks de negocio.
- Enums string-backed en todos los estados (`status`, `kind`).
- RSpec + FactoryBot + WebMock/VCR (para llamadas a GitHub API) + SimpleCov ≥90%.

## 7. UX / Diseño (inspirado en prjct.app)

Paleta y tipografía confirmadas inspeccionando prjct.app/docs en vivo:

- Fondo `rgb(10,10,10)` (casi negro puro), texto `rgb(250,250,250)` — alto contraste, sin grises intermedios de relleno.
- Tipografía sans-serif de sistema (`ui-sans-serif/system-ui`), sin monoespaciada para el copy — el look "técnico" viene del layout y los `$ comandos`, no de la fuente.
- Jerarquía tipográfica agresiva: H1 a 60px, mucho espacio en blanco, contenido en bloques cortos tipo tarjeta ("Quick Start", "Command Reference", "Philosophy", "Git Integration", "Best Practices", "MCP Integration") en vez de prosa larga.
- Bloques de "comando" (`$ npm install -g prjct-cli`) como elemento visual recurrente para transmitir acción inmediata.

Aplicado a RailsForge:

- **Layout tipo docs**: sidebar de navegación fija con categorías colapsables, contenido central, breadcrumbs.
- **Fondo casi negro (`#0a0a0a`) / texto casi blanco (`#fafafa`)**, sans-serif de sistema (sin custom font), toggle a light mode opcional.
- **Tarjetas cortas** en home/categoría (estilo "Quick Start") en vez de listados densos de texto — cada `Resource` se previsualiza como tarjeta con 1-2 líneas, no párrafo largo.
- **Command palette** (`Cmd+K` / `Ctrl+K`) para búsqueda instantánea — Stimulus controller + Turbo Frame para resultados.
- **Fichas de recurso** densas pero escaneables: badges de estado/compatibilidad, métricas (stars, último release), CTA a repo/docs, recursos relacionados; el "comando de instalación" (`bundle add x`) se muestra igual que los `$ comandos` de prjct.app.
- **Sin fricción de registro**: navegar y buscar sin cuenta; login (Google/GitHub OAuth) solo para votar/enviar/comentar.
- Todo renderizado server-side con Turbo Streams para actualizaciones (votos, comentarios) sin reload.

## 8. Flujos clave

1. **Descubrir**: usuario busca "background jobs Rails 8" → resultados con comparación rápida → entra a ficha → ve alternativas.
2. **Comparar**: usuario selecciona 2-3 recursos → tabla de criterios lado a lado.
3. **Enviar recurso**: usuario logueado envía gema nueva → entra como `Submission` (AASM `pending`) → admin revisa vía panel → aprobado → se publica como `Resource`.
4. **Curar colección**: admin/editor crea `Collection` ("Stack SaaS multi-tenant") y ordena recursos.

## 8.1 Integración con Google

Dos conexiones concretas que aportan valor inmediato:

**a) Google OAuth (login alternativo a GitHub)**
- Gema `omniauth-google-oauth2` + `omniauth-rails_csrf_protection`.
- Crear proyecto en [Google Cloud Console](https://console.cloud.google.com) → "APIs & Services" → "Credentials" → "Create OAuth client ID" (tipo *Web application*) → agregar `https://railsforge.app/users/auth/google_oauth2/callback` como redirect URI.
- Guardar `GOOGLE_CLIENT_ID` / `GOOGLE_CLIENT_SECRET` en `Rails.application.credentials` (no en `.env` versionado).
- `Devise` ya soporta `omniauthable`; se agrega `:google_oauth2` como provider junto a `:github`.
- Service Object `Auth::FromOmniauth` unifica la creación/login de `User` para ambos providers (evita duplicar lógica en el callback controller).

**b) Google Search Console + GA4 (para crecimiento/SEO)**
- Search Console: verificar dominio vía registro DNS TXT o archivo HTML en `public/` → permite ver qué búsquedas traen tráfico al catálogo (clave para saber qué gemas/categorías indexar mejor).
- GA4: crear *property* en [Google Analytics](https://analytics.google.com), insertar `gtag.js` en el layout (vía `content_for :head` o gema `gtag` para no hardcodear el snippet) — medir CTR de búsqueda interna y de los CTAs hacia repos externos (métrica ya definida en sección 10).
- Ambas se activan solo en `production` (helper `Rails.env.production?` en el partial del tag).

No se contempla por ahora Google Cloud como infraestructura (se mantiene Heroku/Fly.io/Render — fuera del alcance de este PRD) ni integración con Workspace (Docs/Sheets), salvo que surja una necesidad editorial concreta.

## 9. Roadmap

| Fase | Contenido | Duración estimada |
|---|---|---|
| 0 | Setup Rails 8 + Hotwire + Tailwind, CI, modelos base, seeds | 1-2 semanas |
| 1 (MVP) | Catálogo, búsqueda, colecciones, votos, submission flow, admin | 4-6 semanas |
| 2 | Comparador, salud automática de gemas, ADRs, API pública | 3-4 semanas |
| 3 | Newsletter, analytics de uso, mejoras de ranking | continuo |

## 10. Métricas de éxito

- Recursos publicados y tasa de aprobación de submissions.
- Búsquedas con resultado clickeado (CTR de búsqueda) > 60%.
- Recursos con voto/bookmark por usuario activo.
- Tiempo medio hasta "decisión" (proxy: visita a comparador antes de salir a repo externo).

## 11. Riesgos

- **Calidad de curaduría**: sin moderación activa se degrada rápido a lista genérica → mitigar con `AASM` review flow obligatorio y editores asignados.
- **Datos de salud de gemas**: dependencia de GitHub API (rate limits) → cache agresivo + Sidekiq-cron con backoff.
- **Diferenciación**: el riesgo principal no es técnico, es de contenido/editorial — el PRD no resuelve esto, requiere proceso editorial humano desde el día 1.

## 12. Próximos pasos técnicos

- Confirmar nombre/dominio del producto.
- Definir esquema final de `Resource#kind` y taxonomía de categorías (primera pasada editorial, no solo schema).
- Scaffold inicial: `rails new` (Rails 8, Hotwire, Tailwind, PostgreSQL), Pundit/AASM/Pagy/Draper/Paranoia/pg_search en Gemfile, RSpec setup.
