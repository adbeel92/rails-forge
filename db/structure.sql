SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    action character varying NOT NULL,
    auditable_type character varying NOT NULL,
    auditable_id uuid NOT NULL,
    metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: bookmarks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bookmarks (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    resource_id uuid NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying NOT NULL,
    slug character varying NOT NULL,
    parent_id uuid,
    deleted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: collection_resources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.collection_resources (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    collection_id uuid NOT NULL,
    resource_id uuid NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: collections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.collections (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying NOT NULL,
    slug character varying NOT NULL,
    description text,
    deleted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    resource_id uuid NOT NULL,
    body text NOT NULL,
    deleted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: comparison_criteria; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comparison_criteria (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    comparison_id uuid NOT NULL,
    name character varying,
    "position" integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: comparison_criterions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comparison_criterions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    comparison_id uuid NOT NULL,
    name character varying,
    "position" integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: comparison_scores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comparison_scores (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    comparison_criterion_id uuid NOT NULL,
    resource_id uuid NOT NULL,
    value character varying NOT NULL,
    notes text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: comparisons; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comparisons (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying NOT NULL,
    slug character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: resource_tags; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resource_tags (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    resource_id uuid NOT NULL,
    tag_id uuid NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: resources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resources (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying NOT NULL,
    slug character varying NOT NULL,
    kind character varying NOT NULL,
    summary text,
    repo_url character varying,
    docs_url character varying,
    status character varying DEFAULT 'pending_review'::character varying NOT NULL,
    rails_compatibility jsonb DEFAULT '[]'::jsonb NOT NULL,
    category_id uuid NOT NULL,
    deleted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: submissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.submissions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    category_id uuid NOT NULL,
    reviewer_id uuid,
    name character varying NOT NULL,
    slug character varying NOT NULL,
    kind character varying NOT NULL,
    summary text,
    repo_url character varying,
    docs_url character varying,
    rails_compatibility jsonb DEFAULT '[]'::jsonb NOT NULL,
    review_notes text,
    state character varying DEFAULT 'pending'::character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: tags; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tags (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying NOT NULL,
    deleted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email character varying DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    reset_password_token character varying,
    reset_password_sent_at timestamp(6) without time zone,
    remember_created_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    role character varying DEFAULT 'member'::character varying NOT NULL,
    provider character varying,
    uid character varying,
    deleted_at timestamp(6) without time zone
);


--
-- Name: votes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.votes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    votable_type character varying NOT NULL,
    votable_id uuid NOT NULL,
    deleted_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: resources resources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resources
    ADD CONSTRAINT resources_pkey PRIMARY KEY (id);


--
-- Name: resource_search_indices; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.resource_search_indices AS
 SELECT resources.id AS resource_id,
    to_tsvector('english'::regconfig, (((((COALESCE(resources.name, ''::character varying))::text || ' '::text) || COALESCE(resources.summary, ''::text)) || ' '::text) || COALESCE(string_agg(DISTINCT (tags.name)::text, ' '::text), ''::text))) AS document,
    count(DISTINCT votes.id) AS votes_count,
    resources.created_at AS recency
   FROM (((public.resources
     LEFT JOIN public.resource_tags ON ((resource_tags.resource_id = resources.id)))
     LEFT JOIN public.tags ON (((tags.id = resource_tags.tag_id) AND (tags.deleted_at IS NULL))))
     LEFT JOIN public.votes ON (((votes.votable_id = resources.id) AND ((votes.votable_type)::text = 'Resource'::text) AND (votes.deleted_at IS NULL))))
  WHERE (resources.deleted_at IS NULL)
  GROUP BY resources.id
  WITH NO DATA;


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- Name: bookmarks bookmarks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmarks
    ADD CONSTRAINT bookmarks_pkey PRIMARY KEY (id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: collection_resources collection_resources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_resources
    ADD CONSTRAINT collection_resources_pkey PRIMARY KEY (id);


--
-- Name: collections collections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collections
    ADD CONSTRAINT collections_pkey PRIMARY KEY (id);


--
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- Name: comparison_criteria comparison_criteria_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_criteria
    ADD CONSTRAINT comparison_criteria_pkey PRIMARY KEY (id);


--
-- Name: comparison_criterions comparison_criterions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_criterions
    ADD CONSTRAINT comparison_criterions_pkey PRIMARY KEY (id);


--
-- Name: comparison_scores comparison_scores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_scores
    ADD CONSTRAINT comparison_scores_pkey PRIMARY KEY (id);


--
-- Name: comparisons comparisons_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparisons
    ADD CONSTRAINT comparisons_pkey PRIMARY KEY (id);


--
-- Name: resource_tags resource_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resource_tags
    ADD CONSTRAINT resource_tags_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: submissions submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_pkey PRIMARY KEY (id);


--
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: votes votes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_pkey PRIMARY KEY (id);


--
-- Name: index_audit_logs_on_auditable; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_audit_logs_on_auditable ON public.audit_logs USING btree (auditable_type, auditable_id);


--
-- Name: index_audit_logs_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_audit_logs_on_user_id ON public.audit_logs USING btree (user_id);


--
-- Name: index_bookmarks_on_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_bookmarks_on_resource_id ON public.bookmarks USING btree (resource_id);


--
-- Name: index_bookmarks_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_bookmarks_on_user_id ON public.bookmarks USING btree (user_id);


--
-- Name: index_bookmarks_on_user_id_and_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_bookmarks_on_user_id_and_resource_id ON public.bookmarks USING btree (user_id, resource_id);


--
-- Name: index_categories_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_categories_on_deleted_at ON public.categories USING btree (deleted_at);


--
-- Name: index_categories_on_parent_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_categories_on_parent_id ON public.categories USING btree (parent_id);


--
-- Name: index_categories_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_categories_on_slug ON public.categories USING btree (slug) WHERE (deleted_at IS NULL);


--
-- Name: index_collection_resources_on_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_collection_resources_on_collection_id ON public.collection_resources USING btree (collection_id);


--
-- Name: index_collection_resources_on_collection_id_and_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_collection_resources_on_collection_id_and_resource_id ON public.collection_resources USING btree (collection_id, resource_id);


--
-- Name: index_collection_resources_on_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_collection_resources_on_resource_id ON public.collection_resources USING btree (resource_id);


--
-- Name: index_collections_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_collections_on_deleted_at ON public.collections USING btree (deleted_at);


--
-- Name: index_collections_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_collections_on_slug ON public.collections USING btree (slug) WHERE (deleted_at IS NULL);


--
-- Name: index_comments_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comments_on_deleted_at ON public.comments USING btree (deleted_at);


--
-- Name: index_comments_on_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comments_on_resource_id ON public.comments USING btree (resource_id);


--
-- Name: index_comments_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comments_on_user_id ON public.comments USING btree (user_id);


--
-- Name: index_comparison_criteria_on_comparison_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comparison_criteria_on_comparison_id ON public.comparison_criteria USING btree (comparison_id);


--
-- Name: index_comparison_criterions_on_comparison_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comparison_criterions_on_comparison_id ON public.comparison_criterions USING btree (comparison_id);


--
-- Name: index_comparison_scores_on_comparison_criterion_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comparison_scores_on_comparison_criterion_id ON public.comparison_scores USING btree (comparison_criterion_id);


--
-- Name: index_comparison_scores_on_criterion_and_resource; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_comparison_scores_on_criterion_and_resource ON public.comparison_scores USING btree (comparison_criterion_id, resource_id);


--
-- Name: index_comparison_scores_on_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_comparison_scores_on_resource_id ON public.comparison_scores USING btree (resource_id);


--
-- Name: index_comparisons_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_comparisons_on_slug ON public.comparisons USING btree (slug);


--
-- Name: index_resource_search_indices_on_document; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resource_search_indices_on_document ON public.resource_search_indices USING gin (document);


--
-- Name: index_resource_search_indices_on_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resource_search_indices_on_resource_id ON public.resource_search_indices USING btree (resource_id);


--
-- Name: index_resource_tags_on_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resource_tags_on_resource_id ON public.resource_tags USING btree (resource_id);


--
-- Name: index_resource_tags_on_resource_id_and_tag_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resource_tags_on_resource_id_and_tag_id ON public.resource_tags USING btree (resource_id, tag_id);


--
-- Name: index_resource_tags_on_tag_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resource_tags_on_tag_id ON public.resource_tags USING btree (tag_id);


--
-- Name: index_resources_on_category_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resources_on_category_id ON public.resources USING btree (category_id);


--
-- Name: index_resources_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resources_on_deleted_at ON public.resources USING btree (deleted_at);


--
-- Name: index_resources_on_kind; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resources_on_kind ON public.resources USING btree (kind);


--
-- Name: index_resources_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resources_on_slug ON public.resources USING btree (slug) WHERE (deleted_at IS NULL);


--
-- Name: index_resources_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resources_on_status ON public.resources USING btree (status);


--
-- Name: index_submissions_on_category_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_submissions_on_category_id ON public.submissions USING btree (category_id);


--
-- Name: index_submissions_on_reviewer_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_submissions_on_reviewer_id ON public.submissions USING btree (reviewer_id);


--
-- Name: index_submissions_on_state; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_submissions_on_state ON public.submissions USING btree (state);


--
-- Name: index_submissions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_submissions_on_user_id ON public.submissions USING btree (user_id);


--
-- Name: index_tags_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_tags_on_deleted_at ON public.tags USING btree (deleted_at);


--
-- Name: index_tags_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_tags_on_name ON public.tags USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: index_users_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_deleted_at ON public.users USING btree (deleted_at);


--
-- Name: index_users_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_email ON public.users USING btree (email);


--
-- Name: index_users_on_provider_and_uid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_provider_and_uid ON public.users USING btree (provider, uid);


--
-- Name: index_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_reset_password_token ON public.users USING btree (reset_password_token);


--
-- Name: index_votes_on_deleted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_votes_on_deleted_at ON public.votes USING btree (deleted_at);


--
-- Name: index_votes_on_user_and_votable_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_votes_on_user_and_votable_unique ON public.votes USING btree (user_id, votable_type, votable_id) WHERE (deleted_at IS NULL);


--
-- Name: index_votes_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_votes_on_user_id ON public.votes USING btree (user_id);


--
-- Name: index_votes_on_votable; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_votes_on_votable ON public.votes USING btree (votable_type, votable_id);


--
-- Name: comments fk_rails_03de2dc08c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT fk_rails_03de2dc08c FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: resource_tags fk_rails_0fa8d1b86e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resource_tags
    ADD CONSTRAINT fk_rails_0fa8d1b86e FOREIGN KEY (resource_id) REFERENCES public.resources(id);


--
-- Name: comparison_scores fk_rails_1134bb9337; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_scores
    ADD CONSTRAINT fk_rails_1134bb9337 FOREIGN KEY (comparison_criterion_id) REFERENCES public.comparison_criteria(id);


--
-- Name: audit_logs fk_rails_1f26bc34ae; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT fk_rails_1f26bc34ae FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: submissions fk_rails_243efa7478; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT fk_rails_243efa7478 FOREIGN KEY (reviewer_id) REFERENCES public.users(id);


--
-- Name: comments fk_rails_30653fd404; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT fk_rails_30653fd404 FOREIGN KEY (resource_id) REFERENCES public.resources(id);


--
-- Name: collection_resources fk_rails_32b8ad64fc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_resources
    ADD CONSTRAINT fk_rails_32b8ad64fc FOREIGN KEY (resource_id) REFERENCES public.resources(id);


--
-- Name: comparison_scores fk_rails_3d6fe7d5b0; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_scores
    ADD CONSTRAINT fk_rails_3d6fe7d5b0 FOREIGN KEY (resource_id) REFERENCES public.resources(id);


--
-- Name: bookmarks fk_rails_5d776ed021; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmarks
    ADD CONSTRAINT fk_rails_5d776ed021 FOREIGN KEY (resource_id) REFERENCES public.resources(id);


--
-- Name: collection_resources fk_rails_65eb1e80f8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_resources
    ADD CONSTRAINT fk_rails_65eb1e80f8 FOREIGN KEY (collection_id) REFERENCES public.collections(id);


--
-- Name: comparison_criterions fk_rails_68e9c37385; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_criterions
    ADD CONSTRAINT fk_rails_68e9c37385 FOREIGN KEY (comparison_id) REFERENCES public.comparisons(id);


--
-- Name: submissions fk_rails_720e7f3f79; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT fk_rails_720e7f3f79 FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- Name: categories fk_rails_82f48f7407; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT fk_rails_82f48f7407 FOREIGN KEY (parent_id) REFERENCES public.categories(id);


--
-- Name: submissions fk_rails_8d85741475; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT fk_rails_8d85741475 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: bookmarks fk_rails_c1ff6fa4ac; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmarks
    ADD CONSTRAINT fk_rails_c1ff6fa4ac FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: votes fk_rails_c9b3bef597; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT fk_rails_c9b3bef597 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: resources fk_rails_cb78bb2970; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resources
    ADD CONSTRAINT fk_rails_cb78bb2970 FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- Name: comparison_criteria fk_rails_de5096f337; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comparison_criteria
    ADD CONSTRAINT fk_rails_de5096f337 FOREIGN KEY (comparison_id) REFERENCES public.comparisons(id);


--
-- Name: resource_tags fk_rails_f7d39b25c1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resource_tags
    ADD CONSTRAINT fk_rails_f7d39b25c1 FOREIGN KEY (tag_id) REFERENCES public.tags(id);


--
-- PostgreSQL database dump complete
--

SET search_path TO "$user", public;

INSERT INTO "schema_migrations" (version) VALUES
('20260622015324'),
('20260622015133'),
('20260622004001'),
('20260622003945'),
('20260622003140'),
('20260622003011'),
('20260622002848'),
('20260622002725'),
('20260622002600'),
('20260622002354'),
('20260622002328'),
('20260622001742'),
('20260622001639'),
('20260622001432'),
('20260622001306'),
('20260622001057'),
('20260621235456'),
('20260621232032'),
('20260621223952');

