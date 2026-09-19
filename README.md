# RailsForge

A curated portal for the Ruby/Rails ecosystem: gems, tools, and reference architectures, with a docs-site-style layout (dark, dense, no friction) built for stack decisions on Rails 8.

> Status: design / PRD phase. No application code yet.

## What it is

A curated directory (not a static "Awesome Ruby" list) for finding and comparing gems, tools, and architecture patterns for Rails 8 — with structured metadata (maintenance, compatibility, alternatives) and real editorial curation.

See [`PRD.md`](./PRD.md) for the full detail: vision, data model, technical architecture (Rails 8 + Hotwire + Tailwind + Service Objects), roadmap, and metrics.

## Stack

Ruby 3.x · Rails 8 · Hotwire (Turbo + Stimulus) · Tailwind CSS · PostgreSQL · Redis/Sidekiq · Pundit · AASM · Pagy · Draper · RSpec · Rswag (Swagger/OpenAPI, Phase 2 public API)

## API Docs

```bash
bundle exec rake rswag:specs:swaggerize   # regenera swagger/v1/swagger.yaml desde spec/requests/api/**
```

Swagger UI en `/api-docs` (solo development/test por defecto; `ENABLE_API_DOCS=true` para exponerlo en un deploy). No hay endpoints de API todavía (Phase 2 del roadmap) — el setup queda listo para cuando se agreguen.

## Roadmap (summary)

- **Phase 0** — project setup, base models.
- **Phase 1 (MVP)** — catalog, search, collections, votes, submission flow, admin.
- **Phase 2** — comparator, automatic gem health, ADRs, public API.
- **Phase 3** — newsletter, analytics, ranking improvements.

Full detail in the PRD.

## Contributing

The repo is currently in the PRD phase — issues and discussion are welcome. `CONTRIBUTING.md` will be added once the code scaffold starts.

## License

MIT (to be confirmed).
