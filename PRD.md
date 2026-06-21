# PRD — RailsForge
**A curated portal for the Ruby/Rails ecosystem — gems, tools, and reference architectures**

Version: 0.1 · Date: 2026-06-21 · Owner: Eduardo

---

## 1. Vision

A curated, docs-site-style directory where the Ruby/Rails community finds and evaluates gems, tools, architecture templates, and recommended implementation patterns — with its own minimalist, fast, no-BS aesthetic: documentation-style sidebar navigation, command palette (`Cmd+K`), dark mode by default, dense but scannable content, zero friction.

It is not a generic aggregator (not "Awesome Ruby" in markdown). It's curated, versioned, with structured metadata (active maintenance, Rails 8 compatibility, alternatives, trade-offs), built so a team can quickly decide "which gem/pattern should I use for X?".

### 1.1 Secondary goal: personal brand

Beyond the product itself, RailsForge is a *build in public* piece for the owner's visibility in the Ruby/Rails community: a public, well-documented GitHub repo, with an open PRD and technical decisions (ADRs), designed to generate interest/contributions and position the owner as a technical reference. This shapes decisions like: a polished README, CONTRIBUTING.md, a visible changelog, and possible progress posts ("shipping log") on social media.

## 2. Problem

- "Awesome X" lists on GitHub are outdated, unopinionated, and lack context on when to use each thing.
- Choosing gems for Rails 8 (Hotwire-first, no Webpacker, Solid Queue/Cache/Cable) requires cross-referencing multiple sources.
- There's no single place that combines: gems + reference architectures (e.g., "Service Objects vs Interactor vs dry-monads") + documented decisions (ADRs) in one navigable site.

## 3. Target users

- **Rails developers (mid/senior)** evaluating a stack for a new project.
- **Tech leads** who need to justify architecture decisions to their team.
- **Gem maintainers** who want curated visibility (not listing spam).

## 4. Scope

### MVP (Phase 1)
- **Resource** catalog (gem, tool, or architecture pattern) with a detailed profile page.
- Categories and tags; full-text search.
- Curated collections ("API-only stack", "Multi-tenant SaaS stack").
- Voting/bookmarking for authenticated users.
- Comparison page between 2-3 resources.
- Community resource submissions (moderated).
- Admin panel for moderation and editing.

### Phase 2
- Executable code snippets/examples per resource.
- ADRs (Architecture Decision Records) as linkable first-party content (not just external links).
- Public read-only API (JSON) for third-party integrations.
- Weekly newsletter generated from new/trending resources.
- Automatic gem "health" scoring (latest release, open issues, via GitHub API).

### Out of scope (for now)
- Extensive forums/discussion (a simple comment system is used instead of Discourse).
- Paid marketplace / sponsorships.

## 5. Data model (high level)

All tables use UUID PKs, soft-delete via `paranoia`, timestamps.

- **User** — Devise (admin) + public auth via JWT/OAuth (GitHub login is natural for this audience).
- **Resource** — `name`, `slug`, `kind` (string enum: `gem`, `tool`, `architecture`, `pattern`), `summary`, `repo_url`, `docs_url`, `status` (enum: `active`, `archived`, `pending_review`), `rails_compatibility` (jsonb: `["7.1","8.0"]`).
- **Category** — hierarchical (`parent_id`), e.g. Background Jobs > Sidekiq/GoodJob/Solid Queue.
- **Tag** — free-form, many-to-many with `Resource` via `ResourceTag`.
- **Collection** — editorial curation ("stacks"), `CollectionResource` with `position`.
- **Comparison** — groups N `Resource` records with a criteria table (`ComparisonCriterion` + `ComparisonScore`).
- **Submission** — resource submitted by a user, `status` (`pending`, `approved`, `rejected`), reviewed by admin.
- **Vote** — polymorphic (`votable_type`/`votable_id`), one vote per user per resource.
- **Bookmark** — user-resource relationship.
- **Comment** — per resource, moderatable, soft-delete.
- **AuditLog** — who approved/edited what (important for moderation).

Search: `pg_search` with a combined tsvector over `name`, `summary`, `tags.name`. Materialized view `resource_search_indices` refreshed by a job (Sidekiq-cron) for ranking (votes + recency + health).

## 6. Technical architecture

Base stack (per project conventions):

- **Rails 8** full-stack (not API-only) — Hotwire (Turbo + Stimulus) as the interactivity layer, no SPA framework.
- **Tailwind CSS** via `tailwindcss-rails`, with custom design tokens (monospace typography for metadata, dark-first palette, high contrast).
- **PostgreSQL** — UUID PKs, `paranoia` for soft-delete, `pg_search` for tsvectors, materialized views for rankings/analytics.
- **Redis + Sidekiq 7** — `sidekiq-cron` for refreshing gem health (GitHub API) and materialized views; `sidekiq-unique-jobs` to avoid duplicates in imports.
- **Pundit** — role-based policies (`guest`, `member`, `admin`) over `Submission`, `Comment`, `Resource`.
- **AASM** — state machine for `Submission` (`pending → in_review → approved/rejected`) and `Resource#status`.
- **Pagy** — pagination for catalog and admin listings.
- **Draper** — decorators for `Resource` presentation (compatibility badges, "last updated" formatting).
- **Active Storage** — gem/tool logos (local in dev, S3 in prod).
- **Karafka** — not used in MVP (no external events); evaluated in Phase 2 if connected to a usage/analytics event pipeline.
- **Sentry** for error tracking; **JWT** for public API auth (Phase 2); **Devise** only for the admin panel.

Application layers (following non-negotiable conventions):

- **Service Objects** (`ApplicationService` subclasses) for: `Resources::ApproveSubmission`, `Resources::RefreshHealthScore`, `Search::ReindexResource`, `Collections::Reorder`.
- **Query Objects** (`ActionQuery`/`FiltersActionQuery`) for: `Resources::FilteredQuery` (by category, tag, kind, compatibility), `Resources::TrendingQuery`.
- Thin controllers, centralized `rescue_from` in `ApplicationController`.
- `normalizes` on models to sanitize `slug`, `repo_url`, etc. — no business-logic callbacks.
- String-backed enums for all states (`status`, `kind`).
- RSpec + FactoryBot + WebMock/VCR (for GitHub API calls) + SimpleCov ≥90%.

## 7. UX / Design

RailsForge's own palette and typography:

- Background `rgb(10,10,10)` (near-pure black), text `rgb(250,250,250)` — high contrast, no intermediate filler grays.
- System sans-serif typography (`ui-sans-serif/system-ui`), no monospace for body copy — the "technical" look comes from layout and `$ commands`, not the font.
- Aggressive typographic hierarchy: H1 at 60px, generous whitespace, content in short card-style blocks ("Quick Start", "Command Reference", "Philosophy", "Git Integration", "Best Practices", "MCP Integration") instead of long prose.
- "Command" blocks (`$ bundle add sidekiq`) as a recurring visual element to convey immediate action.

Applied to RailsForge:

- **Docs-style layout**: fixed sidebar navigation with collapsible categories, central content, breadcrumbs.
- **Near-black background (`#0a0a0a`) / near-white text (`#fafafa`)**, system sans-serif (no custom font), optional light-mode toggle.
- **Short cards** on home/category pages (in the style of "Quick Start") instead of dense text listings — each `Resource` previews as a card with 1-2 lines, not a long paragraph.
- **Command palette** (`Cmd+K` / `Ctrl+K`) for instant search — Stimulus controller + Turbo Frame for results.
- **Resource profile pages** dense but scannable: status/compatibility badges, metrics (stars, latest release), CTA to repo/docs, related resources; the "install command" (`bundle add x`) is shown as a `$ command` block.
- **No signup friction**: browse and search without an account; login (Google/GitHub OAuth) only required to vote/submit/comment.
- Everything server-rendered with Turbo Streams for updates (votes, comments) without a page reload.

## 8. Key flows

1. **Discover**: user searches "background jobs Rails 8" → results with a quick comparison → opens a resource page → sees alternatives.
2. **Compare**: user selects 2-3 resources → side-by-side criteria table.
3. **Submit a resource**: logged-in user submits a new gem → becomes a `Submission` (AASM `pending`) → admin reviews via the panel → approved → published as a `Resource`.
4. **Curate a collection**: admin/editor creates a `Collection` ("Multi-tenant SaaS stack") and orders resources.

## 8.1 Google integration

Two concrete integrations that provide immediate value:

**a) Google OAuth (alternative login to GitHub)**
- `omniauth-google-oauth2` + `omniauth-rails_csrf_protection` gems.
- Create a project in [Google Cloud Console](https://console.cloud.google.com) → "APIs & Services" → "Credentials" → "Create OAuth client ID" (*Web application* type) → add `https://railsforge.app/users/auth/google_oauth2/callback` as the redirect URI.
- Store `GOOGLE_CLIENT_ID` / `GOOGLE_CLIENT_SECRET` in `Rails.application.credentials` (not in a versioned `.env`).
- `Devise` already supports `omniauthable`; add `:google_oauth2` as a provider alongside `:github`.
- Service Object `Auth::FromOmniauth` unifies `User` creation/login for both providers (avoids duplicating logic in the callback controller).

**b) Google Search Console + GA4 (for growth/SEO)**
- Search Console: verify the domain via a DNS TXT record or an HTML file in `public/` → lets us see which searches drive traffic to the catalog (key for knowing which gems/categories to index better).
- GA4: create a *property* in [Google Analytics](https://analytics.google.com), inject `gtag.js` in the layout (via `content_for :head` or the `gtag` gem to avoid hardcoding the snippet) — measure internal search CTR and CTAs to external repos (metric already defined in section 10).
- Both are enabled only in `production` (via a `Rails.env.production?` helper in the tag partial).

Google Cloud as infrastructure is not in scope for now (we stay on Heroku/Fly.io/Render — out of scope for this PRD), nor is Workspace integration (Docs/Sheets), unless a concrete editorial need arises.

## 9. Roadmap

| Phase | Content | Estimated duration |
|---|---|---|
| 0 | Rails 8 + Hotwire + Tailwind setup, CI, base models, seeds | 1-2 weeks |
| 1 (MVP) | Catalog, search, collections, votes, submission flow, admin | 4-6 weeks |
| 2 | Comparator, automatic gem health, ADRs, public API | 3-4 weeks |
| 3 | Newsletter, usage analytics, ranking improvements | ongoing |

## 10. Success metrics

- Published resources and submission approval rate.
- Searches with a clicked result (search CTR) > 60%.
- Resources voted/bookmarked per active user.
- Average time to "decision" (proxy: visit to comparator before leaving to an external repo).

## 11. Risks

- **Curation quality**: without active moderation it quickly degrades into a generic list → mitigate with a mandatory `AASM` review flow and assigned editors.
- **Gem health data**: dependency on the GitHub API (rate limits) → aggressive caching + Sidekiq-cron with backoff.
- **Differentiation**: the main risk isn't technical, it's content/editorial — this PRD doesn't solve that, it requires a human editorial process from day one.

## 12. Next technical steps

- Confirm product name/domain. → **Resolved: RailsForge.**
- Define the final schema for `Resource#kind` and category taxonomy (first editorial pass, not just schema).
- Initial scaffold: `rails new` (Rails 8, Hotwire, Tailwind, PostgreSQL), Pundit/AASM/Pagy/Draper/Paranoia/pg_search in the Gemfile, RSpec setup.

## 13. Implementation plan (checklist for Claude Code)

Strict execution order. Don't skip phases — each one assumes the previous is green on specs.

### Phase 0 — Project setup

- [ ] `rails new railsforge -d postgresql -j esbuild --css tailwind --skip-test` (Rails 8, Hotwire comes by default).
- [ ] Gemfile — add and `bundle install`:
  - `pundit`, `aasm`, `pagy`, `draper`, `paranoia`, `pg_search`
  - `devise`, `omniauth-google-oauth2`, `omniauth-github`, `omniauth-rails_csrf_protection`
  - `sidekiq`, `sidekiq-cron`, `sidekiq-unique-jobs`, `redis`
  - `sentry-ruby`, `sentry-rails`
  - `development, test` group: `rspec-rails`, `factory_bot_rails`, `webmock`, `vcr`, `simplecov`, `rubocop-rails-omakase`
- [ ] `rails g rspec:install`; configure `SimpleCov` with a 90% threshold in `spec/spec_helper.rb`.
- [ ] Configure `config/database.yml` and enable `pgcrypto`/`uuid-ossp` for `gen_random_uuid()`.
- [ ] `config/initializers/generators.rb` → force `primary_key_type: :uuid` by default in generators.
- [ ] Base `ApplicationRecord`: include the `normalizes` convention, no business-logic callbacks.
- [ ] `ApplicationService` (base class with `.call`) and `ActionQuery` / `FiltersActionQuery` (base classes) in `app/services` and `app/queries`.
- [ ] `ApplicationController` with centralized `rescue_from` (`Pundit::NotAuthorizedError`, `ActiveRecord::RecordNotFound`).
- [ ] Basic CI (GitHub Actions): `bundle exec rspec` + `rubocop`.
- [ ] Base Tailwind layout: `#0a0a0a` / `#fafafa` palette, sidebar + central content (see section 7).

### Phase 1 — Models and migrations (in this order, per FK dependencies)

- [ ] `User` (Devise + `omniauthable`, `guest/member/admin` roles as a string enum)
- [ ] `Category` (hierarchical, nullable `parent_id` uuid, `paranoia`)
- [ ] `Tag` (`paranoia`)
- [ ] `Resource` (`kind`, `status` string enums; `rails_compatibility` jsonb; `paranoia`; unique index on `slug` scoped to `deleted_at`)
- [ ] `ResourceTag` (join table `resource_id` + `tag_id`)
- [ ] `Collection` + `CollectionResource` (with `position`)
- [ ] `Submission` (AASM: `pending → in_review → approved/rejected`)
- [ ] `Vote` (polymorphic `votable_type`/`votable_id`, uniqueness on `user_id + votable` scoped to `deleted_at`)
- [ ] `Bookmark` (uniqueness on `user_id + resource_id`)
- [ ] `Comment` (`paranoia`)
- [ ] `Comparison` + `ComparisonCriterion` + `ComparisonScore`
- [ ] `AuditLog`
- [ ] `resource_search_indices` materialized view (raw SQL migration) + GIN index on tsvector.
- [ ] `pg_search_scope` on `Resource` over `name`, `summary`, `tags.name`.
- [ ] Factories (`FactoryBot`) for every model before moving on to controllers.
- [ ] Model specs (validations, scopes, AASM transitions) — green before Phase 2.

### Phase 2 — Application layer (services / queries / policies)

- [ ] `Resources::FilteredQuery`, `Resources::TrendingQuery` (`ActionQuery`/`FiltersActionQuery`)
- [ ] `Resources::ApproveSubmission`, `Resources::RejectSubmission` (`ApplicationService`)
- [ ] `Search::ReindexResource` (job + service that refreshes the materialized view)
- [ ] `Collections::Reorder`
- [ ] `Auth::FromOmniauth` (unifies Google/GitHub login)
- [ ] Pundit policies: `ResourcePolicy`, `SubmissionPolicy`, `CommentPolicy`
- [ ] Service/query/policy specs — green before Phase 3.

### Phase 3 — Controllers, views, Hotwire

- [ ] `ResourcesController` (`index`, `show`) using `Resources::FilteredQuery` + Pagy + Draper (`ResourceDecorator`)
- [ ] `CategoriesController`, `CollectionsController` (public read-only)
- [ ] `SubmissionsController` (`new`/`create` for members)
- [ ] `ComparisonsController` (`show` with N resources via params)
- [ ] `Admin::SubmissionsController`, `Admin::ResourcesController` (admin namespace, Pundit-gated)
- [ ] `command_palette_controller.js` Stimulus controller (`Cmd+K`) + Turbo Frame for results
- [ ] Turbo Streams for votes/bookmarks/comments without reload
- [ ] Views: short cards in index, dense profile page in show (see section 7)
- [ ] Request specs / system specs (Capybara) for the flows in section 8.

### Phase 4 — Integrations and polish

- [ ] Google OAuth + GitHub OAuth working end-to-end (section 8.1)
- [ ] GA4 + Search Console (`production` only)
- [ ] Sidekiq-cron job: refresh gem health via GitHub API (with VCR in specs)
- [ ] Realistic seeds (`db/seeds.rb`) with real Rails-ecosystem categories/resources for demo purposes
- [ ] README/CONTRIBUTING/CHANGELOG (personal brand goal, section 1.1)
- [ ] Deploy to Fly.io/Render + domain.

Each checkbox implies: code + specs + clean `rubocop` before moving to the next one. Don't advance phases with red specs.
