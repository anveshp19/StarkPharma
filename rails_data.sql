--
-- PostgreSQL database dump
--

\restrict lu6SDxqsbYbdSfrwvLZXG3Pdi1dhlbddmbU4fYhEk8CEp7KFJVid6f31EKhKaMT

-- Dumped from database version 14.19 (Ubuntu 14.19-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.19 (Ubuntu 14.19-0ubuntu0.22.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.ar_internal_metadata OWNER TO anvesh;

--
-- Name: attachments; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.attachments (
    id integer NOT NULL,
    attachable_id integer,
    attachable_type character varying,
    add_attach_paperclip character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    document_file_name character varying,
    document_content_type character varying,
    document_file_size integer,
    document_updated_at timestamp without time zone
);


ALTER TABLE public.attachments OWNER TO anvesh;

--
-- Name: attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.attachments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attachments_id_seq OWNER TO anvesh;

--
-- Name: attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.attachments_id_seq OWNED BY public.attachments.id;


--
-- Name: candidate_audits; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.candidate_audits (
    id integer NOT NULL,
    candidate_id integer,
    candidate_created_at timestamp without time zone,
    candidate_updated_at timestamp without time zone,
    user_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    candidate_status character varying
);


ALTER TABLE public.candidate_audits OWNER TO anvesh;

--
-- Name: candidate_audits_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.candidate_audits_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidate_audits_id_seq OWNER TO anvesh;

--
-- Name: candidate_audits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.candidate_audits_id_seq OWNED BY public.candidate_audits.id;


--
-- Name: candidate_interview_comments; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.candidate_interview_comments (
    id integer NOT NULL,
    user_id integer,
    candidate_id integer,
    interview_feedback text,
    tech_recom character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.candidate_interview_comments OWNER TO anvesh;

--
-- Name: candidate_interview_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.candidate_interview_comments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidate_interview_comments_id_seq OWNER TO anvesh;

--
-- Name: candidate_interview_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.candidate_interview_comments_id_seq OWNED BY public.candidate_interview_comments.id;


--
-- Name: candidate_jobs; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.candidate_jobs (
    id integer NOT NULL,
    candidate_id integer,
    job_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.candidate_jobs OWNER TO anvesh;

--
-- Name: candidate_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.candidate_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidate_jobs_id_seq OWNER TO anvesh;

--
-- Name: candidate_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.candidate_jobs_id_seq OWNED BY public.candidate_jobs.id;


--
-- Name: candidate_technologies; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.candidate_technologies (
    id integer NOT NULL,
    candidate_id integer,
    technology_id integer,
    "primary" boolean,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    experience numeric
);


ALTER TABLE public.candidate_technologies OWNER TO anvesh;

--
-- Name: candidate_technologies_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.candidate_technologies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidate_technologies_id_seq OWNER TO anvesh;

--
-- Name: candidate_technologies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.candidate_technologies_id_seq OWNED BY public.candidate_technologies.id;


--
-- Name: candidates; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.candidates (
    id integer NOT NULL,
    first_name character varying,
    last_name character varying,
    email character varying,
    phone character varying,
    primary_skill character varying,
    additional_skill character varying,
    candidate_statu character varying,
    visa_status character varying,
    city character varying,
    state character varying,
    country character varying,
    hourly_rate character varying,
    annual_salary character varying,
    recruiter_comments text,
    willing_to_relocate boolean,
    available_for_in_person_interview boolean,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    document_file_name character varying,
    document_content_type character varying,
    document_file_size integer,
    document_updated_at timestamp without time zone,
    technical_interview_feedback text,
    experience_in_years integer,
    experience_in_months integer,
    tax_status character varying,
    candidate_token character varying,
    legal_status_id integer,
    tech_recom character varying,
    job_board_id integer,
    formated_document_file_name character varying,
    formated_document_content_type character varying,
    formated_document_file_size integer,
    formated_document_updated_at timestamp without time zone,
    current_user_id integer,
    fb_url character varying,
    ln_url character varying,
    referral_id integer,
    referral character varying,
    emp_referral character varying,
    other_referral character varying,
    h1_company character varying,
    h1_contact character varying,
    h1_phone character varying,
    h1_email character varying,
    address_line character varying,
    title character varying
);


ALTER TABLE public.candidates OWNER TO anvesh;

--
-- Name: candidates_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.candidates_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidates_id_seq OWNER TO anvesh;

--
-- Name: candidates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.candidates_id_seq OWNED BY public.candidates.id;


--
-- Name: candidates_recruiter_comments; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.candidates_recruiter_comments (
    id integer NOT NULL,
    user_id integer,
    candidate_id integer,
    recruiter_comments text,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.candidates_recruiter_comments OWNER TO anvesh;

--
-- Name: candidates_recruiter_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.candidates_recruiter_comments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidates_recruiter_comments_id_seq OWNER TO anvesh;

--
-- Name: candidates_recruiter_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.candidates_recruiter_comments_id_seq OWNED BY public.candidates_recruiter_comments.id;


--
-- Name: careers; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.careers (
    id integer NOT NULL,
    title character varying,
    description character varying,
    apply_btn character varying,
    apply_hover character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    image_file_name character varying,
    image_content_type character varying,
    image_file_size integer,
    image_updated_at timestamp without time zone,
    style_file_file_name character varying,
    style_file_content_type character varying,
    style_file_file_size integer,
    style_file_updated_at timestamp without time zone,
    subtitle character varying,
    apply_color character varying,
    font character varying,
    emails character varying
);


ALTER TABLE public.careers OWNER TO anvesh;

--
-- Name: careers_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.careers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.careers_id_seq OWNER TO anvesh;

--
-- Name: careers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.careers_id_seq OWNED BY public.careers.id;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    client_name character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    acronym character varying(3),
    client_last_name character varying,
    client_email character varying,
    company_name character varying,
    city character varying,
    state character varying,
    phone_cell character varying,
    phone_work character varying,
    notes character varying,
    country character varying,
    logo_file_name character varying,
    logo_content_type character varying,
    logo_file_size integer,
    logo_updated_at timestamp without time zone
);


ALTER TABLE public.clients OWNER TO anvesh;

--
-- Name: clients_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.clients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.clients_id_seq OWNER TO anvesh;

--
-- Name: clients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.clients_id_seq OWNED BY public.clients.id;


--
-- Name: durations; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.durations (
    id integer NOT NULL,
    name character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    from_period character varying,
    to_period character varying,
    period_type character varying
);


ALTER TABLE public.durations OWNER TO anvesh;

--
-- Name: durations_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.durations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.durations_id_seq OWNER TO anvesh;

--
-- Name: durations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.durations_id_seq OWNED BY public.durations.id;


--
-- Name: format_resumes; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.format_resumes (
    id integer NOT NULL,
    candidate_id integer,
    client_name character varying,
    requestor_user_id integer,
    formatter_email character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    request_status character varying
);


ALTER TABLE public.format_resumes OWNER TO anvesh;

--
-- Name: format_resumes_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.format_resumes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.format_resumes_id_seq OWNER TO anvesh;

--
-- Name: format_resumes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.format_resumes_id_seq OWNED BY public.format_resumes.id;


--
-- Name: help_assets; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.help_assets (
    id integer NOT NULL,
    help_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.help_assets OWNER TO anvesh;

--
-- Name: help_assets_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.help_assets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.help_assets_id_seq OWNER TO anvesh;

--
-- Name: help_assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.help_assets_id_seq OWNED BY public.help_assets.id;


--
-- Name: helps; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.helps (
    id integer NOT NULL,
    first_name character varying,
    last_name character varying,
    phone character varying,
    user_id integer,
    email character varying,
    topic character varying,
    issue_message text,
    help_attachments_file_name character varying,
    help_attachments_content_type character varying,
    help_attachments_file_size integer,
    help_attachments_updated_at timestamp without time zone,
    help_attachment_file_name character varying,
    help_attachment_content_type character varying,
    help_attachment_file_size integer,
    help_attachment_updated_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.helps OWNER TO anvesh;

--
-- Name: helps_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.helps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.helps_id_seq OWNER TO anvesh;

--
-- Name: helps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.helps_id_seq OWNED BY public.helps.id;


--
-- Name: interviews; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.interviews (
    id integer NOT NULL,
    interview_date date,
    interview_time time without time zone,
    job_id integer,
    candidate_id integer,
    user_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    phone_no character varying,
    code character varying,
    current_user_id integer,
    conference_user_id integer,
    time_zone character varying
);


ALTER TABLE public.interviews OWNER TO anvesh;

--
-- Name: interviews_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.interviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.interviews_id_seq OWNER TO anvesh;

--
-- Name: interviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.interviews_id_seq OWNED BY public.interviews.id;


--
-- Name: job_audits; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.job_audits (
    id integer NOT NULL,
    job_id integer,
    job_created_at timestamp without time zone,
    job_updated_at timestamp without time zone,
    user_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    job_status character varying
);


ALTER TABLE public.job_audits OWNER TO anvesh;

--
-- Name: job_audits_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.job_audits_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.job_audits_id_seq OWNER TO anvesh;

--
-- Name: job_audits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.job_audits_id_seq OWNED BY public.job_audits.id;


--
-- Name: job_boards; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.job_boards (
    id integer NOT NULL,
    name character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.job_boards OWNER TO anvesh;

--
-- Name: job_boards_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.job_boards_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.job_boards_id_seq OWNER TO anvesh;

--
-- Name: job_boards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.job_boards_id_seq OWNED BY public.job_boards.id;


--
-- Name: job_boards_jobs; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.job_boards_jobs (
    job_board_id bigint NOT NULL,
    job_id bigint NOT NULL
);


ALTER TABLE public.job_boards_jobs OWNER TO anvesh;

--
-- Name: job_titles; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.job_titles (
    id integer NOT NULL,
    name character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.job_titles OWNER TO anvesh;

--
-- Name: job_titles_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.job_titles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.job_titles_id_seq OWNER TO anvesh;

--
-- Name: job_titles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.job_titles_id_seq OWNED BY public.job_titles.id;


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.jobs (
    id integer NOT NULL,
    client_id integer,
    client_manager character varying,
    job_title_id integer,
    primary_technology character varying,
    no_of_years_experience integer,
    no_of_months_experience integer,
    no_of_openings integer DEFAULT 1 NOT NULL,
    job_description text,
    account_manager_user_id integer,
    priority character varying,
    status character varying,
    job_board_id integer,
    job_token character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    user_id integer,
    job_type character varying,
    duration_id integer,
    location character varying,
    hourly_rate numeric(8,2),
    annual_salary numeric(8,2),
    recruiter_id integer,
    publish_flag boolean,
    number_of_vaccancy integer,
    country character varying,
    state character varying,
    city character varying,
    first_name character varying,
    last_name character varying,
    email character varying,
    phone character varying,
    title character varying,
    address_line character varying,
    referral character varying,
    other_referral character varying,
    emp_referral character varying,
    legal_status_id integer,
    tax_status character varying,
    h1_company character varying,
    h1_contact character varying,
    h1_phone character varying,
    h1_email character varying,
    experience_in_years integer,
    experience_in_months integer,
    document character varying,
    fb_url character varying,
    linkedin_url character varying,
    candidate_status character varying,
    tech_recom character varying,
    willing_to_relocate boolean,
    available_for_in_person_interview boolean,
    recruiter_comments text,
    technical_interview_feedback text
);


ALTER TABLE public.jobs OWNER TO anvesh;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.jobs_id_seq OWNER TO anvesh;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: jobs_job_boards; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.jobs_job_boards (
    id integer NOT NULL,
    job_id integer,
    job_board_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.jobs_job_boards OWNER TO anvesh;

--
-- Name: jobs_job_boards_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.jobs_job_boards_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.jobs_job_boards_id_seq OWNER TO anvesh;

--
-- Name: jobs_job_boards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.jobs_job_boards_id_seq OWNED BY public.jobs_job_boards.id;


--
-- Name: jobs_technologies; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.jobs_technologies (
    id integer NOT NULL,
    job_id integer,
    technology_id integer,
    "primary" boolean
);


ALTER TABLE public.jobs_technologies OWNER TO anvesh;

--
-- Name: jobs_technologies_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.jobs_technologies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.jobs_technologies_id_seq OWNER TO anvesh;

--
-- Name: jobs_technologies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.jobs_technologies_id_seq OWNED BY public.jobs_technologies.id;


--
-- Name: legal_statuses; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.legal_statuses (
    id integer NOT NULL,
    status_type character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.legal_statuses OWNER TO anvesh;

--
-- Name: legal_statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.legal_statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.legal_statuses_id_seq OWNER TO anvesh;

--
-- Name: legal_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.legal_statuses_id_seq OWNED BY public.legal_statuses.id;


--
-- Name: locations; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.locations (
    id integer NOT NULL,
    name character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.locations OWNER TO anvesh;

--
-- Name: locations_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.locations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.locations_id_seq OWNER TO anvesh;

--
-- Name: locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.locations_id_seq OWNED BY public.locations.id;


--
-- Name: reports; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.reports (
    id integer NOT NULL,
    name character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.reports OWNER TO anvesh;

--
-- Name: reports_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.reports_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.reports_id_seq OWNER TO anvesh;

--
-- Name: reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.reports_id_seq OWNED BY public.reports.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


ALTER TABLE public.schema_migrations OWNER TO anvesh;

--
-- Name: technologies; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.technologies (
    id integer NOT NULL,
    name character varying NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.technologies OWNER TO anvesh;

--
-- Name: technologies_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.technologies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.technologies_id_seq OWNER TO anvesh;

--
-- Name: technologies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.technologies_id_seq OWNED BY public.technologies.id;


--
-- Name: track_interviewers; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.track_interviewers (
    id integer NOT NULL,
    interview_date date,
    job_id integer,
    candidate_id integer,
    user_id integer,
    phone_no character varying,
    code character varying,
    current_user_id integer,
    conference_user_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    canceled character varying,
    interview_time time without time zone
);


ALTER TABLE public.track_interviewers OWNER TO anvesh;

--
-- Name: track_interviewers_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.track_interviewers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.track_interviewers_id_seq OWNER TO anvesh;

--
-- Name: track_interviewers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.track_interviewers_id_seq OWNED BY public.track_interviewers.id;


--
-- Name: user_imports; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.user_imports (
    id integer NOT NULL,
    data_file_file_name character varying,
    data_file_content_type character varying,
    data_file_file_size integer,
    data_file_updated_at timestamp without time zone,
    user_id integer,
    status character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.user_imports OWNER TO anvesh;

--
-- Name: user_imports_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.user_imports_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_imports_id_seq OWNER TO anvesh;

--
-- Name: user_imports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.user_imports_id_seq OWNED BY public.user_imports.id;


--
-- Name: user_settings; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.user_settings (
    id integer NOT NULL,
    user_id integer,
    first_name character varying,
    last_name character varying,
    middle_name character varying,
    email character varying,
    phone_number character varying,
    address_1 character varying,
    address_2 character varying,
    city character varying,
    state character varying,
    country character varying,
    zip_code character varying,
    description text,
    organization_size character varying,
    organization_type character varying,
    candidate_type character varying,
    cover_pic_file_name character varying,
    cover_pic_content_type character varying,
    cover_pic_file_size integer,
    cover_pic_updated_at timestamp without time zone,
    profile_pic_file_name character varying,
    profile_pic_content_type character varying,
    profile_pic_file_size integer,
    profile_pic_updated_at timestamp without time zone,
    user_type character varying,
    ln_url character varying,
    fb_url character varying,
    google_url character varying,
    github_url character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    organization_name character varying,
    company_size character varying,
    company_type character varying
);


ALTER TABLE public.user_settings OWNER TO anvesh;

--
-- Name: user_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.user_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_settings_id_seq OWNER TO anvesh;

--
-- Name: user_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.user_settings_id_seq OWNED BY public.user_settings.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: anvesh
--

CREATE TABLE public.users (
    id integer NOT NULL,
    email character varying DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    reset_password_token character varying,
    reset_password_sent_at timestamp without time zone,
    remember_created_at timestamp without time zone,
    sign_in_count integer DEFAULT 0 NOT NULL,
    current_sign_in_at timestamp without time zone,
    last_sign_in_at timestamp without time zone,
    current_sign_in_ip inet,
    last_sign_in_ip inet,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    role character varying,
    confirmation_token character varying,
    confirmed_at timestamp without time zone,
    confirmation_sent_at timestamp without time zone,
    unconfirmed_email timestamp without time zone,
    failed_attempts integer DEFAULT 0 NOT NULL,
    unlock_token character varying,
    locked_at timestamp without time zone,
    first_name character varying,
    last_name character varying,
    phone character varying,
    dial_in character varying,
    access_code character varying,
    user_status character varying,
    created_by integer,
    user_type character varying,
    avatar_file_name character varying,
    avatar_content_type character varying,
    avatar_file_size integer,
    avatar_updated_at timestamp without time zone,
    avatar character varying
);


ALTER TABLE public.users OWNER TO anvesh;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: anvesh
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO anvesh;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: anvesh
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: attachments id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.attachments ALTER COLUMN id SET DEFAULT nextval('public.attachments_id_seq'::regclass);


--
-- Name: candidate_audits id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_audits ALTER COLUMN id SET DEFAULT nextval('public.candidate_audits_id_seq'::regclass);


--
-- Name: candidate_interview_comments id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_interview_comments ALTER COLUMN id SET DEFAULT nextval('public.candidate_interview_comments_id_seq'::regclass);


--
-- Name: candidate_jobs id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_jobs ALTER COLUMN id SET DEFAULT nextval('public.candidate_jobs_id_seq'::regclass);


--
-- Name: candidate_technologies id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_technologies ALTER COLUMN id SET DEFAULT nextval('public.candidate_technologies_id_seq'::regclass);


--
-- Name: candidates id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidates ALTER COLUMN id SET DEFAULT nextval('public.candidates_id_seq'::regclass);


--
-- Name: candidates_recruiter_comments id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidates_recruiter_comments ALTER COLUMN id SET DEFAULT nextval('public.candidates_recruiter_comments_id_seq'::regclass);


--
-- Name: careers id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.careers ALTER COLUMN id SET DEFAULT nextval('public.careers_id_seq'::regclass);


--
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- Name: durations id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.durations ALTER COLUMN id SET DEFAULT nextval('public.durations_id_seq'::regclass);


--
-- Name: format_resumes id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.format_resumes ALTER COLUMN id SET DEFAULT nextval('public.format_resumes_id_seq'::regclass);


--
-- Name: help_assets id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.help_assets ALTER COLUMN id SET DEFAULT nextval('public.help_assets_id_seq'::regclass);


--
-- Name: helps id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.helps ALTER COLUMN id SET DEFAULT nextval('public.helps_id_seq'::regclass);


--
-- Name: interviews id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.interviews ALTER COLUMN id SET DEFAULT nextval('public.interviews_id_seq'::regclass);


--
-- Name: job_audits id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.job_audits ALTER COLUMN id SET DEFAULT nextval('public.job_audits_id_seq'::regclass);


--
-- Name: job_boards id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.job_boards ALTER COLUMN id SET DEFAULT nextval('public.job_boards_id_seq'::regclass);


--
-- Name: job_titles id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.job_titles ALTER COLUMN id SET DEFAULT nextval('public.job_titles_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: jobs_job_boards id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.jobs_job_boards ALTER COLUMN id SET DEFAULT nextval('public.jobs_job_boards_id_seq'::regclass);


--
-- Name: jobs_technologies id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.jobs_technologies ALTER COLUMN id SET DEFAULT nextval('public.jobs_technologies_id_seq'::regclass);


--
-- Name: legal_statuses id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.legal_statuses ALTER COLUMN id SET DEFAULT nextval('public.legal_statuses_id_seq'::regclass);


--
-- Name: locations id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.locations ALTER COLUMN id SET DEFAULT nextval('public.locations_id_seq'::regclass);


--
-- Name: reports id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.reports ALTER COLUMN id SET DEFAULT nextval('public.reports_id_seq'::regclass);


--
-- Name: technologies id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.technologies ALTER COLUMN id SET DEFAULT nextval('public.technologies_id_seq'::regclass);


--
-- Name: track_interviewers id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.track_interviewers ALTER COLUMN id SET DEFAULT nextval('public.track_interviewers_id_seq'::regclass);


--
-- Name: user_imports id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.user_imports ALTER COLUMN id SET DEFAULT nextval('public.user_imports_id_seq'::regclass);


--
-- Name: user_settings id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.user_settings ALTER COLUMN id SET DEFAULT nextval('public.user_settings_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: ar_internal_metadata; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.ar_internal_metadata (key, value, created_at, updated_at) FROM stdin;
environment	development	2025-10-09 09:56:56.352602	2025-10-09 09:56:56.352602
\.


--
-- Data for Name: attachments; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.attachments (id, attachable_id, attachable_type, add_attach_paperclip, created_at, updated_at, document_file_name, document_content_type, document_file_size, document_updated_at) FROM stdin;
\.


--
-- Data for Name: candidate_audits; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.candidate_audits (id, candidate_id, candidate_created_at, candidate_updated_at, user_id, created_at, updated_at, candidate_status) FROM stdin;
3	3	2025-10-10 12:34:35.972411	2025-10-10 12:34:35.972411	2	2025-10-10 12:34:36.01256	2025-10-10 12:34:36.01256	Technical Screening Complete
10	10	2025-10-13 10:08:05.981532	2025-10-13 10:08:05.981532	2	2025-10-13 10:08:06.346252	2025-10-13 10:08:06.346252	Recruiter Screening Complete
\.


--
-- Data for Name: candidate_interview_comments; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.candidate_interview_comments (id, user_id, candidate_id, interview_feedback, tech_recom, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: candidate_jobs; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.candidate_jobs (id, candidate_id, job_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: candidate_technologies; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.candidate_technologies (id, candidate_id, technology_id, "primary", created_at, updated_at, experience) FROM stdin;
3	3	39	\N	2025-10-10 12:34:36.019232	2025-10-10 12:34:36.019232	\N
10	10	4	\N	2025-10-13 10:08:06.351586	2025-10-13 10:08:06.351586	\N
\.


--
-- Data for Name: candidates; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.candidates (id, first_name, last_name, email, phone, primary_skill, additional_skill, candidate_statu, visa_status, city, state, country, hourly_rate, annual_salary, recruiter_comments, willing_to_relocate, available_for_in_person_interview, created_at, updated_at, document_file_name, document_content_type, document_file_size, document_updated_at, technical_interview_feedback, experience_in_years, experience_in_months, tax_status, candidate_token, legal_status_id, tech_recom, job_board_id, formated_document_file_name, formated_document_content_type, formated_document_file_size, formated_document_updated_at, current_user_id, fb_url, ln_url, referral_id, referral, emp_referral, other_referral, h1_company, h1_contact, h1_phone, h1_email, address_line, title) FROM stdin;
3	Anvesh	Pendala	pendalaanvesh@gmail.com	8374050759	\N	\N	Technical Screening Complete	\N			IN	85.0	10000.0		f	f	2025-10-10 12:34:35.972411	2025-10-10 12:34:35.972411	AN-PE-07590.pdf	application/pdf	139904	2025-10-10 12:34:35.840144		0	7	Corp-Corp	AN-PE-07590	2	Recommend for Hire	6	\N	\N	\N	\N	2			\N	Job Board								Python Developer
10	Mahesh	Alampally	Mahesh@gmail.com	9876556789	\N	\N	Recruiter Screening Complete	\N		TG	IN	85.0	10000.0		f	f	2025-10-13 10:08:05.981532	2025-10-13 10:08:05.981532	MA-AL-67890.pdf	application/pdf	139904	2025-10-13 10:08:05.549078		2	3	W2	MA-AL-67890	25	Hold for future positions	1	\N	\N	\N	\N	2			\N	Job Board								React Developer
\.


--
-- Data for Name: candidates_recruiter_comments; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.candidates_recruiter_comments (id, user_id, candidate_id, recruiter_comments, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: careers; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.careers (id, title, description, apply_btn, apply_hover, created_at, updated_at, image_file_name, image_content_type, image_file_size, image_updated_at, style_file_file_name, style_file_content_type, style_file_file_size, style_file_updated_at, subtitle, apply_color, font, emails) FROM stdin;
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.clients (id, client_name, created_at, updated_at, acronym, client_last_name, client_email, company_name, city, state, phone_cell, phone_work, notes, country, logo_file_name, logo_content_type, logo_file_size, logo_updated_at) FROM stdin;
1	Amtrak	2025-10-10 09:42:20.952047	2025-10-10 09:42:20.952047	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
2	CNSI	2025-10-10 09:42:20.967825	2025-10-10 09:42:20.967825	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
3	Fannie Mae	2025-10-10 09:42:20.977778	2025-10-10 09:42:20.977778	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
4	IRS	2025-10-10 09:42:20.988329	2025-10-10 09:42:20.988329	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
5	Internal	2025-10-10 09:42:20.998597	2025-10-10 09:42:20.998597	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
6	EPN	2025-10-10 09:42:21.009704	2025-10-10 09:42:21.009704	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
7	Google	2025-10-10 09:42:21.020427	2025-10-10 09:42:21.020427	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
8	Microsoft	2025-10-10 09:42:21.030597	2025-10-10 09:42:21.030597	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
9	Amazon	2025-10-10 09:42:21.041236	2025-10-10 09:42:21.041236	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
10	Apple	2025-10-10 09:42:21.051206	2025-10-10 09:42:21.051206	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
11	Facebook	2025-10-10 09:42:21.061258	2025-10-10 09:42:21.061258	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
12	Twitter	2025-10-10 09:42:21.071625	2025-10-10 09:42:21.071625	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
13	IBM	2025-10-10 09:42:21.081817	2025-10-10 09:42:21.081817	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
14	Oracle	2025-10-10 09:42:21.092139	2025-10-10 09:42:21.092139	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
15	Intel	2025-10-10 09:42:21.103117	2025-10-10 09:42:21.103117	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
16	Cisco	2025-10-10 09:42:21.114739	2025-10-10 09:42:21.114739	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
17	Dell	2025-10-10 09:42:21.125051	2025-10-10 09:42:21.125051	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
18	HP	2025-10-10 09:42:21.138318	2025-10-10 09:42:21.138318	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
19	SAP	2025-10-10 09:42:21.149799	2025-10-10 09:42:21.149799	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
20	Salesforce	2025-10-10 09:42:21.161343	2025-10-10 09:42:21.161343	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
21	Adobe	2025-10-10 09:42:21.173173	2025-10-10 09:42:21.173173	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
22	Uber	2025-10-10 09:42:21.184309	2025-10-10 09:42:21.184309	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
23	Airbnb	2025-10-10 09:42:21.195005	2025-10-10 09:42:21.195005	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
24	Netflix	2025-10-10 09:42:21.206521	2025-10-10 09:42:21.206521	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
25	Spotify	2025-10-10 09:42:21.217399	2025-10-10 09:42:21.217399	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
26	Bank of America	2025-10-10 09:42:21.229993	2025-10-10 09:42:21.229993	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
27	JPMorgan Chase	2025-10-10 09:42:21.240263	2025-10-10 09:42:21.240263	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
28	Wells Fargo	2025-10-10 09:42:21.251252	2025-10-10 09:42:21.251252	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
29	Goldman Sachs	2025-10-10 09:42:21.261781	2025-10-10 09:42:21.261781	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
30	Morgan Stanley	2025-10-10 09:42:21.271066	2025-10-10 09:42:21.271066	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
31	Citi	2025-10-10 09:42:21.282224	2025-10-10 09:42:21.282224	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
32	HSBC	2025-10-10 09:42:21.292816	2025-10-10 09:42:21.292816	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
33	Barclays	2025-10-10 09:42:21.303303	2025-10-10 09:42:21.303303	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
34	American Express	2025-10-10 09:42:21.313708	2025-10-10 09:42:21.313708	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
35	SRAVANTHI	2025-10-10 14:42:21.044707	2025-10-10 14:42:21.044707	SYS		info@sysrekemail.com	SYSREK	Hyderabad	TG	7702494559			IN	sysrek_logo.webp	image/webp	15654	2025-10-10 14:42:20.810122
\.


--
-- Data for Name: durations; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.durations (id, name, created_at, updated_at, from_period, to_period, period_type) FROM stdin;
1	3 - 6 months	2025-10-13 10:38:13.510854	2025-10-13 10:38:13.510854	3	6	months
2	6 - 12 months	2025-10-13 10:38:13.584531	2025-10-13 10:38:13.584531	6	12	months
3	1 - 2 years	2025-10-13 10:38:13.668111	2025-10-13 10:38:13.668111	1	2	years
4	2 - 10 years	2025-10-13 10:38:13.753729	2025-10-13 10:38:13.753729	2	10	years
5	0 - 0 permanent	2025-10-13 10:38:13.830859	2025-10-13 10:38:13.830859	0	0	permanent
6	6 - 12 months	2025-10-13 10:45:05.701304	2025-10-13 10:45:05.701304	6	12	months
\.


--
-- Data for Name: format_resumes; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.format_resumes (id, candidate_id, client_name, requestor_user_id, formatter_email, created_at, updated_at, request_status) FROM stdin;
\.


--
-- Data for Name: help_assets; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.help_assets (id, help_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: helps; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.helps (id, first_name, last_name, phone, user_id, email, topic, issue_message, help_attachments_file_name, help_attachments_content_type, help_attachments_file_size, help_attachments_updated_at, help_attachment_file_name, help_attachment_content_type, help_attachment_file_size, help_attachment_updated_at, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: interviews; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.interviews (id, interview_date, interview_time, job_id, candidate_id, user_id, created_at, updated_at, phone_no, code, current_user_id, conference_user_id, time_zone) FROM stdin;
3	2025-10-10	18:00:00	\N	3	4	2025-10-10 12:34:35.993018	2025-10-10 12:34:35.993018	\N	\N	2	1	America/Adak
10	2025-10-13	15:07:00	\N	10	2	2025-10-13 10:08:06.327626	2025-10-13 10:08:06.327626	\N	\N	2	1	America/Adak
\.


--
-- Data for Name: job_audits; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.job_audits (id, job_id, job_created_at, job_updated_at, user_id, created_at, updated_at, job_status) FROM stdin;
1	1	2025-10-13 11:08:03.299331	2025-10-13 11:08:03.395383	2	2025-10-13 11:08:03.373303	2025-10-13 11:08:03.408109	Open
2	2	2025-10-13 11:16:32.365029	2025-10-13 11:16:32.427627	2	2025-10-13 11:16:32.412543	2025-10-13 11:16:32.437074	Recruiter Assigned
\.


--
-- Data for Name: job_boards; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.job_boards (id, name, created_at, updated_at) FROM stdin;
1	LinkedIn	2025-10-10 09:37:11.694395	2025-10-10 09:37:11.694395
2	Indeed	2025-10-10 09:37:11.712957	2025-10-10 09:37:11.712957
3	Monster	2025-10-10 09:37:11.728215	2025-10-10 09:37:11.728215
4	CareerBuilder	2025-10-10 09:37:11.743027	2025-10-10 09:37:11.743027
5	Dice	2025-10-10 09:37:11.766577	2025-10-10 09:37:11.766577
6	Glassdoor	2025-10-10 09:37:11.786063	2025-10-10 09:37:11.786063
7	SimplyHired	2025-10-10 09:37:11.805311	2025-10-10 09:37:11.805311
8	ZipRecruiter	2025-10-10 09:37:11.82246	2025-10-10 09:37:11.82246
9	Company Website	2025-10-10 09:37:11.840868	2025-10-10 09:37:11.840868
10	Employee Referral	2025-10-10 09:37:11.856256	2025-10-10 09:37:11.856256
11	Recruiting Agency	2025-10-10 09:37:11.874562	2025-10-10 09:37:11.874562
12	Other	2025-10-10 09:37:11.89868	2025-10-10 09:37:11.89868
\.


--
-- Data for Name: job_boards_jobs; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.job_boards_jobs (job_board_id, job_id) FROM stdin;
9	1
3	2
\.


--
-- Data for Name: job_titles; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.job_titles (id, name, created_at, updated_at) FROM stdin;
1	Software Developer	2025-10-10 09:37:13.05404	2025-10-10 09:37:13.05404
2	Senior Software Developer	2025-10-10 09:37:13.071821	2025-10-10 09:37:13.071821
3	Software Engineer	2025-10-10 09:37:13.088803	2025-10-10 09:37:13.088803
4	Senior Software Engineer	2025-10-10 09:37:13.104083	2025-10-10 09:37:13.104083
5	Full Stack Developer	2025-10-10 09:37:13.119822	2025-10-10 09:37:13.119822
6	Frontend Developer	2025-10-10 09:37:13.137076	2025-10-10 09:37:13.137076
7	Backend Developer	2025-10-10 09:37:13.156432	2025-10-10 09:37:13.156432
8	DevOps Engineer	2025-10-10 09:37:13.175077	2025-10-10 09:37:13.175077
9	Data Scientist	2025-10-10 09:37:13.191311	2025-10-10 09:37:13.191311
10	Data Analyst	2025-10-10 09:37:13.207521	2025-10-10 09:37:13.207521
11	Machine Learning Engineer	2025-10-10 09:37:13.224352	2025-10-10 09:37:13.224352
12	AI Engineer	2025-10-10 09:37:13.239994	2025-10-10 09:37:13.239994
13	Cloud Architect	2025-10-10 09:37:13.255347	2025-10-10 09:37:13.255347
14	Systems Administrator	2025-10-10 09:37:13.272969	2025-10-10 09:37:13.272969
15	Network Engineer	2025-10-10 09:37:13.288712	2025-10-10 09:37:13.288712
16	Database Administrator	2025-10-10 09:37:13.303693	2025-10-10 09:37:13.303693
17	QA Engineer	2025-10-10 09:37:13.319635	2025-10-10 09:37:13.319635
18	Test Engineer	2025-10-10 09:37:13.335654	2025-10-10 09:37:13.335654
19	Business Analyst	2025-10-10 09:37:13.352925	2025-10-10 09:37:13.352925
20	Project Manager	2025-10-10 09:37:13.36718	2025-10-10 09:37:13.36718
21	Product Manager	2025-10-10 09:37:13.3817	2025-10-10 09:37:13.3817
22	Scrum Master	2025-10-10 09:37:13.399107	2025-10-10 09:37:13.399107
23	Technical Lead	2025-10-10 09:37:13.416232	2025-10-10 09:37:13.416232
24	Solution Architect	2025-10-10 09:37:13.434289	2025-10-10 09:37:13.434289
25	UI/UX Designer	2025-10-10 09:37:13.452417	2025-10-10 09:37:13.452417
26	Web Developer	2025-10-10 09:37:13.473212	2025-10-10 09:37:13.473212
27	Mobile Developer	2025-10-10 09:37:13.489203	2025-10-10 09:37:13.489203
28	Security Analyst	2025-10-10 09:37:13.505901	2025-10-10 09:37:13.505901
29	IT Support Specialist	2025-10-10 09:37:13.521831	2025-10-10 09:37:13.521831
30	Network Administrator	2025-10-10 09:37:13.539292	2025-10-10 09:37:13.539292
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.jobs (id, client_id, client_manager, job_title_id, primary_technology, no_of_years_experience, no_of_months_experience, no_of_openings, job_description, account_manager_user_id, priority, status, job_board_id, job_token, created_at, updated_at, user_id, job_type, duration_id, location, hourly_rate, annual_salary, recruiter_id, publish_flag, number_of_vaccancy, country, state, city, first_name, last_name, email, phone, title, address_line, referral, other_referral, emp_referral, legal_status_id, tax_status, h1_company, h1_contact, h1_phone, h1_email, experience_in_years, experience_in_months, document, fb_url, linkedin_url, candidate_status, tech_recom, willing_to_relocate, available_for_in_person_interview, recruiter_comments, technical_interview_feedback) FROM stdin;
1	35	Sysrek	9	\N	14	10	10	python	\N	High	Open	\N	SRA-SYS-1025-1	2025-10-13 11:08:03.34439	2025-10-13 11:08:03.395383	2	Full-time	6	Banglore	85.00	22000.00	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
2	35	TCS	15	\N	5	0	1		\N	Critical	Recruiter Assigned	\N	SRA-SYS-1025-2	2025-10-13 11:16:32.398845	2025-10-13 11:16:32.427627	2	Full-time	6	2	55.00	35000.00	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: jobs_job_boards; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.jobs_job_boards (id, job_id, job_board_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: jobs_technologies; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.jobs_technologies (id, job_id, technology_id, "primary") FROM stdin;
1	1	40	\N
2	2	41	\N
\.


--
-- Data for Name: legal_statuses; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.legal_statuses (id, status_type, created_at, updated_at) FROM stdin;
1	US Citizen	2025-10-10 09:37:11.395664	2025-10-10 09:37:11.395664
2	Green Card Holder	2025-10-10 09:37:11.416965	2025-10-10 09:37:11.416965
3	H1B Visa	2025-10-10 09:37:11.424381	2025-10-10 09:37:11.424381
4	L1 Visa	2025-10-10 09:37:11.442986	2025-10-10 09:37:11.442986
5	L2 Visa	2025-10-10 09:37:11.453933	2025-10-10 09:37:11.453933
6	H4 Visa	2025-10-10 09:37:11.46381	2025-10-10 09:37:11.46381
7	F1 Visa	2025-10-10 09:37:11.476485	2025-10-10 09:37:11.476485
8	OPT	2025-10-10 09:37:11.485793	2025-10-10 09:37:11.485793
9	CPT	2025-10-10 09:37:11.495134	2025-10-10 09:37:11.495134
10	TN Visa	2025-10-10 09:37:11.503697	2025-10-10 09:37:11.503697
11	E3 Visa	2025-10-10 09:37:11.514977	2025-10-10 09:37:11.514977
12	O1 Visa	2025-10-10 09:37:11.526308	2025-10-10 09:37:11.526308
13	Asylum Status	2025-10-10 09:37:11.535992	2025-10-10 09:37:11.535992
14	Refugee Status	2025-10-10 09:37:11.548028	2025-10-10 09:37:11.548028
15	Temporary Protected Status (TPS)	2025-10-10 09:37:11.561212	2025-10-10 09:37:11.561212
16	No Work Authorization	2025-10-10 09:37:11.57459	2025-10-10 09:37:11.57459
17	US Citizen	2025-10-10 09:39:21.598645	2025-10-10 09:39:21.598645
18	Green Card Holder	2025-10-10 09:39:21.61016	2025-10-10 09:39:21.61016
19	H1B Visa	2025-10-10 09:39:21.619814	2025-10-10 09:39:21.619814
20	L1 Visa	2025-10-10 09:39:21.632437	2025-10-10 09:39:21.632437
21	L2 Visa	2025-10-10 09:39:21.643558	2025-10-10 09:39:21.643558
22	H4 Visa	2025-10-10 09:39:21.656312	2025-10-10 09:39:21.656312
23	F1 Visa	2025-10-10 09:39:21.669679	2025-10-10 09:39:21.669679
24	OPT	2025-10-10 09:39:21.680522	2025-10-10 09:39:21.680522
25	CPT	2025-10-10 09:39:21.691934	2025-10-10 09:39:21.691934
26	TN Visa	2025-10-10 09:39:21.703906	2025-10-10 09:39:21.703906
27	E3 Visa	2025-10-10 09:39:21.715719	2025-10-10 09:39:21.715719
28	O1 Visa	2025-10-10 09:39:21.725422	2025-10-10 09:39:21.725422
29	Asylum Status	2025-10-10 09:39:21.737647	2025-10-10 09:39:21.737647
30	Refugee Status	2025-10-10 09:39:21.749592	2025-10-10 09:39:21.749592
31	Temporary Protected Status (TPS)	2025-10-10 09:39:21.760905	2025-10-10 09:39:21.760905
32	No Work Authorization	2025-10-10 09:39:21.772175	2025-10-10 09:39:21.772175
33	US Citizen	2025-10-10 09:42:20.103062	2025-10-10 09:42:20.103062
34	Green Card Holder	2025-10-10 09:42:20.115997	2025-10-10 09:42:20.115997
35	H1B Visa	2025-10-10 09:42:20.126919	2025-10-10 09:42:20.126919
36	L1 Visa	2025-10-10 09:42:20.140159	2025-10-10 09:42:20.140159
37	L2 Visa	2025-10-10 09:42:20.153889	2025-10-10 09:42:20.153889
38	H4 Visa	2025-10-10 09:42:20.168382	2025-10-10 09:42:20.168382
39	F1 Visa	2025-10-10 09:42:20.182439	2025-10-10 09:42:20.182439
40	OPT	2025-10-10 09:42:20.19612	2025-10-10 09:42:20.19612
41	CPT	2025-10-10 09:42:20.206459	2025-10-10 09:42:20.206459
42	TN Visa	2025-10-10 09:42:20.219075	2025-10-10 09:42:20.219075
43	E3 Visa	2025-10-10 09:42:20.231163	2025-10-10 09:42:20.231163
44	O1 Visa	2025-10-10 09:42:20.243064	2025-10-10 09:42:20.243064
45	Asylum Status	2025-10-10 09:42:20.25418	2025-10-10 09:42:20.25418
46	Refugee Status	2025-10-10 09:42:20.265519	2025-10-10 09:42:20.265519
47	Temporary Protected Status (TPS)	2025-10-10 09:42:20.278702	2025-10-10 09:42:20.278702
48	No Work Authorization	2025-10-10 09:42:20.290202	2025-10-10 09:42:20.290202
\.


--
-- Data for Name: locations; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.locations (id, name, created_at, updated_at) FROM stdin;
1	Banglore	2025-10-13 10:12:52.094376	2025-10-13 10:12:52.094376
2	Hyderabad	2025-10-13 11:15:22.89608	2025-10-13 11:15:22.89608
\.


--
-- Data for Name: reports; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.reports (id, name, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.schema_migrations (version) FROM stdin;
20150408044634
20150413110552
20150414063232
20150415054932
20150416072116
20150416072137
20150416073206
20150417085653
20150417090051
20150417105135
20150417110536
20150421070719
20150422092100
20150422103122
20150423085737
20150423121632
20150424042243
20150424042353
20150424063156
20150428100924
20150430054501
20150430062646
20150430062718
20150430095451
20150430111627
20150501050647
20150504061929
20150504072410
20150506042657
20150506042804
20150506052602
20150506052714
20150506054730
20150506060514
20150506064520
20150506064558
20150506072510
20150506072538
20150506090636
20150506090733
20150506090809
20150506090859
20150507092755
20150507093027
20150508094552
20150508101733
20150515061521
20150515082906
20150519082552
20150519084700
20150527185428
20150610064730
20150702101623
20150702102333
20150703111042
20150704092011
20150704103708
20150706091729
20150708105728
20150709050744
20150717063613
20150721054748
20150810100541
20150824120631
20150922064326
20150923064038
20150923064402
20150924102938
20150928085112
20160127114553
20161007114435
20161008061437
20161008091434
20161024052633
20161102045824
20161115111157
20161116110417
20161123100422
20161123124419
20161123134959
20161124114752
20161124115959
20161124120023
20161125123644
20161130114342
20181204193025
20181206060334
20181206182626
20181206191543
20181207183717
20181210111639
20181210112229
20181210183043
20181221081714
20181222220006
20181224091244
20181224115036
20181231070504
20240121140535
20240121140638
20250926170249
20251003091938
20251003095335
20251003124802
20251003132927
20251003133356
20251003133951
20251003134450
20251003134530
20251003134604
20251003134641
20251003134946
20251003154956
20251003155033
20251003160406
20251003161150
20251003161421
20251003161458
20251003161737
20251003161931
20251008072549
20251008085721
20251009095537
20251009095538
20251009095539
20251009100552
20251010133029
\.


--
-- Data for Name: technologies; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.technologies (id, name, created_at, updated_at) FROM stdin;
1	Python	2025-10-09 17:21:24.876426	2025-10-09 17:21:24.876426
2	Java	2025-10-10 09:37:11.998609	2025-10-10 09:37:11.998609
3	JavaScript	2025-10-10 09:37:12.027925	2025-10-10 09:37:12.027925
4	React	2025-10-10 09:37:12.055827	2025-10-10 09:37:12.055827
5	Angular	2025-10-10 09:37:12.094718	2025-10-10 09:37:12.094718
6	Vue.js	2025-10-10 09:37:12.132543	2025-10-10 09:37:12.132543
7	Node.js	2025-10-10 09:37:12.157111	2025-10-10 09:37:12.157111
8	Ruby on Rails	2025-10-10 09:37:12.181548	2025-10-10 09:37:12.181548
9	PHP	2025-10-10 09:37:12.201032	2025-10-10 09:37:12.201032
10	Laravel	2025-10-10 09:37:12.223898	2025-10-10 09:37:12.223898
11	ASP.NET	2025-10-10 09:37:12.24624	2025-10-10 09:37:12.24624
12	C#	2025-10-10 09:37:12.27111	2025-10-10 09:37:12.27111
13	C++	2025-10-10 09:37:12.308033	2025-10-10 09:37:12.308033
14	Swift	2025-10-10 09:37:12.3375	2025-10-10 09:37:12.3375
15	Kotlin	2025-10-10 09:37:12.370875	2025-10-10 09:37:12.370875
16	Go	2025-10-10 09:37:12.400082	2025-10-10 09:37:12.400082
17	Rust	2025-10-10 09:37:12.42671	2025-10-10 09:37:12.42671
18	TypeScript	2025-10-10 09:37:12.449711	2025-10-10 09:37:12.449711
19	HTML/CSS	2025-10-10 09:37:12.470765	2025-10-10 09:37:12.470765
20	SQL	2025-10-10 09:37:12.493471	2025-10-10 09:37:12.493471
21	MySQL	2025-10-10 09:37:12.516151	2025-10-10 09:37:12.516151
22	PostgreSQL	2025-10-10 09:37:12.536141	2025-10-10 09:37:12.536141
23	MongoDB	2025-10-10 09:37:12.566168	2025-10-10 09:37:12.566168
24	Redis	2025-10-10 09:37:12.588793	2025-10-10 09:37:12.588793
25	AWS	2025-10-10 09:37:12.613338	2025-10-10 09:37:12.613338
26	Azure	2025-10-10 09:37:12.646225	2025-10-10 09:37:12.646225
27	Google Cloud	2025-10-10 09:37:12.66811	2025-10-10 09:37:12.66811
28	Docker	2025-10-10 09:37:12.68837	2025-10-10 09:37:12.68837
29	Kubernetes	2025-10-10 09:37:12.707751	2025-10-10 09:37:12.707751
30	Jenkins	2025-10-10 09:37:12.724529	2025-10-10 09:37:12.724529
31	Git	2025-10-10 09:37:12.74218	2025-10-10 09:37:12.74218
32	Linux	2025-10-10 09:37:12.758934	2025-10-10 09:37:12.758934
33	Windows Server	2025-10-10 09:37:12.779627	2025-10-10 09:37:12.779627
34	Android	2025-10-10 09:37:12.80245	2025-10-10 09:37:12.80245
35	iOS	2025-10-10 09:37:12.820985	2025-10-10 09:37:12.820985
36	Flutter	2025-10-10 09:37:12.839132	2025-10-10 09:37:12.839132
37	React Native	2025-10-10 09:37:12.888727	2025-10-10 09:37:12.888727
38	Machine Learning	2025-10-10 09:37:12.907189	2025-10-10 09:37:12.907189
39	Artificial Intelligence	2025-10-10 09:37:12.926732	2025-10-10 09:37:12.926732
40	Data Science	2025-10-10 09:37:12.948486	2025-10-10 09:37:12.948486
41	DevOps	2025-10-10 09:37:12.967481	2025-10-10 09:37:12.967481
42	Cybersecurity	2025-10-10 09:37:12.984884	2025-10-10 09:37:12.984884
\.


--
-- Data for Name: track_interviewers; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.track_interviewers (id, interview_date, job_id, candidate_id, user_id, phone_no, code, current_user_id, conference_user_id, created_at, updated_at, canceled, interview_time) FROM stdin;
\.


--
-- Data for Name: user_imports; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.user_imports (id, data_file_file_name, data_file_content_type, data_file_file_size, data_file_updated_at, user_id, status, created_at, updated_at) FROM stdin;
1	deepseek_csv_20251013_96eafe.txt	text/csv	3181	2025-10-13 14:18:27.719234	\N	completed	2025-10-13 14:18:27.738542	2025-10-13 14:18:27.738542
\.


--
-- Data for Name: user_settings; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.user_settings (id, user_id, first_name, last_name, middle_name, email, phone_number, address_1, address_2, city, state, country, zip_code, description, organization_size, organization_type, candidate_type, cover_pic_file_name, cover_pic_content_type, cover_pic_file_size, cover_pic_updated_at, profile_pic_file_name, profile_pic_content_type, profile_pic_file_size, profile_pic_updated_at, user_type, ln_url, fb_url, google_url, github_url, created_at, updated_at, organization_name, company_size, company_type) FROM stdin;
1	1	Admin	User	\N	admin@example.com	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2025-10-08 11:27:51.829696	2025-10-08 11:27:51.829696	\N	\N	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: anvesh
--

COPY public.users (id, email, encrypted_password, reset_password_token, reset_password_sent_at, remember_created_at, sign_in_count, current_sign_in_at, last_sign_in_at, current_sign_in_ip, last_sign_in_ip, created_at, updated_at, role, confirmation_token, confirmed_at, confirmation_sent_at, unconfirmed_email, failed_attempts, unlock_token, locked_at, first_name, last_name, phone, dial_in, access_code, user_status, created_by, user_type, avatar_file_name, avatar_content_type, avatar_file_size, avatar_updated_at, avatar) FROM stdin;
1	admin@example.com	$2a$10$8RrWPbmv.v35J7R5OOEVS.wMvIMCyFjJi2aVTVXrJUxLoA4Bt58Li	\N	\N	\N	4	2025-10-08 14:29:19.36231	2025-10-08 13:29:42.712951	127.0.0.1	127.0.0.1	2025-10-08 11:27:51.616106	2025-10-08 14:29:19.364848	Admin	\N	2025-10-08 14:29:19.370963	\N	\N	0	\N	\N	Admin	User	\N	\N	\N	Active	\N	\N	\N	\N	\N	\N	\N
4	muthojuvasanth1231@gmail.com		\N	\N	\N	0	\N	\N	\N	\N	2025-10-10 11:13:36.112206	2025-10-10 11:13:36.112206	unreg_user	\N	2025-10-13 13:31:24.704683	\N	\N	0	\N	\N	Vasanth	Muthoju	9398221602	\N	\N	Unregistered	2	\N	\N	\N	\N	\N	\N
3	admin@test.com	$2a$12$rSAJhSh7KPEHpSOl/9T2d.iT84b/PCDslVqEDtZ1oYh79kd6OmT0q	\N	\N	2025-10-09 14:31:12.626217	0	\N	\N	\N	\N	2025-10-09 14:21:52.889746	2025-10-09 14:31:12.626941	Admin	\N	2025-10-13 13:31:24.704683	\N	\N	0	\N	\N	Admin	User	\N	\N	\N	Active	\N	\N	\N	\N	\N	\N	\N
2	anveshp222002@gmail.com	$2a$12$RHBzQHwc191QbHrgE81CweURw24p5f2m7q71Ej0tr5DMtB.PoIccy	\N	\N	\N	0	\N	\N	\N	\N	2025-10-09 10:34:51.608538	2025-10-14 09:14:46.761676	Admin	\N	2025-10-13 13:31:24.704683	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	Active	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Name: attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.attachments_id_seq', 1, false);


--
-- Name: candidate_audits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.candidate_audits_id_seq', 10, true);


--
-- Name: candidate_interview_comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.candidate_interview_comments_id_seq', 1, false);


--
-- Name: candidate_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.candidate_jobs_id_seq', 1, false);


--
-- Name: candidate_technologies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.candidate_technologies_id_seq', 10, true);


--
-- Name: candidates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.candidates_id_seq', 10, true);


--
-- Name: candidates_recruiter_comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.candidates_recruiter_comments_id_seq', 1, false);


--
-- Name: careers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.careers_id_seq', 1, false);


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.clients_id_seq', 35, true);


--
-- Name: durations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.durations_id_seq', 6, true);


--
-- Name: format_resumes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.format_resumes_id_seq', 1, false);


--
-- Name: help_assets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.help_assets_id_seq', 1, false);


--
-- Name: helps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.helps_id_seq', 1, false);


--
-- Name: interviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.interviews_id_seq', 10, true);


--
-- Name: job_audits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.job_audits_id_seq', 2, true);


--
-- Name: job_boards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.job_boards_id_seq', 12, true);


--
-- Name: job_titles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.job_titles_id_seq', 30, true);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.jobs_id_seq', 2, true);


--
-- Name: jobs_job_boards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.jobs_job_boards_id_seq', 1, false);


--
-- Name: jobs_technologies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.jobs_technologies_id_seq', 2, true);


--
-- Name: legal_statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.legal_statuses_id_seq', 48, true);


--
-- Name: locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.locations_id_seq', 2, true);


--
-- Name: reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.reports_id_seq', 1, false);


--
-- Name: technologies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.technologies_id_seq', 42, true);


--
-- Name: track_interviewers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.track_interviewers_id_seq', 1, false);


--
-- Name: user_imports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.user_imports_id_seq', 1, true);


--
-- Name: user_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.user_settings_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: anvesh
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: attachments attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.attachments
    ADD CONSTRAINT attachments_pkey PRIMARY KEY (id);


--
-- Name: candidate_audits candidate_audits_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_audits
    ADD CONSTRAINT candidate_audits_pkey PRIMARY KEY (id);


--
-- Name: candidate_interview_comments candidate_interview_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_interview_comments
    ADD CONSTRAINT candidate_interview_comments_pkey PRIMARY KEY (id);


--
-- Name: candidate_jobs candidate_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_jobs
    ADD CONSTRAINT candidate_jobs_pkey PRIMARY KEY (id);


--
-- Name: candidate_technologies candidate_technologies_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidate_technologies
    ADD CONSTRAINT candidate_technologies_pkey PRIMARY KEY (id);


--
-- Name: candidates candidates_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidates
    ADD CONSTRAINT candidates_pkey PRIMARY KEY (id);


--
-- Name: candidates_recruiter_comments candidates_recruiter_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.candidates_recruiter_comments
    ADD CONSTRAINT candidates_recruiter_comments_pkey PRIMARY KEY (id);


--
-- Name: careers careers_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.careers
    ADD CONSTRAINT careers_pkey PRIMARY KEY (id);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- Name: durations durations_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.durations
    ADD CONSTRAINT durations_pkey PRIMARY KEY (id);


--
-- Name: format_resumes format_resumes_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.format_resumes
    ADD CONSTRAINT format_resumes_pkey PRIMARY KEY (id);


--
-- Name: help_assets help_assets_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.help_assets
    ADD CONSTRAINT help_assets_pkey PRIMARY KEY (id);


--
-- Name: helps helps_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.helps
    ADD CONSTRAINT helps_pkey PRIMARY KEY (id);


--
-- Name: interviews interviews_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.interviews
    ADD CONSTRAINT interviews_pkey PRIMARY KEY (id);


--
-- Name: job_audits job_audits_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.job_audits
    ADD CONSTRAINT job_audits_pkey PRIMARY KEY (id);


--
-- Name: job_boards job_boards_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.job_boards
    ADD CONSTRAINT job_boards_pkey PRIMARY KEY (id);


--
-- Name: job_titles job_titles_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.job_titles
    ADD CONSTRAINT job_titles_pkey PRIMARY KEY (id);


--
-- Name: jobs_job_boards jobs_job_boards_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.jobs_job_boards
    ADD CONSTRAINT jobs_job_boards_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: jobs_technologies jobs_technologies_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.jobs_technologies
    ADD CONSTRAINT jobs_technologies_pkey PRIMARY KEY (id);


--
-- Name: legal_statuses legal_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.legal_statuses
    ADD CONSTRAINT legal_statuses_pkey PRIMARY KEY (id);


--
-- Name: locations locations_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_pkey PRIMARY KEY (id);


--
-- Name: reports reports_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_pkey PRIMARY KEY (id);


--
-- Name: technologies technologies_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.technologies
    ADD CONSTRAINT technologies_pkey PRIMARY KEY (id);


--
-- Name: track_interviewers track_interviewers_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.track_interviewers
    ADD CONSTRAINT track_interviewers_pkey PRIMARY KEY (id);


--
-- Name: user_imports user_imports_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.user_imports
    ADD CONSTRAINT user_imports_pkey PRIMARY KEY (id);


--
-- Name: user_settings user_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.user_settings
    ADD CONSTRAINT user_settings_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: anvesh
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: index_help_assets_on_help_id; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE INDEX index_help_assets_on_help_id ON public.help_assets USING btree (help_id);


--
-- Name: index_technologies_on_name; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE UNIQUE INDEX index_technologies_on_name ON public.technologies USING btree (name);


--
-- Name: index_users_on_confirmation_token; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE UNIQUE INDEX index_users_on_confirmation_token ON public.users USING btree (confirmation_token);


--
-- Name: index_users_on_email; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE UNIQUE INDEX index_users_on_email ON public.users USING btree (email);


--
-- Name: index_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE UNIQUE INDEX index_users_on_reset_password_token ON public.users USING btree (reset_password_token);


--
-- Name: index_users_on_unlock_token; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE UNIQUE INDEX index_users_on_unlock_token ON public.users USING btree (unlock_token);


--
-- Name: unique_schema_migrations; Type: INDEX; Schema: public; Owner: anvesh
--

CREATE UNIQUE INDEX unique_schema_migrations ON public.schema_migrations USING btree (version);


--
-- PostgreSQL database dump complete
--

\unrestrict lu6SDxqsbYbdSfrwvLZXG3Pdi1dhlbddmbU4fYhEk8CEp7KFJVid6f31EKhKaMT

