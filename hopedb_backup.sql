--
-- PostgreSQL database dump
--

\restrict Mdx2f1vc1Vrd1D6kwfbz6fXf8t3MI9rgSD6WjgiqdkUWpX6yIDZ69G1YvYRJKL4

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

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

ALTER TABLE IF EXISTS ONLY public.userrights DROP CONSTRAINT IF EXISTS userrights_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.userrights DROP CONSTRAINT IF EXISTS userrights_right_code_fkey;
ALTER TABLE IF EXISTS ONLY public.salesdetail DROP CONSTRAINT IF EXISTS salesdetail_transno_fkey;
ALTER TABLE IF EXISTS ONLY public.salesdetail DROP CONSTRAINT IF EXISTS salesdetail_prodcode_fkey;
ALTER TABLE IF EXISTS ONLY public.sales DROP CONSTRAINT IF EXISTS sales_empno_fkey;
ALTER TABLE IF EXISTS ONLY public.sales DROP CONSTRAINT IF EXISTS sales_custno_fkey;
ALTER TABLE IF EXISTS ONLY public.pricehist DROP CONSTRAINT IF EXISTS pricehist_prodcode_fkey;
ALTER TABLE IF EXISTS ONLY public.payment DROP CONSTRAINT IF EXISTS payment_transno_fkey;
ALTER TABLE IF EXISTS ONLY public.jobhistory DROP CONSTRAINT IF EXISTS jobhistory_jobcode_fkey;
ALTER TABLE IF EXISTS ONLY public.jobhistory DROP CONSTRAINT IF EXISTS jobhistory_empno_fkey;
ALTER TABLE IF EXISTS ONLY public.jobhistory DROP CONSTRAINT IF EXISTS jobhistory_deptcode_fkey;
DROP TRIGGER IF EXISTS trg_users_audit ON public.users;
DROP TRIGGER IF EXISTS salesdetail_bu_check ON public.salesdetail;
DROP TRIGGER IF EXISTS salesdetail_bt_block ON public.salesdetail;
DROP TRIGGER IF EXISTS salesdetail_biu_stamp ON public.salesdetail;
DROP TRIGGER IF EXISTS salesdetail_bd_block ON public.salesdetail;
DROP TRIGGER IF EXISTS salesdetail_aiu_audit ON public.salesdetail;
DROP TRIGGER IF EXISTS sales_bu_check ON public.sales;
DROP TRIGGER IF EXISTS sales_bt_block ON public.sales;
DROP TRIGGER IF EXISTS sales_biu_stamp ON public.sales;
DROP TRIGGER IF EXISTS sales_bd_block ON public.sales;
DROP TRIGGER IF EXISTS sales_aiu_audit ON public.sales;
DROP TRIGGER IF EXISTS product_bu_check ON public.product;
DROP TRIGGER IF EXISTS product_bt_block ON public.product;
DROP TRIGGER IF EXISTS product_biu_stamp ON public.product;
DROP TRIGGER IF EXISTS product_bd_block ON public.product;
DROP TRIGGER IF EXISTS product_aiu_audit ON public.product;
DROP TRIGGER IF EXISTS pricehist_bu_check ON public.pricehist;
DROP TRIGGER IF EXISTS pricehist_bt_block ON public.pricehist;
DROP TRIGGER IF EXISTS pricehist_biu_stamp ON public.pricehist;
DROP TRIGGER IF EXISTS pricehist_bd_block ON public.pricehist;
DROP TRIGGER IF EXISTS pricehist_aiu_audit ON public.pricehist;
DROP TRIGGER IF EXISTS payment_bu_check ON public.payment;
DROP TRIGGER IF EXISTS payment_bt_block ON public.payment;
DROP TRIGGER IF EXISTS payment_biu_stamp ON public.payment;
DROP TRIGGER IF EXISTS payment_bd_block ON public.payment;
DROP TRIGGER IF EXISTS payment_aiu_audit ON public.payment;
DROP TRIGGER IF EXISTS jobhistory_bu_check ON public.jobhistory;
DROP TRIGGER IF EXISTS jobhistory_bt_block ON public.jobhistory;
DROP TRIGGER IF EXISTS jobhistory_biu_stamp ON public.jobhistory;
DROP TRIGGER IF EXISTS jobhistory_bd_block ON public.jobhistory;
DROP TRIGGER IF EXISTS jobhistory_aiu_audit ON public.jobhistory;
DROP TRIGGER IF EXISTS job_bu_check ON public.job;
DROP TRIGGER IF EXISTS job_bt_block ON public.job;
DROP TRIGGER IF EXISTS job_biu_stamp ON public.job;
DROP TRIGGER IF EXISTS job_bd_block ON public.job;
DROP TRIGGER IF EXISTS job_aiu_audit ON public.job;
DROP TRIGGER IF EXISTS employee_bu_check ON public.employee;
DROP TRIGGER IF EXISTS employee_bt_block ON public.employee;
DROP TRIGGER IF EXISTS employee_biu_stamp ON public.employee;
DROP TRIGGER IF EXISTS employee_bd_block ON public.employee;
DROP TRIGGER IF EXISTS employee_aiu_audit ON public.employee;
DROP TRIGGER IF EXISTS department_bu_check ON public.department;
DROP TRIGGER IF EXISTS department_bt_block ON public.department;
DROP TRIGGER IF EXISTS department_biu_stamp ON public.department;
DROP TRIGGER IF EXISTS department_bd_block ON public.department;
DROP TRIGGER IF EXISTS department_aiu_audit ON public.department;
DROP TRIGGER IF EXISTS customer_bu_check ON public.customer;
DROP TRIGGER IF EXISTS customer_bt_block ON public.customer;
DROP TRIGGER IF EXISTS customer_biu_stamp ON public.customer;
DROP TRIGGER IF EXISTS customer_bd_block ON public.customer;
DROP TRIGGER IF EXISTS customer_aiu_audit ON public.customer;
DROP TRIGGER IF EXISTS audit_log_protect_truncate ON public.audit_log;
DROP TRIGGER IF EXISTS audit_log_protect_row ON public.audit_log;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_username_key;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.userrights DROP CONSTRAINT IF EXISTS userrights_pkey;
ALTER TABLE IF EXISTS ONLY public.salesdetail DROP CONSTRAINT IF EXISTS salesdetail_pkey;
ALTER TABLE IF EXISTS ONLY public.sales DROP CONSTRAINT IF EXISTS sales_pkey;
ALTER TABLE IF EXISTS ONLY public.rights DROP CONSTRAINT IF EXISTS rights_pkey;
ALTER TABLE IF EXISTS ONLY public.product DROP CONSTRAINT IF EXISTS product_pkey;
ALTER TABLE IF EXISTS ONLY public.pricehist DROP CONSTRAINT IF EXISTS pricehist_pkey;
ALTER TABLE IF EXISTS ONLY public.payment DROP CONSTRAINT IF EXISTS payment_pkey;
ALTER TABLE IF EXISTS ONLY public.jobhistory DROP CONSTRAINT IF EXISTS jobhistory_pkey;
ALTER TABLE IF EXISTS ONLY public.job DROP CONSTRAINT IF EXISTS job_pkey;
ALTER TABLE IF EXISTS ONLY public.employee DROP CONSTRAINT IF EXISTS employee_pkey;
ALTER TABLE IF EXISTS ONLY public.department DROP CONSTRAINT IF EXISTS department_pkey;
ALTER TABLE IF EXISTS ONLY public.customer DROP CONSTRAINT IF EXISTS customer_pkey;
ALTER TABLE IF EXISTS ONLY public.audit_log DROP CONSTRAINT IF EXISTS audit_log_pkey;
ALTER TABLE IF EXISTS public.users ALTER COLUMN user_id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.users_user_id_seq;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.userrights;
DROP VIEW IF EXISTS public.salesdetail_active;
DROP TABLE IF EXISTS public.salesdetail;
DROP VIEW IF EXISTS public.sales_active;
DROP TABLE IF EXISTS public.sales;
DROP TABLE IF EXISTS public.rights;
DROP VIEW IF EXISTS public.product_active;
DROP TABLE IF EXISTS public.product;
DROP VIEW IF EXISTS public.pricehist_active;
DROP TABLE IF EXISTS public.pricehist;
DROP VIEW IF EXISTS public.payment_active;
DROP TABLE IF EXISTS public.payment;
DROP VIEW IF EXISTS public.jobhistory_active;
DROP TABLE IF EXISTS public.jobhistory;
DROP VIEW IF EXISTS public.job_active;
DROP TABLE IF EXISTS public.job;
DROP VIEW IF EXISTS public.employee_active;
DROP TABLE IF EXISTS public.employee;
DROP VIEW IF EXISTS public.department_active;
DROP TABLE IF EXISTS public.department;
DROP VIEW IF EXISTS public.customer_active;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.audit_log;
DROP FUNCTION IF EXISTS public.trg_set_stamp();
DROP FUNCTION IF EXISTS public.trg_protect_audit_log();
DROP FUNCTION IF EXISTS public.trg_check_children();
DROP FUNCTION IF EXISTS public.trg_block_hard_delete();
DROP FUNCTION IF EXISTS public.trg_audit_log();
DROP FUNCTION IF EXISTS public.audit_user();
DROP FUNCTION IF EXISTS public.audit_stamp(p_action text);
--
-- Name: audit_stamp(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.audit_stamp(p_action text) RETURNS text
    LANGUAGE sql STABLE
    AS $$
    SELECT p_action || ' ' || audit_user() || ' ' ||
           to_char(now() AT TIME ZONE 'Asia/Manila', 'YYYY-MM-DD HH12:MI AM');
$$;


ALTER FUNCTION public.audit_stamp(p_action text) OWNER TO postgres;

--
-- Name: audit_user(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.audit_user() RETURNS text
    LANGUAGE sql STABLE
    AS $$
    SELECT COALESCE(NULLIF(current_setting('app.username', true), ''),
                    session_user::text);
$$;


ALTER FUNCTION public.audit_user() OWNER TO postgres;

--
-- Name: trg_audit_log(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.trg_audit_log() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_action TEXT;
    v_key    TEXT;
BEGIN
    SELECT string_agg(to_jsonb(NEW) ->> k, '|' ORDER BY ord)
      INTO v_key
      FROM unnest(TG_ARGV) WITH ORDINALITY AS t(k, ord);

    IF TG_OP = 'INSERT' THEN
        INSERT INTO audit_log (table_name, action, record_key, old_values, new_values, action_by)
        VALUES (TG_TABLE_NAME, 'ADD', v_key, NULL, to_jsonb(NEW), audit_user());
    ELSE
        IF (to_jsonb(OLD) - 'stamp') = (to_jsonb(NEW) - 'stamp') THEN
            RETURN NULL;                             -- nothing changed, no log
        END IF;
        v_action := CASE
                      WHEN NOT OLD.is_deleted AND NEW.is_deleted THEN 'DELETE'
                      WHEN OLD.is_deleted AND NOT NEW.is_deleted THEN 'RESTORE'
                      ELSE 'EDIT'
                    END;
        INSERT INTO audit_log (table_name, action, record_key, old_values, new_values, action_by)
        VALUES (TG_TABLE_NAME, v_action, v_key, to_jsonb(OLD), to_jsonb(NEW), audit_user());
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION public.trg_audit_log() OWNER TO postgres;

--
-- Name: trg_block_hard_delete(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.trg_block_hard_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    RAISE EXCEPTION 'Hard delete/truncate not allowed on %. Use UPDATE ... SET is_deleted = true.', TG_TABLE_NAME;
END;
$$;


ALTER FUNCTION public.trg_block_hard_delete() OWNER TO postgres;

--
-- Name: trg_check_children(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.trg_check_children() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_n INT := 0;
BEGIN
    IF NOT (NEW.is_deleted AND NOT OLD.is_deleted) THEN
        RETURN NEW;                                  -- not a soft delete
    END IF;

    CASE TG_TABLE_NAME
        WHEN 'employee' THEN
            SELECT count(*) INTO v_n FROM (
                SELECT 1 FROM jobhistory WHERE empno = OLD.empno AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM sales      WHERE empno = OLD.empno AND NOT is_deleted) c;
        WHEN 'department' THEN
            SELECT count(*) INTO v_n FROM jobhistory
             WHERE deptcode = OLD.deptcode AND NOT is_deleted;
        WHEN 'job' THEN
            SELECT count(*) INTO v_n FROM jobhistory
             WHERE jobcode = OLD.jobcode AND NOT is_deleted;
        WHEN 'customer' THEN
            SELECT count(*) INTO v_n FROM sales
             WHERE custno = OLD.custno AND NOT is_deleted;
        WHEN 'sales' THEN
            SELECT count(*) INTO v_n FROM (
                SELECT 1 FROM salesdetail WHERE transno = OLD.transno AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM payment     WHERE transno = OLD.transno AND NOT is_deleted) c;
        WHEN 'product' THEN
            SELECT count(*) INTO v_n FROM (
                SELECT 1 FROM salesdetail WHERE prodcode = OLD.prodcode AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM pricehist   WHERE prodcode = OLD.prodcode AND NOT is_deleted) c;
        ELSE
            NULL;                                    -- child tables: nothing to check
    END CASE;

    IF v_n > 0 THEN
        RAISE EXCEPTION 'Cannot delete % row: % active related record(s) still exist.', TG_TABLE_NAME, v_n;
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.trg_check_children() OWNER TO postgres;

--
-- Name: trg_protect_audit_log(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.trg_protect_audit_log() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    RAISE EXCEPTION 'audit_log is append-only.';
END;
$$;


ALTER FUNCTION public.trg_protect_audit_log() OWNER TO postgres;

--
-- Name: trg_set_stamp(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.trg_set_stamp() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        NEW.stamp := audit_stamp('ADD');
    ELSIF (to_jsonb(OLD) - 'stamp') = (to_jsonb(NEW) - 'stamp') THEN
        NEW.stamp := OLD.stamp;                      -- nothing changed
    ELSIF NOT OLD.is_deleted AND NEW.is_deleted THEN
        NEW.stamp := audit_stamp('DELETE');
    ELSIF OLD.is_deleted AND NOT NEW.is_deleted THEN
        NEW.stamp := audit_stamp('RESTORE');
    ELSE
        NEW.stamp := audit_stamp('EDIT');
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.trg_set_stamp() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audit_log (
    audit_id bigint NOT NULL,
    table_name character varying(30) NOT NULL,
    action character varying(7) NOT NULL,
    record_key character varying(60),
    old_values jsonb,
    new_values jsonb,
    action_by character varying(50) NOT NULL,
    action_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT audit_log_action_check CHECK (((action)::text = ANY ((ARRAY['ADD'::character varying, 'EDIT'::character varying, 'DELETE'::character varying, 'RESTORE'::character varying])::text[])))
);


ALTER TABLE public.audit_log OWNER TO postgres;

--
-- Name: audit_log_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.audit_log ALTER COLUMN audit_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.audit_log_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    custno character varying(5) NOT NULL,
    custname character varying(20),
    address character varying(50),
    payterm character varying(3),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60),
    CONSTRAINT pay_ck CHECK (((payterm)::text = ANY ((ARRAY['COD'::character varying, '30D'::character varying, '45D'::character varying])::text[])))
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: customer_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.customer_active AS
 SELECT custno,
    custname,
    address,
    payterm,
    is_deleted,
    stamp
   FROM public.customer
  WHERE (NOT is_deleted);


ALTER VIEW public.customer_active OWNER TO postgres;

--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    deptcode character varying(3) NOT NULL,
    deptname character varying(20),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60)
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: department_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.department_active AS
 SELECT deptcode,
    deptname,
    is_deleted,
    stamp
   FROM public.department
  WHERE (NOT is_deleted);


ALTER VIEW public.department_active OWNER TO postgres;

--
-- Name: employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employee (
    empno character varying(5) NOT NULL,
    lastname character varying(15),
    firstname character varying(15),
    gender character(1),
    birthdate date,
    hiredate date,
    sepdate date,
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60),
    CONSTRAINT gender_ck CHECK ((gender = ANY (ARRAY['M'::bpchar, 'F'::bpchar])))
);


ALTER TABLE public.employee OWNER TO postgres;

--
-- Name: employee_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.employee_active AS
 SELECT empno,
    lastname,
    firstname,
    gender,
    birthdate,
    hiredate,
    sepdate,
    is_deleted,
    stamp
   FROM public.employee
  WHERE (NOT is_deleted);


ALTER VIEW public.employee_active OWNER TO postgres;

--
-- Name: job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job (
    jobcode character varying(4) NOT NULL,
    jobdesc character varying(20),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60)
);


ALTER TABLE public.job OWNER TO postgres;

--
-- Name: job_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.job_active AS
 SELECT jobcode,
    jobdesc,
    is_deleted,
    stamp
   FROM public.job
  WHERE (NOT is_deleted);


ALTER VIEW public.job_active OWNER TO postgres;

--
-- Name: jobhistory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobhistory (
    empno character varying(5) NOT NULL,
    jobcode character varying(4) NOT NULL,
    effdate date NOT NULL,
    salary numeric(10,2),
    deptcode character varying(4),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60),
    CONSTRAINT salary_ck CHECK ((salary >= 0.0))
);


ALTER TABLE public.jobhistory OWNER TO postgres;

--
-- Name: jobhistory_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.jobhistory_active AS
 SELECT empno,
    jobcode,
    effdate,
    salary,
    deptcode,
    is_deleted,
    stamp
   FROM public.jobhistory
  WHERE (NOT is_deleted);


ALTER VIEW public.jobhistory_active OWNER TO postgres;

--
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    orno character varying(8) NOT NULL,
    paydate date,
    amount numeric(10,2),
    transno character varying(8),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60)
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- Name: payment_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.payment_active AS
 SELECT orno,
    paydate,
    amount,
    transno,
    is_deleted,
    stamp
   FROM public.payment
  WHERE (NOT is_deleted);


ALTER VIEW public.payment_active OWNER TO postgres;

--
-- Name: pricehist; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pricehist (
    effdate date NOT NULL,
    prodcode character varying(6) NOT NULL,
    unitprice numeric(10,2),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60),
    CONSTRAINT unitp_ck CHECK ((unitprice > (0)::numeric))
);


ALTER TABLE public.pricehist OWNER TO postgres;

--
-- Name: pricehist_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.pricehist_active AS
 SELECT effdate,
    prodcode,
    unitprice,
    is_deleted,
    stamp
   FROM public.pricehist
  WHERE (NOT is_deleted);


ALTER VIEW public.pricehist_active OWNER TO postgres;

--
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    prodcode character varying(6) NOT NULL,
    description character varying(30),
    unit character varying(3),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60),
    CONSTRAINT unit_ck CHECK (((unit)::text = ANY ((ARRAY['pc'::character varying, 'ea'::character varying, 'mtr'::character varying, 'pkg'::character varying, 'ltr'::character varying])::text[])))
);


ALTER TABLE public.product OWNER TO postgres;

--
-- Name: product_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.product_active AS
 SELECT prodcode,
    description,
    unit,
    is_deleted,
    stamp
   FROM public.product
  WHERE (NOT is_deleted);


ALTER VIEW public.product_active OWNER TO postgres;

--
-- Name: rights; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rights (
    right_code character varying(50) NOT NULL,
    module character varying(50) NOT NULL,
    action character varying(50) NOT NULL
);


ALTER TABLE public.rights OWNER TO postgres;

--
-- Name: sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales (
    transno character varying(8) NOT NULL,
    salesdate date,
    custno character varying(5),
    empno character varying(5),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60)
);


ALTER TABLE public.sales OWNER TO postgres;

--
-- Name: sales_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.sales_active AS
 SELECT transno,
    salesdate,
    custno,
    empno,
    is_deleted,
    stamp
   FROM public.sales
  WHERE (NOT is_deleted);


ALTER VIEW public.sales_active OWNER TO postgres;

--
-- Name: salesdetail; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.salesdetail (
    transno character varying(8) NOT NULL,
    prodcode character varying(6) NOT NULL,
    quantity numeric(10,2),
    is_deleted boolean DEFAULT false NOT NULL,
    stamp character varying(60),
    CONSTRAINT quantity_ck CHECK ((quantity >= 0.0))
);


ALTER TABLE public.salesdetail OWNER TO postgres;

--
-- Name: salesdetail_active; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.salesdetail_active AS
 SELECT transno,
    prodcode,
    quantity,
    is_deleted,
    stamp
   FROM public.salesdetail
  WHERE (NOT is_deleted);


ALTER VIEW public.salesdetail_active OWNER TO postgres;

--
-- Name: userrights; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.userrights (
    user_id integer NOT NULL,
    right_code character varying(50) NOT NULL,
    is_allowed boolean DEFAULT false NOT NULL
);


ALTER TABLE public.userrights OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    password_hash character varying(255) NOT NULL,
    full_name character varying(100) NOT NULL,
    role character varying(20) DEFAULT 'User'::character varying NOT NULL,
    status character varying(20) DEFAULT 'pending'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_deleted boolean DEFAULT false NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['Superadmin'::character varying, 'Admin'::character varying, 'User'::character varying])::text[]))),
    CONSTRAINT users_status_check CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'pending'::character varying, 'blocked'::character varying, 'disapproved'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_log (audit_id, table_name, action, record_key, old_values, new_values, action_by, action_at) FROM stdin;
1	users	EDIT	3	{"role": "Superadmin", "status": "active", "user_id": 3, "username": "romeofelipe.fetalvo@neu.edu.ph", "full_name": "Fetalvo, Romeo Felipe M.", "created_at": "2026-12-10T20:50:13.71922", "is_deleted": false, "password_hash": "$2b$10$Votz/U6LoonHgtLZ0kCDGOjLLM7W.Q1.3BUhb6.VZApCREbRJHRJC"}	{"role": "Superadmin", "status": "active", "user_id": 3, "username": "romeofelipe.fetalvo@neu.edu.ph", "full_name": "Fetalvo, Romeo Felipe M. ", "created_at": "2026-12-10T20:50:13.71922", "is_deleted": false, "password_hash": "$2b$10$Votz/U6LoonHgtLZ0kCDGOjLLM7W.Q1.3BUhb6.VZApCREbRJHRJC"}	romeofelipe.fetalvo@neu.edu.ph	2026-12-10 23:02:27.181918+08
2	users	EDIT	3	{"role": "Superadmin", "status": "active", "user_id": 3, "username": "romeofelipe.fetalvo@neu.edu.ph", "full_name": "Fetalvo, Romeo Felipe M. ", "created_at": "2026-12-10T20:50:13.71922", "is_deleted": false, "password_hash": "$2b$10$Votz/U6LoonHgtLZ0kCDGOjLLM7W.Q1.3BUhb6.VZApCREbRJHRJC"}	{"role": "Superadmin", "status": "active", "user_id": 3, "username": "romeofelipe.fetalvo@neu.edu.ph", "full_name": "Fetalvo, Romeo Felipe M.", "created_at": "2026-12-10T20:50:13.71922", "is_deleted": false, "password_hash": "$2b$10$Votz/U6LoonHgtLZ0kCDGOjLLM7W.Q1.3BUhb6.VZApCREbRJHRJC"}	romeofelipe.fetalvo@neu.edu.ph	2026-12-10 23:02:27.181918+08
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (custno, custname, address, payterm, is_deleted, stamp) FROM stdin;
C0001	Globus Medical, Inc	2560 Gen Armistead Ave Audubon CA 94031	30D	f	ADD system 2026-12-09 07:06 PM
C0002	RF Industries, Inc	7610 Miramar Rd San Diego, CA 92602	45D	f	ADD system 2026-12-09 07:06 PM
C0003	Trisha Macdowell	7642 Clairemont Mesa Blvd San Diego CA 90321	COD	f	ADD system 2026-12-09 07:06 PM
C0004	HMS Holdings, Inc	1000 So Fremont Ave, Suite 225 Alhambara CA 91303	45D	f	ADD system 2026-12-09 07:06 PM
C0005	Christian Andersen	1120 Lincoln St Suite 809 Sacramento CA 95815	COD	f	ADD system 2026-12-09 07:06 PM
C0006	Astronics, Inc	2 Orion Aliso Viejo, CA 92656	30D	f	ADD system 2026-12-09 07:06 PM
C0007	Morgan Alegore	2 Goodyear Irvine, CA 92618	COD	f	ADD system 2026-12-09 07:06 PM
C0008	Abaxis, Inc	3240 Whipple Rd, Union City, CA 94587	30D	f	ADD system 2026-12-09 07:06 PM
C0009	Landec Corp.	3603 Haven Avenue Menlo Park, CA 94025	30D	f	ADD system 2026-12-09 07:06 PM
C0010	SMP Corp.	3718 Northern Long Island NY 12528	45D	f	ADD system 2026-12-09 07:06 PM
C0011	B&G Foods	4 Gatehall Dr., Ste. 110 Parsippany, NJ 07054	45D	f	ADD system 2026-12-09 07:06 PM
C0012	Dexter Santos	2739 Rebeiro Ave, Santa Clara, CA 95051	COD	f	ADD system 2026-12-09 07:06 PM
C0013	Health Stream	209 10th Ave, South Suite 450 Nashville Tennessee	45D	f	ADD system 2026-12-09 07:06 PM
C0014	InSync Training LLC	P.O. Box 3122 Roanoke, VA 24015	30D	f	ADD system 2026-12-09 07:06 PM
C0015	Bespoke Education	8205 Santa Monica Blvd, Suite 365 W HWood CA 90046	30D	f	ADD system 2026-12-09 07:06 PM
C0016	Peri Solutions	2880 Zanker Road San Jose CA 95101	30D	f	ADD system 2026-12-09 07:06 PM
C0017	Janet Lim	800 N. State College Blvd. Fullerton, CA 92831	COD	f	ADD system 2026-12-09 07:06 PM
C0018	Nicole Hutchison	200 Lincoln Ave, Salinas, CA 93901	COD	f	ADD system 2026-12-09 07:06 PM
C0019	Brandon Drucker	65 West Alisal St., # 101, Salinas, CA 93901	COD	f	ADD system 2026-12-09 07:06 PM
C0020	Eugene Whitaker	45 Fremont Street, Suite 2000 San Frans, CA 9410	COD	f	ADD system 2026-12-09 07:06 PM
C0021	Touch Suite	1081 Holland Dr. Boca Raton, FL 33487	30D	f	ADD system 2026-12-09 07:06 PM
C0022	CallFire	1410 2nd St., Suite 200 Santa Monica, CA 90401	45D	f	ADD system 2026-12-09 07:06 PM
C0023	ISBX Corp	3415 S. Sepulveda Blvd. 1250 Los Angeles, CA 90034	30D	f	ADD system 2026-12-09 07:06 PM
C0024	Factual	1999 Avenue of the Stars Los Angeles, CA 90067 	30D	f	ADD system 2026-12-09 07:06 PM
C0025	Predixion	31910 Del Obispo San Juan Capistrano, CA 92675	45D	f	ADD system 2026-12-09 07:06 PM
C0026	Datapop	5762 W Jefferson Blvd, Los Angeles, CA 90016	45D	f	ADD system 2026-12-09 07:06 PM
C0027	SA Photonics, Inc	130 Knowles Dr, Los Gatos, CA 95032	30D	f	ADD system 2026-12-09 07:06 PM
C0028	Acumen Bldg Entp	7770 Pardee Lane, Ste. 200 Oakland, CA 94621	30D	f	ADD system 2026-12-09 07:06 PM
C0029	IMCorp	50 Utopia Road Manchester, CT 06042	30D	f	ADD system 2026-12-09 07:06 PM
C0030	Brady and Assoc.	3710 Ruffin Rd, San Diego, CA 90401	30D	f	ADD system 2026-12-09 07:06 PM
C0031	Yello Hammer LLC	111 W 28th St, New York, NY 10001	30D	f	ADD system 2026-12-09 07:06 PM
C0032	Conductor	2 Park Ave, New York, NY 10016	30D	f	ADD system 2026-12-09 07:06 PM
C0033	Quantum Networks	323 West 39th Street 11th Flr NY 10018	45D	f	ADD system 2026-12-09 07:06 PM
C0034	Refinery29	225 Broadway NY 10007	45D	f	ADD system 2026-12-09 07:06 PM
C0035	Gravity Media	104 W 27th St #11d NY 10001	30D	f	ADD system 2026-12-09 07:06 PM
C0036	Regal wings	244 Fifth Avenue, Suite 200 New York, NY 10001	45D	f	ADD system 2026-12-09 07:06 PM
C0037	33Across	229 W 28th St, New York, NY 10001	45D	f	ADD system 2026-12-09 07:06 PM
C0038	RCS Capital	405 Park Avenue New York, NY 1002	30D	f	ADD system 2026-12-09 07:06 PM
C0039	OnDeck	1400 Broadway, 25th Floor, New York, NY 10001	45D	f	ADD system 2026-12-09 07:06 PM
C0040	Optimatic Media, Inc	54 West 40th St., 7th Floor, New York, NY 10018	30D	f	ADD system 2026-12-09 07:06 PM
C0041	James Underwood	450 West 33rd Street New York, NY 10018	COD	f	ADD system 2026-12-09 07:06 PM
C0042	Charles Silverstone	1335 Ave of the Americas, New York, NY 10019	COD	f	ADD system 2026-12-09 07:06 PM
C0043	Nea Sanchez	371 7th Ave, New York, NY 10001	COD	f	ADD system 2026-12-09 07:06 PM
C0044	Tracy Lambert	234 W 42nd St, New York, NY 10036	COD	f	ADD system 2026-12-09 07:06 PM
C0045	Peter Charlestone	342 W 40th St, New York, NY 10018	COD	f	ADD system 2026-12-09 07:06 PM
C0046	Oxford Academy	5172 Orange Ave, Cypress, CA 90630	45D	f	ADD system 2026-12-09 07:06 PM
C0047	Whitney High Sch	16800 Shoemaker Ave, Cerritos, CA 90703	30D	f	ADD system 2026-12-09 07:06 PM
C0048	Pacfic Collegiate	255 Swift St, Santa Cruz, CA 95060	45D	f	ADD system 2026-12-09 07:06 PM
C0049	KIPP San Jose	1790 Educational Park Dr, San Jose, CA 95133	30D	f	ADD system 2026-12-09 07:06 PM
C0050	The Preuss School	9500 Gilman Dr Mc 0536, La Jolla, CA 92093	45D	f	ADD system 2026-12-09 07:06 PM
C0051	American Indian Sch	3637 Magee Ave, Oakland, CA 94619	30D	f	ADD system 2026-12-09 07:06 PM
C0052	Lowell High School	1101 Eucalyptus Dr, San Francisco, CA 94132	45D	f	ADD system 2026-12-09 07:06 PM
C0053	University HSchool	2611 East Matoian M/S Uh134, Fresno, CA 93740	30D	f	ADD system 2026-12-09 07:06 PM
C0054	Hawthorne Academy	4467 West Broadway, Hawthorne, CA 90250	30D	f	ADD system 2026-12-09 07:06 PM
C0055	Lennox Academy	11036 Hawthorne Blvd, Lennox, CA 90304	45D	f	ADD system 2026-12-09 07:06 PM
C0056	Manhasset School	200 Memorial Place Manhasset, NY 11030	45D	f	ADD system 2026-12-09 07:06 PM
C0057	Pittsford High Sch	55 Sutherland St Pittsford, NY 14534	30D	f	ADD system 2026-12-09 07:06 PM
C0058	Jericho High School	99 Cedar Swamp Rd, Jericho, NY 11753	45D	f	ADD system 2026-12-09 07:06 PM
C0059	Stuyvesant High	345 Chambers St, New York, NY 10282	45D	f	ADD system 2026-12-09 07:06 PM
C0060	Rye High School	Parsons St, Rye, NY 10580	30D	f	ADD system 2026-12-09 07:06 PM
C0061	Brooklyn High	29 Ft Greene Place, Brooklyn, NY 11217	45D	f	ADD system 2026-12-09 07:06 PM
C0062	Brooklyn Latin Sch	325 Bushwick Ave, Brooklyn, NY 11206	30D	f	ADD system 2026-12-09 07:06 PM
C0063	Bronx Science High	75 West 205Th St Bronx, NY 10468	45D	f	ADD system 2026-12-09 07:06 PM
C0064	Staten Island High	485 Clawson St, Staten Island, NY 10306	30D	f	ADD system 2026-12-09 07:06 PM
C0065	Yonkers Middle High	150 Rockland Ave, Yonkers, NY 10705	45D	f	ADD system 2026-12-09 07:06 PM
C0066	Helen Strong	800 S Main StTulelake, CA 96134	COD	f	ADD system 2026-12-09 07:06 PM
C0067	Gay Rose Silva	575 3rd St Napa, CA 94559	COD	f	ADD system 2026-12-09 07:06 PM
C0068	William Pichler	1121 L St #407 Sacramento, CA 95814	COD	f	ADD system 2026-12-09 07:06 PM
C0069	Terrance Nitz	23200 Pacific Coast Hwy Malibu, CA 90265	COD	f	ADD system 2026-12-09 07:06 PM
C0070	Errol Atanacio	300 Capitol Mall #555 Sacramento, CA 95814	COD	f	ADD system 2026-12-09 07:06 PM
C0071	Chuck Jones	163 W 125th St New York, NY 10027	COD	f	ADD system 2026-12-09 07:06 PM
C0072	Menchu Palmores	600 College Ave Montour Falls, NY 14865	COD	f	ADD system 2026-12-09 07:06 PM
C0073	Princess Ann White	109 S Union St #411 Rochester, NY 14607	COD	f	ADD system 2026-12-09 07:06 PM
C0074	Florence Black	450 S Salina St Syracuse, NY 13202	COD	f	ADD system 2026-12-09 07:06 PM
C0075	Jeremy Irons	3357 US Highway 9w Highland, NY 12528	COD	f	ADD system 2026-12-09 07:06 PM
C0076	Braddy Banks	1424 Fulton St Brooklyn, NY 11216	COD	f	ADD system 2026-12-09 07:06 PM
C0077	Office NY Tech Serv	State Capitol Empire State Plaza NY 10027	45D	f	ADD system 2026-12-09 07:06 PM
C0078	FDA New York	158-15 Liberty Ave., Jamaica, NY 12528	45D	f	ADD system 2026-12-09 07:06 PM
C0079	Social Sec Admn NY	123 William St, New York, NY 10038	45D	f	ADD system 2026-12-09 07:06 PM
C0080	Social Sec Admn CA	3836 Wilshire Blvd, Los Angeles, CA 90010	45D	f	ADD system 2026-12-09 07:06 PM
C0081	Dept Food and Agri	220 N Street Sacramento, CA 95814	45D	f	ADD system 2026-12-09 07:06 PM
C0082	California Dept Tech	1325 J St Suite 1600 Sacramento CA 95814	45D	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (deptcode, deptname, is_deleted, stamp) FROM stdin;
ACT	Accounting	f	ADD system 2026-12-09 07:06 PM
BR1	Sales Branch 1	f	ADD system 2026-12-09 07:06 PM
BR2	Sales Branch 2	f	ADD system 2026-12-09 07:06 PM
EXC	Executive	f	ADD system 2026-12-09 07:06 PM
HRD	Human Resource	f	ADD system 2026-12-09 07:06 PM
IT	Information Tech	f	ADD system 2026-12-09 07:06 PM
PAY	Payroll	f	ADD system 2026-12-09 07:06 PM
WHS	Warehouse	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employee (empno, lastname, firstname, gender, birthdate, hiredate, sepdate, is_deleted, stamp) FROM stdin;
00001	Smith	John	M	1985-02-20	2010-05-11	\N	f	ADD system 2026-12-09 07:06 PM
00003	Smith	Jane	F	1990-05-16	2010-05-11	\N	f	ADD system 2026-12-09 07:06 PM
00005	King	Don	M	1986-02-14	2010-06-23	\N	f	ADD system 2026-12-09 07:06 PM
00007	Jenskin	Floyd	M	1990-02-20	2010-05-30	\N	f	ADD system 2026-12-09 07:06 PM
00009	Cerudo	Bambie	F	1983-06-23	2010-05-30	\N	f	ADD system 2026-12-09 07:06 PM
00011	Davis	Tom	M	1989-12-16	2010-06-30	\N	f	ADD system 2026-12-09 07:06 PM
00013	Morris	Olive	F	1991-07-21	2010-06-30	\N	f	ADD system 2026-12-09 07:06 PM
00015	Zulueta	Maggie	F	1990-08-03	2010-07-05	2011-03-30	f	ADD system 2026-12-09 07:06 PM
00017	Celestino	Nelia	F	1984-10-24	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00019	Esperanza	Nehemiah	M	1982-02-21	2010-07-05	2014-04-28	f	ADD system 2026-12-09 07:06 PM
00021	Manchester	Chelie	F	1988-12-07	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00023	Kline	Nicholas	M	1992-01-21	2010-07-05	2010-12-23	f	ADD system 2026-12-09 07:06 PM
00025	Macapagal	Ivy	F	1992-04-30	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00027	Blanche	Ernest	M	1986-12-21	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00029	Chua	Evangeline	F	1989-03-10	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00031	Lancaster	Greta	F	1987-08-17	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00033	Parks	Nigel	M	1993-06-23	2010-07-05	\N	f	ADD system 2026-12-09 07:06 PM
00035	Carlston	Voltaire	F	1985-06-12	2010-07-21	\N	f	ADD system 2026-12-09 07:06 PM
00037	Silva	Yves	M	1988-09-21	2010-07-21	\N	f	ADD system 2026-12-09 07:06 PM
00039	Geisert	William	M	1980-03-03	2010-07-21	\N	f	ADD system 2026-12-09 07:06 PM
00041	Darwin	Helena	F	1978-11-08	2010-09-01	\N	f	ADD system 2026-12-09 07:06 PM
00043	Love	Queen	F	1983-11-29	2010-09-01	\N	f	ADD system 2026-12-09 07:06 PM
00045	Raven	Danny	M	1984-02-15	2010-12-03	\N	f	ADD system 2026-12-09 07:06 PM
00047	Devito	Clint	M	1981-06-07	2010-12-03	\N	f	ADD system 2026-12-09 07:06 PM
00049	Irving	Nancy	F	1987-09-19	2010-12-03	\N	f	ADD system 2026-12-09 07:06 PM
00051	Baltimore	Fergie	F	1986-10-10	2011-01-05	\N	f	ADD system 2026-12-09 07:06 PM
00053	Jones	Veronica	F	1983-05-01	2011-01-05	2011-03-30	f	ADD system 2026-12-09 07:06 PM
00055	Travis	Ursula	F	1987-06-07	2011-01-05	\N	f	ADD system 2026-12-09 07:06 PM
00057	Orleans	Sylvia	F	1987-01-28	2011-01-05	\N	f	ADD system 2026-12-09 07:06 PM
00059	Sy	Alice	F	1984-08-13	2011-01-05	2011-04-20	f	ADD system 2026-12-09 07:06 PM
00061	De Leon	Girlie	F	1983-07-27	2011-01-05	\N	f	ADD system 2026-12-09 07:06 PM
00063	Grant	Albert	M	1979-05-05	2011-01-05	\N	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job (jobcode, jobdesc, is_deleted, stamp) FROM stdin;
PRES	President	f	ADD system 2026-12-09 07:06 PM
VP	Vice president	f	ADD system 2026-12-09 07:06 PM
MGR	Manager	f	ADD system 2026-12-09 07:06 PM
SA1	Sales Agent 1	f	ADD system 2026-12-09 07:06 PM
SA2	Sales Agent 2	f	ADD system 2026-12-09 07:06 PM
SPVR	Supervisor	f	ADD system 2026-12-09 07:06 PM
CLK1	Clerk 1	f	ADD system 2026-12-09 07:06 PM
CLK2	Clerk 2	f	ADD system 2026-12-09 07:06 PM
PR1	Programmer 1	f	ADD system 2026-12-09 07:06 PM
PR2	Programmer 2	f	ADD system 2026-12-09 07:06 PM
ANYS	Analyst	f	ADD system 2026-12-09 07:06 PM
ACCT	Accountant	f	ADD system 2026-12-09 07:06 PM
WMAN	Warehouse man	f	ADD system 2026-12-09 07:06 PM
HRS	HR Specialist	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: jobhistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobhistory (empno, jobcode, effdate, salary, deptcode, is_deleted, stamp) FROM stdin;
00001	PR1	2010-05-11	48000.00	IT	f	ADD system 2026-12-09 07:06 PM
00001	PR2	2010-12-01	50000.00	IT	f	ADD system 2026-12-09 07:06 PM
00003	PR2	2010-05-11	50000.00	IT	f	ADD system 2026-12-09 07:06 PM
00003	ANYS	2010-12-01	55000.00	IT	f	ADD system 2026-12-09 07:06 PM
00005	SA1	2010-06-23	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00005	SA2	2011-01-02	38000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00007	ANYS	2010-05-30	55000.00	IT	f	ADD system 2026-12-09 07:06 PM
00007	MGR	2011-01-02	60000.00	IT	f	ADD system 2026-12-09 07:06 PM
00007	VP	2011-03-31	80000.00	IT	f	ADD system 2026-12-09 07:06 PM
00009	ACCT	2010-05-30	50000.00	ACT	f	ADD system 2026-12-09 07:06 PM
00009	MGR	2010-12-01	60000.00	ACT	f	ADD system 2026-12-09 07:06 PM
00011	PRES	2010-06-30	100000.00	EXC	f	ADD system 2026-12-09 07:06 PM
00013	MGR	2010-06-30	60000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00013	VP	2011-01-02	80000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00013	VP	2011-03-01	80000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00015	SA1	2010-07-05	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00017	SA1	2010-07-05	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00017	SPVR	2011-01-12	40000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00019	SA1	2010-07-05	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00019	SA2	2011-01-12	38000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00021	SA1	2010-07-05	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00021	SA2	2011-01-12	38000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00023	MGR	2010-07-05	60000.00	HRD	f	ADD system 2026-12-09 07:06 PM
00025	SA1	2010-07-05	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00027	SA1	2010-07-05	36000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00027	SA2	2011-01-12	38000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00029	SPVR	2010-07-05	40000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00029	MGR	2011-01-02	60000.00	BR1	f	ADD system 2026-12-09 07:06 PM
00031	WMAN	2010-07-05	35000.00	WHS	f	ADD system 2026-12-09 07:06 PM
00031	WMAN	2011-12-01	40000.00	WHS	f	ADD system 2026-12-09 07:06 PM
00033	WMAN	2010-07-05	35000.00	WHS	f	ADD system 2026-12-09 07:06 PM
00035	ACCT	2010-07-21	50000.00	PAY	f	ADD system 2026-12-09 07:06 PM
00037	CLK1	2010-07-21	34000.00	PAY	f	ADD system 2026-12-09 07:06 PM
00039	CLK1	2010-07-21	34000.00	PAY	f	ADD system 2026-12-09 07:06 PM
00039	CLK2	2012-06-30	35000.00	EXC	f	ADD system 2026-12-09 07:06 PM
00041	SPVR	2010-09-01	40000.00	WHS	f	ADD system 2026-12-09 07:06 PM
00041	MGR	2011-06-01	60000.00	WHS	f	ADD system 2026-12-09 07:06 PM
00043	CLK2	2010-09-01	35000.00	EXC	f	ADD system 2026-12-09 07:06 PM
00043	SPVR	2011-06-01	35000.00	EXC	f	ADD system 2026-12-09 07:06 PM
00043	SPVR	2011-01-12	35000.00	HRD	f	ADD system 2026-12-09 07:06 PM
00045	SPVR	2010-12-03	40000.00	ACT	f	ADD system 2026-12-09 07:06 PM
00047	CLK1	2010-12-03	34000.00	EXC	f	ADD system 2026-12-09 07:06 PM
00047	CLK2	2011-01-12	35000.00	HRD	f	ADD system 2026-12-09 07:06 PM
00049	MGR	2010-12-03	60000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00051	SA1	2011-01-05	36000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00053	SA1	2011-01-05	36000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00055	SA1	2011-01-05	36000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00055	SA2	2011-03-01	38000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00057	SA1	2011-01-05	36000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00057	PR1	2011-06-01	48000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00059	SA1	2011-01-05	36000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00061	SA1	2011-01-05	36000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00063	SA2	2011-01-05	38000.00	BR2	f	ADD system 2026-12-09 07:06 PM
00063	SPVR	2011-06-01	40000.00	BR2	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (orno, paydate, amount, transno, is_deleted, stamp) FROM stdin;
OR000001	2010-06-20	3284.70	TR000001	f	ADD system 2026-12-09 07:06 PM
OR000002	2010-07-05	1581.72	TR000002	f	ADD system 2026-12-09 07:06 PM
OR000003	2010-07-05	7.50	TR000003	f	ADD system 2026-12-09 07:06 PM
OR000004	2010-07-07	57.74	TR000007	f	ADD system 2026-12-09 07:06 PM
OR000005	2010-07-09	924.99	TR000005	f	ADD system 2026-12-09 07:06 PM
OR000006	2010-07-10	3000.00	TR000004	f	ADD system 2026-12-09 07:06 PM
OR000007	2010-07-10	309.22	TR000009	f	ADD system 2026-12-09 07:06 PM
OR000008	2010-07-12	1393.00	TR000012	f	ADD system 2026-12-09 07:06 PM
OR000009	2010-07-12	740.97	TR000015	f	ADD system 2026-12-09 07:06 PM
OR000010	2010-07-15	1000.00	TR000006	f	ADD system 2026-12-09 07:06 PM
OR000011	2010-07-20	1000.00	TR000010	f	ADD system 2026-12-09 07:06 PM
OR000012	2010-07-20	1500.00	TR000011	f	ADD system 2026-12-09 07:06 PM
OR000013	2010-07-27	2000.00	TR000016	f	ADD system 2026-12-09 07:06 PM
OR000014	2010-08-01	403.02	TR000013	f	ADD system 2026-12-09 07:06 PM
OR000015	2010-08-01	500.00	TR000014	f	ADD system 2026-12-09 07:06 PM
OR000016	2010-08-01	4000.00	TR000018	f	ADD system 2026-12-09 07:06 PM
OR000017	2010-08-05	907.50	TR000020	f	ADD system 2026-12-09 07:06 PM
OR000018	2010-08-07	1095.00	TR000006	f	ADD system 2026-12-09 07:06 PM
OR000019	2010-08-10	1000.00	TR000008	f	ADD system 2026-12-09 07:06 PM
OR000020	2010-08-10	300.00	TR000023	f	ADD system 2026-12-09 07:06 PM
OR000021	2010-08-10	102.99	TR000024	f	ADD system 2026-12-09 07:06 PM
OR000022	2010-08-10	304.48	TR000025	f	ADD system 2026-12-09 07:06 PM
OR000023	2010-08-12	1000.00	TR000017	f	ADD system 2026-12-09 07:06 PM
OR000024	2010-08-15	1598.25	TR000011	f	ADD system 2026-12-09 07:06 PM
OR000025	2010-08-15	1919.12	TR000018	f	ADD system 2026-12-09 07:06 PM
OR000026	2010-08-20	767.77	TR000026	f	ADD system 2026-12-09 07:06 PM
OR000027	2010-08-20	700.40	TR000004	f	ADD system 2026-12-09 07:06 PM
OR000028	2010-08-23	608.96	TR000019	f	ADD system 2026-12-09 07:06 PM
OR000029	2010-08-30	1000.00	TR000022	f	ADD system 2026-12-09 07:06 PM
OR000030	2010-08-30	623.25	TR000027	f	ADD system 2026-12-09 07:06 PM
OR000031	2010-09-01	500.00	TR000021	f	ADD system 2026-12-09 07:06 PM
OR000032	2010-09-05	498.59	TR000028	f	ADD system 2026-12-09 07:06 PM
OR000033	2010-09-05	429.00	TR000031	f	ADD system 2026-12-09 07:06 PM
OR000034	2010-09-06	900.00	TR000033	f	ADD system 2026-12-09 07:06 PM
OR000035	2010-09-06	718.50	TR000034	f	ADD system 2026-12-09 07:06 PM
OR000036	2010-09-10	337.50	TR000029	f	ADD system 2026-12-09 07:06 PM
OR000037	2010-09-10	601.78	TR000021	f	ADD system 2026-12-09 07:06 PM
OR000038	2010-09-10	776.54	TR000022	f	ADD system 2026-12-09 07:06 PM
OR000039	2010-09-20	1000.00	TR000032	f	ADD system 2026-12-09 07:06 PM
OR000040	2010-09-20	4000.00	TR000035	f	ADD system 2026-12-09 07:06 PM
OR000041	2010-09-30	1000.00	TR000030	f	ADD system 2026-12-09 07:06 PM
OR000042	2010-09-30	4000.00	TR000036	f	ADD system 2026-12-09 07:06 PM
OR000043	2010-09-30	1000.00	TR000038	f	ADD system 2026-12-09 07:06 PM
OR000044	2010-10-01	1699.98	TR000041	f	ADD system 2026-12-09 07:06 PM
OR000045	2010-10-10	539.17	TR000030	f	ADD system 2026-12-09 07:06 PM
OR000046	2010-10-10	2095.05	TR000035	f	ADD system 2026-12-09 07:06 PM
OR000047	2010-10-10	3417.20	TR000037	f	ADD system 2026-12-09 07:06 PM
OR000048	2010-10-23	917.44	TR000038	f	ADD system 2026-12-09 07:06 PM
OR000049	2010-10-23	2000.00	TR000039	f	ADD system 2026-12-09 07:06 PM
OR000050	2010-10-25	3000.00	TR000040	f	ADD system 2026-12-09 07:06 PM
OR000051	2010-10-30	522.68	TR000042	f	ADD system 2026-12-09 07:06 PM
OR000052	2010-11-10	1470.00	TR000040	f	ADD system 2026-12-09 07:06 PM
OR000053	2010-11-20	959.30	TR000039	f	ADD system 2026-12-09 07:06 PM
OR000054	2010-11-20	2000.00	TR000043	f	ADD system 2026-12-09 07:06 PM
OR000055	2010-11-20	219.00	TR000047	f	ADD system 2026-12-09 07:06 PM
OR000056	2010-12-01	1503.60	TR000044	f	ADD system 2026-12-09 07:06 PM
OR000057	2010-12-05	3000.00	TR000045	f	ADD system 2026-12-09 07:06 PM
OR000058	2010-12-10	3294.99	TR000046	f	ADD system 2026-12-09 07:06 PM
OR000059	2010-12-10	6249.50	TR000049	f	ADD system 2026-12-09 07:06 PM
OR000060	2010-12-10	499.99	TR000050	f	ADD system 2026-12-09 07:06 PM
OR000061	2010-12-20	1472.55	TR000045	f	ADD system 2026-12-09 07:06 PM
OR000062	2011-01-02	1500.00	TR000048	f	ADD system 2026-12-09 07:06 PM
OR000063	2011-01-05	5000.00	TR000051	f	ADD system 2026-12-09 07:06 PM
OR000064	2011-01-15	1516.26	TR000048	f	ADD system 2026-12-09 07:06 PM
OR000065	2011-01-15	5000.00	TR000051	f	ADD system 2026-12-09 07:06 PM
OR000066	2011-01-15	599.99	TR000063	f	ADD system 2026-12-09 07:06 PM
OR000067	2011-01-20	399.90	TR000068	f	ADD system 2026-12-09 07:06 PM
OR000068	2011-01-20	425.00	TR000069	f	ADD system 2026-12-09 07:06 PM
OR000069	2011-01-25	1237.47	TR000070	f	ADD system 2026-12-09 07:06 PM
OR000070	2011-01-25	287.00	TR000071	f	ADD system 2026-12-09 07:06 PM
OR000071	2011-01-25	499.99	TR000072	f	ADD system 2026-12-09 07:06 PM
OR000072	2011-01-30	10000.00	TR000053	f	ADD system 2026-12-09 07:06 PM
OR000073	2011-01-30	1371.02	TR000062	f	ADD system 2026-12-09 07:06 PM
OR000074	2011-01-30	5000.00	TR000066	f	ADD system 2026-12-09 07:06 PM
OR000075	2011-02-01	1000.00	TR000054	f	ADD system 2026-12-09 07:06 PM
OR000076	2011-02-01	3000.00	TR000058	f	ADD system 2026-12-09 07:06 PM
OR000077	2011-02-02	2369.44	TR000077	f	ADD system 2026-12-09 07:06 PM
OR000078	2011-02-05	5000.00	TR000052	f	ADD system 2026-12-09 07:06 PM
OR000079	2011-02-05	3000.00	TR000055	f	ADD system 2026-12-09 07:06 PM
OR000080	2011-02-05	1709.16	TR000056	f	ADD system 2026-12-09 07:06 PM
OR000081	2011-02-05	800.77	TR000057	f	ADD system 2026-12-09 07:06 PM
OR000082	2011-02-07	1500.00	TR000080	f	ADD system 2026-12-09 07:06 PM
OR000083	2011-02-10	5374.40	TR000052	f	ADD system 2026-12-09 07:06 PM
OR000084	2011-02-10	5654.20	TR000053	f	ADD system 2026-12-09 07:06 PM
OR000085	2011-02-10	2314.99	TR000054	f	ADD system 2026-12-09 07:06 PM
OR000086	2011-02-10	2015.00	TR000058	f	ADD system 2026-12-09 07:06 PM
OR000087	2011-02-10	2624.70	TR000059	f	ADD system 2026-12-09 07:06 PM
OR000088	2011-02-10	2043.81	TR000060	f	ADD system 2026-12-09 07:06 PM
OR000089	2011-02-10	1500.00	TR000061	f	ADD system 2026-12-09 07:06 PM
OR000090	2011-02-10	3343.98	TR000079	f	ADD system 2026-12-09 07:06 PM
OR000091	2011-02-15	1624.75	TR000061	f	ADD system 2026-12-09 07:06 PM
OR000092	2011-02-15	6451.80	TR000064	f	ADD system 2026-12-09 07:06 PM
OR000093	2011-02-15	1600.98	TR000065	f	ADD system 2026-12-09 07:06 PM
OR000094	2011-02-15	1874.94	TR000067	f	ADD system 2026-12-09 07:06 PM
OR000095	2011-02-15	4067.98	TR000082	f	ADD system 2026-12-09 07:06 PM
OR000096	2011-02-15	3000.00	TR000083	f	ADD system 2026-12-09 07:06 PM
OR000097	2011-02-17	6935.80	TR000066	f	ADD system 2026-12-09 07:06 PM
OR000098	2011-02-25	4217.74	TR000074	f	ADD system 2026-12-09 07:06 PM
OR000099	2011-02-25	10041.28	TR000075	f	ADD system 2026-12-09 07:06 PM
OR000100	2011-02-25	1184.72	TR000076	f	ADD system 2026-12-09 07:06 PM
OR000101	2011-02-25	7000.00	TR000078	f	ADD system 2026-12-09 07:06 PM
OR000102	2011-02-25	2054.16	TR000080	f	ADD system 2026-12-09 07:06 PM
OR000103	2011-02-25	7000.00	TR000088	f	ADD system 2026-12-09 07:06 PM
OR000104	2011-02-25	5000.00	TR000089	f	ADD system 2026-12-09 07:06 PM
OR000105	2011-02-26	3000.00	TR000081	f	ADD system 2026-12-09 07:06 PM
OR000106	2011-03-01	10000.00	TR000073	f	ADD system 2026-12-09 07:06 PM
OR000107	2011-03-01	4000.00	TR000087	f	ADD system 2026-12-09 07:06 PM
OR000108	2011-03-02	3046.32	TR000091	f	ADD system 2026-12-09 07:06 PM
OR000109	2011-03-02	1788.73	TR000094	f	ADD system 2026-12-09 07:06 PM
OR000110	2011-03-05	2150.84	TR000081	f	ADD system 2026-12-09 07:06 PM
OR000111	2011-03-05	3438.55	TR000083	f	ADD system 2026-12-09 07:06 PM
OR000112	2011-03-05	3000.00	TR000084	f	ADD system 2026-12-09 07:06 PM
OR000113	2011-03-05	2626.12	TR000085	f	ADD system 2026-12-09 07:06 PM
OR000114	2011-03-05	1587.88	TR000095	f	ADD system 2026-12-09 07:06 PM
OR000115	2011-03-05	858.40	TR000096	f	ADD system 2026-12-09 07:06 PM
OR000116	2011-03-10	7000.00	TR000088	f	ADD system 2026-12-09 07:06 PM
OR000117	2011-03-10	6847.20	TR000089	f	ADD system 2026-12-09 07:06 PM
OR000118	2011-03-11	13200.22	TR000073	f	ADD system 2026-12-09 07:06 PM
OR000119	2011-03-15	3000.00	TR000086	f	ADD system 2026-12-09 07:06 PM
OR000120	2011-03-15	3489.29	TR000098	f	ADD system 2026-12-09 07:06 PM
OR000121	2011-03-15	3000.00	TR000100	f	ADD system 2026-12-09 07:06 PM
OR000122	2011-03-20	2923.67	TR000088	f	ADD system 2026-12-09 07:06 PM
OR000123	2011-03-20	2000.00	TR000092	f	ADD system 2026-12-09 07:06 PM
OR000124	2011-03-20	4000.00	TR000093	f	ADD system 2026-12-09 07:06 PM
OR000125	2011-03-20	1500.00	TR000097	f	ADD system 2026-12-09 07:06 PM
OR000126	2011-03-20	4854.14	TR000099	f	ADD system 2026-12-09 07:06 PM
OR000127	2011-03-30	4519.52	TR000090	f	ADD system 2026-12-09 07:06 PM
OR000128	2011-03-30	3000.00	TR000100	f	ADD system 2026-12-09 07:06 PM
OR000129	2011-04-02	3410.45	TR000092	f	ADD system 2026-12-09 07:06 PM
OR000130	2011-04-02	2953.08	TR000093	f	ADD system 2026-12-09 07:06 PM
OR000131	2011-04-05	1787.00	TR000097	f	ADD system 2026-12-09 07:06 PM
OR000132	2011-04-05	5000.00	TR000102	f	ADD system 2026-12-09 07:06 PM
OR000133	2011-04-05	3000.00	TR000103	f	ADD system 2026-12-09 07:06 PM
OR000134	2011-04-05	2000.00	TR000106	f	ADD system 2026-12-09 07:06 PM
OR000135	2011-04-07	699.94	TR000108	f	ADD system 2026-12-09 07:06 PM
OR000136	2011-04-07	1184.72	TR000109	f	ADD system 2026-12-09 07:06 PM
OR000137	2011-04-07	850.00	TR000110	f	ADD system 2026-12-09 07:06 PM
OR000138	2011-04-07	2369.44	TR000111	f	ADD system 2026-12-09 07:06 PM
OR000139	2011-04-07	600.00	TR000112	f	ADD system 2026-12-09 07:06 PM
OR000140	2011-04-07	1184.72	TR000113	f	ADD system 2026-12-09 07:06 PM
OR000141	2011-04-07	367.49	TR000114	f	ADD system 2026-12-09 07:06 PM
OR000142	2011-04-07	1597.21	TR000115	f	ADD system 2026-12-09 07:06 PM
OR000143	2011-04-07	1609.72	TR000116	f	ADD system 2026-12-09 07:06 PM
OR000144	2011-04-07	499.99	TR000117	f	ADD system 2026-12-09 07:06 PM
OR000145	2011-04-07	1184.72	TR000118	f	ADD system 2026-12-09 07:06 PM
OR000146	2011-04-10	3000.00	TR000100	f	ADD system 2026-12-09 07:06 PM
OR000147	2011-04-10	4000.00	TR000103	f	ADD system 2026-12-09 07:06 PM
OR000148	2011-04-13	4839.91	TR000101	f	ADD system 2026-12-09 07:06 PM
OR000149	2011-04-20	2321.48	TR000102	f	ADD system 2026-12-09 07:06 PM
OR000150	2011-04-20	4689.05	TR000103	f	ADD system 2026-12-09 07:06 PM
OR000151	2011-04-20	5923.60	TR000105	f	ADD system 2026-12-09 07:06 PM
OR000152	2011-04-20	20000.00	TR000119	f	ADD system 2026-12-09 07:06 PM
OR000153	2011-04-20	30000.00	TR000120	f	ADD system 2026-12-09 07:06 PM
OR000154	2011-04-30	3000.00	TR000104	f	ADD system 2026-12-09 07:06 PM
OR000155	2011-04-30	2738.88	TR000106	f	ADD system 2026-12-09 07:06 PM
OR000156	2011-04-30	5923.60	TR000107	f	ADD system 2026-12-09 07:06 PM
OR000157	2011-04-30	20000.00	TR000123	f	ADD system 2026-12-09 07:06 PM
OR000158	2011-05-01	20000.00	TR000119	f	ADD system 2026-12-09 07:06 PM
OR000159	2011-05-05	30000.00	TR000120	f	ADD system 2026-12-09 07:06 PM
OR000160	2011-05-10	37494.40	TR000119	f	ADD system 2026-12-09 07:06 PM
OR000161	2011-05-15	17872.99	TR000124	f	ADD system 2026-12-09 07:06 PM
OR000162	2011-05-20	21898.90	TR000123	f	ADD system 2026-12-09 07:06 PM
OR000163	2011-05-30	43708.17	TR000120	f	ADD system 2026-12-09 07:06 PM
OR000164	2011-05-30	12804.30	TR000121	f	ADD system 2026-12-09 07:06 PM
OR000165	2011-05-30	27587.77	TR000122	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: pricehist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pricehist (effdate, prodcode, unitprice, is_deleted, stamp) FROM stdin;
2010-05-15	AK0001	12.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AK0002	8.37	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AK0003	99.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AM0001	36.45	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AM0002	69.26	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AM0003	20.43	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AM0004	88.14	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AM0005	49.27	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AP0001	299.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AP0002	304.48	f	ADD system 2026-12-09 07:06 PM
2010-05-15	AP0003	349.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	MD0001	119.68	f	ADD system 2026-12-09 07:06 PM
2010-05-15	MD0002	149.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	MD0003	239.96	f	ADD system 2026-12-09 07:06 PM
2010-05-15	MD0004	132.21	f	ADD system 2026-12-09 07:06 PM
2010-05-15	MD0005	825.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	MD0006	124.29	f	ADD system 2026-12-09 07:06 PM
2010-05-15	NB0001	300.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	NB0002	298.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	NB0003	199.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	NB0004	279.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PA0001	219.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PA0002	102.99	f	ADD system 2026-12-09 07:06 PM
2010-07-12	PC0001	454.54	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PC0001	499.99	f	ADD system 2026-12-09 07:06 PM
2010-07-12	PC0002	197.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PC0002	179.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PC0003	390.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PC0004	538.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PF0001	123.75	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PF0002	64.25	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PF0003	28.87	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PF0004	92.85	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PF0005	119.00	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PF0006	7.50	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PR0001	81.72	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PR0002	99.99	f	ADD system 2026-12-09 07:06 PM
2010-05-15	PR0003	123.00	f	ADD system 2026-12-09 07:06 PM
2010-08-01	MD0001	131.65	f	ADD system 2026-12-09 07:06 PM
2010-08-01	MD0002	164.99	f	ADD system 2026-12-09 07:06 PM
2010-08-01	MD0003	263.96	f	ADD system 2026-12-09 07:06 PM
2010-08-01	MD0004	145.43	f	ADD system 2026-12-09 07:06 PM
2010-08-01	MD0005	907.50	f	ADD system 2026-12-09 07:06 PM
2010-08-01	MD0006	136.72	f	ADD system 2026-12-09 07:06 PM
2010-08-16	PF0001	112.50	f	ADD system 2026-12-09 07:06 PM
2010-08-16	PF0002	58.41	f	ADD system 2026-12-09 07:06 PM
2010-08-16	PF0003	26.25	f	ADD system 2026-12-09 07:06 PM
2010-08-16	PF0004	84.41	f	ADD system 2026-12-09 07:06 PM
2010-08-16	PF0005	108.18	f	ADD system 2026-12-09 07:06 PM
2010-08-16	PF0006	6.82	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AD0001	58.00	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AM0001	38.27	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AM0002	72.72	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AM0003	21.45	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AM0004	92.55	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AM0005	51.73	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AP0001	314.99	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AP0002	319.70	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AP0003	367.49	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AD0002	69.99	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AD0003	54.44	f	ADD system 2026-12-09 07:06 PM
2010-08-16	AD0004	71.99	f	ADD system 2026-12-09 07:06 PM
2010-08-16	NH0001	21.99	f	ADD system 2026-12-09 07:06 PM
2010-08-16	NH0002	24.99	f	ADD system 2026-12-09 07:06 PM
2010-08-16	NH0003	171.69	f	ADD system 2026-12-09 07:06 PM
2010-12-01	NT0001	412.49	f	ADD system 2026-12-09 07:06 PM
2010-12-01	NT0002	324.99	f	ADD system 2026-12-09 07:06 PM
2010-12-01	NT0003	287.00	f	ADD system 2026-12-09 07:06 PM
2010-12-01	NT0004	219.89	f	ADD system 2026-12-09 07:06 PM
2010-12-01	NT0005	499.99	f	ADD system 2026-12-09 07:06 PM
2010-12-01	NT0006	57.99	f	ADD system 2026-12-09 07:06 PM
2010-12-01	PS0001	3200.00	f	ADD system 2026-12-09 07:06 PM
2010-12-01	PS0002	699.99	f	ADD system 2026-12-09 07:06 PM
2010-12-01	PS0003	599.99	f	ADD system 2026-12-09 07:06 PM
2010-12-01	MP0001	199.95	f	ADD system 2026-12-09 07:06 PM
2010-12-01	MP0002	126.72	f	ADD system 2026-12-09 07:06 PM
2010-12-01	MP0003	425.00	f	ADD system 2026-12-09 07:06 PM
2010-12-01	MP0004	302.00	f	ADD system 2026-12-09 07:06 PM
2011-02-01	NB0005	1184.72	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product (prodcode, description, unit, is_deleted, stamp) FROM stdin;
AD0001	Toshiba Canvio 1 TB	ea	f	ADD system 2026-12-09 07:06 PM
AD0002	WD Ultra 1TB 	ea	f	ADD system 2026-12-09 07:06 PM
AD0003	Seagate Bracuda 1TB 	ea	f	ADD system 2026-12-09 07:06 PM
AD0004	Transcend 1 TB 	ea	f	ADD system 2026-12-09 07:06 PM
AK0001	HP Pavilion DV6000	pc	f	ADD system 2026-12-09 07:06 PM
AK0002	Micro Innovations Kb	pc	f	ADD system 2026-12-09 07:06 PM
AK0003	Steel APEX GAMING KB	pc	f	ADD system 2026-12-09 07:06 PM
AM0001	MS Wireless Mouse	pc	f	ADD system 2026-12-09 07:06 PM
AM0002	LOGITECH 910-002696	pc	f	ADD system 2026-12-09 07:06 PM
AM0003	IMICRO KB-IM8911U	pc	f	ADD system 2026-12-09 07:06 PM
AM0004	STEEL Rival Mouse	pc	f	ADD system 2026-12-09 07:06 PM
AM0005	Logitech M500 USB	pc	f	ADD system 2026-12-09 07:06 PM
AP0001	HDMI Pocket Proj	pc	f	ADD system 2026-12-09 07:06 PM
AP0002	InFocus IN112 Proj	pc	f	ADD system 2026-12-09 07:06 PM
AP0003	ViewSonic Projector	pc	f	ADD system 2026-12-09 07:06 PM
MD0001	ASUS VS228H-P 22-In	ea	f	ADD system 2026-12-09 07:06 PM
MD0002	ViewSonic VA2446M	ea	f	ADD system 2026-12-09 07:06 PM
MD0003	Dell UltrShrp U2412M	ea	f	ADD system 2026-12-09 07:06 PM
MD0004	Acer S231HL BBID 23	ea	f	ADD system 2026-12-09 07:06 PM
MD0005	Apple Dsplay MC914	ea	f	ADD system 2026-12-09 07:06 PM
MD0006	Asus VE228H 21.5	ea	f	ADD system 2026-12-09 07:06 PM
MP0001	Apple iPhone 4 16GB 	ea	f	ADD system 2026-12-09 07:06 PM
MP0002	Apple iPhone 3G	ea	f	ADD system 2026-12-09 07:06 PM
MP0003	SAMSUNG GALAXY S4 	ea	f	ADD system 2026-12-09 07:06 PM
MP0004	SAMSUNG GALAXY S3	ea	f	ADD system 2026-12-09 07:06 PM
NB0001	Dell Inspiron Laptop	ea	f	ADD system 2026-12-09 07:06 PM
NB0002	ASUS Tformer Book	ea	f	ADD system 2026-12-09 07:06 PM
NB0003	Acer C720 Chrome	ea	f	ADD system 2026-12-09 07:06 PM
NB0004	HP Chromebook 11	ea	f	ADD system 2026-12-09 07:06 PM
NB0005	Apple Mac Pro Laptop	ea	f	ADD system 2026-12-09 07:06 PM
NH0001	NETGEAR ProSAFE 5-Port 	pc	f	ADD system 2026-12-09 07:06 PM
NH0002	TP-LINK  1000Mbps	pc	f	ADD system 2026-12-09 07:06 PM
NH0003	Cisco 24-P G Switch 	pc	f	ADD system 2026-12-09 07:06 PM
NT0001	Apple iPad Retna 16G	ea	f	ADD system 2026-12-09 07:06 PM
NT0002	Apple iPad 2 MC769LL	ea	f	ADD system 2026-12-09 07:06 PM
NT0003	Apple iPad Mini 	ea	f	ADD system 2026-12-09 07:06 PM
NT0004	Samsung Galaxy Tab3 	ea	f	ADD system 2026-12-09 07:06 PM
NT0005	Samsung Glaxy Tab32G	ea	f	ADD system 2026-12-09 07:06 PM
NT0006	DrgonTouch 7B 2Core 	ea	f	ADD system 2026-12-09 07:06 PM
PA0001	MS Ofc Business 2013	ea	f	ADD system 2026-12-09 07:06 PM
PA0002	Office Mac Home 2011	ea	f	ADD system 2026-12-09 07:06 PM
PC0001	CyberpowerPC Gamer	ea	f	ADD system 2026-12-09 07:06 PM
PC0002	Dell 745 Opti Desk	ea	f	ADD system 2026-12-09 07:06 PM
PC0003	Dell Inspiron Desk	ea	f	ADD system 2026-12-09 07:06 PM
PC0004	Dell Inspiron 660	ea	f	ADD system 2026-12-09 07:06 PM
PF0001	Win7 Pro SP1 64bit 	ea	f	ADD system 2026-12-09 07:06 PM
PF0002	Win7 Home Pre SP1 64	ea	f	ADD system 2026-12-09 07:06 PM
PF0003	Mac OS X ver 10.6.3	ea	f	ADD system 2026-12-09 07:06 PM
PF0004	Windows 8.1 64-Bit 	ea	f	ADD system 2026-12-09 07:06 PM
PF0005	Windows 8 Pro 	ea	f	ADD system 2026-12-09 07:06 PM
PF0006	RED HAT Prof Edition	ea	f	ADD system 2026-12-09 07:06 PM
PR0001	Epson Expression 	pc	f	ADD system 2026-12-09 07:06 PM
PR0002	Canon PIXMA MX922 	pc	f	ADD system 2026-12-09 07:06 PM
PR0003	HP Envy 4500 Wireles	pc	f	ADD system 2026-12-09 07:06 PM
PS0001	VirServ 12Core 128GB	pc	f	ADD system 2026-12-09 07:06 PM
PS0002	Ms WinServer 2012	pc	f	ADD system 2026-12-09 07:06 PM
PS0003	Cisco Virt Hardware	pc	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: rights; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rights (right_code, module, action) FROM stdin;
customers.view	Customers	View
customers.add	Customers	Add
customers.edit	Customers	Edit
customers.delete	Customers	Delete
products.view	Products	View
products.add	Products	Add
products.edit	Products	Edit
products.delete	Products	Delete
products.priceAdd	Products	Add Price
products.priceEdit	Products	Edit Price
products.priceDelete	Products	Delete Price
hr.view	Human Resources	View
hr.jobAdd	Human Resources	Add Job
hr.jobEdit	Human Resources	Edit Job
hr.jobDelete	Human Resources	Delete Job
hr.deptAdd	Human Resources	Add Department
hr.deptEdit	Human Resources	Edit Department
hr.deptDelete	Human Resources	Delete Department
hr.empAdd	Human Resources	Add Employee
hr.empEdit	Human Resources	Edit Employee
hr.empDelete	Human Resources	Delete Employee
hr.jhView	Human Resources	View Job History
hr.jhAdd	Human Resources	Add Job History
hr.jhEdit	Human Resources	Edit Job History
hr.jhDelete	Human Resources	Delete Job History
sales.view	Sales	View
sales.add	Sales	Add
sales.edit	Sales	Edit
sales.delete	Sales	Delete
sales.detailView	Sales	View Sale Details
sales.detailAdd	Sales	Add Sale Detail
sales.detailEdit	Sales	Edit Sale Detail
sales.detailDelete	Sales	Delete Sale Detail
reports.view	Reports	View
reports.topCustomers	Reports	Top Customers
reports.productMaster	Reports	Product Master List
reports.topProducts	Reports	Top Products
reports.activeEmployees	Reports	Active Employees
reports.allEmployees	Reports	All Employees
reports.empJobHistory	Reports	Employee Job History
reports.topSales	Reports	Top Sales
\.


--
-- Data for Name: sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sales (transno, salesdate, custno, empno, is_deleted, stamp) FROM stdin;
TR000001	2010-06-27	C0001	00005	f	ADD system 2026-12-09 07:06 PM
TR000002	2010-07-05	C0003	00005	f	ADD system 2026-12-09 07:06 PM
TR000003	2010-07-05	C0002	00015	f	ADD system 2026-12-09 07:06 PM
TR000004	2010-07-07	C0004	00017	f	ADD system 2026-12-09 07:06 PM
TR000005	2010-07-09	C0005	00019	f	ADD system 2026-12-09 07:06 PM
TR000006	2010-07-07	C0001	00005	f	ADD system 2026-12-09 07:06 PM
TR000007	2010-07-07	C0002	00015	f	ADD system 2026-12-09 07:06 PM
TR000008	2010-07-10	C0006	00021	f	ADD system 2026-12-09 07:06 PM
TR000009	2010-07-10	C0007	00021	f	ADD system 2026-12-09 07:06 PM
TR000010	2010-07-10	C0008	00021	f	ADD system 2026-12-09 07:06 PM
TR000011	2010-07-10	C0009	00005	f	ADD system 2026-12-09 07:06 PM
TR000012	2010-07-12	C0004	00017	f	ADD system 2026-12-09 07:06 PM
TR000013	2010-07-12	C0010	00025	f	ADD system 2026-12-09 07:06 PM
TR000014	2010-07-12	C0011	00021	f	ADD system 2026-12-09 07:06 PM
TR000015	2010-07-12	C0012	00025	f	ADD system 2026-12-09 07:06 PM
TR000016	2010-07-12	C0013	00027	f	ADD system 2026-12-09 07:06 PM
TR000017	2010-07-12	C0001	00005	f	ADD system 2026-12-09 07:06 PM
TR000018	2010-07-13	C0006	00021	f	ADD system 2026-12-09 07:06 PM
TR000019	2010-08-01	C0014	00019	f	ADD system 2026-12-09 07:06 PM
TR000020	2010-08-05	C0007	00021	f	ADD system 2026-12-09 07:06 PM
TR000021	2010-08-05	C0015	00027	f	ADD system 2026-12-09 07:06 PM
TR000022	2010-08-10	C0016	00021	f	ADD system 2026-12-09 07:06 PM
TR000023	2010-08-10	C0017	00027	f	ADD system 2026-12-09 07:06 PM
TR000024	2010-08-10	C0018	00027	f	ADD system 2026-12-09 07:06 PM
TR000025	2010-08-10	C0019	00025	f	ADD system 2026-12-09 07:06 PM
TR000026	2010-08-12	C0011	00021	f	ADD system 2026-12-09 07:06 PM
TR000027	2010-08-30	C0009	00005	f	ADD system 2026-12-09 07:06 PM
TR000028	2010-08-30	C0008	00021	f	ADD system 2026-12-09 07:06 PM
TR000029	2010-09-05	C0002	00015	f	ADD system 2026-12-09 07:06 PM
TR000030	2010-09-05	C0010	00025	f	ADD system 2026-12-09 07:06 PM
TR000031	2010-09-05	C0005	00019	f	ADD system 2026-12-09 07:06 PM
TR000032	2010-09-05	C0014	00019	f	ADD system 2026-12-09 07:06 PM
TR000033	2010-09-06	C0012	00025	f	ADD system 2026-12-09 07:06 PM
TR000034	2010-09-06	C0018	00027	f	ADD system 2026-12-09 07:06 PM
TR000035	2010-09-10	C0021	00027	f	ADD system 2026-12-09 07:06 PM
TR000036	2010-09-10	C0022	00019	f	ADD system 2026-12-09 07:06 PM
TR000037	2010-09-23	C0023	00021	f	ADD system 2026-12-09 07:06 PM
TR000038	2010-09-23	C0024	00005	f	ADD system 2026-12-09 07:06 PM
TR000039	2010-09-23	C0025	00015	f	ADD system 2026-12-09 07:06 PM
TR000040	2010-10-05	C0021	00019	f	ADD system 2026-12-09 07:06 PM
TR000041	2010-10-05	C0023	00025	f	ADD system 2026-12-09 07:06 PM
TR000042	2020-10-25	C0026	00005	f	ADD system 2026-12-09 07:06 PM
TR000043	2010-10-27	C0027	00019	f	ADD system 2026-12-09 07:06 PM
TR000044	2010-11-09	C0028	00027	f	ADD system 2026-12-09 07:06 PM
TR000045	2010-11-10	C0029	00027	f	ADD system 2026-12-09 07:06 PM
TR000046	2010-11-20	C0030	00019	f	ADD system 2026-12-09 07:06 PM
TR000047	2010-11-20	C0023	00025	f	ADD system 2026-12-09 07:06 PM
TR000048	2010-12-05	C0026	00005	f	ADD system 2026-12-09 07:06 PM
TR000049	2010-12-10	C0007	00021	f	ADD system 2026-12-09 07:06 PM
TR000050	2010-12-10	C0003	00005	f	ADD system 2026-12-09 07:06 PM
TR000051	2010-12-10	C0011	00021	f	ADD system 2026-12-09 07:06 PM
TR000052	2011-01-10	C0031	00051	f	ADD system 2026-12-09 07:06 PM
TR000053	2011-01-10	C0032	00051	f	ADD system 2026-12-09 07:06 PM
TR000054	2011-01-10	C0033	00051	f	ADD system 2026-12-09 07:06 PM
TR000055	2011-01-10	C0034	00053	f	ADD system 2026-12-09 07:06 PM
TR000056	2011-01-10	C0035	00055	f	ADD system 2026-12-09 07:06 PM
TR000057	2011-01-10	C0036	00055	f	ADD system 2026-12-09 07:06 PM
TR000058	2011-01-10	C0029	00027	f	ADD system 2026-12-09 07:06 PM
TR000059	2011-01-10	C0022	00019	f	ADD system 2026-12-09 07:06 PM
TR000060	2011-01-10	C0026	00005	f	ADD system 2026-12-09 07:06 PM
TR000061	2011-01-10	C0027	00027	f	ADD system 2026-12-09 07:06 PM
TR000062	2011-01-10	C0013	00027	f	ADD system 2026-12-09 07:06 PM
TR000063	2011-01-10	C0016	00021	f	ADD system 2026-12-09 07:06 PM
TR000064	2011-01-17	C0037	00057	f	ADD system 2026-12-09 07:06 PM
TR000065	2011-01-17	C0038	00059	f	ADD system 2026-12-09 07:06 PM
TR000066	2011-01-17	C0039	00061	f	ADD system 2026-12-09 07:06 PM
TR000067	2011-01-17	C0040	00063	f	ADD system 2026-12-09 07:06 PM
TR000068	2011-01-20	C0041	00059	f	ADD system 2026-12-09 07:06 PM
TR000069	2011-01-20	C0042	00059	f	ADD system 2026-12-09 07:06 PM
TR000070	2011-01-25	C0043	00059	f	ADD system 2026-12-09 07:06 PM
TR000071	2011-01-25	C0044	00059	f	ADD system 2026-12-09 07:06 PM
TR000072	2011-01-25	C0045	00059	f	ADD system 2026-12-09 07:06 PM
TR000073	2011-02-01	C0046	00021	f	ADD system 2026-12-09 07:06 PM
TR000074	2011-02-01	C0047	00005	f	ADD system 2026-12-09 07:06 PM
TR000075	2011-02-01	C0048	00017	f	ADD system 2026-12-09 07:06 PM
TR000076	2011-02-02	C0045	00059	f	ADD system 2026-12-09 07:06 PM
TR000077	2011-02-02	C0044	00059	f	ADD system 2026-12-09 07:06 PM
TR000078	2011-02-07	C0035	00055	f	ADD system 2026-12-09 07:06 PM
TR000079	2011-02-07	C0036	00055	f	ADD system 2026-12-09 07:06 PM
TR000080	2011-02-07	C0040	00063	f	ADD system 2026-12-09 07:06 PM
TR000081	2011-02-10	C0049	00025	f	ADD system 2026-12-09 07:06 PM
TR000082	2011-02-10	C0050	00027	f	ADD system 2026-12-09 07:06 PM
TR000083	2011-02-12	C0032	00051	f	ADD system 2026-12-09 07:06 PM
TR000084	2011-02-12	C0033	00051	f	ADD system 2026-12-09 07:06 PM
TR000085	2011-02-15	C0051	00019	f	ADD system 2026-12-09 07:06 PM
TR000086	2011-02-15	C0052	00019	f	ADD system 2026-12-09 07:06 PM
TR000087	2011-02-20	C0053	00025	f	ADD system 2026-12-09 07:06 PM
TR000088	2011-02-20	C0054	00005	f	ADD system 2026-12-09 07:06 PM
TR000089	2011-02-20	C0055	00021	f	ADD system 2026-12-09 07:06 PM
TR000090	2011-03-02	C0056	00051	f	ADD system 2026-12-09 07:06 PM
TR000091	2011-03-02	C0057	00053	f	ADD system 2026-12-09 07:06 PM
TR000092	2011-03-02	C0058	00053	f	ADD system 2026-12-09 07:06 PM
TR000093	2011-03-02	C0059	00055	f	ADD system 2026-12-09 07:06 PM
TR000094	2011-03-02	C0060	00051	f	ADD system 2026-12-09 07:06 PM
TR000095	2011-03-05	C0050	00027	f	ADD system 2026-12-09 07:06 PM
TR000096	2011-03-05	C0051	00019	f	ADD system 2026-12-09 07:06 PM
TR000097	2011-03-05	C0052	00019	f	ADD system 2026-12-09 07:06 PM
TR000098	2011-03-05	C0055	00021	f	ADD system 2026-12-09 07:06 PM
TR000099	2011-03-13	C0061	00057	f	ADD system 2026-12-09 07:06 PM
TR000100	2011-03-13	C0062	00057	f	ADD system 2026-12-09 07:06 PM
TR000101	2011-03-13	C0063	00059	f	ADD system 2026-12-09 07:06 PM
TR000102	2011-03-21	C0064	00063	f	ADD system 2026-12-09 07:06 PM
TR000103	2011-03-21	C0065	00057	f	ADD system 2026-12-09 07:06 PM
TR000104	2011-03-30	C0009	00005	f	ADD system 2026-12-09 07:06 PM
TR000105	2011-03-30	C0010	00025	f	ADD system 2026-12-09 07:06 PM
TR000106	2011-03-30	C0022	00019	f	ADD system 2026-12-09 07:06 PM
TR000107	2011-03-30	C0013	00027	f	ADD system 2026-12-09 07:06 PM
TR000108	2011-04-07	C0066	00025	f	ADD system 2026-12-09 07:06 PM
TR000109	2011-04-07	C0067	00025	f	ADD system 2026-12-09 07:06 PM
TR000110	2011-04-07	C0068	00025	f	ADD system 2026-12-09 07:06 PM
TR000111	2011-04-07	C0069	00025	f	ADD system 2026-12-09 07:06 PM
TR000112	2011-04-07	C0070	00025	f	ADD system 2026-12-09 07:06 PM
TR000113	2011-04-07	C0071	00059	f	ADD system 2026-12-09 07:06 PM
TR000114	2011-04-07	C0072	00059	f	ADD system 2026-12-09 07:06 PM
TR000115	2011-04-07	C0073	00059	f	ADD system 2026-12-09 07:06 PM
TR000116	2011-04-07	C0074	00059	f	ADD system 2026-12-09 07:06 PM
TR000117	2011-04-07	C0075	00059	f	ADD system 2026-12-09 07:06 PM
TR000118	2011-04-07	C0076	00059	f	ADD system 2026-12-09 07:06 PM
TR000119	2011-04-10	C0077	00063	f	ADD system 2026-12-09 07:06 PM
TR000120	2011-04-10	C0078	00055	f	ADD system 2026-12-09 07:06 PM
TR000121	2011-04-12	C0079	00051	f	ADD system 2026-12-09 07:06 PM
TR000122	2011-04-12	C0080	00025	f	ADD system 2026-12-09 07:06 PM
TR000123	2011-04-12	C0081	00019	f	ADD system 2026-12-09 07:06 PM
TR000124	2011-04-15	C0082	00017	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: salesdetail; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salesdetail (transno, prodcode, quantity, is_deleted, stamp) FROM stdin;
TR000001	AK0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000001	AM0003	10.00	f	ADD system 2026-12-09 07:06 PM
TR000001	MD0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000001	PC0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000002	NB0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000002	PR0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000003	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000004	AK0003	6.00	f	ADD system 2026-12-09 07:06 PM
TR000004	AM0004	6.00	f	ADD system 2026-12-09 07:06 PM
TR000004	MD0004	6.00	f	ADD system 2026-12-09 07:06 PM
TR000004	NB0002	4.00	f	ADD system 2026-12-09 07:06 PM
TR000004	PC0003	6.00	f	ADD system 2026-12-09 07:06 PM
TR000004	PR0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000005	AK0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000005	MD0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000006	NB0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000006	PF0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000007	PF0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000008	AP0002	3.00	f	ADD system 2026-12-09 07:06 PM
TR000008	MD0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000008	NB0004	1.00	f	ADD system 2026-12-09 07:06 PM
TR000009	AM0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000009	MD0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000010	AP0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000010	PA0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000011	AK0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000011	AM0004	3.00	f	ADD system 2026-12-09 07:06 PM
TR000011	MD0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000011	PC0004	3.00	f	ADD system 2026-12-09 07:06 PM
TR000011	PR0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000012	NB0003	7.00	f	ADD system 2026-12-09 07:06 PM
TR000013	AM0005	2.00	f	ADD system 2026-12-09 07:06 PM
TR000013	AP0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000014	PF0004	10.00	f	ADD system 2026-12-09 07:06 PM
TR000015	AK0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000015	AM0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000015	MD0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000015	PC0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000016	AP0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000016	NB0002	7.00	f	ADD system 2026-12-09 07:06 PM
TR000016	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000016	PR0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000017	PA0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000017	PA0002	4.00	f	ADD system 2026-12-09 07:06 PM
TR000018	MD0001	9.00	f	ADD system 2026-12-09 07:06 PM
TR000018	PC0004	9.00	f	ADD system 2026-12-09 07:06 PM
TR000019	AP0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000020	MD0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000021	AM0002	3.00	f	ADD system 2026-12-09 07:06 PM
TR000021	NB0002	3.00	f	ADD system 2026-12-09 07:06 PM
TR000022	MD0006	5.00	f	ADD system 2026-12-09 07:06 PM
TR000022	PA0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000022	PC0002	5.00	f	ADD system 2026-12-09 07:06 PM
TR000023	NB0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000024	PA0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000025	AP0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000026	AM0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000026	MD0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000026	PC0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000027	NB0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000027	PF0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000028	AM0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000028	PF0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000029	PF0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000030	AM0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000030	PA0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000030	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000030	PR0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000031	AM0003	20.00	f	ADD system 2026-12-09 07:06 PM
TR000032	NB0004	3.00	f	ADD system 2026-12-09 07:06 PM
TR000032	PA0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000033	NB0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000034	MD0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000034	PC0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000035	NH0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000035	PC0004	10.00	f	ADD system 2026-12-09 07:06 PM
TR000035	PR0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000036	MD0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000037	AM0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000037	PC0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000038	AD0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000038	AK0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000038	PA0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000038	PC0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000039	NB0004	10.00	f	ADD system 2026-12-09 07:06 PM
TR000039	NH0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000039	PF0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000039	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000040	NB0002	15.00	f	ADD system 2026-12-09 07:06 PM
TR000041	NB0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000041	PR0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000042	AM0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000042	AP0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000043	AD0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000043	NB0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000043	NH0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000043	PA0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000043	PF0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000044	AD0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000044	PC0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000045	AM0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000045	MD0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000045	PC0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000046	AP0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000046	NB0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000047	PA0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000048	AM0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000048	MD0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000048	PC0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000048	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000048	PR0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000049	MP0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000049	MP0003	10.00	f	ADD system 2026-12-09 07:06 PM
TR000050	NT0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000051	MP0001	15.00	f	ADD system 2026-12-09 07:06 PM
TR000051	MP0004	15.00	f	ADD system 2026-12-09 07:06 PM
TR000051	NT0001	15.00	f	ADD system 2026-12-09 07:06 PM
TR000052	MP0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000052	MP0003	10.00	f	ADD system 2026-12-09 07:06 PM
TR000052	NT0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000053	AK0002	20.00	f	ADD system 2026-12-09 07:06 PM
TR000053	AM0002	20.00	f	ADD system 2026-12-09 07:06 PM
TR000053	AP0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000053	MD0001	20.00	f	ADD system 2026-12-09 07:06 PM
TR000053	PC0004	20.00	f	ADD system 2026-12-09 07:06 PM
TR000054	AP0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000054	NB0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000055	AD0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000055	NH0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000055	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000055	PR0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000055	PS0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000056	NB0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000056	PA0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000056	PF0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000057	AD0004	2.00	f	ADD system 2026-12-09 07:06 PM
TR000057	NH0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000057	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000057	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000058	MD0005	2.00	f	ADD system 2026-12-09 07:06 PM
TR000058	PS0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000059	MP0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000059	NT0002	5.00	f	ADD system 2026-12-09 07:06 PM
TR000060	AD0004	2.00	f	ADD system 2026-12-09 07:06 PM
TR000060	MP0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000060	PS0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000060	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000061	MP0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000061	MP0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000062	AD0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000062	NH0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000062	NT0006	2.00	f	ADD system 2026-12-09 07:06 PM
TR000062	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000063	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000064	MD0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000064	PC0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000064	PF0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000064	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000064	PS0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000065	NB0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000065	PA0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000066	AM0002	15.00	f	ADD system 2026-12-09 07:06 PM
TR000066	MP0003	15.00	f	ADD system 2026-12-09 07:06 PM
TR000066	NB0002	15.00	f	ADD system 2026-12-09 07:06 PM
TR000067	NH0002	3.00	f	ADD system 2026-12-09 07:06 PM
TR000067	PS0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000068	MP0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000069	MP0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000070	NT0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000071	NT0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000072	NT0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000073	AP0002	5.00	f	ADD system 2026-12-09 07:06 PM
TR000073	PC0004	40.00	f	ADD system 2026-12-09 07:06 PM
TR000073	PR0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000074	AM0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000074	PC0002	20.00	f	ADD system 2026-12-09 07:06 PM
TR000074	PF0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000075	AM0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000075	AP0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000075	NB0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000075	NB0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000076	NB0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000077	NB0005	2.00	f	ADD system 2026-12-09 07:06 PM
TR000078	NB0005	10.00	f	ADD system 2026-12-09 07:06 PM
TR000079	AD0004	2.00	f	ADD system 2026-12-09 07:06 PM
TR000079	PS0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000080	NB0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000081	NB0005	4.00	f	ADD system 2026-12-09 07:06 PM
TR000081	PA0002	4.00	f	ADD system 2026-12-09 07:06 PM
TR000082	PC0002	20.00	f	ADD system 2026-12-09 07:06 PM
TR000082	PF0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000083	NB0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000083	PA0002	5.00	f	ADD system 2026-12-09 07:06 PM
TR000084	AM0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000084	NB0005	4.00	f	ADD system 2026-12-09 07:06 PM
TR000084	NH0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000084	PS0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000085	AP0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000085	PC0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000085	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000086	AD0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000086	MD0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000086	PC0003	10.00	f	ADD system 2026-12-09 07:06 PM
TR000087	AM0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000087	PC0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000087	PC0004	7.00	f	ADD system 2026-12-09 07:06 PM
TR000087	PF0004	2.00	f	ADD system 2026-12-09 07:06 PM
TR000088	NH0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000088	PR0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000088	PS0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000089	NB0005	10.00	f	ADD system 2026-12-09 07:06 PM
TR000090	NB0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000090	NH0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000090	NH0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000090	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000091	AD0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000091	NT0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000091	NT0005	2.00	f	ADD system 2026-12-09 07:06 PM
TR000091	PS0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000092	AD0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000092	AM0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000092	NB0004	2.00	f	ADD system 2026-12-09 07:06 PM
TR000092	PC0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000092	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000093	MD0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000093	NH0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000093	PC0002	20.00	f	ADD system 2026-12-09 07:06 PM
TR000094	PC0002	9.00	f	ADD system 2026-12-09 07:06 PM
TR000094	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000095	MD0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000095	NB0003	4.00	f	ADD system 2026-12-09 07:06 PM
TR000096	AP0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000096	PA0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000097	NB0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000097	PC0004	5.00	f	ADD system 2026-12-09 07:06 PM
TR000098	NB0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000098	NT0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000098	PC0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000098	PF0004	1.00	f	ADD system 2026-12-09 07:06 PM
TR000099	NB0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000099	PS0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000099	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000100	NB0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000100	NT0002	3.00	f	ADD system 2026-12-09 07:06 PM
TR000100	NT0004	3.00	f	ADD system 2026-12-09 07:06 PM
TR000100	PA0002	5.00	f	ADD system 2026-12-09 07:06 PM
TR000100	PC0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000101	AD0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000101	NH0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000101	PC0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000101	PF0006	1.00	f	ADD system 2026-12-09 07:06 PM
TR000102	MD0001	10.00	f	ADD system 2026-12-09 07:06 PM
TR000102	NH0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000102	PC0004	10.00	f	ADD system 2026-12-09 07:06 PM
TR000102	PS0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000103	AK0001	15.00	f	ADD system 2026-12-09 07:06 PM
TR000103	AM0004	15.00	f	ADD system 2026-12-09 07:06 PM
TR000103	MD0006	15.00	f	ADD system 2026-12-09 07:06 PM
TR000103	PC0004	15.00	f	ADD system 2026-12-09 07:06 PM
TR000104	MP0002	2.00	f	ADD system 2026-12-09 07:06 PM
TR000104	MP0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000104	NB0005	2.00	f	ADD system 2026-12-09 07:06 PM
TR000105	NB0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000106	NB0005	4.00	f	ADD system 2026-12-09 07:06 PM
TR000107	NB0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000108	MP0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000108	NT0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000109	NB0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000110	MP0003	2.00	f	ADD system 2026-12-09 07:06 PM
TR000111	NB0005	2.00	f	ADD system 2026-12-09 07:06 PM
TR000112	NB0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000113	NB0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000114	AP0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000115	NB0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000115	NT0001	1.00	f	ADD system 2026-12-09 07:06 PM
TR000116	MP0003	1.00	f	ADD system 2026-12-09 07:06 PM
TR000116	NB0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000117	NT0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000118	NB0005	1.00	f	ADD system 2026-12-09 07:06 PM
TR000119	NB0005	20.00	f	ADD system 2026-12-09 07:06 PM
TR000119	PC0004	100.00	f	ADD system 2026-12-09 07:06 PM
TR000120	AD0003	10.00	f	ADD system 2026-12-09 07:06 PM
TR000120	NH0003	20.00	f	ADD system 2026-12-09 07:06 PM
TR000120	PC0004	150.00	f	ADD system 2026-12-09 07:06 PM
TR000120	PR0003	10.00	f	ADD system 2026-12-09 07:06 PM
TR000120	PS0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000120	PS0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000121	NB0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000121	NH0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000121	NT0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000121	PC0002	20.00	f	ADD system 2026-12-09 07:06 PM
TR000122	AP0002	1.00	f	ADD system 2026-12-09 07:06 PM
TR000122	NB0005	10.00	f	ADD system 2026-12-09 07:06 PM
TR000122	NH0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000122	PC0003	30.00	f	ADD system 2026-12-09 07:06 PM
TR000122	PF0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000122	PR0002	5.00	f	ADD system 2026-12-09 07:06 PM
TR000122	PS0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000123	AD0001	5.00	f	ADD system 2026-12-09 07:06 PM
TR000123	NH0003	3.00	f	ADD system 2026-12-09 07:06 PM
TR000123	NT0001	3.00	f	ADD system 2026-12-09 07:06 PM
TR000123	PC0004	60.00	f	ADD system 2026-12-09 07:06 PM
TR000123	PF0005	5.00	f	ADD system 2026-12-09 07:06 PM
TR000123	PF0006	3.00	f	ADD system 2026-12-09 07:06 PM
TR000123	PR0003	5.00	f	ADD system 2026-12-09 07:06 PM
TR000123	PS0001	2.00	f	ADD system 2026-12-09 07:06 PM
TR000124	AM0002	10.00	f	ADD system 2026-12-09 07:06 PM
TR000124	MD0006	5.00	f	ADD system 2026-12-09 07:06 PM
TR000124	NB0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000124	PC0002	15.00	f	ADD system 2026-12-09 07:06 PM
TR000124	PF0005	3.00	f	ADD system 2026-12-09 07:06 PM
TR000124	PF0006	2.00	f	ADD system 2026-12-09 07:06 PM
TR000124	PS0001	3.00	f	ADD system 2026-12-09 07:06 PM
\.


--
-- Data for Name: userrights; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.userrights (user_id, right_code, is_allowed) FROM stdin;
2	customers.view	t
2	customers.add	t
2	customers.edit	t
2	customers.delete	t
2	products.view	t
2	products.add	t
2	products.edit	t
2	products.delete	t
2	products.priceAdd	t
2	products.priceEdit	t
2	products.priceDelete	t
2	hr.view	t
2	hr.jobAdd	t
2	hr.jobEdit	t
2	hr.jobDelete	t
2	hr.deptAdd	t
2	hr.deptEdit	t
2	hr.deptDelete	t
2	hr.empAdd	t
2	hr.empEdit	t
2	hr.empDelete	t
2	hr.jhView	t
2	hr.jhAdd	t
2	hr.jhEdit	t
2	hr.jhDelete	t
2	sales.view	t
2	sales.add	t
2	sales.edit	t
2	sales.delete	t
2	sales.detailView	t
2	sales.detailAdd	t
2	sales.detailEdit	t
2	sales.detailDelete	t
2	reports.view	t
2	reports.topCustomers	t
2	reports.productMaster	t
2	reports.topProducts	t
2	reports.activeEmployees	t
2	reports.allEmployees	t
2	reports.empJobHistory	t
2	reports.topSales	t
3	customers.view	t
3	customers.add	t
3	customers.edit	t
3	customers.delete	f
3	products.view	t
3	products.add	t
3	products.edit	t
3	products.delete	f
3	products.priceAdd	f
3	products.priceEdit	f
3	products.priceDelete	f
3	hr.view	f
3	hr.jobAdd	f
3	hr.jobEdit	f
3	hr.jobDelete	f
3	hr.deptAdd	f
3	hr.deptEdit	f
3	hr.deptDelete	f
3	hr.empAdd	f
3	hr.empEdit	f
3	hr.empDelete	f
3	hr.jhView	f
3	hr.jhAdd	f
3	hr.jhEdit	f
3	hr.jhDelete	f
3	sales.view	t
3	sales.add	f
3	sales.edit	f
3	sales.delete	f
3	sales.detailView	t
3	sales.detailAdd	f
3	sales.detailEdit	f
3	sales.detailDelete	f
3	reports.view	t
3	reports.topCustomers	f
3	reports.productMaster	t
3	reports.topProducts	f
3	reports.activeEmployees	f
3	reports.allEmployees	f
3	reports.empJobHistory	f
3	reports.topSales	t
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, password_hash, full_name, role, status, created_at, is_deleted) FROM stdin;
1	superadmin	$2b$10$A6g7VpOWONT/ZnIKfV23c.8BIIRH4j3lGDbczqDRWplfhRazb0YTW	System Superadmin	Superadmin	active	2026-12-09 19:10:50.108406	f
2	maria@hope.com	$2b$10$NqOUt2c4VShoXr3eFOV5qO5q7Bqct656Vy2MegmlleGQ1UdUaTOpW	Maria Clara	User	active	2026-12-09 20:40:27.404213	f
3	romeofelipe.fetalvo@neu.edu.ph	$2b$10$Votz/U6LoonHgtLZ0kCDGOjLLM7W.Q1.3BUhb6.VZApCREbRJHRJC	Fetalvo, Romeo Felipe M.	Superadmin	active	2026-12-10 20:50:13.71922	f
\.


--
-- Name: audit_log_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_log_audit_id_seq', 2, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 3, true);


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (audit_id);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (custno);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (deptcode);


--
-- Name: employee employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT employee_pkey PRIMARY KEY (empno);


--
-- Name: job job_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job
    ADD CONSTRAINT job_pkey PRIMARY KEY (jobcode);


--
-- Name: jobhistory jobhistory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobhistory
    ADD CONSTRAINT jobhistory_pkey PRIMARY KEY (empno, jobcode, effdate);


--
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (orno);


--
-- Name: pricehist pricehist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pricehist
    ADD CONSTRAINT pricehist_pkey PRIMARY KEY (effdate, prodcode);


--
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (prodcode);


--
-- Name: rights rights_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rights
    ADD CONSTRAINT rights_pkey PRIMARY KEY (right_code);


--
-- Name: sales sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_pkey PRIMARY KEY (transno);


--
-- Name: salesdetail salesdetail_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salesdetail
    ADD CONSTRAINT salesdetail_pkey PRIMARY KEY (transno, prodcode);


--
-- Name: userrights userrights_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.userrights
    ADD CONSTRAINT userrights_pkey PRIMARY KEY (user_id, right_code);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: audit_log audit_log_protect_row; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER audit_log_protect_row BEFORE DELETE OR UPDATE ON public.audit_log FOR EACH ROW EXECUTE FUNCTION public.trg_protect_audit_log();


--
-- Name: audit_log audit_log_protect_truncate; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER audit_log_protect_truncate BEFORE TRUNCATE ON public.audit_log FOR EACH STATEMENT EXECUTE FUNCTION public.trg_protect_audit_log();


--
-- Name: customer customer_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER customer_aiu_audit AFTER INSERT OR UPDATE ON public.customer FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('custno');


--
-- Name: customer customer_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER customer_bd_block BEFORE DELETE ON public.customer FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: customer customer_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER customer_biu_stamp BEFORE INSERT OR UPDATE ON public.customer FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: customer customer_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER customer_bt_block BEFORE TRUNCATE ON public.customer FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: customer customer_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER customer_bu_check BEFORE UPDATE ON public.customer FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: department department_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER department_aiu_audit AFTER INSERT OR UPDATE ON public.department FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('deptcode');


--
-- Name: department department_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER department_bd_block BEFORE DELETE ON public.department FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: department department_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER department_biu_stamp BEFORE INSERT OR UPDATE ON public.department FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: department department_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER department_bt_block BEFORE TRUNCATE ON public.department FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: department department_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER department_bu_check BEFORE UPDATE ON public.department FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: employee employee_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER employee_aiu_audit AFTER INSERT OR UPDATE ON public.employee FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('empno');


--
-- Name: employee employee_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER employee_bd_block BEFORE DELETE ON public.employee FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: employee employee_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER employee_biu_stamp BEFORE INSERT OR UPDATE ON public.employee FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: employee employee_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER employee_bt_block BEFORE TRUNCATE ON public.employee FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: employee employee_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER employee_bu_check BEFORE UPDATE ON public.employee FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: job job_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER job_aiu_audit AFTER INSERT OR UPDATE ON public.job FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('jobcode');


--
-- Name: job job_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER job_bd_block BEFORE DELETE ON public.job FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: job job_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER job_biu_stamp BEFORE INSERT OR UPDATE ON public.job FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: job job_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER job_bt_block BEFORE TRUNCATE ON public.job FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: job job_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER job_bu_check BEFORE UPDATE ON public.job FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: jobhistory jobhistory_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER jobhistory_aiu_audit AFTER INSERT OR UPDATE ON public.jobhistory FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('empno', 'jobcode', 'effdate');


--
-- Name: jobhistory jobhistory_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER jobhistory_bd_block BEFORE DELETE ON public.jobhistory FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: jobhistory jobhistory_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER jobhistory_biu_stamp BEFORE INSERT OR UPDATE ON public.jobhistory FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: jobhistory jobhistory_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER jobhistory_bt_block BEFORE TRUNCATE ON public.jobhistory FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: jobhistory jobhistory_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER jobhistory_bu_check BEFORE UPDATE ON public.jobhistory FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: payment payment_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER payment_aiu_audit AFTER INSERT OR UPDATE ON public.payment FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('orno');


--
-- Name: payment payment_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER payment_bd_block BEFORE DELETE ON public.payment FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: payment payment_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER payment_biu_stamp BEFORE INSERT OR UPDATE ON public.payment FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: payment payment_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER payment_bt_block BEFORE TRUNCATE ON public.payment FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: payment payment_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER payment_bu_check BEFORE UPDATE ON public.payment FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: pricehist pricehist_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER pricehist_aiu_audit AFTER INSERT OR UPDATE ON public.pricehist FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('effdate', 'prodcode');


--
-- Name: pricehist pricehist_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER pricehist_bd_block BEFORE DELETE ON public.pricehist FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: pricehist pricehist_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER pricehist_biu_stamp BEFORE INSERT OR UPDATE ON public.pricehist FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: pricehist pricehist_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER pricehist_bt_block BEFORE TRUNCATE ON public.pricehist FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: pricehist pricehist_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER pricehist_bu_check BEFORE UPDATE ON public.pricehist FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: product product_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_aiu_audit AFTER INSERT OR UPDATE ON public.product FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('prodcode');


--
-- Name: product product_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_bd_block BEFORE DELETE ON public.product FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: product product_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_biu_stamp BEFORE INSERT OR UPDATE ON public.product FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: product product_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_bt_block BEFORE TRUNCATE ON public.product FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: product product_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_bu_check BEFORE UPDATE ON public.product FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: sales sales_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sales_aiu_audit AFTER INSERT OR UPDATE ON public.sales FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('transno');


--
-- Name: sales sales_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sales_bd_block BEFORE DELETE ON public.sales FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: sales sales_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sales_biu_stamp BEFORE INSERT OR UPDATE ON public.sales FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: sales sales_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sales_bt_block BEFORE TRUNCATE ON public.sales FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: sales sales_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sales_bu_check BEFORE UPDATE ON public.sales FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: salesdetail salesdetail_aiu_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER salesdetail_aiu_audit AFTER INSERT OR UPDATE ON public.salesdetail FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('transno', 'prodcode');


--
-- Name: salesdetail salesdetail_bd_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER salesdetail_bd_block BEFORE DELETE ON public.salesdetail FOR EACH ROW EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: salesdetail salesdetail_biu_stamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER salesdetail_biu_stamp BEFORE INSERT OR UPDATE ON public.salesdetail FOR EACH ROW EXECUTE FUNCTION public.trg_set_stamp();


--
-- Name: salesdetail salesdetail_bt_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER salesdetail_bt_block BEFORE TRUNCATE ON public.salesdetail FOR EACH STATEMENT EXECUTE FUNCTION public.trg_block_hard_delete();


--
-- Name: salesdetail salesdetail_bu_check; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER salesdetail_bu_check BEFORE UPDATE ON public.salesdetail FOR EACH ROW EXECUTE FUNCTION public.trg_check_children();


--
-- Name: users trg_users_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_users_audit AFTER INSERT OR UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.trg_audit_log('user_id');


--
-- Name: jobhistory jobhistory_deptcode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobhistory
    ADD CONSTRAINT jobhistory_deptcode_fkey FOREIGN KEY (deptcode) REFERENCES public.department(deptcode);


--
-- Name: jobhistory jobhistory_empno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobhistory
    ADD CONSTRAINT jobhistory_empno_fkey FOREIGN KEY (empno) REFERENCES public.employee(empno);


--
-- Name: jobhistory jobhistory_jobcode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobhistory
    ADD CONSTRAINT jobhistory_jobcode_fkey FOREIGN KEY (jobcode) REFERENCES public.job(jobcode);


--
-- Name: payment payment_transno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_transno_fkey FOREIGN KEY (transno) REFERENCES public.sales(transno);


--
-- Name: pricehist pricehist_prodcode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pricehist
    ADD CONSTRAINT pricehist_prodcode_fkey FOREIGN KEY (prodcode) REFERENCES public.product(prodcode);


--
-- Name: sales sales_custno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_custno_fkey FOREIGN KEY (custno) REFERENCES public.customer(custno);


--
-- Name: sales sales_empno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_empno_fkey FOREIGN KEY (empno) REFERENCES public.employee(empno);


--
-- Name: salesdetail salesdetail_prodcode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salesdetail
    ADD CONSTRAINT salesdetail_prodcode_fkey FOREIGN KEY (prodcode) REFERENCES public.product(prodcode);


--
-- Name: salesdetail salesdetail_transno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salesdetail
    ADD CONSTRAINT salesdetail_transno_fkey FOREIGN KEY (transno) REFERENCES public.sales(transno);


--
-- Name: userrights userrights_right_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.userrights
    ADD CONSTRAINT userrights_right_code_fkey FOREIGN KEY (right_code) REFERENCES public.rights(right_code) ON DELETE CASCADE;


--
-- Name: userrights userrights_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.userrights
    ADD CONSTRAINT userrights_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Mdx2f1vc1Vrd1D6kwfbz6fXf8t3MI9rgSD6WjgiqdkUWpX6yIDZ69G1YvYRJKL4

