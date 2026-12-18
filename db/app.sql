--
-- PostgreSQL database dump
--

\restrict yMrV1vBRRqadujq5PxwJUJTKubjfgAkehK9WT3TAPUROmrTrrOE4I0VAJJxi83n

-- Dumped from database version 18.7 (Debian 18.7-1.pgdg12+5)
-- Dumped by pg_dump version 18.4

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


--
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;


--
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_trgm IS 'text similarity measurement and index searching based on trigrams';


--
-- Name: vector; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS vector WITH SCHEMA public;


--
-- Name: EXTENSION vector; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION vector IS 'vector data type and ivfflat and hnsw access methods';


--
-- Name: account_group; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.account_group AS ENUM (
    'HAWTHORNE'
);


--
-- Name: code_delivery_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.code_delivery_type AS ENUM (
    'EMAIL',
    'PHONE'
);


--
-- Name: gtin_source; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.gtin_source AS ENUM (
    'SUPPLIER',
    'HAWTHORNE'
);


--
-- Name: payment_method_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.payment_method_type AS ENUM (
    'CREDIT_CARD'
);


--
-- Name: payment_service; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.payment_service AS ENUM (
    'STRIPE'
);


--
-- Name: product_attr_data_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.product_attr_data_type AS ENUM (
    'Text',
    'Boolean',
    'Integer',
    'Decimal',
    'Select',
    'Reference',
    'MultiSelect'
);


--
-- Name: sewing_pattern_difficulty; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.sewing_pattern_difficulty AS ENUM (
    'BEGINNER',
    'INTERMEDIATE',
    'ADVANCED',
    'UNKNOWN'
);


--
-- Name: thread_construction; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.thread_construction AS ENUM (
    'SPUN',
    'CORE_SPUN',
    'WRAPPED',
    'FILAMENT',
    'TEXTURED',
    'MONOFILAMENT',
    'STRANDED'
);


--
-- Name: thread_fiber; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.thread_fiber AS ENUM (
    'COTTON',
    'POLYESTER',
    'NYLON',
    'RAYON',
    'SILK',
    'WOOL',
    'METALLIC'
);


--
-- Name: thread_package_kind; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.thread_package_kind AS ENUM (
    'SPOOL',
    'CONE',
    'BOBBIN'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET (pg_attver=877008062664);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN name SET (pg_attver=877008062664);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN record_type SET (pg_attver=877008062664);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN record_id SET (pg_attver=877008062664);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN blob_id SET (pg_attver=877008062664);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN created_at SET (pg_attver=877008062664);


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN key SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN filename SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN content_type SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN metadata SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN service_name SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN byte_size SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN checksum SET (pg_attver=877008114368);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN created_at SET (pg_attver=877008114368);


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);
ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET (pg_attver=877008138024);
ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN blob_id SET (pg_attver=877008138024);
ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN variation_digest SET (pg_attver=877008138024);


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: artists; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.artists (
    artist_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    token text NOT NULL,
    studio boolean DEFAULT false NOT NULL,
    website_url text,
    blog_url text,
    instagram_url text,
    facebook_url text,
    pinterest_url text,
    youtube_url text,
    tiktok_url text,
    bio_description text,
    bio_image_id bigint,
    hero_image_id bigint,
    twitter_url text,
    v2_attrs jsonb
);
ALTER TABLE ONLY public.artists ALTER COLUMN artist_id SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN handle SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN created_at SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN updated_at SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN deleted SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN deleted_at SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN token SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN studio SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN website_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN blog_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN instagram_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN facebook_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN pinterest_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN youtube_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN tiktok_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN bio_description SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN bio_image_id SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN hero_image_id SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN twitter_url SET (pg_attver=877008156792);
ALTER TABLE ONLY public.artists ALTER COLUMN v2_attrs SET (pg_attver=877008156792);


--
-- Name: artists_artist_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.artists ALTER COLUMN artist_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.artists_artist_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: collections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.collections (
    collection_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    token text NOT NULL,
    v2_attrs jsonb,
    description text
);
ALTER TABLE ONLY public.collections ALTER COLUMN collection_id SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN handle SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN created_at SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN updated_at SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN deleted SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN deleted_at SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN token SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN v2_attrs SET (pg_attver=877008195728);
ALTER TABLE ONLY public.collections ALTER COLUMN description SET (pg_attver=877008195728);


--
-- Name: collections_collection_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.collections ALTER COLUMN collection_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.collections_collection_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: countries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.countries (
    country_id bigint NOT NULL,
    handle text NOT NULL,
    code_alpha2 character(2) NOT NULL,
    code_alpha3 character(3) NOT NULL,
    code_numeric character(3) NOT NULL,
    ship_to boolean DEFAULT false NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    collect_tax boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);
ALTER TABLE ONLY public.countries ALTER COLUMN country_id SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN handle SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN code_alpha2 SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN code_alpha3 SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN code_numeric SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN ship_to SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN deleted SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN deleted_at SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN collect_tax SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN created_at SET (pg_attver=877008222352);
ALTER TABLE ONLY public.countries ALTER COLUMN updated_at SET (pg_attver=877008222352);


--
-- Name: countries_country_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.countries ALTER COLUMN country_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.countries_country_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: document_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document_types (
    document_type_id bigint NOT NULL,
    handle text NOT NULL,
    slug text NOT NULL,
    content_types text[] DEFAULT '{application/pdf}'::text[] NOT NULL,
    shown_to_shoppers boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    allows_multiple boolean DEFAULT false NOT NULL,
    CONSTRAINT document_types_ck_content_types CHECK ((cardinality(content_types) > 0))
);
ALTER TABLE ONLY public.document_types ALTER COLUMN document_type_id SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN handle SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN slug SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN content_types SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN shown_to_shoppers SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN created_at SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN updated_at SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN deleted SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN deleted_at SET (pg_attver=877008253080);
ALTER TABLE ONLY public.document_types ALTER COLUMN allows_multiple SET (pg_attver=877008253080);


--
-- Name: TABLE document_types; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.document_types IS 'the kinds of document (ex: Product / Color Card); each document has one, which sets where its file is stored, which file types it accepts, and whether shoppers see it';


--
-- Name: COLUMN document_types.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_types.handle IS 'the name, prefixed by what it belongs to (ex: Product / Color Card, Supplier / Price List)';


--
-- Name: COLUMN document_types.slug; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_types.slug IS 'the storage folder for its documents (documents/<slug>/<token>.<ext>); can''t change once it has documents';


--
-- Name: COLUMN document_types.content_types; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_types.content_types IS 'the file types its documents accept (ex: {application/pdf})';


--
-- Name: COLUMN document_types.shown_to_shoppers; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_types.shown_to_shoppers IS 'whether its documents are offered to shoppers (ex: a color card) or kept for staff only (ex: a supplier price list)';


--
-- Name: COLUMN document_types.allows_multiple; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_types.allows_multiple IS 'whether an item (ex: a product) can have several active documents of this type; when not, adding one replaces the current one (ex: a sample card''s color
  card)';


--
-- Name: document_types_document_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.document_types ALTER COLUMN document_type_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.document_types_document_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documents (
    document_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    document_type_id bigint NOT NULL,
    token text NOT NULL,
    file_key text,
    active_storage_blob_id bigint,
    content_type text,
    byte_size bigint,
    file_version bigint DEFAULT 1 NOT NULL,
    title text,
    source_url text,
    summary text,
    summary_attrs jsonb,
    summary_ai_model_prompt_id bigint,
    update_summary_with_ai boolean DEFAULT true NOT NULL
);
ALTER TABLE ONLY public.documents ALTER COLUMN document_id SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN created_at SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN updated_at SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN deleted SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN deleted_at SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN document_type_id SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN token SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN file_key SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN active_storage_blob_id SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN content_type SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN byte_size SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN file_version SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN title SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN source_url SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN summary SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN summary_attrs SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN summary_ai_model_prompt_id SET (pg_attver=877008287960);
ALTER TABLE ONLY public.documents ALTER COLUMN update_summary_with_ai SET (pg_attver=877008287960);


--
-- Name: COLUMN documents.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documents.title IS 'the name shown with the link (ex: "Metrosene Color Card"); falls back to the document type when blank';


--
-- Name: COLUMN documents.source_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documents.source_url IS 'where the file was downloaded from, if anywhere (ex: the maker''s PDF link), so it can be refreshed later';


--
-- Name: COLUMN documents.summary; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documents.summary IS 'what the document says, written by AI from the file (ex: a color card''s brand, thread line, fiber and color families); used to build product search text';


--
-- Name: COLUMN documents.summary_attrs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documents.summary_attrs IS 'the structured AI answer the summary was written from (ex: {"shades": [{"number": "0001", "name": "White"}, ...]}); not changed by a hand edit of summary';


--
-- Name: COLUMN documents.summary_ai_model_prompt_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documents.summary_ai_model_prompt_id IS 'the AI model prompt (admin db ai_model_prompts) that wrote summary';


--
-- Name: COLUMN documents.update_summary_with_ai; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documents.update_summary_with_ai IS 'whether AI writes (and rewrites) the summary; turned off by a hand edit';


--
-- Name: documents_document_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.documents ALTER COLUMN document_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.documents_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: featured_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.featured_items (
    featured_item_id bigint NOT NULL,
    featured_placement_id bigint NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    product_id bigint,
    collection_id bigint,
    artist_id bigint,
    title text,
    description text,
    starts_at timestamp with time zone,
    ends_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    CONSTRAINT featured_items_ck_description CHECK (((description IS NULL) OR (btrim(description) <> ''::text))),
    CONSTRAINT featured_items_ck_one_target CHECK ((num_nonnulls(product_id, collection_id, artist_id) = 1)),
    CONSTRAINT featured_items_ck_schedule CHECK (((starts_at IS NULL) OR (ends_at IS NULL) OR (ends_at > starts_at))),
    CONSTRAINT featured_items_ck_title CHECK (((title IS NULL) OR (btrim(title) <> ''::text)))
);
ALTER TABLE ONLY public.featured_items ALTER COLUMN featured_item_id SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN featured_placement_id SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN "position" SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN product_id SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN collection_id SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN artist_id SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN title SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN description SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN starts_at SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN ends_at SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN created_at SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN updated_at SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN deleted SET (pg_attver=916589691264);
ALTER TABLE ONLY public.featured_items ALTER COLUMN deleted_at SET (pg_attver=916589691264);


--
-- Name: TABLE featured_items; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.featured_items IS 'the hand-picked items shown in a featured placement (ex: the five kits in the "Shop our favorites" carousel on Sewing Kits); each row points at exactly one thing: a product, a
  collection or an artist';


--
-- Name: COLUMN featured_items.featured_placement_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.featured_placement_id IS 'the placement whose list this item is in';


--
-- Name: COLUMN featured_items."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items."position" IS 'the order within its placement, lowest first';


--
-- Name: COLUMN featured_items.product_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.product_id IS 'the product featured; exactly one of product_id, collection_id or artist_id is set';


--
-- Name: COLUMN featured_items.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.collection_id IS 'the fabric collection featured; exactly one of product_id, collection_id or artist_id is set';


--
-- Name: COLUMN featured_items.artist_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.artist_id IS 'the artist (designer) featured; exactly one of product_id, collection_id or artist_id is set';


--
-- Name: COLUMN featured_items.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.title IS 'a headline shown in place of the item''s own name; falls back to the item when blank';


--
-- Name: COLUMN featured_items.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.description IS 'marketing copy shown in place of the item''s own description (ex: "finish it before the holidays"); falls back to the item when blank';


--
-- Name: COLUMN featured_items.starts_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.starts_at IS 'when the item starts showing; shows right away when blank';


--
-- Name: COLUMN featured_items.ends_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_items.ends_at IS 'when the item stops showing; never stops when blank';


--
-- Name: featured_items_featured_item_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.featured_items ALTER COLUMN featured_item_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.featured_items_featured_item_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: featured_placements; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.featured_placements (
    featured_placement_id bigint NOT NULL,
    site_id bigint NOT NULL,
    handle text NOT NULL,
    heading text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    kind text,
    product_type_id bigint,
    CONSTRAINT featured_placements_ck_handle CHECK ((btrim(handle) <> ''::text)),
    CONSTRAINT featured_placements_ck_heading CHECK (((heading IS NULL) OR (btrim(heading) <> ''::text))),
    CONSTRAINT featured_placements_ck_kind CHECK (((kind IS NULL) OR (kind = ANY (ARRAY['product'::text, 'collection'::text, 'artist'::text])))),
    CONSTRAINT featured_placements_ck_product_type_id CHECK (((product_type_id IS NULL) OR (kind = 'product'::text)))
);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN featured_placement_id SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN site_id SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN handle SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN heading SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN created_at SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN updated_at SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN deleted SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN deleted_at SET (pg_attver=916522581416);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN kind SET (pg_attver=916656750736);
ALTER TABLE ONLY public.featured_placements ALTER COLUMN product_type_id SET (pg_attver=916656768968);


--
-- Name: TABLE featured_placements; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.featured_placements IS 'the spots on a site where hand-picked items are highlighted (ex: the "Shop our favorites" carousel at the top of Sewing Kits); each holds an ordered list of featured items';


--
-- Name: COLUMN featured_placements.site_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_placements.site_id IS 'the site whose page shows this placement';


--
-- Name: COLUMN featured_placements.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_placements.handle IS 'the name of the spot, unique within its site; code finds the placement by it (ex: Sewing Kits, Fabric Collections)';


--
-- Name: COLUMN featured_placements.heading; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_placements.heading IS 'the small label shown above the items (ex: Shop our favorites); nothing is shown when blank';


--
-- Name: COLUMN featured_placements.kind; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_placements.kind IS 'the only kind of item the placement accepts (product, collection or artist); any kind when blank';


--
-- Name: COLUMN featured_placements.product_type_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.featured_placements.product_type_id IS 'when kind is product, the only product type the placement accepts (ex: Sewing Kit); any product when blank';


--
-- Name: featured_placements_featured_placement_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.featured_placements ALTER COLUMN featured_placement_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.featured_placements_featured_placement_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: image_presets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.image_presets (
    image_preset_id bigint NOT NULL,
    handle text NOT NULL,
    widths integer[] NOT NULL,
    sizes text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone
);
ALTER TABLE ONLY public.image_presets ALTER COLUMN image_preset_id SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN handle SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN widths SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN sizes SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN created_at SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN updated_at SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN deleted SET (pg_attver=877008321632);
ALTER TABLE ONLY public.image_presets ALTER COLUMN deleted_at SET (pg_attver=877008321632);


--
-- Name: image_presets_image_preset_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.image_presets ALTER COLUMN image_preset_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.image_presets_image_preset_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: image_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.image_types (
    image_type_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    image_preset_id bigint NOT NULL,
    slug text
);
ALTER TABLE ONLY public.image_types ALTER COLUMN image_type_id SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN handle SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN created_at SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN updated_at SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN deleted SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN deleted_at SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN image_preset_id SET (pg_attver=877008355208);
ALTER TABLE ONLY public.image_types ALTER COLUMN slug SET (pg_attver=877008355208);


--
-- Name: image_types_image_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.image_types ALTER COLUMN image_type_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.image_types_image_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: images; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.images (
    image_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    image_type_id bigint NOT NULL,
    token text NOT NULL,
    file_key text,
    active_storage_blob_id bigint,
    content_type text,
    byte_size bigint,
    width bigint,
    height bigint,
    alt_text text,
    file_version bigint DEFAULT 1 NOT NULL,
    alt_text_ai_model_prompt_id bigint,
    update_alt_text_with_ai boolean DEFAULT true NOT NULL,
    visual_description text,
    visual_attrs jsonb,
    visual_description_ai_model_prompt_id bigint,
    update_visual_description_with_ai boolean DEFAULT true NOT NULL
);
ALTER TABLE ONLY public.images ALTER COLUMN image_id SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN created_at SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN updated_at SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN deleted SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN deleted_at SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN image_type_id SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN token SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN file_key SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN active_storage_blob_id SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN content_type SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN byte_size SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN width SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN height SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN alt_text SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN file_version SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN alt_text_ai_model_prompt_id SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN update_alt_text_with_ai SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN visual_description SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN visual_attrs SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN visual_description_ai_model_prompt_id SET (pg_attver=877008384224);
ALTER TABLE ONLY public.images ALTER COLUMN update_visual_description_with_ai SET (pg_attver=877008384224);


--
-- Name: COLUMN images.visual_description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.images.visual_description IS 'a detailed description of what the image shows (colors, motifs, theme, style), written by AI from the image alone; richer than alt_text, and used to build product search text';


--
-- Name: COLUMN images.visual_attrs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.images.visual_attrs IS 'the structured AI answer visual_description was written from (ex: {"colors": [...], "motifs": [...], "themes": [...], "style": [...]}); not changed by a hand edit of visual_description';


--
-- Name: COLUMN images.visual_description_ai_model_prompt_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.images.visual_description_ai_model_prompt_id IS 'the AI model prompt (admin db ai_model_prompts) that wrote visual_description';


--
-- Name: COLUMN images.update_visual_description_with_ai; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.images.update_visual_description_with_ai IS 'whether AI may write visual_description; turned off when it''s edited by hand, so the edit is kept';


--
-- Name: images_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.images ALTER COLUMN image_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.images_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: marketplaces; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marketplaces (
    marketplace_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    transaction_rate numeric(4,3) NOT NULL,
    margin_multiplier numeric(4,3) DEFAULT 1.000 NOT NULL,
    shipping_loss_per_100_grams numeric(4,2) DEFAULT 0.00 NOT NULL
);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN marketplace_id SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN handle SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN created_at SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN updated_at SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN deleted SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN deleted_at SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN transaction_rate SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN margin_multiplier SET (pg_attver=877008422704);
ALTER TABLE ONLY public.marketplaces ALTER COLUMN shipping_loss_per_100_grams SET (pg_attver=877008422704);


--
-- Name: marketplaces_marketplace_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.marketplaces ALTER COLUMN marketplace_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.marketplaces_marketplace_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: page_block_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.page_block_types (
    page_block_type_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    content_attrs text[] NOT NULL,
    required_content_attrs text[] NOT NULL
);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN page_block_type_id SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN handle SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN created_at SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN updated_at SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN deleted SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN deleted_at SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN content_attrs SET (pg_attver=877008452880);
ALTER TABLE ONLY public.page_block_types ALTER COLUMN required_content_attrs SET (pg_attver=877008452880);


--
-- Name: page_block_types_page_block_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.page_block_types ALTER COLUMN page_block_type_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.page_block_types_page_block_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: page_layouts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.page_layouts (
    page_layout_id bigint NOT NULL,
    site_id bigint NOT NULL,
    page_type_id bigint NOT NULL,
    page_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    published boolean NOT NULL
);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN page_layout_id SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN site_id SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN page_type_id SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN page_id SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN created_at SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN updated_at SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN deleted SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN deleted_at SET (pg_attver=877008480040);
ALTER TABLE ONLY public.page_layouts ALTER COLUMN published SET (pg_attver=877008480040);


--
-- Name: page_layouts_page_layout_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.page_layouts ALTER COLUMN page_layout_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.page_layouts_page_layout_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: page_sections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.page_sections (
    page_section_id bigint NOT NULL,
    page_layout_id bigint NOT NULL,
    page_block_type_id bigint NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    content_attrs jsonb NOT NULL,
    ui_attrs jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone
);
ALTER TABLE ONLY public.page_sections ALTER COLUMN page_section_id SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN page_layout_id SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN page_block_type_id SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN "position" SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN content_attrs SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN ui_attrs SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN created_at SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN updated_at SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN deleted SET (pg_attver=877008500920);
ALTER TABLE ONLY public.page_sections ALTER COLUMN deleted_at SET (pg_attver=877008500920);


--
-- Name: page_sections_page_section_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.page_sections ALTER COLUMN page_section_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.page_sections_page_section_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: page_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.page_types (
    page_type_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone
);
ALTER TABLE ONLY public.page_types ALTER COLUMN page_type_id SET (pg_attver=877008531176);
ALTER TABLE ONLY public.page_types ALTER COLUMN handle SET (pg_attver=877008531176);
ALTER TABLE ONLY public.page_types ALTER COLUMN created_at SET (pg_attver=877008531176);
ALTER TABLE ONLY public.page_types ALTER COLUMN updated_at SET (pg_attver=877008531176);
ALTER TABLE ONLY public.page_types ALTER COLUMN deleted SET (pg_attver=877008531176);
ALTER TABLE ONLY public.page_types ALTER COLUMN deleted_at SET (pg_attver=877008531176);


--
-- Name: page_types_page_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.page_types ALTER COLUMN page_type_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.page_types_page_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_attrs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_attrs (
    product_attr_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    handle text NOT NULL,
    key text NOT NULL,
    data_type public.product_attr_data_type NOT NULL
);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN product_attr_id SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN created_at SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN updated_at SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN deleted SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN deleted_at SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN handle SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN key SET (pg_attver=877008554560);
ALTER TABLE ONLY public.product_attrs ALTER COLUMN data_type SET (pg_attver=877008554560);


--
-- Name: product_attrs_product_attr_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_attrs ALTER COLUMN product_attr_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_attrs_product_attr_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_documents (
    product_document_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    product_id bigint NOT NULL,
    document_id bigint NOT NULL,
    order_nbr smallint DEFAULT 0 NOT NULL
);
ALTER TABLE ONLY public.product_documents ALTER COLUMN product_document_id SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN created_at SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN updated_at SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN deleted SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN deleted_at SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN product_id SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN document_id SET (pg_attver=877008584768);
ALTER TABLE ONLY public.product_documents ALTER COLUMN order_nbr SET (pg_attver=877008584768);


--
-- Name: product_documents_product_document_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_documents ALTER COLUMN product_document_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_documents_product_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_embeddings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_embeddings (
    product_embedding_id bigint NOT NULL,
    product_id bigint NOT NULL,
    model text NOT NULL,
    embedding public.vector(1024) NOT NULL,
    source_digest text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN product_embedding_id SET (pg_attver=877008605136);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN product_id SET (pg_attver=877008605136);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN model SET (pg_attver=877008605136);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN embedding SET (pg_attver=877008605136);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN source_digest SET (pg_attver=877008605136);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN created_at SET (pg_attver=877008605136);
ALTER TABLE ONLY public.product_embeddings ALTER COLUMN updated_at SET (pg_attver=877008605136);


--
-- Name: TABLE product_embeddings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.product_embeddings IS 'what each product means, as an embedding of its name and search text, for search by meaning and "more like this"; one row per product and embedding model';


--
-- Name: COLUMN product_embeddings.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_embeddings.model IS 'the embedding model that made it (ex: voyage-3.5); embeddings are only compared with ones from the same model';


--
-- Name: COLUMN product_embeddings.source_digest; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.product_embeddings.source_digest IS 'a fingerprint of the text it was made from, so it''s only made again when that text changes';


--
-- Name: product_embeddings_product_embedding_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_embeddings ALTER COLUMN product_embedding_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_embeddings_product_embedding_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_images; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_images (
    product_image_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    product_id bigint NOT NULL,
    image_id bigint NOT NULL,
    order_nbr smallint DEFAULT 0 NOT NULL
);
ALTER TABLE ONLY public.product_images ALTER COLUMN product_image_id SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN created_at SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN updated_at SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN deleted SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN deleted_at SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN product_id SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN image_id SET (pg_attver=877008631568);
ALTER TABLE ONLY public.product_images ALTER COLUMN order_nbr SET (pg_attver=877008631568);


--
-- Name: product_images_product_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_images ALTER COLUMN product_image_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_images_product_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_type_attr_options; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_type_attr_options (
    product_type_attr_option_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    product_type_attr_id bigint NOT NULL,
    handle text NOT NULL,
    order_nbr smallint DEFAULT 0 NOT NULL,
    value text NOT NULL
);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN product_type_attr_option_id SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN created_at SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN updated_at SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN deleted SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN deleted_at SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN product_type_attr_id SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN handle SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN order_nbr SET (pg_attver=877008653536);
ALTER TABLE ONLY public.product_type_attr_options ALTER COLUMN value SET (pg_attver=877008653536);


--
-- Name: product_type_attr_options_product_type_attr_option_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_type_attr_options ALTER COLUMN product_type_attr_option_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_type_attr_options_product_type_attr_option_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_type_attrs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_type_attrs (
    product_type_attr_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    product_type_id bigint NOT NULL,
    product_attr_id bigint NOT NULL,
    unit text,
    required boolean DEFAULT false NOT NULL,
    reference_table text,
    order_nbr smallint DEFAULT 0 NOT NULL
);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN product_type_attr_id SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN created_at SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN updated_at SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN deleted SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN deleted_at SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN product_type_id SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN product_attr_id SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN unit SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN required SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN reference_table SET (pg_attver=877008685648);
ALTER TABLE ONLY public.product_type_attrs ALTER COLUMN order_nbr SET (pg_attver=877008685648);


--
-- Name: product_type_attrs_product_type_attr_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_type_attrs ALTER COLUMN product_type_attr_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_type_attrs_product_type_attr_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_types (
    product_type_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    handle text NOT NULL,
    processing_cost_per_unit numeric(4,2) DEFAULT 0.00 NOT NULL,
    unit_as_fraction boolean DEFAULT false NOT NULL,
    waste_rate numeric(4,3) DEFAULT 0.000 NOT NULL,
    abbreviation text
);
ALTER TABLE ONLY public.product_types ALTER COLUMN product_type_id SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN created_at SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN updated_at SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN deleted SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN deleted_at SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN handle SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN processing_cost_per_unit SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN unit_as_fraction SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN waste_rate SET (pg_attver=877008722352);
ALTER TABLE ONLY public.product_types ALTER COLUMN abbreviation SET (pg_attver=877008722352);


--
-- Name: product_types_product_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product_types ALTER COLUMN product_type_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.product_types_product_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    product_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_id bigint NOT NULL,
    artist_id bigint,
    sale_price numeric(8,2),
    supplier_sku text,
    inventory_on_hand numeric(9,3) DEFAULT 0.000 NOT NULL,
    inventory_reserved numeric(9,3) DEFAULT 0.000 NOT NULL,
    inventory_on_order numeric(9,3) DEFAULT 0.000 NOT NULL,
    inventory_confirmed numeric(9,3) DEFAULT 0.000 NOT NULL,
    token text NOT NULL,
    gtin text,
    gtin_source public.gtin_source,
    retired_by_supplier boolean DEFAULT false NOT NULL,
    retired_by_hawthorne boolean DEFAULT false NOT NULL,
    product_type_id bigint NOT NULL,
    description text,
    pull_location_id bigint,
    pick_location_id bigint,
    pull_nbr text,
    pick_nbr text,
    min_inventory_to_stock numeric(9,3) DEFAULT 0 NOT NULL,
    v2_attrs jsonb,
    handle text NOT NULL,
    supplier_product_profile_id bigint NOT NULL,
    attrs jsonb DEFAULT '{}'::jsonb NOT NULL,
    search_text text,
    search_text_ai_model_prompt_id bigint,
    search_text_source_digest text,
    update_search_text_with_ai boolean DEFAULT true NOT NULL,
    search_vector tsvector GENERATED ALWAYS AS (((setweight(to_tsvector('english'::regconfig, COALESCE(handle, ''::text)), 'A'::"char") || setweight(to_tsvector('english'::regconfig, regexp_replace(COALESCE(search_text, ''::text), '^[^:\n]+:'::text, ''::text, 'gn'::text)), 'B'::"char")) || setweight(to_tsvector('english'::regconfig, COALESCE(description, ''::text)), 'C'::"char"))) STORED,
    CONSTRAINT pick_location_or_pull_location CHECK (((pull_location_id IS NULL) OR (pick_location_id IS NULL))),
    CONSTRAINT pick_nbr_required_with_pick_location CHECK (((pick_location_id IS NULL) OR (pick_nbr IS NOT NULL))),
    CONSTRAINT pull_nbr_required_with_pull_location CHECK (((pull_location_id IS NULL) OR (pull_nbr IS NOT NULL)))
);
ALTER TABLE ONLY public.products ALTER COLUMN product_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN created_at SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN updated_at SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN deleted SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN deleted_at SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN supplier_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN artist_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN sale_price SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN supplier_sku SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN inventory_on_hand SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN inventory_reserved SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN inventory_on_order SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN inventory_confirmed SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN token SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN gtin SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN gtin_source SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN retired_by_supplier SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN retired_by_hawthorne SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN product_type_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN description SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN pull_location_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN pick_location_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN pull_nbr SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN pick_nbr SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN min_inventory_to_stock SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN v2_attrs SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN handle SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN supplier_product_profile_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN attrs SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN search_text SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN search_text_ai_model_prompt_id SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN search_text_source_digest SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN update_search_text_with_ai SET (pg_attver=877008753472);
ALTER TABLE ONLY public.products ALTER COLUMN search_vector SET (pg_attver=877008753472);


--
-- Name: COLUMN products.search_text; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.products.search_text IS 'the words shoppers might search to find this product (themes, motifs, colors, style, project, fabric line / designer, other names), written by AI from the product''s name, description, attrs, supplier and supplier main image''s visual description; used by
  product search';


--
-- Name: COLUMN products.search_text_ai_model_prompt_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.products.search_text_ai_model_prompt_id IS 'the AI model prompt (admin db ai_model_prompts) that wrote search_text';


--
-- Name: COLUMN products.search_text_source_digest; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.products.search_text_source_digest IS 'a fingerprint of what search_text was written from, so it''s only written again when one of those changes';


--
-- Name: COLUMN products.update_search_text_with_ai; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.products.update_search_text_with_ai IS 'whether AI may write search_text; turned off when it''s edited by hand, so the edit is kept';


--
-- Name: COLUMN products.search_vector; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.products.search_vector IS 'the words product search matches on, kept up to date by postgres: the name (weighted most), then the search text (without its line labels), then the description';


--
-- Name: products_product_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.products ALTER COLUMN product_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.products_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sites; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sites (
    site_id bigint NOT NULL,
    handle text NOT NULL,
    header_version integer DEFAULT 0 NOT NULL,
    footer_version integer DEFAULT 0 NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    announcement_attrs jsonb,
    deleted_at timestamp with time zone,
    abbreviation text NOT NULL,
    mailer_send_domain_id text,
    mailer_send_webhook_secret text,
    mailer_send_welcome_template_id text,
    contact_email text,
    email_from_tagline text,
    env_handle text NOT NULL,
    checkout boolean DEFAULT true NOT NULL,
    account_group public.account_group DEFAULT 'HAWTHORNE'::public.account_group NOT NULL
);
ALTER TABLE ONLY public.sites ALTER COLUMN site_id SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN handle SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN header_version SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN footer_version SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN deleted SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN created_at SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN updated_at SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN announcement_attrs SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN deleted_at SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN abbreviation SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN mailer_send_domain_id SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN mailer_send_webhook_secret SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN mailer_send_welcome_template_id SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN contact_email SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN email_from_tagline SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN env_handle SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN checkout SET (pg_attver=877008820944);
ALTER TABLE ONLY public.sites ALTER COLUMN account_group SET (pg_attver=877008820944);


--
-- Name: sites_site_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.sites ALTER COLUMN site_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.sites_site_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: supplier_pages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.supplier_pages (
    supplier_page_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_id bigint NOT NULL,
    product_type_id bigint NOT NULL,
    hero_image_id bigint,
    description text
);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN supplier_page_id SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN created_at SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN updated_at SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN deleted SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN deleted_at SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN supplier_id SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN product_type_id SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN hero_image_id SET (pg_attver=877008860448);
ALTER TABLE ONLY public.supplier_pages ALTER COLUMN description SET (pg_attver=882682889008);


--
-- Name: TABLE supplier_pages; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.supplier_pages IS 'a supplier''s page for one product type (ex: Aurifil Thread, at /aurifil-thread); every supplier page shares one structure, and this holds what differs per page';


--
-- Name: COLUMN supplier_pages.supplier_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.supplier_pages.supplier_id IS 'the supplier the page showcases';


--
-- Name: COLUMN supplier_pages.product_type_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.supplier_pages.product_type_id IS 'the product type it showcases (ex: Thread); a supplier has one page per product type';


--
-- Name: COLUMN supplier_pages.hero_image_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.supplier_pages.hero_image_id IS 'the banner image at the top of the page (an image of type Supplier / Hero); null until one is chosen';


--
-- Name: COLUMN supplier_pages.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.supplier_pages.description IS 'the intro text shown on the page below the hero image; null until written';


--
-- Name: supplier_pages_supplier_page_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.supplier_pages ALTER COLUMN supplier_page_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.supplier_pages_supplier_page_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: supplier_product_profile_prices; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.supplier_product_profile_prices (
    supplier_product_profile_price_id bigint CONSTRAINT supplier_product_profile_pr_supplier_product_profile_p_not_null NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_product_profile_id bigint CONSTRAINT supplier_product_profile_pr_supplier_product_profile_i_not_null NOT NULL,
    marketplace_id bigint NOT NULL,
    price numeric(8,2) NOT NULL,
    calculated_price numeric(8,2) NOT NULL,
    override_calculated_price boolean DEFAULT false CONSTRAINT supplier_product_profile_pri_override_calculated_price_not_null NOT NULL,
    member_price numeric(8,2),
    preorder_discount numeric(3,2)
);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN supplier_product_profile_price_id SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN created_at SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN updated_at SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN deleted SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN deleted_at SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN supplier_product_profile_id SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN marketplace_id SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN price SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN calculated_price SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN override_calculated_price SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN member_price SET (pg_attver=877008881712);
ALTER TABLE ONLY public.supplier_product_profile_prices ALTER COLUMN preorder_discount SET (pg_attver=877008881712);


--
-- Name: supplier_product_profile_pric_supplier_product_profile_pric_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.supplier_product_profile_prices ALTER COLUMN supplier_product_profile_price_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.supplier_product_profile_pric_supplier_product_profile_pric_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: supplier_product_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.supplier_product_profiles (
    supplier_product_profile_id bigint NOT NULL,
    handle text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_id bigint NOT NULL,
    product_type_id bigint NOT NULL,
    supplier_list_price numeric(8,2) NOT NULL,
    note text,
    weight_in_grams integer NOT NULL,
    length_in_inches numeric(5,2),
    width_in_inches numeric(5,2),
    height_in_inches numeric(5,2),
    lwh boolean NOT NULL,
    volume_in_cubic_inches integer,
    msrp numeric(8,2),
    map_price numeric(8,2),
    adhere_to_map_price boolean DEFAULT false NOT NULL,
    weight_in_grams_verified boolean DEFAULT false NOT NULL,
    margin_rate numeric(4,3) DEFAULT 0.000 NOT NULL,
    landed_cost numeric(8,2) NOT NULL,
    refresh_landed_cost boolean DEFAULT false NOT NULL,
    loaded_cost numeric(8,2) NOT NULL,
    refresh_loaded_cost boolean DEFAULT false NOT NULL,
    pack_quantity numeric(9,3),
    v2_attrs jsonb,
    CONSTRAINT supplier_product_profiles_lwh_dimensions CHECK (((lwh AND (length_in_inches IS NOT NULL) AND (width_in_inches IS NOT NULL) AND (height_in_inches IS NOT NULL)) OR ((NOT lwh) AND (length_in_inches IS NULL) AND (width_in_inches IS NULL) AND (height_in_inches IS NULL)))),
    CONSTRAINT supplier_product_profiles_map_price_when_adhering CHECK (((NOT adhere_to_map_price) OR (map_price IS NOT NULL)))
);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN supplier_product_profile_id SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN handle SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN created_at SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN updated_at SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN deleted SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN deleted_at SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN supplier_id SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN product_type_id SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN supplier_list_price SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN note SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN weight_in_grams SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN length_in_inches SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN width_in_inches SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN height_in_inches SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN lwh SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN volume_in_cubic_inches SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN msrp SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN map_price SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN adhere_to_map_price SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN weight_in_grams_verified SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN margin_rate SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN landed_cost SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN refresh_landed_cost SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN loaded_cost SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN refresh_loaded_cost SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN pack_quantity SET (pg_attver=877008911128);
ALTER TABLE ONLY public.supplier_product_profiles ALTER COLUMN v2_attrs SET (pg_attver=877008911128);


--
-- Name: supplier_product_profiles_supplier_product_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.supplier_product_profiles ALTER COLUMN supplier_product_profile_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.supplier_product_profiles_supplier_product_profile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.suppliers (
    supplier_id bigint NOT NULL,
    handle text NOT NULL,
    description text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    cc_fee_rate numeric(4,3) DEFAULT 0.000 NOT NULL,
    order_note text,
    discount_rate numeric(4,3) DEFAULT 0.000 NOT NULL,
    freight_cost_per_lb numeric(4,2) DEFAULT 0.00 NOT NULL,
    reorder_note text,
    tariff_rate numeric(4,3) DEFAULT 0.000 NOT NULL,
    token text NOT NULL,
    v2_attrs jsonb,
    allow_preorder_pricing_below_map boolean DEFAULT true NOT NULL,
    allow_member_pricing_below_map boolean DEFAULT true NOT NULL,
    abbreviation text
);
ALTER TABLE ONLY public.suppliers ALTER COLUMN supplier_id SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN handle SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN description SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN created_at SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN updated_at SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN deleted SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN deleted_at SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN cc_fee_rate SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN order_note SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN discount_rate SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN freight_cost_per_lb SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN reorder_note SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN tariff_rate SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN token SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN v2_attrs SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN allow_preorder_pricing_below_map SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN allow_member_pricing_below_map SET (pg_attver=877008966112);
ALTER TABLE ONLY public.suppliers ALTER COLUMN abbreviation SET (pg_attver=877008966112);


--
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.suppliers ALTER COLUMN supplier_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.suppliers_supplier_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_bobbin_sizes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_bobbin_sizes (
    thread_bobbin_size_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    handle text NOT NULL,
    also_known_as text,
    description text,
    order_nbr smallint DEFAULT 0 NOT NULL,
    CONSTRAINT thread_bobbin_sizes_ck_also_known_as CHECK ((btrim(also_known_as) <> ''::text)),
    CONSTRAINT thread_bobbin_sizes_ck_description CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT thread_bobbin_sizes_ck_handle CHECK ((btrim(handle) <> ''::text))
);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN thread_bobbin_size_id SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN created_at SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN updated_at SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN deleted SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN deleted_at SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN handle SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN also_known_as SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN description SET (pg_attver=877009006208);
ALTER TABLE ONLY public.thread_bobbin_sizes ALTER COLUMN order_nbr SET (pg_attver=877009006208);


--
-- Name: TABLE thread_bobbin_sizes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_bobbin_sizes IS 'the sizes a prewound bobbin comes in, so a shopper can find the ones that fit their machine (ex: Class 15, L, M); a bobbin package names its size';


--
-- Name: COLUMN thread_bobbin_sizes.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_bobbin_sizes.handle IS 'the size''s name, shown to shoppers (ex: Class 15, Style L); unique, not case sensitive';


--
-- Name: COLUMN thread_bobbin_sizes.also_known_as; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_bobbin_sizes.also_known_as IS 'the other names brands and machine makers use for it (ex: A, SA156, 15J for Class 15)';


--
-- Name: COLUMN thread_bobbin_sizes.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_bobbin_sizes.description IS 'what it fits, shown to shoppers choosing a size (ex: most home sewing machines: Brother, Janome, Singer)';


--
-- Name: COLUMN thread_bobbin_sizes.order_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_bobbin_sizes.order_nbr IS 'its place among the sizes';


--
-- Name: thread_bobbin_sizes_thread_bobbin_size_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_bobbin_sizes ALTER COLUMN thread_bobbin_size_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_bobbin_sizes_thread_bobbin_size_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_colors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_colors (
    thread_color_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_id bigint NOT NULL,
    handle text NOT NULL,
    color_nbr text,
    v2_attrs jsonb,
    CONSTRAINT thread_colors_ck_color_nbr CHECK ((btrim(color_nbr) <> ''::text)),
    CONSTRAINT thread_colors_ck_handle CHECK ((btrim(handle) <> ''::text))
);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN thread_color_id SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN created_at SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN updated_at SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN deleted SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN deleted_at SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN supplier_id SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN handle SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN color_nbr SET (pg_attver=877009043952);
ALTER TABLE ONLY public.thread_colors ALTER COLUMN v2_attrs SET (pg_attver=877009043952);


--
-- Name: TABLE thread_colors; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_colors IS 'a brand''s thread color (ex: Mettler 2615 Aluminium); the same color across the brand''s lines. a thread product names its color in its attrs (thread_color, a Reference attr)';


--
-- Name: COLUMN thread_colors.supplier_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_colors.supplier_id IS 'the brand whose color it is';


--
-- Name: COLUMN thread_colors.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_colors.handle IS 'the color''s name as the brand prints it (ex: Aluminium); may repeat within a brand when the colors have different numbers';


--
-- Name: COLUMN thread_colors.color_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_colors.color_nbr IS 'the color number as the brand prints it, leading zeros kept (ex: 0001, 2615); unique within its brand; blank for a brand that only names its colors';


--
-- Name: COLUMN thread_colors.v2_attrs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_colors.v2_attrs IS 'the v2 thread_color_types row it was transferred from';


--
-- Name: thread_colors_thread_color_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_colors ALTER COLUMN thread_color_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_colors_thread_color_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_line_packages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_line_packages (
    thread_line_package_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    thread_line_id bigint NOT NULL,
    supplier_product_profile_id bigint,
    handle text NOT NULL,
    item_nbr text,
    length_m integer,
    length_yd integer,
    order_nbr smallint DEFAULT 0 NOT NULL,
    v2_attrs jsonb,
    kind public.thread_package_kind DEFAULT 'SPOOL'::public.thread_package_kind NOT NULL,
    thread_bobbin_size_id bigint,
    bobbins_per_pack smallint,
    CONSTRAINT thread_line_packages_ck_bobbin_details CHECK (((kind = 'BOBBIN'::public.thread_package_kind) OR ((thread_bobbin_size_id IS NULL) AND (bobbins_per_pack IS NULL)))),
    CONSTRAINT thread_line_packages_ck_bobbins_per_pack CHECK ((bobbins_per_pack > 0)),
    CONSTRAINT thread_line_packages_ck_handle CHECK ((btrim(handle) <> ''::text)),
    CONSTRAINT thread_line_packages_ck_length_m CHECK ((length_m > 0)),
    CONSTRAINT thread_line_packages_ck_length_yd CHECK ((length_yd > 0))
);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN thread_line_package_id SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN created_at SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN updated_at SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN deleted SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN deleted_at SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN thread_line_id SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN supplier_product_profile_id SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN handle SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN item_nbr SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN length_m SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN length_yd SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN order_nbr SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN v2_attrs SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN kind SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN thread_bobbin_size_id SET (pg_attver=877009077576);
ALTER TABLE ONLY public.thread_line_packages ALTER COLUMN bobbins_per_pack SET (pg_attver=877009077576);


--
-- Name: TABLE thread_line_packages; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_line_packages IS 'the package sizes a thread line comes in (ex: Aurifil 40wt as Small Spool, Large Spool and Cone); a thread product is a line''s package in a color (thread_line_package and thread_color attrs)';


--
-- Name: COLUMN thread_line_packages.supplier_product_profile_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.supplier_product_profile_id IS 'the profile with its cost, dimensions and shipping, shared across lines (ex: Aurifil Large Spool); a product of this package uses it';


--
-- Name: COLUMN thread_line_packages.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.handle IS 'the package''s name (ex: Large Spool, Cone); unique within its line';


--
-- Name: COLUMN thread_line_packages.item_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.item_nbr IS 'the maker''s item number for this line and size, if any (ex: Mettler 9161)';


--
-- Name: COLUMN thread_line_packages.length_m; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.length_m IS 'how much thread it holds, in meters (ex: 1000); for prewound bobbins, on each bobbin';


--
-- Name: COLUMN thread_line_packages.length_yd; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.length_yd IS 'how much thread it holds, in yards (ex: 1094); for prewound bobbins, on each bobbin';


--
-- Name: COLUMN thread_line_packages.order_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.order_nbr IS 'its place among the line''s packages (ex: small to large)';


--
-- Name: COLUMN thread_line_packages.v2_attrs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.v2_attrs IS 'the v2 thread_package_types row it was made from';


--
-- Name: COLUMN thread_line_packages.kind; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.kind IS 'what the thread comes on: a spool, a cone, or prewound bobbins (ex: Riley Blake 60wt Prewound Bobbin Size 15); shoppers filter by it';


--
-- Name: COLUMN thread_line_packages.thread_bobbin_size_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.thread_bobbin_size_id IS 'for prewound bobbins, the bobbin size they are, so a shopper finds the ones that fit their machine; null for a spool or cone';


--
-- Name: COLUMN thread_line_packages.bobbins_per_pack; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_packages.bobbins_per_pack IS 'for prewound bobbins, how many come in one pack (ex: 10); null for a spool or cone, or when not known';


--
-- Name: thread_line_packages_thread_line_package_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_line_packages ALTER COLUMN thread_line_package_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_line_packages_thread_line_package_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_line_uses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_line_uses (
    thread_line_use_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    thread_line_id bigint NOT NULL,
    thread_use_id bigint NOT NULL,
    rating smallint,
    CONSTRAINT thread_line_uses_ck_rating CHECK (((rating >= 1) AND (rating <= 3)))
);
ALTER TABLE ONLY public.thread_line_uses ALTER COLUMN thread_line_use_id SET (pg_attver=877009123344);
ALTER TABLE ONLY public.thread_line_uses ALTER COLUMN created_at SET (pg_attver=877009123344);
ALTER TABLE ONLY public.thread_line_uses ALTER COLUMN updated_at SET (pg_attver=877009123344);
ALTER TABLE ONLY public.thread_line_uses ALTER COLUMN thread_line_id SET (pg_attver=877009123344);
ALTER TABLE ONLY public.thread_line_uses ALTER COLUMN thread_use_id SET (pg_attver=877009123344);
ALTER TABLE ONLY public.thread_line_uses ALTER COLUMN rating SET (pg_attver=877009123344);


--
-- Name: TABLE thread_line_uses; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_line_uses IS 'what a thread line is good for: a category (ex: Quilting) or a method (ex: Hand Quilting), as its brand recommends it';


--
-- Name: COLUMN thread_line_uses.rating; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_line_uses.rating IS 'how well suited, 1-3, as Mettler / ASPO rate their categories with dots (ex: ASPO 30 Sewing 3, Embroidery 1); null when the brand just lists it (ex: Aurifil''s methods)';


--
-- Name: thread_line_uses_thread_line_use_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_line_uses ALTER COLUMN thread_line_use_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_line_uses_thread_line_use_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_lines; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_lines (
    thread_line_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_id bigint NOT NULL,
    handle text NOT NULL,
    description text,
    order_nbr smallint DEFAULT 0 NOT NULL,
    v2_attrs jsonb,
    weight smallint,
    construction public.thread_construction,
    fiber public.thread_fiber,
    fineness text,
    ply smallint,
    tex numeric(6,1),
    machine_needle_recommendation text,
    tensile_strength_in_cn integer,
    stretch_pct_before_breaking numeric(4,1),
    longarm_needle_recommendation text,
    hand_needle_recommendation text,
    bobbin_thread_line_id bigint,
    fiber_variety text,
    finish text,
    ticket_nbr smallint,
    oeko_tex_certified boolean DEFAULT false NOT NULL,
    longarm_bobbin_thread_line_id bigint,
    thread_shade_card_id bigint,
    hero_image_id bigint,
    tile_image_id bigint,
    token text NOT NULL,
    short_description text,
    CONSTRAINT thread_lines_ck_fiber_variety CHECK ((btrim(fiber_variety) <> ''::text)),
    CONSTRAINT thread_lines_ck_fineness CHECK ((btrim(fineness) <> ''::text)),
    CONSTRAINT thread_lines_ck_finish CHECK ((btrim(finish) <> ''::text)),
    CONSTRAINT thread_lines_ck_hand_needle_recommendation CHECK ((btrim(hand_needle_recommendation) <> ''::text)),
    CONSTRAINT thread_lines_ck_handle CHECK ((btrim(handle) <> ''::text)),
    CONSTRAINT thread_lines_ck_longarm_needle_recommendation CHECK ((btrim(longarm_needle_recommendation) <> ''::text)),
    CONSTRAINT thread_lines_ck_machine_needle_recommendation CHECK ((btrim(machine_needle_recommendation) <> ''::text)),
    CONSTRAINT thread_lines_ck_ply CHECK ((ply > 0)),
    CONSTRAINT thread_lines_ck_short_description CHECK ((btrim(short_description) <> ''::text)),
    CONSTRAINT thread_lines_ck_stretch_pct_before_breaking CHECK ((stretch_pct_before_breaking > (0)::numeric)),
    CONSTRAINT thread_lines_ck_tensile_strength_in_cn CHECK ((tensile_strength_in_cn > 0)),
    CONSTRAINT thread_lines_ck_tex CHECK ((tex > (0)::numeric)),
    CONSTRAINT thread_lines_ck_ticket_nbr CHECK ((ticket_nbr > 0)),
    CONSTRAINT thread_lines_ck_weight CHECK ((weight > 0))
);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN thread_line_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN created_at SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN updated_at SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN deleted SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN deleted_at SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN supplier_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN handle SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN description SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN order_nbr SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN v2_attrs SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN weight SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN construction SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN fiber SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN fineness SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN ply SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN tex SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN machine_needle_recommendation SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN tensile_strength_in_cn SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN stretch_pct_before_breaking SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN longarm_needle_recommendation SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN hand_needle_recommendation SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN bobbin_thread_line_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN fiber_variety SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN finish SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN ticket_nbr SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN oeko_tex_certified SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN longarm_bobbin_thread_line_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN thread_shade_card_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN hero_image_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN tile_image_id SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN token SET (pg_attver=877009142544);
ALTER TABLE ONLY public.thread_lines ALTER COLUMN short_description SET (pg_attver=878421475744);


--
-- Name: TABLE thread_lines; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_lines IS 'a brand''s thread line (ex: Mettler Metrosene, Aurifil Mako); a thread product names its line in its attrs (thread_line, a Reference attr)';


--
-- Name: COLUMN thread_lines.supplier_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.supplier_id IS 'the brand that makes it';


--
-- Name: COLUMN thread_lines.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.handle IS 'the line''s name (ex: Silk-Finish Cotton Multi 50wt); unique within its brand';


--
-- Name: COLUMN thread_lines.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.description IS 'what the line is and what it''s for, shown to shoppers';


--
-- Name: COLUMN thread_lines.order_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.order_nbr IS 'its place among the brand''s lines';


--
-- Name: COLUMN thread_lines.v2_attrs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.v2_attrs IS 'the v2 thread_types row it was transferred from';


--
-- Name: COLUMN thread_lines.weight; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.weight IS 'the thread weight (wt) the brand publishes (ex: 50 for Aurifil 50wt); null when it uses another system (ex: ASPO''s ticket 120), see tex';


--
-- Name: COLUMN thread_lines.construction; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.construction IS 'how the thread is made (ex: SPUN, CORE_SPUN, FILAMENT)';


--
-- Name: COLUMN thread_lines.fiber; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.fiber IS 'what it''s made of; for a blend, its main / core fiber (ex: POLYESTER for Denim Doc''s polyester core)';


--
-- Name: COLUMN thread_lines.fineness; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.fineness IS 'its fineness as the brand prints it (ex: Nm 68/2 (dtex 147×2))';


--
-- Name: COLUMN thread_lines.ply; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.ply IS 'how many plies (or strands, for floss) are twisted together (ex: 2)';


--
-- Name: COLUMN thread_lines.tex; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.tex IS 'its thickness in tex, grams per 1000 m of finished thread (ex: 29.4 for dtex 147×2); comparable across brands, unlike weight';


--
-- Name: COLUMN thread_lines.machine_needle_recommendation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.machine_needle_recommendation IS 'the sewing machine needles the brand recommends, type and size (ex: Topstitch or Sharp 80/12 or 90/14, Nm 70–80)';


--
-- Name: COLUMN thread_lines.tensile_strength_in_cn; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.tensile_strength_in_cn IS 'its tensile strength, the force it takes to break it, in centinewtons (ex: 1600); not the ticket number some brands label "Strength" (ex: Mettler''s No. 100)';


--
-- Name: COLUMN thread_lines.stretch_pct_before_breaking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.stretch_pct_before_breaking IS 'how far it stretches before breaking, in percent (ex: 19)';


--
-- Name: COLUMN thread_lines.longarm_needle_recommendation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.longarm_needle_recommendation IS 'the longarm machine needles the brand recommends (ex: MR 2.5 or 3.0)';


--
-- Name: COLUMN thread_lines.hand_needle_recommendation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.hand_needle_recommendation IS 'the hand sewing needles the brand recommends, type and size (ex: Straw, Sharps, or Appliqué size 10 or 11)';


--
-- Name: COLUMN thread_lines.bobbin_thread_line_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.bobbin_thread_line_id IS 'the line the brand recommends in the bobbin with this one (ex: Aurifil 50wt for 80wt, 40wt for 12wt); may be itself or another brand''s line, null when none (ex: hand-only floss)';


--
-- Name: COLUMN thread_lines.fiber_variety; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.fiber_variety IS 'the fiber''s variety or grade, as the brand names it (ex: Egyptian, Mako, Pima, Trilobal, Recycled); shown before the fiber (ex: 100% Egyptian Cotton)';


--
-- Name: COLUMN thread_lines.finish; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.finish IS 'how the thread is finished, as the brand describes it (ex: Double gassed & mercerized, Matte, High sheen)';


--
-- Name: COLUMN thread_lines.ticket_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.ticket_nbr IS 'the ticket number the brand prints (ex: 100 for Mettler Metrosene, 120 for ASPO 120), a thickness label where higher is thinner; some brands head it "Strength" or "No."; null when the brand uses weight (wt) instead, see tex to compare';


--
-- Name: COLUMN thread_lines.oeko_tex_certified; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.oeko_tex_certified IS 'whether the brand certifies this line to OEKO-TEX® (tested free of harmful substances, ex: Mettler Metrosene, STANDARD 100); set only once the brand names the line, not from a brand-wide claim';


--
-- Name: COLUMN thread_lines.longarm_bobbin_thread_line_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.longarm_bobbin_thread_line_id IS 'the line the brand recommends in the bobbin with this one on a longarm machine, when it differs from or adds to bobbin_thread_line_id; may be itself or another brand''s line, null when none';


--
-- Name: COLUMN thread_lines.thread_shade_card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.thread_shade_card_id IS 'the shade card its colors are shown on, and sorted by (ex: Silk-Finish Cotton for Mettler Silk-Finish Cotton 50); null when it has none yet';


--
-- Name: COLUMN thread_lines.hero_image_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.hero_image_id IS 'the banner image at the top of the line''s own page (an image of type Thread Line / Hero); null until one is chosen';


--
-- Name: COLUMN thread_lines.tile_image_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.tile_image_id IS 'the smaller image on its supplier''s page (ex: /aurifil-thread) that links to the line (an image of type Thread Line / Tile); null until one is chosen';


--
-- Name: COLUMN thread_lines.token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.token IS 'the storefront url''s lookup key (ex: /aurifil-thread/8wt-<token>), so links keep working if the line is renamed';


--
-- Name: COLUMN thread_lines.short_description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_lines.short_description IS 'a one- or two-sentence summary of the line, shown to shoppers where the full description is too long (ex: on its supplier''s page tile)';


--
-- Name: thread_lines_thread_line_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_lines ALTER COLUMN thread_line_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_lines_thread_line_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_shade_card_colors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_shade_card_colors (
    thread_shade_card_color_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    thread_shade_card_id bigint NOT NULL,
    thread_color_id bigint NOT NULL,
    order_nbr integer DEFAULT 0 NOT NULL
);
ALTER TABLE ONLY public.thread_shade_card_colors ALTER COLUMN thread_shade_card_color_id SET (pg_attver=877009211960);
ALTER TABLE ONLY public.thread_shade_card_colors ALTER COLUMN created_at SET (pg_attver=877009211960);
ALTER TABLE ONLY public.thread_shade_card_colors ALTER COLUMN updated_at SET (pg_attver=877009211960);
ALTER TABLE ONLY public.thread_shade_card_colors ALTER COLUMN thread_shade_card_id SET (pg_attver=877009211960);
ALTER TABLE ONLY public.thread_shade_card_colors ALTER COLUMN thread_color_id SET (pg_attver=877009211960);
ALTER TABLE ONLY public.thread_shade_card_colors ALTER COLUMN order_nbr SET (pg_attver=877009211960);


--
-- Name: TABLE thread_shade_card_colors; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_shade_card_colors IS 'the colors on a shade card, in the card''s order; a color is on a card once, and can be on several cards, in different places';


--
-- Name: COLUMN thread_shade_card_colors.order_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_shade_card_colors.order_nbr IS 'its place on the card (ex: 1 for the first color, then 2, ...), so its lines'' colors sort as the card shows them';


--
-- Name: thread_shade_card_colors_thread_shade_card_color_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_shade_card_colors ALTER COLUMN thread_shade_card_color_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_shade_card_colors_thread_shade_card_color_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_shade_cards; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_shade_cards (
    thread_shade_card_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    supplier_id bigint NOT NULL,
    handle text NOT NULL,
    CONSTRAINT thread_shade_cards_ck_handle CHECK ((btrim(handle) <> ''::text))
);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN thread_shade_card_id SET (pg_attver=877009231712);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN created_at SET (pg_attver=877009231712);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN updated_at SET (pg_attver=877009231712);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN deleted SET (pg_attver=877009231712);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN deleted_at SET (pg_attver=877009231712);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN supplier_id SET (pg_attver=877009231712);
ALTER TABLE ONLY public.thread_shade_cards ALTER COLUMN handle SET (pg_attver=877009231712);


--
-- Name: TABLE thread_shade_cards; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_shade_cards IS 'a maker''s shade card: its thread colors in the order the card shows them (see thread_shade_card_colors); a thread line''s colors are sorted as its card shows them (thread_lines.thread_shade_card_id), and one card can be several lines'' (ex: Mettler Silk-Finish Cotton, for 28, 40, 50 and 60)';


--
-- Name: COLUMN thread_shade_cards.supplier_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_shade_cards.supplier_id IS 'the maker whose card it is; its colors are the maker''s (thread_colors.supplier_id)';


--
-- Name: COLUMN thread_shade_cards.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_shade_cards.handle IS 'the card''s name, as the maker titles it (ex: Silk-Finish Cotton, Metrosene, Poly Sheen); unique within its maker, not case sensitive';


--
-- Name: thread_shade_cards_thread_shade_card_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_shade_cards ALTER COLUMN thread_shade_card_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_shade_cards_thread_shade_card_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: thread_uses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thread_uses (
    thread_use_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    parent_thread_use_id bigint,
    handle text NOT NULL,
    order_nbr smallint DEFAULT 0 NOT NULL,
    CONSTRAINT thread_uses_ck_handle CHECK ((btrim(handle) <> ''::text)),
    CONSTRAINT thread_uses_ck_parent_not_self CHECK ((parent_thread_use_id <> thread_use_id))
);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN thread_use_id SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN created_at SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN updated_at SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN deleted SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN deleted_at SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN parent_thread_use_id SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN handle SET (pg_attver=877009264144);
ALTER TABLE ONLY public.thread_uses ALTER COLUMN order_nbr SET (pg_attver=877009264144);


--
-- Name: TABLE thread_uses; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.thread_uses IS 'what thread is used for: broad categories (ex: Quilting, the ones Mettler / ASPO rate 1-3) and the methods under them (ex: Hand Quilting, English Paper Piecing); a line names its uses in thread_line_uses';


--
-- Name: COLUMN thread_uses.parent_thread_use_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_uses.parent_thread_use_id IS 'the category a method belongs to (ex: Quilting for Hand Quilting); null for a category, or a method without one (ex: Fiber Art)';


--
-- Name: COLUMN thread_uses.handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_uses.handle IS 'the use''s name, shown to shoppers (ex: English Paper Piecing); unique, not case sensitive';


--
-- Name: COLUMN thread_uses.order_nbr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.thread_uses.order_nbr IS 'its place among its category''s methods, or among the categories';


--
-- Name: thread_uses_thread_use_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.thread_uses ALTER COLUMN thread_use_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.thread_uses_thread_use_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: us_states; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.us_states (
    us_state_id bigint NOT NULL,
    handle text NOT NULL,
    code_alpha2 character(2) NOT NULL,
    ship_to boolean DEFAULT true NOT NULL,
    collect_tax boolean DEFAULT false NOT NULL,
    contiguous boolean DEFAULT false NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);
ALTER TABLE ONLY public.us_states ALTER COLUMN us_state_id SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN handle SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN code_alpha2 SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN ship_to SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN collect_tax SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN contiguous SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN deleted SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN deleted_at SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN created_at SET (pg_attver=877009295392);
ALTER TABLE ONLY public.us_states ALTER COLUMN updated_at SET (pg_attver=877009295392);


--
-- Name: us_states_us_state_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.us_states ALTER COLUMN us_state_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.us_states_us_state_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_addresses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_addresses (
    user_address_id bigint NOT NULL,
    user_id bigint NOT NULL,
    token text NOT NULL,
    name text NOT NULL,
    street_address text NOT NULL,
    street_address_extended text,
    city text NOT NULL,
    state_province text NOT NULL,
    postal_code text NOT NULL,
    country_code_alpha2 character(2) CONSTRAINT user_shipping_addresses_country_code_alpha2_not_null NOT NULL,
    phone_number text NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_checkout_selected_at timestamp with time zone,
    deleted_at timestamp with time zone,
    "default" boolean DEFAULT false NOT NULL
);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN user_address_id SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN user_id SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN token SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN name SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN street_address SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN street_address_extended SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN city SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN state_province SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN postal_code SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN country_code_alpha2 SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN phone_number SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN deleted SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN created_at SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN updated_at SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN last_checkout_selected_at SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN deleted_at SET (pg_attver=877009326568);
ALTER TABLE ONLY public.user_addresses ALTER COLUMN "default" SET (pg_attver=877009326568);


--
-- Name: user_addresses_user_address_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.user_addresses ALTER COLUMN user_address_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_addresses_user_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_payment_methods; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_payment_methods (
    user_payment_method_id bigint NOT NULL,
    user_id bigint NOT NULL,
    payment_method_type public.payment_method_type NOT NULL,
    stripe_payment_method_id text,
    deleted boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at timestamp with time zone,
    "default" boolean DEFAULT false NOT NULL,
    token text NOT NULL,
    last_checkout_selected_at timestamp with time zone,
    fingerprint text,
    service public.payment_service NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN user_payment_method_id SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN user_id SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN payment_method_type SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN stripe_payment_method_id SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN deleted SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN created_at SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN deleted_at SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN "default" SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN token SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN last_checkout_selected_at SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN fingerprint SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN service SET (pg_attver=877009368776);
ALTER TABLE ONLY public.user_payment_methods ALTER COLUMN updated_at SET (pg_attver=877009368776);


--
-- Name: user_payment_methods_user_payment_method_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.user_payment_methods ALTER COLUMN user_payment_method_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_payment_methods_user_payment_method_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_sites; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_sites (
    user_site_id bigint NOT NULL,
    site_id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_created_on_site boolean DEFAULT false NOT NULL,
    first_signed_in_at timestamp with time zone,
    last_signed_in_at timestamp with time zone,
    sign_in_count integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    keep_signed_in boolean DEFAULT false NOT NULL,
    sign_in_code character varying(6),
    sign_in_code_created_at timestamp with time zone,
    sign_in_code_failed_attempts_count smallint,
    new_phone_number text,
    new_phone_number_code character varying(6),
    new_phone_number_code_created_at timestamp with time zone,
    new_phone_number_code_failed_attempts_count smallint,
    new_email text,
    new_email_code character varying(6),
    new_email_code_created_at timestamp with time zone,
    new_email_code_failed_attempts_count smallint,
    delete_account_code character varying(6),
    delete_account_code_created_at timestamp with time zone,
    delete_account_code_failed_attempts_count smallint
);
ALTER TABLE ONLY public.user_sites ALTER COLUMN user_site_id SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN site_id SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN user_id SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN user_created_on_site SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN first_signed_in_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN last_signed_in_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN sign_in_count SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN created_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN updated_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN keep_signed_in SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN sign_in_code SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN sign_in_code_created_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN sign_in_code_failed_attempts_count SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_phone_number SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_phone_number_code SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_phone_number_code_created_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_phone_number_code_failed_attempts_count SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_email SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_email_code SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_email_code_created_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN new_email_code_failed_attempts_count SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN delete_account_code SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN delete_account_code_created_at SET (pg_attver=877009399856);
ALTER TABLE ONLY public.user_sites ALTER COLUMN delete_account_code_failed_attempts_count SET (pg_attver=877009399856);


--
-- Name: user_sites_user_site_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.user_sites ALTER COLUMN user_site_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_sites_user_site_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    user_id bigint NOT NULL,
    token text NOT NULL,
    email text NOT NULL,
    email_verified boolean DEFAULT false NOT NULL,
    phone_number text,
    sign_in_code_default_delivery public.code_delivery_type DEFAULT 'EMAIL'::public.code_delivery_type CONSTRAINT users_pin_default_delivery_not_null NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    name text,
    account_group public.account_group NOT NULL,
    deleted_at timestamp with time zone,
    stripe_customer_id text
);
ALTER TABLE ONLY public.users ALTER COLUMN user_id SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN token SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN email SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN email_verified SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN phone_number SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN sign_in_code_default_delivery SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN created_at SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN updated_at SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN deleted SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN name SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN account_group SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN deleted_at SET (pg_attver=877009433672);
ALTER TABLE ONLY public.users ALTER COLUMN stripe_customer_id SET (pg_attver=877009433672);


--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: artists artists_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_pkey PRIMARY KEY (artist_id);


--
-- Name: artists artists_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_uk_handle UNIQUE (handle);


--
-- Name: artists artists_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_uk_token UNIQUE (token);


--
-- Name: collections collections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collections
    ADD CONSTRAINT collections_pkey PRIMARY KEY (collection_id);


--
-- Name: countries countries_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_pk PRIMARY KEY (country_id);


--
-- Name: countries countries_uk_code_alpha2; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_uk_code_alpha2 UNIQUE (code_alpha2);


--
-- Name: countries countries_uk_code_alpha3; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_uk_code_alpha3 UNIQUE (code_alpha3);


--
-- Name: countries countries_uk_code_numeric; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_uk_code_numeric UNIQUE (code_numeric);


--
-- Name: countries countries_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_uk_handle UNIQUE (handle);


--
-- Name: document_types document_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_types
    ADD CONSTRAINT document_types_pkey PRIMARY KEY (document_type_id);


--
-- Name: document_types document_types_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_types
    ADD CONSTRAINT document_types_uk_handle UNIQUE (handle);


--
-- Name: document_types document_types_uk_slug; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_types
    ADD CONSTRAINT document_types_uk_slug UNIQUE (slug);


--
-- Name: documents documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_pkey PRIMARY KEY (document_id);


--
-- Name: documents documents_uk_file_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_uk_file_key UNIQUE (file_key);


--
-- Name: documents documents_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_uk_token UNIQUE (token);


--
-- Name: featured_items featured_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_items
    ADD CONSTRAINT featured_items_pkey PRIMARY KEY (featured_item_id);


--
-- Name: featured_placements featured_placements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_placements
    ADD CONSTRAINT featured_placements_pkey PRIMARY KEY (featured_placement_id);


--
-- Name: image_presets image_presets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.image_presets
    ADD CONSTRAINT image_presets_pkey PRIMARY KEY (image_preset_id);


--
-- Name: image_presets image_presets_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.image_presets
    ADD CONSTRAINT image_presets_uk_handle UNIQUE (handle);


--
-- Name: image_types image_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.image_types
    ADD CONSTRAINT image_types_pkey PRIMARY KEY (image_type_id);


--
-- Name: image_types image_types_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.image_types
    ADD CONSTRAINT image_types_uk_handle UNIQUE (handle);


--
-- Name: images images_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT images_pkey PRIMARY KEY (image_id);


--
-- Name: images images_uk_file_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT images_uk_file_key UNIQUE (file_key);


--
-- Name: images images_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT images_uk_token UNIQUE (token);


--
-- Name: marketplaces marketplaces_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketplaces
    ADD CONSTRAINT marketplaces_pkey PRIMARY KEY (marketplace_id);


--
-- Name: marketplaces marketplaces_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketplaces
    ADD CONSTRAINT marketplaces_uk_handle UNIQUE (handle);


--
-- Name: page_block_types page_block_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_block_types
    ADD CONSTRAINT page_block_types_pkey PRIMARY KEY (page_block_type_id);


--
-- Name: page_block_types page_block_types_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_block_types
    ADD CONSTRAINT page_block_types_uk_handle UNIQUE (handle);


--
-- Name: page_layouts page_layouts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_layouts
    ADD CONSTRAINT page_layouts_pkey PRIMARY KEY (page_layout_id);


--
-- Name: page_layouts page_layouts_uk_site_id_page_type_id_page_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_layouts
    ADD CONSTRAINT page_layouts_uk_site_id_page_type_id_page_id UNIQUE (site_id, page_type_id, page_id);


--
-- Name: page_sections page_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_sections
    ADD CONSTRAINT page_sections_pkey PRIMARY KEY (page_section_id);


--
-- Name: page_types page_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_types
    ADD CONSTRAINT page_types_pkey PRIMARY KEY (page_type_id);


--
-- Name: page_types page_types_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_types
    ADD CONSTRAINT page_types_uk_handle UNIQUE (handle);


--
-- Name: product_attrs product_attrs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_attrs
    ADD CONSTRAINT product_attrs_pkey PRIMARY KEY (product_attr_id);


--
-- Name: product_attrs product_attrs_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_attrs
    ADD CONSTRAINT product_attrs_uk_handle UNIQUE (handle);


--
-- Name: product_attrs product_attrs_uk_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_attrs
    ADD CONSTRAINT product_attrs_uk_key UNIQUE (key);


--
-- Name: product_documents product_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_documents
    ADD CONSTRAINT product_documents_pkey PRIMARY KEY (product_document_id);


--
-- Name: product_embeddings product_embeddings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_embeddings
    ADD CONSTRAINT product_embeddings_pkey PRIMARY KEY (product_embedding_id);


--
-- Name: product_embeddings product_embeddings_uk_product_id_model; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_embeddings
    ADD CONSTRAINT product_embeddings_uk_product_id_model UNIQUE (product_id, model);


--
-- Name: product_images product_images_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_pkey PRIMARY KEY (product_image_id);


--
-- Name: product_type_attr_options product_type_attr_options_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attr_options
    ADD CONSTRAINT product_type_attr_options_pkey PRIMARY KEY (product_type_attr_option_id);


--
-- Name: product_type_attr_options product_type_attr_options_uk_product_type_attr_id_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attr_options
    ADD CONSTRAINT product_type_attr_options_uk_product_type_attr_id_handle UNIQUE (product_type_attr_id, handle);


--
-- Name: product_type_attr_options product_type_attr_options_uk_product_type_attr_id_value; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attr_options
    ADD CONSTRAINT product_type_attr_options_uk_product_type_attr_id_value UNIQUE (product_type_attr_id, value);


--
-- Name: product_type_attrs product_type_attrs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attrs
    ADD CONSTRAINT product_type_attrs_pkey PRIMARY KEY (product_type_attr_id);


--
-- Name: product_type_attrs product_type_attrs_uk_product_type_id_product_attr_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attrs
    ADD CONSTRAINT product_type_attrs_uk_product_type_id_product_attr_id UNIQUE (product_type_id, product_attr_id);


--
-- Name: product_types product_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_types
    ADD CONSTRAINT product_types_pkey PRIMARY KEY (product_type_id);


--
-- Name: product_types product_types_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_types
    ADD CONSTRAINT product_types_uk_handle UNIQUE (handle);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- Name: products products_uk_gtin; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_uk_gtin UNIQUE (gtin);


--
-- Name: products products_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_uk_token UNIQUE (token);


--
-- Name: sites sites_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_pk PRIMARY KEY (site_id);


--
-- Name: sites sites_uk_abbreviation; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_uk_abbreviation UNIQUE (abbreviation);


--
-- Name: sites sites_uk_env_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_uk_env_handle UNIQUE (env_handle);


--
-- Name: sites sites_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_uk_handle UNIQUE (handle);


--
-- Name: sites sites_uk_mailer_send_domain_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_uk_mailer_send_domain_id UNIQUE (mailer_send_domain_id);


--
-- Name: supplier_pages supplier_pages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_pages
    ADD CONSTRAINT supplier_pages_pkey PRIMARY KEY (supplier_page_id);


--
-- Name: supplier_pages supplier_pages_uk_supplier_id_product_type_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_pages
    ADD CONSTRAINT supplier_pages_uk_supplier_id_product_type_id UNIQUE (supplier_id, product_type_id);


--
-- Name: supplier_product_profile_prices supplier_product_profile_prices_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profile_prices
    ADD CONSTRAINT supplier_product_profile_prices_pkey PRIMARY KEY (supplier_product_profile_price_id);


--
-- Name: supplier_product_profile_prices supplier_product_profile_prices_uk_profile_marketplace; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profile_prices
    ADD CONSTRAINT supplier_product_profile_prices_uk_profile_marketplace UNIQUE (supplier_product_profile_id, marketplace_id);


--
-- Name: supplier_product_profiles supplier_product_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profiles
    ADD CONSTRAINT supplier_product_profiles_pkey PRIMARY KEY (supplier_product_profile_id);


--
-- Name: supplier_product_profiles supplier_product_profiles_uk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profiles
    ADD CONSTRAINT supplier_product_profiles_uk UNIQUE (supplier_id, product_type_id, handle);


--
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (supplier_id);


--
-- Name: suppliers suppliers_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_uk_handle UNIQUE (handle);


--
-- Name: suppliers suppliers_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_uk_token UNIQUE (token);


--
-- Name: thread_bobbin_sizes thread_bobbin_sizes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_bobbin_sizes
    ADD CONSTRAINT thread_bobbin_sizes_pkey PRIMARY KEY (thread_bobbin_size_id);


--
-- Name: thread_colors thread_colors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_colors
    ADD CONSTRAINT thread_colors_pkey PRIMARY KEY (thread_color_id);


--
-- Name: thread_line_packages thread_line_packages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_packages
    ADD CONSTRAINT thread_line_packages_pkey PRIMARY KEY (thread_line_package_id);


--
-- Name: thread_line_uses thread_line_uses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_uses
    ADD CONSTRAINT thread_line_uses_pkey PRIMARY KEY (thread_line_use_id);


--
-- Name: thread_lines thread_lines_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_pkey PRIMARY KEY (thread_line_id);


--
-- Name: thread_lines thread_lines_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_uk_token UNIQUE (token);


--
-- Name: thread_shade_card_colors thread_shade_card_colors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_shade_card_colors
    ADD CONSTRAINT thread_shade_card_colors_pkey PRIMARY KEY (thread_shade_card_color_id);


--
-- Name: thread_shade_card_colors thread_shade_card_colors_uk_thread_shade_card_id_thread_color_i; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_shade_card_colors
    ADD CONSTRAINT thread_shade_card_colors_uk_thread_shade_card_id_thread_color_i UNIQUE (thread_shade_card_id, thread_color_id);


--
-- Name: thread_shade_cards thread_shade_cards_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_shade_cards
    ADD CONSTRAINT thread_shade_cards_pkey PRIMARY KEY (thread_shade_card_id);


--
-- Name: thread_uses thread_uses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_uses
    ADD CONSTRAINT thread_uses_pkey PRIMARY KEY (thread_use_id);


--
-- Name: us_states us_states_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.us_states
    ADD CONSTRAINT us_states_pk PRIMARY KEY (us_state_id);


--
-- Name: us_states us_states_uk_code_alpha2; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.us_states
    ADD CONSTRAINT us_states_uk_code_alpha2 UNIQUE (code_alpha2);


--
-- Name: us_states us_states_uk_handle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.us_states
    ADD CONSTRAINT us_states_uk_handle UNIQUE (handle);


--
-- Name: user_addresses user_addresses_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_addresses
    ADD CONSTRAINT user_addresses_pk PRIMARY KEY (user_address_id);


--
-- Name: user_addresses user_addresses_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_addresses
    ADD CONSTRAINT user_addresses_uk_token UNIQUE (token);


--
-- Name: user_payment_methods user_payment_methods_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_payment_methods
    ADD CONSTRAINT user_payment_methods_pk PRIMARY KEY (user_payment_method_id);


--
-- Name: user_payment_methods user_payment_methods_uk_stripe_payment_method_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_payment_methods
    ADD CONSTRAINT user_payment_methods_uk_stripe_payment_method_id UNIQUE (stripe_payment_method_id);


--
-- Name: user_payment_methods user_payment_methods_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_payment_methods
    ADD CONSTRAINT user_payment_methods_uk_token UNIQUE (token);


--
-- Name: user_payment_methods user_payment_methods_uk_user_id_fingerprint; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_payment_methods
    ADD CONSTRAINT user_payment_methods_uk_user_id_fingerprint UNIQUE (user_id, fingerprint);


--
-- Name: user_sites user_sites_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_sites
    ADD CONSTRAINT user_sites_pk PRIMARY KEY (user_site_id);


--
-- Name: user_sites user_sites_uk_site_id_user_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_sites
    ADD CONSTRAINT user_sites_uk_site_id_user_id UNIQUE (site_id, user_id);


--
-- Name: users users_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pk PRIMARY KEY (user_id);


--
-- Name: users users_uk_email_account_group; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_uk_email_account_group UNIQUE (email, account_group);


--
-- Name: users users_uk_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_uk_token UNIQUE (token);


--
-- Name: featured_items_idx_artist_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX featured_items_idx_artist_id ON public.featured_items USING btree (artist_id);


--
-- Name: featured_items_idx_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX featured_items_idx_collection_id ON public.featured_items USING btree (collection_id);


--
-- Name: featured_items_idx_featured_placement_id_position; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX featured_items_idx_featured_placement_id_position ON public.featured_items USING btree (featured_placement_id, "position") WHERE (NOT deleted);


--
-- Name: featured_items_idx_product_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX featured_items_idx_product_id ON public.featured_items USING btree (product_id);


--
-- Name: featured_placements_uk_site_id_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX featured_placements_uk_site_id_handle ON public.featured_placements USING btree (site_id, lower(handle));


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: page_sections_idx_page_layout_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX page_sections_idx_page_layout_id ON public.page_sections USING btree (page_layout_id);


--
-- Name: product_documents_idx_product_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX product_documents_idx_product_id ON public.product_documents USING btree (product_id);


--
-- Name: product_embeddings_idx_embedding; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX product_embeddings_idx_embedding ON public.product_embeddings USING hnsw (embedding public.vector_cosine_ops);


--
-- Name: product_types_uk_abbreviation; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX product_types_uk_abbreviation ON public.product_types USING btree (lower(abbreviation));


--
-- Name: products_idx_attrs; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_idx_attrs ON public.products USING gin (attrs jsonb_path_ops);


--
-- Name: products_idx_search_vector; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_idx_search_vector ON public.products USING gin (search_vector);


--
-- Name: supplier_pages_idx_hero_image_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX supplier_pages_idx_hero_image_id ON public.supplier_pages USING btree (hero_image_id);


--
-- Name: supplier_pages_idx_product_type_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX supplier_pages_idx_product_type_id ON public.supplier_pages USING btree (product_type_id);


--
-- Name: suppliers_uk_abbreviation; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX suppliers_uk_abbreviation ON public.suppliers USING btree (lower(abbreviation));


--
-- Name: thread_bobbin_sizes_uk_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_bobbin_sizes_uk_handle ON public.thread_bobbin_sizes USING btree (lower(handle));


--
-- Name: thread_colors_uk_supplier_id_color_nbr_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_colors_uk_supplier_id_color_nbr_handle ON public.thread_colors USING btree (supplier_id, COALESCE(color_nbr, ''::text), lower(handle));


--
-- Name: thread_line_packages_idx_supplier_product_profile_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_line_packages_idx_supplier_product_profile_id ON public.thread_line_packages USING btree (supplier_product_profile_id);


--
-- Name: thread_line_packages_idx_thread_bobbin_size_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_line_packages_idx_thread_bobbin_size_id ON public.thread_line_packages USING btree (thread_bobbin_size_id);


--
-- Name: thread_line_packages_uk_thread_line_id_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_line_packages_uk_thread_line_id_handle ON public.thread_line_packages USING btree (thread_line_id, lower(handle));


--
-- Name: thread_line_uses_idx_thread_use_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_line_uses_idx_thread_use_id ON public.thread_line_uses USING btree (thread_use_id);


--
-- Name: thread_line_uses_uk_thread_line_id_thread_use_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_line_uses_uk_thread_line_id_thread_use_id ON public.thread_line_uses USING btree (thread_line_id, thread_use_id);


--
-- Name: thread_lines_idx_bobbin_thread_line_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_lines_idx_bobbin_thread_line_id ON public.thread_lines USING btree (bobbin_thread_line_id);


--
-- Name: thread_lines_idx_hero_image_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_lines_idx_hero_image_id ON public.thread_lines USING btree (hero_image_id);


--
-- Name: thread_lines_idx_longarm_bobbin_thread_line_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_lines_idx_longarm_bobbin_thread_line_id ON public.thread_lines USING btree (longarm_bobbin_thread_line_id);


--
-- Name: thread_lines_idx_thread_shade_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_lines_idx_thread_shade_card_id ON public.thread_lines USING btree (thread_shade_card_id);


--
-- Name: thread_lines_idx_tile_image_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_lines_idx_tile_image_id ON public.thread_lines USING btree (tile_image_id);


--
-- Name: thread_lines_uk_supplier_id_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_lines_uk_supplier_id_handle ON public.thread_lines USING btree (supplier_id, lower(handle));


--
-- Name: thread_shade_card_colors_idx_thread_color_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_shade_card_colors_idx_thread_color_id ON public.thread_shade_card_colors USING btree (thread_color_id);


--
-- Name: thread_shade_cards_uk_supplier_id_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_shade_cards_uk_supplier_id_handle ON public.thread_shade_cards USING btree (supplier_id, lower(handle));


--
-- Name: thread_uses_idx_parent_thread_use_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thread_uses_idx_parent_thread_use_id ON public.thread_uses USING btree (parent_thread_use_id);


--
-- Name: thread_uses_uk_handle; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX thread_uses_uk_handle ON public.thread_uses USING btree (lower(handle));


--
-- Name: user_addresses_idx_city_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_city_trgm ON public.user_addresses USING gin (city public.gin_trgm_ops);


--
-- Name: user_addresses_idx_country_code_alpha2_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_country_code_alpha2_created_at ON public.user_addresses USING btree (country_code_alpha2, created_at);


--
-- Name: user_addresses_idx_country_code_alpha2_state_province; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_country_code_alpha2_state_province ON public.user_addresses USING btree (country_code_alpha2, state_province);


--
-- Name: user_addresses_idx_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_created_at ON public.user_addresses USING btree (created_at);


--
-- Name: user_addresses_idx_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_name_trgm ON public.user_addresses USING gin (name public.gin_trgm_ops);


--
-- Name: user_addresses_idx_state_province_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_state_province_trgm ON public.user_addresses USING gin (state_province public.gin_trgm_ops);


--
-- Name: user_addresses_idx_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_addresses_idx_user_id ON public.user_addresses USING btree (user_id);


--
-- Name: user_addresses_uk_user_id_default; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX user_addresses_uk_user_id_default ON public.user_addresses USING btree (user_id) WHERE ("default" AND (NOT deleted));


--
-- Name: user_payment_methods_idx_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_payment_methods_idx_created_at ON public.user_payment_methods USING btree (created_at);


--
-- Name: user_payment_methods_idx_fingerprint_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_payment_methods_idx_fingerprint_trgm ON public.user_payment_methods USING gin (fingerprint public.gin_trgm_ops);


--
-- Name: user_payment_methods_idx_stripe_payment_method_id_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_payment_methods_idx_stripe_payment_method_id_trgm ON public.user_payment_methods USING gin (stripe_payment_method_id public.gin_trgm_ops);


--
-- Name: user_payment_methods_idx_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_payment_methods_idx_user_id ON public.user_payment_methods USING btree (user_id);


--
-- Name: user_payment_methods_uk_user_id_default; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX user_payment_methods_uk_user_id_default ON public.user_payment_methods USING btree (user_id) WHERE ("default" AND (NOT deleted));


--
-- Name: user_sites_idx_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX user_sites_idx_user_id ON public.user_sites USING btree (user_id);


--
-- Name: users_idx_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_idx_created_at ON public.users USING btree (created_at);


--
-- Name: users_idx_email_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_idx_email_trgm ON public.users USING gin (email public.gin_trgm_ops);


--
-- Name: users_idx_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_idx_name_trgm ON public.users USING gin (name public.gin_trgm_ops);


--
-- Name: users_idx_phone_number_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_idx_phone_number_trgm ON public.users USING gin (phone_number public.gin_trgm_ops);


--
-- Name: artists artists_bio_image_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_bio_image_id_fkey FOREIGN KEY (bio_image_id) REFERENCES public.images(image_id);


--
-- Name: documents documents_document_types_document_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_document_types_document_type_id_fk FOREIGN KEY (document_type_id) REFERENCES public.document_types(document_type_id);


--
-- Name: featured_items featured_items_artists_artist_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_items
    ADD CONSTRAINT featured_items_artists_artist_id_fk FOREIGN KEY (artist_id) REFERENCES public.artists(artist_id);


--
-- Name: featured_items featured_items_collections_collection_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_items
    ADD CONSTRAINT featured_items_collections_collection_id_fk FOREIGN KEY (collection_id) REFERENCES public.collections(collection_id);


--
-- Name: featured_items featured_items_featured_placements_featured_placement_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_items
    ADD CONSTRAINT featured_items_featured_placements_featured_placement_id_fk FOREIGN KEY (featured_placement_id) REFERENCES public.featured_placements(featured_placement_id);


--
-- Name: featured_items featured_items_products_product_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_items
    ADD CONSTRAINT featured_items_products_product_id_fk FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- Name: featured_placements featured_placements_product_types_product_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_placements
    ADD CONSTRAINT featured_placements_product_types_product_type_id_fk FOREIGN KEY (product_type_id) REFERENCES public.product_types(product_type_id);


--
-- Name: featured_placements featured_placements_sites_site_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.featured_placements
    ADD CONSTRAINT featured_placements_sites_site_id_fk FOREIGN KEY (site_id) REFERENCES public.sites(site_id);


--
-- Name: active_storage_attachments fk_active_storage_attachments_blob; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_active_storage_attachments_blob FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: active_storage_variant_records fk_active_storage_variant_records_blob; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_active_storage_variant_records_blob FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: image_types image_types_image_presets_image_preset_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.image_types
    ADD CONSTRAINT image_types_image_presets_image_preset_id_fk FOREIGN KEY (image_preset_id) REFERENCES public.image_presets(image_preset_id);


--
-- Name: images images_image_types_image_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.images
    ADD CONSTRAINT images_image_types_image_type_id_fk FOREIGN KEY (image_type_id) REFERENCES public.image_types(image_type_id);


--
-- Name: page_layouts page_layouts_page_types_page_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_layouts
    ADD CONSTRAINT page_layouts_page_types_page_type_id_fk FOREIGN KEY (page_type_id) REFERENCES public.page_types(page_type_id);


--
-- Name: page_layouts page_layouts_sites_site_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_layouts
    ADD CONSTRAINT page_layouts_sites_site_id_fk FOREIGN KEY (site_id) REFERENCES public.sites(site_id);


--
-- Name: page_sections page_sections_page_block_types_page_block_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_sections
    ADD CONSTRAINT page_sections_page_block_types_page_block_type_id_fk FOREIGN KEY (page_block_type_id) REFERENCES public.page_block_types(page_block_type_id);


--
-- Name: page_sections page_sections_page_layouts_page_layout_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.page_sections
    ADD CONSTRAINT page_sections_page_layouts_page_layout_id_fk FOREIGN KEY (page_layout_id) REFERENCES public.page_layouts(page_layout_id);


--
-- Name: product_documents product_documents_documents_document_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_documents
    ADD CONSTRAINT product_documents_documents_document_id_fk FOREIGN KEY (document_id) REFERENCES public.documents(document_id);


--
-- Name: product_documents product_documents_products_product_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_documents
    ADD CONSTRAINT product_documents_products_product_id_fk FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- Name: product_embeddings product_embeddings_products_product_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_embeddings
    ADD CONSTRAINT product_embeddings_products_product_id_fk FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- Name: product_images product_images_images_image_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_images_image_id_fk FOREIGN KEY (image_id) REFERENCES public.images(image_id);


--
-- Name: product_images product_images_products_product_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_products_product_id_fk FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- Name: product_type_attr_options product_type_attr_options_product_type_attrs_product_type_attr_; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attr_options
    ADD CONSTRAINT product_type_attr_options_product_type_attrs_product_type_attr_ FOREIGN KEY (product_type_attr_id) REFERENCES public.product_type_attrs(product_type_attr_id);


--
-- Name: product_type_attrs product_type_attrs_product_attrs_product_attr_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attrs
    ADD CONSTRAINT product_type_attrs_product_attrs_product_attr_id_fk FOREIGN KEY (product_attr_id) REFERENCES public.product_attrs(product_attr_id);


--
-- Name: product_type_attrs product_type_attrs_product_types_product_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_type_attrs
    ADD CONSTRAINT product_type_attrs_product_types_product_type_id_fk FOREIGN KEY (product_type_id) REFERENCES public.product_types(product_type_id);


--
-- Name: products products_artists_artist_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_artists_artist_id_fk FOREIGN KEY (artist_id) REFERENCES public.artists(artist_id);


--
-- Name: products products_supplier_product_profiles_supplier_product_profile_id_; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_supplier_product_profiles_supplier_product_profile_id_ FOREIGN KEY (supplier_product_profile_id) REFERENCES public.supplier_product_profiles(supplier_product_profile_id);


--
-- Name: products products_suppliers_supplier_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_suppliers_supplier_id_fk FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- Name: supplier_pages supplier_pages_images_hero_image_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_pages
    ADD CONSTRAINT supplier_pages_images_hero_image_id_fk FOREIGN KEY (hero_image_id) REFERENCES public.images(image_id);


--
-- Name: supplier_pages supplier_pages_product_types_product_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_pages
    ADD CONSTRAINT supplier_pages_product_types_product_type_id_fk FOREIGN KEY (product_type_id) REFERENCES public.product_types(product_type_id);


--
-- Name: supplier_pages supplier_pages_suppliers_supplier_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_pages
    ADD CONSTRAINT supplier_pages_suppliers_supplier_id_fk FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- Name: supplier_product_profile_prices supplier_product_profile_price_supplier_product_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profile_prices
    ADD CONSTRAINT supplier_product_profile_price_supplier_product_profile_id_fkey FOREIGN KEY (supplier_product_profile_id) REFERENCES public.supplier_product_profiles(supplier_product_profile_id);


--
-- Name: supplier_product_profile_prices supplier_product_profile_prices_marketplace_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profile_prices
    ADD CONSTRAINT supplier_product_profile_prices_marketplace_id_fkey FOREIGN KEY (marketplace_id) REFERENCES public.marketplaces(marketplace_id);


--
-- Name: supplier_product_profiles supplier_product_profiles_product_types_product_type_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profiles
    ADD CONSTRAINT supplier_product_profiles_product_types_product_type_id_fk FOREIGN KEY (product_type_id) REFERENCES public.product_types(product_type_id);


--
-- Name: supplier_product_profiles supplier_product_profiles_suppliers_supplier_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier_product_profiles
    ADD CONSTRAINT supplier_product_profiles_suppliers_supplier_id_fk FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- Name: thread_colors thread_colors_suppliers_supplier_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_colors
    ADD CONSTRAINT thread_colors_suppliers_supplier_id_fk FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- Name: thread_line_packages thread_line_packages_supplier_product_profiles_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_packages
    ADD CONSTRAINT thread_line_packages_supplier_product_profiles_fk FOREIGN KEY (supplier_product_profile_id) REFERENCES public.supplier_product_profiles(supplier_product_profile_id);


--
-- Name: thread_line_packages thread_line_packages_thread_bobbin_sizes_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_packages
    ADD CONSTRAINT thread_line_packages_thread_bobbin_sizes_fk FOREIGN KEY (thread_bobbin_size_id) REFERENCES public.thread_bobbin_sizes(thread_bobbin_size_id);


--
-- Name: thread_line_packages thread_line_packages_thread_lines_thread_line_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_packages
    ADD CONSTRAINT thread_line_packages_thread_lines_thread_line_id_fk FOREIGN KEY (thread_line_id) REFERENCES public.thread_lines(thread_line_id);


--
-- Name: thread_line_uses thread_line_uses_thread_lines_thread_line_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_uses
    ADD CONSTRAINT thread_line_uses_thread_lines_thread_line_id_fk FOREIGN KEY (thread_line_id) REFERENCES public.thread_lines(thread_line_id);


--
-- Name: thread_line_uses thread_line_uses_thread_uses_thread_use_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_line_uses
    ADD CONSTRAINT thread_line_uses_thread_uses_thread_use_id_fk FOREIGN KEY (thread_use_id) REFERENCES public.thread_uses(thread_use_id);


--
-- Name: thread_lines thread_lines_bobbin_thread_lines_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_bobbin_thread_lines_fk FOREIGN KEY (bobbin_thread_line_id) REFERENCES public.thread_lines(thread_line_id);


--
-- Name: thread_lines thread_lines_images_hero_image_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_images_hero_image_id_fk FOREIGN KEY (hero_image_id) REFERENCES public.images(image_id);


--
-- Name: thread_lines thread_lines_images_tile_image_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_images_tile_image_id_fk FOREIGN KEY (tile_image_id) REFERENCES public.images(image_id);


--
-- Name: thread_lines thread_lines_longarm_bobbin_thread_lines_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_longarm_bobbin_thread_lines_fk FOREIGN KEY (longarm_bobbin_thread_line_id) REFERENCES public.thread_lines(thread_line_id);


--
-- Name: thread_lines thread_lines_suppliers_supplier_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_suppliers_supplier_id_fk FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- Name: thread_lines thread_lines_thread_shade_cards_thread_shade_card_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_lines
    ADD CONSTRAINT thread_lines_thread_shade_cards_thread_shade_card_id_fk FOREIGN KEY (thread_shade_card_id) REFERENCES public.thread_shade_cards(thread_shade_card_id);


--
-- Name: thread_shade_card_colors thread_shade_card_colors_thread_colors_thread_color_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_shade_card_colors
    ADD CONSTRAINT thread_shade_card_colors_thread_colors_thread_color_id_fk FOREIGN KEY (thread_color_id) REFERENCES public.thread_colors(thread_color_id);


--
-- Name: thread_shade_card_colors thread_shade_card_colors_thread_shade_cards_thread_shade_card_i; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_shade_card_colors
    ADD CONSTRAINT thread_shade_card_colors_thread_shade_cards_thread_shade_card_i FOREIGN KEY (thread_shade_card_id) REFERENCES public.thread_shade_cards(thread_shade_card_id);


--
-- Name: thread_shade_cards thread_shade_cards_suppliers_supplier_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_shade_cards
    ADD CONSTRAINT thread_shade_cards_suppliers_supplier_id_fk FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- Name: thread_uses thread_uses_parent_thread_uses_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thread_uses
    ADD CONSTRAINT thread_uses_parent_thread_uses_fk FOREIGN KEY (parent_thread_use_id) REFERENCES public.thread_uses(thread_use_id);


--
-- Name: user_addresses user_addresses_countries_code_alpha2_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_addresses
    ADD CONSTRAINT user_addresses_countries_code_alpha2_fk FOREIGN KEY (country_code_alpha2) REFERENCES public.countries(code_alpha2);


--
-- Name: user_addresses user_addresses_users_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_addresses
    ADD CONSTRAINT user_addresses_users_user_id_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: user_payment_methods user_payment_methods_users_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_payment_methods
    ADD CONSTRAINT user_payment_methods_users_user_id_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: user_sites user_sites_sites_site_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_sites
    ADD CONSTRAINT user_sites_sites_site_id_fk FOREIGN KEY (site_id) REFERENCES public.sites(site_id);


--
-- Name: user_sites user_sites_users_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_sites
    ADD CONSTRAINT user_sites_users_user_id_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

\unrestrict yMrV1vBRRqadujq5PxwJUJTKubjfgAkehK9WT3TAPUROmrTrrOE4I0VAJJxi83n

