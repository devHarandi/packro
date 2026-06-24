--
-- PostgreSQL database dump
--

-- Dumped from database version 10.23
-- Dumped by pg_dump version 10.23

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

--
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


SET default_tablespace = '';

SET default_with_oids = false;

--
-- Name: accounts_address; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_address (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    address text NOT NULL,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    is_default boolean NOT NULL,
    created_at timestamp with time zone NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.accounts_address OWNER TO packsroi_db;

--
-- Name: accounts_address_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_address_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_address_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_address_id_seq OWNED BY public.accounts_address.id;


--
-- Name: accounts_customuser; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_customuser (
    id bigint NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    mobile character varying(15) NOT NULL,
    is_active boolean NOT NULL,
    is_staff boolean NOT NULL,
    is_superuser boolean NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.accounts_customuser OWNER TO packsroi_db;

--
-- Name: accounts_customuser_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_customuser_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_customuser_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_customuser_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_customuser_id_seq OWNED BY public.accounts_customuser.id;


--
-- Name: accounts_profile; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_profile (
    id bigint NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    mobile character varying(15) NOT NULL,
    verified_phone boolean NOT NULL,
    created_at timestamp with time zone NOT NULL,
    last_login timestamp with time zone,
    user_id bigint NOT NULL
);


ALTER TABLE public.accounts_profile OWNER TO packsroi_db;

--
-- Name: accounts_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_profile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_profile_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_profile_id_seq OWNED BY public.accounts_profile.id;


--
-- Name: accounts_profile_roles; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_profile_roles (
    id bigint NOT NULL,
    profile_id bigint NOT NULL,
    role_id bigint NOT NULL
);


ALTER TABLE public.accounts_profile_roles OWNER TO packsroi_db;

--
-- Name: accounts_profile_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_profile_roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_profile_roles_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_profile_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_profile_roles_id_seq OWNED BY public.accounts_profile_roles.id;


--
-- Name: accounts_role; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_role (
    id bigint NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.accounts_role OWNER TO packsroi_db;

--
-- Name: accounts_role_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_role_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_role_id_seq OWNED BY public.accounts_role.id;


--
-- Name: accounts_transaction; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_transaction (
    id bigint NOT NULL,
    amount numeric(15,2) NOT NULL,
    transaction_type character varying(20) NOT NULL,
    description text,
    created_at timestamp with time zone NOT NULL,
    wallet_balance_id bigint NOT NULL
);


ALTER TABLE public.accounts_transaction OWNER TO packsroi_db;

--
-- Name: accounts_transaction_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_transaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_transaction_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_transaction_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_transaction_id_seq OWNED BY public.accounts_transaction.id;


--
-- Name: accounts_verificationcode; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_verificationcode (
    id bigint NOT NULL,
    code character varying(6) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.accounts_verificationcode OWNER TO packsroi_db;

--
-- Name: accounts_verificationcode_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_verificationcode_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_verificationcode_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_verificationcode_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_verificationcode_id_seq OWNED BY public.accounts_verificationcode.id;


--
-- Name: accounts_walletbalance; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.accounts_walletbalance (
    id bigint NOT NULL,
    balance numeric(15,2) NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    role_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.accounts_walletbalance OWNER TO packsroi_db;

--
-- Name: accounts_walletbalance_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.accounts_walletbalance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accounts_walletbalance_id_seq OWNER TO packsroi_db;

--
-- Name: accounts_walletbalance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.accounts_walletbalance_id_seq OWNED BY public.accounts_walletbalance.id;


--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.auth_group OWNER TO packsroi_db;

--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.auth_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_id_seq OWNER TO packsroi_db;

--
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.auth_group_id_seq OWNED BY public.auth_group.id;


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_group_permissions OWNER TO packsroi_db;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_permissions_id_seq OWNER TO packsroi_db;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.auth_group_permissions_id_seq OWNED BY public.auth_group_permissions.id;


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


ALTER TABLE public.auth_permission OWNER TO packsroi_db;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.auth_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_permission_id_seq OWNER TO packsroi_db;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.auth_permission_id_seq OWNED BY public.auth_permission.id;


--
-- Name: carriers_carriertype; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.carriers_carriertype (
    id bigint NOT NULL,
    title character varying(100) NOT NULL,
    description text,
    is_active boolean NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.carriers_carriertype OWNER TO packsroi_db;

--
-- Name: carriers_carriertype_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.carriers_carriertype_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.carriers_carriertype_id_seq OWNER TO packsroi_db;

--
-- Name: carriers_carriertype_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.carriers_carriertype_id_seq OWNED BY public.carriers_carriertype.id;


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id bigint NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


ALTER TABLE public.django_admin_log OWNER TO packsroi_db;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.django_admin_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_admin_log_id_seq OWNER TO packsroi_db;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.django_admin_log_id_seq OWNED BY public.django_admin_log.id;


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


ALTER TABLE public.django_content_type OWNER TO packsroi_db;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.django_content_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_content_type_id_seq OWNER TO packsroi_db;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.django_content_type_id_seq OWNED BY public.django_content_type.id;


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


ALTER TABLE public.django_migrations OWNER TO packsroi_db;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_migrations_id_seq OWNER TO packsroi_db;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.django_migrations_id_seq OWNED BY public.django_migrations.id;


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


ALTER TABLE public.django_session OWNER TO packsroi_db;

--
-- Name: orders_order; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.orders_order (
    id bigint NOT NULL,
    is_same_day_delivery boolean NOT NULL,
    status character varying(50) NOT NULL,
    payment_status character varying(50) NOT NULL,
    description text,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    address_id bigint,
    carrier_id bigint,
    carrier_type_id bigint,
    user_id bigint NOT NULL,
    total_amount numeric(15,2) NOT NULL,
    carrier_type_text character varying(255)
);


ALTER TABLE public.orders_order OWNER TO packsroi_db;

--
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.orders_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_order_id_seq OWNER TO packsroi_db;

--
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders_order.id;


--
-- Name: orders_orderimage; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.orders_orderimage (
    id bigint NOT NULL,
    image character varying(100) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    order_id bigint NOT NULL,
    uploaded_by_id bigint
);


ALTER TABLE public.orders_orderimage OWNER TO packsroi_db;

--
-- Name: orders_orderimage_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.orders_orderimage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_orderimage_id_seq OWNER TO packsroi_db;

--
-- Name: orders_orderimage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.orders_orderimage_id_seq OWNED BY public.orders_orderimage.id;


--
-- Name: orders_orderpackage; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.orders_orderpackage (
    id bigint NOT NULL,
    quantity integer NOT NULL,
    packaging_quantity integer NOT NULL,
    order_id bigint NOT NULL,
    package_id bigint,
    CONSTRAINT orders_orderpackage_packaging_quantity_check CHECK ((packaging_quantity >= 0)),
    CONSTRAINT orders_orderpackage_quantity_check CHECK ((quantity >= 0))
);


ALTER TABLE public.orders_orderpackage OWNER TO packsroi_db;

--
-- Name: orders_orderpackage_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.orders_orderpackage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_orderpackage_id_seq OWNER TO packsroi_db;

--
-- Name: orders_orderpackage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.orders_orderpackage_id_seq OWNED BY public.orders_orderpackage.id;


--
-- Name: packages_package; Type: TABLE; Schema: public; Owner: packsroi_db
--

CREATE TABLE public.packages_package (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    price numeric(10,2) NOT NULL,
    width double precision,
    height double precision,
    length double precision,
    is_active boolean NOT NULL,
    created_at timestamp with time zone NOT NULL,
    packaging_price numeric(10,2)
);


ALTER TABLE public.packages_package OWNER TO packsroi_db;

--
-- Name: packages_package_id_seq; Type: SEQUENCE; Schema: public; Owner: packsroi_db
--

CREATE SEQUENCE public.packages_package_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.packages_package_id_seq OWNER TO packsroi_db;

--
-- Name: packages_package_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: packsroi_db
--

ALTER SEQUENCE public.packages_package_id_seq OWNED BY public.packages_package.id;


--
-- Name: accounts_address id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_address ALTER COLUMN id SET DEFAULT nextval('public.accounts_address_id_seq'::regclass);


--
-- Name: accounts_customuser id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_customuser ALTER COLUMN id SET DEFAULT nextval('public.accounts_customuser_id_seq'::regclass);


--
-- Name: accounts_profile id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile ALTER COLUMN id SET DEFAULT nextval('public.accounts_profile_id_seq'::regclass);


--
-- Name: accounts_profile_roles id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile_roles ALTER COLUMN id SET DEFAULT nextval('public.accounts_profile_roles_id_seq'::regclass);


--
-- Name: accounts_role id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_role ALTER COLUMN id SET DEFAULT nextval('public.accounts_role_id_seq'::regclass);


--
-- Name: accounts_transaction id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_transaction ALTER COLUMN id SET DEFAULT nextval('public.accounts_transaction_id_seq'::regclass);


--
-- Name: accounts_verificationcode id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_verificationcode ALTER COLUMN id SET DEFAULT nextval('public.accounts_verificationcode_id_seq'::regclass);


--
-- Name: accounts_walletbalance id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_walletbalance ALTER COLUMN id SET DEFAULT nextval('public.accounts_walletbalance_id_seq'::regclass);


--
-- Name: auth_group id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group ALTER COLUMN id SET DEFAULT nextval('public.auth_group_id_seq'::regclass);


--
-- Name: auth_group_permissions id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_group_permissions_id_seq'::regclass);


--
-- Name: auth_permission id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_permission ALTER COLUMN id SET DEFAULT nextval('public.auth_permission_id_seq'::regclass);


--
-- Name: carriers_carriertype id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.carriers_carriertype ALTER COLUMN id SET DEFAULT nextval('public.carriers_carriertype_id_seq'::regclass);


--
-- Name: django_admin_log id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_admin_log ALTER COLUMN id SET DEFAULT nextval('public.django_admin_log_id_seq'::regclass);


--
-- Name: django_content_type id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_content_type ALTER COLUMN id SET DEFAULT nextval('public.django_content_type_id_seq'::regclass);


--
-- Name: django_migrations id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_migrations ALTER COLUMN id SET DEFAULT nextval('public.django_migrations_id_seq'::regclass);


--
-- Name: orders_order id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_order ALTER COLUMN id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- Name: orders_orderimage id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderimage ALTER COLUMN id SET DEFAULT nextval('public.orders_orderimage_id_seq'::regclass);


--
-- Name: orders_orderpackage id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderpackage ALTER COLUMN id SET DEFAULT nextval('public.orders_orderpackage_id_seq'::regclass);


--
-- Name: packages_package id; Type: DEFAULT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.packages_package ALTER COLUMN id SET DEFAULT nextval('public.packages_package_id_seq'::regclass);


--
-- Data for Name: accounts_address; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_address (id, name, address, latitude, longitude, is_default, created_at, user_id) FROM stdin;
1	تست آدرس	تهران، طرشت، لطفعلی خانی	35.7064819529725739	51.3422870635986399	f	2025-07-09 11:33:15.648497+03:30	1
2	محمد	تهران، صادقیه، خسرو	35.7200366764965551	51.3364553356890596	f	2025-07-09 17:01:31.699279+03:30	2
3	سایپا	تهران، ویلاشهر، پنجاه و سوم	35.7258448999999985	51.1726589000000018	f	2025-07-09 18:12:18.54125+03:30	3
4	سولی	تهران، شهرک دریا، دوازدهم	35.6871658798618299	51.2405468829910902	f	2025-07-09 20:02:18.267226+03:30	4
5	اشکان	تهران، شهرک دانشگاه تهران، کارگر	35.7154373886290131	51.188068400080013	f	2025-07-09 22:44:59.498449+03:30	2
6	اشکان	تهران، مهرآباد جنوبی، شمشیری	35.6740318537790699	51.3441897656894497	f	2025-07-09 22:45:18.808247+03:30	2
7	منزل	تهران، شهرک دریا، دوازدهم	35.6871431255134581	51.2405295844071631	f	2025-07-12 13:46:59.955771+03:30	4
8	t	تهران، تیموری، اشتری	35.7048440796417879	51.3484997768071594	f	2025-07-12 13:47:51.719416+03:30	2
9	تیپاکس	تهران، شهرک استقلال، خیابان تعاون	35.7047220999999979	51.2297494000000029	f	2025-07-12 14:01:11.591916+03:30	4
10	شهرام منتظری	شهرک عقیق پ۵ط۲	35.6170890935745277	51.4585623722543488	f	2025-07-12 18:28:16.57878+03:30	11
11	شهرام منتظری	شهرک عقیق پ۵ط۲	35.6170890935745277	51.4585623722543488	f	2025-07-12 18:28:16.592077+03:30	11
12	شهرام منتظری	شهرک عقیق پ۵ط۲	35.6170890935745277	51.4585623722543488	f	2025-07-12 18:28:16.593043+03:30	11
13	شهرام منتظری	شهرک عقیق پ۵ط۲	35.6170890935745277	51.4585623722543488	f	2025-07-12 18:28:16.594533+03:30	11
14	شهرام	دولت آباد شهرک عقیق	36.1262711999999979	50.3743687999999992	f	2025-07-12 18:29:25.939922+03:30	11
15	تست آدرس	تهران، شهرک آپادانا، پل شهید احمد سوداگر	35.7114302169087878	51.3336973239720962	f	2025-07-13 07:43:09.859111+03:30	13
16	لومیکا	پاساژ دلگشا طبقه منفی۴پلاک۱۳۲	35.6997	51.3376000000000019	f	2025-07-13 14:18:15.959662+03:30	17
17	فروشگاه خدادادی	تهران، سبزه میدان، بازار سجاد	35.6756973000000031	51.4230500000000035	f	2025-07-13 15:54:43.1474+03:30	18
18	Dotiscarf	بازار جعفری سجاد۲ ط۲ پ۳۸	35.6758239792081042	51.4230236280435662	f	2025-07-13 16:01:05.9925+03:30	19
19	مغازه جعفری	تهران، سبزه میدان، بازار جعفری، دالان دوم جنوبی پلاک ۸۳ فروشگاه میس رز	35.6757695940605757	51.422734222794638	f	2025-07-13 16:37:16.61096+03:30	20
20	اسدالهی	بازار مفید همکف پلاک ۵ اسدالهی	35.6997	51.3376000000000019	f	2025-07-13 16:46:55.421993+03:30	22
21	اسدالهی	بازار مفید پلاک ۵ اسدالهی	35.6997	51.3376000000000019	f	2025-07-13 16:47:49.86811+03:30	22
22	شوشتری	چهارسوق	35.6997	51.3376000000000019	f	2025-07-14 16:37:55.923686+03:30	29
23	بازار بزرگ	بازار جعفری طبقه دوم پلاک۴۷/۴۸	35.6847298148586347	51.4223984711041453	f	2025-07-14 16:45:44.433339+03:30	31
24	علی باقریان	تهران، بین الحرمین کوچه مجید پاساژ مجید طبقه ۲ پلاک ۷۲	35.678760498860747	51.4281244822974131	f	2025-07-14 17:07:48.617721+03:30	25
25	حسین نادری	تهران بازار جعفری طبقه دوم پلاک ۳۱/۱ فروشگاه سارای	35.6997	51.3376000000000019	f	2025-07-15 14:54:45.870493+03:30	33
26	علی باقری	پاساژ مجید	35.6862678499303527	51.4169349601598142	f	2025-07-15 17:30:01.445115+03:30	25
27	میثم جامه بزرگ	بازار جعفری دالان دوم سجاد طبقه بالا پلاک ۳۱	35.6997	51.3376000000000019	f	2025-07-16 11:43:35.814049+03:30	35
28	قندهاری	تهران، سبزه میدان، احتشامی	35.676873566712807	51.417454154578067	f	2025-07-16 14:14:59.625979+03:30	36
29	قندهاری	تهران، سبزه میدان، احتشامی	35.676873566712807	51.417454154578067	f	2025-07-16 14:14:59.626594+03:30	36
30	قندهاری	تهران، سبزه میدان، احتشامی	35.676873566712807	51.417454154578067	f	2025-07-16 14:14:59.627292+03:30	36
31	رپیتون	تهران، سبزه میدان، بازار جعفری دالان دوم جنوبی پلاک ۲۷/۲	35.6755925000000005	51.4226855	f	2025-07-16 15:15:55.695356+03:30	37
32	رپيتون	تهران، سبزه میدان، بازار جعفری	35.6757880173138275	51.4226432033515692	f	2025-07-16 16:00:33.0727+03:30	38
33	بازاربزرگ	بازار جعفری طبقه دوم پلاک۴۷/۴۸	35.6840536152127896	51.4244663981211403	f	2025-07-17 10:18:46.495918+03:30	31
34	بازاربزرگ	بازار جعفری طبقه دوم پلاک۴۷/۴۸	35.6755563862074894	51.4230596703669107	f	2025-07-17 10:25:07.293691+03:30	31
35	حبوبی	تهران بازار بزرگ پاساژ چهارسوق طبقه منفی۳پلاک ۱۱۴	35.6997	51.3376000000000019	f	2025-07-17 12:21:10.942756+03:30	28
36	مغازه	تهران، سبزه میدان، بین الحرمین ،کوچه بانک صادرات پاساژ مفید پلاک 2	35.6755581999999976	51.4233620999999985	f	2025-07-19 12:15:32.843068+03:30	39
37	مغازه	تهران، سبزه میدان، بین الحرمین ،کوچه بانک صادرات پاساژ مفید پلاک 2	35.6755581999999976	51.4233620999999985	f	2025-07-19 12:15:32.845043+03:30	39
38	طلوع دل	بازار جعفری دالان ۴ پلاک ۱۵۱	35.6997	51.3376000000000019	f	2025-07-19 13:12:01.976833+03:30	40
39	میثم زارعیتبار	بازار بزرگ بازار جعفری  انتهای راهروی اصلی پلاک 202	35.6997	51.3376000000000019	f	2025-07-19 13:16:25.728387+03:30	41
40	بازار بزرگ بازار جعفری  انتهای راهروی اصلی پلاک 202	بازار بزرگ بازار جعفری  انتهای راهروی اصلی پلاک 202	35.6997	51.3376000000000019	f	2025-07-19 13:17:05.952187+03:30	41
41	امین حامدی	تهران بازار بزرگ پاساژ دلگشا طبقه منفی۵ پلاک۲	35.6997	51.3376000000000019	f	2025-07-19 15:00:42.97814+03:30	42
42	جمال نوروزی	تهران، سبزه میدان، بازار جامع اول پلاک ۵۶	35.6753878999999969	51.4227331000000021	f	2025-07-19 16:10:26.551806+03:30	43
43	مغازه	تهران، سبزه میدان، بازار جعفری،دالان دوم جنوبی پلاک ۸۳	35.6756863000000024	51.4227220000000003	f	2025-07-19 16:27:56.163758+03:30	20
44	مهرداد حبوبی	بازار بزرگ پاساژ چهارسوق منفی۳پلاک۱۳۷	35.6997	51.3376000000000019	f	2025-07-19 16:34:02.183848+03:30	28
45	مغازه	بازار دلگشا طبقه منفی3 پلاک 24	35.6453716999999983	51.3836149999999989	f	2025-07-20 14:37:43.272924+03:30	46
46	فروشگاه بلک اند وایت	تهران، سبزه میدان، بازار سجاد	35.6757816283443816	51.4231520297471505	f	2025-07-21 10:13:07.449098+03:30	47
47	فروشگاه بلک اند وایت	تهران، سبزه میدان، بازار سجاد	35.6757789728841104	51.4231443707831346	f	2025-07-21 10:16:40.174289+03:30	47
48	بازار جعفری	تهران، سبزه میدان، بازار جعفری	35.6755380000000031	51.4228264999999993	f	2025-07-22 12:36:51.132388+03:30	52
49	بازار جعفری	تهران، سبزه میدان، بازار جعفری دالان چهار جنوبی پ ۱۴۷	35.6755380000000031	51.4228264999999993	f	2025-07-22 12:37:43.103884+03:30	52
50	وی اسکارف	بازعر طوس شرقی پ 13	35.6997	51.3376000000000019	f	2025-07-22 14:35:24.686935+03:30	53
51	امیر معتمدی	بازار جعفری . دالان دوم سجاد . طبقه دوم . پلاک ۲۶	35.6997	51.3376000000000019	f	2025-07-22 17:28:37.482231+03:30	44
52	امین شعفی	بازاربزرگ بارار جعفری دالان سجاد پلاک ۱۵۲	35.6997	51.3376000000000019	f	2025-07-23 12:37:06.84453+03:30	45
53	متین فراهانی	تهران، خیابان خیام، کوچه احتشامی	35.6777267000000009	51.4183270999999991	f	2025-07-23 15:54:05.774104+03:30	54
54	قیطاسی	خوزستان اندیمشک پاساژ تخت جمشید طبقه پایین پ۲۰ گالری تی تی	35.6777267000000009	51.4183270999999991	f	2025-07-23 16:00:47.91122+03:30	54
55	امینی	پاساژ دلگشا، طبقه منفی ۳، پلاک ۱۴۸	35.6997	51.3376000000000019	f	2025-07-24 12:13:25.060506+03:30	56
56	امیر معتمدی	بازار جعفری طبقه دوم پلاک ۲۶	35.6997	51.3376000000000019	f	2025-07-26 15:27:05.300488+03:30	44
57	جامع ا	تهران، سبزه میدان، بازار جامع	35.6753955000000005	51.4227272999999983	f	2025-07-27 11:39:45.677654+03:30	43
58	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.827841+03:30	43
59	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.828082+03:30	43
60	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.828532+03:30	43
61	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.835438+03:30	43
62	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.936644+03:30	43
63	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.937935+03:30	43
64	جمال نوروزی	تهران، سبزه میدان، بازار جامع پ ۵۶	35.6753941999999995	51.4227326000000033	f	2025-07-27 11:56:53.947414+03:30	43
65	جمال نوروزی	تهران، سبزه میدان، بازار جامع	35.6753855999999985	51.4227307999999965	f	2025-07-27 12:30:33.248274+03:30	43
66	ماكااستايل	تهران، پاساژ دلگشا، طبقه منفى سه، واحد ١١٢	35.6638207474413633	51.4224073494797622	f	2025-07-27 17:02:25.708139+03:30	57
67	طفله	بازار تهران چهارسوق بزرگ پلاک۱۰	35.6997	51.3376000000000019	f	2025-07-28 16:47:40.52446+03:30	50
68	بازار بزرگ	بازار جعفری طبقه دوم جنب بنگاه پلاک۴۷/۴۸	35.6707272923797092	51.4121971325305864	f	2025-07-29 16:29:49.842734+03:30	31
69	ملوین	آهنگران پلاک ۱۹	35.6997	51.3376000000000019	f	2025-07-30 11:19:33.807254+03:30	58
70	بازار بزرگ	بازار جعفری طبقه دوم جنب بنگاه پلاک۴۷/۴۸	35.6842150987407862	51.4182424590452456	f	2025-07-30 14:10:23.582461+03:30	31
71	بازار بزرگ	بازار جعفری طبقه دوم جنب بنگاه پلاک۴۷/۴۸	35.6519631339008072	51.3888715826831515	f	2025-08-03 10:16:59.510186+03:30	31
72	اسدالهی	بازار مفید پلاک ۵	35.6997	51.3376000000000019	f	2025-08-04 16:37:20.181572+03:30	22
73	انین شعفی	بازار جعفری دالان سجاد پلاک ۱۵۲	35.6997	51.3376000000000019	f	2025-08-05 14:32:54.492982+03:30	45
74	امین شعفی	بازار جعفری دالان سجاد۲ پلاک ۱۵۲	35.6997	51.3376000000000019	f	2025-08-05 14:33:51.513285+03:30	45
75	بیابانی	تهران، سبزه میدان، بازار جعفری دالان امین پلاک ۱۸۵	35.6758118302754994	51.4227805841959125	f	2025-08-06 12:40:36.245574+03:30	61
76	بهنام	تهران، سبزه میدان، بازار جعفری	35.6758426999999969	51.4225919000000005	f	2025-08-06 13:13:25.979476+03:30	61
77	بهنام بیابانی.	تهران، سبزه میدان، بازار جعفری	35.6758426999999969	51.4225919000000005	f	2025-08-06 13:13:50.035792+03:30	61
78	باتیس	تهران، بهارستان، کاوه پاساژ کیان ط اول	35.6898816818934534	51.4259263873100352	f	2025-08-06 23:25:00.218409+03:30	62
79	توحید محمدی	تهران، سبزه میدان، درویشی	35.6743080999999975	51.4216077000000027	f	2025-08-07 13:10:15.000858+03:30	63
80	مبین خالدیان	تهران، فتح - صنعتی، ارداقی	35.6724737684542248	51.3187095704325245	f	2025-08-07 13:12:22.752198+03:30	63
81	توحید محمدی	بازار بزرگ پاساژ چهار سوق طبقه منفی 3پلاک 1۱۵	35.6743080999999975	51.4216077000000027	f	2025-08-07 13:16:40.864717+03:30	63
82	جاوید	بازار جعفری راسته اصلی پلاک ۶۰ فروشگاه جاوید	35.6997	51.3376000000000019	f	2025-08-10 15:49:08.280773+03:30	64
83	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک پلاک۴۷/۴۸	35.6654574633612711	51.3931243187140012	f	2025-08-11 17:08:34.307327+03:30	31
84	جمشیدی	بازار پاساژ جعفری طبقه دوم پلاک ۴۴	35.6997	51.3376000000000019	f	2025-08-12 15:20:59.69482+03:30	66
85	بازار بزرگ	بازار جعفری طبقه دوم جنب بنگاه پلاک۴۷/۴۸	35.6717193030957844	51.404036949755195	f	2025-08-13 15:24:54.58926+03:30	31
86	بازار بزرگ	بازار جعفری طبقه دوم جنب امراک پلاک۴۷/۴۸	35.6661673990520285	51.3929659323444028	f	2025-08-16 15:47:52.956436+03:30	31
87	بازار جعفری ط بالا پ ۶۲/۳	تهران، سبزه میدان، بازار جعفری	35.6757880173138275	51.4227265119552683	f	2025-08-16 15:49:30.234528+03:30	67
88	حبوبی	بازار بزرگ پاساژ چهارسوق طبقه منفی ۳ واحد۱۱۴	35.6997	51.3376000000000019	f	2025-08-17 13:16:23.930379+03:30	28
89	مغازه	تهران، سبزه میدان، پانزده خرداد پاساژ دلگشا ، طبقه منفی سه پلاک ۷۰	35.6772478260747263	51.4182939494010611	f	2025-08-18 11:53:22.808878+03:30	72
90	مغازه	تهران، سبزه میدان، پانزده خرداد پاساژ دلگشا ، طبقه منفی سه ، پلاک ۷۰	35.677226038080569	51.4183418397562662	f	2025-08-18 11:54:36.814967+03:30	72
91	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک پلاک۴۷/۴۸	35.6867838721465134	51.5636251146855429	f	2025-08-19 16:24:59.837317+03:30	31
92	جاوید	بازار جعفری راسته اصلی پلاک ۶٠ فروشگاه جاوید	35.6997	51.3376000000000019	f	2025-08-20 15:28:01.514101+03:30	65
93	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک پلاک۴۷/۴۸	35.6765440050784406	51.3734519477132139	f	2025-08-21 11:50:40.863276+03:30	31
94	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک پلاک۴۷/۴۸	35.6837977169402762	51.3774011530619461	f	2025-08-21 12:07:28.951249+03:30	31
95	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک پلاک۴۷/۴۸	35.6837977169402762	51.3774011530619461	f	2025-08-21 12:07:29.030109+03:30	31
96	محمد	بازار آهنگران	35.6997	51.3376000000000019	f	2025-08-23 09:26:52.88187+03:30	34
97	مهدی طلوعی	بازار جعفری دالان ۴ جنوبی پلاک ۵۹	35.6834267234091485	51.4070465155296787	f	2025-08-23 14:39:28.055072+03:30	73
98	منتظری	۱۵ خرداد بازار دلگشا منفی ۳ پلاک ۱۴۰	35.6997	51.3376000000000019	f	2025-08-26 14:01:33.29258+03:30	74
99	مونا	همایونی	35.6997	51.3376000000000019	f	2025-08-27 15:07:54.207349+03:30	70
100	مونا همایونی	دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-08-27 15:08:20.591078+03:30	70
101	مونا همایونی	دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-08-27 15:08:20.618364+03:30	70
102	خدادادی	تهران، سبزه میدان، بازار سجاد پلاک ۱۶۲	35.675664900000001	51.4230676000000031	f	2025-08-28 11:19:02.483961+03:30	18
103	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6789938513799143	51.3775197572136122	f	2025-08-30 15:28:59.053633+03:30	31
104	محمدی	بازار تهران نبش کوچه منوچهرخانی	35.6997	51.3376000000000019	f	2025-09-06 15:02:19.900022+03:30	77
105	محدی	بازارتهران نبش کوچه منوچهرخانی	35.6997	51.3376000000000019	f	2025-09-06 15:30:44.829793+03:30	77
106	محمدی	بازار تهران نبش کوچه منوچهر خانی	35.6997	51.3376000000000019	f	2025-09-06 15:32:12.780259+03:30	77
107	بازار	بازار جعفری طبقه دوم جنب املاک	35.6755928500330697	51.4231451045241883	f	2025-09-07 17:21:53.586212+03:30	31
108	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6796528035368468	51.4216727467925949	f	2025-09-08 15:56:19.898505+03:30	31
109	امین رحیمی	بازار جعفری طبقه دوم دالان دوم سجاد پلاک ۳۶	35.6997	51.3376000000000019	f	2025-09-08 16:40:15.931729+03:30	78
110	امین رحیمی	بازار جعفری طبقه دوم دالان دوم سجاد پلاک ۳۶	35.6997	51.3376000000000019	f	2025-09-08 16:40:18.291304+03:30	78
111	طفله	انتهای نقاره خانه دوم انبار اقای طفله	35.6997	51.3376000000000019	f	2025-09-08 17:53:46.908494+03:30	50
112	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6844139041962549	51.4372214300980488	f	2025-09-09 15:35:42.035281+03:30	31
113	انبار	انتهای نقاره خونه دوم انبار طفله	35.6997	51.3376000000000019	f	2025-09-09 16:58:09.024456+03:30	50
114	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6757075756271433	51.4231424744329999	f	2025-09-15 13:30:44.404217+03:30	31
115	محمدی	نبش کوچه منوچهر خانی بعد از دلگشا	35.6997	51.3376000000000019	f	2025-09-16 11:20:27.465904+03:30	77
116	دلگشا	بازار 15خرداد پاساژ دلگشا طبقه منفی سه پلاک 24	35.6766480000000001	51.4183635999999993	f	2025-09-16 13:34:52.617218+03:30	46
117	دلگشا	بازار 15خرداد پاساژ دلگشا طبقه منفی سه پلاک 24	35.6766480000000001	51.4183635999999993	f	2025-09-16 13:34:52.617252+03:30	46
118	دلگشا	بازار 15خرداد پاساژ دلگشا طبقه منفی سه پلاک 24	35.6766480000000001	51.4183635999999993	f	2025-09-16 13:34:52.618115+03:30	46
119	دلگشا	بازار 15 خرداد بازار دلگشا طبقه منفی سه پلاک 24	35.6766480000000001	51.4183635999999993	f	2025-09-16 13:35:39.394291+03:30	46
120	بازاربزرگ	بازار جعفری طبقه دوم جنب املاک	35.6809288090491634	51.4313740727161175	f	2025-09-17 15:02:51.8051+03:30	31
121	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6760674953891197	51.423220338097245	f	2025-09-21 16:13:27.591064+03:30	31
122	بازاربزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-09-22 15:19:39.174955+03:30	31
123	بازار بزرگ	تهران، بازار جعفری جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-09-24 17:04:00.368242+03:30	31
124	بازار بزرگ	بازار جعفری جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-09-25 11:09:06.758734+03:30	31
125	بازاربزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6756230632025577	51.4231380923148365	f	2025-09-30 10:13:39.055457+03:30	31
126	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ۷۰	35.6997	51.3376000000000019	f	2025-10-01 16:08:22.136194+03:30	70
127	مهدی	چهار سوق	35.6997	51.3376000000000019	f	2025-10-01 17:03:07.968291+03:30	76
128	مونا همایونی	پانزده خرداد پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-05 14:33:29.198722+03:30	70
129	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-10-05 16:41:36.996744+03:30	31
130	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-10-05 16:41:37.038974+03:30	31
131	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-10-05 16:41:37.056321+03:30	31
132	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-10-05 16:41:37.227616+03:30	31
133	مونا همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-07 16:31:39.859813+03:30	70
134	فرهاد	بازار جعفری ط دوم پ۲۸	35.6547174000000027	51.4006150000000019	f	2025-10-08 10:44:29.738538+03:30	81
135	فرهاد	بازار جعفری ط دوم پ۲۸	35.6547174000000027	51.4006150000000019	f	2025-10-08 10:44:29.780314+03:30	81
136	پارسا	تهران، بازار جعفری ، پلاک ۶۰ جاوید	35.6757548139968748	51.4228924033936252	f	2025-10-08 13:41:25.257435+03:30	82
137	امیر هاشی	تهران، سبزه میدان، کوچه مسجد جامع،پاساژ قادری جدید،پلاک ۲۶	35.6756098999999978	51.4258822999999978	f	2025-10-09 12:45:39.315886+03:30	83
138	بازاربزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6756282005943888	51.4225605823084706	f	2025-10-11 15:22:02.162831+03:30	31
139	بازاربزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6756282005943888	51.4225605823084706	f	2025-10-11 15:22:02.210252+03:30	31
140	مهدی	پاساژ چهار سوق	35.6997	51.3376000000000019	f	2025-10-11 16:05:27.779617+03:30	76
141	مهدی	پاساژ چهار سوق	35.6997	51.3376000000000019	f	2025-10-11 16:05:27.823044+03:30	76
142	بازار بزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-10-12 15:50:29.201558+03:30	31
143	مهدی	بازار، پاساژ چهار سوق	35.6997	51.3376000000000019	f	2025-10-13 13:02:27.198601+03:30	76
144	مهدی	تهران، سبزه میدان، بازار چهارسوق	35.6746087000000003	51.4218594000000024	f	2025-10-13 13:03:23.923872+03:30	76
145	مهدی	تهران، سبزه میدان، بازار پاساژ چهارسوق	35.6746084999999979	51.4218586000000002	f	2025-10-13 16:03:40.87054+03:30	76
146	مهدی	تهران، سبزه میدان، بازار چهارسوق	35.6746456999999992	51.4219956999999965	f	2025-10-13 16:08:25.559685+03:30	76
147	مهدی	تهران، سبزه میدان، بازار چهارسوق	35.6746456999999992	51.4219956999999965	f	2025-10-13 16:08:25.59352+03:30	76
148	امیرحسین هاشمی	کوچه مسجد جامع پاساژ قادری جدید پلاک ۲۶ ابوالفضل زرینی	35.6997	51.3376000000000019	f	2025-10-14 13:37:26.419772+03:30	83
149	مونا همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-15 12:26:12.707136+03:30	70
150	ویکتوریا	تهران، بازار بزرگ ، بازار جعفری پلاک ۱۴۷	35.6755038000000013	51.422851399999999	f	2025-10-18 12:11:23.126955+03:30	51
151	مهدی	تهران، سبزه میدان، بازار  پاساژ چهارسوق	35.674607899999998	51.4218769000000009	f	2025-10-18 13:20:35.479404+03:30	76
152	مهدی	تهران، سبزه میدان، بازار  پاساژ چهارسوق	35.674607899999998	51.4218769000000009	f	2025-10-18 13:20:35.514966+03:30	76
153	علیرضا	راسته بازار جعفری پ ۶۲	35.6997	51.3376000000000019	f	2025-10-18 13:33:10.526437+03:30	84
154	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-18 15:33:45.550623+03:30	70
155	مهدی	تهران، سبزه میدان، بازار پاساژ چهارسوق	35.6746161000000015	51.4218669999999989	f	2025-10-18 17:18:36.34246+03:30	76
156	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-19 12:18:29.631257+03:30	70
157	محمدرضا ندافی	تهران پانزده خرداد پاساژ دلگشا طبقه منفی چهار پلاک ۱۳۲	35.6774625999999984	51.4184869999999989	f	2025-10-19 14:22:46.769003+03:30	86
158	مهدی	تهران، سبزه میدان، بازار پاساژ چهارسوق	35.6746192000000022	51.4218706999999995	f	2025-10-19 14:51:32.827749+03:30	76
159	مهدی	تهران، سبزه میدان، بازار پاساژ چهارسوق	35.6746192000000022	51.4218706999999995	f	2025-10-19 14:51:32.860218+03:30	76
160	عباس	تهران، سبزه میدان، بازار جعفری پلاک 42	35.6757231022096022	51.4227685708772313	f	2025-10-19 16:24:55.452841+03:30	87
161	عباس	تهران، سبزه میدان، بازار جعفری پلاک 42	35.6757231022096022	51.4227685708772313	f	2025-10-19 16:24:55.508064+03:30	87
162	بازار بزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-10-19 16:50:47.740369+03:30	31
163	بازار بزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6764581474617231	51.4193076314601782	f	2025-10-21 12:47:29.376241+03:30	31
164	بازار بزرگ	تهران، بازار جعفری طبقه دوم جنب املاک	35.6764581474617231	51.4193076314601782	f	2025-10-21 12:47:29.482325+03:30	31
165	امین حامدی	تهران بازار بزرگ پاساژ دلگشا طبقه منفی۵ پلاک ۲	35.6997	51.3376000000000019	f	2025-10-21 16:38:24.540703+03:30	42
166	ورتا	تهران، بازار دلگشا طبقه منفی 3 پلاک 154	35.6775269999999978	51.4184371999999996	f	2025-10-26 10:29:23.263462+03:30	88
167	ورتا	تهران، بازار دلگشا طبقه منفی 3 پلاک 154	35.6775269999999978	51.4184371999999996	f	2025-10-26 10:29:23.335834+03:30	88
168	بازار جعفری	بازار جعفری طبقه دوم جنب املاک	35.6770807982994569	51.4265891948952714	f	2025-10-26 13:39:30.354127+03:30	31
169	بازار جعفری	بازار جعفری طبقه دوم جنب املاک	35.6770807982994569	51.4265891948952714	f	2025-10-26 13:39:30.40502+03:30	31
170	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6763852667792563	51.4233451757403373	f	2025-10-26 13:42:54.538834+03:30	31
171	Mona homayoni	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-27 14:31:52.656507+03:30	70
172	فرزادجوانمرد	بازارطوس پلاک۷	35.6997	51.3376000000000019	f	2025-10-28 15:43:25.565419+03:30	89
173	فرزادجوانمرد	بازارطوس پلاک۷	35.6997	51.3376000000000019	f	2025-10-28 15:43:25.648948+03:30	89
174	فرشاد	بازار جعفری پلاک۳۱	35.6997	51.3376000000000019	f	2025-10-29 16:21:16.951265+03:30	90
175	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6760039819704531	51.4219237078571467	f	2025-10-30 12:14:22.31764+03:30	31
176	فرزاد جوانمرد	بازار طوس شرقی پلاک ۷	35.675480499999999	51.423187200000001	f	2025-10-30 13:27:07.447435+03:30	89
177	فرزاد جوانمرد	بازار طوس شرقی پلاک ۷	35.675480499999999	51.423187200000001	f	2025-10-30 13:27:07.482331+03:30	89
178	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-10-30 13:41:20.97565+03:30	70
179	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6758792366233521	51.4192392825812021	f	2025-11-01 14:41:33.222573+03:30	31
180	nn	تهران، شهرک آپادانا، برادران رحمانی	35.7091652046391275	51.3319865539110367	f	2025-11-01 16:00:22.998709+03:30	16
181	محمد	تهران، بازار، بازار جعفری ۴۲	35.6758616422115722	51.4230007407635483	f	2025-11-02 11:44:17.882855+03:30	93
182	محمد	تهران، بازار، بازار جعفری ۴۲	35.6758616422115722	51.4230007407635483	f	2025-11-02 11:44:17.940468+03:30	93
183	مغازه	تهران، بازار، بازار جعفری پاساژ مفید پلاک ۵	35.6757232048431163	51.4227499281965166	f	2025-11-03 15:46:57.514864+03:30	94
184	مغازه	تهران، بازار، بازار جعفری پاساژ مفید پلاک ۵	35.6757232048431163	51.4227499281965166	f	2025-11-03 15:46:59.365499+03:30	94
185	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755729135134843	51.4230292074742579	f	2025-11-04 14:59:24.268822+03:30	31
186	سهیل	بازار جعفری دالان دوم پلاک 13	35.6997	51.3376000000000019	f	2025-11-06 10:27:30.233771+03:30	95
187	احمد	تهران، اهنگران کوچه حاج‌خلیل	35.6754814035357839	51.4271047941913579	f	2025-11-08 10:49:17.594942+03:30	98
188	احمد	تهران، اهنگران کوچه حاج‌خلیل	35.6754814035357839	51.4271047941913579	f	2025-11-08 10:49:17.645688+03:30	98
189	ورتا	تهران، بازار، پانزده خرداد دلگشا منفی 3 پلاک 154	35.6776178000000002	51.4184428000000011	f	2025-11-08 12:24:06.622482+03:30	88
190	بازرگار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6743962083355086	51.3430638762239226	f	2025-11-08 16:01:07.598276+03:30	31
191	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6743962083355086	51.3430638762239226	f	2025-11-08 16:01:45.488564+03:30	31
192	احسان کریمی	تهران، مجتمع مسکونی الغدیر، خیابان بهاران دو	35.6595017134791803	51.3163439068373819	f	2025-11-08 16:22:20.145202+03:30	99
193	احسان کریمی	بازار جعفری طبقه دوم پلاک ۱۰۸ روبروی املاک	35.6997	51.3376000000000019	f	2025-11-08 16:23:20.623658+03:30	99
194	مونا همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-11-10 14:22:22.128649+03:30	70
195	محمد رضا خلیلی	تهران، سرآسیاب مهرآباد، چهل و پنج متری زرند	35.6720098211052559	51.3167095184326172	f	2025-11-11 11:34:02.397318+03:30	96
196	رضا خلیلی	تهران، بازار، بازار جعفری دالان امین پلاک ۱۹۵	35.6753789331038007	51.4229839244895004	f	2025-11-12 13:32:07.404753+03:30	96
197	مهران رجبی	تهران، بازار، بازار جعفری دالان دوم جنوبی پلاک 23	35.6757009999999966	51.4227380000000025	f	2025-11-12 15:30:21.21961+03:30	105
198	فرامرزحیدری	تهران، بازار، بازار جعفری	35.6757604623900804	51.4226919047008053	f	2025-11-13 12:31:27.775873+03:30	79
199	فرامرزحیدری	تهران، بازار، بازار جعفری	35.6757604623900804	51.4226919047008053	f	2025-11-13 12:31:27.832739+03:30	79
200	رستمی	کرمانشاه، شهرک معلم بلوارعطار جنب مسجد امام فروشگاه پانیک	35.6756899000000018	51.4228450000000024	f	2025-11-13 12:39:40.411108+03:30	79
201	حیدری	تهران، بازار، بازار جعفری نبش دالان سوم پلاک ۱۰۷	35.6756831000000005	51.4228926999999985	f	2025-11-13 12:43:50.771279+03:30	79
251	مغازه	بازار جعفری دالان چهارم جنوبی پلاک ۱۶۱	35.6748249646767519	51.4223080873489451	f	2026-02-10 15:31:34.222654+03:30	135
202	حیدری	تهران، بازار، بازار جعفری نبش دالان سوم پلاک ۱۰۷	35.6756831000000005	51.4228926999999985	f	2025-11-13 12:43:50.8175+03:30	79
203	بازار بزرگ	بازار جعفری طبقه دوم جنب املاک	35.6755779854324615	51.4231382593302229	f	2025-11-13 12:46:47.034513+03:30	31
204	محمد شجاعی	بازار جعفری طبقه دوم دالان دوم سجاد پلاک۳۰	35.6997	51.3376000000000019	f	2025-11-13 13:04:51.814163+03:30	106
205	احسان صالحی	تهران، بازار، بازار جعفری طبقه دوم پلاک 86	35.6756197621522375	51.4228583825788377	f	2025-11-13 13:39:32.682404+03:30	107
206	محسن راثی	بازار جعفری ط ۲ پلاک ۸۹	35.6997	51.3376000000000019	f	2025-11-13 13:56:55.131672+03:30	91
207	محسن راثی	بازار جعفری ط ۲ پلاک ۸۹	35.6997	51.3376000000000019	f	2025-11-13 13:56:55.164415+03:30	91
208	علی	تهران، طرشت، خط ۱۰ اتوبوس تندرو - دانشگاه علوم تحقیقات، پایانه آزادگان	35.7074323468267849	51.3370756579848262	f	2025-11-24 19:39:17.131607+03:30	109
209	نامدار	تهران، بازار آهنگرها پلاک ۱۹	35.6743671999999989	51.4260811999999987	f	2025-11-27 14:02:06.948957+03:30	110
210	بردیا فدوی	بازار جعفری انتهای دالن اصلی پلاک ۲۰۴	35.6997	51.3376000000000019	f	2025-12-01 16:06:10.05844+03:30	111
211	بردیا فدوی	تهران، بازار،جعفری انتهای دالن اصلی پلاک ۲۰۴	35.6757214205252708	51.4223533183965102	f	2025-12-02 16:35:19.31517+03:30	111
212	مونا همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-12-02 17:07:11.115737+03:30	70
213	ف لورنزو	بازار جعفری	35.6997	51.3376000000000019	f	2025-12-03 14:45:33.517011+03:30	112
214	باقری	تهران، بازار،بین چهارسوق کوچک و بزرگ پاساژ چهارسوق طبقه مثبت دو پلاک ۶۳۵	35.6743840000000034	51.4217988999999989	f	2025-12-07 12:53:06.404698+03:30	113
215	ابولفضل آ	بازار مفید همکف پلاک ۶	35.6997	51.3376000000000019	f	2025-12-07 13:36:33.073141+03:30	114
216	اربابی	تهران، بازار، بازار چهارسوق	35.6746302999999969	51.4218644999999981	f	2025-12-07 13:44:02.406886+03:30	115
217	اربابی	تهران، بازار، بازار چهارسوق	35.6746302999999969	51.4218644999999981	f	2025-12-07 13:44:02.455272+03:30	115
218	آقانژاد	بازار مفید همکف پلاک. ۶	35.6997	51.3376000000000019	f	2025-12-09 13:06:29.853891+03:30	114
219	مغازه	کوچه بانک صادرات پاساژ مفید پلاک ۸ یوسف عیدپور	35.6997	51.3376000000000019	f	2025-12-09 13:40:29.154369+03:30	68
220	بانه	خ بیمارستان جنب داروخانه شافعی روسری سرای آرام	35.6997	51.3376000000000019	f	2025-12-15 14:27:01.415962+03:30	117
221	بانه	خ بیمارستان جنب داروخانه شافعی روسری سرای آرام	35.6997	51.3376000000000019	f	2025-12-15 14:27:01.457672+03:30	117
222	تهران	بازار بزرگ پاساژ چهارسوق طبقه منفی۳ پلاک ۱۳۲فروشگاه پیروی	35.6997	51.3376000000000019	f	2025-12-15 14:30:18.113931+03:30	117
223	بهروز رحمانی	بازار جعفری طبقه دوم دالان دوم جنوبی پلاک ۱۱ پارلا اسکارف	35.6755244008188228	51.4229233945354167	f	2025-12-15 16:09:32.871069+03:30	119
224	تهران	بازار بزرگ پاساژ چهار سوق طبقه منفی۲ پلاک۲۲۸	35.6997	51.3376000000000019	f	2025-12-15 16:12:32.15727+03:30	118
225	تهران	بازار بزرگ پاساژ چهار سوق طبقه منفی ۳ پلاک۱۳۲	35.6997	51.3376000000000019	f	2025-12-15 17:51:02.508907+03:30	117
226	محمد ماهرخ	پاساژچهارسوق ط منفی ۲ پلاک ۲۲۸	35.6997	51.3376000000000019	f	2025-12-16 16:50:43.946595+03:30	118
227	محمد ماهرخ	پاساژچهارسوق ط منفی ۲ پلاک ۲۲۸	35.6997	51.3376000000000019	f	2025-12-16 16:50:43.982704+03:30	118
228	محمد	تهران، بازار، بازار سجاد	35.675576999999997	51.4232240999999988	f	2025-12-18 14:18:24.291922+03:30	121
229	محمد	تهران، بازار، بازار سجاد	35.675576999999997	51.4232240999999988	f	2025-12-18 14:18:24.32421+03:30	121
230	محمد	تهران، بازار، بازار سجاد	35.675576999999997	51.4232240999999988	f	2025-12-18 14:18:24.337967+03:30	121
231	امیر مشهدی	بازار پاساژ چهارسوق طبقه مثبت دو پلاک643	35.6730491697291683	51.4230322837829661	f	2025-12-21 14:45:48.755459+03:30	122
232	امیر مشهدی	بازار پاساژ چهارسوق طبقه مثبت دو پلاک643	35.6730491697291683	51.4230322837829661	f	2025-12-21 14:45:48.786919+03:30	122
233	حمید یوسفی	تهران بازار خ ۱۵ خرداد پاساژ دلگشا طبقه منفی ۳ پلاک۹	35.6838906684377477	51.3543870888035059	f	2025-12-22 13:52:55.547419+03:30	123
234	حمید یوسفی	تهران بازار خ ۱۵ خرداد پاساژ دلگشا طبقه منفی ۳ پلاک۹	35.6838906684377477	51.3543870888035059	f	2025-12-22 13:52:55.586217+03:30	123
235	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6283493199471977	51.3106617902844775	f	2025-12-24 12:20:15.158062+03:30	70
236	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2025-12-25 09:50:40.775184+03:30	70
237	شوشی	تهران، بازار، بازار چهارسوق	35.6746108999999976	51.4219082999999983	f	2025-12-25 10:22:10.845078+03:30	30
238	علی	بازار جعفری پلاک ۶۲	35.6997	51.3376000000000019	f	2025-12-28 14:59:08.473475+03:30	84
239	افچنگی	بازار جعفری انتهای راسته اصلی پلاک 200 نورا	35.6997	51.3376000000000019	f	2026-01-04 12:24:56.630365+03:30	127
240	مرتضی خودی	تهران، بازار، پانزده خرداد دلگشا منفی ۳ پ ۴۸	35.677355900000002	51.4183238999999972	f	2026-01-04 12:58:37.539074+03:30	128
241	محمد ماهرخ	بازاربزرگ تهران پاساژچهارسوق ط منفی ۲ پلاک ۲۲۸	35.6997	51.3376000000000019	f	2026-01-04 16:26:42.086904+03:30	118
242	معیری	تهران، بازار، بازار سجاد۲ پلاک۱۶۲	35.6757094000000023	51.423053699999997	f	2026-01-05 17:11:07.819118+03:30	129
243	سروین	بازار بزرگ چهارسوق پاساژ چهارسوق طبقه منفی ۲ پلاک ۲۱۳	35.6997	51.3376000000000019	f	2026-01-18 15:37:14.019076+03:30	130
244	پاساژ چهارسوق	بازار بزرگ پاساژ چهارسوق طبقه منفی ۲ پلاک ۲۱۳	35.6997	51.3376000000000019	f	2026-01-18 15:38:19.117932+03:30	130
245	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-01-24 17:14:08.663795+03:30	70
246	مغازه	پانزده خرداد پاساژ چهارسوق طبقه منفی دوم پلاک ۲۱۲	35.6997	51.3376000000000019	f	2026-01-25 11:20:39.943182+03:30	132
247	شوشتریان	بازار بزرگ پاساژ چهارسوق	35.6997	51.3376000000000019	f	2026-01-27 12:49:40.105204+03:30	30
248	بابک	تهران- بازار پاساژ دلگشا ط کمفی ۲ پ ۴۲	35.7056168234309581	51.312314048457246	f	2026-01-27 17:01:35.248775+03:30	133
249	ساسان	تهران، بازار، پانزده خرداد	35.6773300999999989	51.4183036000000016	f	2026-01-31 13:28:18.541324+03:30	134
250	ساسان	تهران، بازار، پانزده خرداد	35.6773300999999989	51.4183036000000016	f	2026-01-31 13:28:18.618486+03:30	134
252	مونا همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-02-14 16:48:09.63647+03:30	70
253	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-02-19 17:18:18.991776+03:30	70
254	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-02-21 12:05:23.997348+03:30	70
255	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-02-21 12:05:24.065865+03:30	70
256	رضا خلیلی	بازار تهران بازار جعفری دالان امین پلاک ۱۹۵	35.6807522902313465	51.3916938465631716	f	2026-02-23 13:00:29.806597+03:30	96
257	حسام	بازار	35.6997	51.3376000000000019	f	2026-02-23 16:14:39.474429+03:30	138
258	کلاته	بین الحرمین کوچه بانک صادرات پ ۲۰۰	35.6997	51.3376000000000019	f	2026-02-25 11:28:05.676571+03:30	141
259	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-02-26 13:50:53.294585+03:30	70
260	همایونی	پاساژ دلگشا طبقه منفی سه پلاک ٧٠	35.6997	51.3376000000000019	f	2026-02-26 13:50:53.360824+03:30	70
261	فرشاد	دور میدان جعفری طبقه بالا	35.6997	51.3376000000000019	f	2026-03-14 13:59:14.495018+03:30	90
262	فرشاد	دور میدان جعفری طبقه بالا	35.6997	51.3376000000000019	f	2026-03-14 13:59:14.570673+03:30	90
\.


--
-- Data for Name: accounts_customuser; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_customuser (id, password, last_login, mobile, is_active, is_staff, is_superuser, created_at) FROM stdin;
1		\N	09125949514	t	f	f	2025-07-09 10:41:23.788867+03:30
2		\N	09128134229	t	f	f	2025-07-09 10:41:23.796687+03:30
3		\N	09017083025	t	f	f	2025-07-09 18:11:10.939251+03:30
4		\N	09123173137	t	f	f	2025-07-09 20:00:13.718753+03:30
5		\N	09354386086	t	f	f	2025-07-10 20:32:59.765082+03:30
6		\N	09125813422	t	f	f	2025-07-12 13:14:01.998686+03:30
10		\N	09010879355	t	f	f	2025-07-12 13:45:27.22345+03:30
11		\N	09122126320	t	f	f	2025-07-12 18:18:24.971813+03:30
12		\N	09121905070	t	f	f	2025-07-12 23:04:23.952799+03:30
13		\N	09129129129	t	f	f	2025-07-13 07:38:51.100457+03:30
14		\N	09058536849	t	f	f	2025-07-13 09:20:03.816941+03:30
15		\N	09304334787	t	f	f	2025-07-13 13:14:36.573695+03:30
16		\N	09359560325	t	f	f	2025-07-13 14:05:46.908062+03:30
17		\N	09370006606	t	f	f	2025-07-13 14:15:32.888833+03:30
18		\N	09125038723	t	f	f	2025-07-13 15:52:53.998663+03:30
19		\N	09379443929	t	f	f	2025-07-13 15:59:19.494767+03:30
20		\N	09356666508	t	f	f	2025-07-13 16:34:11.206027+03:30
21		\N	09374931323	t	f	f	2025-07-13 16:43:33.938876+03:30
22		\N	09374831323	t	f	f	2025-07-13 16:44:41.792209+03:30
23		\N	09128590043	t	f	f	2025-07-13 21:44:08.779403+03:30
24		\N	09128055498	t	f	f	2025-07-13 21:45:54.772266+03:30
25		\N	09123442137	t	f	f	2025-07-13 22:25:10.131085+03:30
26		\N	09129991111	t	f	f	2025-07-14 10:15:17.825665+03:30
27		\N	09058536840	t	f	f	2025-07-14 10:21:53.623307+03:30
28		\N	09379855428	t	f	f	2025-07-14 16:02:57.186261+03:30
29		\N	09194050080	t	f	f	2025-07-14 16:36:59.808051+03:30
30		\N	09374146776	t	f	f	2025-07-14 16:39:25.17591+03:30
31		\N	09190274051	t	f	f	2025-07-14 16:41:16.020329+03:30
32		\N	09193769694	t	f	f	2025-07-15 08:54:45.986051+03:30
33		\N	09127268468	t	f	f	2025-07-15 14:53:26.508847+03:30
34		\N	09929775271	t	f	f	2025-07-16 09:01:25.838593+03:30
35		\N	09121055786	t	f	f	2025-07-16 11:41:07.202902+03:30
36		\N	09964743631	t	f	f	2025-07-16 14:12:05.888055+03:30
37		\N	09124845715	t	f	f	2025-07-16 15:13:50.589418+03:30
38		\N	09120575008	t	f	f	2025-07-16 15:46:28.373997+03:30
39		\N	09122367020	t	f	f	2025-07-19 12:11:40.321564+03:30
40		\N	09121969574	t	f	f	2025-07-19 13:08:39.912123+03:30
41		\N	09372535990	t	f	f	2025-07-19 13:12:32.470553+03:30
42		\N	09198165036	t	f	f	2025-07-19 14:58:47.441828+03:30
43		\N	09129517310	t	f	f	2025-07-19 15:58:23.766804+03:30
44		\N	09121799153	t	f	f	2025-07-19 16:29:02.232425+03:30
45		\N	09192349690	t	f	f	2025-07-20 13:10:58.203618+03:30
46		\N	09031876167	t	f	f	2025-07-20 14:35:46.093215+03:30
47		\N	09121258099	t	f	f	2025-07-21 10:08:01.263657+03:30
48		\N	09125381968	t	f	f	2025-07-21 10:15:04.165874+03:30
49		\N	09361618830	t	f	f	2025-07-21 21:07:31.169026+03:30
50		\N	09304252826	t	f	f	2025-07-22 09:43:33.706921+03:30
51		\N	09370353968	t	f	f	2025-07-22 12:34:14.096057+03:30
52		\N	09128453508	t	f	f	2025-07-22 12:35:46.000897+03:30
53		\N	09371111790	t	f	f	2025-07-22 14:33:01.38701+03:30
54		\N	09222883935	t	f	f	2025-07-23 15:36:55.195623+03:30
55		\N	09000000000	t	f	f	2025-07-24 04:07:18.694505+03:30
56		\N	09122984547	t	f	f	2025-07-24 12:11:54.39899+03:30
57		\N	09351602600	t	f	f	2025-07-27 16:52:17.662796+03:30
58		\N	09120891582	t	f	f	2025-07-30 11:16:53.854533+03:30
59		\N	09397173975	t	f	f	2025-08-02 14:03:57.90976+03:30
60		\N	09353889495	t	f	f	2025-08-03 15:10:24.625946+03:30
61		\N	09124112931	t	f	f	2025-08-06 12:30:18.578604+03:30
62		\N	09129642940	t	f	f	2025-08-06 23:23:35.340829+03:30
63		\N	09122180393	t	f	f	2025-08-07 13:08:03.107584+03:30
64		\N	09926262631	t	f	f	2025-08-10 15:47:50.325669+03:30
65		\N	09126542168	t	f	f	2025-08-10 15:51:31.937844+03:30
66		\N	09123962190	t	f	f	2025-08-12 15:15:05.80484+03:30
67		\N	09387797119	t	f	f	2025-08-16 15:47:19.285787+03:30
68		\N	09197150411	t	f	f	2025-08-17 12:25:31.402853+03:30
69		\N	09389855428	t	f	f	2025-08-17 13:12:38.478403+03:30
70		\N	09198384312	t	f	f	2025-08-18 11:44:49.94307+03:30
71		\N	09104206101	t	f	f	2025-08-18 11:49:52.950213+03:30
72		\N	09104206108	t	f	f	2025-08-18 11:51:44.294201+03:30
73		\N	09121620776	t	f	f	2025-08-23 12:12:11.162379+03:30
74		\N	09126095804	t	f	f	2025-08-25 17:43:01.166791+03:30
75		\N	09380584312	t	f	f	2025-08-27 14:42:31.706782+03:30
76		\N	09911578611	t	f	f	2025-09-02 16:02:12.88853+03:30
77		\N	09362363963	t	f	f	2025-09-06 11:47:16.456262+03:30
78		\N	09914433071	t	f	f	2025-09-08 16:34:48.449328+03:30
79		\N	09126033374	t	f	f	2025-09-25 09:15:47.013474+03:30
80		\N	09016032374	t	f	f	2025-09-25 09:17:22.120475+03:30
81		\N	09101470418	t	f	f	2025-10-08 10:42:34.319425+03:30
82		\N	09220660965	t	f	f	2025-10-08 13:40:17.327594+03:30
83		\N	09198564074	t	f	f	2025-10-09 12:41:58.049068+03:30
84		\N	09378331359	t	f	f	2025-10-18 13:31:23.813491+03:30
85		\N	09122510189	t	f	f	2025-10-18 17:47:13.085757+03:30
86		\N	09122780314	t	f	f	2025-10-19 14:21:47.3005+03:30
87		\N	09195139667	t	f	f	2025-10-19 16:23:47.993157+03:30
88		\N	09308401903	t	f	f	2025-10-26 10:27:16.201747+03:30
89		\N	09197153898	t	f	f	2025-10-28 15:39:19.698587+03:30
90		\N	09361953752	t	f	f	2025-10-29 16:19:20.653487+03:30
91		\N	09124966173	t	f	f	2025-11-01 12:14:51.100261+03:30
92		\N	09359560355	t	f	f	2025-11-01 15:57:46.409086+03:30
93		\N	09190671691	t	f	f	2025-11-02 11:43:27.787087+03:30
94		\N	09127126620	t	f	f	2025-11-03 15:43:50.936385+03:30
95		\N	09379655189	t	f	f	2025-11-06 10:25:43.263987+03:30
96		\N	09331109207	t	f	f	2025-11-06 10:54:29.769041+03:30
97		\N	09362096563	t	f	f	2025-11-06 11:32:11.917221+03:30
98		\N	09331855303	t	f	f	2025-11-08 10:48:09.618733+03:30
99		\N	09124241176	t	f	f	2025-11-08 16:19:04.506108+03:30
100		\N	09127691350	t	f	f	2025-11-08 16:42:34.838402+03:30
101		\N	09190990742	t	f	f	2025-11-10 15:25:45.520792+03:30
102		\N	09122366377	t	f	f	2025-11-11 11:59:59.720394+03:30
103		\N	09015130718	t	f	f	2025-11-11 13:33:38.575444+03:30
104		\N	09936476170	t	f	f	2025-11-11 14:53:42.597105+03:30
105		\N	09367557713	t	f	f	2025-11-12 15:28:58.582753+03:30
106		\N	09124432689	t	f	f	2025-11-13 13:03:48.692196+03:30
107		\N	09357485539	t	f	f	2025-11-13 13:37:02.161188+03:30
108		\N	09309352537	t	f	f	2025-11-23 12:18:55.851792+03:30
109		\N	09058149001	t	f	f	2025-11-24 19:37:48.369608+03:30
110		\N	09013899341	t	f	f	2025-11-27 14:00:34.722606+03:30
111		\N	09106066571	t	f	f	2025-12-01 16:01:33.553651+03:30
112		\N	09125060562	t	f	f	2025-12-03 14:43:04.434132+03:30
113		\N	09938999052	t	f	f	2025-12-07 12:50:15.634742+03:30
114		\N	09378181216	t	f	f	2025-12-07 13:33:51.699376+03:30
115		\N	09128693889	t	f	f	2025-12-07 13:42:48.328636+03:30
116		\N	09927699980	t	f	f	2025-12-09 09:38:26.718696+03:30
117		\N	09193200017	t	f	f	2025-12-15 14:19:27.773197+03:30
118		\N	09120654658	t	f	f	2025-12-15 14:51:25.496347+03:30
119		\N	09352659955	t	f	f	2025-12-15 16:08:01.989206+03:30
120		\N	09122751711	t	f	f	2025-12-18 13:28:35.764407+03:30
121		\N	09124543190	t	f	f	2025-12-18 14:17:06.657382+03:30
122		\N	09125700668	t	f	f	2025-12-21 14:44:17.181627+03:30
123		\N	09123226210	t	f	f	2025-12-22 13:48:31.854501+03:30
124		\N	09375936525	t	f	f	2025-12-27 11:16:12.202936+03:30
125		\N	09354029130	t	f	f	2025-12-28 16:01:51.413009+03:30
126		\N	09190150602	t	f	f	2025-12-28 16:03:11.023185+03:30
127		\N	09191373026	t	f	f	2026-01-04 12:22:25.496284+03:30
128		\N	09125854431	t	f	f	2026-01-04 12:56:34.531359+03:30
129		\N	09034964722	t	f	f	2026-01-05 17:09:05.172418+03:30
130		\N	09196369528	t	f	f	2026-01-18 15:35:34.160464+03:30
131		\N	09345936525	t	f	f	2026-01-18 17:16:16.316514+03:30
132		\N	09195189751	t	f	f	2026-01-25 11:19:09.872378+03:30
133		\N	09123791040	t	f	f	2026-01-27 16:59:21.849228+03:30
134		\N	09025565358	t	f	f	2026-01-31 13:25:34.169429+03:30
135		\N	09124944781	t	f	f	2026-02-10 15:29:07.050671+03:30
136		\N	09120583291	t	f	f	2026-02-16 16:44:23.921064+03:30
137		\N	09360584366	t	f	f	2026-02-19 13:03:19.7056+03:30
138		\N	09375060549	t	f	f	2026-02-23 16:12:04.96809+03:30
139		\N	09125613350	t	f	f	2026-02-24 13:27:30.042443+03:30
140		\N	09354009698	t	f	f	2026-02-25 10:46:38.861835+03:30
141		\N	09354096984	t	f	f	2026-02-25 10:47:04.39306+03:30
\.


--
-- Data for Name: accounts_profile; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_profile (id, first_name, last_name, mobile, verified_phone, created_at, last_login, user_id) FROM stdin;
12	سمیرا	لطفی	09121905070	t	2025-07-12 23:04:23.958266+03:30	2025-07-12 23:04:37.097883+03:30	12
13	کاربر تست	تست	09129129129	t	2025-07-13 07:38:51.102007+03:30	2025-07-13 07:39:00.343911+03:30	13
10	محمد	عطایی	09010879355	t	2025-07-12 13:45:27.225066+03:30	2025-07-12 18:08:50.944413+03:30	10
42	امین	حامدی	09198165036	t	2025-07-19 14:58:47.443253+03:30	2025-07-19 14:59:11.322456+03:30	42
29	حسن	شوشتری	09194050080	t	2025-07-14 16:36:59.80984+03:30	2025-07-14 16:37:07.906621+03:30	29
15	متین	مسلمی	09304334787	t	2025-07-13 13:14:36.575247+03:30	2025-07-13 13:14:44.364085+03:30	15
30	علی	نازپرور	09374146776	t	2025-07-14 16:39:25.17726+03:30	2025-07-14 16:39:38.092863+03:30	30
53	وی اسکارف	شعبه طوس	09371111790	t	2025-07-22 14:33:01.388465+03:30	2025-07-22 14:33:13.02643+03:30	53
31	مهراب	وظیفه	09190274051	t	2025-07-14 16:41:16.025643+03:30	2025-07-14 16:51:47.856627+03:30	31
5			09354386086	t	2025-07-10 20:32:59.767087+03:30	2025-07-10 20:33:11.281241+03:30	5
6			09125813422	f	2025-07-12 13:14:02.003544+03:30	\N	6
14	محمد	عطایی	09058536849	t	2025-07-13 09:20:03.818297+03:30	2025-07-14 15:22:42.720668+03:30	14
4			09123173137	t	2025-07-09 20:00:13.720244+03:30	2025-07-12 13:38:37.830307+03:30	4
21			09374931323	f	2025-07-13 16:43:33.944084+03:30	\N	21
19	Dotiscarf	نادعلیان	09379443929	t	2025-07-13 15:59:19.531584+03:30	2025-07-15 13:41:56.682441+03:30	19
23			09128590043	f	2025-07-13 21:44:08.781027+03:30	\N	23
24	ح	را	09128055498	t	2025-07-13 21:45:54.773527+03:30	2025-07-13 21:46:08.829747+03:30	24
11	شهرام	منتظری	09122126320	t	2025-07-12 18:18:24.973449+03:30	2025-07-12 18:18:48.361683+03:30	11
32	محمد	عطایی	09193769694	t	2025-07-15 08:54:45.988087+03:30	2025-07-15 08:54:53.358216+03:30	32
26	تست	تست	09129991111	t	2025-07-14 10:15:17.832076+03:30	2025-07-14 10:15:24.19439+03:30	26
27			09058536840	t	2025-07-14 10:21:53.628345+03:30	2025-07-14 10:22:04.281122+03:30	27
54	متین	فراهانی	09222883935	t	2025-07-23 15:36:55.242548+03:30	2025-07-23 15:37:04.020418+03:30	54
55			09000000000	f	2025-07-24 04:07:18.696062+03:30	\N	55
37	حسام	پیروی	09124845715	t	2025-07-16 15:13:50.600111+03:30	2025-07-16 15:14:01.571545+03:30	37
3	سینا	منتظری	09017083025	t	2025-07-09 18:11:10.940853+03:30	2025-07-20 21:25:48.83344+03:30	3
38		مجدزاده	09120575008	t	2025-07-16 15:46:28.379162+03:30	2025-07-16 15:49:22.061458+03:30	38
48			09125381968	t	2025-07-21 10:15:04.171918+03:30	2025-07-21 10:15:16.31185+03:30	48
43	جمال	نوروزی	09129517310	t	2025-07-19 15:58:23.768267+03:30	2025-07-27 15:34:07.564211+03:30	43
52	شایان	حصارکی	09128453508	t	2025-07-22 12:35:46.002464+03:30	2025-07-22 12:35:53.407083+03:30	52
57	م	كاشانى	09351602600	t	2025-07-27 16:52:17.664341+03:30	2025-07-27 16:59:50.640005+03:30	57
66	پیمان	جمشیدی	09123962190	t	2025-08-12 15:15:05.80645+03:30	2025-08-16 12:50:24.897498+03:30	66
36	بهاره	ابراهیمی	09964743631	t	2025-07-16 14:12:05.893562+03:30	2025-07-29 10:03:30.943661+03:30	36
75	مونا	همایونی	09380584312	t	2025-08-27 14:42:31.708492+03:30	2025-08-27 14:42:53.630142+03:30	75
72	مینا	خانی	09104206108	t	2025-08-18 11:51:44.295599+03:30	2025-08-18 11:51:56.812597+03:30	72
58	مهدی	اللهیاری	09120891582	t	2025-07-30 11:16:53.859046+03:30	2025-07-30 11:17:17.69392+03:30	58
59			09397173975	f	2025-08-02 14:03:57.911377+03:30	\N	59
60	محمدامین	یاری زاده	09353889495	t	2025-08-03 15:10:24.6274+03:30	2025-08-03 15:11:23.955889+03:30	60
62	رضا	نادری	09129642940	t	2025-08-06 23:23:35.342574+03:30	2025-08-07 12:00:36.769926+03:30	62
77	رها	محمدی	09362363963	t	2025-09-06 11:47:16.458152+03:30	2025-09-16 11:17:32.296965+03:30	77
63	توحید	محمدی	09122180393	t	2025-08-07 13:08:03.109834+03:30	2025-08-07 13:08:18.774786+03:30	63
20	محمدامین	گرامی فرد	09356666508	t	2025-07-13 16:34:11.207357+03:30	2025-07-19 16:26:58.528034+03:30	20
69			09389855428	f	2025-08-17 13:12:38.479978+03:30	\N	69
28	هادی	دماوندی	09379855428	t	2025-07-14 16:02:57.187761+03:30	2025-08-17 13:14:31.994702+03:30	28
47	محمد	باقری	09121258099	t	2025-07-21 10:08:01.266763+03:30	2025-07-21 10:15:55.39342+03:30	47
71			09104206101	f	2025-08-18 11:49:52.952992+03:30	\N	71
22	محمد	اسدالهی	09374831323	t	2025-07-13 16:44:41.793405+03:30	2025-09-15 12:08:08.901162+03:30	22
70	مونا	همایونی	09198384312	t	2025-08-18 11:44:49.94478+03:30	2025-08-27 15:06:58.823088+03:30	70
78	امین	رحیمی	09914433071	t	2025-09-08 16:34:48.451102+03:30	2025-09-08 16:38:16.609893+03:30	78
49	مرتضی	ترابی طبالوندانی	09361618830	t	2025-07-21 21:07:31.174595+03:30	2025-07-21 21:07:55.76482+03:30	49
80			09016032374	f	2025-09-25 09:17:22.122355+03:30	\N	80
50	محمد مهدی	طفلا	09304252826	t	2025-07-22 09:43:33.710483+03:30	2025-09-28 17:05:55.842191+03:30	50
2	ادمین	پکرو یار	09128134229	t	2025-07-09 10:41:23.797402+03:30	2026-01-18 15:50:52.549118+03:30	2
39	تورج	دهقانی	09122367020	t	2025-07-19 12:11:40.323975+03:30	2025-10-06 16:48:20.258666+03:30	39
16	sobhan	montazeri	09359560325	t	2025-07-13 14:05:46.909402+03:30	2025-11-29 15:10:14.269924+03:30	16
81	فرهاد	خراسانی	09101470418	t	2025-10-08 10:42:34.345123+03:30	2025-10-08 10:42:42.88204+03:30	81
46	امیر حسین	فارسی	09031876167	t	2025-07-20 14:35:46.094487+03:30	2025-09-16 13:33:09.717574+03:30	46
79	محمدرضا	محامی	09126033374	t	2025-09-25 09:15:47.017037+03:30	2025-12-01 16:46:27.658895+03:30	79
83	امیر	هاشی	09198564074	t	2025-10-09 12:41:58.053877+03:30	2025-10-14 13:35:44.77873+03:30	83
65	جاوید	جاوید	09126542168	t	2025-08-10 15:51:31.939657+03:30	2026-02-07 15:41:22.650201+03:30	65
1	محمدرضا	هرندی	09125949514	t	2025-07-09 10:41:23.789877+03:30	2025-11-11 08:46:10.810289+03:30	1
40	طاهر	طلوع دل	09121969574	t	2025-07-19 13:08:39.915138+03:30	2025-10-12 15:51:43.053483+03:30	40
73	مهدی	طلوعی	09121620776	t	2025-08-23 12:12:11.165097+03:30	2025-12-13 12:40:22.535024+03:30	73
84	علیرضا	شاهرضایی	09378331359	t	2025-10-18 13:31:23.817194+03:30	2025-10-18 13:31:45.132067+03:30	84
85	مهدی‌	محمودی	09122510189	t	2025-10-18 17:47:13.089962+03:30	2025-10-18 17:47:24.541816+03:30	85
25	علی	باقریان	09123442137	t	2025-07-13 22:25:10.133689+03:30	2025-10-23 15:04:06.013705+03:30	25
86	محمدرضا	ندافی	09122780314	t	2025-10-19 14:21:47.304154+03:30	2025-10-19 14:22:02.803328+03:30	86
68	یوسف	عیدپور	09197150411	t	2025-08-17 12:25:31.406519+03:30	2025-12-10 09:42:54.63215+03:30	68
87	عباس	حسین زاده	09195139667	t	2025-10-19 16:23:47.997294+03:30	2025-10-19 16:23:58.61592+03:30	87
17	لومیکا	محمدی	09370006606	t	2025-07-13 14:15:32.890406+03:30	2026-02-09 15:22:41.529707+03:30	17
56	محمد امین	امینی	09122984547	t	2025-07-24 12:11:54.400354+03:30	2025-12-03 14:53:55.559336+03:30	56
64	جاوید	جاوید	09926262631	t	2025-08-10 15:47:50.328631+03:30	2025-11-23 18:14:40.48212+03:30	64
82	پارسا	اسلامی	09220660965	t	2025-10-08 13:40:17.331658+03:30	2026-01-25 14:01:51.576956+03:30	82
34	محمد	عطایی	09929775271	t	2025-07-16 09:01:25.84431+03:30	2025-11-12 15:17:20.555102+03:30	34
18	مهدی	خدادادی	09125038723	t	2025-07-13 15:52:54.000091+03:30	2025-11-12 16:53:56.040761+03:30	18
44	امیر	معتمدی	09121799153	t	2025-07-19 16:29:02.233975+03:30	2025-11-25 16:23:04.60005+03:30	44
45	امین	شعفی	09192349690	t	2025-07-20 13:10:58.205613+03:30	2025-12-08 13:22:40.772589+03:30	45
74	امید	منتظری	09126095804	t	2025-08-25 17:43:01.16831+03:30	2025-08-25 17:44:43.586784+03:30	74
35	میثم	جامه بزرگ	09121055786	t	2025-07-16 11:41:07.204558+03:30	2025-12-02 13:51:18.036661+03:30	35
41	میثم	زارعیتبار	09372535990	t	2025-07-19 13:12:32.475699+03:30	2026-02-16 15:20:42.640054+03:30	41
51	شایان	حصارکی	09370353968	t	2025-07-22 12:34:14.104724+03:30	2026-02-26 13:16:31.042037+03:30	51
33	حسین	نادری	09127268468	t	2025-07-15 14:53:26.51019+03:30	2026-02-16 15:22:18.828575+03:30	33
61	بهنام	بیابانی	09124112931	t	2025-08-06 12:30:18.586257+03:30	2025-12-11 13:39:43.581597+03:30	61
67	Aysa	Scarf	09387797119	t	2025-08-16 15:47:19.287517+03:30	2025-12-22 16:40:21.151094+03:30	67
89	فرزاد	جوانمرد	09197153898	t	2025-10-28 15:39:19.702609+03:30	2025-10-28 15:41:31.902879+03:30	89
109	علی	صالی	09058149001	t	2025-11-24 19:37:48.371968+03:30	2025-11-24 19:37:57.530401+03:30	109
128	مرتضی	خودی	09125854431	t	2026-01-04 12:56:34.53599+03:30	2026-01-04 12:56:51.843738+03:30	128
88	مجتبی	برهانی	09308401903	t	2025-10-26 10:27:16.208655+03:30	2025-10-26 10:27:26.883734+03:30	88
110	میلاد	نامدار	09013899341	t	2025-11-27 14:00:34.725374+03:30	2025-11-27 14:00:51.967419+03:30	110
96	محمد رضا	خلیلی	09331109207	t	2025-11-06 10:54:29.773013+03:30	2026-02-22 13:54:11.064028+03:30	96
129	فراز	معیری	09034964722	t	2026-01-05 17:09:05.178421+03:30	2026-01-05 17:09:19.684137+03:30	129
117	وحید	چهرقانی	09193200017	t	2025-12-15 14:19:27.775839+03:30	2025-12-15 14:28:47.039991+03:30	117
111	بردیا	فدوی	09106066571	t	2025-12-01 16:01:33.556088+03:30	2025-12-01 16:03:17.147111+03:30	111
92			09359560355	f	2025-11-01 15:57:46.414316+03:30	\N	92
113	محمد جواد	باقری	09938999052	t	2025-12-07 12:50:15.637119+03:30	2026-02-08 14:53:31.397877+03:30	113
112	سید محمود	بزازی	09125060562	t	2025-12-03 14:43:04.436448+03:30	2025-12-03 14:43:23.516773+03:30	112
118	محمد	ماهرخ	09120654658	t	2025-12-15 14:51:25.498772+03:30	2025-12-15 14:51:34.988074+03:30	118
94	افشین	ضیا	09127126620	t	2025-11-03 15:43:50.93966+03:30	2025-11-03 15:45:51.32117+03:30	94
108	محمود	عطایی	09309352537	t	2025-11-23 12:18:55.855791+03:30	2025-11-23 12:25:21.221055+03:30	108
95	سهیل	یکل	09379655189	t	2025-11-06 10:25:43.267038+03:30	2025-11-06 10:26:06.457978+03:30	95
97	سیدعباس	نیاکیانی طهرانی	09362096563	t	2025-11-06 11:32:11.92408+03:30	2025-11-06 11:32:32.337061+03:30	97
98	احمد	عبدپورخزینه	09331855303	t	2025-11-08 10:48:09.622333+03:30	2025-11-08 10:48:17.327517+03:30	98
131			09345936525	f	2026-01-18 17:16:16.319262+03:30	\N	131
114	ابولفضل	آقانژاد	09378181216	t	2025-12-07 13:33:51.701483+03:30	2025-12-07 13:34:07.869163+03:30	114
138	حسام	حیدری	09375060549	t	2026-02-23 16:12:04.972239+03:30	2026-02-23 16:13:01.920519+03:30	138
99	احسان	کریمی	09124241176	t	2025-11-08 16:19:04.523966+03:30	2025-11-08 16:26:23.286412+03:30	99
124	مهدی	امیری	09375936525	t	2025-12-27 11:16:12.206921+03:30	2026-01-18 17:16:47.139309+03:30	124
100	علیرضا	بایرامی	09127691350	t	2025-11-08 16:42:34.842018+03:30	2025-11-08 16:42:47.744303+03:30	100
101	علیرضا	ربیعی	09190990742	t	2025-11-10 15:25:45.524919+03:30	2025-11-10 15:26:03.778413+03:30	101
130	وحید	نظری	09196369528	t	2026-01-18 15:35:34.162748+03:30	2026-02-09 12:10:12.029885+03:30	130
102	احسان	میرهدایتی	09122366377	t	2025-11-11 11:59:59.725752+03:30	2025-11-11 12:00:09.702795+03:30	102
103	حسین	صندید	09015130718	t	2025-11-11 13:33:38.582097+03:30	2025-11-11 13:33:53.159932+03:30	103
104			09936476170	f	2025-11-11 14:53:42.600031+03:30	\N	104
105	مهران	رجبی	09367557713	t	2025-11-12 15:28:58.585242+03:30	2025-11-12 15:29:12.968989+03:30	105
90	فرشاد	استاجی	09361953752	t	2025-10-29 16:19:20.690085+03:30	2025-11-12 16:20:32.697313+03:30	90
120	جمید	هاشمی	09122751711	t	2025-12-18 13:28:35.768142+03:30	2025-12-18 13:29:13.542438+03:30	120
139	Hossein	sani	09125613350	t	2026-02-24 13:27:30.05124+03:30	2026-02-24 13:27:42.133419+03:30	139
140			09354009698	f	2026-02-25 10:46:38.86926+03:30	\N	140
121	محمد	حیدری	09124543190	t	2025-12-18 14:17:06.662735+03:30	2025-12-18 14:17:18.2262+03:30	121
107	احسان	صالحی	09357485539	t	2025-11-13 13:37:02.163867+03:30	2025-11-13 13:38:23.028908+03:30	107
93	محمد علی	نعلچی	09190671691	t	2025-11-02 11:43:27.791321+03:30	2025-12-18 20:15:46.162231+03:30	93
91	محسن	راثی	09124966173	t	2025-11-01 12:14:51.103777+03:30	2025-11-13 13:58:55.06944+03:30	91
122	امیر	مشهدی	09125700668	t	2025-12-21 14:44:17.186335+03:30	2026-02-14 15:52:11.634978+03:30	122
76	مهدی	سمیعی	09911578611	t	2025-09-02 16:02:12.890745+03:30	2025-12-24 16:30:17.174873+03:30	76
141	سعید	کلاته	09354096984	t	2026-02-25 10:47:04.3967+03:30	2026-02-25 10:47:23.287291+03:30	141
135	علی	شبدینی	09124944781	t	2026-02-10 15:29:07.05468+03:30	2026-02-15 14:49:26.513213+03:30	135
106	محمد	شجاعی	09124432689	t	2025-11-13 13:03:48.695014+03:30	2026-02-25 15:07:24.976014+03:30	106
136	علی	قریشی	09120583291	t	2026-02-16 16:44:23.925127+03:30	2026-02-16 16:44:39.032957+03:30	136
133	وحید	بابک	09123791040	t	2026-01-27 16:59:21.853869+03:30	2026-02-16 20:04:49.877996+03:30	133
134	ساسان	اسدی	09025565358	t	2026-01-31 13:25:34.175652+03:30	2026-01-31 13:25:55.768906+03:30	134
125			09354029130	f	2025-12-28 16:01:51.41697+03:30	\N	125
126			09190150602	f	2025-12-28 16:03:11.025743+03:30	\N	126
119	بهروز	رحمانی	09352659955	t	2025-12-15 16:08:01.992233+03:30	2026-02-17 10:45:53.79407+03:30	119
115	انیس	اربابی	09128693889	t	2025-12-07 13:42:48.330845+03:30	2026-02-17 14:21:37.293295+03:30	115
127	امید	افچنگی	09191373026	t	2026-01-04 12:22:25.499085+03:30	2026-01-04 12:22:51.839196+03:30	127
123	حمید	یوسفی	09123226210	t	2025-12-22 13:48:31.857703+03:30	2026-02-17 16:32:31.303093+03:30	123
116	محمود	عطایی	09927699980	t	2025-12-09 09:38:26.7219+03:30	2026-03-14 22:42:10.43266+03:30	116
137	جاوید	رضایی	09360584366	t	2026-02-19 13:03:19.70932+03:30	2026-02-19 13:03:25.975874+03:30	137
132	احسان	علیشاهی	09195189751	t	2026-01-25 11:19:09.877635+03:30	2026-02-07 16:03:12.774215+03:30	132
\.


--
-- Data for Name: accounts_profile_roles; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_profile_roles (id, profile_id, role_id) FROM stdin;
1	1	3
2	1	2
3	2	3
4	2	2
5	1	1
6	2	1
7	3	1
8	4	1
9	5	1
12	10	2
14	10	1
15	11	1
16	12	1
17	13	1
19	14	2
20	15	1
22	17	1
23	18	1
24	19	1
25	20	1
26	22	1
27	24	1
28	25	1
29	14	1
30	26	1
31	27	1
33	29	1
34	30	1
35	31	1
37	32	2
38	33	1
39	34	1
40	34	2
41	35	1
42	36	1
43	37	1
44	38	1
45	28	1
46	39	1
47	40	1
48	41	1
49	42	1
50	43	1
51	44	1
52	45	1
53	46	1
54	47	1
55	48	1
56	49	1
57	50	1
58	3	3
59	3	2
60	51	1
61	52	1
62	53	1
63	54	1
64	56	1
65	57	1
66	58	1
67	60	1
68	61	1
69	62	1
70	63	1
71	64	1
72	65	1
73	66	1
74	67	1
75	68	1
76	70	1
77	72	1
78	73	1
79	74	1
80	75	1
81	76	1
82	77	1
83	78	1
84	79	1
85	81	1
86	82	1
87	83	1
88	84	1
89	85	1
90	86	1
91	87	1
92	88	1
93	89	1
94	90	1
95	91	1
96	93	1
97	94	1
98	95	1
99	96	1
100	97	1
101	98	1
102	99	1
103	100	1
104	101	1
105	102	1
106	103	1
107	105	1
108	106	1
109	107	1
111	108	2
112	108	1
113	16	3
114	11	3
115	16	1
116	16	2
117	109	1
118	110	1
119	111	1
120	112	1
121	113	1
122	114	1
123	115	1
124	116	1
125	116	2
126	117	1
127	118	1
128	119	1
129	120	1
130	121	1
131	122	1
132	123	1
133	124	1
135	127	1
136	128	1
137	126	1
138	125	1
139	129	1
140	130	1
141	132	1
142	133	1
143	134	1
144	135	1
145	136	1
146	137	1
147	138	1
148	139	1
149	141	1
\.


--
-- Data for Name: accounts_role; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_role (id, name) FROM stdin;
1	Customer
2	Collector
3	Admin
\.


--
-- Data for Name: accounts_transaction; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_transaction (id, amount, transaction_type, description, created_at, wallet_balance_id) FROM stdin;
1	-3000.00	payment	پرداخت سفارش 1	2025-07-09 11:33:24.717552+03:30	1
2	-3000.00	payment	پرداخت سفارش 2	2025-07-09 17:01:36.743384+03:30	3
3	-8000.00	payment	پرداخت سفارش 3	2025-07-09 18:21:07.365538+03:30	3
4	-2000.00	payment	پرداخت سفارش 4	2025-07-09 20:09:41.594084+03:30	3
5	-3000.00	payment	پرداخت سفارش 5	2025-07-09 22:45:42.408145+03:30	3
6	-4000.00	payment	پرداخت سفارش 6	2025-07-10 17:11:45.139368+03:30	1
7	-3000.00	payment	پرداخت سفارش 7	2025-07-12 12:50:22.146125+03:30	1
8	-3000.00	payment	پرداخت سفارش 8	2025-07-12 12:51:10.491083+03:30	1
9	-10000.00	payment	پرداخت سفارش 9	2025-07-12 13:04:14.440456+03:30	1
10	-15000.00	payment	پرداخت سفارش 10	2025-07-12 13:16:24.644076+03:30	3
11	-70000.00	payment	پرداخت سفارش 11	2025-07-12 13:27:04.250076+03:30	3
12	-10000.00	payment	پرداخت سفارش 12	2025-07-12 13:31:13.284646+03:30	3
13	-80000.00	payment	پرداخت سفارش 13	2025-07-12 13:47:10.120407+03:30	7
14	-185000.00	payment	پرداخت سفارش 14	2025-07-12 14:01:30.860691+03:30	7
15	-15000.00	payment	پرداخت سفارش 15	2025-07-12 15:40:20.04203+03:30	3
16	-80000.00	payment	پرداخت سفارش 16	2025-07-12 15:49:53.611688+03:30	1
17	-115000.00	payment	پرداخت سفارش 17	2025-07-12 16:03:30.087695+03:30	1
18	-10000.00	payment	پرداخت سفارش 18	2025-07-12 16:13:10.78928+03:30	3
19	-10000.00	payment	پرداخت سفارش 19	2025-07-12 16:15:19.149868+03:30	3
20	-10000.00	payment	پرداخت سفارش 20	2025-07-12 16:51:39.547791+03:30	3
21	-180000.00	payment	پرداخت سفارش 21	2025-07-12 18:30:04.708169+03:30	13
22	-10000.00	payment	پرداخت سفارش 22	2025-07-13 07:43:17.442043+03:30	17
23	-10000.00	payment	پرداخت سفارش 23	2025-07-13 09:22:29.601468+03:30	3
24	-10000.00	payment	پرداخت سفارش 24	2025-07-13 09:25:42.393942+03:30	3
25	-5000.00	payment	پرداخت سفارش 25	2025-07-13 14:18:38.410628+03:30	25
26	-10000.00	payment	پرداخت سفارش 27	2025-07-13 14:29:33.520544+03:30	1
27	-5000.00	payment	پرداخت سفارش 28	2025-07-13 14:41:06.732273+03:30	25
28	-15000.00	payment	پرداخت سفارش 29	2025-07-13 16:00:52.630187+03:30	27
29	-10000.00	payment	پرداخت سفارش 30	2025-07-13 16:01:21.85964+03:30	29
30	-10000.00	payment	پرداخت سفارش 31	2025-07-13 16:37:58.195224+03:30	31
31	-5000.00	payment	پرداخت سفارش 32	2025-07-13 16:48:11.826287+03:30	33
32	-10000.00	payment	پرداخت سفارش 33	2025-07-14 14:39:46.225777+03:30	3
33	-5000.00	payment	پرداخت سفارش 34	2025-07-14 15:16:26.038636+03:30	25
34	-15000.00	payment	پرداخت سفارش 35	2025-07-14 15:16:41.406422+03:30	25
35	-10000.00	payment	پرداخت سفارش 36	2025-07-14 15:18:19.402008+03:30	3
36	-10000.00	payment	پرداخت سفارش 37	2025-07-14 15:27:37.317097+03:30	3
37	-10000.00	payment	پرداخت سفارش 38	2025-07-14 15:29:51.189909+03:30	3
38	-5000.00	payment	پرداخت سفارش 39	2025-07-14 16:37:58.041723+03:30	44
39	-70000.00	payment	پرداخت سفارش 40	2025-07-14 16:45:58.148984+03:30	48
40	-5000.00	payment	پرداخت سفارش 41	2025-07-14 17:08:01.951371+03:30	37
41	-35000.00	payment	پرداخت سفارش 42	2025-07-14 17:10:18.709495+03:30	37
42	-5000.00	payment	پرداخت سفارش 43	2025-07-15 13:42:25.38866+03:30	29
43	-5000.00	payment	پرداخت سفارش 44	2025-07-15 14:41:51.621974+03:30	25
44	-5000.00	payment	پرداخت سفارش 45	2025-07-15 14:54:50.879785+03:30	52
45	-10000.00	payment	پرداخت سفارش 46	2025-07-15 15:26:27.134137+03:30	44
46	-5000.00	payment	پرداخت سفارش 47	2025-07-15 17:06:58.481214+03:30	29
47	-15000.00	payment	پرداخت سفارش 48	2025-07-15 17:30:06.373619+03:30	37
48	-5000.00	payment	پرداخت سفارش 49	2025-07-15 17:37:19.727851+03:30	37
49	-15000.00	payment	پرداخت سفارش 50	2025-07-16 11:43:51.228989+03:30	56
50	-70000.00	payment	پرداخت سفارش 51	2025-07-16 14:15:16.335104+03:30	58
51	-5000.00	payment	پرداخت سفارش 52	2025-07-16 14:48:29.82011+03:30	44
52	-5000.00	payment	پرداخت سفارش 53	2025-07-16 15:00:32.633123+03:30	25
53	-5000.00	payment	پرداخت سفارش 54	2025-07-16 15:16:00.116158+03:30	60
54	-20000.00	payment	پرداخت سفارش 55	2025-07-16 17:12:51.559994+03:30	37
55	-25000.00	payment	پرداخت سفارش 56	2025-07-16 17:14:12.868005+03:30	37
56	-5000.00	payment	پرداخت سفارش 57	2025-07-16 17:23:01.41596+03:30	37
57	-10000.00	payment	پرداخت سفارش 58	2025-07-17 10:11:01.73101+03:30	25
58	-10000.00	payment	پرداخت سفارش 59	2025-07-17 10:18:52.810325+03:30	48
59	-5000.00	payment	پرداخت سفارش 60	2025-07-17 10:25:16.936576+03:30	48
60	-10000.00	payment	پرداخت سفارش 61	2025-07-17 12:21:45.667493+03:30	64
61	-35000.00	payment	پرداخت سفارش 62	2025-07-17 12:49:15.885434+03:30	37
62	-5000.00	payment	پرداخت سفارش 63	2025-07-17 12:51:03.015157+03:30	37
63	-10000.00	payment	پرداخت سفارش 64	2025-07-17 13:26:33.744355+03:30	44
64	-30000.00	payment	پرداخت سفارش 65	2025-07-19 10:07:31.396465+03:30	52
65	-10000.00	payment	پرداخت سفارش 66	2025-07-19 11:52:16.804865+03:30	44
66	-15000.00	payment	پرداخت سفارش 67	2025-07-19 12:15:39.582639+03:30	66
67	-5000.00	payment	پرداخت سفارش 68	2025-07-19 13:13:01.828108+03:30	68
68	-5000.00	payment	پرداخت سفارش 69	2025-07-19 13:17:17.705787+03:30	70
69	-5000.00	payment	پرداخت سفارش 70	2025-07-19 14:18:07.317103+03:30	44
70	-5000.00	payment	پرداخت سفارش 71	2025-07-19 15:01:24.794706+03:30	72
71	-5000.00	payment	پرداخت سفارش 72	2025-07-19 15:23:02.35075+03:30	62
72	-5000.00	payment	پرداخت سفارش 73	2025-07-19 15:31:23.39271+03:30	25
73	-30000.00	payment	پرداخت سفارش 74	2025-07-19 16:10:31.838921+03:30	74
74	-10000.00	payment	پرداخت سفارش 75	2025-07-19 16:28:02.84083+03:30	31
75	-120000.00	payment	پرداخت سفارش 76	2025-07-19 16:34:14.878696+03:30	64
76	-120000.00	payment	پرداخت سفارش 77	2025-07-19 16:35:15.834259+03:30	64
77	-110000.00	payment	پرداخت سفارش 78	2025-07-19 16:52:19.537588+03:30	58
78	-15000.00	payment	پرداخت سفارش 79	2025-07-19 17:25:08.003167+03:30	37
79	-30000.00	payment	پرداخت سفارش 80	2025-07-19 17:36:22.766863+03:30	37
80	-5000.00	payment	پرداخت سفارش 81	2025-07-20 11:31:39.802509+03:30	56
81	-5000.00	payment	پرداخت سفارش 82	2025-07-20 12:56:21.499413+03:30	56
82	-5000.00	payment	پرداخت سفارش 83	2025-07-20 14:33:36.555633+03:30	25
83	-5000.00	payment	پرداخت سفارش 84	2025-07-20 14:33:53.583425+03:30	25
84	-5000.00	payment	پرداخت سفارش 85	2025-07-20 14:39:40.207367+03:30	80
85	-5000.00	payment	پرداخت سفارش 86	2025-07-20 15:41:36.306483+03:30	68
86	-35000.00	payment	پرداخت سفارش 87	2025-07-20 16:49:27.37095+03:30	37
87	-5000.00	payment	پرداخت سفارش 88	2025-07-20 16:56:51.7594+03:30	37
88	-5000.00	payment	پرداخت سفارش 89	2025-07-21 10:17:14.511924+03:30	82
89	-5000.00	payment	پرداخت سفارش 90	2025-07-21 13:17:40.771636+03:30	68
90	-5000.00	payment	پرداخت سفارش 91	2025-07-21 14:41:14.607491+03:30	44
91	-35000.00	payment	پرداخت سفارش 92	2025-07-21 17:22:48.4765+03:30	37
92	-5000.00	payment	پرداخت سفارش 93	2025-07-22 12:04:28.365894+03:30	27
93	-5000.00	payment	پرداخت سفارش 94	2025-07-22 12:38:03.89002+03:30	92
94	-10000.00	payment	پرداخت سفارش 95	2025-07-22 14:35:37.025831+03:30	94
95	-5000.00	payment	پرداخت سفارش 96	2025-07-22 14:56:40.526189+03:30	29
96	-5000.00	payment	پرداخت سفارش 97	2025-07-22 15:12:22.165539+03:30	66
97	-10000.00	payment	پرداخت سفارش 98	2025-07-22 16:34:24.292367+03:30	44
98	-10000.00	payment	پرداخت سفارش 99	2025-07-22 17:28:43.356606+03:30	76
99	-10000.00	payment	پرداخت سفارش 100	2025-07-23 12:37:27.177102+03:30	78
100	-10000.00	payment	پرداخت سفارش 101	2025-07-23 12:47:22.093627+03:30	78
101	-70000.00	payment	پرداخت سفارش 102	2025-07-23 13:48:34.025687+03:30	58
102	-10000.00	payment	پرداخت سفارش 103	2025-07-23 14:05:43.318964+03:30	25
103	-10000.00	payment	پرداخت سفارش 104	2025-07-23 14:34:59.77158+03:30	52
104	-5000.00	payment	پرداخت سفارش 105	2025-07-23 15:09:15.52576+03:30	44
105	-10000.00	payment	پرداخت سفارش 106	2025-07-23 16:00:57.838923+03:30	96
106	-20000.00	payment	پرداخت سفارش 107	2025-07-23 16:12:08.756527+03:30	76
107	-10000.00	payment	پرداخت سفارش 108	2025-07-23 16:42:47.259292+03:30	37
108	-35000.00	payment	پرداخت سفارش 109	2025-07-23 16:43:45.802897+03:30	37
109	-5000.00	payment	پرداخت سفارش 110	2025-07-24 09:32:46.423284+03:30	25
110	-5000.00	payment	پرداخت سفارش 111	2025-07-24 11:07:12.368378+03:30	31
111	-5000.00	payment	پرداخت سفارش 112	2025-07-24 11:42:39.282118+03:30	66
112	-5000.00	payment	پرداخت سفارش 113	2025-07-24 11:55:09.750684+03:30	27
113	-5000.00	payment	پرداخت سفارش 114	2025-07-24 12:13:28.253207+03:30	98
114	-5000.00	payment	پرداخت سفارش 115	2025-07-24 12:16:37.336725+03:30	25
115	-5000.00	payment	پرداخت سفارش 116	2025-07-24 12:19:09.175603+03:30	44
116	-20000.00	payment	پرداخت سفارش 117	2025-07-24 13:26:32.501285+03:30	37
117	-5000.00	payment	پرداخت سفارش 118	2025-07-24 13:30:23.482602+03:30	25
118	-10000.00	payment	پرداخت سفارش 119	2025-07-26 09:54:32.771336+03:30	3
119	-5000.00	payment	پرداخت سفارش 120	2025-07-26 11:54:39.509277+03:30	56
120	-5000.00	payment	پرداخت سفارش 121	2025-07-26 14:26:41.942382+03:30	44
121	-20000.00	payment	پرداخت سفارش 122	2025-07-26 15:27:21.513112+03:30	76
122	-5000.00	payment	پرداخت سفارش 123	2025-07-26 15:33:55.82769+03:30	25
123	-5000.00	payment	پرداخت سفارش 124	2025-07-26 15:34:11.145242+03:30	25
124	-5000.00	payment	پرداخت سفارش 125	2025-07-26 15:41:38.216084+03:30	29
125	-10000.00	payment	پرداخت سفارش 126	2025-07-26 15:57:01.620881+03:30	52
126	-30000.00	payment	پرداخت سفارش 127	2025-07-26 17:45:38.354212+03:30	37
127	-70000.00	payment	پرداخت سفارش 128	2025-07-26 17:46:17.909878+03:30	37
128	-5000.00	payment	پرداخت سفارش 129	2025-07-27 13:13:57.013551+03:30	44
129	-5000.00	payment	پرداخت سفارش 130	2025-07-27 14:39:00.866934+03:30	44
130	-10000.00	payment	پرداخت سفارش 131	2025-07-27 15:33:23.780659+03:30	25
131	-5000.00	payment	پرداخت سفارش 132	2025-07-27 15:37:46.402565+03:30	74
132	-15000.00	payment	پرداخت سفارش 133	2025-07-27 17:02:41.301516+03:30	100
133	-15000.00	payment	پرداخت سفارش 134	2025-07-27 18:10:20.155983+03:30	37
134	-35000.00	payment	پرداخت سفارش 135	2025-07-27 18:18:00.007634+03:30	37
135	-15000.00	payment	پرداخت سفارش 136	2025-07-28 16:08:41.203784+03:30	52
136	-10000.00	payment	پرداخت سفارش 137	2025-07-28 16:47:45.942647+03:30	88
137	-10000.00	payment	پرداخت سفارش 138	2025-07-28 17:32:09.237871+03:30	3
138	-5000.00	payment	پرداخت سفارش 139	2025-07-28 17:55:32.729135+03:30	37
139	-5000.00	payment	پرداخت سفارش 140	2025-07-28 17:57:51.688277+03:30	37
140	-15000.00	payment	پرداخت سفارش 141	2025-07-29 09:01:34.001526+03:30	3
141	-70000.00	payment	پرداخت سفارش 142	2025-07-29 10:04:02.259619+03:30	58
142	-5000.00	payment	پرداخت سفارش 143	2025-07-29 12:21:01.005518+03:30	44
143	-5000.00	payment	پرداخت سفارش 144	2025-07-29 12:44:37.10241+03:30	100
144	-5000.00	payment	پرداخت سفارش 145	2025-07-29 14:21:54.661915+03:30	56
145	-10000.00	payment	پرداخت سفارش 146	2025-07-29 16:18:35.887576+03:30	76
146	-5000.00	payment	پرداخت سفارش 147	2025-07-29 16:23:08.330544+03:30	25
147	-5000.00	payment	پرداخت سفارش 148	2025-07-29 16:26:06.895223+03:30	31
148	-5000.00	payment	پرداخت سفارش 149	2025-07-29 16:29:58.452049+03:30	48
149	-25000.00	payment	پرداخت سفارش 150	2025-07-29 17:16:37.314937+03:30	52
150	-25000.00	payment	پرداخت سفارش 151	2025-07-29 17:57:49.361245+03:30	37
151	-5000.00	payment	پرداخت سفارش 152	2025-07-29 18:00:13.049208+03:30	37
152	-10000.00	payment	پرداخت سفارش 153	2025-07-30 11:19:47.60898+03:30	102
153	-10000.00	payment	پرداخت سفارش 154	2025-07-30 14:10:33.181611+03:30	48
154	-20000.00	payment	پرداخت سفارش 155	2025-07-30 14:40:57.513939+03:30	25
155	-35000.00	payment	پرداخت سفارش 156	2025-07-30 16:00:56.973267+03:30	37
156	-5000.00	payment	پرداخت سفارش 157	2025-07-30 16:01:14.696757+03:30	37
157	-5000.00	payment	پرداخت سفارش 158	2025-07-30 16:29:57.466145+03:30	44
158	-5000.00	payment	پرداخت سفارش 159	2025-07-30 16:56:15.703606+03:30	52
159	-110000.00	payment	پرداخت سفارش 160	2025-07-31 12:12:49.933476+03:30	58
160	-5000.00	payment	پرداخت سفارش 161	2025-07-31 12:18:56.704846+03:30	44
161	-5000.00	payment	پرداخت سفارش 162	2025-07-31 12:24:10.331986+03:30	70
162	-10000.00	payment	پرداخت سفارش 163	2025-07-31 12:54:47.332168+03:30	31
163	-15000.00	payment	پرداخت سفارش 164	2025-07-31 14:29:52.020831+03:30	37
164	-5000.00	payment	پرداخت سفارش 165	2025-08-02 11:41:43.562197+03:30	44
165	-5000.00	payment	پرداخت سفارش 166	2025-08-02 16:10:00.485543+03:30	100
166	-10000.00	payment	پرداخت سفارش 167	2025-08-02 16:24:36.467435+03:30	25
167	-20000.00	payment	پرداخت سفارش 168	2025-08-02 17:58:07.887123+03:30	37
168	-45000.00	payment	پرداخت سفارش 169	2025-08-02 17:58:38.042975+03:30	37
169	-15000.00	payment	پرداخت سفارش 170	2025-08-02 18:00:11.742922+03:30	88
170	-5000.00	payment	پرداخت سفارش 171	2025-08-03 10:17:02.414431+03:30	48
171	-5000.00	payment	پرداخت سفارش 172	2025-08-03 12:10:32.714505+03:30	88
172	-110000.00	payment	پرداخت سفارش 173	2025-08-03 14:49:56.101558+03:30	58
173	-10000.00	payment	پرداخت سفارش 174	2025-08-03 15:08:57.763209+03:30	25
174	-10000.00	payment	پرداخت سفارش 175	2025-08-03 15:12:19.723274+03:30	44
175	-5000.00	payment	پرداخت سفارش 176	2025-08-03 15:39:35.195687+03:30	27
176	-5000.00	payment	پرداخت سفارش 177	2025-08-03 15:50:37.803134+03:30	31
177	-5000.00	payment	پرداخت سفارش 178	2025-08-03 16:04:31.984536+03:30	29
178	-15000.00	payment	پرداخت سفارش 179	2025-08-03 16:15:54.099294+03:30	76
179	-15000.00	payment	پرداخت سفارش 180	2025-08-03 17:41:32.848124+03:30	37
180	-30000.00	payment	پرداخت سفارش 181	2025-08-03 17:42:26.794011+03:30	37
181	-10000.00	payment	پرداخت سفارش 182	2025-08-04 14:17:01.793624+03:30	70
182	-5000.00	payment	پرداخت سفارش 183	2025-08-04 14:59:19.43883+03:30	44
183	-5000.00	payment	پرداخت سفارش 184	2025-08-04 15:13:11.46668+03:30	25
184	-5000.00	payment	پرداخت سفارش 185	2025-08-04 15:44:02.522924+03:30	29
185	-40000.00	payment	پرداخت سفارش 186	2025-08-04 16:00:12.094313+03:30	37
186	-15000.00	payment	پرداخت سفارش 187	2025-08-04 16:03:27.107402+03:30	37
187	-10000.00	payment	پرداخت سفارش 188	2025-08-04 16:37:22.994663+03:30	33
188	-5000.00	payment	پرداخت سفارش 189	2025-08-04 16:50:04.525755+03:30	76
189	-10000.00	payment	پرداخت سفارش 190	2025-08-05 13:57:11.579249+03:30	44
190	-10000.00	payment	پرداخت سفارش 191	2025-08-05 14:07:45.344346+03:30	68
191	-5000.00	payment	پرداخت سفارش 192	2025-08-05 14:34:05.682822+03:30	78
192	-5000.00	payment	پرداخت سفارش 193	2025-08-05 15:08:14.633468+03:30	29
193	-10000.00	payment	پرداخت سفارش 194	2025-08-05 15:49:18.502687+03:30	52
194	-5000.00	payment	پرداخت سفارش 195	2025-08-05 15:53:43.66368+03:30	76
195	-5000.00	payment	پرداخت سفارش 196	2025-08-05 16:26:28.876679+03:30	25
196	-5000.00	payment	پرداخت سفارش 197	2025-08-06 12:04:14.13168+03:30	98
197	-10000.00	payment	پرداخت سفارش 198	2025-08-06 13:13:52.1+03:30	106
198	-5000.00	payment	پرداخت سفارش 199	2025-08-06 15:08:23.235813+03:30	76
199	-5000.00	payment	پرداخت سفارش 200	2025-08-06 17:06:55.519422+03:30	88
200	-25000.00	payment	پرداخت سفارش 201	2025-08-06 18:02:08.027054+03:30	37
201	-25000.00	payment	پرداخت سفارش 202	2025-08-06 18:02:49.038666+03:30	37
202	-5000.00	payment	پرداخت سفارش 203	2025-08-07 11:27:12.632559+03:30	68
203	-5000.00	payment	پرداخت سفارش 204	2025-08-07 11:54:16.866849+03:30	25
204	-5000.00	payment	پرداخت سفارش 205	2025-08-07 12:02:18.150905+03:30	108
205	-5000.00	payment	پرداخت سفارش 206	2025-08-07 12:08:19.431695+03:30	25
206	-180000.00	payment	پرداخت سفارش 207	2025-08-07 12:26:14.462368+03:30	58
207	-5000.00	payment	پرداخت سفارش 208	2025-08-07 12:29:08.103566+03:30	44
208	-5000.00	payment	پرداخت سفارش 209	2025-08-07 13:12:25.680292+03:30	110
209	-5000.00	payment	پرداخت سفارش 210	2025-08-07 13:17:07.464151+03:30	110
210	-5000.00	payment	پرداخت سفارش 211	2025-08-07 14:40:12.470939+03:30	31
211	-5000.00	payment	پرداخت سفارش 212	2025-08-09 09:48:10.718531+03:30	31
212	-5000.00	payment	پرداخت سفارش 213	2025-08-09 10:48:58.795062+03:30	56
213	-5000.00	payment	پرداخت سفارش 214	2025-08-09 12:58:09.358912+03:30	68
214	-5000.00	payment	پرداخت سفارش 215	2025-08-09 13:04:20.255143+03:30	31
215	-5000.00	payment	پرداخت سفارش 216	2025-08-09 14:08:33.795201+03:30	56
216	-5000.00	payment	پرداخت سفارش 217	2025-08-09 14:29:36.079778+03:30	100
217	-5000.00	payment	پرداخت سفارش 218	2025-08-09 14:59:53.570889+03:30	25
218	-10000.00	payment	پرداخت سفارش 219	2025-08-09 15:13:35.507107+03:30	76
219	-5000.00	payment	پرداخت سفارش 220	2025-08-09 15:19:28.998415+03:30	29
220	-70000.00	payment	پرداخت سفارش 221	2025-08-09 15:24:44.069852+03:30	58
221	-5000.00	payment	پرداخت سفارش 222	2025-08-09 15:30:33.549787+03:30	44
222	-15000.00	payment	پرداخت سفارش 223	2025-08-09 16:59:43.433144+03:30	37
223	-30000.00	payment	پرداخت سفارش 224	2025-08-09 17:02:46.069473+03:30	37
224	-5000.00	payment	پرداخت سفارش 225	2025-08-10 10:17:26.090171+03:30	102
225	-5000.00	payment	پرداخت سفارش 226	2025-08-10 12:23:43.26224+03:30	44
226	-20000.00	payment	پرداخت سفارش 227	2025-08-10 14:30:59.791187+03:30	25
227	-10000.00	payment	پرداخت سفارش 228	2025-08-10 14:31:50.144861+03:30	25
228	-5000.00	payment	پرداخت سفارش 229	2025-08-10 15:44:03.487374+03:30	27
229	-5000.00	payment	پرداخت سفارش 230	2025-08-10 15:49:46.734295+03:30	112
230	-5000.00	payment	پرداخت سفارش 231	2025-08-10 16:04:06.507777+03:30	56
231	-10000.00	payment	پرداخت سفارش 232	2025-08-10 16:28:02.259332+03:30	25
232	-25000.00	payment	پرداخت سفارش 233	2025-08-10 17:09:28.631737+03:30	52
233	-10000.00	payment	پرداخت سفارش 234	2025-08-10 17:26:50.392341+03:30	37
234	-30000.00	payment	پرداخت سفارش 235	2025-08-10 17:27:24.631696+03:30	37
235	-140000.00	payment	پرداخت سفارش 236	2025-08-11 14:57:38.118184+03:30	58
236	-110000.00	payment	پرداخت سفارش 237	2025-08-11 15:19:00.919271+03:30	58
237	-10000.00	payment	پرداخت سفارش 238	2025-08-11 15:31:03.440107+03:30	25
238	-15000.00	payment	پرداخت سفارش 239	2025-08-11 16:09:37.107347+03:30	76
239	-40000.00	payment	پرداخت سفارش 240	2025-08-11 17:03:50.096225+03:30	52
240	-5000.00	payment	پرداخت سفارش 241	2025-08-11 17:08:41.452091+03:30	48
241	-5000.00	payment	پرداخت سفارش 242	2025-08-11 18:00:53.904615+03:30	37
242	-20000.00	payment	پرداخت سفارش 243	2025-08-11 18:02:05.067413+03:30	37
243	-5000.00	payment	پرداخت سفارش 244	2025-08-12 14:43:19.970272+03:30	44
244	-5000.00	payment	پرداخت سفارش 245	2025-08-12 15:16:40.731066+03:30	33
245	-5000.00	payment	پرداخت سفارش 246	2025-08-12 15:17:03.365028+03:30	25
246	-5000.00	payment	پرداخت سفارش 247	2025-08-12 15:17:17.144442+03:30	25
247	-70000.00	payment	پرداخت سفارش 248	2025-08-12 15:21:31.780133+03:30	116
248	-5000.00	payment	پرداخت سفارش 249	2025-08-12 15:25:17.370778+03:30	25
249	-5000.00	payment	پرداخت سفارش 250	2025-08-12 16:25:26.2931+03:30	76
250	-30000.00	payment	پرداخت سفارش 251	2025-08-12 19:03:00.711345+03:30	37
251	-20000.00	payment	پرداخت سفارش 252	2025-08-12 19:03:53.527022+03:30	37
252	-70000.00	payment	پرداخت سفارش 253	2025-08-13 12:57:35.29732+03:30	106
253	-10000.00	payment	پرداخت سفارش 254	2025-08-13 14:39:43.282758+03:30	25
254	-5000.00	payment	پرداخت سفارش 255	2025-08-13 15:25:00.36224+03:30	48
255	-10000.00	payment	پرداخت سفارش 256	2025-08-13 18:31:25.813623+03:30	37
256	-5000.00	payment	پرداخت سفارش 257	2025-08-16 11:59:43.080968+03:30	68
257	-70000.00	payment	پرداخت سفارش 258	2025-08-16 12:52:30.336839+03:30	116
258	-70000.00	payment	پرداخت سفارش 259	2025-08-16 13:42:29.367442+03:30	116
259	-20000.00	payment	پرداخت سفارش 260	2025-08-16 15:00:08.263008+03:30	52
260	-20000.00	payment	پرداخت سفارش 261	2025-08-16 15:19:16.807274+03:30	25
261	-5000.00	payment	پرداخت سفارش 262	2025-08-16 15:19:26.418825+03:30	25
262	-5000.00	payment	پرداخت سفارش 263	2025-08-16 15:48:05.652655+03:30	48
263	-15000.00	payment	پرداخت سفارش 264	2025-08-16 15:49:53.884406+03:30	118
264	-5000.00	payment	پرداخت سفارش 265	2025-08-16 15:51:33.908081+03:30	68
265	-5000.00	payment	پرداخت سفارش 266	2025-08-16 16:09:50.044085+03:30	44
266	-10000.00	payment	پرداخت سفارش 267	2025-08-16 16:24:32.365763+03:30	29
267	-5000.00	payment	پرداخت سفارش 268	2025-08-16 16:51:03.641955+03:30	27
268	-35000.00	payment	پرداخت سفارش 269	2025-08-16 18:21:29.958819+03:30	37
269	-5000.00	payment	پرداخت سفارش 270	2025-08-17 13:16:43.792115+03:30	64
270	-10000.00	payment	پرداخت سفارش 271	2025-08-17 14:18:46.362775+03:30	58
271	-10000.00	payment	پرداخت سفارش 272	2025-08-17 14:57:34.030233+03:30	25
272	-10000.00	payment	پرداخت سفارش 273	2025-08-17 14:57:58.115213+03:30	25
273	-15000.00	payment	پرداخت سفارش 274	2025-08-17 15:06:34.437301+03:30	52
274	-5000.00	payment	پرداخت سفارش 275	2025-08-17 15:26:21.68725+03:30	52
275	-10000.00	payment	پرداخت سفارش 276	2025-08-17 16:40:44.084525+03:30	88
276	-10000.00	payment	پرداخت سفارش 277	2025-08-17 16:43:34.109241+03:30	112
277	-25000.00	payment	پرداخت سفارش 278	2025-08-17 18:07:05.363482+03:30	37
278	-15000.00	payment	پرداخت سفارش 279	2025-08-17 18:08:40.746147+03:30	37
279	-5000.00	payment	پرداخت سفارش 280	2025-08-18 11:00:50.793264+03:30	80
280	-10000.00	payment	پرداخت سفارش 281	2025-08-18 11:54:58.952706+03:30	124
281	-10000.00	payment	پرداخت سفارش 282	2025-08-18 13:02:17.062992+03:30	98
282	-5000.00	payment	پرداخت سفارش 283	2025-08-18 14:23:14.363551+03:30	25
283	-15000.00	payment	پرداخت سفارش 284	2025-08-18 14:23:37.744122+03:30	25
284	-15000.00	payment	پرداخت سفارش 285	2025-08-18 15:07:12.945487+03:30	124
285	-5000.00	payment	پرداخت سفارش 286	2025-08-18 15:07:34.928945+03:30	56
286	-10000.00	payment	پرداخت سفارش 287	2025-08-18 15:18:07.375562+03:30	124
287	-5000.00	payment	پرداخت سفارش 288	2025-08-18 15:47:40.545452+03:30	76
288	-5000.00	payment	پرداخت سفارش 289	2025-08-18 16:16:03.578433+03:30	76
289	-45000.00	payment	پرداخت سفارش 290	2025-08-18 16:53:22.567229+03:30	37
290	-5000.00	payment	پرداخت سفارش 291	2025-08-18 16:54:51.424199+03:30	37
291	-5000.00	payment	پرداخت سفارش 292	2025-08-18 17:29:23.880648+03:30	37
292	-10000.00	payment	پرداخت سفارش 293	2025-08-18 20:46:20.956648+03:30	52
293	-5000.00	payment	پرداخت سفارش 294	2025-08-19 11:38:38.945742+03:30	98
294	-5000.00	payment	پرداخت سفارش 295	2025-08-19 11:40:58.116409+03:30	56
295	-10000.00	payment	پرداخت سفارش 296	2025-08-19 11:47:52.89249+03:30	52
296	-5000.00	payment	پرداخت سفارش 297	2025-08-19 12:08:33.634305+03:30	124
297	-15000.00	payment	پرداخت سفارش 298	2025-08-19 12:09:46.055745+03:30	25
298	-5000.00	payment	پرداخت سفارش 299	2025-08-19 12:25:07.270344+03:30	68
299	-15000.00	payment	پرداخت سفارش 300	2025-08-19 12:49:00.685705+03:30	66
300	-5000.00	payment	پرداخت سفارش 301	2025-08-19 14:51:07.272154+03:30	25
301	-5000.00	payment	پرداخت سفارش 302	2025-08-19 15:11:46.935286+03:30	44
302	-5000.00	payment	پرداخت سفارش 303	2025-08-19 15:17:22.316726+03:30	44
303	-5000.00	payment	پرداخت سفارش 304	2025-08-19 16:25:03.194846+03:30	48
304	-25000.00	payment	پرداخت سفارش 305	2025-08-19 16:25:48.725004+03:30	37
305	-10000.00	payment	پرداخت سفارش 306	2025-08-19 16:29:41.384859+03:30	37
306	-15000.00	payment	پرداخت سفارش 307	2025-08-19 17:01:09.952853+03:30	52
307	-5000.00	payment	پرداخت سفارش 308	2025-08-19 18:24:35.046621+03:30	88
308	-10000.00	payment	پرداخت سفارش 309	2025-08-20 12:16:48.945292+03:30	76
309	-40000.00	payment	پرداخت سفارش 310	2025-08-20 13:53:16.006009+03:30	52
310	-5000.00	payment	پرداخت سفارش 311	2025-08-20 14:20:00.384015+03:30	25
311	-5000.00	payment	پرداخت سفارش 312	2025-08-20 14:20:20.483215+03:30	25
312	-10000.00	payment	پرداخت سفارش 313	2025-08-20 14:22:01.283033+03:30	52
313	-10000.00	payment	پرداخت سفارش 314	2025-08-20 15:28:04.005639+03:30	114
314	-5000.00	payment	پرداخت سفارش 315	2025-08-20 16:13:14.628827+03:30	76
315	-25000.00	payment	پرداخت سفارش 316	2025-08-20 17:51:15.986508+03:30	37
316	-10000.00	payment	پرداخت سفارش 317	2025-08-20 17:52:09.166509+03:30	37
317	-5000.00	payment	پرداخت سفارش 318	2025-08-21 11:50:52.61039+03:30	48
318	-5000.00	payment	پرداخت سفارش 319	2025-08-21 12:07:35.524989+03:30	48
319	-5000.00	payment	پرداخت سفارش 320	2025-08-21 12:15:09.746646+03:30	82
320	-15000.00	payment	پرداخت سفارش 321	2025-08-21 12:27:38.512209+03:30	3
321	-5000.00	payment	پرداخت سفارش 322	2025-08-21 12:33:14.2452+03:30	33
322	-5000.00	payment	پرداخت سفارش 323	2025-08-21 12:35:02.47779+03:30	25
323	-5000.00	payment	پرداخت سفارش 324	2025-08-21 13:16:41.812077+03:30	25
324	-5000.00	payment	پرداخت سفارش 325	2025-08-21 13:37:13.827047+03:30	25
325	-5000.00	payment	پرداخت سفارش 326	2025-08-21 13:45:40.170223+03:30	52
326	-5000.00	payment	پرداخت سفارش 327	2025-08-21 14:07:13.836401+03:30	52
327	-10000.00	payment	پرداخت سفارش 328	2025-08-23 09:26:56.127639+03:30	54
328	-5000.00	payment	پرداخت سفارش 329	2025-08-23 11:21:53.645237+03:30	68
329	-5000.00	payment	پرداخت سفارش 330	2025-08-23 12:03:50.34108+03:30	98
330	-10000.00	payment	پرداخت سفارش 331	2025-08-23 12:11:57.518475+03:30	3
331	-10000.00	payment	پرداخت سفارش 332	2025-08-23 12:13:07.213059+03:30	3
332	-5000.00	payment	پرداخت سفارش 333	2025-08-23 12:26:26.75064+03:30	78
333	-5000.00	payment	پرداخت سفارش 334	2025-08-23 12:28:41.937026+03:30	78
334	-5000.00	payment	پرداخت سفارش 335	2025-08-23 14:22:06.522661+03:30	100
335	-15000.00	payment	پرداخت سفارش 336	2025-08-23 14:24:36.481706+03:30	25
336	-5000.00	payment	پرداخت سفارش 337	2025-08-23 14:24:54.976592+03:30	25
337	-5000.00	payment	پرداخت سفارش 338	2025-08-23 14:39:34.972501+03:30	126
338	-10000.00	payment	پرداخت سفارش 339	2025-08-23 14:48:50.576241+03:30	106
339	-5000.00	payment	پرداخت سفارش 340	2025-08-23 15:18:20.509807+03:30	76
340	-10000.00	payment	پرداخت سفارش 341	2025-08-23 15:43:15.951204+03:30	112
341	-10000.00	payment	پرداخت سفارش 342	2025-08-23 16:00:16.195315+03:30	114
342	-15000.00	payment	پرداخت سفارش 343	2025-08-23 16:29:40.747109+03:30	1
343	-35000.00	payment	پرداخت سفارش 344	2025-08-23 17:07:52.955458+03:30	37
344	-5000.00	payment	پرداخت سفارش 345	2025-08-23 17:09:22.297547+03:30	37
345	-15000.00	payment	پرداخت سفارش 346	2025-08-23 20:10:02.476265+03:30	1
346	-10000.00	payment	پرداخت سفارش 347	2025-08-23 20:11:18.959457+03:30	3
347	-10000.00	payment	پرداخت سفارش 348	2025-08-23 20:15:52.424963+03:30	1
348	-10000.00	payment	پرداخت سفارش 349	2025-08-25 10:07:39.519492+03:30	1
349	-10000.00	payment	پرداخت سفارش 350	2025-08-25 10:12:27.064288+03:30	54
350	-10000.00	payment	پرداخت سفارش 351	2025-08-25 12:22:29.602914+03:30	3
351	-5000.00	payment	پرداخت سفارش 352	2025-08-25 12:27:40.766743+03:30	56
352	-5000.00	payment	پرداخت سفارش 353	2025-08-25 13:56:11.043085+03:30	56
353	-5000.00	payment	پرداخت سفارش 354	2025-08-25 14:09:36.588258+03:30	27
354	-25000.00	payment	پرداخت سفارش 355	2025-08-25 14:37:17.352887+03:30	25
355	-20000.00	payment	پرداخت سفارش 356	2025-08-25 14:37:34.528714+03:30	25
356	-10000.00	payment	پرداخت سفارش 357	2025-08-25 15:51:42.529949+03:30	78
357	-5000.00	payment	پرداخت سفارش 358	2025-08-25 16:02:34.417997+03:30	76
358	-10000.00	payment	پرداخت سفارش 359	2025-08-25 16:07:12.13432+03:30	29
359	-5000.00	payment	پرداخت سفارش 360	2025-08-25 16:08:24.591662+03:30	25
360	-5000.00	payment	پرداخت سفارش 361	2025-08-25 16:34:54.442461+03:30	44
361	-25000.00	payment	پرداخت سفارش 362	2025-08-25 16:51:18.093021+03:30	52
362	-10000.00	payment	پرداخت سفارش 363	2025-08-25 17:16:04.462518+03:30	52
363	-5000.00	payment	پرداخت سفارش 364	2025-08-25 17:26:06.819968+03:30	98
364	-5000.00	payment	پرداخت سفارش 365	2025-08-25 18:06:21.861749+03:30	37
365	-35000.00	payment	پرداخت سفارش 366	2025-08-25 18:11:32.933041+03:30	37
366	-5000.00	payment	پرداخت سفارش 367	2025-08-26 13:00:32.326706+03:30	44
367	-70000.00	payment	پرداخت سفارش 368	2025-08-26 14:01:43.688739+03:30	128
368	-5000.00	payment	پرداخت سفارش 369	2025-08-26 14:48:31.094255+03:30	25
369	-10000.00	payment	پرداخت سفارش 370	2025-08-26 15:08:35.914892+03:30	25
370	-10000.00	payment	پرداخت سفارش 371	2025-08-26 15:08:48.538505+03:30	25
371	-10000.00	payment	پرداخت سفارش 372	2025-08-26 15:39:49.327585+03:30	44
372	-5000.00	payment	پرداخت سفارش 373	2025-08-26 16:01:13.315825+03:30	29
373	-10000.00	payment	پرداخت سفارش 374	2025-08-26 16:12:18.855505+03:30	114
374	-5000.00	payment	پرداخت سفارش 375	2025-08-26 16:19:21.67612+03:30	76
375	-5000.00	payment	پرداخت سفارش 376	2025-08-26 16:34:08.219088+03:30	44
376	-10000.00	payment	پرداخت سفارش 377	2025-08-26 17:29:06.709966+03:30	52
377	-20000.00	payment	پرداخت سفارش 378	2025-08-26 18:19:48.441601+03:30	37
378	-25000.00	payment	پرداخت سفارش 379	2025-08-26 18:20:18.089615+03:30	37
379	-5000.00	payment	پرداخت سفارش 380	2025-08-27 14:04:15.291468+03:30	106
380	-5000.00	payment	پرداخت سفارش 381	2025-08-27 14:04:31.191403+03:30	106
381	-5000.00	payment	پرداخت سفارش 382	2025-08-27 15:06:10.570694+03:30	106
382	-5000.00	payment	پرداخت سفارش 383	2025-08-27 15:08:23.362497+03:30	122
383	-10000.00	payment	پرداخت سفارش 384	2025-08-27 15:40:21.555984+03:30	25
384	-5000.00	payment	پرداخت سفارش 385	2025-08-27 15:47:13.537791+03:30	76
385	-5000.00	payment	پرداخت سفارش 386	2025-08-27 16:00:11.606473+03:30	29
386	-20000.00	payment	پرداخت سفارش 387	2025-08-27 16:40:46.647879+03:30	52
387	-5000.00	payment	پرداخت سفارش 388	2025-08-27 16:41:04.370742+03:30	52
388	-20000.00	payment	پرداخت سفارش 389	2025-08-27 18:26:42.194255+03:30	37
389	-20000.00	payment	پرداخت سفارش 390	2025-08-27 18:27:10.941274+03:30	37
390	-5000.00	payment	پرداخت سفارش 391	2025-08-28 11:19:16.577619+03:30	27
391	-5000.00	payment	پرداخت سفارش 392	2025-08-28 11:26:39.323143+03:30	126
392	-10000.00	payment	پرداخت سفارش 393	2025-08-28 12:51:18.135482+03:30	68
393	-5000.00	payment	پرداخت سفارش 394	2025-08-28 12:55:05.759342+03:30	124
394	-5000.00	payment	پرداخت سفارش 395	2025-08-28 13:00:57.593604+03:30	25
395	-5000.00	payment	پرداخت سفارش 396	2025-08-28 13:37:37.905642+03:30	52
396	-10000.00	payment	پرداخت سفارش 397	2025-08-28 13:37:47.788561+03:30	52
397	-5000.00	payment	پرداخت سفارش 398	2025-08-28 14:01:49.237378+03:30	56
398	-20000.00	payment	پرداخت سفارش 399	2025-08-30 11:58:34.556859+03:30	27
399	-5000.00	payment	پرداخت سفارش 400	2025-08-30 12:29:05.110323+03:30	112
400	-15000.00	payment	پرداخت سفارش 401	2025-08-30 14:46:54.495155+03:30	33
401	-10000.00	payment	پرداخت سفارش 402	2025-08-30 15:20:57.053359+03:30	25
402	-5000.00	payment	پرداخت سفارش 403	2025-08-30 15:21:08.546844+03:30	25
403	-5000.00	payment	پرداخت سفارش 404	2025-08-30 15:29:06.99714+03:30	48
404	-30000.00	payment	پرداخت سفارش 405	2025-08-30 18:02:29.122744+03:30	52
405	-20000.00	payment	پرداخت سفارش 406	2025-08-30 18:09:04.709191+03:30	37
406	-5000.00	payment	پرداخت سفارش 407	2025-08-31 12:50:40.713836+03:30	70
407	-5000.00	payment	پرداخت سفارش 408	2025-08-31 13:12:53.938572+03:30	66
408	-5000.00	payment	پرداخت سفارش 409	2025-08-31 14:01:55.633303+03:30	58
409	-15000.00	payment	پرداخت سفارش 410	2025-08-31 14:42:02.064334+03:30	25
410	-5000.00	payment	پرداخت سفارش 411	2025-08-31 14:45:25.309353+03:30	25
411	-5000.00	payment	پرداخت سفارش 412	2025-08-31 15:08:42.160198+03:30	27
412	-10000.00	payment	پرداخت سفارش 413	2025-08-31 15:29:26.292373+03:30	33
413	-45000.00	payment	پرداخت سفارش 414	2025-08-31 16:24:19.595622+03:30	52
414	-5000.00	payment	پرداخت سفارش 415	2025-08-31 16:43:03.420159+03:30	56
415	-70000.00	payment	پرداخت سفارش 416	2025-08-31 17:00:53.900038+03:30	116
416	-10000.00	payment	پرداخت سفارش 417	2025-08-31 18:38:27.250361+03:30	37
417	-20000.00	payment	پرداخت سفارش 418	2025-08-31 18:38:40.644449+03:30	37
418	-5000.00	payment	پرداخت سفارش 419	2025-09-02 14:44:59.602348+03:30	78
419	-10000.00	payment	پرداخت سفارش 420	2025-09-02 14:45:05.12078+03:30	56
420	-5000.00	payment	پرداخت سفارش 421	2025-09-02 14:58:09.88256+03:30	76
421	-10000.00	payment	پرداخت سفارش 422	2025-09-02 15:16:13.76534+03:30	88
422	-5000.00	payment	پرداخت سفارش 423	2025-09-02 15:32:57.651456+03:30	25
423	-10000.00	payment	پرداخت سفارش 424	2025-09-02 15:33:11.530758+03:30	25
424	-5000.00	payment	پرداخت سفارش 425	2025-09-02 16:22:18.554938+03:30	52
425	-10000.00	payment	پرداخت سفارش 426	2025-09-02 16:41:04.988373+03:30	44
426	-35000.00	payment	پرداخت سفارش 427	2025-09-02 17:36:05.360225+03:30	37
427	-25000.00	payment	پرداخت سفارش 428	2025-09-02 17:36:42.486033+03:30	37
428	-5000.00	payment	پرداخت سفارش 429	2025-09-03 10:54:05.513531+03:30	56
429	-5000.00	payment	پرداخت سفارش 430	2025-09-03 11:40:28.135092+03:30	56
430	-10000.00	payment	پرداخت سفارش 431	2025-09-03 13:41:43.998005+03:30	78
431	-5000.00	payment	پرداخت سفارش 432	2025-09-03 14:40:09.9265+03:30	124
432	-5000.00	payment	پرداخت سفارش 433	2025-09-03 14:57:37.8678+03:30	88
433	-5000.00	payment	پرداخت سفارش 434	2025-09-03 15:33:34.218293+03:30	76
434	-10000.00	payment	پرداخت سفارش 435	2025-09-03 15:47:27.115665+03:30	52
435	-5000.00	payment	پرداخت سفارش 436	2025-09-03 16:07:49.336806+03:30	25
436	-5000.00	payment	پرداخت سفارش 437	2025-09-03 16:35:09.869971+03:30	44
437	-40000.00	payment	پرداخت سفارش 438	2025-09-03 17:49:48.346635+03:30	37
438	-5000.00	payment	پرداخت سفارش 439	2025-09-03 17:50:34.984763+03:30	37
439	-5000.00	payment	پرداخت سفارش 440	2025-09-04 10:26:52.409954+03:30	44
440	-5000.00	payment	پرداخت سفارش 441	2025-09-04 12:12:33.052139+03:30	68
441	-5000.00	payment	پرداخت سفارش 442	2025-09-04 12:43:52.734765+03:30	76
442	-20000.00	payment	پرداخت سفارش 443	2025-09-04 12:51:31.153529+03:30	52
443	-5000.00	payment	پرداخت سفارش 444	2025-09-04 13:04:34.564671+03:30	25
444	-30000.00	payment	پرداخت سفارش 445	2025-09-04 13:40:41.350225+03:30	37
445	-5000.00	payment	پرداخت سفارش 446	2025-09-04 13:41:09.432462+03:30	37
446	-5000.00	payment	پرداخت سفارش 447	2025-09-04 13:50:07.296827+03:30	52
447	-10000.00	payment	پرداخت سفارش 448	2025-09-04 14:03:31.364272+03:30	124
448	-10000.00	payment	پرداخت سفارش 449	2025-09-06 11:08:03.770954+03:30	25
449	-5000.00	payment	پرداخت سفارش 450	2025-09-06 11:08:18.137579+03:30	25
450	-5000.00	payment	پرداخت سفارش 451	2025-09-06 14:06:48.748499+03:30	56
451	-15000.00	payment	پرداخت سفارش 452	2025-09-06 15:02:46.887601+03:30	134
452	-5000.00	payment	پرداخت سفارش 453	2025-09-06 15:15:15.899789+03:30	88
453	-5000.00	payment	پرداخت سفارش 454	2025-09-06 15:27:47.19957+03:30	68
454	-5000.00	payment	پرداخت سفارش 455	2025-09-06 15:30:47.314294+03:30	134
455	-5000.00	payment	پرداخت سفارش 456	2025-09-06 15:33:35.273019+03:30	56
456	-20000.00	payment	پرداخت سفارش 457	2025-09-06 15:41:48.324823+03:30	44
457	-5000.00	payment	پرداخت سفارش 458	2025-09-06 15:44:55.23734+03:30	76
458	-5000.00	payment	پرداخت سفارش 459	2025-09-06 16:30:52.1443+03:30	126
459	-5000.00	payment	پرداخت سفارش 460	2025-09-06 16:47:12.052285+03:30	25
460	-50000.00	payment	پرداخت سفارش 461	2025-09-06 17:35:46.307374+03:30	37
461	-25000.00	payment	پرداخت سفارش 462	2025-09-06 17:37:20.500424+03:30	37
462	-5000.00	payment	پرداخت سفارش 463	2025-09-07 14:03:57.335617+03:30	33
463	-25000.00	payment	پرداخت سفارش 464	2025-09-07 15:32:18.586855+03:30	52
464	-5000.00	payment	پرداخت سفارش 465	2025-09-07 15:33:37.465142+03:30	52
465	-5000.00	payment	پرداخت سفارش 466	2025-09-07 15:37:44.19668+03:30	29
466	-10000.00	payment	پرداخت سفارش 467	2025-09-07 15:48:54.566353+03:30	106
467	-10000.00	payment	پرداخت سفارش 468	2025-09-07 15:55:18.747767+03:30	52
468	-5000.00	payment	پرداخت سفارش 469	2025-09-07 15:59:13.187009+03:30	56
469	-10000.00	payment	پرداخت سفارش 470	2025-09-07 16:29:17.902523+03:30	114
470	-70000.00	payment	پرداخت سفارش 471	2025-09-07 16:57:14.328563+03:30	116
471	-5000.00	payment	پرداخت سفارش 472	2025-09-07 17:21:56.479827+03:30	48
472	-5000.00	payment	پرداخت سفارش 473	2025-09-07 17:35:08.282779+03:30	52
473	-40000.00	payment	پرداخت سفارش 474	2025-09-07 18:02:03.056327+03:30	37
474	-25000.00	payment	پرداخت سفارش 475	2025-09-07 18:02:38.881907+03:30	37
475	-5000.00	payment	پرداخت سفارش 476	2025-09-08 12:08:12.252446+03:30	27
476	-5000.00	payment	پرداخت سفارش 477	2025-09-08 13:01:23.125371+03:30	33
477	-10000.00	payment	پرداخت سفارش 478	2025-09-08 14:41:14.890137+03:30	58
478	-10000.00	payment	پرداخت سفارش 479	2025-09-08 15:21:54.75128+03:30	25
479	-5000.00	payment	پرداخت سفارش 480	2025-09-08 15:43:21.309443+03:30	58
480	-5000.00	payment	پرداخت سفارش 481	2025-09-08 15:56:24.28984+03:30	48
481	-10000.00	payment	پرداخت سفارش 482	2025-09-08 16:08:42.14723+03:30	76
482	-20000.00	payment	پرداخت سفارش 483	2025-09-08 16:30:28.030911+03:30	52
483	-15000.00	payment	پرداخت سفارش 484	2025-09-08 16:30:38.503117+03:30	52
484	-5000.00	payment	پرداخت سفارش 485	2025-09-08 16:36:07.463437+03:30	25
485	-10000.00	payment	پرداخت سفارش 486	2025-09-08 16:40:25.027771+03:30	136
486	-10000.00	payment	پرداخت سفارش 487	2025-09-08 17:38:20.547245+03:30	37
487	-10000.00	payment	پرداخت سفارش 488	2025-09-08 17:39:00.876682+03:30	37
488	-20000.00	payment	پرداخت سفارش 489	2025-09-08 17:53:47.401734+03:30	88
489	-5000.00	payment	پرداخت سفارش 490	2025-09-09 10:43:31.770824+03:30	78
490	-5000.00	payment	پرداخت سفارش 491	2025-09-09 11:49:50.092941+03:30	44
491	-5000.00	payment	پرداخت سفارش 492	2025-09-09 13:14:23.554716+03:30	44
492	-5000.00	payment	پرداخت سفارش 493	2025-09-09 13:37:59.961525+03:30	56
493	-5000.00	payment	پرداخت سفارش 494	2025-09-09 14:01:36.421481+03:30	66
494	-10000.00	payment	پرداخت سفارش 495	2025-09-09 15:30:51.5743+03:30	29
495	-5000.00	payment	پرداخت سفارش 496	2025-09-09 15:35:45.75711+03:30	48
496	-5000.00	payment	پرداخت سفارش 497	2025-09-09 15:56:16.182891+03:30	52
497	-5000.00	payment	پرداخت سفارش 498	2025-09-09 16:10:35.361109+03:30	27
498	-5000.00	payment	پرداخت سفارش 499	2025-09-09 16:33:26.954606+03:30	56
499	-10000.00	payment	پرداخت سفارش 500	2025-09-09 16:55:32.129329+03:30	112
500	-10000.00	payment	پرداخت سفارش 501	2025-09-09 16:58:17.271124+03:30	88
501	-5000.00	payment	پرداخت سفارش 502	2025-09-09 17:06:30.738465+03:30	31
502	-5000.00	payment	پرداخت سفارش 503	2025-09-09 17:08:08.691207+03:30	25
503	-20000.00	payment	پرداخت سفارش 504	2025-09-09 17:50:22.775149+03:30	37
504	-15000.00	payment	پرداخت سفارش 505	2025-09-09 17:50:57.658049+03:30	37
505	-5000.00	payment	پرداخت سفارش 506	2025-09-11 11:56:53.835993+03:30	58
506	-10000.00	payment	پرداخت سفارش 507	2025-09-11 12:36:54.993505+03:30	76
507	-10000.00	payment	پرداخت سفارش 508	2025-09-11 13:09:46.406402+03:30	98
508	-20000.00	payment	پرداخت سفارش 509	2025-09-11 13:21:44.689172+03:30	52
509	-5000.00	payment	پرداخت سفارش 510	2025-09-11 13:27:41.220662+03:30	25
510	-20000.00	payment	پرداخت سفارش 511	2025-09-11 13:34:54.47826+03:30	88
511	-25000.00	payment	پرداخت سفارش 512	2025-09-11 14:36:52.120048+03:30	37
512	-5000.00	payment	پرداخت سفارش 513	2025-09-13 11:47:10.348531+03:30	66
513	-5000.00	payment	پرداخت سفارش 514	2025-09-13 12:33:35.398864+03:30	124
514	-5000.00	payment	پرداخت سفارش 515	2025-09-13 12:39:32.12017+03:30	66
515	-5000.00	payment	پرداخت سفارش 516	2025-09-13 13:38:29.622317+03:30	56
516	-5000.00	payment	پرداخت سفارش 517	2025-09-13 13:58:13.792415+03:30	68
517	-5000.00	payment	پرداخت سفارش 518	2025-09-13 15:11:01.761425+03:30	33
518	-5000.00	payment	پرداخت سفارش 519	2025-09-13 15:47:16.403709+03:30	25
519	-5000.00	payment	پرداخت سفارش 520	2025-09-13 15:47:34.486782+03:30	25
520	-5000.00	payment	پرداخت سفارش 521	2025-09-13 15:49:06.161237+03:30	106
521	-5000.00	payment	پرداخت سفارش 522	2025-09-13 16:28:17.221537+03:30	29
522	-15000.00	payment	پرداخت سفارش 523	2025-09-13 16:40:44.514178+03:30	56
523	-40000.00	payment	پرداخت سفارش 524	2025-09-13 16:41:20.32281+03:30	52
524	-15000.00	payment	پرداخت سفارش 525	2025-09-13 18:10:36.55687+03:30	37
525	-30000.00	payment	پرداخت سفارش 526	2025-09-13 18:20:22.882678+03:30	37
526	-10000.00	payment	پرداخت سفارش 527	2025-09-14 12:25:48.733037+03:30	68
527	-20000.00	payment	پرداخت سفارش 528	2025-09-14 15:26:08.449977+03:30	52
528	-10000.00	payment	پرداخت سفارش 529	2025-09-14 15:39:59.813454+03:30	25
529	-5000.00	payment	پرداخت سفارش 530	2025-09-14 15:40:10.096159+03:30	25
530	-10000.00	payment	پرداخت سفارش 531	2025-09-14 15:51:42.732411+03:30	76
531	-5000.00	payment	پرداخت سفارش 532	2025-09-14 16:06:59.760353+03:30	112
532	-10000.00	payment	پرداخت سفارش 533	2025-09-14 16:12:41.909783+03:30	27
533	-15000.00	payment	پرداخت سفارش 534	2025-09-14 16:40:07.510965+03:30	44
534	-5000.00	payment	پرداخت سفارش 535	2025-09-15 11:42:05.40914+03:30	66
535	-10000.00	payment	پرداخت سفارش 536	2025-09-15 12:08:24.458755+03:30	33
536	-5000.00	payment	پرداخت سفارش 537	2025-09-15 13:26:54.266702+03:30	68
537	-5000.00	payment	پرداخت سفارش 538	2025-09-15 13:30:46.682386+03:30	48
538	-10000.00	payment	پرداخت سفارش 539	2025-09-15 13:32:10.26171+03:30	33
539	-5000.00	payment	پرداخت سفارش 540	2025-09-15 14:19:40.646557+03:30	58
540	-5000.00	payment	پرداخت سفارش 541	2025-09-15 14:44:33.884543+03:30	29
541	-5000.00	payment	پرداخت سفارش 542	2025-09-15 16:00:06.692148+03:30	112
542	-5000.00	payment	پرداخت سفارش 543	2025-09-15 16:23:43.011897+03:30	44
543	-5000.00	payment	پرداخت سفارش 544	2025-09-15 16:27:19.784756+03:30	68
544	-5000.00	payment	پرداخت سفارش 545	2025-09-15 16:34:31.821282+03:30	33
545	-5000.00	payment	پرداخت سفارش 546	2025-09-15 17:39:15.200761+03:30	52
546	-40000.00	payment	پرداخت سفارش 547	2025-09-15 18:06:56.77817+03:30	37
547	-10000.00	payment	پرداخت سفارش 548	2025-09-15 18:07:31.85205+03:30	37
548	-30000.00	payment	پرداخت سفارش 549	2025-09-15 18:08:20.262281+03:30	37
549	-15000.00	payment	پرداخت سفارش 550	2025-09-15 18:08:40.311838+03:30	37
550	-5000.00	payment	پرداخت سفارش 551	2025-09-16 10:17:17.979549+03:30	126
551	-5000.00	payment	پرداخت سفارش 552	2025-09-16 11:20:44.667571+03:30	134
552	-10000.00	payment	پرداخت سفارش 553	2025-09-16 11:26:40.487884+03:30	98
553	-5000.00	payment	پرداخت سفارش 554	2025-09-16 12:16:57.145917+03:30	106
554	-5000.00	payment	پرداخت سفارش 555	2025-09-16 12:38:14.336975+03:30	56
555	-5000.00	payment	پرداخت سفارش 556	2025-09-16 13:22:49.992066+03:30	44
556	-5000.00	payment	پرداخت سفارش 557	2025-09-16 13:35:53.026072+03:30	80
557	-5000.00	payment	پرداخت سفارش 558	2025-09-16 15:34:50.306512+03:30	44
558	-5000.00	payment	پرداخت سفارش 559	2025-09-16 16:12:09.756515+03:30	44
559	-5000.00	payment	پرداخت سفارش 560	2025-09-16 16:29:36.054895+03:30	76
560	-15000.00	payment	پرداخت سفارش 561	2025-09-16 16:30:21.028823+03:30	52
561	-5000.00	payment	پرداخت سفارش 562	2025-09-16 16:30:34.648486+03:30	52
562	-60000.00	payment	پرداخت سفارش 563	2025-09-16 18:28:59.441129+03:30	37
563	-5000.00	payment	پرداخت سفارش 564	2025-09-17 12:47:54.518541+03:30	27
564	-5000.00	payment	پرداخت سفارش 565	2025-09-17 13:15:42.398432+03:30	58
565	-5000.00	payment	پرداخت سفارش 566	2025-09-17 13:46:58.479709+03:30	27
566	-5000.00	payment	پرداخت سفارش 567	2025-09-17 13:47:53.85312+03:30	25
567	-5000.00	payment	پرداخت سفارش 568	2025-09-17 14:02:27.068832+03:30	27
568	-5000.00	payment	پرداخت سفارش 569	2025-09-17 15:02:58.002323+03:30	48
569	-20000.00	payment	پرداخت سفارش 570	2025-09-17 15:28:09.082685+03:30	52
570	-5000.00	payment	پرداخت سفارش 571	2025-09-17 15:42:21.288316+03:30	44
571	-5000.00	payment	پرداخت سفارش 572	2025-09-17 16:14:11.144192+03:30	25
572	-10000.00	payment	پرداخت سفارش 573	2025-09-17 17:40:27.361081+03:30	37
573	-30000.00	payment	پرداخت سفارش 574	2025-09-17 17:49:53.415071+03:30	37
574	-5000.00	payment	پرداخت سفارش 575	2025-09-18 11:09:30.873+03:30	68
575	-5000.00	payment	پرداخت سفارش 576	2025-09-18 12:30:39.55809+03:30	58
576	-5000.00	payment	پرداخت سفارش 577	2025-09-18 12:58:37.813627+03:30	33
577	-10000.00	payment	پرداخت سفارش 578	2025-09-18 13:15:51.173056+03:30	44
578	-10000.00	payment	پرداخت سفارش 579	2025-09-18 13:46:17.037719+03:30	27
579	-10000.00	payment	پرداخت سفارش 580	2025-09-18 14:17:48.140121+03:30	88
580	-5000.00	payment	پرداخت سفارش 581	2025-09-18 14:18:12.606915+03:30	88
581	-5000.00	payment	پرداخت سفارش 582	2025-09-20 12:58:00.982244+03:30	56
582	-10000.00	payment	پرداخت سفارش 583	2025-09-20 14:45:38.309725+03:30	52
583	-5000.00	payment	پرداخت سفارش 584	2025-09-20 14:54:35.005145+03:30	44
584	-10000.00	payment	پرداخت سفارش 585	2025-09-20 15:54:02.751654+03:30	31
585	-5000.00	payment	پرداخت سفارش 586	2025-09-20 16:10:18.474347+03:30	31
586	-5000.00	payment	پرداخت سفارش 587	2025-09-20 16:11:50.997933+03:30	70
587	-15000.00	payment	پرداخت سفارش 588	2025-09-20 16:28:49.852156+03:30	25
588	-5000.00	payment	پرداخت سفارش 589	2025-09-20 16:42:49.66151+03:30	52
589	-5000.00	payment	پرداخت سفارش 590	2025-09-20 16:44:28.453373+03:30	52
590	-5000.00	payment	پرداخت سفارش 591	2025-09-20 17:08:10.050303+03:30	52
591	-20000.00	payment	پرداخت سفارش 592	2025-09-20 17:54:01.910364+03:30	37
592	-65000.00	payment	پرداخت سفارش 593	2025-09-20 17:54:39.588419+03:30	37
593	-5000.00	payment	پرداخت سفارش 594	2025-09-21 13:35:21.340659+03:30	44
594	-10000.00	payment	پرداخت سفارش 595	2025-09-21 15:15:29.530959+03:30	68
595	-5000.00	payment	پرداخت سفارش 596	2025-09-21 15:19:46.607118+03:30	52
596	-5000.00	payment	پرداخت سفارش 597	2025-09-21 15:31:14.37848+03:30	25
597	-10000.00	payment	پرداخت سفارش 598	2025-09-21 16:13:30.027668+03:30	48
598	-15000.00	payment	پرداخت سفارش 599	2025-09-21 16:15:44.88018+03:30	76
599	-5000.00	payment	پرداخت سفارش 600	2025-09-21 16:39:20.774603+03:30	44
600	-20000.00	payment	پرداخت سفارش 601	2025-09-21 18:15:47.029261+03:30	37
601	-20000.00	payment	پرداخت سفارش 602	2025-09-21 18:16:41.058917+03:30	37
602	-5000.00	payment	پرداخت سفارش 603	2025-09-22 12:30:15.547775+03:30	126
603	-5000.00	payment	پرداخت سفارش 604	2025-09-22 13:06:12.221467+03:30	44
604	-5000.00	payment	پرداخت سفارش 605	2025-09-22 14:39:53.304473+03:30	44
605	-5000.00	payment	پرداخت سفارش 606	2025-09-22 15:10:31.932106+03:30	68
606	-10000.00	payment	پرداخت سفارش 607	2025-09-22 15:19:45.414146+03:30	48
607	-5000.00	payment	پرداخت سفارش 608	2025-09-22 15:47:40.904596+03:30	29
608	-5000.00	payment	پرداخت سفارش 609	2025-09-22 17:39:27.454157+03:30	52
609	-15000.00	payment	پرداخت سفارش 610	2025-09-22 19:48:41.483837+03:30	37
610	-5000.00	payment	پرداخت سفارش 611	2025-09-23 10:38:05.725683+03:30	27
611	-5000.00	payment	پرداخت سفارش 612	2025-09-23 10:59:20.700042+03:30	68
612	-5000.00	payment	پرداخت سفارش 613	2025-09-23 13:07:33.674252+03:30	124
613	-10000.00	payment	پرداخت سفارش 614	2025-09-23 13:59:00.538223+03:30	25
614	-10000.00	payment	پرداخت سفارش 615	2025-09-23 14:59:08.095174+03:30	52
615	-10000.00	payment	پرداخت سفارش 616	2025-09-23 16:44:28.031062+03:30	52
616	-5000.00	payment	پرداخت سفارش 617	2025-09-23 17:04:38.545424+03:30	76
617	-35000.00	payment	پرداخت سفارش 618	2025-09-23 17:45:17.905517+03:30	37
618	-10000.00	payment	پرداخت سفارش 619	2025-09-23 17:45:44.89731+03:30	37
619	-10000.00	payment	پرداخت سفارش 620	2025-09-23 18:25:17.999024+03:30	37
620	-10000.00	payment	پرداخت سفارش 621	2025-09-24 12:49:43.745223+03:30	68
621	-5000.00	payment	پرداخت سفارش 622	2025-09-24 14:55:59.107821+03:30	134
622	-15000.00	payment	پرداخت سفارش 623	2025-09-24 14:56:13.491742+03:30	68
623	-5000.00	payment	پرداخت سفارش 624	2025-09-24 15:13:53.390837+03:30	94
624	-5000.00	payment	پرداخت سفارش 625	2025-09-24 15:34:14.675379+03:30	29
625	-15000.00	payment	پرداخت سفارش 626	2025-09-24 16:03:32.279213+03:30	52
626	-10000.00	payment	پرداخت سفارش 627	2025-09-24 16:16:15.502826+03:30	25
627	-10000.00	payment	پرداخت سفارش 628	2025-09-24 16:17:49.98155+03:30	52
628	-5000.00	payment	پرداخت سفارش 629	2025-09-24 16:42:11.078001+03:30	44
629	-5000.00	payment	پرداخت سفارش 630	2025-09-24 17:04:05.453356+03:30	48
630	-10000.00	payment	پرداخت سفارش 631	2025-09-24 17:22:30.732471+03:30	76
631	-35000.00	payment	پرداخت سفارش 632	2025-09-24 18:23:12.077506+03:30	37
632	-10000.00	payment	پرداخت سفارش 633	2025-09-24 18:23:42.685865+03:30	37
633	-5000.00	payment	پرداخت سفارش 634	2025-09-25 10:56:27.756721+03:30	44
634	-15000.00	payment	پرداخت سفارش 635	2025-09-25 11:09:09.402309+03:30	48
635	-10000.00	payment	پرداخت سفارش 636	2025-09-25 11:24:15.913064+03:30	27
636	-10000.00	payment	پرداخت سفارش 637	2025-09-25 11:35:13.814173+03:30	68
637	-10000.00	payment	پرداخت سفارش 638	2025-09-25 11:37:39.265624+03:30	58
638	-10000.00	payment	پرداخت سفارش 639	2025-09-25 11:48:17.732493+03:30	44
639	-5000.00	payment	پرداخت سفارش 640	2025-09-25 11:49:20.688466+03:30	33
640	-5000.00	payment	پرداخت سفارش 641	2025-09-25 11:58:08.403281+03:30	56
641	-5000.00	payment	پرداخت سفارش 642	2025-09-25 12:23:32.704365+03:30	126
642	-5000.00	payment	پرداخت سفارش 643	2025-09-25 12:26:23.526068+03:30	27
643	-20000.00	payment	پرداخت سفارش 644	2025-09-25 12:52:02.100703+03:30	76
644	-5000.00	payment	پرداخت سفارش 645	2025-09-25 14:02:12.551442+03:30	25
645	-10000.00	payment	پرداخت سفارش 646	2025-09-25 14:05:17.714301+03:30	52
646	-5000.00	payment	پرداخت سفارش 647	2025-09-27 10:07:57.192111+03:30	68
647	-15000.00	payment	پرداخت سفارش 648	2025-09-27 11:27:59.90521+03:30	68
648	-5000.00	payment	پرداخت سفارش 649	2025-09-27 13:11:06.486714+03:30	68
649	-10000.00	payment	پرداخت سفارش 650	2025-09-27 14:32:02.229682+03:30	68
650	-5000.00	payment	پرداخت سفارش 651	2025-09-27 15:38:11.202774+03:30	44
651	-10000.00	payment	پرداخت سفارش 652	2025-09-27 15:47:09.722399+03:30	25
652	-5000.00	payment	پرداخت سفارش 653	2025-09-27 15:47:20.284322+03:30	25
653	-10000.00	payment	پرداخت سفارش 654	2025-09-27 16:03:24.589801+03:30	98
654	-25000.00	payment	پرداخت سفارش 655	2025-09-27 17:53:37.786902+03:30	52
655	-10000.00	payment	پرداخت سفارش 656	2025-09-27 17:53:48.634865+03:30	52
656	-70000.00	payment	پرداخت سفارش 657	2025-09-27 18:23:18.837068+03:30	37
657	-50000.00	payment	پرداخت سفارش 658	2025-09-27 18:23:59.049914+03:30	37
658	-5000.00	payment	پرداخت سفارش 659	2025-09-28 11:47:04.849419+03:30	78
659	-5000.00	payment	پرداخت سفارش 660	2025-09-28 14:00:52.686682+03:30	25
660	-10000.00	payment	پرداخت سفارش 661	2025-09-28 14:46:09.769077+03:30	88
661	-15000.00	payment	پرداخت سفارش 662	2025-09-28 15:05:55.320711+03:30	52
662	-5000.00	payment	پرداخت سفارش 663	2025-09-28 15:06:06.558799+03:30	52
663	-5000.00	payment	پرداخت سفارش 664	2025-09-28 15:35:28.363279+03:30	29
664	-5000.00	payment	پرداخت سفارش 665	2025-09-28 15:51:03.969899+03:30	25
665	-5000.00	payment	پرداخت سفارش 666	2025-09-28 15:51:24.586683+03:30	25
666	-5000.00	payment	پرداخت سفارش 667	2025-09-28 16:38:17.173004+03:30	56
667	-20000.00	payment	پرداخت سفارش 668	2025-09-28 17:02:08.989354+03:30	52
668	-10000.00	payment	پرداخت سفارش 669	2025-09-28 17:06:06.858846+03:30	88
669	-10000.00	payment	پرداخت سفارش 670	2025-09-28 17:44:26.198385+03:30	37
670	-25000.00	payment	پرداخت سفارش 671	2025-09-28 17:44:50.349275+03:30	37
671	-5000.00	payment	پرداخت سفارش 672	2025-09-29 10:26:29.196481+03:30	88
672	-5000.00	payment	پرداخت سفارش 673	2025-09-29 11:43:40.418664+03:30	44
673	-5000.00	payment	پرداخت سفارش 674	2025-09-29 11:57:44.394046+03:30	126
674	-5000.00	payment	پرداخت سفارش 675	2025-09-29 13:14:36.547083+03:30	134
675	-10000.00	payment	پرداخت سفارش 676	2025-09-29 15:59:29.48872+03:30	44
676	-5000.00	payment	پرداخت سفارش 677	2025-09-29 16:54:08.789387+03:30	56
677	-5000.00	payment	پرداخت سفارش 678	2025-09-29 17:00:42.275026+03:30	88
678	-5000.00	payment	پرداخت سفارش 679	2025-09-29 17:04:34.711443+03:30	44
679	-15000.00	payment	پرداخت سفارش 680	2025-09-29 17:53:33.275776+03:30	37
680	-15000.00	payment	پرداخت سفارش 681	2025-09-29 17:54:49.224368+03:30	37
681	-5000.00	payment	پرداخت سفارش 682	2025-09-29 18:02:10.170431+03:30	25
682	-5000.00	payment	پرداخت سفارش 683	2025-09-29 18:11:04.005141+03:30	88
683	-15000.00	payment	پرداخت سفارش 684	2025-09-29 18:28:47.445947+03:30	88
684	-5000.00	payment	پرداخت سفارش 685	2025-09-30 10:13:41.689312+03:30	48
685	-5000.00	payment	پرداخت سفارش 686	2025-09-30 12:05:41.672981+03:30	116
686	-5000.00	payment	پرداخت سفارش 687	2025-09-30 13:03:38.290658+03:30	44
687	-10000.00	payment	پرداخت سفارش 688	2025-09-30 13:23:18.049834+03:30	118
688	-5000.00	payment	پرداخت سفارش 689	2025-09-30 13:34:00.78807+03:30	44
689	-5000.00	payment	پرداخت سفارش 690	2025-09-30 15:06:51.288636+03:30	68
690	-10000.00	payment	پرداخت سفارش 691	2025-09-30 15:46:57.141518+03:30	106
691	-15000.00	payment	پرداخت سفارش 692	2025-09-30 17:04:52.532635+03:30	52
692	-40000.00	payment	پرداخت سفارش 693	2025-09-30 19:44:16.851811+03:30	37
693	-25000.00	payment	پرداخت سفارش 694	2025-09-30 19:44:50.586281+03:30	37
694	-5000.00	payment	پرداخت سفارش 695	2025-10-01 13:09:16.319716+03:30	56
695	-10000.00	payment	پرداخت سفارش 696	2025-10-01 15:04:51.868754+03:30	25
696	-5000.00	payment	پرداخت سفارش 697	2025-10-01 15:23:48.396622+03:30	29
697	-5000.00	payment	پرداخت سفارش 698	2025-10-01 16:08:36.730219+03:30	122
698	-10000.00	payment	پرداخت سفارش 699	2025-10-01 16:32:52.012689+03:30	76
699	-5000.00	payment	پرداخت سفارش 700	2025-10-01 16:53:02.100363+03:30	44
700	-10000.00	payment	پرداخت سفارش 701	2025-10-01 17:03:16.286149+03:30	132
701	-5000.00	payment	پرداخت سفارش 702	2025-10-01 17:08:25.647778+03:30	52
702	-15000.00	payment	پرداخت سفارش 703	2025-10-01 18:20:12.484971+03:30	88
703	-5000.00	payment	پرداخت سفارش 704	2025-10-02 12:00:00.513043+03:30	66
704	-5000.00	payment	پرداخت سفارش 705	2025-10-02 12:03:40.319288+03:30	44
705	-5000.00	payment	پرداخت سفارش 706	2025-10-02 12:17:27.69296+03:30	25
706	-5000.00	payment	پرداخت سفارش 707	2025-10-02 13:13:19.793804+03:30	134
707	-5000.00	payment	پرداخت سفارش 708	2025-10-02 13:44:50.284093+03:30	76
708	-5000.00	payment	پرداخت سفارش 709	2025-10-02 13:48:40.401384+03:30	88
709	-15000.00	payment	پرداخت سفارش 710	2025-10-02 14:27:58.852866+03:30	52
710	-60000.00	payment	پرداخت سفارش 711	2025-10-02 15:32:52.885047+03:30	37
711	-25000.00	payment	پرداخت سفارش 712	2025-10-02 15:33:28.517992+03:30	37
712	-10000.00	payment	پرداخت سفارش 713	2025-10-04 13:35:56.99269+03:30	76
713	-5000.00	payment	پرداخت سفارش 714	2025-10-04 15:11:02.758032+03:30	106
714	-10000.00	payment	پرداخت سفارش 715	2025-10-04 15:45:18.750822+03:30	33
715	-5000.00	payment	پرداخت سفارش 716	2025-10-04 15:46:27.323459+03:30	33
716	-15000.00	payment	پرداخت سفارش 717	2025-10-04 15:52:48.964587+03:30	25
717	-10000.00	payment	پرداخت سفارش 718	2025-10-04 15:53:25.765437+03:30	25
718	-10000.00	payment	پرداخت سفارش 719	2025-10-04 17:54:05.900489+03:30	88
719	-20000.00	payment	پرداخت سفارش 720	2025-10-04 18:50:35.081314+03:30	37
720	-10000.00	payment	پرداخت سفارش 721	2025-10-05 10:49:37.5831+03:30	76
721	-5000.00	payment	پرداخت سفارش 722	2025-10-05 11:57:33.197417+03:30	44
722	-10000.00	payment	پرداخت سفارش 723	2025-10-05 13:21:16.612162+03:30	27
723	-5000.00	payment	پرداخت سفارش 724	2025-10-05 13:32:38.909567+03:30	68
724	-5000.00	payment	پرداخت سفارش 725	2025-10-05 14:33:33.811635+03:30	122
725	-5000.00	payment	پرداخت سفارش 726	2025-10-05 14:36:49.474488+03:30	58
726	-5000.00	payment	پرداخت سفارش 727	2025-10-05 15:09:41.847035+03:30	25
727	-5000.00	payment	پرداخت سفارش 728	2025-10-05 15:09:57.125872+03:30	25
728	-10000.00	payment	پرداخت سفارش 729	2025-10-05 15:27:22.869485+03:30	106
729	-5000.00	payment	پرداخت سفارش 730	2025-10-05 16:26:15.162904+03:30	80
730	-5000.00	payment	پرداخت سفارش 731	2025-10-05 16:41:44.495481+03:30	48
731	-40000.00	payment	پرداخت سفارش 732	2025-10-05 17:02:34.142653+03:30	52
732	-5000.00	payment	پرداخت سفارش 733	2025-10-05 17:02:49.795487+03:30	52
733	-5000.00	payment	پرداخت سفارش 734	2025-10-05 17:14:37.368548+03:30	76
734	-10000.00	payment	پرداخت سفارش 735	2025-10-05 17:55:13.601232+03:30	88
735	-40000.00	payment	پرداخت سفارش 736	2025-10-05 18:20:28.082937+03:30	37
736	-15000.00	payment	پرداخت سفارش 737	2025-10-05 18:20:57.830268+03:30	37
737	-10000.00	payment	پرداخت سفارش 738	2025-10-06 10:49:20.135336+03:30	88
738	-5000.00	payment	پرداخت سفارش 739	2025-10-06 12:09:39.331482+03:30	44
739	-5000.00	payment	پرداخت سفارش 740	2025-10-06 13:26:59.71898+03:30	94
740	-10000.00	payment	پرداخت سفارش 741	2025-10-06 14:57:58.127119+03:30	58
741	-5000.00	payment	پرداخت سفارش 742	2025-10-06 15:04:19.665849+03:30	56
742	-10000.00	payment	پرداخت سفارش 743	2025-10-06 15:28:57.07355+03:30	25
743	-5000.00	payment	پرداخت سفارش 744	2025-10-06 15:29:10.874162+03:30	25
744	-25000.00	payment	پرداخت سفارش 745	2025-10-06 16:05:31.043119+03:30	52
745	-5000.00	payment	پرداخت سفارش 746	2025-10-06 16:13:32.583199+03:30	52
746	-5000.00	payment	پرداخت سفارش 747	2025-10-06 16:48:35.70119+03:30	66
747	-5000.00	payment	پرداخت سفارش 748	2025-10-06 16:48:54.02987+03:30	68
748	-10000.00	payment	پرداخت سفارش 749	2025-10-06 16:52:53.962658+03:30	76
749	-5000.00	payment	پرداخت سفارش 750	2025-10-06 17:11:42.502821+03:30	52
750	-25000.00	payment	پرداخت سفارش 751	2025-10-06 17:51:28.502869+03:30	37
751	-25000.00	payment	پرداخت سفارش 752	2025-10-06 17:51:51.904243+03:30	37
752	-5000.00	payment	پرداخت سفارش 753	2025-10-06 18:00:25.667436+03:30	88
753	-10000.00	payment	پرداخت سفارش 754	2025-10-07 14:06:26.168022+03:30	128
754	-5000.00	payment	پرداخت سفارش 755	2025-10-07 14:10:21.498227+03:30	44
755	-10000.00	payment	پرداخت سفارش 756	2025-10-07 14:53:36.205073+03:30	25
756	-5000.00	payment	پرداخت سفارش 757	2025-10-07 14:53:52.809238+03:30	25
757	-5000.00	payment	پرداخت سفارش 758	2025-10-07 15:04:13.47051+03:30	58
758	-5000.00	payment	پرداخت سفارش 759	2025-10-07 15:11:02.13206+03:30	58
759	-5000.00	payment	پرداخت سفارش 760	2025-10-07 15:33:47.594136+03:30	25
760	-40000.00	payment	پرداخت سفارش 761	2025-10-07 15:45:29.580635+03:30	52
761	-15000.00	payment	پرداخت سفارش 762	2025-10-07 15:56:32.369216+03:30	94
762	-5000.00	payment	پرداخت سفارش 763	2025-10-07 16:31:50.134235+03:30	122
763	-10000.00	payment	پرداخت سفارش 764	2025-10-07 16:53:51.893062+03:30	76
764	-5000.00	payment	پرداخت سفارش 765	2025-10-07 16:56:35.686652+03:30	112
765	-10000.00	payment	پرداخت سفارش 766	2025-10-07 17:14:16.879264+03:30	52
766	-10000.00	payment	پرداخت سفارش 767	2025-10-07 17:22:47.802273+03:30	37
767	-10000.00	payment	پرداخت سفارش 768	2025-10-07 17:23:29.494065+03:30	37
768	-15000.00	payment	پرداخت سفارش 769	2025-10-07 17:48:13.590078+03:30	88
769	-5000.00	payment	پرداخت سفارش 770	2025-10-08 09:43:19.358698+03:30	56
770	-10000.00	payment	پرداخت سفارش 771	2025-10-08 10:44:47.692017+03:30	140
771	-5000.00	payment	پرداخت سفارش 772	2025-10-08 13:08:12.078768+03:30	68
772	-10000.00	payment	پرداخت سفارش 773	2025-10-08 13:41:28.350043+03:30	142
773	-5000.00	payment	پرداخت سفارش 774	2025-10-08 16:25:46.645488+03:30	25
774	780000.00	deposit	تسویه حساب برای نقش Customer	2025-10-08 16:43:12.650893+03:30	25
775	-5000.00	payment	پرداخت سفارش 775	2025-10-08 16:54:16.460788+03:30	25
776	-10000.00	payment	پرداخت سفارش 776	2025-10-08 17:06:24.189525+03:30	128
777	-20000.00	payment	پرداخت سفارش 777	2025-10-08 17:08:49.661004+03:30	88
778	-20000.00	payment	پرداخت سفارش 778	2025-10-08 17:14:01.042599+03:30	52
779	-20000.00	payment	پرداخت سفارش 779	2025-10-08 18:30:37.65979+03:30	37
780	-20000.00	payment	پرداخت سفارش 780	2025-10-08 18:31:32.961393+03:30	37
781	-10000.00	payment	پرداخت سفارش 781	2025-10-09 10:24:58.698473+03:30	116
782	-5000.00	payment	پرداخت سفارش 782	2025-10-09 11:51:14.768016+03:30	68
783	-10000.00	payment	پرداخت سفارش 783	2025-10-09 12:39:24.803979+03:30	25
784	-5000.00	payment	پرداخت سفارش 784	2025-10-09 12:41:01.023247+03:30	44
785	-5000.00	payment	پرداخت سفارش 785	2025-10-09 12:45:48.20858+03:30	144
786	-5000.00	payment	پرداخت سفارش 786	2025-10-09 13:04:38.476603+03:30	76
787	-15000.00	payment	پرداخت سفارش 787	2025-10-09 13:55:32.052115+03:30	88
788	-15000.00	payment	پرداخت سفارش 788	2025-10-11 12:24:23.490899+03:30	142
789	-5000.00	payment	پرداخت سفارش 789	2025-10-11 13:08:17.529957+03:30	118
790	-20000.00	payment	پرداخت سفارش 790	2025-10-11 14:12:04.468363+03:30	25
791	-5000.00	payment	پرداخت سفارش 791	2025-10-11 14:12:13.820939+03:30	25
792	-10000.00	payment	پرداخت سفارش 792	2025-10-11 14:29:18.121215+03:30	68
793	-5000.00	payment	پرداخت سفارش 793	2025-10-11 15:22:04.953325+03:30	48
794	-15000.00	payment	پرداخت سفارش 794	2025-10-11 15:36:00.428689+03:30	52
795	-5000.00	payment	پرداخت سفارش 795	2025-10-11 16:02:00.980346+03:30	44
796	-10000.00	payment	پرداخت سفارش 796	2025-10-11 16:28:38.4358+03:30	98
797	-5000.00	payment	پرداخت سفارش 797	2025-10-11 16:29:47.114485+03:30	25
798	-10000.00	payment	پرداخت سفارش 798	2025-10-11 16:58:31.205444+03:30	76
799	-25000.00	payment	پرداخت سفارش 799	2025-10-11 18:17:50.396251+03:30	37
800	-15000.00	payment	پرداخت سفارش 800	2025-10-11 18:20:31.68377+03:30	37
801	-15000.00	payment	پرداخت سفارش 801	2025-10-11 18:27:38.225396+03:30	88
802	-5000.00	payment	پرداخت سفارش 802	2025-10-12 14:06:50.047722+03:30	114
803	-5000.00	payment	پرداخت سفارش 803	2025-10-12 15:09:22.547315+03:30	29
804	-5000.00	payment	پرداخت سفارش 804	2025-10-12 15:50:32.030942+03:30	48
805	-5000.00	payment	پرداخت سفارش 805	2025-10-12 15:51:58.024657+03:30	68
806	-5000.00	payment	پرداخت سفارش 806	2025-10-12 16:10:59.914947+03:30	25
807	-5000.00	payment	پرداخت سفارش 807	2025-10-12 16:49:12.650649+03:30	76
808	-10000.00	payment	پرداخت سفارش 808	2025-10-12 17:20:01.206796+03:30	52
809	-5000.00	payment	پرداخت سفارش 809	2025-10-13 13:03:37.981396+03:30	132
810	-5000.00	payment	پرداخت سفارش 810	2025-10-13 14:16:28.651681+03:30	126
811	-20000.00	payment	پرداخت سفارش 811	2025-10-13 16:02:01.692482+03:30	94
812	-5000.00	payment	پرداخت سفارش 812	2025-10-13 16:03:50.945475+03:30	132
813	-5000.00	payment	پرداخت سفارش 813	2025-10-13 16:08:33.679447+03:30	132
814	-5000.00	payment	پرداخت سفارش 814	2025-10-13 16:11:37.674479+03:30	25
815	-10000.00	payment	پرداخت سفارش 815	2025-10-13 17:00:49.674947+03:30	88
816	-5000.00	payment	پرداخت سفارش 816	2025-10-13 17:21:09.82751+03:30	88
817	-50000.00	payment	پرداخت سفارش 817	2025-10-13 17:52:44.577425+03:30	37
818	-15000.00	payment	پرداخت سفارش 818	2025-10-13 17:54:32.775819+03:30	37
819	-5000.00	payment	پرداخت سفارش 819	2025-10-14 11:06:23.132937+03:30	68
820	-5000.00	payment	پرداخت سفارش 820	2025-10-14 13:38:27.654134+03:30	144
821	-5000.00	payment	پرداخت سفارش 821	2025-10-14 15:03:41.535467+03:30	25
822	-5000.00	payment	پرداخت سفارش 822	2025-10-14 16:28:37.180447+03:30	94
823	-5000.00	payment	پرداخت سفارش 823	2025-10-14 16:34:49.798334+03:30	78
824	-20000.00	payment	پرداخت سفارش 824	2025-10-14 17:58:04.418708+03:30	88
825	-55000.00	payment	پرداخت سفارش 825	2025-10-14 18:13:33.8596+03:30	37
826	-20000.00	payment	پرداخت سفارش 826	2025-10-14 18:14:41.619071+03:30	37
827	-5000.00	payment	پرداخت سفارش 827	2025-10-15 11:33:19.991959+03:30	106
828	-5000.00	payment	پرداخت سفارش 828	2025-10-15 12:26:15.383621+03:30	122
829	-10000.00	payment	پرداخت سفارش 829	2025-10-15 12:43:03.523277+03:30	76
830	-5000.00	payment	پرداخت سفارش 830	2025-10-15 12:43:23.486906+03:30	76
831	-10000.00	payment	پرداخت سفارش 831	2025-10-15 14:23:12.721211+03:30	58
832	-15000.00	payment	پرداخت سفارش 832	2025-10-15 14:39:46.413936+03:30	25
833	-5000.00	payment	پرداخت سفارش 833	2025-10-15 15:10:50.860946+03:30	94
834	-5000.00	payment	پرداخت سفارش 834	2025-10-15 16:06:55.741282+03:30	44
835	-10000.00	payment	پرداخت سفارش 835	2025-10-15 16:35:51.008378+03:30	52
836	-10000.00	payment	پرداخت سفارش 836	2025-10-15 16:57:41.966428+03:30	88
837	-15000.00	payment	پرداخت سفارش 837	2025-10-15 19:30:11.851563+03:30	37
838	-15000.00	payment	پرداخت سفارش 838	2025-10-15 19:30:37.154045+03:30	37
839	-10000.00	payment	پرداخت سفارش 839	2025-10-16 11:30:17.652186+03:30	25
840	-5000.00	payment	پرداخت سفارش 840	2025-10-16 11:58:43.077883+03:30	25
841	-5000.00	payment	پرداخت سفارش 841	2025-10-16 12:26:19.323107+03:30	134
842	-5000.00	payment	پرداخت سفارش 842	2025-10-16 12:28:44.01819+03:30	134
843	-20000.00	payment	پرداخت سفارش 843	2025-10-16 14:11:35.942928+03:30	37
844	-15000.00	payment	پرداخت سفارش 844	2025-10-16 14:12:02.715009+03:30	37
845	-5000.00	payment	پرداخت سفارش 845	2025-10-16 14:18:00.510207+03:30	58
846	-10000.00	payment	پرداخت سفارش 846	2025-10-16 14:29:02.503751+03:30	88
847	-5000.00	payment	پرداخت سفارش 847	2025-10-18 11:41:11.926636+03:30	66
848	-5000.00	payment	پرداخت سفارش 848	2025-10-18 12:11:29.421221+03:30	90
849	-5000.00	payment	پرداخت سفارش 849	2025-10-18 13:20:40.944882+03:30	132
850	-5000.00	payment	پرداخت سفارش 850	2025-10-18 13:33:22.410886+03:30	146
851	-5000.00	payment	پرداخت سفارش 851	2025-10-18 15:33:48.266076+03:30	122
852	-10000.00	payment	پرداخت سفارش 852	2025-10-18 15:41:49.313401+03:30	52
853	-10000.00	payment	پرداخت سفارش 853	2025-10-18 15:46:50.982505+03:30	33
854	-10000.00	payment	پرداخت سفارش 854	2025-10-18 15:58:00.550616+03:30	25
855	-5000.00	payment	پرداخت سفارش 855	2025-10-18 16:47:10.314896+03:30	112
856	-15000.00	payment	پرداخت سفارش 856	2025-10-18 17:18:48.108022+03:30	132
857	-5000.00	payment	پرداخت سفارش 857	2025-10-18 17:42:42.911324+03:30	88
858	-40000.00	payment	پرداخت سفارش 858	2025-10-18 18:45:41.394239+03:30	37
859	-5000.00	payment	پرداخت سفارش 859	2025-10-18 18:47:00.608365+03:30	37
860	-5000.00	payment	پرداخت سفارش 860	2025-10-19 12:15:29.847835+03:30	68
861	-5000.00	payment	پرداخت سفارش 861	2025-10-19 12:17:48.643532+03:30	106
862	-5000.00	payment	پرداخت سفارش 862	2025-10-19 12:18:31.608001+03:30	122
863	-10000.00	payment	پرداخت سفارش 863	2025-10-19 14:22:50.304348+03:30	150
864	-5000.00	payment	پرداخت سفارش 864	2025-10-19 14:51:37.343025+03:30	132
865	-15000.00	payment	پرداخت سفارش 865	2025-10-19 16:10:14.066318+03:30	88
866	-10000.00	payment	پرداخت سفارش 866	2025-10-19 16:22:23.106128+03:30	52
867	-15000.00	payment	پرداخت سفارش 867	2025-10-19 16:22:32.501271+03:30	52
868	-5000.00	payment	پرداخت سفارش 868	2025-10-19 16:24:56.915902+03:30	152
869	-5000.00	payment	پرداخت سفارش 869	2025-10-19 16:50:51.683876+03:30	48
870	-5000.00	payment	پرداخت سفارش 870	2025-10-21 11:57:48.158609+03:30	76
871	-5000.00	payment	پرداخت سفارش 871	2025-10-21 12:01:04.142893+03:30	31
872	-10000.00	payment	پرداخت سفارش 872	2025-10-21 12:40:13.114157+03:30	132
873	-5000.00	payment	پرداخت سفارش 873	2025-10-21 12:47:34.082807+03:30	48
874	-5000.00	payment	پرداخت سفارش 874	2025-10-21 13:13:56.342251+03:30	31
875	-5000.00	payment	پرداخت سفارش 875	2025-10-21 14:23:57.647499+03:30	106
876	-5000.00	payment	پرداخت سفارش 876	2025-10-21 15:00:51.534262+03:30	132
877	-10000.00	payment	پرداخت سفارش 877	2025-10-21 15:19:27.032914+03:30	94
878	-5000.00	payment	پرداخت سفارش 878	2025-10-21 16:01:46.712627+03:30	25
879	-10000.00	payment	پرداخت سفارش 879	2025-10-21 16:32:53.850987+03:30	52
880	-5000.00	payment	پرداخت سفارش 880	2025-10-21 16:39:07.673188+03:30	72
881	-5000.00	payment	پرداخت سفارش 881	2025-10-21 17:27:18.876962+03:30	88
882	-5000.00	payment	پرداخت سفارش 882	2025-10-22 09:25:55.757149+03:30	142
883	-5000.00	payment	پرداخت سفارش 883	2025-10-22 12:09:08.580831+03:30	132
884	-15000.00	payment	پرداخت سفارش 884	2025-10-22 15:12:11.340108+03:30	25
885	-20000.00	payment	پرداخت سفارش 885	2025-10-22 15:12:32.334101+03:30	25
886	-5000.00	payment	پرداخت سفارش 886	2025-10-22 15:48:12.582065+03:30	132
887	-5000.00	payment	پرداخت سفارش 887	2025-10-22 16:25:49.189127+03:30	80
888	-5000.00	payment	پرداخت سفارش 888	2025-10-22 16:47:14.615744+03:30	52
889	-15000.00	payment	پرداخت سفارش 889	2025-10-22 17:01:37.187317+03:30	52
890	-115000.00	payment	پرداخت سفارش 890	2025-10-22 18:05:36.345641+03:30	37
891	-50000.00	payment	پرداخت سفارش 891	2025-10-22 18:06:18.085593+03:30	37
892	-10000.00	payment	پرداخت سفارش 892	2025-10-23 11:01:53.66375+03:30	68
893	-10000.00	payment	پرداخت سفارش 893	2025-10-23 11:53:58.936827+03:30	68
894	-5000.00	payment	پرداخت سفارش 894	2025-10-23 13:34:11.687328+03:30	132
895	-5000.00	payment	پرداخت سفارش 895	2025-10-23 14:32:32.510084+03:30	52
896	-5000.00	payment	پرداخت سفارش 896	2025-10-23 14:46:53.703119+03:30	90
897	-10000.00	payment	پرداخت سفارش 897	2025-10-23 15:02:27.859067+03:30	37
898	-25000.00	payment	پرداخت سفارش 898	2025-10-23 15:04:32.144314+03:30	37
899	-5000.00	payment	پرداخت سفارش 899	2025-10-25 12:26:40.228647+03:30	98
900	-5000.00	payment	پرداخت سفارش 900	2025-10-25 12:49:02.638402+03:30	132
901	-5000.00	payment	پرداخت سفارش 901	2025-10-25 13:52:24.781675+03:30	90
902	-10000.00	payment	پرداخت سفارش 902	2025-10-25 14:09:29.181328+03:30	25
903	-15000.00	payment	پرداخت سفارش 903	2025-10-25 16:28:42.57646+03:30	52
904	-10000.00	payment	پرداخت سفارش 904	2025-10-25 16:28:57.121987+03:30	52
905	-10000.00	payment	پرداخت سفارش 905	2025-10-25 17:08:46.869979+03:30	114
906	-40000.00	payment	پرداخت سفارش 906	2025-10-25 18:19:19.135644+03:30	37
907	-50000.00	payment	پرداخت سفارش 907	2025-10-25 18:20:00.323804+03:30	37
908	-5000.00	payment	پرداخت سفارش 908	2025-10-26 10:29:27.505535+03:30	154
909	-5000.00	payment	پرداخت سفارش 909	2025-10-26 11:06:16.038143+03:30	106
910	-10000.00	payment	پرداخت سفارش 910	2025-10-26 12:38:40.825528+03:30	25
911	-5000.00	payment	پرداخت سفارش 911	2025-10-26 13:39:35.786596+03:30	48
912	-10000.00	payment	پرداخت سفارش 912	2025-10-26 13:42:59.859793+03:30	48
913	-10000.00	payment	پرداخت سفارش 913	2025-10-26 14:15:52.638432+03:30	76
914	-10000.00	payment	پرداخت سفارش 914	2025-10-26 14:23:48.762346+03:30	25
915	-5000.00	payment	پرداخت سفارش 915	2025-10-26 15:00:53.794705+03:30	44
916	-25000.00	payment	پرداخت سفارش 916	2025-10-26 15:52:45.334209+03:30	52
917	-5000.00	payment	پرداخت سفارش 917	2025-10-26 16:29:02.463467+03:30	94
918	-20000.00	payment	پرداخت سفارش 918	2025-10-26 17:49:28.247356+03:30	37
919	-45000.00	payment	پرداخت سفارش 919	2025-10-26 17:50:39.641969+03:30	37
920	-5000.00	payment	پرداخت سفارش 920	2025-10-27 09:14:23.305683+03:30	25
921	-10000.00	payment	پرداخت سفارش 921	2025-10-27 10:23:02.267051+03:30	132
922	-5000.00	payment	پرداخت سفارش 922	2025-10-27 10:54:54.329122+03:30	118
923	-15000.00	payment	پرداخت سفارش 923	2025-10-27 12:41:17.948478+03:30	25
924	-5000.00	payment	پرداخت سفارش 924	2025-10-27 12:41:30.23786+03:30	25
925	-5000.00	payment	پرداخت سفارش 925	2025-10-27 13:09:20.851726+03:30	94
926	-5000.00	payment	پرداخت سفارش 926	2025-10-27 13:23:00.201067+03:30	142
927	-5000.00	payment	پرداخت سفارش 927	2025-10-27 14:31:55.724838+03:30	122
928	-5000.00	payment	پرداخت سفارش 928	2025-10-27 14:34:25.66977+03:30	132
929	-5000.00	payment	پرداخت سفارش 929	2025-10-27 15:30:23.86497+03:30	25
930	-10000.00	payment	پرداخت سفارش 930	2025-10-27 15:32:22.867192+03:30	66
931	-5000.00	payment	پرداخت سفارش 931	2025-10-27 16:12:21.713416+03:30	78
932	-20000.00	payment	پرداخت سفارش 932	2025-10-27 17:02:24.256365+03:30	52
933	-20000.00	payment	پرداخت سفارش 933	2025-10-27 17:02:37.478744+03:30	52
934	-15000.00	payment	پرداخت سفارش 934	2025-10-27 17:37:18.447313+03:30	37
935	-40000.00	payment	پرداخت سفارش 935	2025-10-27 17:40:24.895306+03:30	37
936	-10000.00	payment	پرداخت سفارش 936	2025-10-28 12:55:58.687939+03:30	132
937	-20000.00	payment	پرداخت سفارش 937	2025-10-28 13:02:44.650913+03:30	25
938	-5000.00	payment	پرداخت سفارش 938	2025-10-28 13:02:57.186834+03:30	25
939	-5000.00	payment	پرداخت سفارش 939	2025-10-28 14:26:07.344238+03:30	58
940	-5000.00	payment	پرداخت سفارش 940	2025-10-28 15:43:28.304547+03:30	156
941	-10000.00	payment	پرداخت سفارش 941	2025-10-28 15:55:30.685668+03:30	76
942	-5000.00	payment	پرداخت سفارش 942	2025-10-28 15:59:22.29061+03:30	56
943	-5000.00	payment	پرداخت سفارش 943	2025-10-28 16:04:00.502713+03:30	68
944	-5000.00	payment	پرداخت سفارش 944	2025-10-28 16:04:11.129697+03:30	44
945	-5000.00	payment	پرداخت سفارش 945	2025-10-28 16:09:26.386422+03:30	44
946	-30000.00	payment	پرداخت سفارش 946	2025-10-28 17:29:09.662356+03:30	37
947	-35000.00	payment	پرداخت سفارش 947	2025-10-28 17:30:17.228172+03:30	37
948	-5000.00	payment	پرداخت سفارش 948	2025-10-29 12:57:40.57186+03:30	78
949	-5000.00	payment	پرداخت سفارش 949	2025-10-29 13:07:16.905473+03:30	132
950	-5000.00	payment	پرداخت سفارش 950	2025-10-29 13:53:20.450977+03:30	132
951	-20000.00	payment	پرداخت سفارش 951	2025-10-29 15:33:24.360811+03:30	25
952	-5000.00	payment	پرداخت سفارش 952	2025-10-29 16:02:42.884873+03:30	72
953	-15000.00	payment	پرداخت سفارش 953	2025-10-29 16:24:09.601012+03:30	158
954	-5000.00	payment	پرداخت سفارش 954	2025-10-29 16:28:10.961488+03:30	56
955	-5000.00	payment	پرداخت سفارش 955	2025-10-29 16:38:02.589855+03:30	44
956	-5000.00	payment	پرداخت سفارش 956	2025-10-29 18:15:41.066285+03:30	37
957	-25000.00	payment	پرداخت سفارش 957	2025-10-29 18:16:27.125787+03:30	37
958	-5000.00	payment	پرداخت سفارش 958	2025-10-30 12:14:24.882461+03:30	48
959	-5000.00	payment	پرداخت سفارش 959	2025-10-30 12:50:50.201665+03:30	25
960	-5000.00	payment	پرداخت سفارش 960	2025-10-30 12:51:15.311146+03:30	25
961	-5000.00	payment	پرداخت سفارش 961	2025-10-30 12:52:58.879726+03:30	25
962	-5000.00	payment	پرداخت سفارش 962	2025-10-30 12:53:31.724845+03:30	25
963	-5000.00	payment	پرداخت سفارش 963	2025-10-30 13:27:26.034104+03:30	156
964	-10000.00	payment	پرداخت سفارش 964	2025-10-30 13:29:51.445962+03:30	68
965	-5000.00	payment	پرداخت سفارش 965	2025-10-30 13:41:24.279898+03:30	122
966	-30000.00	payment	پرداخت سفارش 966	2025-10-30 13:54:17.113532+03:30	52
967	-5000.00	payment	پرداخت سفارش 967	2025-10-30 14:15:01.104726+03:30	68
968	-20000.00	payment	پرداخت سفارش 968	2025-10-30 14:53:02.960556+03:30	37
969	-5000.00	payment	پرداخت سفارش 969	2025-11-01 10:19:04.863588+03:30	134
970	-10000.00	payment	پرداخت سفارش 970	2025-11-01 12:06:26.523485+03:30	126
971	-5000.00	payment	پرداخت سفارش 971	2025-11-01 12:13:00.405308+03:30	132
972	-5000.00	payment	پرداخت سفارش 972	2025-11-01 13:54:41.11711+03:30	44
973	-5000.00	payment	پرداخت سفارش 973	2025-11-01 14:05:22.538924+03:30	122
974	-10000.00	payment	پرداخت سفارش 974	2025-11-01 14:32:54.000987+03:30	146
975	-10000.00	payment	پرداخت سفارش 975	2025-11-01 14:41:35.628374+03:30	48
976	-10000.00	payment	پرداخت سفارش 976	2025-11-01 14:54:46.13342+03:30	106
977	-5000.00	payment	پرداخت سفارش 977	2025-11-01 14:57:01.153127+03:30	150
978	-10000.00	payment	پرداخت سفارش 978	2025-11-01 14:57:16.515177+03:30	150
979	-5000.00	payment	پرداخت سفارش 979	2025-11-01 15:17:39.120583+03:30	68
980	-15000.00	payment	پرداخت سفارش 980	2025-11-01 16:00:27.429468+03:30	23
981	-10000.00	payment	پرداخت سفارش 981	2025-11-01 16:15:36.229321+03:30	76
982	-5000.00	payment	پرداخت سفارش 982	2025-11-01 16:35:31.43873+03:30	132
983	-70000.00	payment	پرداخت سفارش 983	2025-11-01 19:14:38.130338+03:30	37
984	-25000.00	payment	پرداخت سفارش 984	2025-11-01 19:15:07.533452+03:30	37
985	-5000.00	payment	پرداخت سفارش 985	2025-11-02 13:05:07.027827+03:30	132
986	-5000.00	payment	پرداخت سفارش 986	2025-11-02 13:22:01.884558+03:30	68
987	-5000.00	payment	پرداخت سفارش 987	2025-11-02 15:15:35.18458+03:30	132
988	-10000.00	payment	پرداخت سفارش 988	2025-11-02 15:38:42.58977+03:30	106
989	-25000.00	payment	پرداخت سفارش 989	2025-11-02 15:46:39.387711+03:30	25
990	-10000.00	payment	پرداخت سفارش 990	2025-11-02 15:46:52.69294+03:30	25
991	-5000.00	payment	پرداخت سفارش 991	2025-11-02 16:09:01.241022+03:30	72
992	-5000.00	payment	پرداخت سفارش 992	2025-11-02 16:31:14.534194+03:30	25
993	-10000.00	payment	پرداخت سفارش 993	2025-11-02 16:40:38.1408+03:30	132
994	-10000.00	payment	پرداخت سفارش 994	2025-11-02 18:44:09.369416+03:30	37
995	-50000.00	payment	پرداخت سفارش 995	2025-11-02 18:45:05.041004+03:30	37
996	-10000.00	payment	پرداخت سفارش 996	2025-11-03 14:09:18.814697+03:30	98
997	-5000.00	payment	پرداخت سفارش 997	2025-11-03 14:17:36.957664+03:30	66
998	-5000.00	payment	پرداخت سفارش 998	2025-11-03 14:18:25.253014+03:30	66
999	-5000.00	payment	پرداخت سفارش 999	2025-11-03 15:30:03.563645+03:30	66
1000	-20000.00	payment	پرداخت سفارش 1000	2025-11-03 15:58:43.843316+03:30	25
1001	-5000.00	payment	پرداخت سفارش 1001	2025-11-03 15:58:56.089673+03:30	25
1002	-5000.00	payment	پرداخت سفارش 1002	2025-11-03 16:18:25.467755+03:30	76
1003	-20000.00	payment	پرداخت سفارش 1003	2025-11-03 19:31:41.593551+03:30	37
1004	-15000.00	payment	پرداخت سفارش 1004	2025-11-03 19:32:05.651636+03:30	37
1005	-5000.00	payment	پرداخت سفارش 1005	2025-11-04 10:57:52.162094+03:30	56
1006	-5000.00	payment	پرداخت سفارش 1006	2025-11-04 13:13:10.31903+03:30	44
1007	-5000.00	payment	پرداخت سفارش 1007	2025-11-04 13:36:46.044273+03:30	132
1008	-5000.00	payment	پرداخت سفارش 1008	2025-11-04 14:02:18.684699+03:30	68
1009	-10000.00	payment	پرداخت سفارش 1009	2025-11-04 14:59:27.362494+03:30	48
1010	-25000.00	payment	پرداخت سفارش 1010	2025-11-04 15:00:52.890737+03:30	25
1011	-10000.00	payment	پرداخت سفارش 1011	2025-11-04 15:01:09.245886+03:30	25
1012	-10000.00	payment	پرداخت سفارش 1012	2025-11-04 16:34:59.153267+03:30	118
1013	-5000.00	payment	پرداخت سفارش 1013	2025-11-04 16:52:22.20187+03:30	118
1014	-10000.00	payment	پرداخت سفارش 1014	2025-11-05 13:24:16.942784+03:30	142
1015	-5000.00	payment	پرداخت سفارش 1015	2025-11-05 14:38:04.172175+03:30	44
1016	-5000.00	payment	پرداخت سفارش 1016	2025-11-05 14:46:34.332901+03:30	68
1017	-5000.00	payment	پرداخت سفارش 1017	2025-11-05 15:41:32.328753+03:30	25
1018	-5000.00	payment	پرداخت سفارش 1018	2025-11-05 15:42:33.612465+03:30	106
1019	-5000.00	payment	پرداخت سفارش 1019	2025-11-05 16:18:34.885152+03:30	106
1020	-5000.00	payment	پرداخت سفارش 1020	2025-11-06 11:52:24.043881+03:30	44
1021	-5000.00	payment	پرداخت سفارش 1021	2025-11-06 11:54:04.950549+03:30	44
1022	-5000.00	payment	پرداخت سفارش 1022	2025-11-06 12:36:37.1743+03:30	25
1023	-5000.00	payment	پرداخت سفارش 1023	2025-11-06 12:56:45.90078+03:30	25
1024	-5000.00	payment	پرداخت سفارش 1024	2025-11-06 13:25:13.355153+03:30	25
1025	-5000.00	payment	پرداخت سفارش 1025	2025-11-06 13:57:04.490965+03:30	56
1026	-50000.00	payment	پرداخت سفارش 1026	2025-11-06 18:40:46.247037+03:30	37
1027	-45000.00	payment	پرداخت سفارش 1027	2025-11-06 18:41:56.089337+03:30	37
1028	-5000.00	payment	پرداخت سفارش 1028	2025-11-08 11:47:49.591913+03:30	27
1029	-10000.00	payment	پرداخت سفارش 1029	2025-11-08 12:10:04.956554+03:30	76
1030	-10000.00	payment	پرداخت سفارش 1030	2025-11-08 12:24:23.275173+03:30	154
1031	-10000.00	payment	پرداخت سفارش 1031	2025-11-08 12:37:48.371662+03:30	44
1032	-5000.00	payment	پرداخت سفارش 1032	2025-11-08 15:06:21.62065+03:30	114
1033	-15000.00	payment	پرداخت سفارش 1033	2025-11-08 15:17:04.415329+03:30	132
1034	-5000.00	payment	پرداخت سفارش 1034	2025-11-08 16:01:48.548192+03:30	48
1035	-5000.00	payment	پرداخت سفارش 1035	2025-11-08 16:22:29.124334+03:30	174
1036	-5000.00	payment	پرداخت سفارش 1036	2025-11-08 16:23:43.123937+03:30	174
1037	-5000.00	payment	پرداخت سفارش 1037	2025-11-08 16:28:06.287837+03:30	68
1038	-20000.00	payment	پرداخت سفارش 1038	2025-11-08 16:33:33.47692+03:30	25
1039	-5000.00	payment	پرداخت سفارش 1039	2025-11-08 16:33:49.814232+03:30	25
1040	-5000.00	payment	پرداخت سفارش 1040	2025-11-08 16:40:58.657971+03:30	158
1041	-5000.00	payment	پرداخت سفارش 1041	2025-11-08 16:43:40.214537+03:30	25
1042	-10000.00	payment	پرداخت سفارش 1042	2025-11-08 16:53:57.912172+03:30	27
1043	-40000.00	payment	پرداخت سفارش 1043	2025-11-08 18:30:29.100572+03:30	37
1044	-20000.00	payment	پرداخت سفارش 1044	2025-11-08 18:30:57.005246+03:30	37
1045	-5000.00	payment	پرداخت سفارش 1045	2025-11-09 10:54:22.824121+03:30	106
1046	-5000.00	payment	پرداخت سفارش 1046	2025-11-09 11:54:25.970544+03:30	142
1047	-5000.00	payment	پرداخت سفارش 1047	2025-11-09 15:15:00.683347+03:30	132
1048	-5000.00	payment	پرداخت سفارش 1048	2025-11-09 15:26:48.948713+03:30	132
1049	-10000.00	payment	پرداخت سفارش 1049	2025-11-09 16:12:23.86115+03:30	58
1050	-5000.00	payment	پرداخت سفارش 1050	2025-11-09 16:12:46.272283+03:30	25
1051	-5000.00	payment	پرداخت سفارش 1051	2025-11-09 16:34:45.769695+03:30	25
1052	-10000.00	payment	پرداخت سفارش 1052	2025-11-09 16:35:37.942443+03:30	25
1053	-5000.00	payment	پرداخت سفارش 1053	2025-11-09 17:08:55.677357+03:30	158
1054	-10000.00	payment	پرداخت سفارش 1054	2025-11-09 18:50:32.642602+03:30	37
1055	-10000.00	payment	پرداخت سفارش 1055	2025-11-09 19:10:24.392394+03:30	37
1056	-45000.00	payment	پرداخت سفارش 1056	2025-11-09 19:43:25.224337+03:30	37
1057	-5000.00	payment	پرداخت سفارش 1057	2025-11-10 12:06:44.474998+03:30	174
1058	-5000.00	payment	پرداخت سفارش 1058	2025-11-10 14:22:24.328665+03:30	122
1059	-5000.00	payment	پرداخت سفارش 1059	2025-11-10 14:48:16.469916+03:30	98
1060	-5000.00	payment	پرداخت سفارش 1060	2025-11-10 14:54:35.459184+03:30	80
1061	-5000.00	payment	پرداخت سفارش 1061	2025-11-10 15:22:00.260476+03:30	164
1062	-15000.00	payment	پرداخت سفارش 1062	2025-11-10 16:44:45.690207+03:30	52
1063	-5000.00	payment	پرداخت سفارش 1066	2025-11-10 17:06:53.497951+03:30	68
1064	-10000.00	payment	پرداخت سفارش 1067	2025-11-10 17:09:21.02563+03:30	3
1065	-5000.00	payment	پرداخت سفارش 1070	2025-11-10 17:24:33.708825+03:30	156
1066	-25000.00	payment	پرداخت سفارش 1071	2025-11-10 19:12:59.039957+03:30	37
1067	-10000.00	payment	پرداخت سفارش 1074	2025-11-11 09:42:59.751255+03:30	3
1068	-5000.00	payment	پرداخت سفارش 1075	2025-11-11 12:11:35.718941+03:30	27
1069	-5000.00	payment	پرداخت سفارش 1076	2025-11-11 12:20:09.195637+03:30	56
1070	-5000.00	payment	پرداخت سفارش 1077	2025-11-11 13:29:47.190693+03:30	174
1071	-20000.00	payment	پرداخت سفارش 1078	2025-11-11 14:14:15.637643+03:30	132
1072	-10000.00	payment	پرداخت سفارش 1079	2025-11-11 14:18:55.769323+03:30	68
1073	-5000.00	payment	پرداخت سفارش 1080	2025-11-11 15:34:56.156615+03:30	132
1074	-20000.00	payment	پرداخت سفارش 1081	2025-11-11 15:43:34.913234+03:30	25
1075	-5000.00	payment	پرداخت سفارش 1082	2025-11-11 15:43:46.233602+03:30	25
1076	-5000.00	payment	پرداخت سفارش 1083	2025-11-11 15:47:30.171738+03:30	76
1077	-5000.00	payment	پرداخت سفارش 1084	2025-11-11 16:13:37.503828+03:30	66
1078	-10000.00	payment	پرداخت سفارش 1085	2025-11-11 17:04:22.223164+03:30	52
1079	-20000.00	payment	پرداخت سفارش 1086	2025-11-11 18:37:22.630885+03:30	37
1080	-30000.00	payment	پرداخت سفارش 1087	2025-11-11 18:38:05.081806+03:30	37
1081	-5000.00	payment	پرداخت سفارش 1088	2025-11-12 09:50:36.787882+03:30	66
1082	-5000.00	payment	پرداخت سفارش 1089	2025-11-12 12:25:43.097883+03:30	118
1083	-5000.00	payment	پرداخت سفارش 1090	2025-11-12 13:32:16.529341+03:30	168
1084	465000.00	deposit	تسویه حساب برای نقش Customer	2025-11-12 14:25:12.592351+03:30	25
1085	4000000.00	deposit	تسویه حساب برای نقش Customer	2025-11-12 15:21:41.349695+03:30	37
1086	-10000.00	payment	پرداخت سفارش 1091	2025-11-12 15:22:37.041305+03:30	90
1087	-10000.00	payment	پرداخت سفارش 1092	2025-11-12 15:28:00.228589+03:30	25
1088	-5000.00	payment	پرداخت سفارش 1093	2025-11-12 15:30:25.056457+03:30	184
1089	-10000.00	payment	پرداخت سفارش 1094	2025-11-12 16:01:55.231059+03:30	76
1090	-5000.00	payment	پرداخت سفارش 1095	2025-11-12 16:21:12.118906+03:30	158
1091	-10000.00	payment	پرداخت سفارش 1096	2025-11-12 16:54:20.78122+03:30	27
1092	-15000.00	payment	پرداخت سفارش 1097	2025-11-12 19:20:29.676349+03:30	37
1093	-10000.00	payment	پرداخت سفارش 1098	2025-11-12 19:21:08.032638+03:30	37
1094	-5000.00	payment	پرداخت سفارش 1099	2025-11-13 11:26:43.778958+03:30	142
1095	-5000.00	payment	پرداخت سفارش 1100	2025-11-13 11:44:33.532835+03:30	78
1096	-5000.00	payment	پرداخت سفارش 1101	2025-11-13 12:18:47.821118+03:30	174
1097	-10000.00	payment	پرداخت سفارش 1102	2025-11-13 12:39:47.485611+03:30	138
1098	-10000.00	payment	پرداخت سفارش 1103	2025-11-13 12:43:58.35808+03:30	138
1099	-5000.00	payment	پرداخت سفارش 1104	2025-11-13 12:46:50.463934+03:30	48
1100	-5000.00	payment	پرداخت سفارش 1105	2025-11-13 12:55:29.983094+03:30	56
1101	-5000.00	payment	پرداخت سفارش 1106	2025-11-13 13:40:20.518156+03:30	188
1102	-10000.00	payment	پرداخت سفارش 1107	2025-11-13 13:57:14.515781+03:30	160
1103	-15000.00	payment	پرداخت سفارش 1108	2025-11-15 12:30:06.896602+03:30	68
1104	-10000.00	payment	پرداخت سفارش 1109	2025-11-19 12:26:54.261906+03:30	106
1105	-15000.00	payment	پرداخت سفارش 1110	2025-11-19 12:27:27.078366+03:30	106
1106	-5000.00	payment	پرداخت سفارش 1111	2025-11-23 12:34:48.920282+03:30	132
1107	-10000.00	payment	پرداخت سفارش 1112	2025-11-23 13:20:48.134882+03:30	106
1108	-5000.00	payment	پرداخت سفارش 1113	2025-11-23 14:31:15.799869+03:30	68
1109	-20000.00	payment	پرداخت سفارش 1114	2025-11-23 15:56:10.817205+03:30	25
1110	-5000.00	payment	پرداخت سفارش 1115	2025-11-23 15:56:26.401035+03:30	25
1111	-5000.00	payment	پرداخت سفارش 1116	2025-11-23 16:05:40.866687+03:30	25
1112	-5000.00	payment	پرداخت سفارش 1117	2025-11-25 13:24:46.566484+03:30	132
1113	-50000.00	payment	پرداخت سفارش 1118	2025-11-25 14:41:11.992568+03:30	37
1114	-15000.00	payment	پرداخت سفارش 1119	2025-11-25 14:44:15.042236+03:30	37
1115	-10000.00	payment	پرداخت سفارش 1120	2025-11-25 15:22:10.380976+03:30	25
1116	-5000.00	payment	پرداخت سفارش 1121	2025-11-25 16:10:30.964433+03:30	76
1117	-5000.00	payment	پرداخت سفارش 1122	2025-11-26 11:28:30.351601+03:30	164
1118	-5000.00	payment	پرداخت سفارش 1123	2025-11-26 11:45:49.675607+03:30	78
1119	-5000.00	payment	پرداخت سفارش 1124	2025-11-26 14:37:13.762764+03:30	58
1120	-10000.00	payment	پرداخت سفارش 1125	2025-11-26 15:04:03.404539+03:30	27
1121	-5000.00	payment	پرداخت سفارش 1126	2025-11-26 15:42:38.171099+03:30	76
1122	-5000.00	payment	پرداخت سفارش 1127	2025-11-26 16:00:59.932283+03:30	132
1123	-5000.00	payment	پرداخت سفارش 1128	2025-11-26 16:04:10.099438+03:30	56
1124	-5000.00	payment	پرداخت سفارش 1129	2025-11-26 16:34:45.302292+03:30	66
1125	-5000.00	payment	پرداخت سفارش 1130	2025-11-27 11:58:01.43783+03:30	106
1126	-5000.00	payment	پرداخت سفارش 1131	2025-11-27 12:44:22.221441+03:30	25
1127	-70000.00	payment	پرداخت سفارش 1132	2025-11-27 13:24:45.995835+03:30	56
1128	-10000.00	payment	پرداخت سفارش 1133	2025-11-27 14:02:20.494295+03:30	194
1129	-10000.00	payment	پرداخت سفارش 1134	2025-11-27 14:07:11.467117+03:30	164
1130	-35000.00	payment	پرداخت سفارش 1135	2025-11-29 12:17:37.961025+03:30	37
1131	-5000.00	payment	پرداخت سفارش 1136	2025-11-29 12:39:32.387965+03:30	58
1132	-5000.00	payment	پرداخت سفارش 1137	2025-11-29 14:24:24.484915+03:30	132
1133	-10000.00	payment	پرداخت سفارش 1138	2025-11-29 14:33:23.90752+03:30	132
1134	-10000.00	payment	پرداخت سفارش 1139	2025-11-29 15:23:31.298832+03:30	76
1135	-25000.00	payment	پرداخت سفارش 1140	2025-11-29 15:24:37.67596+03:30	25
1136	-10000.00	payment	پرداخت سفارش 1141	2025-11-29 15:24:53.020014+03:30	25
1137	-5000.00	payment	پرداخت سفارش 1142	2025-11-29 15:54:20.795846+03:30	56
1138	-5000.00	payment	پرداخت سفارش 1143	2025-11-29 16:08:43.603104+03:30	72
1139	-10000.00	payment	پرداخت سفارش 1144	2025-11-30 10:12:20.107214+03:30	106
1140	-35000.00	payment	پرداخت سفارش 1145	2025-11-30 12:00:07.513207+03:30	25
1141	-5000.00	payment	پرداخت سفارش 1146	2025-11-30 12:22:28.917336+03:30	44
1142	-10000.00	payment	پرداخت سفارش 1147	2025-11-30 15:28:47.437655+03:30	25
1143	-15000.00	payment	پرداخت سفارش 1148	2025-11-30 15:45:25.757317+03:30	76
1144	-10000.00	payment	پرداخت سفارش 1149	2025-11-30 15:50:44.683909+03:30	31
1145	-5000.00	payment	پرداخت سفارش 1150	2025-11-30 16:27:45.188385+03:30	98
1146	-5000.00	payment	پرداخت سفارش 1151	2025-12-01 12:57:03.227956+03:30	174
1147	-20000.00	payment	پرداخت سفارش 1152	2025-12-01 13:17:16.703298+03:30	150
1148	-5000.00	payment	پرداخت سفارش 1153	2025-12-01 14:26:18.300246+03:30	76
1149	-5000.00	payment	پرداخت سفارش 1154	2025-12-01 14:29:42.668133+03:30	94
1150	-5000.00	payment	پرداخت سفارش 1155	2025-12-01 14:42:35.681907+03:30	76
1151	-20000.00	payment	پرداخت سفارش 1156	2025-12-01 15:19:30.86245+03:30	31
1152	-10000.00	payment	پرداخت سفارش 1157	2025-12-01 15:46:32.071014+03:30	52
1153	-5000.00	payment	پرداخت سفارش 1158	2025-12-01 16:06:08.073403+03:30	56
1154	-5000.00	payment	پرداخت سفارش 1159	2025-12-01 16:06:20.445807+03:30	196
1155	-5000.00	payment	پرداخت سفارش 1160	2025-12-01 16:27:37.187784+03:30	114
1156	-5000.00	payment	پرداخت سفارش 1161	2025-12-01 16:27:37.606742+03:30	114
1157	-5000.00	payment	پرداخت سفارش 1162	2025-12-01 16:27:38.528924+03:30	114
1158	-5000.00	payment	پرداخت سفارش 1163	2025-12-01 16:27:38.788795+03:30	114
1159	-5000.00	payment	پرداخت سفارش 1164	2025-12-01 16:39:16.866011+03:30	78
1160	-5000.00	payment	پرداخت سفارش 1165	2025-12-01 16:48:48.528938+03:30	138
1161	-5000.00	payment	پرداخت سفارش 1166	2025-12-02 11:15:57.926878+03:30	128
1162	-10000.00	payment	پرداخت سفارش 1167	2025-12-02 13:45:30.867323+03:30	58
1163	-5000.00	payment	پرداخت سفارش 1168	2025-12-02 13:51:34.537996+03:30	56
1164	-5000.00	payment	پرداخت سفارش 1169	2025-12-02 14:53:06.453925+03:30	25
1165	-5000.00	payment	پرداخت سفارش 1170	2025-12-02 14:53:17.217072+03:30	25
1166	-5000.00	payment	پرداخت سفارش 1171	2025-12-02 14:53:53.291083+03:30	80
1167	-5000.00	payment	پرداخت سفارش 1172	2025-12-02 15:44:40.499317+03:30	132
1168	-5000.00	payment	پرداخت سفارش 1173	2025-12-02 16:28:42.53284+03:30	78
1169	-10000.00	payment	پرداخت سفارش 1174	2025-12-02 16:35:20.233493+03:30	56
1170	-70000.00	payment	پرداخت سفارش 1175	2025-12-02 16:35:24.109621+03:30	196
1171	-10000.00	payment	پرداخت سفارش 1176	2025-12-02 17:07:13.819832+03:30	122
1172	-5000.00	payment	پرداخت سفارش 1177	2025-12-03 13:39:49.582874+03:30	80
1173	-15000.00	payment	پرداخت سفارش 1178	2025-12-03 14:03:59.691524+03:30	66
1174	-5000.00	payment	پرداخت سفارش 1179	2025-12-03 14:26:59.393965+03:30	114
1175	-5000.00	payment	پرداخت سفارش 1180	2025-12-03 14:31:09.054696+03:30	25
1176	-5000.00	payment	پرداخت سفارش 1181	2025-12-03 14:46:09.011517+03:30	198
1177	-10000.00	payment	پرداخت سفارش 1182	2025-12-03 14:54:18.230525+03:30	98
1178	-5000.00	payment	پرداخت سفارش 1183	2025-12-03 15:48:32.461182+03:30	132
1179	-5000.00	payment	پرداخت سفارش 1184	2025-12-03 15:53:33.015711+03:30	76
1180	-5000.00	payment	پرداخت سفارش 1185	2025-12-03 16:23:56.881415+03:30	52
1181	-15000.00	payment	پرداخت سفارش 1186	2025-12-03 16:24:18.276819+03:30	52
1182	-5000.00	payment	پرداخت سفارش 1187	2025-12-04 12:14:36.363201+03:30	80
1183	-5000.00	payment	پرداخت سفارش 1188	2025-12-04 13:22:33.749914+03:30	90
1184	-10000.00	payment	پرداخت سفارش 1189	2025-12-04 13:43:02.821852+03:30	122
1185	-5000.00	payment	پرداخت سفارش 1190	2025-12-06 12:30:13.274293+03:30	132
1186	-5000.00	payment	پرداخت سفارش 1191	2025-12-06 14:00:04.714748+03:30	154
1187	-10000.00	payment	پرداخت سفارش 1192	2025-12-06 14:06:19.393483+03:30	142
1188	-5000.00	payment	پرداخت سفارش 1193	2025-12-06 14:20:57.913073+03:30	90
1189	-5000.00	payment	پرداخت سفارش 1194	2025-12-06 14:35:08.696535+03:30	56
1190	-20000.00	payment	پرداخت سفارش 1195	2025-12-06 14:39:54.335598+03:30	25
1191	-10000.00	payment	پرداخت سفارش 1196	2025-12-06 14:40:06.953446+03:30	25
1192	-5000.00	payment	پرداخت سفارش 1197	2025-12-06 15:05:52.212623+03:30	25
1193	-10000.00	payment	پرداخت سفارش 1198	2025-12-06 15:30:45.508075+03:30	27
1194	-20000.00	payment	پرداخت سفارش 1199	2025-12-06 15:42:41.370628+03:30	132
1195	-10000.00	payment	پرداخت سفارش 1200	2025-12-06 15:50:27.011697+03:30	142
1196	-20000.00	payment	پرداخت سفارش 1201	2025-12-06 15:55:01.986412+03:30	106
1197	-15000.00	payment	پرداخت سفارش 1202	2025-12-06 17:33:25.49796+03:30	98
1198	-5000.00	payment	پرداخت سفارش 1203	2025-12-07 11:32:06.827829+03:30	138
1199	-5000.00	payment	پرداخت سفارش 1204	2025-12-07 12:51:08.744655+03:30	68
1200	-10000.00	payment	پرداخت سفارش 1205	2025-12-07 12:53:11.851843+03:30	200
1201	-15000.00	payment	پرداخت سفارش 1206	2025-12-07 13:44:15.686218+03:30	204
1202	-10000.00	payment	پرداخت سفارش 1207	2025-12-07 13:52:30.143658+03:30	98
1203	-5000.00	payment	پرداخت سفارش 1208	2025-12-07 14:45:40.463405+03:30	56
1204	-5000.00	payment	پرداخت سفارش 1209	2025-12-07 15:04:25.042887+03:30	25
1205	-5000.00	payment	پرداخت سفارش 1210	2025-12-07 15:04:49.532422+03:30	25
1206	-10000.00	payment	پرداخت سفارش 1211	2025-12-07 15:07:18.263791+03:30	106
1207	-5000.00	payment	پرداخت سفارش 1212	2025-12-07 15:22:22.176794+03:30	80
1208	-20000.00	payment	پرداخت سفارش 1213	2025-12-07 15:29:06.135415+03:30	66
1209	-5000.00	payment	پرداخت سفارش 1214	2025-12-07 15:38:31.205+03:30	25
1210	-5000.00	payment	پرداخت سفارش 1215	2025-12-07 16:02:19.925792+03:30	76
1211	-5000.00	payment	پرداخت سفارش 1216	2025-12-07 16:03:13.827353+03:30	56
1212	-5000.00	payment	پرداخت سفارش 1217	2025-12-07 16:51:33.091205+03:30	52
1213	-10000.00	payment	پرداخت سفارش 1218	2025-12-07 16:51:47.116305+03:30	52
1214	-5000.00	payment	پرداخت سفارش 1219	2025-12-08 12:39:30.068328+03:30	200
1215	-5000.00	payment	پرداخت سفارش 1220	2025-12-08 13:23:09.020406+03:30	78
1216	-5000.00	payment	پرداخت سفارش 1221	2025-12-08 13:36:09.992826+03:30	154
1217	-5000.00	payment	پرداخت سفارش 1222	2025-12-08 13:36:48.58312+03:30	128
1218	-5000.00	payment	پرداخت سفارش 1223	2025-12-08 13:47:53.572878+03:30	56
1219	-5000.00	payment	پرداخت سفارش 1224	2025-12-08 13:57:54.787123+03:30	90
1220	-5000.00	payment	پرداخت سفارش 1225	2025-12-08 16:32:32.749864+03:30	78
1221	-10000.00	payment	پرداخت سفارش 1226	2025-12-08 16:35:19.63132+03:30	31
1222	-5000.00	payment	پرداخت سفارش 1227	2025-12-08 17:28:31.645508+03:30	154
1223	-5000.00	payment	پرداخت سفارش 1228	2025-12-09 11:49:24.182774+03:30	132
1224	-10000.00	payment	پرداخت سفارش 1229	2025-12-09 13:02:00.557211+03:30	132
1225	-5000.00	payment	پرداخت سفارش 1230	2025-12-09 13:06:37.971345+03:30	202
1226	-5000.00	payment	پرداخت سفارش 1231	2025-12-09 13:18:49.143663+03:30	202
1227	-5000.00	payment	پرداخت سفارش 1232	2025-12-09 13:28:50.667288+03:30	66
1228	-10000.00	payment	پرداخت سفارش 1233	2025-12-09 13:40:39.03773+03:30	120
1229	-5000.00	payment	پرداخت سفارش 1234	2025-12-09 14:02:31.855826+03:30	164
1230	-5000.00	payment	پرداخت سفارش 1235	2025-12-09 14:24:13.997599+03:30	70
1231	-10000.00	payment	پرداخت سفارش 1236	2025-12-09 15:29:57.782069+03:30	52
1232	-15000.00	payment	پرداخت سفارش 1237	2025-12-09 15:30:16.307946+03:30	52
1233	-10000.00	payment	پرداخت سفارش 1238	2025-12-09 16:23:50.207195+03:30	27
1234	-5000.00	payment	پرداخت سفارش 1239	2025-12-09 16:47:07.476624+03:30	70
1235	-5000.00	payment	پرداخت سفارش 1240	2025-12-09 17:03:02.282693+03:30	25
1236	-10000.00	payment	پرداخت سفارش 1241	2025-12-09 17:03:16.661098+03:30	25
1237	-10000.00	payment	پرداخت سفارش 1242	2025-12-10 13:27:09.018554+03:30	56
1238	-5000.00	payment	پرداخت سفارش 1243	2025-12-10 13:28:07.265038+03:30	202
1239	-5000.00	payment	پرداخت سفارش 1244	2025-12-10 13:47:26.889626+03:30	56
1240	-5000.00	payment	پرداخت سفارش 1245	2025-12-10 13:53:31.919311+03:30	70
1241	-5000.00	payment	پرداخت سفارش 1246	2025-12-10 14:19:14.28091+03:30	90
1242	-15000.00	payment	پرداخت سفارش 1247	2025-12-10 15:56:44.143122+03:30	76
1243	-10000.00	payment	پرداخت سفارش 1248	2025-12-10 16:04:53.723572+03:30	132
1244	-10000.00	payment	پرداخت سفارش 1249	2025-12-10 16:10:01.28463+03:30	25
1245	-10000.00	payment	پرداخت سفارش 1250	2025-12-10 16:10:20.495922+03:30	25
1246	-20000.00	payment	پرداخت سفارش 1251	2025-12-10 16:25:31.068582+03:30	52
1247	-10000.00	payment	پرداخت سفارش 1252	2025-12-11 10:55:02.132108+03:30	58
1248	-10000.00	payment	پرداخت سفارش 1253	2025-12-11 12:09:02.545993+03:30	106
1249	-5000.00	payment	پرداخت سفارش 1254	2025-12-11 12:44:55.51187+03:30	25
1250	-5000.00	payment	پرداخت سفارش 1255	2025-12-11 13:00:12.548611+03:30	154
1251	240000.00	deposit	تسویه حساب برای نقش Customer	2025-12-11 13:05:54.605701+03:30	25
1252	-5000.00	payment	پرداخت سفارش 1256	2025-12-11 13:22:52.410836+03:30	25
1253	-10000.00	payment	پرداخت سفارش 1257	2025-12-11 13:36:13.787984+03:30	56
1254	-5000.00	payment	پرداخت سفارش 1258	2025-12-11 13:50:30.033979+03:30	56
1255	-5000.00	payment	پرداخت سفارش 1259	2025-12-11 16:10:46.500425+03:30	154
1256	-5000.00	payment	پرداخت سفارش 1260	2025-12-13 11:56:37.532239+03:30	68
1257	-5000.00	payment	پرداخت سفارش 1261	2025-12-13 12:40:54.170361+03:30	126
1258	-5000.00	payment	پرداخت سفارش 1262	2025-12-13 12:51:03.105269+03:30	80
1259	-5000.00	payment	پرداخت سفارش 1263	2025-12-13 13:10:45.561275+03:30	68
1260	-10000.00	payment	پرداخت سفارش 1264	2025-12-13 13:15:50.014256+03:30	25
1261	-5000.00	payment	پرداخت سفارش 1265	2025-12-13 13:16:06.086648+03:30	25
1262	-5000.00	payment	پرداخت سفارش 1266	2025-12-13 15:17:50.17353+03:30	66
1263	-5000.00	payment	پرداخت سفارش 1267	2025-12-13 15:59:10.796537+03:30	128
1264	-10000.00	payment	پرداخت سفارش 1268	2025-12-13 16:12:50.477983+03:30	76
1265	-15000.00	payment	پرداخت سفارش 1269	2025-12-13 16:21:10.009286+03:30	25
1266	-5000.00	payment	پرداخت سفارش 1270	2025-12-13 16:22:18.110421+03:30	25
1267	-10000.00	payment	پرداخت سفارش 1271	2025-12-13 16:30:58.904722+03:30	52
1268	-10000.00	payment	پرداخت سفارش 1272	2025-12-14 11:17:28.703831+03:30	33
1269	-5000.00	payment	پرداخت سفارش 1273	2025-12-14 11:23:47.130544+03:30	186
1270	-5000.00	payment	پرداخت سفارش 1274	2025-12-14 14:09:51.825122+03:30	68
1271	-5000.00	payment	پرداخت سفارش 1275	2025-12-14 14:59:27.848511+03:30	68
1272	-20000.00	payment	پرداخت سفارش 1276	2025-12-14 15:16:08.234262+03:30	25
1273	-5000.00	payment	پرداخت سفارش 1277	2025-12-14 15:16:18.857655+03:30	25
1274	-5000.00	payment	پرداخت سفارش 1278	2025-12-14 15:24:04.283541+03:30	76
1275	-40000.00	payment	پرداخت سفارش 1279	2025-12-14 15:47:56.569904+03:30	52
1276	-35000.00	payment	پرداخت سفارش 1280	2025-12-14 15:48:25.23964+03:30	52
1277	-5000.00	payment	پرداخت سفارش 1281	2025-12-14 16:16:57.401241+03:30	106
1278	-15000.00	payment	پرداخت سفارش 1282	2025-12-14 16:26:47.522736+03:30	126
1279	-5000.00	payment	پرداخت سفارش 1283	2025-12-14 16:56:17.975564+03:30	72
1280	-15000.00	payment	پرداخت سفارش 1284	2025-12-14 17:00:55.256853+03:30	52
1281	-5000.00	payment	پرداخت سفارش 1285	2025-12-14 17:04:42.08458+03:30	98
1282	-5000.00	payment	پرداخت سفارش 1286	2025-12-14 17:06:25.780221+03:30	33
1283	-5000.00	payment	پرداخت سفارش 1287	2025-12-15 12:11:01.541163+03:30	56
1284	-5000.00	payment	پرداخت سفارش 1288	2025-12-15 12:59:58.578751+03:30	76
1285	-10000.00	payment	پرداخت سفارش 1289	2025-12-15 14:27:05.20013+03:30	208
1286	-5000.00	payment	پرداخت سفارش 1290	2025-12-15 14:30:21.833915+03:30	208
1287	-10000.00	payment	پرداخت سفارش 1291	2025-12-15 14:33:28.734794+03:30	27
1288	-15000.00	payment	پرداخت سفارش 1292	2025-12-15 15:39:41.305685+03:30	52
1289	-15000.00	payment	پرداخت سفارش 1293	2025-12-15 15:45:00.234859+03:30	25
1290	-10000.00	payment	پرداخت سفارش 1294	2025-12-15 15:45:09.594465+03:30	25
1291	-5000.00	payment	پرداخت سفارش 1295	2025-12-15 15:59:41.193271+03:30	33
1292	-15000.00	payment	پرداخت سفارش 1296	2025-12-15 16:09:36.065202+03:30	212
1293	-5000.00	payment	پرداخت سفارش 1297	2025-12-15 16:12:48.265432+03:30	210
1294	-10000.00	payment	پرداخت سفارش 1298	2025-12-15 16:33:00.429278+03:30	90
1295	-5000.00	payment	پرداخت سفارش 1299	2025-12-15 17:51:05.162519+03:30	208
1296	-5000.00	payment	پرداخت سفارش 1300	2025-12-16 10:21:03.585242+03:30	204
1297	-5000.00	payment	پرداخت سفارش 1301	2025-12-16 12:23:40.876304+03:30	132
1298	-5000.00	payment	پرداخت سفارش 1302	2025-12-16 12:47:12.130163+03:30	132
1299	-10000.00	payment	پرداخت سفارش 1303	2025-12-16 13:10:23.395259+03:30	186
1300	-5000.00	payment	پرداخت سفارش 1304	2025-12-16 13:52:43.42782+03:30	200
1301	-5000.00	payment	پرداخت سفارش 1305	2025-12-16 14:20:08.438183+03:30	164
1302	-5000.00	payment	پرداخت سفارش 1306	2025-12-16 14:26:01.00479+03:30	70
1303	-5000.00	payment	پرداخت سفارش 1307	2025-12-16 15:00:39.840762+03:30	70
1304	-20000.00	payment	پرداخت سفارش 1308	2025-12-16 15:12:59.466167+03:30	25
1305	-5000.00	payment	پرداخت سفارش 1309	2025-12-16 15:29:33.838816+03:30	132
1306	-5000.00	payment	پرداخت سفارش 1310	2025-12-16 15:41:34.884527+03:30	132
1307	-10000.00	payment	پرداخت سفارش 1311	2025-12-16 16:02:11.413337+03:30	68
1308	-10000.00	payment	پرداخت سفارش 1312	2025-12-16 16:15:21.022913+03:30	76
1309	-5000.00	payment	پرداخت سفارش 1313	2025-12-16 16:27:05.306874+03:30	70
1310	-5000.00	payment	پرداخت سفارش 1314	2025-12-16 16:45:49.391503+03:30	132
1311	-110000.00	payment	پرداخت سفارش 1315	2025-12-16 16:50:50.148518+03:30	210
1312	-5000.00	payment	پرداخت سفارش 1316	2025-12-16 16:54:38.194852+03:30	52
1313	-5000.00	payment	پرداخت سفارش 1317	2025-12-17 10:56:00.164403+03:30	68
1314	-5000.00	payment	پرداخت سفارش 1318	2025-12-17 11:34:36.042864+03:30	186
1315	-15000.00	payment	پرداخت سفارش 1319	2025-12-17 14:00:04.600292+03:30	200
1316	-15000.00	payment	پرداخت سفارش 1320	2025-12-17 14:53:43.364809+03:30	33
1317	-5000.00	payment	پرداخت سفارش 1321	2025-12-17 15:47:36.785884+03:30	33
1318	-5000.00	payment	پرداخت سفارش 1322	2025-12-17 15:53:25.151109+03:30	126
1319	-10000.00	payment	پرداخت سفارش 1323	2025-12-17 16:01:53.106324+03:30	25
1320	-5000.00	payment	پرداخت سفارش 1324	2025-12-17 16:02:05.587695+03:30	25
1321	-15000.00	payment	پرداخت سفارش 1325	2025-12-17 16:02:23.717664+03:30	194
1322	-5000.00	payment	پرداخت سفارش 1326	2025-12-17 16:37:06.15959+03:30	52
1323	-5000.00	payment	پرداخت سفارش 1327	2025-12-17 16:53:28.25383+03:30	78
1324	-30000.00	payment	پرداخت سفارش 1328	2025-12-17 19:22:56.129396+03:30	37
1325	-5000.00	payment	پرداخت سفارش 1329	2025-12-17 19:24:02.735197+03:30	37
1326	-5000.00	payment	پرداخت سفارش 1330	2025-12-18 09:27:52.112846+03:30	186
1327	-5000.00	payment	پرداخت سفارش 1331	2025-12-18 11:24:52.789089+03:30	120
1328	-5000.00	payment	پرداخت سفارش 1332	2025-12-18 11:28:40.726341+03:30	25
1329	-5000.00	payment	پرداخت سفارش 1333	2025-12-18 12:17:33.209404+03:30	212
1330	-5000.00	payment	پرداخت سفارش 1334	2025-12-18 12:32:06.361012+03:30	150
1331	-5000.00	payment	پرداخت سفارش 1335	2025-12-18 12:37:36.000722+03:30	76
1332	-10000.00	payment	پرداخت سفارش 1336	2025-12-18 12:41:35.434633+03:30	120
1333	-5000.00	payment	پرداخت سفارش 1337	2025-12-18 12:55:33.548362+03:30	68
1334	-5000.00	payment	پرداخت سفارش 1338	2025-12-18 13:22:22.449325+03:30	150
1335	-10000.00	payment	پرداخت سفارش 1339	2025-12-18 14:18:41.704607+03:30	216
1336	-15000.00	payment	پرداخت سفارش 1340	2025-12-18 14:35:50.999781+03:30	37
1337	-5000.00	payment	پرداخت سفارش 1341	2025-12-20 10:35:06.456901+03:30	78
1338	-10000.00	payment	پرداخت سفارش 1342	2025-12-20 10:44:47.60995+03:30	184
1339	-15000.00	payment	پرداخت سفارش 1343	2025-12-20 11:46:41.085228+03:30	68
1340	-110000.00	payment	پرداخت سفارش 1344	2025-12-20 12:01:56.13611+03:30	204
1341	-20000.00	payment	پرداخت سفارش 1345	2025-12-20 12:41:02.273991+03:30	150
1342	-5000.00	payment	پرداخت سفارش 1346	2025-12-20 13:30:42.714121+03:30	150
1343	-10000.00	payment	پرداخت سفارش 1347	2025-12-20 13:56:20.470765+03:30	68
1344	-10000.00	payment	پرداخت سفارش 1348	2025-12-21 12:32:04.893126+03:30	194
1345	-5000.00	payment	پرداخت سفارش 1349	2025-12-21 12:41:05.537731+03:30	120
1346	-15000.00	payment	پرداخت سفارش 1350	2025-12-21 13:35:39.091912+03:30	68
1347	-10000.00	payment	پرداخت سفارش 1351	2025-12-21 13:46:37.993273+03:30	200
1348	-5000.00	payment	پرداخت سفارش 1352	2025-12-21 14:49:06.756418+03:30	72
1349	-5000.00	payment	پرداخت سفارش 1353	2025-12-21 15:11:22.835887+03:30	68
1350	-5000.00	payment	پرداخت سفارش 1354	2025-12-21 15:19:39.064822+03:30	128
1351	-10000.00	payment	پرداخت سفارش 1355	2025-12-21 16:03:34.774909+03:30	184
1352	-10000.00	payment	پرداخت سفارش 1356	2025-12-21 16:12:00.725565+03:30	184
1353	-10000.00	payment	پرداخت سفارش 1357	2025-12-22 12:07:23.180473+03:30	218
1354	-5000.00	payment	پرداخت سفارش 1358	2025-12-22 13:28:35.255986+03:30	142
1355	-5000.00	payment	پرداخت سفارش 1359	2025-12-22 13:53:31.831479+03:30	220
1356	-5000.00	payment	پرداخت سفارش 1360	2025-12-22 14:14:43.174266+03:30	25
1357	-5000.00	payment	پرداخت سفارش 1361	2025-12-22 14:47:52.477947+03:30	27
1358	-5000.00	payment	پرداخت سفارش 1362	2025-12-22 15:13:47.788071+03:30	174
1359	-5000.00	payment	پرداخت سفارش 1363	2025-12-22 15:36:01.620662+03:30	70
1360	-10000.00	payment	پرداخت سفارش 1364	2025-12-22 16:41:04.948076+03:30	118
1361	-5000.00	payment	پرداخت سفارش 1365	2025-12-23 11:04:26.327312+03:30	194
1362	-5000.00	payment	پرداخت سفارش 1366	2025-12-23 12:21:50.558363+03:30	194
1363	-20000.00	payment	پرداخت سفارش 1367	2025-12-23 13:35:19.38333+03:30	218
1364	-5000.00	payment	پرداخت سفارش 1368	2025-12-23 15:20:54.298876+03:30	90
1365	-10000.00	payment	پرداخت سفارش 1369	2025-12-23 15:57:07.271628+03:30	25
1366	-5000.00	payment	پرداخت سفارش 1370	2025-12-23 16:05:10.165476+03:30	194
1367	-5000.00	payment	پرداخت سفارش 1371	2025-12-23 16:13:35.223322+03:30	70
1368	-5000.00	payment	پرداخت سفارش 1372	2025-12-23 16:26:25.758924+03:30	66
1369	-15000.00	payment	پرداخت سفارش 1373	2025-12-23 16:26:48.597068+03:30	76
1370	-5000.00	payment	پرداخت سفارش 1374	2025-12-23 16:28:34.603173+03:30	25
1371	-5000.00	payment	پرداخت سفارش 1375	2025-12-23 16:28:47.998484+03:30	25
1372	-20000.00	payment	پرداخت سفارش 1376	2025-12-24 11:19:03.493817+03:30	204
1373	-5000.00	payment	پرداخت سفارش 1377	2025-12-24 12:20:49.834462+03:30	122
1374	-5000.00	payment	پرداخت سفارش 1378	2025-12-24 14:55:21.393184+03:30	94
1375	-10000.00	payment	پرداخت سفارش 1379	2025-12-24 16:31:04.371834+03:30	132
1376	-5000.00	payment	پرداخت سفارش 1380	2025-12-24 16:32:18.337915+03:30	70
1377	-5000.00	payment	پرداخت سفارش 1381	2025-12-25 09:50:44.737859+03:30	122
1378	-10000.00	payment	پرداخت سفارش 1382	2025-12-25 10:22:14.90377+03:30	46
1379	-10000.00	payment	پرداخت سفارش 1383	2025-12-25 11:41:10.491936+03:30	25
1380	-10000.00	payment	پرداخت سفارش 1384	2025-12-25 11:41:20.22178+03:30	25
1381	-10000.00	payment	پرداخت سفارش 1385	2025-12-25 12:31:11.196994+03:30	52
1382	-10000.00	payment	پرداخت سفارش 1386	2025-12-25 12:38:20.744661+03:30	194
1383	-20000.00	payment	پرداخت سفارش 1387	2025-12-25 12:39:30.531278+03:30	194
1384	-5000.00	payment	پرداخت سفارش 1388	2025-12-25 13:02:07.503377+03:30	76
1385	-5000.00	payment	پرداخت سفارش 1389	2025-12-25 13:16:25.963997+03:30	174
1386	-5000.00	payment	پرداخت سفارش 1390	2025-12-25 13:17:01.934248+03:30	174
1387	-10000.00	payment	پرداخت سفارش 1391	2025-12-25 13:33:53.109702+03:30	120
1388	-10000.00	payment	پرداخت سفارش 1392	2025-12-25 14:16:24.268123+03:30	76
1389	-10000.00	payment	پرداخت سفارش 1393	2025-12-25 14:17:44.80565+03:30	76
1390	-15000.00	payment	پرداخت سفارش 1394	2025-12-27 13:14:22.792632+03:30	66
1391	-5000.00	payment	پرداخت سفارش 1395	2025-12-27 14:24:49.127894+03:30	200
1392	-5000.00	payment	پرداخت سفارش 1396	2025-12-27 14:57:45.725838+03:30	56
1393	-15000.00	payment	پرداخت سفارش 1397	2025-12-27 15:00:49.949161+03:30	25
1394	-5000.00	payment	پرداخت سفارش 1398	2025-12-27 15:01:03.400455+03:30	25
1395	-5000.00	payment	پرداخت سفارش 1399	2025-12-27 15:11:45.144794+03:30	58
1396	-25000.00	payment	پرداخت سفارش 1400	2025-12-27 16:09:44.559409+03:30	212
1397	-10000.00	payment	پرداخت سفارش 1401	2025-12-27 16:11:42.017743+03:30	114
1398	-5000.00	payment	پرداخت سفارش 1402	2025-12-27 16:23:33.00874+03:30	25
1399	-5000.00	payment	پرداخت سفارش 1403	2025-12-27 17:03:46.395849+03:30	56
1400	-15000.00	payment	پرداخت سفارش 1404	2025-12-28 09:55:42.34738+03:30	212
1401	-10000.00	payment	پرداخت سفارش 1405	2025-12-28 10:23:29.13557+03:30	58
1402	-5000.00	payment	پرداخت سفارش 1406	2025-12-28 11:10:41.016287+03:30	220
1403	-10000.00	payment	پرداخت سفارش 1407	2025-12-28 11:12:32.664502+03:30	52
1404	-5000.00	payment	پرداخت سفارش 1408	2025-12-28 12:22:07.691761+03:30	128
1405	-5000.00	payment	پرداخت سفارش 1409	2025-12-28 14:15:04.263385+03:30	56
1406	-10000.00	payment	پرداخت سفارش 1410	2025-12-28 14:17:54.768244+03:30	200
1407	-5000.00	payment	پرداخت سفارش 1411	2025-12-28 14:59:24.923201+03:30	146
1408	-15000.00	payment	پرداخت سفارش 1412	2025-12-28 15:09:21.535516+03:30	76
1409	-5000.00	payment	پرداخت سفارش 1413	2025-12-28 15:31:59.496433+03:30	25
1410	-5000.00	payment	پرداخت سفارش 1414	2025-12-28 15:39:57.921943+03:30	218
1411	-15000.00	payment	پرداخت سفارش 1415	2025-12-28 16:04:35.038242+03:30	186
1412	-5000.00	payment	پرداخت سفارش 1416	2025-12-28 16:10:51.654956+03:30	216
1413	-5000.00	payment	پرداخت سفارش 1417	2025-12-29 10:23:35.925901+03:30	220
1414	-5000.00	payment	پرداخت سفارش 1418	2025-12-29 10:25:14.218633+03:30	98
1415	-5000.00	payment	پرداخت سفارش 1419	2025-12-29 12:15:23.945652+03:30	212
1416	-5000.00	payment	پرداخت سفارش 1420	2025-12-29 12:38:02.690875+03:30	70
1417	-10000.00	payment	پرداخت سفارش 1421	2025-12-29 13:07:06.231224+03:30	120
1418	-5000.00	payment	پرداخت سفارش 1422	2025-12-29 13:17:40.059315+03:30	174
1419	-5000.00	payment	پرداخت سفارش 1423	2026-01-04 11:21:03.123015+03:30	218
1420	-10000.00	payment	پرداخت سفارش 1424	2026-01-04 12:25:06.680846+03:30	224
1421	-10000.00	payment	پرداخت سفارش 1425	2026-01-04 12:58:41.486923+03:30	226
1422	-5000.00	payment	پرداخت سفارش 1426	2026-01-04 13:02:39.591113+03:30	25
1423	-5000.00	payment	پرداخت سفارش 1427	2026-01-04 13:41:02.742914+03:30	194
1424	-15000.00	payment	پرداخت سفارش 1428	2026-01-04 15:02:20.484166+03:30	52
1425	-10000.00	payment	پرداخت سفارش 1429	2026-01-04 15:30:58.920395+03:30	76
1426	-5000.00	payment	پرداخت سفارش 1430	2026-01-04 15:53:44.67598+03:30	212
1427	-10000.00	payment	پرداخت سفارش 1431	2026-01-04 16:26:45.932204+03:30	210
1428	-5000.00	payment	پرداخت سفارش 1432	2026-01-05 11:08:01.135713+03:30	68
1429	-5000.00	payment	پرداخت سفارش 1433	2026-01-05 12:16:53.678331+03:30	120
1430	-5000.00	payment	پرداخت سفارش 1434	2026-01-05 12:37:04.589805+03:30	70
1431	-10000.00	payment	پرداخت سفارش 1435	2026-01-05 12:47:25.61433+03:30	68
1432	-5000.00	payment	پرداخت سفارش 1436	2026-01-05 15:31:54.035185+03:30	25
1433	-5000.00	payment	پرداخت سفارش 1437	2026-01-05 15:59:48.165992+03:30	78
1434	-10000.00	payment	پرداخت سفارش 1438	2026-01-05 16:57:22.330089+03:30	27
1435	-15000.00	payment	پرداخت سفارش 1439	2026-01-06 11:13:25.177293+03:30	120
1436	-5000.00	payment	پرداخت سفارش 1440	2026-01-07 10:24:23.736115+03:30	154
1437	-5000.00	payment	پرداخت سفارش 1441	2026-01-08 09:34:44.825515+03:30	25
1438	-10000.00	payment	پرداخت سفارش 1442	2026-01-08 13:20:04.777684+03:30	194
1439	-5000.00	payment	پرداخت سفارش 1443	2026-01-11 10:50:32.651258+03:30	98
1440	-10000.00	payment	پرداخت سفارش 1444	2026-01-18 14:41:37.828838+03:30	204
1441	-5000.00	payment	پرداخت سفارش 1445	2026-01-18 14:49:11.578976+03:30	25
1442	-15000.00	payment	پرداخت سفارش 1446	2026-01-18 15:38:32.926765+03:30	230
1443	-5000.00	payment	پرداخت سفارش 1447	2026-01-18 16:15:15.864985+03:30	204
1444	-5000.00	payment	پرداخت سفارش 1448	2026-01-19 14:25:04.321141+03:30	174
1445	-10000.00	payment	پرداخت سفارش 1449	2026-01-20 12:13:31.787599+03:30	25
1446	-5000.00	payment	پرداخت سفارش 1450	2026-01-20 15:39:59.510506+03:30	68
1447	-5000.00	payment	پرداخت سفارش 1451	2026-01-21 12:57:35.463014+03:30	56
1448	-5000.00	payment	پرداخت سفارش 1452	2026-01-21 13:17:51.621367+03:30	174
1449	-5000.00	payment	پرداخت سفارش 1453	2026-01-21 13:41:10.327056+03:30	37
1450	-10000.00	payment	پرداخت سفارش 1454	2026-01-21 13:41:57.172316+03:30	37
1451	-10000.00	payment	پرداخت سفارش 1455	2026-01-21 15:02:16.837971+03:30	106
1452	-10000.00	payment	پرداخت سفارش 1456	2026-01-22 12:40:29.994924+03:30	204
1453	-5000.00	payment	پرداخت سفارش 1457	2026-01-24 13:59:30.313796+03:30	212
1454	-5000.00	payment	پرداخت سفارش 1458	2026-01-24 16:16:30.186641+03:30	25
1455	-10000.00	payment	پرداخت سفارش 1459	2026-01-24 17:14:11.815871+03:30	122
1456	-5000.00	payment	پرداخت سفارش 1460	2026-01-24 18:47:22.05857+03:30	37
1457	-10000.00	payment	پرداخت سفارش 1461	2026-01-25 09:08:43.063042+03:30	204
1458	-125000.00	payment	پرداخت سفارش 1462	2026-01-25 11:20:49.211159+03:30	232
1459	-5000.00	payment	پرداخت سفارش 1463	2026-01-25 11:57:24.876486+03:30	68
1460	-5000.00	payment	پرداخت سفارش 1464	2026-01-25 13:23:15.745345+03:30	90
1461	-10000.00	payment	پرداخت سفارش 1465	2026-01-25 14:02:15.228977+03:30	142
1462	-5000.00	payment	پرداخت سفارش 1466	2026-01-25 14:54:35.707338+03:30	212
1463	-5000.00	payment	پرداخت سفارش 1467	2026-01-25 15:20:09.49521+03:30	174
1464	-5000.00	payment	پرداخت سفارش 1468	2026-01-26 13:31:00.137053+03:30	232
1465	-5000.00	payment	پرداخت سفارش 1469	2026-01-26 13:51:51.487147+03:30	128
1466	-25000.00	payment	پرداخت سفارش 1470	2026-01-26 14:20:03.158919+03:30	25
1467	-5000.00	payment	پرداخت سفارش 1471	2026-01-26 14:20:15.435876+03:30	25
1468	-5000.00	payment	پرداخت سفارش 1472	2026-01-26 16:40:41.265722+03:30	98
1469	-5000.00	payment	پرداخت سفارش 1473	2026-01-27 10:40:21.654908+03:30	66
1470	-15000.00	payment	پرداخت سفارش 1474	2026-01-27 12:02:14.366608+03:30	232
1471	-5000.00	payment	پرداخت سفارش 1475	2026-01-27 12:49:49.647486+03:30	46
1472	-35000.00	payment	پرداخت سفارش 1476	2026-01-27 17:01:42.32833+03:30	234
1473	-5000.00	payment	پرداخت سفارش 1477	2026-01-28 12:21:40.290284+03:30	68
1474	-5000.00	payment	پرداخت سفارش 1478	2026-01-28 13:29:08.239725+03:30	120
1475	-20000.00	payment	پرداخت سفارش 1479	2026-01-28 13:43:33.335315+03:30	25
1476	-20000.00	payment	پرداخت سفارش 1480	2026-01-28 13:43:33.650905+03:30	25
1477	-10000.00	payment	پرداخت سفارش 1481	2026-01-28 13:43:42.157213+03:30	25
1478	-75000.00	payment	پرداخت سفارش 1482	2026-01-28 17:00:52.138016+03:30	234
1479	-5000.00	payment	پرداخت سفارش 1483	2026-01-29 10:50:38.490631+03:30	25
1480	-5000.00	payment	پرداخت سفارش 1484	2026-01-29 10:50:47.991589+03:30	25
1481	-5000.00	payment	پرداخت سفارش 1485	2026-01-29 12:03:05.951519+03:30	78
1482	-5000.00	payment	پرداخت سفارش 1486	2026-01-29 12:14:47.690832+03:30	164
1483	-5000.00	payment	پرداخت سفارش 1487	2026-01-29 12:31:39.16319+03:30	106
1484	-5000.00	payment	پرداخت سفارش 1488	2026-01-29 12:46:58.269125+03:30	56
1485	-5000.00	payment	پرداخت سفارش 1489	2026-01-29 13:04:09.465119+03:30	106
1486	-15000.00	payment	پرداخت سفارش 1490	2026-01-29 13:11:27.491444+03:30	234
1487	-5000.00	payment	پرداخت سفارش 1491	2026-01-29 13:38:24.924788+03:30	25
1488	-5000.00	payment	پرداخت سفارش 1492	2026-01-29 13:38:34.011692+03:30	25
1489	-5000.00	payment	پرداخت سفارش 1493	2026-01-29 13:42:18.48111+03:30	56
1490	-5000.00	payment	پرداخت سفارش 1494	2026-01-29 13:43:13.284657+03:30	224
1491	-5000.00	payment	پرداخت سفارش 1495	2026-01-29 13:43:26.695215+03:30	224
1492	-5000.00	payment	پرداخت سفارش 1496	2026-01-29 13:51:53.075689+03:30	76
1493	-10000.00	payment	پرداخت سفارش 1497	2026-01-29 14:01:43.982932+03:30	78
1494	-15000.00	payment	پرداخت سفارش 1498	2026-01-31 11:32:58.022328+03:30	232
1495	-5000.00	payment	پرداخت سفارش 1499	2026-01-31 12:53:48.18353+03:30	120
1496	-35000.00	payment	پرداخت سفارش 1500	2026-01-31 13:28:28.590858+03:30	236
1497	-10000.00	payment	پرداخت سفارش 1501	2026-01-31 13:57:03.44869+03:30	25
1498	-5000.00	payment	پرداخت سفارش 1502	2026-01-31 13:57:14.346286+03:30	25
1499	-40000.00	payment	پرداخت سفارش 1503	2026-01-31 16:55:48.048279+03:30	234
1500	-15000.00	payment	پرداخت سفارش 1504	2026-02-01 14:25:16.625157+03:30	25
1501	-50000.00	payment	پرداخت سفارش 1505	2026-02-01 14:33:17.443292+03:30	226
1502	-5000.00	payment	پرداخت سفارش 1506	2026-02-01 14:34:54.677181+03:30	128
1503	-5000.00	payment	پرداخت سفارش 1507	2026-02-01 15:03:23.79716+03:30	212
1504	-5000.00	payment	پرداخت سفارش 1508	2026-02-01 15:54:26.470163+03:30	56
1505	-5000.00	payment	پرداخت سفارش 1509	2026-02-01 16:28:34.812298+03:30	98
1506	-20000.00	payment	پرداخت سفارش 1510	2026-02-01 17:12:10.78144+03:30	46
1507	-25000.00	payment	پرداخت سفارش 1511	2026-02-02 10:49:46.462341+03:30	46
1508	-5000.00	payment	پرداخت سفارش 1512	2026-02-02 13:13:24.820217+03:30	25
1509	-5000.00	payment	پرداخت سفارش 1513	2026-02-02 13:13:41.99007+03:30	25
1510	-40000.00	payment	پرداخت سفارش 1514	2026-02-02 13:17:39.322974+03:30	226
1511	-5000.00	payment	پرداخت سفارش 1515	2026-02-02 14:00:22.742202+03:30	25
1512	-10000.00	payment	پرداخت سفارش 1516	2026-02-02 14:41:23.677581+03:30	46
1513	-5000.00	payment	پرداخت سفارش 1517	2026-02-02 14:58:15.73417+03:30	66
1514	-5000.00	payment	پرداخت سفارش 1518	2026-02-02 16:57:39.882096+03:30	56
1515	-40000.00	payment	پرداخت سفارش 1519	2026-02-02 16:59:10.349617+03:30	234
1516	-5000.00	payment	پرداخت سفارش 1520	2026-02-03 12:40:16.554292+03:30	25
1517	-5000.00	payment	پرداخت سفارش 1521	2026-02-03 12:40:29.288645+03:30	25
1518	-5000.00	payment	پرداخت سفارش 1522	2026-02-03 15:32:51.298788+03:30	66
1519	-35000.00	payment	پرداخت سفارش 1523	2026-02-03 16:38:45.291369+03:30	234
1520	-45000.00	payment	پرداخت سفارش 1524	2026-02-03 16:43:08.894755+03:30	236
1521	-5000.00	payment	پرداخت سفارش 1525	2026-02-03 16:53:09.651989+03:30	46
1522	-5000.00	payment	پرداخت سفارش 1526	2026-02-05 09:54:28.107338+03:30	232
1523	-5000.00	payment	پرداخت سفارش 1527	2026-02-05 11:34:57.281005+03:30	204
1524	-10000.00	payment	پرداخت سفارش 1528	2026-02-05 11:45:58.512187+03:30	204
1525	-10000.00	payment	پرداخت سفارش 1529	2026-02-05 12:43:01.427987+03:30	25
1526	-15000.00	payment	پرداخت سفارش 1530	2026-02-05 13:10:55.397657+03:30	226
1527	-30000.00	payment	پرداخت سفارش 1531	2026-02-05 13:19:05.857887+03:30	234
1528	-5000.00	payment	پرداخت سفارش 1532	2026-02-05 13:41:05.428364+03:30	78
1529	-10000.00	payment	پرداخت سفارش 1533	2026-02-05 14:06:26.994362+03:30	33
1530	-20000.00	payment	پرداخت سفارش 1534	2026-02-07 13:05:03.948031+03:30	25
1531	-15000.00	payment	پرداخت سفارش 1535	2026-02-07 13:05:18.591394+03:30	25
1532	-30000.00	payment	پرداخت سفارش 1536	2026-02-07 13:49:32.37503+03:30	236
1533	-10000.00	payment	پرداخت سفارش 1537	2026-02-07 14:28:16.475229+03:30	56
1534	-5000.00	payment	پرداخت سفارش 1538	2026-02-07 14:32:40.442814+03:30	52
1535	-5000.00	payment	پرداخت سفارش 1539	2026-02-07 15:01:49.822883+03:30	33
1536	-10000.00	payment	پرداخت سفارش 1540	2026-02-07 15:16:25.836824+03:30	46
1537	-10000.00	payment	پرداخت سفارش 1541	2026-02-07 15:41:51.685426+03:30	114
1538	-10000.00	payment	پرداخت سفارش 1542	2026-02-07 15:46:13.554171+03:30	25
1539	-40000.00	payment	پرداخت سفارش 1543	2026-02-07 15:53:22.906526+03:30	234
1540	-10000.00	payment	پرداخت سفارش 1544	2026-02-07 15:58:18.805776+03:30	114
1541	-5000.00	payment	پرداخت سفارش 1545	2026-02-07 16:03:26.71227+03:30	232
1542	-5000.00	payment	پرداخت سفارش 1546	2026-02-07 16:45:46.048058+03:30	66
1543	-70000.00	payment	پرداخت سفارش 1547	2026-02-07 20:13:00.189528+03:30	37
1544	-20000.00	payment	پرداخت سفارش 1548	2026-02-07 20:13:33.490912+03:30	37
1545	-5000.00	payment	پرداخت سفارش 1549	2026-02-08 10:26:34.12239+03:30	154
1546	-10000.00	payment	پرداخت سفارش 1550	2026-02-08 11:08:40.311875+03:30	25
1547	-20000.00	payment	پرداخت سفارش 1551	2026-02-08 12:28:18.323613+03:30	128
1548	-5000.00	payment	پرداخت سفارش 1552	2026-02-08 12:48:05.862175+03:30	33
1549	-5000.00	payment	پرداخت سفارش 1553	2026-02-08 12:48:23.258931+03:30	33
1550	-5000.00	payment	پرداخت سفارش 1554	2026-02-08 13:18:31.383184+03:30	106
1551	-10000.00	payment	پرداخت سفارش 1555	2026-02-08 13:18:41.022042+03:30	218
1552	-10000.00	payment	پرداخت سفارش 1556	2026-02-08 14:21:20.66229+03:30	236
1553	-5000.00	payment	پرداخت سفارش 1557	2026-02-08 14:31:59.201147+03:30	33
1554	-5000.00	payment	پرداخت سفارش 1558	2026-02-08 14:52:03.80373+03:30	25
1555	-5000.00	payment	پرداخت سفارش 1559	2026-02-08 14:53:46.244163+03:30	200
1556	-10000.00	payment	پرداخت سفارش 1560	2026-02-08 15:07:39.31474+03:30	128
1557	-5000.00	payment	پرداخت سفارش 1561	2026-02-08 15:57:15.844775+03:30	68
1558	-5000.00	payment	پرداخت سفارش 1562	2026-02-08 17:11:50.732738+03:30	66
1559	-10000.00	payment	پرداخت سفارش 1563	2026-02-09 09:08:36.650753+03:30	78
1560	-10000.00	payment	پرداخت سفارش 1564	2026-02-09 11:02:46.155109+03:30	158
1561	-10000.00	payment	پرداخت سفارش 1565	2026-02-09 12:10:59.015036+03:30	230
1562	-5000.00	payment	پرداخت سفارش 1566	2026-02-09 13:33:52.324499+03:30	200
1563	-5000.00	payment	پرداخت سفارش 1567	2026-02-09 14:16:53.775212+03:30	56
1564	-5000.00	payment	پرداخت سفارش 1568	2026-02-09 14:41:22.161185+03:30	56
1565	-10000.00	payment	پرداخت سفارش 1569	2026-02-09 15:23:40.8638+03:30	25
1566	-10000.00	payment	پرداخت سفارش 1570	2026-02-09 15:33:01.946157+03:30	236
1567	-5000.00	payment	پرداخت سفارش 1571	2026-02-09 15:42:39.843678+03:30	76
1568	-5000.00	payment	پرداخت سفارش 1572	2026-02-09 15:57:43.140119+03:30	46
1569	-5000.00	payment	پرداخت سفارش 1573	2026-02-09 15:58:08.433625+03:30	46
1570	-5000.00	payment	پرداخت سفارش 1574	2026-02-09 16:18:42.29301+03:30	46
1571	-5000.00	payment	پرداخت سفارش 1575	2026-02-09 16:38:54.117623+03:30	164
1572	-15000.00	payment	پرداخت سفارش 1576	2026-02-09 16:39:38.432005+03:30	52
1573	-55000.00	payment	پرداخت سفارش 1577	2026-02-09 17:39:23.000601+03:30	234
1574	-15000.00	payment	پرداخت سفارش 1578	2026-02-10 12:47:54.36238+03:30	78
1575	-5000.00	payment	پرداخت سفارش 1579	2026-02-10 12:49:39.180732+03:30	25
1576	-5000.00	payment	پرداخت سفارش 1580	2026-02-10 13:41:45.970756+03:30	25
1577	-10000.00	payment	پرداخت سفارش 1581	2026-02-10 15:05:42.898124+03:30	236
1578	-5000.00	payment	پرداخت سفارش 1582	2026-02-10 15:51:29.039238+03:30	76
1579	-5000.00	payment	پرداخت سفارش 1583	2026-02-10 15:55:07.927837+03:30	164
1580	-5000.00	payment	پرداخت سفارش 1584	2026-02-10 16:01:44.847584+03:30	164
1581	-5000.00	payment	پرداخت سفارش 1585	2026-02-12 11:39:38.885574+03:30	238
1582	-10000.00	payment	پرداخت سفارش 1586	2026-02-12 12:00:00.368705+03:30	68
1583	-5000.00	payment	پرداخت سفارش 1587	2026-02-12 12:13:36.022421+03:30	33
1584	-5000.00	payment	پرداخت سفارش 1588	2026-02-12 12:13:39.643647+03:30	33
1585	-5000.00	payment	پرداخت سفارش 1589	2026-02-12 13:46:30.564712+03:30	52
1586	-5000.00	payment	پرداخت سفارش 1590	2026-02-12 13:56:56.080133+03:30	238
1587	-5000.00	payment	پرداخت سفارش 1591	2026-02-12 15:40:58.504388+03:30	128
1588	-5000.00	payment	پرداخت سفارش 1592	2026-02-14 10:10:11.120836+03:30	56
1589	-5000.00	payment	پرداخت سفارش 1593	2026-02-14 12:45:17.456125+03:30	232
1590	-5000.00	payment	پرداخت سفارش 1594	2026-02-14 13:39:15.493539+03:30	68
1591	-10000.00	payment	پرداخت سفارش 1595	2026-02-14 14:17:30.262762+03:30	25
1592	-10000.00	payment	پرداخت سفارش 1596	2026-02-14 15:03:35.342248+03:30	200
1593	-15000.00	payment	پرداخت سفارش 1597	2026-02-14 15:52:47.570921+03:30	218
1594	-10000.00	payment	پرداخت سفارش 1598	2026-02-14 16:28:44.114239+03:30	154
1595	-15000.00	payment	پرداخت سفارش 1599	2026-02-14 16:30:06.990891+03:30	238
1596	-5000.00	payment	پرداخت سفارش 1600	2026-02-14 16:36:33.606385+03:30	210
1597	-10000.00	payment	پرداخت سفارش 1601	2026-02-14 16:48:14.456826+03:30	122
1598	-75000.00	payment	پرداخت سفارش 1602	2026-02-14 17:22:41.523492+03:30	234
1599	-10000.00	payment	پرداخت سفارش 1603	2026-02-15 15:05:53.889675+03:30	25
1600	-5000.00	payment	پرداخت سفارش 1604	2026-02-15 15:22:26.068149+03:30	25
1601	-25000.00	payment	پرداخت سفارش 1605	2026-02-15 15:27:47.438283+03:30	52
1602	-20000.00	payment	پرداخت سفارش 1606	2026-02-16 12:54:28.698911+03:30	68
1603	-5000.00	payment	پرداخت سفارش 1607	2026-02-16 14:19:26.411339+03:30	78
1604	-5000.00	payment	پرداخت سفارش 1608	2026-02-16 15:21:25.229787+03:30	70
1605	-10000.00	payment	پرداخت سفارش 1609	2026-02-16 15:22:28.637172+03:30	52
1606	-80000.00	payment	پرداخت سفارش 1610	2026-02-16 15:23:00.147252+03:30	236
1607	-70000.00	payment	پرداخت سفارش 1611	2026-02-16 15:30:48.38655+03:30	194
1608	-15000.00	payment	پرداخت سفارش 1612	2026-02-16 15:31:06.145026+03:30	25
1609	-5000.00	payment	پرداخت سفارش 1613	2026-02-16 15:31:44.788675+03:30	25
1610	-5000.00	payment	پرداخت سفارش 1614	2026-02-16 15:46:29.379853+03:30	238
1611	-10000.00	payment	پرداخت سفارش 1615	2026-02-17 10:46:32.55873+03:30	212
1612	-10000.00	payment	پرداخت سفارش 1616	2026-02-17 11:58:02.66673+03:30	200
1613	-10000.00	payment	پرداخت سفارش 1617	2026-02-17 14:15:57.462064+03:30	78
1614	-5000.00	payment	پرداخت سفارش 1618	2026-02-17 14:21:49.75764+03:30	204
1615	-10000.00	payment	پرداخت سفارش 1619	2026-02-17 14:56:42.210358+03:30	218
1616	-5000.00	payment	پرداخت سفارش 1620	2026-02-17 15:03:21.988605+03:30	90
1617	-5000.00	payment	پرداخت سفارش 1621	2026-02-17 15:29:53.7921+03:30	25
1618	-5000.00	payment	پرداخت سفارش 1622	2026-02-17 15:30:04.241482+03:30	25
1619	-5000.00	payment	پرداخت سفارش 1623	2026-02-17 15:36:43.849779+03:30	56
1620	-5000.00	payment	پرداخت سفارش 1624	2026-02-17 16:08:05.318512+03:30	76
1621	-10000.00	payment	پرداخت سفارش 1625	2026-02-17 16:16:49.316687+03:30	238
1622	-5000.00	payment	پرداخت سفارش 1626	2026-02-17 16:32:21.315683+03:30	238
1623	-5000.00	payment	پرداخت سفارش 1627	2026-02-17 16:33:08.429761+03:30	220
1624	-20000.00	payment	پرداخت سفارش 1628	2026-02-17 16:37:16.008939+03:30	236
1625	-5000.00	payment	پرداخت سفارش 1629	2026-02-17 16:49:29.92403+03:30	204
1626	-10000.00	payment	پرداخت سفارش 1630	2026-02-18 09:58:46.477402+03:30	56
1627	-10000.00	payment	پرداخت سفارش 1631	2026-02-18 14:46:02.998623+03:30	58
1628	-10000.00	payment	پرداخت سفارش 1632	2026-02-18 15:32:39.772025+03:30	90
1629	-10000.00	payment	پرداخت سفارش 1633	2026-02-18 15:41:24.097033+03:30	106
1630	-40000.00	payment	پرداخت سفارش 1634	2026-02-18 15:51:31.911192+03:30	236
1631	-15000.00	payment	پرداخت سفارش 1635	2026-02-18 15:53:10.676694+03:30	25
1632	-45000.00	payment	پرداخت سفارش 1636	2026-02-18 15:56:11.610024+03:30	234
1633	-5000.00	payment	پرداخت سفارش 1637	2026-02-18 15:59:27.027809+03:30	44
1634	-15000.00	payment	پرداخت سفارش 1638	2026-02-18 16:46:51.760363+03:30	76
1635	-10000.00	payment	پرداخت سفارش 1639	2026-02-19 11:11:23.429334+03:30	25
1636	-10000.00	payment	پرداخت سفارش 1640	2026-02-19 11:24:44.18552+03:30	44
1637	-5000.00	payment	پرداخت سفارش 1641	2026-02-19 12:04:53.511688+03:30	66
1638	-5000.00	payment	پرداخت سفارش 1642	2026-02-19 12:21:50.345456+03:30	200
1639	-10000.00	payment	پرداخت سفارش 1643	2026-02-19 12:55:58.459303+03:30	25
1640	-5000.00	payment	پرداخت سفارش 1644	2026-02-19 13:19:22.330265+03:30	78
1641	-10000.00	payment	پرداخت سفارش 1645	2026-02-19 17:18:21.885035+03:30	122
1642	-10000.00	payment	پرداخت سفارش 1646	2026-02-21 12:05:27.832172+03:30	122
1643	-10000.00	payment	پرداخت سفارش 1647	2026-02-21 12:18:14.727338+03:30	25
1644	-5000.00	payment	پرداخت سفارش 1648	2026-02-21 12:18:36.741586+03:30	25
1645	-5000.00	payment	پرداخت سفارش 1649	2026-02-21 14:59:53.253935+03:30	78
1646	-10000.00	payment	پرداخت سفارش 1650	2026-02-21 15:03:44.445058+03:30	27
1647	-5000.00	payment	پرداخت سفارش 1651	2026-02-21 15:54:56.445103+03:30	25
1648	-25000.00	payment	پرداخت سفارش 1652	2026-02-21 16:06:36.512127+03:30	236
1649	-5000.00	payment	پرداخت سفارش 1653	2026-02-21 16:22:24.149164+03:30	106
1650	-5000.00	payment	پرداخت سفارش 1654	2026-02-21 16:44:37.53811+03:30	56
1651	-10000.00	payment	پرداخت سفارش 1655	2026-02-21 16:49:34.939623+03:30	27
1652	-10000.00	payment	پرداخت سفارش 1656	2026-02-21 16:53:20.428277+03:30	76
1653	-5000.00	payment	پرداخت سفارش 1657	2026-02-21 17:07:38.167352+03:30	76
1654	-10000.00	payment	پرداخت سفارش 1658	2026-02-22 10:06:30.269945+03:30	27
1655	-5000.00	payment	پرداخت سفارش 1659	2026-02-22 10:35:52.254503+03:30	154
1656	-5000.00	payment	پرداخت سفارش 1660	2026-02-22 11:29:58.710663+03:30	68
1657	-10000.00	payment	پرداخت سفارش 1661	2026-02-22 11:31:08.746789+03:30	232
1658	-5000.00	payment	پرداخت سفارش 1662	2026-02-22 13:10:41.564574+03:30	56
1659	-10000.00	payment	پرداخت سفارش 1663	2026-02-22 14:46:46.396675+03:30	174
1660	-5000.00	payment	پرداخت سفارش 1664	2026-02-22 15:03:41.563294+03:30	68
1661	-10000.00	payment	پرداخت سفارش 1665	2026-02-22 15:08:28.686626+03:30	25
1662	-5000.00	payment	پرداخت سفارش 1666	2026-02-22 15:08:36.439842+03:30	25
1663	-5000.00	payment	پرداخت سفارش 1667	2026-02-22 16:26:18.287318+03:30	218
1664	-25000.00	payment	پرداخت سفارش 1668	2026-02-22 16:51:00.533461+03:30	236
1665	-10000.00	payment	پرداخت سفارش 1669	2026-02-23 13:01:09.590119+03:30	168
1666	-5000.00	payment	پرداخت سفارش 1670	2026-02-23 13:59:41.875892+03:30	238
1667	-10000.00	payment	پرداخت سفارش 1671	2026-02-23 14:27:48.551109+03:30	236
1668	-30000.00	payment	پرداخت سفارش 1672	2026-02-23 15:18:40.920332+03:30	25
1669	-10000.00	payment	پرداخت سفارش 1673	2026-02-23 15:18:58.253399+03:30	25
1670	-5000.00	payment	پرداخت سفارش 1674	2026-02-23 15:32:26.68238+03:30	33
1671	-5000.00	payment	پرداخت سفارش 1675	2026-02-23 15:33:02.537619+03:30	33
1672	-15000.00	payment	پرداخت سفارش 1676	2026-02-23 16:12:23.023875+03:30	200
1673	-5000.00	payment	پرداخت سفارش 1677	2026-02-23 16:13:37.802593+03:30	138
1674	-5000.00	payment	پرداخت سفارش 1678	2026-02-23 16:14:46.249622+03:30	244
1675	-10000.00	payment	پرداخت سفارش 1679	2026-02-23 16:53:20.566935+03:30	138
1676	-5000.00	payment	پرداخت سفارش 1680	2026-02-24 13:23:24.216444+03:30	238
1677	-5000.00	payment	پرداخت سفارش 1681	2026-02-24 14:05:23.852371+03:30	212
1678	-5000.00	payment	پرداخت سفارش 1682	2026-02-24 14:08:54.187358+03:30	44
1679	-10000.00	payment	پرداخت سفارش 1683	2026-02-24 14:35:49.442487+03:30	138
1680	-15000.00	payment	پرداخت سفارش 1684	2026-02-24 15:12:50.102071+03:30	236
1681	-5000.00	payment	پرداخت سفارش 1685	2026-02-24 15:55:44.926818+03:30	56
1682	-5000.00	payment	پرداخت سفارش 1686	2026-02-24 16:13:20.528991+03:30	68
1683	-15000.00	payment	پرداخت سفارش 1687	2026-02-24 16:25:21.926729+03:30	76
1684	-5000.00	payment	پرداخت سفارش 1688	2026-02-24 16:37:01.043062+03:30	114
1685	-5000.00	payment	پرداخت سفارش 1689	2026-02-24 17:10:10.093132+03:30	168
1686	-10000.00	payment	پرداخت سفارش 1690	2026-02-25 11:28:20.886689+03:30	248
1687	-5000.00	payment	پرداخت سفارش 1691	2026-02-25 14:34:59.179788+03:30	98
1688	-5000.00	payment	پرداخت سفارش 1692	2026-02-25 14:40:12.047058+03:30	238
1689	-5000.00	payment	پرداخت سفارش 1693	2026-02-25 14:56:53.360505+03:30	78
1690	-5000.00	payment	پرداخت سفارش 1694	2026-02-25 15:05:12.060753+03:30	56
1691	-5000.00	payment	پرداخت سفارش 1695	2026-02-25 15:07:55.49884+03:30	186
1692	-5000.00	payment	پرداخت سفارش 1696	2026-02-25 15:11:11.957698+03:30	44
1693	-20000.00	payment	پرداخت سفارش 1697	2026-02-25 15:45:54.168625+03:30	25
1694	-10000.00	payment	پرداخت سفارش 1698	2026-02-25 15:46:10.83531+03:30	25
1695	-5000.00	payment	پرداخت سفارش 1699	2026-02-25 16:12:26.083774+03:30	25
1696	-5000.00	payment	پرداخت سفارش 1700	2026-02-25 16:21:38.649388+03:30	25
1697	-15000.00	payment	پرداخت سفارش 1701	2026-02-25 16:36:10.924942+03:30	226
1698	-15000.00	payment	پرداخت سفارش 1702	2026-02-25 16:36:25.923387+03:30	226
1699	-10000.00	payment	پرداخت سفارش 1703	2026-02-25 16:47:10.085004+03:30	76
1700	-10000.00	payment	پرداخت سفارش 1704	2026-02-25 17:04:28.119567+03:30	238
1701	-10000.00	payment	پرداخت سفارش 1705	2026-02-25 17:35:06.11952+03:30	238
1702	-5000.00	payment	پرداخت سفارش 1706	2026-02-26 10:59:31.710269+03:30	212
1703	-20000.00	payment	پرداخت سفارش 1707	2026-02-26 11:38:09.49911+03:30	25
1704	-5000.00	payment	پرداخت سفارش 1708	2026-02-26 11:56:15.827348+03:30	236
1705	-10000.00	payment	پرداخت سفارش 1709	2026-02-26 11:56:40.301514+03:30	200
1706	-10000.00	payment	پرداخت سفارش 1710	2026-02-26 12:06:12.206241+03:30	68
1707	-5000.00	payment	پرداخت سفارش 1711	2026-02-26 12:44:33.085626+03:30	56
1708	-15000.00	payment	پرداخت سفارش 1712	2026-02-26 12:48:31.45362+03:30	78
1709	-5000.00	payment	پرداخت سفارش 1713	2026-02-26 13:17:16.027156+03:30	90
1710	-5000.00	payment	پرداخت سفارش 1714	2026-02-26 13:18:46.022019+03:30	168
1711	-5000.00	payment	پرداخت سفارش 1715	2026-02-26 13:35:46.56147+03:30	76
1712	-5000.00	payment	پرداخت سفارش 1716	2026-02-26 13:50:57.018053+03:30	122
1713	-5000.00	payment	پرداخت سفارش 1717	2026-02-26 14:29:13.168122+03:30	56
1714	-5000.00	payment	پرداخت سفارش 1718	2026-02-26 14:31:55.851539+03:30	56
1715	-5000.00	payment	پرداخت سفارش 1719	2026-02-28 10:34:58.585626+03:30	138
1716	-5000.00	payment	پرداخت سفارش 1720	2026-02-28 10:55:48.690323+03:30	76
1717	-10000.00	payment	پرداخت سفارش 1721	2026-03-09 12:15:44.246615+03:30	68
1718	-5000.00	payment	پرداخت سفارش 1722	2026-03-12 12:36:30.866767+03:30	168
1719	-5000.00	payment	پرداخت سفارش 1723	2026-03-14 10:56:10.733895+03:30	78
1720	-5000.00	payment	پرداخت سفارش 1724	2026-03-15 11:11:34.274195+03:30	204
1721	-10000.00	payment	پرداخت سفارش 1725	2026-03-15 11:36:09.470566+03:30	154
\.


--
-- Data for Name: accounts_verificationcode; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_verificationcode (id, code, created_at, expires_at, user_id) FROM stdin;
1	617523	2025-07-09 11:19:13.450325+03:30	2025-07-09 11:24:13.450119+03:30	1
2	617523	2025-07-09 11:19:38.683955+03:30	2025-07-09 11:24:38.683743+03:30	1
3	617523	2025-07-09 11:20:02.27609+03:30	2025-07-09 11:25:02.275722+03:30	1
4	617523	2025-07-09 11:20:16.17014+03:30	2025-07-09 11:25:16.169963+03:30	1
70	7269	2025-07-13 16:43:33.945284+03:30	2025-07-13 16:48:33.94519+03:30	21
74	5027	2025-07-13 21:44:08.782214+03:30	2025-07-13 21:49:08.782091+03:30	23
75	5027	2025-07-13 21:45:11.255059+03:30	2025-07-13 21:50:11.254799+03:30	23
76	5027	2025-07-13 21:45:28.255477+03:30	2025-07-13 21:50:28.255268+03:30	23
147	8753	2025-07-21 10:08:01.269984+03:30	2025-07-21 10:13:01.269755+03:30	47
82	9551	2025-07-14 10:21:34.914723+03:30	2025-07-14 10:26:34.914584+03:30	14
88	9777	2025-07-14 12:09:16.540987+03:30	2025-07-14 12:14:16.540796+03:30	1
27	468025	2025-07-10 20:47:14.557608+03:30	2025-07-10 20:52:14.557398+03:30	1
92	1710	2025-07-14 13:12:54.758089+03:30	2025-07-14 13:17:54.75786+03:30	1
31	4986	2025-07-12 13:11:19.986416+03:30	2025-07-12 13:16:19.986248+03:30	1
32	4986	2025-07-12 13:14:02.004693+03:30	2025-07-12 13:19:02.004577+03:30	6
33	4433	2025-07-12 13:14:37.62016+03:30	2025-07-12 13:19:37.62002+03:30	2
96	1710	2025-07-14 15:01:20.786923+03:30	2025-07-14 15:06:20.786715+03:30	17
38	8402	2025-07-12 15:32:18.607457+03:30	2025-07-12 15:37:18.607239+03:30	1
162	8435	2025-07-24 04:07:18.697515+03:30	2025-07-24 04:12:18.697391+03:30	55
163	8193	2025-07-24 11:51:58.858052+03:30	2025-07-24 11:56:58.857883+03:30	18
44	2863	2025-07-12 17:05:56.80962+03:30	2025-07-12 17:10:56.809491+03:30	10
104	9034	2025-07-14 16:02:57.189359+03:30	2025-07-14 16:07:57.189175+03:30	28
167	6214	2025-07-27 15:33:28.694212+03:30	2025-07-27 15:38:28.693974+03:30	43
49	8177	2025-07-12 18:10:49.697496+03:30	2025-07-12 18:15:49.697351+03:30	10
169	6214	2025-07-27 16:52:17.665864+03:30	2025-07-27 16:57:17.665725+03:30	57
110	8423	2025-07-15 01:40:39.955638+03:30	2025-07-15 01:45:39.955423+03:30	1
54	4234	2025-07-13 09:20:03.819698+03:30	2025-07-13 09:25:03.819578+03:30	14
57	9283	2025-07-13 13:14:54.27851+03:30	2025-07-13 13:19:54.278318+03:30	14
58	9283	2025-07-13 13:26:34.163389+03:30	2025-07-13 13:31:34.163194+03:30	1
66	5688	2025-07-13 15:58:11.229473+03:30	2025-07-13 16:03:11.229289+03:30	2
124	7267	2025-07-17 12:03:02.954845+03:30	2025-07-17 12:08:02.95463+03:30	28
133	3780	2025-07-19 15:58:23.769584+03:30	2025-07-19 16:03:23.769471+03:30	43
136	3780	2025-07-19 16:25:29.219594+03:30	2025-07-19 16:30:29.219419+03:30	20
137	6772	2025-07-19 16:25:50.438085+03:30	2025-07-19 16:30:50.437952+03:30	20
178	5371	2025-08-02 14:03:57.912752+03:30	2025-08-02 14:08:57.912639+03:30	59
200	9987	2025-08-17 13:12:38.481372+03:30	2025-08-17 13:17:38.481252+03:30	69
204	8411	2025-08-18 11:49:52.954316+03:30	2025-08-18 11:54:52.954204+03:30	71
218	8500	2025-08-23 11:43:29.614567+03:30	2025-08-23 11:48:29.614375+03:30	1
219	2318	2025-08-23 11:55:29.120729+03:30	2025-08-23 12:00:29.120539+03:30	1
278	6269	2025-09-25 09:15:47.0189+03:30	2025-09-25 09:20:47.01877+03:30	79
279	6269	2025-09-25 09:17:22.123646+03:30	2025-09-25 09:22:22.123539+03:30	80
292	7984	2025-10-05 10:25:38.119182+03:30	2025-10-05 10:30:38.118721+03:30	1
372	9772	2025-11-01 10:24:19.463255+03:30	2025-11-01 10:29:19.462198+03:30	1
373	2772	2025-11-01 10:24:45.77664+03:30	2025-11-01 10:29:45.775972+03:30	1
296	8410	2025-10-06 11:40:15.760946+03:30	2025-10-06 11:45:15.760536+03:30	34
375	9574	2025-11-01 12:12:21.049303+03:30	2025-11-01 12:17:21.048544+03:30	76
376	7729	2025-11-01 12:12:29.609872+03:30	2025-11-01 12:17:29.608632+03:30	76
627	7499	2026-02-19 13:42:56.520323+03:30	2026-02-19 13:47:56.519978+03:30	116
303	8870	2025-10-08 17:13:34.613729+03:30	2025-10-08 17:18:34.613373+03:30	33
381	2963	2025-11-01 15:57:46.418441+03:30	2025-11-01 16:02:46.417916+03:30	92
630	8064	2026-02-21 15:03:24.052715+03:30	2026-02-21 15:08:24.052448+03:30	18
453	4198	2025-12-01 16:27:38.925213+03:30	2025-12-01 16:32:38.924787+03:30	65
631	7219	2026-02-21 16:43:07.818021+03:30	2026-02-21 16:48:07.8177+03:30	116
455	9142	2025-12-01 16:31:33.996602+03:30	2025-12-01 16:36:33.996162+03:30	65
310	6711	2025-10-12 11:44:42.309132+03:30	2025-10-12 11:49:42.308461+03:30	34
311	8681	2025-10-12 11:45:31.611001+03:30	2025-10-12 11:50:31.610385+03:30	34
532	9297	2025-12-27 11:18:34.316431+03:30	2025-12-27 11:23:34.316149+03:30	3
634	1405	2026-02-23 16:12:04.978166+03:30	2026-02-23 16:17:04.977482+03:30	138
461	1529	2025-12-03 14:53:02.056906+03:30	2025-12-03 14:58:02.056502+03:30	56
462	3425	2025-12-03 14:53:02.208795+03:30	2025-12-03 14:58:02.208478+03:30	56
463	7621	2025-12-03 14:53:02.273355+03:30	2025-12-03 14:58:02.272932+03:30	56
464	8222	2025-12-03 14:53:02.455841+03:30	2025-12-03 14:58:02.455371+03:30	56
637	6668	2026-02-25 10:46:38.877676+03:30	2026-02-25 10:51:38.877278+03:30	140
467	2649	2025-12-04 11:39:21.01002+03:30	2025-12-04 11:44:21.009663+03:30	34
540	6284	2025-12-28 16:01:51.420871+03:30	2025-12-28 16:06:51.420377+03:30	125
541	9042	2025-12-28 16:02:29.573883+03:30	2025-12-28 16:07:29.573339+03:30	125
542	3373	2025-12-28 16:03:11.028272+03:30	2025-12-28 16:08:11.028022+03:30	126
472	8875	2025-12-07 13:33:51.703926+03:30	2025-12-07 13:38:51.703716+03:30	114
543	9636	2025-12-29 12:00:02.825587+03:30	2025-12-29 12:05:02.82487+03:30	41
544	9172	2025-12-29 12:02:29.093366+03:30	2025-12-29 12:07:29.093084+03:30	41
331	3770	2025-10-21 09:43:58.424592+03:30	2025-10-21 09:48:58.423954+03:30	34
332	3353	2025-10-21 09:45:37.84414+03:30	2025-10-21 09:50:37.843625+03:30	34
333	2107	2025-10-21 09:47:08.24359+03:30	2025-10-21 09:52:08.24245+03:30	34
545	4495	2025-12-29 12:07:18.775553+03:30	2025-12-29 12:12:18.775248+03:30	41
476	6670	2025-12-08 13:22:05.996642+03:30	2025-12-08 13:27:05.995703+03:30	45
477	4575	2025-12-08 13:22:06.529154+03:30	2025-12-08 13:27:06.528938+03:30	45
546	4620	2025-12-29 12:08:30.919706+03:30	2025-12-29 12:13:30.9194+03:30	41
547	7704	2025-12-29 12:21:23.287002+03:30	2025-12-29 12:26:23.286556+03:30	41
548	8454	2025-12-29 12:23:42.488417+03:30	2025-12-29 12:28:42.488094+03:30	41
411	1199	2025-11-11 14:53:42.603319+03:30	2025-11-11 14:58:42.602928+03:30	104
641	8686	2026-02-26 13:15:53.125147+03:30	2026-02-26 13:20:53.124515+03:30	51
417	6691	2025-11-12 16:17:53.170035+03:30	2025-11-12 16:22:53.169691+03:30	90
418	3522	2025-11-12 16:20:18.388646+03:30	2025-11-12 16:25:18.388295+03:30	90
420	1711	2025-11-12 16:53:36.480029+03:30	2025-11-12 16:58:36.479731+03:30	18
350	3330	2025-10-27 13:22:05.463829+03:30	2025-10-27 13:27:05.462947+03:30	82
351	3231	2025-10-27 13:22:08.017873+03:30	2025-10-27 13:27:08.017099+03:30	82
352	3486	2025-10-27 13:22:11.43158+03:30	2025-10-27 13:27:11.430758+03:30	82
556	1499	2026-01-05 15:59:36.669617+03:30	2026-01-05 16:04:36.669312+03:30	45
356	5542	2025-10-28 13:36:26.075861+03:30	2025-10-28 13:41:26.075119+03:30	34
357	2539	2025-10-28 13:36:26.300443+03:30	2025-10-28 13:41:26.299707+03:30	34
358	2400	2025-10-28 13:36:26.381556+03:30	2025-10-28 13:41:26.381276+03:30	34
359	9665	2025-10-28 13:36:26.535076+03:30	2025-10-28 13:41:26.534475+03:30	34
360	7242	2025-10-28 14:00:23.175063+03:30	2025-10-28 14:05:23.174179+03:30	34
490	9052	2025-12-09 12:41:06.923219+03:30	2025-12-09 12:46:06.92284+03:30	116
558	9391	2026-01-10 15:47:11.513038+03:30	2026-01-10 15:52:11.512744+03:30	124
363	5283	2025-10-28 15:39:19.706468+03:30	2025-10-28 15:44:19.70605+03:30	89
561	1169	2026-01-18 15:50:09.0962+03:30	2026-01-18 15:55:09.095965+03:30	2
562	9110	2026-01-18 15:50:09.66711+03:30	2026-01-18 15:55:09.666909+03:30	2
563	8477	2026-01-18 15:50:09.729686+03:30	2026-01-18 15:55:09.729475+03:30	2
564	8978	2026-01-18 15:50:09.793939+03:30	2026-01-18 15:55:09.793748+03:30	2
565	4859	2026-01-18 15:50:09.859563+03:30	2026-01-18 15:55:09.859363+03:30	2
567	6738	2026-01-18 17:16:16.322311+03:30	2026-01-18 17:21:16.322015+03:30	131
436	8181	2025-11-24 19:37:33.076552+03:30	2025-11-24 19:42:33.076084+03:30	34
438	7790	2025-11-24 23:00:33.790774+03:30	2025-11-24 23:05:33.79049+03:30	34
573	8034	2026-01-25 16:12:56.304717+03:30	2026-01-25 16:17:56.304355+03:30	116
577	7439	2026-01-27 20:57:29.911989+03:30	2026-01-27 21:02:29.911697+03:30	116
578	1309	2026-01-28 09:52:57.03249+03:30	2026-01-28 09:57:57.032186+03:30	116
579	3450	2026-01-28 10:12:02.847592+03:30	2026-01-28 10:17:02.847034+03:30	116
585	8753	2026-02-01 15:02:58.363853+03:30	2026-02-01 15:07:58.361818+03:30	119
590	5642	2026-02-03 13:42:20.653543+03:30	2026-02-03 13:47:20.652983+03:30	116
591	8739	2026-02-03 13:42:22.470585+03:30	2026-02-03 13:47:22.470081+03:30	116
604	4213	2026-02-09 15:22:15.04347+03:30	2026-02-09 15:27:15.043072+03:30	17
613	3414	2026-02-15 16:52:52.238749+03:30	2026-02-15 16:57:52.238513+03:30	116
614	1802	2026-02-15 16:52:52.38822+03:30	2026-02-15 16:57:52.387956+03:30	116
616	6213	2026-02-16 15:19:59.775629+03:30	2026-02-16 15:24:59.775319+03:30	33
643	3722	2026-02-26 14:11:05.145698+03:30	2026-02-26 14:16:05.145108+03:30	116
644	1194	2026-02-26 14:11:05.634607+03:30	2026-02-26 14:16:05.634192+03:30	116
645	9828	2026-02-26 14:11:05.731883+03:30	2026-02-26 14:16:05.731459+03:30	116
648	7401	2026-03-14 22:38:05.439573+03:30	2026-03-14 22:43:05.43901+03:30	116
649	7486	2026-03-14 22:38:40.727979+03:30	2026-03-14 22:43:40.727511+03:30	116
\.


--
-- Data for Name: accounts_walletbalance; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.accounts_walletbalance (id, balance, updated_at, role_id, user_id) FROM stdin;
2	0.00	2025-07-09 11:32:49.112081+03:30	2	1
4	0.00	2025-07-09 17:00:49.853119+03:30	2	2
79	0.00	2025-07-20 13:11:14.652336+03:30	2	45
5	0.00	2025-07-09 18:11:21.801186+03:30	1	3
6	0.00	2025-07-09 18:11:21.804157+03:30	2	3
8	0.00	2025-07-09 20:00:40.331031+03:30	2	4
61	0.00	2025-07-16 15:14:02.276939+03:30	2	37
60	-5000.00	2025-07-16 15:16:00.115425+03:30	1	37
9	0.00	2025-07-10 20:33:12.422127+03:30	1	5
10	0.00	2025-07-10 20:33:12.425543+03:30	2	5
63	0.00	2025-07-16 15:46:36.065823+03:30	2	38
96	-10000.00	2025-07-23 16:00:57.838128+03:30	1	54
81	0.00	2025-07-20 14:35:57.23245+03:30	2	46
11	0.00	2025-07-12 13:45:37.880601+03:30	1	10
12	0.00	2025-07-12 13:45:37.883354+03:30	2	10
7	-265000.00	2025-07-12 14:01:30.860053+03:30	1	4
65	0.00	2025-07-17 12:16:31.641128+03:30	2	28
74	-35000.00	2025-07-27 15:37:46.401914+03:30	1	43
14	0.00	2025-07-12 18:18:49.154831+03:30	2	11
13	-180000.00	2025-07-12 18:30:04.707413+03:30	1	11
15	0.00	2025-07-12 23:04:40.445407+03:30	1	12
16	0.00	2025-07-12 23:04:40.448073+03:30	2	12
18	0.00	2025-07-13 07:39:00.68364+03:30	2	13
17	-10000.00	2025-07-13 07:43:17.441272+03:30	1	13
19	0.00	2025-07-13 09:20:54.670266+03:30	1	14
20	0.00	2025-07-13 09:20:54.676352+03:30	2	14
83	0.00	2025-07-21 10:10:31.067895+03:30	2	47
21	0.00	2025-07-13 13:14:45.167072+03:30	1	15
22	0.00	2025-07-13 13:14:45.169841+03:30	2	15
24	0.00	2025-07-13 14:05:55.436124+03:30	2	16
26	0.00	2025-07-13 14:15:58.775098+03:30	2	17
67	0.00	2025-07-19 12:11:56.601237+03:30	2	39
28	0.00	2025-07-13 15:53:10.649909+03:30	2	18
30	0.00	2025-07-13 15:59:28.248813+03:30	2	19
101	0.00	2025-07-27 16:59:52.094157+03:30	2	57
32	0.00	2025-07-13 16:34:23.854188+03:30	2	20
84	0.00	2025-07-21 10:15:16.546435+03:30	1	48
34	0.00	2025-07-13 16:44:55.528146+03:30	2	22
35	0.00	2025-07-13 21:46:10.907912+03:30	1	24
36	0.00	2025-07-13 21:46:10.910811+03:30	2	24
38	0.00	2025-07-13 22:25:18.600323+03:30	2	25
39	0.00	2025-07-14 10:15:24.37006+03:30	1	26
41	0.00	2025-07-14 10:15:24.374662+03:30	2	26
42	0.00	2025-07-14 10:22:05.208209+03:30	1	27
43	0.00	2025-07-14 10:22:05.210806+03:30	2	27
69	0.00	2025-07-19 13:09:02.090369+03:30	2	40
71	0.00	2025-07-19 13:12:43.335175+03:30	2	41
45	0.00	2025-07-14 16:37:08.404304+03:30	2	29
47	0.00	2025-07-14 16:39:39.195268+03:30	2	30
49	0.00	2025-07-14 16:41:22.489047+03:30	2	31
85	0.00	2025-07-21 10:15:16.549356+03:30	2	48
50	0.00	2025-07-15 08:54:53.553566+03:30	1	32
51	0.00	2025-07-15 08:54:53.557123+03:30	2	32
73	0.00	2025-07-19 14:59:12.09676+03:30	2	42
53	0.00	2025-07-15 14:53:35.296946+03:30	2	33
55	0.00	2025-07-16 09:01:34.925352+03:30	2	34
57	0.00	2025-07-16 11:41:18.540976+03:30	2	35
86	0.00	2025-07-21 21:07:58.293616+03:30	1	49
59	0.00	2025-07-16 14:12:15.176459+03:30	2	36
87	0.00	2025-07-21 21:07:58.296387+03:30	2	49
62	-5000.00	2025-07-19 15:23:02.349984+03:30	1	38
75	0.00	2025-07-19 16:00:42.915075+03:30	2	43
77	0.00	2025-07-19 16:29:11.717788+03:30	2	44
89	0.00	2025-07-22 09:43:48.45157+03:30	2	50
91	0.00	2025-07-22 12:34:25.794198+03:30	2	51
93	0.00	2025-07-22 12:35:53.571464+03:30	2	52
92	-5000.00	2025-07-22 12:38:03.889305+03:30	1	52
95	0.00	2025-07-22 14:33:14.650187+03:30	2	53
97	0.00	2025-07-23 15:37:06.030271+03:30	2	54
99	0.00	2025-07-24 12:12:06.791367+03:30	2	56
108	-5000.00	2025-08-07 12:02:18.150172+03:30	1	62
100	-35000.00	2025-08-23 14:22:06.521802+03:30	1	57
102	-15000.00	2025-08-10 10:17:26.089362+03:30	1	58
104	0.00	2025-08-03 15:10:32.797196+03:30	1	60
103	0.00	2025-07-30 11:17:18.432978+03:30	2	58
105	0.00	2025-08-03 15:10:32.799885+03:30	2	60
64	-255000.00	2025-08-17 13:16:43.791363+03:30	1	28
107	0.00	2025-08-06 12:30:40.259753+03:30	2	61
82	-10000.00	2025-08-21 12:15:09.745948+03:30	1	47
109	0.00	2025-08-06 23:23:40.768234+03:30	2	62
111	0.00	2025-08-07 13:08:19.200709+03:30	2	63
110	-10000.00	2025-08-07 13:17:07.463234+03:30	1	63
113	0.00	2025-08-10 15:47:57.645447+03:30	2	64
115	0.00	2025-08-10 15:51:47.392317+03:30	2	65
117	0.00	2025-08-12 15:15:16.969537+03:30	2	66
119	0.00	2025-08-16 15:47:33.600951+03:30	2	67
54	-20000.00	2025-08-25 10:12:27.063519+03:30	1	34
1	-278000.00	2025-08-25 10:07:39.518779+03:30	1	1
121	0.00	2025-08-17 12:25:52.424201+03:30	2	68
123	0.00	2025-08-18 11:44:58.24559+03:30	2	70
98	-165000.00	2026-02-25 14:34:59.177024+03:30	1	56
118	-65000.00	2025-12-22 16:41:04.9466+03:30	1	67
90	-85000.00	2026-02-26 13:17:16.025174+03:30	1	51
44	-495000.00	2026-02-25 15:11:11.953842+03:30	1	29
27	-265000.00	2026-02-22 10:06:30.267709+03:30	1	18
80	-55000.00	2025-12-13 12:51:03.103981+03:30	1	46
23	-15000.00	2025-11-01 16:00:27.426383+03:30	1	16
29	-130000.00	2025-10-12 15:09:22.545396+03:30	1	19
58	-1210000.00	2026-02-18 14:46:02.997416+03:30	1	36
46	-100000.00	2026-02-09 16:18:42.29132+03:30	1	30
112	-60000.00	2025-10-18 16:47:10.313778+03:30	1	64
94	-95000.00	2025-12-24 14:55:21.391822+03:30	1	53
25	-710000.00	2026-02-26 11:38:09.496493+03:30	1	17
116	-365000.00	2025-10-09 10:24:58.696884+03:30	1	66
72	-35000.00	2025-12-21 14:49:06.75522+03:30	1	42
70	-90000.00	2026-02-16 15:21:25.228049+03:30	1	41
68	-540000.00	2026-03-09 12:15:44.243582+03:30	1	40
120	-80000.00	2026-01-31 12:53:48.180557+03:30	1	68
31	-130000.00	2025-12-08 16:35:19.629963+03:30	1	20
52	-1630000.00	2026-02-16 15:22:28.635234+03:30	1	33
56	-485000.00	2026-02-26 14:31:55.849266+03:30	1	35
88	-385000.00	2025-10-21 17:27:18.875534+03:30	1	50
106	-340000.00	2026-02-21 16:22:24.148017+03:30	1	61
3	-326000.00	2025-11-11 09:42:59.748415+03:30	1	2
66	-215000.00	2026-02-19 12:04:53.510535+03:30	1	39
78	-225000.00	2026-03-14 10:56:10.731088+03:30	1	45
114	-120000.00	2026-02-24 16:37:01.039942+03:30	1	65
125	0.00	2025-08-18 11:51:57.975056+03:30	2	72
127	0.00	2025-08-23 12:12:27.931292+03:30	2	73
129	0.00	2025-08-25 17:43:07.643445+03:30	2	74
130	0.00	2025-08-27 14:42:54.067465+03:30	1	75
131	0.00	2025-08-27 14:42:54.070769+03:30	2	75
133	0.00	2025-09-02 16:02:25.966231+03:30	2	76
135	0.00	2025-09-06 11:51:38.954073+03:30	2	77
137	0.00	2025-09-08 16:34:55.507454+03:30	2	78
136	-10000.00	2025-09-08 16:40:25.027047+03:30	1	78
124	-70000.00	2025-09-23 13:07:33.673399+03:30	1	72
139	0.00	2025-09-25 09:18:56.363538+03:30	2	79
176	0.00	2025-11-08 16:42:49.359349+03:30	1	100
177	0.00	2025-11-08 16:42:49.372238+03:30	2	100
191	0.00	2025-11-23 12:19:10.750005+03:30	2	108
192	0.00	2025-11-24 19:37:58.930413+03:30	1	109
157	0.00	2025-10-28 15:41:32.8879+03:30	2	89
193	0.00	2025-11-24 19:37:58.934615+03:30	2	109
141	0.00	2025-10-08 10:42:45.647724+03:30	2	81
140	-10000.00	2025-10-08 10:44:47.69049+03:30	1	81
143	0.00	2025-10-08 13:40:26.061432+03:30	2	82
209	0.00	2025-12-15 14:19:40.762375+03:30	2	117
33	-215000.00	2026-02-23 15:33:02.535683+03:30	1	22
145	0.00	2025-10-09 12:42:07.56312+03:30	2	83
164	-50000.00	2026-02-10 16:01:44.845916+03:30	1	94
126	-75000.00	2025-12-17 15:53:25.149271+03:30	1	73
202	-15000.00	2025-12-10 13:28:07.263649+03:30	1	114
159	0.00	2025-10-29 16:19:52.258633+03:30	2	90
210	-130000.00	2026-02-14 16:36:33.60436+03:30	1	118
212	-105000.00	2026-02-26 10:59:31.707738+03:30	1	119
201	0.00	2025-12-07 12:50:30.155793+03:30	2	113
178	0.00	2025-11-10 15:26:04.106485+03:30	1	101
179	0.00	2025-11-10 15:26:04.116183+03:30	2	101
156	-15000.00	2025-11-10 17:24:33.706536+03:30	1	89
144	-10000.00	2025-10-14 13:38:27.652781+03:30	1	83
134	-55000.00	2025-11-01 10:19:04.860062+03:30	1	77
195	0.00	2025-11-27 14:00:52.491523+03:30	2	110
161	0.00	2025-11-01 12:15:02.996442+03:30	2	91
215	0.00	2025-12-18 13:29:14.399427+03:30	2	120
194	-165000.00	2026-02-16 15:30:48.385083+03:30	1	110
180	0.00	2025-11-11 12:00:13.594784+03:30	1	102
181	0.00	2025-11-11 12:00:13.619151+03:30	2	102
211	0.00	2025-12-15 14:51:35.400057+03:30	2	118
182	0.00	2025-11-11 13:33:54.008267+03:30	1	103
147	0.00	2025-10-18 13:31:49.175897+03:30	2	84
183	0.00	2025-11-11 13:33:54.019005+03:30	2	103
217	0.00	2025-12-18 14:17:19.513149+03:30	2	121
138	-60000.00	2026-02-28 10:34:58.582343+03:30	1	79
148	0.00	2025-10-18 17:47:25.077496+03:30	1	85
149	0.00	2025-10-18 17:47:25.084062+03:30	2	85
203	0.00	2025-12-07 13:34:08.676546+03:30	2	114
162	0.00	2025-11-02 11:43:36.109169+03:30	1	93
151	0.00	2025-10-19 14:22:03.563878+03:30	2	86
205	0.00	2025-12-07 13:42:58.781188+03:30	2	115
163	0.00	2025-11-02 11:43:36.139775+03:30	2	93
153	0.00	2025-10-19 16:24:00.222801+03:30	2	87
152	-5000.00	2025-10-19 16:24:56.914574+03:30	1	87
204	-215000.00	2026-03-15 11:11:34.27136+03:30	1	115
154	-75000.00	2026-03-15 11:36:09.467509+03:30	1	88
185	0.00	2025-11-12 15:29:14.517989+03:30	2	105
165	0.00	2025-11-03 15:44:06.08304+03:30	2	94
230	-25000.00	2026-02-09 12:10:59.013214+03:30	1	130
223	0.00	2025-12-27 11:16:34.482909+03:30	2	124
216	-15000.00	2025-12-28 16:10:51.652546+03:30	1	121
213	0.00	2025-12-15 16:08:09.592334+03:30	2	119
76	-685000.00	2026-02-28 10:55:48.687953+03:30	1	44
186	-45000.00	2026-02-25 15:07:55.495563+03:30	1	106
166	0.00	2025-11-06 10:26:09.482053+03:30	1	95
167	0.00	2025-11-06 10:26:09.491141+03:30	2	95
155	0.00	2025-10-26 10:27:36.983115+03:30	2	88
168	-30000.00	2026-03-12 12:36:30.864202+03:30	1	96
48	-285000.00	2025-11-13 12:46:50.46277+03:30	1	31
169	0.00	2025-11-06 10:56:11.77569+03:30	2	96
187	0.00	2025-11-13 13:04:01.839403+03:30	2	106
170	0.00	2025-11-06 11:32:35.379115+03:30	1	97
171	0.00	2025-11-06 11:32:35.391937+03:30	2	97
189	0.00	2025-11-13 13:37:13.187592+03:30	2	107
208	-20000.00	2025-12-15 17:51:05.160996+03:30	1	117
172	0.00	2025-11-08 10:48:18.508724+03:30	1	98
173	0.00	2025-11-08 10:48:18.518695+03:30	2	98
197	0.00	2025-12-01 16:01:44.19269+03:30	2	111
219	0.00	2025-12-21 14:44:23.771833+03:30	2	122
175	0.00	2025-11-08 16:19:14.063486+03:30	2	99
188	-5000.00	2025-11-13 13:40:20.517012+03:30	1	107
226	-145000.00	2026-02-25 16:36:25.919702+03:30	1	128
132	-330000.00	2025-12-24 16:31:04.370116+03:30	1	76
160	-10000.00	2025-11-13 13:57:14.514673+03:30	1	91
190	0.00	2025-11-23 12:19:10.725516+03:30	1	108
228	0.00	2026-01-05 17:09:20.893413+03:30	1	129
196	-75000.00	2025-12-02 16:35:24.108493+03:30	1	111
174	-75000.00	2026-02-22 14:46:46.395163+03:30	1	99
199	0.00	2025-12-03 14:43:24.637717+03:30	2	112
198	-5000.00	2025-12-03 14:46:09.009671+03:30	1	112
206	0.00	2025-12-09 11:52:07.332085+03:30	1	116
207	0.00	2025-12-09 11:52:07.339279+03:30	2	116
150	-80000.00	2025-12-20 13:30:42.712883+03:30	1	86
221	0.00	2025-12-22 13:48:39.56416+03:30	2	123
37	-325000.00	2026-02-07 20:13:33.489161+03:30	1	25
214	0.00	2025-12-18 13:29:14.394091+03:30	1	120
222	0.00	2025-12-27 11:16:34.470869+03:30	1	124
128	-160000.00	2026-02-12 15:40:58.50307+03:30	1	74
184	-35000.00	2025-12-21 16:12:00.723967+03:30	1	105
146	-20000.00	2025-12-28 14:59:24.921742+03:30	1	84
122	-130000.00	2026-02-26 13:50:57.01517+03:30	1	70
225	0.00	2026-01-04 12:22:53.969604+03:30	2	127
224	-20000.00	2026-01-29 13:43:26.692547+03:30	1	127
227	0.00	2026-01-04 12:56:52.245474+03:30	2	128
232	-185000.00	2026-02-22 11:31:08.744045+03:30	1	132
229	0.00	2026-01-05 17:09:20.90253+03:30	2	129
158	-40000.00	2026-02-09 11:02:46.15377+03:30	1	90
231	0.00	2026-01-18 15:35:54.413429+03:30	2	130
200	-120000.00	2026-02-26 11:56:40.298849+03:30	1	113
218	-80000.00	2026-02-22 16:26:18.2839+03:30	1	122
233	0.00	2026-01-25 11:19:19.395607+03:30	2	132
142	-90000.00	2026-01-25 14:02:15.227701+03:30	1	82
235	0.00	2026-01-27 16:59:27.154675+03:30	2	133
220	-20000.00	2026-02-17 16:33:08.427535+03:30	1	123
237	0.00	2026-01-31 13:26:02.532252+03:30	2	134
239	0.00	2026-02-10 15:29:19.79478+03:30	2	135
240	0.00	2026-02-16 16:44:41.216687+03:30	1	136
241	0.00	2026-02-16 16:44:41.225561+03:30	2	136
234	-485000.00	2026-02-18 15:56:11.608686+03:30	1	133
242	0.00	2026-02-19 13:03:26.50321+03:30	1	137
243	0.00	2026-02-19 13:03:26.511425+03:30	2	137
245	0.00	2026-02-23 16:13:07.189598+03:30	2	138
244	-5000.00	2026-02-23 16:14:46.246312+03:30	1	138
246	0.00	2026-02-24 13:27:44.931844+03:30	1	139
247	0.00	2026-02-24 13:27:44.944319+03:30	2	139
249	0.00	2026-02-25 10:47:23.829183+03:30	2	141
248	-10000.00	2026-02-25 11:28:20.884282+03:30	1	141
238	-80000.00	2026-02-25 17:35:06.117233+03:30	1	135
236	-360000.00	2026-02-26 11:56:15.824847+03:30	1	134
\.


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add log entry	1	add_logentry
2	Can change log entry	1	change_logentry
3	Can delete log entry	1	delete_logentry
4	Can view log entry	1	view_logentry
5	Can add permission	2	add_permission
6	Can change permission	2	change_permission
7	Can delete permission	2	delete_permission
8	Can view permission	2	view_permission
9	Can add group	3	add_group
10	Can change group	3	change_group
11	Can delete group	3	delete_group
12	Can view group	3	view_group
13	Can add content type	4	add_contenttype
14	Can change content type	4	change_contenttype
15	Can delete content type	4	delete_contenttype
16	Can view content type	4	view_contenttype
17	Can add session	5	add_session
18	Can change session	5	change_session
19	Can delete session	5	delete_session
20	Can view session	5	view_session
21	Can add کاربر	6	add_customuser
22	Can change کاربر	6	change_customuser
23	Can delete کاربر	6	delete_customuser
24	Can view کاربر	6	view_customuser
25	Can add نقش	7	add_role
26	Can change نقش	7	change_role
27	Can delete نقش	7	delete_role
28	Can view نقش	7	view_role
29	Can add موجودی کیف پول	8	add_walletbalance
30	Can change موجودی کیف پول	8	change_walletbalance
31	Can delete موجودی کیف پول	8	delete_walletbalance
32	Can view موجودی کیف پول	8	view_walletbalance
33	Can add کد تأیید	9	add_verificationcode
34	Can change کد تأیید	9	change_verificationcode
35	Can delete کد تأیید	9	delete_verificationcode
36	Can view کد تأیید	9	view_verificationcode
37	Can add تراکنش	10	add_transaction
38	Can change تراکنش	10	change_transaction
39	Can delete تراکنش	10	delete_transaction
40	Can view تراکنش	10	view_transaction
41	Can add پروفایل	11	add_profile
42	Can change پروفایل	11	change_profile
43	Can delete پروفایل	11	delete_profile
44	Can view پروفایل	11	view_profile
45	Can add آدرس	12	add_address
46	Can change آدرس	12	change_address
47	Can delete آدرس	12	delete_address
48	Can view آدرس	12	view_address
49	Can add سفارش	13	add_order
50	Can change سفارش	13	change_order
51	Can delete سفارش	13	delete_order
52	Can view سفارش	13	view_order
53	Can add جزئیات بسته سفارش	14	add_orderpackage
54	Can change جزئیات بسته سفارش	14	change_orderpackage
55	Can delete جزئیات بسته سفارش	14	delete_orderpackage
56	Can view جزئیات بسته سفارش	14	view_orderpackage
57	Can add تصویر سفارش	15	add_orderimage
58	Can change تصویر سفارش	15	change_orderimage
59	Can delete تصویر سفارش	15	delete_orderimage
60	Can view تصویر سفارش	15	view_orderimage
61	Can add نوع باربری	16	add_carriertype
62	Can change نوع باربری	16	change_carriertype
63	Can delete نوع باربری	16	delete_carriertype
64	Can view نوع باربری	16	view_carriertype
65	Can add بسته	17	add_package
66	Can change بسته	17	change_package
67	Can delete بسته	17	delete_package
68	Can view بسته	17	view_package
\.


--
-- Data for Name: carriers_carriertype; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.carriers_carriertype (id, title, description, is_active, created_at) FROM stdin;
1	چاپار	ارسال با چاپار	t	2025-07-09 10:44:10.429521+03:30
2	باربری	ارسال با باربری	t	2025-07-09 10:49:03.638627+03:30
3	ترمینال	ارسال با ترمینال	t	2025-07-09 10:49:14.93982+03:30
5	سایر	ارسال با سایر	t	2025-07-09 10:49:34.354722+03:30
4	تیپاکس	ارسال تیپاکس	t	2025-07-09 10:49:25.925703+03:30
\.


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	admin	logentry
2	auth	permission
3	auth	group
4	contenttypes	contenttype
5	sessions	session
6	accounts	customuser
7	accounts	role
8	accounts	walletbalance
9	accounts	verificationcode
10	accounts	transaction
11	accounts	profile
12	accounts	address
13	orders	order
14	orders	orderpackage
15	orders	orderimage
16	carriers	carriertype
17	packages	package
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	accounts	0001_initial	2025-07-09 10:41:19.14008+03:30
2	accounts	0002_auto_20250620_1925	2025-07-09 10:41:19.148105+03:30
3	contenttypes	0001_initial	2025-07-09 10:41:19.154989+03:30
4	admin	0001_initial	2025-07-09 10:41:19.170004+03:30
5	admin	0002_logentry_remove_auto_add	2025-07-09 10:41:19.17564+03:30
6	admin	0003_logentry_add_action_flag_choices	2025-07-09 10:41:19.181362+03:30
7	contenttypes	0002_remove_content_type_name	2025-07-09 10:41:19.193486+03:30
8	auth	0001_initial	2025-07-09 10:41:19.232499+03:30
9	auth	0002_alter_permission_name_max_length	2025-07-09 10:41:19.240276+03:30
10	auth	0003_alter_user_email_max_length	2025-07-09 10:41:19.246116+03:30
11	auth	0004_alter_user_username_opts	2025-07-09 10:41:19.250527+03:30
12	auth	0005_alter_user_last_login_null	2025-07-09 10:41:19.254925+03:30
13	auth	0006_require_contenttypes_0002	2025-07-09 10:41:19.256367+03:30
14	auth	0007_alter_validators_add_error_messages	2025-07-09 10:41:19.26058+03:30
15	auth	0008_alter_user_username_max_length	2025-07-09 10:41:19.264913+03:30
16	auth	0009_alter_user_last_name_max_length	2025-07-09 10:41:19.26919+03:30
17	auth	0010_alter_group_name_max_length	2025-07-09 10:41:19.277496+03:30
18	auth	0011_update_proxy_permissions	2025-07-09 10:41:19.285451+03:30
19	auth	0012_alter_user_first_name_max_length	2025-07-09 10:41:19.289825+03:30
20	carriers	0001_initial	2025-07-09 10:41:19.299513+03:30
21	packages	0001_initial	2025-07-09 10:41:19.307234+03:30
22	orders	0001_initial	2025-07-09 10:41:19.342205+03:30
23	orders	0002_alter_order_status_alter_orderpackage_order	2025-07-09 10:41:19.357067+03:30
24	orders	0003_orderimage	2025-07-09 10:41:19.375091+03:30
25	orders	0004_order_total_amount	2025-07-09 10:41:19.390115+03:30
26	sessions	0001_initial	2025-07-09 10:41:19.399365+03:30
27	packages	0002_auto_20250712_0619	2025-07-12 12:50:14.479845+03:30
28	carriers	0002_auto_20250711_2049	2025-07-12 12:50:14.508344+03:30
29	carriers	0003_auto_20250712_0619	2025-07-12 12:50:14.544955+03:30
30	carriers	0004_auto_20250712_1209	2025-07-12 12:50:14.55615+03:30
31	orders	0005_order_carrier_type_text	2025-07-12 12:50:14.564003+03:30
32	packages	0003_auto_20250712_1152	2025-07-12 12:50:14.579046+03:30
33	packages	0004_alter_package_packaging_price	2025-07-12 12:50:14.583287+03:30
34	packages	0005_alter_package_packaging_price	2025-07-12 12:50:14.586768+03:30
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
\.


--
-- Data for Name: orders_order; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.orders_order (id, is_same_day_delivery, status, payment_status, description, created_at, updated_at, address_id, carrier_id, carrier_type_id, user_id, total_amount, carrier_type_text) FROM stdin;
61	f	delivered	unpaid	با شماره ۵۵۵۹۱۹۰۰تماس بگیرید	2025-07-17 12:21:45.663301+03:30	2025-07-17 12:40:47.901286+03:30	35	34	1	28	10000.00	
7	f	delivered	unpaid		2025-07-12 12:50:22.13789+03:30	2025-07-12 13:52:57.300826+03:30	1	2	2	1	3000.00	
2	f	delivered	unpaid		2025-07-09 17:01:36.738775+03:30	2025-07-09 18:18:22.924232+03:30	2	2	1	2	3000.00	\N
6	f	delivered	unpaid		2025-07-10 17:11:45.133713+03:30	2025-07-12 13:53:10.318904+03:30	1	2	3	1	4000.00	\N
3	f	delivered	unpaid	لطفا فورییی	2025-07-09 18:21:07.361516+03:30	2025-07-09 18:24:39.514105+03:30	2	2	4	2	8000.00	\N
22	f	delivered	unpaid		2025-07-13 07:43:17.436548+03:30	2025-07-13 09:17:10.523781+03:30	15	1	3	13	10000.00	
1	f	delivered	unpaid	تست سفارش	2025-07-09 11:33:24.713037+03:30	2025-07-09 18:25:28.479086+03:30	1	1	1	1	3000.00	\N
4	f	delivered	unpaid		2025-07-09 20:09:41.589993+03:30	2025-07-09 20:10:58.190102+03:30	2	2	5	2	2000.00	\N
14	f	delivered	unpaid	زود بیاید😬	2025-07-12 14:01:30.856869+03:30	2025-07-12 14:03:32.059838+03:30	9	2	3	4	185000.00	
5	f	delivered	unpaid		2025-07-09 22:45:42.404085+03:30	2025-07-10 10:51:32.814235+03:30	6	2	1	2	3000.00	\N
30	f	delivered	unpaid		2025-07-13 16:01:21.855999+03:30	2025-07-13 16:12:16.58314+03:30	18	14	1	19	10000.00	
10	f	delivered	unpaid		2025-07-12 13:16:24.639869+03:30	2025-07-12 13:17:18.343213+03:30	6	2	4	2	15000.00	
23	f	delivered	unpaid		2025-07-13 09:22:29.597545+03:30	2025-07-13 09:22:50.744366+03:30	6	14	4	2	10000.00	
17	f	delivered	unpaid		2025-07-12 16:03:30.083432+03:30	2025-07-12 16:11:48.324144+03:30	1	1	4	1	115000.00	
11	f	delivered	unpaid		2025-07-12 13:27:04.246167+03:30	2025-07-12 13:28:23.543844+03:30	2	2	4	2	70000.00	
12	f	delivered	unpaid		2025-07-12 13:31:13.279772+03:30	2025-07-12 13:39:19.620175+03:30	6	2	3	2	10000.00	
16	f	delivered	unpaid		2025-07-12 15:49:53.607254+03:30	2025-07-12 16:12:00.212331+03:30	1	2	3	1	80000.00	
13	f	delivered	unpaid		2025-07-12 13:47:10.116229+03:30	2025-07-12 13:47:23.054706+03:30	7	2	1	4	80000.00	
29	f	delivered	unpaid	آدرس بازار بزرگ بازار جعفری دالان دوم سجاد پلاک ۱۶۲	2025-07-13 16:00:52.625115+03:30	2025-07-13 16:21:36.563927+03:30	17	14	1	18	15000.00	
9	f	delivered	unpaid		2025-07-12 13:04:14.436292+03:30	2025-07-12 13:52:03.401358+03:30	1	2	5	1	10000.00	تست نام
15	f	delivered	unpaid		2025-07-12 15:40:20.036704+03:30	2025-07-12 16:12:11.072318+03:30	8	2	2	2	15000.00	
8	f	delivered	unpaid		2025-07-12 12:51:10.48691+03:30	2025-07-12 13:52:36.166083+03:30	1	2	1	1	3000.00	
18	f	delivered	unpaid		2025-07-12 16:13:10.785298+03:30	2025-07-12 16:13:56.575236+03:30	6	2	3	2	10000.00	
24	f	delivered	unpaid		2025-07-13 09:25:42.390001+03:30	2025-07-13 09:26:16.661456+03:30	8	2	3	2	10000.00	
20	f	delivered	unpaid		2025-07-12 16:51:39.543862+03:30	2025-07-12 16:55:22.370707+03:30	8	10	4	2	10000.00	
19	f	delivered	unpaid		2025-07-12 16:15:19.145991+03:30	2025-07-12 17:00:52.260356+03:30	5	2	2	2	10000.00	
26	f	confirmed	paid		2025-07-13 14:21:06.4253+03:30	2025-07-13 14:21:06.426505+03:30	16	\N	5	17	0.00	تیپاکس
21	f	delivered	unpaid	سلام خدمت شما مبارک باشه	2025-07-12 18:30:04.704066+03:30	2025-07-12 18:34:09.310473+03:30	14	2	4	11	180000.00	
27	f	delivered	unpaid		2025-07-13 14:29:33.516589+03:30	2025-07-13 14:37:17.262459+03:30	1	1	5	1	10000.00	تست
36	f	delivered	unpaid		2025-07-14 15:18:19.398021+03:30	2025-07-14 15:18:37.330204+03:30	8	14	3	2	10000.00	
31	f	delivered	unpaid	مبدا : بازار جعفری دالان دوم جنوبی پلاک ۸۳\nبسته نیاز به باربر دارد	2025-07-13 16:37:58.191558+03:30	2025-07-13 16:49:49.344925+03:30	19	14	1	20	10000.00	
28	f	delivered	unpaid		2025-07-13 14:41:06.728336+03:30	2025-07-13 14:50:22.153487+03:30	16	2	4	17	5000.00	
25	f	delivered	unpaid		2025-07-13 14:18:38.406895+03:30	2025-07-13 14:58:10.049358+03:30	16	14	1	17	5000.00	
32	f	delivered	unpaid		2025-07-13 16:48:11.8221+03:30	2025-07-13 17:04:33.408469+03:30	21	14	1	22	5000.00	
41	f	delivered	unpaid		2025-07-14 17:08:01.947398+03:30	2025-07-14 17:26:30.144535+03:30	24	14	1	25	5000.00	
35	f	delivered	unpaid		2025-07-14 15:16:41.402343+03:30	2025-07-14 15:24:35.758502+03:30	16	14	4	17	15000.00	
33	f	delivered	unpaid		2025-07-14 14:39:46.21988+03:30	2025-07-14 14:40:06.371843+03:30	8	2	3	2	10000.00	
49	f	delivered	unpaid		2025-07-15 17:37:19.723799+03:30	2025-07-15 17:41:22.032314+03:30	26	32	4	25	5000.00	
34	f	delivered	unpaid		2025-07-14 15:16:26.034582+03:30	2025-07-14 15:26:06.677358+03:30	16	14	1	17	5000.00	
44	f	delivered	unpaid		2025-07-15 14:41:51.617929+03:30	2025-07-15 15:02:52.341534+03:30	16	32	4	17	5000.00	
40	f	delivered	unpaid		2025-07-14 16:45:58.145013+03:30	2025-07-14 17:01:30.765013+03:30	23	14	1	31	70000.00	
37	f	delivered	unpaid		2025-07-14 15:27:37.312986+03:30	2025-07-14 15:28:35.415707+03:30	8	1	4	2	10000.00	
39	f	delivered	unpaid		2025-07-14 16:37:58.037548+03:30	2025-07-14 17:01:38.261235+03:30	22	14	1	29	5000.00	
38	f	delivered	unpaid		2025-07-14 15:29:51.185909+03:30	2025-07-14 15:34:07.296411+03:30	8	1	3	2	10000.00	
45	f	delivered	unpaid		2025-07-15 14:54:50.875887+03:30	2025-07-15 15:12:35.193835+03:30	25	32	1	33	5000.00	
42	f	delivered	unpaid		2025-07-14 17:10:18.705947+03:30	2025-07-14 17:18:43.027107+03:30	24	14	4	25	35000.00	
47	f	delivered	unpaid		2025-07-15 17:06:58.477058+03:30	2025-07-15 17:12:28.207017+03:30	18	32	1	19	5000.00	
43	f	delivered	unpaid		2025-07-15 13:42:25.38266+03:30	2025-07-15 13:51:01.269094+03:30	18	32	1	19	5000.00	
46	f	delivered	unpaid		2025-07-15 15:26:27.130059+03:30	2025-07-15 15:43:39.959265+03:30	22	32	1	29	10000.00	
48	f	delivered	unpaid		2025-07-15 17:30:06.369303+03:30	2025-07-15 17:33:26.661772+03:30	26	32	1	25	15000.00	
50	f	delivered	unpaid		2025-07-16 11:43:51.22337+03:30	2025-07-16 12:00:59.495918+03:30	27	34	4	35	15000.00	
51	f	delivered	unpaid		2025-07-16 14:15:16.331189+03:30	2025-07-16 14:50:31.405948+03:30	30	34	1	36	70000.00	
54	f	delivered	unpaid		2025-07-16 15:16:00.112418+03:30	2025-07-16 15:33:21.735098+03:30	31	34	1	37	5000.00	
52	f	delivered	unpaid		2025-07-16 14:48:29.816023+03:30	2025-07-16 15:08:51.650536+03:30	22	34	1	29	5000.00	
53	f	delivered	unpaid		2025-07-16 15:00:32.629055+03:30	2025-07-16 15:10:52.435006+03:30	16	34	1	17	5000.00	
56	f	delivered	unpaid		2025-07-16 17:14:12.86412+03:30	2025-07-16 17:42:35.645841+03:30	24	34	4	25	25000.00	
55	f	delivered	unpaid		2025-07-16 17:12:51.555916+03:30	2025-07-16 17:31:39.984926+03:30	24	34	1	25	20000.00	
57	f	delivered	unpaid		2025-07-16 17:23:01.412209+03:30	2025-07-16 17:42:31.928467+03:30	24	34	4	25	5000.00	
58	f	delivered	unpaid		2025-07-17 10:11:01.724492+03:30	2025-07-17 10:32:48.551801+03:30	16	34	1	17	10000.00	
60	f	delivered	unpaid		2025-07-17 10:25:16.932811+03:30	2025-07-17 10:44:16.562656+03:30	34	34	4	31	5000.00	
59	f	delivered	unpaid		2025-07-17 10:18:52.806711+03:30	2025-07-17 10:44:41.771641+03:30	33	34	4	31	10000.00	
62	f	delivered	unpaid		2025-07-17 12:49:15.881407+03:30	2025-07-17 13:03:07.931651+03:30	26	34	4	25	35000.00	
63	f	delivered	unpaid		2025-07-17 12:51:03.010972+03:30	2025-07-17 13:17:35.872555+03:30	26	34	1	25	5000.00	
64	f	collected	unpaid		2025-07-17 13:26:33.740169+03:30	2025-07-17 13:28:57.360836+03:30	22	34	1	29	10000.00	
74	f	delivered	unpaid		2025-07-19 16:10:31.834852+03:30	2025-07-19 16:38:58.235723+03:30	42	34	1	43	30000.00	
65	f	delivered	unpaid		2025-07-19 10:07:31.389567+03:30	2025-07-19 11:08:35.247921+03:30	25	34	1	33	30000.00	
91	f	delivered	unpaid		2025-07-21 14:41:14.60327+03:30	2025-07-21 15:02:07.075661+03:30	22	34	1	29	5000.00	
66	f	delivered	unpaid		2025-07-19 11:52:16.800988+03:30	2025-07-19 11:54:41.106649+03:30	22	34	1	29	10000.00	
67	f	delivered	unpaid		2025-07-19 12:15:39.578476+03:30	2025-07-19 12:25:36.446027+03:30	37	34	1	39	15000.00	
77	f	delivered	unpaid	لطفا زود بیایید	2025-07-19 16:35:15.830441+03:30	2025-07-19 16:54:30.461205+03:30	44	34	1	28	120000.00	
78	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-07-19 16:52:19.533768+03:30	2025-07-19 16:54:40.896191+03:30	30	34	1	36	110000.00	
69	f	delivered	unpaid		2025-07-19 13:17:17.701927+03:30	2025-07-19 13:26:03.013807+03:30	40	34	1	41	5000.00	
68	f	delivered	unpaid		2025-07-19 13:13:01.82335+03:30	2025-07-19 13:33:15.666081+03:30	38	34	4	40	5000.00	
76	f	delivered	unpaid		2025-07-19 16:34:14.875187+03:30	2025-07-19 16:54:50.399964+03:30	44	34	1	28	120000.00	
70	f	delivered	unpaid		2025-07-19 14:18:07.313047+03:30	2025-07-19 14:36:14.908519+03:30	22	34	1	29	5000.00	
75	f	delivered	unpaid		2025-07-19 16:28:02.836856+03:30	2025-07-19 17:05:00.486488+03:30	43	34	1	20	10000.00	
72	f	collected	unpaid	رپيتون	2025-07-19 15:23:02.346567+03:30	2025-07-19 15:28:00.959401+03:30	32	34	1	38	5000.00	
83	f	delivered	unpaid		2025-07-20 14:33:36.551503+03:30	2025-07-20 15:05:06.636709+03:30	16	34	1	17	5000.00	
85	f	delivered	unpaid		2025-07-20 14:39:40.203539+03:30	2025-07-20 15:05:17.160782+03:30	45	34	1	46	5000.00	
73	f	delivered	unpaid		2025-07-19 15:31:23.388719+03:30	2025-07-19 15:52:03.707673+03:30	16	34	1	17	5000.00	
71	f	delivered	unpaid		2025-07-19 15:01:24.790985+03:30	2025-07-19 15:52:11.19567+03:30	41	34	1	42	5000.00	
79	f	delivered	unpaid		2025-07-19 17:25:07.999111+03:30	2025-07-19 17:33:18.956383+03:30	26	34	1	25	15000.00	
84	f	delivered	unpaid		2025-07-20 14:33:53.5794+03:30	2025-07-20 15:10:56.758423+03:30	16	34	4	17	5000.00	
92	f	delivered	unpaid		2025-07-21 17:22:48.472683+03:30	2025-07-21 17:34:09.726926+03:30	24	34	4	25	35000.00	
80	f	delivered	unpaid		2025-07-19 17:36:22.762546+03:30	2025-07-19 17:36:45.252409+03:30	26	34	4	25	30000.00	
86	f	delivered	unpaid		2025-07-20 15:41:36.302085+03:30	2025-07-20 16:10:08.345672+03:30	38	34	1	40	5000.00	
81	f	delivered	unpaid		2025-07-20 11:31:39.795275+03:30	2025-07-20 11:41:36.88319+03:30	27	34	4	35	5000.00	
82	f	delivered	unpaid		2025-07-20 12:56:21.495321+03:30	2025-07-20 13:11:56.939434+03:30	27	34	1	35	5000.00	
97	f	delivered	unpaid		2025-07-22 15:12:22.161465+03:30	2025-07-22 15:25:15.388254+03:30	37	34	1	39	5000.00	
96	f	delivered	unpaid		2025-07-22 14:56:40.522137+03:30	2025-07-22 15:25:19.775984+03:30	18	34	1	19	5000.00	
88	f	delivered	unpaid		2025-07-20 16:56:51.755498+03:30	2025-07-20 16:58:02.223831+03:30	26	34	1	25	5000.00	
87	f	delivered	unpaid		2025-07-20 16:49:27.366992+03:30	2025-07-20 17:02:23.600047+03:30	26	34	4	25	35000.00	
93	f	delivered	unpaid		2025-07-22 12:04:28.361502+03:30	2025-07-22 12:11:31.550678+03:30	17	34	1	18	5000.00	
89	f	delivered	unpaid		2025-07-21 10:17:14.505599+03:30	2025-07-21 10:32:24.468121+03:30	47	34	4	47	5000.00	
90	f	delivered	unpaid		2025-07-21 13:17:40.767273+03:30	2025-07-21 13:29:03.100335+03:30	38	34	1	40	5000.00	
94	f	delivered	unpaid	بازار تهران بازار جعفری دالان چهار جنوبی پلاک ۱۴۷	2025-07-22 12:38:03.886243+03:30	2025-07-22 12:53:07.321498+03:30	49	34	1	52	5000.00	
98	f	delivered	unpaid		2025-07-22 16:34:24.287663+03:30	2025-07-22 16:54:21.828395+03:30	22	34	1	29	10000.00	
95	f	delivered	unpaid		2025-07-22 14:35:37.020958+03:30	2025-07-22 14:46:25.82442+03:30	50	34	1	53	10000.00	
105	f	delivered	unpaid		2025-07-23 15:09:15.521548+03:30	2025-07-23 15:30:44.316778+03:30	22	34	1	29	5000.00	
99	f	delivered	unpaid		2025-07-22 17:28:43.352029+03:30	2025-07-22 17:48:06.234412+03:30	51	34	1	44	10000.00	
103	f	delivered	unpaid		2025-07-23 14:05:43.314698+03:30	2025-07-23 14:17:52.398456+03:30	16	34	1	17	10000.00	
101	f	delivered	unpaid		2025-07-23 12:47:22.089447+03:30	2025-07-23 13:32:42.869166+03:30	52	34	1	45	10000.00	
100	f	delivered	unpaid		2025-07-23 12:37:27.172808+03:30	2025-07-23 13:32:47.781479+03:30	52	34	1	45	10000.00	
104	f	delivered	unpaid		2025-07-23 14:34:59.767554+03:30	2025-07-23 14:51:59.078339+03:30	25	34	1	33	10000.00	
102	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-07-23 13:48:34.021251+03:30	2025-07-23 14:52:17.676338+03:30	28	34	1	36	70000.00	
107	f	delivered	unpaid		2025-07-23 16:12:08.752828+03:30	2025-07-23 16:44:53.532473+03:30	51	34	1	44	20000.00	
106	f	delivered	unpaid		2025-07-23 16:00:57.834991+03:30	2025-07-23 16:37:12.691176+03:30	54	34	1	54	10000.00	
110	f	delivered	unpaid		2025-07-24 09:32:46.419109+03:30	2025-07-24 10:20:55.586635+03:30	16	34	4	17	5000.00	
108	f	delivered	unpaid		2025-07-23 16:42:47.25491+03:30	2025-07-23 16:54:17.549064+03:30	24	34	1	25	10000.00	
109	f	delivered	unpaid		2025-07-23 16:43:45.799106+03:30	2025-07-23 17:16:49.731312+03:30	24	34	4	25	35000.00	
113	f	delivered	unpaid		2025-07-24 11:55:09.745896+03:30	2025-07-24 12:05:37.446602+03:30	17	34	1	18	5000.00	
111	f	delivered	unpaid		2025-07-24 11:07:12.364406+03:30	2025-07-24 11:24:26.809098+03:30	43	34	1	20	5000.00	
112	f	delivered	unpaid		2025-07-24 11:42:39.278226+03:30	2025-07-24 11:57:32.168212+03:30	36	34	1	39	5000.00	
116	f	delivered	unpaid		2025-07-24 12:19:09.171929+03:30	2025-07-24 13:05:02.632845+03:30	22	34	1	29	5000.00	
115	f	delivered	unpaid		2025-07-24 12:16:37.332685+03:30	2025-07-24 12:48:45.475421+03:30	16	34	1	17	5000.00	
114	f	delivered	unpaid		2025-07-24 12:13:28.248296+03:30	2025-07-24 12:48:50.514753+03:30	55	34	1	56	5000.00	
117	f	delivered	unpaid		2025-07-24 13:26:32.497216+03:30	2025-07-24 13:27:24.011372+03:30	26	34	4	25	20000.00	
118	f	delivered	unpaid		2025-07-24 13:30:23.478576+03:30	2025-07-24 14:05:01.694422+03:30	16	34	4	17	5000.00	
119	f	delivered	unpaid	test	2025-07-26 09:54:32.767119+03:30	2025-07-26 09:54:47.475925+03:30	2	2	2	2	10000.00	
120	f	delivered	unpaid		2025-07-26 11:54:39.505351+03:30	2025-07-26 12:04:15.484786+03:30	27	34	4	35	5000.00	
121	f	delivered	unpaid		2025-07-26 14:26:41.938194+03:30	2025-07-26 14:41:54.853896+03:30	22	34	1	29	5000.00	
122	f	delivered	unpaid		2025-07-26 15:27:21.509297+03:30	2025-07-26 15:44:13.705678+03:30	56	34	1	44	20000.00	
124	f	delivered	unpaid		2025-07-26 15:34:11.141326+03:30	2025-07-26 16:18:23.452355+03:30	16	34	1	17	5000.00	
123	f	delivered	unpaid		2025-07-26 15:33:55.823687+03:30	2025-07-26 16:11:55.282723+03:30	16	34	4	17	5000.00	
129	f	delivered	unpaid		2025-07-27 13:13:57.008691+03:30	2025-07-27 13:29:41.283566+03:30	22	34	1	29	5000.00	
125	f	delivered	unpaid		2025-07-26 15:41:38.211612+03:30	2025-07-26 16:11:43.928972+03:30	18	34	4	19	5000.00	
126	f	delivered	unpaid		2025-07-26 15:57:01.616841+03:30	2025-07-26 16:18:15.171954+03:30	25	34	1	33	10000.00	
130	f	delivered	unpaid		2025-07-27 14:39:00.863127+03:30	2025-07-27 14:51:30.128721+03:30	22	34	1	29	5000.00	
128	f	delivered	unpaid		2025-07-26 17:46:17.905679+03:30	2025-07-26 17:48:02.69418+03:30	24	34	4	25	70000.00	
127	f	delivered	unpaid		2025-07-26 17:45:38.350314+03:30	2025-07-26 17:48:17.774573+03:30	24	34	1	25	30000.00	
132	f	delivered	unpaid		2025-07-27 15:37:46.39256+03:30	2025-07-27 16:06:25.966131+03:30	42	34	4	43	5000.00	
131	f	delivered	unpaid		2025-07-27 15:33:23.776573+03:30	2025-07-27 16:31:47.455416+03:30	16	34	1	17	10000.00	
133	f	delivered	unpaid		2025-07-27 17:02:41.297055+03:30	2025-07-27 17:16:39.954116+03:30	66	34	1	57	15000.00	
134	f	delivered	unpaid		2025-07-27 18:10:20.151916+03:30	2025-07-27 18:12:12.013379+03:30	24	34	1	25	15000.00	
135	f	delivered	unpaid		2025-07-27 18:18:00.003456+03:30	2025-07-27 18:54:03.876814+03:30	24	34	4	25	35000.00	
146	f	delivered	unpaid		2025-07-29 16:18:35.883592+03:30	2025-07-29 16:49:02.587448+03:30	56	34	1	44	10000.00	
137	f	pending	unpaid		2025-07-28 16:47:45.938551+03:30	2025-07-28 16:47:45.943088+03:30	67	\N	4	50	10000.00	
138	f	delivered	unpaid		2025-07-28 17:32:09.233865+03:30	2025-07-28 17:32:27.636111+03:30	5	2	4	2	10000.00	
139	f	pending	unpaid		2025-07-28 17:55:32.72498+03:30	2025-07-28 17:55:32.72964+03:30	24	\N	1	25	5000.00	
140	f	pending	unpaid		2025-07-28 17:57:51.683775+03:30	2025-07-28 17:57:51.688809+03:30	24	\N	1	25	5000.00	
141	f	delivered	unpaid		2025-07-29 09:01:33.997369+03:30	2025-07-29 09:01:58.529475+03:30	5	2	3	2	15000.00	
150	f	delivered	unpaid		2025-07-29 17:16:37.310402+03:30	2025-07-29 17:21:02.378556+03:30	25	34	1	33	25000.00	
136	f	delivered	unpaid		2025-07-28 16:08:41.199319+03:30	2025-07-29 10:25:08.923719+03:30	25	34	1	33	15000.00	
171	f	delivered	unpaid		2025-08-03 10:17:02.410442+03:30	2025-08-03 11:14:19.236957+03:30	71	34	1	31	5000.00	
142	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-07-29 10:04:02.255461+03:30	2025-07-29 10:43:47.342059+03:30	28	34	1	36	70000.00	
159	f	delivered	unpaid		2025-07-30 16:56:15.699661+03:30	2025-07-30 16:56:36.582404+03:30	25	34	1	33	5000.00	
143	f	delivered	unpaid		2025-07-29 12:21:01.001205+03:30	2025-07-29 12:34:53.221963+03:30	22	34	1	29	5000.00	
151	f	delivered	unpaid		2025-07-29 17:57:49.357296+03:30	2025-07-29 17:59:09.837699+03:30	24	34	1	25	25000.00	
144	f	delivered	unpaid		2025-07-29 12:44:37.098413+03:30	2025-07-29 13:35:51.431404+03:30	66	34	1	57	5000.00	
145	f	delivered	unpaid		2025-07-29 14:21:54.657649+03:30	2025-07-29 15:03:52.403687+03:30	27	34	4	35	5000.00	
152	f	delivered	unpaid		2025-07-29 18:00:13.045667+03:30	2025-07-29 18:01:39.859409+03:30	24	34	4	25	5000.00	
147	f	delivered	unpaid		2025-07-29 16:23:08.326575+03:30	2025-07-29 16:31:50.272083+03:30	16	34	4	17	5000.00	
153	f	delivered	unpaid		2025-07-30 11:19:47.605356+03:30	2025-07-30 11:41:24.066282+03:30	69	34	1	58	10000.00	
149	f	delivered	unpaid		2025-07-29 16:29:58.448165+03:30	2025-07-29 16:47:31.771214+03:30	68	34	1	31	5000.00	
148	f	delivered	unpaid		2025-07-29 16:26:06.891134+03:30	2025-07-29 16:48:17.236497+03:30	19	34	1	20	5000.00	
154	f	delivered	unpaid		2025-07-30 14:10:33.177827+03:30	2025-07-30 14:35:47.809509+03:30	70	34	1	31	10000.00	
155	f	delivered	unpaid		2025-07-30 14:40:57.510062+03:30	2025-07-30 15:23:49.737039+03:30	16	34	4	17	20000.00	
160	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-07-31 12:12:49.92951+03:30	2025-07-31 12:52:27.634973+03:30	28	34	1	36	110000.00	
157	f	delivered	unpaid		2025-07-30 16:01:14.693054+03:30	2025-07-30 16:02:43.444483+03:30	24	34	1	25	5000.00	
181	f	delivered	unpaid		2025-08-03 17:42:26.790396+03:30	2025-08-03 17:42:52.452623+03:30	24	34	4	25	30000.00	
156	f	delivered	unpaid		2025-07-30 16:00:56.96844+03:30	2025-07-30 16:03:39.747812+03:30	24	34	4	25	35000.00	
167	f	delivered	unpaid		2025-08-02 16:24:36.463013+03:30	2025-08-02 16:36:32.876437+03:30	16	34	1	17	10000.00	
162	f	delivered	unpaid		2025-07-31 12:24:10.327935+03:30	2025-07-31 12:59:19.458057+03:30	40	34	4	41	5000.00	
158	f	delivered	unpaid		2025-07-30 16:29:57.462183+03:30	2025-07-30 16:54:04.571041+03:30	22	34	1	29	5000.00	
166	f	delivered	unpaid		2025-08-02 16:10:00.481409+03:30	2025-08-02 16:36:41.648077+03:30	66	34	1	57	5000.00	
163	f	delivered	unpaid		2025-07-31 12:54:47.328232+03:30	2025-07-31 13:08:51.828367+03:30	19	34	1	20	10000.00	
161	f	delivered	unpaid		2025-07-31 12:18:56.701309+03:30	2025-07-31 13:08:58.460994+03:30	22	34	1	29	5000.00	
175	f	delivered	unpaid		2025-08-03 15:12:19.719252+03:30	2025-08-03 15:42:24.008748+03:30	22	34	1	29	10000.00	
164	f	delivered	unpaid		2025-07-31 14:29:52.01692+03:30	2025-07-31 14:47:50.141186+03:30	24	34	4	25	15000.00	
172	f	delivered	unpaid		2025-08-03 12:10:32.710229+03:30	2025-08-03 12:29:35.348807+03:30	67	34	4	50	5000.00	
165	f	delivered	unpaid		2025-08-02 11:41:43.558214+03:30	2025-08-02 12:06:00.816523+03:30	22	34	1	29	5000.00	
168	f	delivered	unpaid		2025-08-02 17:58:07.883306+03:30	2025-08-02 17:58:25.670981+03:30	24	34	1	25	20000.00	
169	f	delivered	unpaid		2025-08-02 17:58:38.039043+03:30	2025-08-02 17:58:53.111932+03:30	24	34	4	25	45000.00	
170	f	delivered	unpaid		2025-08-02 18:00:11.739076+03:30	2025-08-02 18:19:01.001003+03:30	67	34	4	50	15000.00	
179	f	delivered	unpaid		2025-08-03 16:15:54.095145+03:30	2025-08-03 16:17:32.979591+03:30	56	34	1	44	15000.00	
174	f	delivered	unpaid		2025-08-03 15:08:57.759221+03:30	2025-08-03 15:25:39.935456+03:30	16	34	1	17	10000.00	
173	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-03 14:49:56.097472+03:30	2025-08-03 15:25:46.505624+03:30	28	34	1	36	110000.00	
178	f	delivered	unpaid		2025-08-03 16:04:31.980495+03:30	2025-08-03 16:17:36.989666+03:30	18	34	1	19	5000.00	
177	f	delivered	unpaid		2025-08-03 15:50:37.799144+03:30	2025-08-03 16:07:46.61175+03:30	19	34	1	20	5000.00	
176	f	delivered	unpaid	بازار جعفری دالان دوم سجاد پلاک ۱۶۲	2025-08-03 15:39:35.191536+03:30	2025-08-03 16:07:52.699782+03:30	17	34	1	18	5000.00	
185	f	delivered	unpaid		2025-08-04 15:44:02.518975+03:30	2025-08-04 15:55:41.896719+03:30	18	34	1	19	5000.00	
183	f	delivered	unpaid		2025-08-04 14:59:19.434597+03:30	2025-08-04 15:21:23.991196+03:30	22	34	1	29	5000.00	
182	f	delivered	unpaid		2025-08-04 14:17:01.78917+03:30	2025-08-04 14:32:01.028049+03:30	40	34	4	41	10000.00	
180	f	delivered	unpaid		2025-08-03 17:41:32.844079+03:30	2025-08-03 17:42:34.763998+03:30	24	34	1	25	15000.00	
184	f	delivered	unpaid		2025-08-04 15:13:11.462316+03:30	2025-08-04 15:46:40.443531+03:30	16	34	4	17	5000.00	
187	f	delivered	unpaid		2025-08-04 16:03:27.103245+03:30	2025-08-04 16:05:14.941659+03:30	24	34	4	25	15000.00	
189	f	delivered	unpaid		2025-08-04 16:50:04.521549+03:30	2025-08-04 16:57:43.485929+03:30	51	34	1	44	5000.00	
186	f	delivered	unpaid		2025-08-04 16:00:12.089993+03:30	2025-08-04 16:05:47.600961+03:30	24	34	1	25	40000.00	
188	f	delivered	unpaid		2025-08-04 16:37:22.990815+03:30	2025-08-04 16:43:28.547609+03:30	72	34	1	22	10000.00	
190	f	delivered	unpaid		2025-08-05 13:57:11.573759+03:30	2025-08-05 14:18:10.800702+03:30	22	34	1	29	10000.00	
191	f	delivered	unpaid		2025-08-05 14:07:45.340709+03:30	2025-08-05 14:29:13.540977+03:30	38	34	1	40	10000.00	
192	f	delivered	unpaid		2025-08-05 14:34:05.67921+03:30	2025-08-05 14:46:44.404411+03:30	74	34	1	45	5000.00	
193	f	delivered	unpaid		2025-08-05 15:08:14.629951+03:30	2025-08-05 15:22:55.919328+03:30	18	34	1	19	5000.00	
194	f	delivered	unpaid		2025-08-05 15:49:18.498557+03:30	2025-08-05 15:56:35.752374+03:30	25	34	1	33	10000.00	
195	f	delivered	unpaid		2025-08-05 15:53:43.660077+03:30	2025-08-05 16:04:30.811905+03:30	51	34	1	44	5000.00	
196	f	delivered	unpaid		2025-08-05 16:26:28.87268+03:30	2025-08-05 16:51:52.715818+03:30	16	34	4	17	5000.00	
197	f	delivered	unpaid		2025-08-06 12:04:14.127887+03:30	2025-08-06 13:41:24.115376+03:30	55	34	1	56	5000.00	
206	f	delivered	unpaid		2025-08-07 12:08:19.427997+03:30	2025-08-07 12:28:03.39105+03:30	16	34	4	17	5000.00	
204	f	delivered	unpaid		2025-08-07 11:54:16.862747+03:30	2025-08-07 12:28:14.219358+03:30	16	34	4	17	5000.00	
198	f	delivered	unpaid		2025-08-06 13:13:52.096512+03:30	2025-08-06 13:24:59.370615+03:30	77	34	1	61	10000.00	
225	f	delivered	unpaid		2025-08-10 10:17:26.085973+03:30	2025-08-10 10:50:53.544678+03:30	69	34	1	58	5000.00	
199	f	delivered	unpaid		2025-08-06 15:08:23.231946+03:30	2025-08-06 15:23:11.962086+03:30	51	34	1	44	5000.00	
218	f	delivered	unpaid		2025-08-09 14:59:53.566916+03:30	2025-08-09 15:13:15.4863+03:30	16	34	1	17	5000.00	
207	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-07 12:26:14.457738+03:30	2025-08-07 12:54:25.018318+03:30	28	34	1	36	180000.00	
208	f	delivered	unpaid		2025-08-07 12:29:08.099351+03:30	2025-08-07 13:10:40.505159+03:30	22	34	1	29	5000.00	
200	f	delivered	unpaid		2025-08-06 17:06:55.51509+03:30	2025-08-06 17:20:49.866954+03:30	67	34	4	50	5000.00	
202	f	delivered	unpaid		2025-08-06 18:02:49.03545+03:30	2025-08-06 18:03:12.216262+03:30	24	34	4	25	25000.00	
201	f	delivered	unpaid		2025-08-06 18:02:08.023344+03:30	2025-08-06 18:04:03.29453+03:30	24	34	1	25	25000.00	
210	f	delivered	unpaid		2025-08-07 13:17:07.459865+03:30	2025-08-07 13:42:36.754619+03:30	81	34	1	63	5000.00	
232	f	delivered	unpaid		2025-08-10 16:28:02.255282+03:30	2025-08-10 16:54:25.290456+03:30	16	34	1	17	10000.00	
203	f	delivered	unpaid		2025-08-07 11:27:12.622256+03:30	2025-08-07 11:40:51.595149+03:30	38	34	1	40	5000.00	
209	f	delivered	unpaid		2025-08-07 13:12:25.676674+03:30	2025-08-07 13:42:45.778614+03:30	80	34	1	63	5000.00	
205	f	pending	unpaid		2025-08-07 12:02:18.146771+03:30	2025-08-07 12:02:18.151496+03:30	78	\N	1	62	5000.00	
211	f	pending	unpaid		2025-08-07 14:40:12.467015+03:30	2025-08-07 14:40:12.471393+03:30	19	\N	1	20	5000.00	
217	f	delivered	unpaid		2025-08-09 14:29:36.075808+03:30	2025-08-09 15:13:54.76614+03:30	66	34	1	57	5000.00	
213	f	delivered	unpaid		2025-08-09 10:48:58.790821+03:30	2025-08-09 11:14:21.184297+03:30	27	34	4	35	5000.00	
226	f	delivered	unpaid		2025-08-10 12:23:43.258125+03:30	2025-08-10 12:45:07.253137+03:30	22	34	1	29	5000.00	
212	f	delivered	unpaid		2025-08-09 09:48:10.71442+03:30	2025-08-09 11:19:39.717315+03:30	19	34	1	20	5000.00	
219	f	delivered	unpaid		2025-08-09 15:13:35.503312+03:30	2025-08-09 15:26:13.184387+03:30	51	34	1	44	10000.00	
221	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-09 15:24:44.066027+03:30	2025-08-09 15:26:47.801096+03:30	28	34	1	36	70000.00	
215	f	delivered	unpaid		2025-08-09 13:04:20.251242+03:30	2025-08-09 13:11:59.920764+03:30	19	34	1	20	5000.00	
214	f	delivered	unpaid		2025-08-09 12:58:09.354996+03:30	2025-08-09 13:17:54.570523+03:30	38	34	4	40	5000.00	
216	f	delivered	unpaid		2025-08-09 14:08:33.790933+03:30	2025-08-09 14:44:11.826677+03:30	27	34	1	35	5000.00	
220	f	delivered	unpaid		2025-08-09 15:19:28.994488+03:30	2025-08-09 15:35:47.520654+03:30	18	34	1	19	5000.00	
222	f	delivered	unpaid		2025-08-09 15:30:33.545771+03:30	2025-08-09 15:45:56.384494+03:30	22	34	1	29	5000.00	
223	f	delivered	unpaid		2025-08-09 16:59:43.429085+03:30	2025-08-09 17:02:15.378191+03:30	24	34	1	25	15000.00	
233	f	delivered	unpaid		2025-08-10 17:09:28.627579+03:30	2025-08-10 17:13:56.267661+03:30	25	34	1	33	25000.00	
224	f	delivered	unpaid		2025-08-09 17:02:46.065475+03:30	2025-08-09 17:07:21.435246+03:30	24	34	4	25	30000.00	
228	f	delivered	unpaid		2025-08-10 14:31:50.140908+03:30	2025-08-10 14:57:56.007367+03:30	16	34	4	17	10000.00	
227	f	delivered	unpaid		2025-08-10 14:30:59.787038+03:30	2025-08-10 14:58:01.59538+03:30	16	34	1	17	20000.00	
234	f	delivered	unpaid		2025-08-10 17:26:50.388426+03:30	2025-08-10 17:27:15.672949+03:30	24	34	1	25	10000.00	
230	f	delivered	unpaid		2025-08-10 15:49:46.730612+03:30	2025-08-10 16:00:05.19656+03:30	82	34	1	64	5000.00	
229	f	delivered	unpaid		2025-08-10 15:44:03.483561+03:30	2025-08-10 16:00:10.092175+03:30	17	34	1	18	5000.00	
231	f	collected	unpaid		2025-08-10 16:04:06.503975+03:30	2025-08-10 16:07:50.984683+03:30	27	34	4	35	5000.00	
240	f	delivered	unpaid		2025-08-11 17:03:50.092283+03:30	2025-08-11 17:13:59.458496+03:30	25	34	1	33	40000.00	
238	f	delivered	unpaid		2025-08-11 15:31:03.436188+03:30	2025-08-11 15:37:16.809133+03:30	16	34	1	17	10000.00	
237	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-11 15:19:00.915171+03:30	2025-08-11 15:37:55.643523+03:30	28	34	1	36	110000.00	
235	f	delivered	unpaid		2025-08-10 17:27:24.627804+03:30	2025-08-10 17:28:58.085467+03:30	24	34	4	25	30000.00	
236	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-11 14:57:38.113627+03:30	2025-08-11 15:38:03.164367+03:30	28	34	1	36	140000.00	
241	f	delivered	unpaid		2025-08-11 17:08:41.448431+03:30	2025-08-11 17:19:27.418293+03:30	83	34	1	31	5000.00	
239	f	delivered	unpaid		2025-08-11 16:09:37.10317+03:30	2025-08-11 16:45:13.004169+03:30	51	34	1	44	15000.00	
248	f	delivered	unpaid	فقط با تی پاکس ارسال شود	2025-08-12 15:21:31.776415+03:30	2025-08-12 15:48:23.824028+03:30	84	34	4	66	70000.00	
244	f	delivered	unpaid		2025-08-12 14:43:19.966219+03:30	2025-08-12 15:06:41.597365+03:30	22	34	1	29	5000.00	
243	f	delivered	unpaid		2025-08-11 18:02:05.063559+03:30	2025-08-11 18:02:26.439237+03:30	24	34	4	25	20000.00	
252	f	delivered	unpaid		2025-08-12 19:03:53.523375+03:30	2025-08-12 19:24:02.724054+03:30	24	34	4	25	20000.00	
242	f	delivered	unpaid		2025-08-11 18:00:53.900549+03:30	2025-08-11 18:02:44.008356+03:30	24	34	1	25	5000.00	
245	f	delivered	unpaid		2025-08-12 15:16:40.727054+03:30	2025-08-12 15:58:32.997046+03:30	20	34	1	22	5000.00	
250	f	delivered	unpaid		2025-08-12 16:25:26.289203+03:30	2025-08-12 16:36:41.63109+03:30	51	34	1	44	5000.00	
246	f	delivered	unpaid		2025-08-12 15:17:03.360224+03:30	2025-08-12 15:44:48.365382+03:30	16	34	1	17	5000.00	
249	f	delivered	unpaid		2025-08-12 15:25:17.3669+03:30	2025-08-12 15:47:52.957122+03:30	16	34	4	17	5000.00	
247	f	delivered	unpaid		2025-08-12 15:17:17.140636+03:30	2025-08-12 15:48:18.613044+03:30	16	34	4	17	5000.00	
251	f	delivered	unpaid		2025-08-12 19:03:00.707282+03:30	2025-08-12 19:24:16.604697+03:30	24	34	1	25	30000.00	
253	f	delivered	unpaid		2025-08-13 12:57:35.293251+03:30	2025-08-13 13:30:32.79747+03:30	77	34	1	61	70000.00	
254	f	delivered	unpaid		2025-08-13 14:39:43.278758+03:30	2025-08-13 15:32:40.540658+03:30	16	34	1	17	10000.00	
255	f	delivered	unpaid		2025-08-13 15:25:00.358244+03:30	2025-08-13 15:39:18.647525+03:30	85	34	4	31	5000.00	
256	f	delivered	unpaid		2025-08-13 18:31:25.809516+03:30	2025-08-13 18:31:49.397903+03:30	24	34	4	25	10000.00	
257	f	delivered	unpaid		2025-08-16 11:59:43.075907+03:30	2025-08-16 12:39:00.541298+03:30	38	34	1	40	5000.00	
258	f	delivered	unpaid		2025-08-16 12:52:30.333292+03:30	2025-08-16 13:06:28.942105+03:30	84	34	1	66	70000.00	
259	f	delivered	unpaid		2025-08-16 13:42:29.363397+03:30	2025-08-16 13:50:25.028666+03:30	84	34	4	66	70000.00	
260	f	delivered	unpaid		2025-08-16 15:00:08.258589+03:30	2025-08-16 15:06:18.923771+03:30	25	34	1	33	20000.00	
315	f	delivered	unpaid		2025-08-20 16:13:14.624617+03:30	2025-08-20 16:26:35.3329+03:30	51	34	1	44	5000.00	
314	f	delivered	unpaid		2025-08-20 15:28:04.001824+03:30	2025-08-20 15:44:26.776042+03:30	92	34	1	65	10000.00	
273	f	delivered	unpaid		2025-08-17 14:57:58.111444+03:30	2025-08-17 14:58:31.757533+03:30	16	34	4	17	10000.00	
262	f	delivered	unpaid		2025-08-16 15:19:26.414951+03:30	2025-08-16 15:33:56.531869+03:30	16	34	4	17	5000.00	
261	f	delivered	unpaid		2025-08-16 15:19:16.803523+03:30	2025-08-16 15:34:02.946935+03:30	16	34	1	17	20000.00	
272	f	delivered	unpaid		2025-08-17 14:57:34.025891+03:30	2025-08-17 14:58:45.317789+03:30	16	34	1	17	10000.00	
305	f	delivered	unpaid		2025-08-19 16:25:48.721185+03:30	2025-08-19 16:26:40.191964+03:30	24	34	4	25	25000.00	
265	f	delivered	unpaid		2025-08-16 15:51:33.904154+03:30	2025-08-16 16:00:21.727782+03:30	38	34	1	40	5000.00	
263	f	delivered	unpaid		2025-08-16 15:48:05.648329+03:30	2025-08-16 16:00:32.774129+03:30	86	34	1	31	5000.00	
264	f	delivered	unpaid		2025-08-16 15:49:53.88048+03:30	2025-08-16 16:10:49.190722+03:30	87	34	1	67	15000.00	
274	f	delivered	unpaid		2025-08-17 15:06:34.43326+03:30	2025-08-17 15:22:21.777626+03:30	25	34	1	33	15000.00	
266	f	delivered	unpaid		2025-08-16 16:09:50.039977+03:30	2025-08-16 16:21:31.809247+03:30	22	34	1	29	5000.00	
316	f	delivered	unpaid		2025-08-20 17:51:15.982732+03:30	2025-08-20 17:54:34.792515+03:30	24	34	1	25	25000.00	
317	f	delivered	unpaid		2025-08-20 17:52:09.162782+03:30	2025-08-20 17:52:38.300352+03:30	24	34	4	25	10000.00	
267	f	delivered	unpaid		2025-08-16 16:24:32.361957+03:30	2025-08-16 16:51:39.172133+03:30	18	34	1	19	10000.00	
268	f	delivered	unpaid	دالان دوم سجاد پلاک ۱۶۲	2025-08-16 16:51:03.638262+03:30	2025-08-16 16:57:41.587903+03:30	17	34	1	18	5000.00	
275	f	delivered	unpaid		2025-08-17 15:26:21.683367+03:30	2025-08-17 15:29:28.762241+03:30	25	34	4	33	5000.00	
269	f	delivered	unpaid		2025-08-16 18:21:29.954963+03:30	2025-08-16 18:30:36.806133+03:30	26	34	4	25	35000.00	
296	f	delivered	unpaid		2025-08-19 11:47:52.888734+03:30	2025-08-19 11:53:58.490242+03:30	25	34	4	33	10000.00	
270	f	delivered	unpaid	زودتر بیایید ممنون	2025-08-17 13:16:43.788095+03:30	2025-08-17 13:35:13.57629+03:30	88	34	1	28	5000.00	
318	f	collected	unpaid		2025-08-21 11:50:52.604211+03:30	2025-08-21 12:44:44.098453+03:30	93	1	1	31	5000.00	
594	f	delivered	unpaid		2025-09-21 13:35:21.336848+03:30	2025-09-21 14:14:22.788806+03:30	22	34	1	29	5000.00	
271	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-17 14:18:46.35871+03:30	2025-08-17 14:55:52.521327+03:30	28	34	1	36	10000.00	
320	f	collected	unpaid		2025-08-21 12:15:09.742837+03:30	2025-08-21 12:42:04.151797+03:30	46	34	4	47	5000.00	
290	f	delivered	unpaid		2025-08-18 16:53:22.563372+03:30	2025-08-18 16:54:36.986691+03:30	24	34	4	25	45000.00	
321	f	collected	unpaid		2025-08-21 12:27:38.507148+03:30	2025-08-21 12:40:43.792658+03:30	2	34	2	2	15000.00	
277	f	delivered	unpaid		2025-08-17 16:43:34.105427+03:30	2025-08-17 16:55:43.787845+03:30	82	34	1	64	10000.00	
283	f	delivered	unpaid		2025-08-18 14:23:14.359506+03:30	2025-08-18 14:40:59.049335+03:30	16	34	1	17	5000.00	
276	f	delivered	unpaid		2025-08-17 16:40:44.080184+03:30	2025-08-17 17:58:09.432503+03:30	67	34	4	50	10000.00	
282	f	delivered	unpaid		2025-08-18 13:02:17.058853+03:30	2025-08-18 14:41:27.979188+03:30	55	34	1	56	10000.00	
284	f	delivered	unpaid		2025-08-18 14:23:37.740338+03:30	2025-08-18 14:46:47.206821+03:30	16	34	4	17	15000.00	
278	f	delivered	unpaid		2025-08-17 18:07:05.359706+03:30	2025-08-17 18:08:26.042899+03:30	24	34	4	25	25000.00	
323	f	delivered	unpaid		2025-08-21 12:35:02.474015+03:30	2025-08-21 13:50:17.900131+03:30	16	34	1	17	5000.00	
279	f	delivered	unpaid		2025-08-17 18:08:40.741474+03:30	2025-08-17 18:09:54.249246+03:30	24	34	1	25	15000.00	
322	f	delivered	unpaid		2025-08-21 12:33:14.241379+03:30	2025-08-21 13:17:40.571128+03:30	20	34	1	22	5000.00	
281	f	delivered	unpaid		2025-08-18 11:54:58.949026+03:30	2025-08-18 12:07:03.76961+03:30	90	34	1	72	10000.00	
319	f	delivered	unpaid		2025-08-21 12:07:35.52113+03:30	2025-08-21 13:18:02.911085+03:30	95	34	1	31	5000.00	
280	f	delivered	unpaid		2025-08-18 11:00:50.789143+03:30	2025-08-18 12:07:13.694724+03:30	45	34	1	46	5000.00	
291	f	delivered	unpaid		2025-08-18 16:54:51.420218+03:30	2025-08-18 16:57:51.087598+03:30	24	34	1	25	5000.00	
286	f	delivered	unpaid		2025-08-18 15:07:34.924957+03:30	2025-08-18 15:26:13.439522+03:30	27	34	4	35	5000.00	
324	f	delivered	unpaid		2025-08-21 13:16:41.808392+03:30	2025-08-21 13:50:03.14174+03:30	16	34	1	17	5000.00	
297	f	pending	unpaid		2025-08-19 12:08:33.630247+03:30	2025-08-19 12:08:33.634724+03:30	89	\N	4	72	5000.00	
287	f	delivered	unpaid		2025-08-18 15:18:07.371748+03:30	2025-08-18 15:51:55.423578+03:30	89	34	1	72	10000.00	
285	f	delivered	unpaid		2025-08-18 15:07:12.941284+03:30	2025-08-18 15:52:02.424718+03:30	90	34	1	72	15000.00	
292	f	delivered	unpaid		2025-08-18 17:29:23.876783+03:30	2025-08-18 17:30:46.595781+03:30	24	34	4	25	5000.00	
289	f	delivered	unpaid		2025-08-18 16:16:03.573874+03:30	2025-08-18 16:18:32.160506+03:30	51	34	1	44	5000.00	
288	f	delivered	unpaid		2025-08-18 15:47:40.541501+03:30	2025-08-18 16:18:37.884724+03:30	51	34	1	44	5000.00	
308	f	delivered	unpaid		2025-08-19 18:24:35.042793+03:30	2025-08-19 18:55:41.983203+03:30	67	34	4	50	5000.00	
293	f	delivered	unpaid		2025-08-18 20:46:20.951608+03:30	2025-08-18 21:04:33.281561+03:30	25	34	1	33	10000.00	
301	f	delivered	unpaid		2025-08-19 14:51:07.268231+03:30	2025-08-19 15:14:26.433376+03:30	16	34	4	17	5000.00	
294	f	delivered	unpaid		2025-08-19 11:38:38.941586+03:30	2025-08-19 12:22:08.131376+03:30	55	34	1	56	5000.00	
295	f	delivered	unpaid		2025-08-19 11:40:58.112596+03:30	2025-08-19 11:51:10.870825+03:30	27	34	1	35	5000.00	
298	f	delivered	unpaid		2025-08-19 12:09:46.05179+03:30	2025-08-19 12:32:36.220846+03:30	16	34	4	17	15000.00	
299	f	delivered	unpaid		2025-08-19 12:25:07.266383+03:30	2025-08-19 12:41:52.625577+03:30	38	34	1	40	5000.00	
300	f	delivered	unpaid		2025-08-19 12:49:00.680124+03:30	2025-08-19 13:05:13.146063+03:30	36	34	1	39	15000.00	
303	f	delivered	unpaid		2025-08-19 15:17:22.313021+03:30	2025-08-19 15:24:53.141658+03:30	22	34	1	29	5000.00	
302	f	delivered	unpaid		2025-08-19 15:11:46.93132+03:30	2025-08-19 15:24:58.955526+03:30	22	34	1	29	5000.00	
306	f	delivered	unpaid		2025-08-19 16:29:41.381414+03:30	2025-08-19 16:32:32.909991+03:30	24	34	1	25	10000.00	
304	f	delivered	unpaid		2025-08-19 16:25:03.190875+03:30	2025-08-19 16:33:53.978228+03:30	91	34	1	31	5000.00	
307	f	pending	unpaid		2025-08-19 17:01:09.948989+03:30	2025-08-19 17:01:09.953261+03:30	25	\N	1	33	15000.00	
309	f	delivered	unpaid		2025-08-20 12:16:48.94124+03:30	2025-08-20 12:18:32.297324+03:30	51	34	1	44	10000.00	
310	f	delivered	unpaid		2025-08-20 13:53:16.001831+03:30	2025-08-20 14:05:55.6439+03:30	25	34	1	33	40000.00	
311	f	delivered	unpaid		2025-08-20 14:20:00.379623+03:30	2025-08-20 14:29:47.778395+03:30	16	34	1	17	5000.00	
313	f	delivered	unpaid		2025-08-20 14:22:01.279112+03:30	2025-08-20 14:39:11.780612+03:30	25	34	4	33	10000.00	
312	f	delivered	unpaid		2025-08-20 14:20:20.479406+03:30	2025-08-20 14:39:40.203005+03:30	16	34	4	17	5000.00	
325	f	delivered	unpaid		2025-08-21 13:37:13.823178+03:30	2025-08-21 13:49:46.259157+03:30	16	34	4	17	5000.00	
342	f	pending	unpaid		2025-08-23 16:00:16.191392+03:30	2025-08-23 16:00:16.19573+03:30	92	\N	1	65	10000.00	
341	f	collected	unpaid		2025-08-23 15:43:15.947025+03:30	2025-08-23 16:00:25.899028+03:30	82	34	1	64	10000.00	
327	f	delivered	unpaid		2025-08-21 14:07:13.832517+03:30	2025-08-22 20:00:55.779241+03:30	25	2	4	33	5000.00	
326	f	delivered	unpaid		2025-08-21 13:45:40.166391+03:30	2025-08-22 20:01:02.033641+03:30	25	34	1	33	5000.00	
343	f	pending	unpaid	تست	2025-08-23 16:29:40.742885+03:30	2025-08-23 16:29:40.747509+03:30	1	\N	3	1	15000.00	
352	f	delivered	unpaid		2025-08-25 12:27:40.762951+03:30	2025-08-25 12:42:58.343858+03:30	27	34	4	35	5000.00	
329	f	transferred_to_pakro	unpaid		2025-08-23 11:21:53.641476+03:30	2025-08-23 12:10:50.034304+03:30	38	2	1	40	5000.00	
331	f	pending	unpaid		2025-08-23 12:11:57.514752+03:30	2025-08-23 12:11:57.518883+03:30	2	\N	2	2	10000.00	
332	f	pending	unpaid		2025-08-23 12:13:07.209128+03:30	2025-08-23 12:13:07.213437+03:30	2	\N	2	2	10000.00	
330	f	delivered	unpaid		2025-08-23 12:03:50.337424+03:30	2025-08-23 12:46:16.741126+03:30	55	34	1	56	5000.00	
334	f	delivered	unpaid		2025-08-23 12:28:41.933637+03:30	2025-08-23 12:57:39.976874+03:30	74	34	1	45	5000.00	
333	f	delivered	unpaid		2025-08-23 12:26:26.746568+03:30	2025-08-23 12:57:52.051178+03:30	74	34	1	45	5000.00	
335	f	pending	unpaid		2025-08-23 14:22:06.517973+03:30	2025-08-23 14:22:06.52317+03:30	66	\N	1	57	5000.00	
337	f	delivered	unpaid		2025-08-23 14:24:54.973227+03:30	2025-08-23 14:39:19.963205+03:30	16	34	4	17	5000.00	
346	f	delivered	unpaid		2025-08-23 20:10:02.471776+03:30	2025-08-23 20:11:05.901472+03:30	1	2	3	1	15000.00	
345	f	delivered	unpaid		2025-08-23 17:09:22.29399+03:30	2025-08-23 20:11:09.961381+03:30	24	2	1	25	5000.00	
336	f	delivered	unpaid		2025-08-23 14:24:36.477509+03:30	2025-08-23 14:39:36.722288+03:30	16	34	1	17	15000.00	
339	f	collected	unpaid		2025-08-23 14:48:50.572322+03:30	2025-08-23 14:56:49.539323+03:30	76	34	1	61	10000.00	
353	f	delivered	unpaid		2025-08-25 13:56:11.039116+03:30	2025-08-25 14:04:29.872586+03:30	27	34	1	35	5000.00	
338	f	delivered	unpaid		2025-08-23 14:39:34.96869+03:30	2025-08-23 15:15:39.34656+03:30	97	34	1	73	5000.00	
340	f	pending	unpaid		2025-08-23 15:18:20.50586+03:30	2025-08-23 15:18:20.510245+03:30	51	\N	4	44	5000.00	
347	f	delivered	unpaid		2025-08-23 20:11:18.955887+03:30	2025-08-23 20:13:48.778001+03:30	5	1	3	2	10000.00	
348	f	pending	unpaid		2025-08-23 20:15:52.421036+03:30	2025-08-23 20:15:52.425381+03:30	1	\N	1	1	10000.00	
370	f	delivered	unpaid		2025-08-26 15:08:35.910236+03:30	2025-08-26 15:27:49.982469+03:30	16	34	1	17	10000.00	
349	f	delivered	unpaid		2025-08-25 10:07:39.515448+03:30	2025-08-25 10:09:06.079601+03:30	1	1	2	1	10000.00	
358	f	delivered	unpaid		2025-08-25 16:02:34.414159+03:30	2025-08-25 16:12:10.338302+03:30	51	34	1	44	5000.00	
350	f	delivered	unpaid		2025-08-25 10:12:27.060405+03:30	2025-08-25 10:12:47.569124+03:30	96	34	2	34	10000.00	
344	f	transferred_to_pakro	unpaid		2025-08-23 17:07:52.950993+03:30	2025-08-25 12:21:13.41307+03:30	24	2	4	25	35000.00	
351	f	delivered	unpaid		2025-08-25 12:22:29.599109+03:30	2025-08-25 12:22:46.777545+03:30	2	2	4	2	10000.00	
356	f	delivered	unpaid		2025-08-25 14:37:34.525327+03:30	2025-08-25 14:55:16.876839+03:30	16	34	1	17	20000.00	
364	f	delivered	unpaid		2025-08-25 17:26:06.815986+03:30	2025-08-25 18:02:21.032938+03:30	55	34	1	56	5000.00	
355	f	delivered	unpaid		2025-08-25 14:37:17.349063+03:30	2025-08-25 15:23:09.873858+03:30	16	34	4	17	25000.00	
359	f	delivered	unpaid		2025-08-25 16:07:12.130484+03:30	2025-08-25 16:19:49.48343+03:30	18	34	1	19	10000.00	
354	f	delivered	unpaid	دالان دوم سجاد پلاک ۱۶۲ خدادادی	2025-08-25 14:09:36.584247+03:30	2025-08-25 15:32:07.357882+03:30	17	34	1	18	5000.00	
357	f	delivered	unpaid		2025-08-25 15:51:42.526111+03:30	2025-08-25 15:57:03.667952+03:30	74	34	4	45	10000.00	
368	f	delivered	unpaid		2025-08-26 14:01:43.684366+03:30	2025-08-26 14:28:08.792914+03:30	98	34	1	74	70000.00	
360	f	delivered	unpaid		2025-08-25 16:08:24.587494+03:30	2025-08-25 16:39:07.486864+03:30	16	34	1	17	5000.00	
361	f	delivered	unpaid		2025-08-25 16:34:54.438615+03:30	2025-08-25 16:56:26.628462+03:30	22	34	1	29	5000.00	
365	f	delivered	unpaid		2025-08-25 18:06:21.858019+03:30	2025-08-25 18:11:10.957278+03:30	24	34	1	25	5000.00	
362	f	delivered	unpaid		2025-08-25 16:51:18.08879+03:30	2025-08-25 17:06:06.361807+03:30	25	34	1	33	25000.00	
371	f	delivered	unpaid		2025-08-26 15:08:48.535113+03:30	2025-08-26 15:35:09.555892+03:30	16	34	4	17	10000.00	
363	f	delivered	unpaid		2025-08-25 17:16:04.458674+03:30	2025-08-25 17:17:23.568332+03:30	25	34	4	33	10000.00	
366	f	delivered	unpaid		2025-08-25 18:11:32.929511+03:30	2025-08-25 18:30:54.860574+03:30	24	34	4	25	35000.00	
369	f	delivered	unpaid		2025-08-26 14:48:31.090269+03:30	2025-08-26 15:36:48.121975+03:30	16	34	4	17	5000.00	
367	f	delivered	unpaid		2025-08-26 13:00:32.322701+03:30	2025-08-26 13:42:09.856119+03:30	22	34	1	29	5000.00	
373	f	delivered	unpaid		2025-08-26 16:01:13.311895+03:30	2025-08-26 16:24:55.953327+03:30	18	34	4	19	5000.00	
374	f	delivered	unpaid		2025-08-26 16:12:18.851779+03:30	2025-08-26 16:16:02.618147+03:30	92	34	1	65	10000.00	
372	f	delivered	unpaid		2025-08-26 15:39:49.323823+03:30	2025-08-26 16:04:38.892354+03:30	22	34	1	29	10000.00	
375	f	delivered	unpaid		2025-08-26 16:19:21.672636+03:30	2025-08-26 16:24:26.413576+03:30	51	34	4	44	5000.00	
377	f	delivered	unpaid		2025-08-26 17:29:06.704984+03:30	2025-08-26 17:35:44.11998+03:30	25	34	4	33	10000.00	
376	f	delivered	unpaid		2025-08-26 16:34:08.215142+03:30	2025-08-26 17:09:21.567443+03:30	22	34	1	29	5000.00	
379	f	delivered	unpaid		2025-08-26 18:20:18.086115+03:30	2025-08-26 18:27:50.398506+03:30	24	34	1	25	25000.00	
378	f	delivered	unpaid		2025-08-26 18:19:48.437263+03:30	2025-08-26 18:28:09.133884+03:30	24	34	4	25	20000.00	
380	f	delivered	unpaid	پلاک ۱۸۵	2025-08-27 14:04:15.287697+03:30	2025-08-27 14:26:12.770802+03:30	75	34	1	61	5000.00	
381	f	delivered	unpaid	پلاک ۱۸۵	2025-08-27 14:04:31.18795+03:30	2025-08-27 14:26:08.927671+03:30	75	34	1	61	5000.00	
384	f	delivered	unpaid		2025-08-27 15:40:21.552015+03:30	2025-08-27 16:01:23.395316+03:30	16	34	4	17	10000.00	
383	f	delivered	unpaid		2025-08-27 15:08:23.358498+03:30	2025-08-27 15:51:31.26706+03:30	101	34	1	70	5000.00	
382	f	delivered	unpaid	پلاک ۱۸۵	2025-08-27 15:06:10.566832+03:30	2025-08-27 16:15:19.894895+03:30	75	34	1	61	5000.00	
385	f	delivered	unpaid		2025-08-27 15:47:13.53403+03:30	2025-08-27 16:00:57.849191+03:30	51	34	4	44	5000.00	
386	f	delivered	unpaid		2025-08-27 16:00:11.602841+03:30	2025-08-27 16:14:50.015325+03:30	18	34	1	19	5000.00	
388	f	delivered	unpaid		2025-08-27 16:41:04.36735+03:30	2025-08-27 16:51:45.54345+03:30	25	34	1	33	5000.00	
387	f	delivered	unpaid		2025-08-27 16:40:46.643855+03:30	2025-08-27 17:02:50.493759+03:30	25	34	4	33	20000.00	
328	f	transferred_to_pakro	unpaid		2025-08-23 09:26:56.123388+03:30	2025-09-02 11:20:15.005609+03:30	96	2	2	34	10000.00	
452	f	delivered	unpaid		2025-09-06 15:02:46.883845+03:30	2025-09-06 15:43:06.932885+03:30	104	34	1	77	15000.00	
401	f	delivered	unpaid		2025-08-30 14:46:54.491183+03:30	2025-08-30 15:16:40.291221+03:30	20	34	4	22	15000.00	
390	f	delivered	unpaid		2025-08-27 18:27:10.937749+03:30	2025-08-27 18:31:33.69655+03:30	24	34	4	25	20000.00	
389	f	delivered	unpaid		2025-08-27 18:26:42.190581+03:30	2025-08-28 11:08:36.883416+03:30	24	34	1	25	20000.00	
392	f	delivered	unpaid		2025-08-28 11:26:39.3194+03:30	2025-08-28 11:38:40.292173+03:30	97	34	1	73	5000.00	
391	f	delivered	unpaid		2025-08-28 11:19:16.573797+03:30	2025-08-28 11:39:05.862607+03:30	102	34	1	18	5000.00	
410	f	delivered	unpaid		2025-08-31 14:42:02.060323+03:30	2025-08-31 15:11:26.792565+03:30	16	34	1	17	15000.00	
409	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-08-31 14:01:55.629518+03:30	2025-08-31 15:12:03.796671+03:30	30	34	1	36	5000.00	
411	f	delivered	unpaid		2025-08-31 14:45:25.305766+03:30	2025-08-31 15:23:16.37764+03:30	16	34	4	17	5000.00	
395	f	delivered	unpaid		2025-08-28 13:00:57.589666+03:30	2025-08-28 13:14:01.98666+03:30	16	34	4	17	5000.00	
402	f	delivered	unpaid		2025-08-30 15:20:57.049622+03:30	2025-08-30 15:48:33.334257+03:30	16	34	1	17	10000.00	
394	f	delivered	unpaid		2025-08-28 12:55:05.755562+03:30	2025-08-28 13:23:20.17921+03:30	89	34	1	72	5000.00	
393	f	delivered	unpaid		2025-08-28 12:51:18.131597+03:30	2025-08-28 13:23:43.180772+03:30	38	34	1	40	10000.00	
404	f	delivered	unpaid		2025-08-30 15:29:06.993305+03:30	2025-08-30 15:57:50.831748+03:30	103	34	4	31	5000.00	
403	f	delivered	unpaid		2025-08-30 15:21:08.543311+03:30	2025-08-30 15:58:20.892667+03:30	16	34	4	17	5000.00	
397	f	delivered	unpaid		2025-08-28 13:37:47.7848+03:30	2025-08-28 13:38:02.429517+03:30	25	34	4	33	10000.00	
398	f	delivered	unpaid		2025-08-28 14:01:49.233715+03:30	2025-08-28 14:10:44.150479+03:30	27	34	4	35	5000.00	
396	f	delivered	unpaid		2025-08-28 13:37:37.90177+03:30	2025-08-30 10:51:53.495116+03:30	25	34	1	33	5000.00	
405	f	delivered	unpaid		2025-08-30 18:02:29.118477+03:30	2025-08-30 18:04:05.240659+03:30	25	34	1	33	30000.00	
399	f	delivered	unpaid		2025-08-30 11:58:34.553148+03:30	2025-08-30 12:22:34.826754+03:30	17	34	1	18	20000.00	
412	f	delivered	unpaid		2025-08-31 15:08:42.156162+03:30	2025-08-31 15:29:48.969388+03:30	17	34	1	18	5000.00	
400	f	delivered	unpaid		2025-08-30 12:29:05.105766+03:30	2025-08-30 12:39:13.127392+03:30	82	34	1	64	5000.00	
406	f	delivered	unpaid		2025-08-30 18:09:04.704898+03:30	2025-08-30 18:10:12.847788+03:30	24	34	4	25	20000.00	
413	f	delivered	unpaid		2025-08-31 15:29:26.288438+03:30	2025-08-31 15:43:43.432761+03:30	20	34	1	22	10000.00	
407	f	delivered	unpaid		2025-08-31 12:50:40.709841+03:30	2025-08-31 13:00:29.961938+03:30	40	34	4	41	5000.00	
408	f	delivered	unpaid		2025-08-31 13:12:53.934706+03:30	2025-08-31 13:21:28.629808+03:30	36	34	4	39	5000.00	
414	f	delivered	unpaid		2025-08-31 16:24:19.59173+03:30	2025-08-31 16:36:39.244273+03:30	25	34	1	33	45000.00	
425	f	delivered	unpaid		2025-09-02 16:22:18.551131+03:30	2025-09-02 16:30:39.667082+03:30	25	34	1	33	5000.00	
420	f	delivered	unpaid		2025-09-02 14:45:05.116853+03:30	2025-09-02 15:02:49.55632+03:30	27	34	4	35	10000.00	
419	f	delivered	unpaid		2025-09-02 14:44:59.597553+03:30	2025-09-02 15:03:13.112858+03:30	74	34	4	45	5000.00	
416	f	delivered	unpaid		2025-08-31 17:00:53.896394+03:30	2025-08-31 17:20:04.934258+03:30	84	34	4	66	70000.00	
415	f	delivered	unpaid		2025-08-31 16:43:03.415731+03:30	2025-08-31 17:20:08.578812+03:30	27	34	4	35	5000.00	
430	f	delivered	unpaid		2025-09-03 11:40:28.130969+03:30	2025-09-03 11:46:15.501794+03:30	27	34	1	35	5000.00	
421	f	delivered	unpaid		2025-09-02 14:58:09.878805+03:30	2025-09-02 15:11:07.368051+03:30	51	34	4	44	5000.00	
417	f	delivered	unpaid		2025-08-31 18:38:27.246123+03:30	2025-08-31 18:38:45.003548+03:30	24	34	1	25	10000.00	
418	f	delivered	unpaid		2025-08-31 18:38:40.640917+03:30	2025-08-31 18:39:04.674068+03:30	24	34	4	25	20000.00	
429	f	delivered	unpaid		2025-09-03 10:54:05.50942+03:30	2025-09-03 11:46:30.5486+03:30	27	34	1	35	5000.00	
426	f	delivered	unpaid		2025-09-02 16:41:04.98453+03:30	2025-09-02 17:08:35.891296+03:30	22	34	1	29	10000.00	
423	f	delivered	unpaid		2025-09-02 15:32:57.647457+03:30	2025-09-02 15:45:52.836008+03:30	16	34	1	17	5000.00	
424	f	delivered	unpaid		2025-09-02 15:33:11.5269+03:30	2025-09-02 15:53:43.341902+03:30	16	34	4	17	10000.00	
422	f	delivered	unpaid		2025-09-02 15:16:13.761474+03:30	2025-09-02 16:05:53.358376+03:30	67	34	4	50	10000.00	
436	f	delivered	unpaid		2025-09-03 16:07:49.333283+03:30	2025-09-03 16:19:04.322618+03:30	16	34	4	17	5000.00	
428	f	delivered	unpaid		2025-09-02 17:36:42.482637+03:30	2025-09-02 17:37:07.698122+03:30	24	34	4	25	25000.00	
434	f	delivered	unpaid		2025-09-03 15:33:34.214184+03:30	2025-09-03 15:44:33.311021+03:30	51	34	4	44	5000.00	
433	f	delivered	unpaid		2025-09-03 14:57:37.864044+03:30	2025-09-03 15:45:02.663715+03:30	67	34	4	50	5000.00	
427	f	delivered	unpaid		2025-09-02 17:36:05.356358+03:30	2025-09-03 15:46:07.053978+03:30	24	34	1	25	35000.00	
431	f	delivered	unpaid		2025-09-03 13:41:43.994279+03:30	2025-09-03 15:33:05.609635+03:30	74	34	4	45	10000.00	
435	f	delivered	unpaid		2025-09-03 15:47:27.111918+03:30	2025-09-03 15:50:03.638118+03:30	25	34	4	33	10000.00	
432	f	delivered	unpaid		2025-09-03 14:40:09.922644+03:30	2025-09-03 16:14:22.799186+03:30	89	34	1	72	5000.00	
443	f	delivered	unpaid		2025-09-04 12:51:31.149569+03:30	2025-09-04 13:10:17.337318+03:30	25	34	1	33	20000.00	
437	f	delivered	unpaid		2025-09-03 16:35:09.864226+03:30	2025-09-03 16:55:05.268162+03:30	22	34	1	29	5000.00	
439	f	delivered	unpaid		2025-09-03 17:50:34.981292+03:30	2025-09-03 17:50:44.965607+03:30	24	34	1	25	5000.00	
438	f	transferred_to_pakro	unpaid		2025-09-03 17:49:48.342489+03:30	2025-09-03 17:50:06.406307+03:30	24	34	4	25	40000.00	
440	f	delivered	unpaid		2025-09-04 10:26:52.406054+03:30	2025-09-04 10:44:10.35013+03:30	22	34	1	29	5000.00	
441	f	delivered	unpaid		2025-09-04 12:12:33.048349+03:30	2025-09-04 12:20:36.808863+03:30	38	34	1	40	5000.00	
442	f	delivered	unpaid		2025-09-04 12:43:52.730777+03:30	2025-09-04 13:01:35.69308+03:30	51	34	1	44	5000.00	
444	f	delivered	unpaid		2025-09-04 13:04:34.56014+03:30	2025-09-04 13:34:48.83373+03:30	16	34	1	17	5000.00	
445	f	delivered	unpaid		2025-09-04 13:40:41.346362+03:30	2025-09-04 13:47:54.78182+03:30	24	34	4	25	30000.00	
446	f	delivered	unpaid		2025-09-04 13:41:09.428863+03:30	2025-09-04 13:41:18.880587+03:30	24	34	1	25	5000.00	
447	f	delivered	unpaid		2025-09-04 13:50:07.292973+03:30	2025-09-04 13:50:18.931985+03:30	25	34	4	33	5000.00	
448	f	delivered	unpaid		2025-09-04 14:03:31.36026+03:30	2025-09-04 14:39:42.895516+03:30	89	34	1	72	10000.00	
450	f	delivered	unpaid		2025-09-06 11:08:18.134083+03:30	2025-09-06 11:43:39.102467+03:30	16	34	4	17	5000.00	
449	f	delivered	unpaid		2025-09-06 11:08:03.766837+03:30	2025-09-06 11:35:12.157156+03:30	16	34	1	17	10000.00	
451	f	delivered	unpaid		2025-09-06 14:06:48.744752+03:30	2025-09-06 14:56:40.774086+03:30	27	34	4	35	5000.00	
591	f	delivered	unpaid		2025-09-20 17:08:10.045884+03:30	2025-09-20 17:14:43.598009+03:30	25	34	1	33	5000.00	
464	f	delivered	unpaid		2025-09-07 15:32:18.582823+03:30	2025-09-07 16:02:57.531351+03:30	25	34	4	33	25000.00	
455	f	delivered	unpaid		2025-09-06 15:30:47.310446+03:30	2025-09-06 15:42:55.812903+03:30	105	34	1	77	5000.00	
456	f	delivered	unpaid		2025-09-06 15:33:35.269639+03:30	2025-09-06 15:51:25.933302+03:30	27	34	4	35	5000.00	
453	f	delivered	unpaid		2025-09-06 15:15:15.895507+03:30	2025-09-06 15:56:09.913259+03:30	67	34	4	50	5000.00	
477	f	delivered	unpaid		2025-09-08 13:01:23.121385+03:30	2025-09-08 13:58:42.900431+03:30	20	34	1	22	5000.00	
466	f	delivered	unpaid		2025-09-07 15:37:44.192938+03:30	2025-09-07 16:16:01.736533+03:30	18	34	1	19	5000.00	
458	f	delivered	unpaid		2025-09-06 15:44:55.233642+03:30	2025-09-06 16:08:24.02081+03:30	51	34	1	44	5000.00	
454	f	delivered	unpaid		2025-09-06 15:27:47.195891+03:30	2025-09-06 16:09:05.094968+03:30	38	34	1	40	5000.00	
457	f	delivered	unpaid		2025-09-06 15:41:48.321369+03:30	2025-09-06 16:22:42.059674+03:30	22	34	1	29	20000.00	
476	f	delivered	unpaid		2025-09-08 12:08:12.24769+03:30	2025-09-08 13:59:02.290821+03:30	17	34	1	18	5000.00	
467	f	delivered	unpaid	پلاک ۱۸۵	2025-09-07 15:48:54.562488+03:30	2025-09-07 16:16:14.98144+03:30	75	34	1	61	10000.00	
459	f	delivered	unpaid		2025-09-06 16:30:52.140369+03:30	2025-09-06 16:34:23.233423+03:30	97	34	4	73	5000.00	
465	f	delivered	unpaid		2025-09-07 15:33:37.460587+03:30	2025-09-07 16:17:31.058751+03:30	25	34	1	33	5000.00	
460	f	delivered	unpaid		2025-09-06 16:47:12.048565+03:30	2025-09-06 17:15:13.668183+03:30	16	34	1	17	5000.00	
461	f	delivered	unpaid		2025-09-06 17:35:46.30363+03:30	2025-09-06 17:36:22.56476+03:30	24	34	4	25	50000.00	
492	f	delivered	unpaid		2025-09-09 13:14:23.550854+03:30	2025-09-09 13:52:03.368775+03:30	22	34	1	29	5000.00	
469	f	delivered	unpaid		2025-09-07 15:59:13.183518+03:30	2025-09-07 16:40:44.499527+03:30	27	34	4	35	5000.00	
462	f	delivered	unpaid		2025-09-06 17:37:20.49685+03:30	2025-09-06 17:38:16.132871+03:30	24	34	1	25	25000.00	
470	f	delivered	unpaid		2025-09-07 16:29:17.898886+03:30	2025-09-07 16:47:17.204589+03:30	92	34	1	65	10000.00	
463	f	delivered	unpaid		2025-09-07 14:03:57.331709+03:30	2025-09-07 15:12:30.816726+03:30	20	34	1	22	5000.00	
471	f	delivered	unpaid		2025-09-07 16:57:14.324706+03:30	2025-09-07 17:05:18.355051+03:30	84	34	1	66	70000.00	
468	f	delivered	unpaid		2025-09-07 15:55:18.743359+03:30	2025-09-07 16:02:23.522587+03:30	25	34	4	33	10000.00	
472	f	collected	unpaid		2025-09-07 17:21:56.476045+03:30	2025-09-07 17:26:27.029459+03:30	107	34	4	31	5000.00	
479	f	delivered	unpaid		2025-09-08 15:21:54.745452+03:30	2025-09-08 15:30:51.333961+03:30	16	34	1	17	10000.00	
473	f	delivered	unpaid		2025-09-07 17:35:08.279188+03:30	2025-09-07 17:46:39.184718+03:30	25	34	1	33	5000.00	
478	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-09-08 14:41:14.886316+03:30	2025-09-08 15:30:55.503765+03:30	28	34	1	36	10000.00	
475	f	delivered	unpaid		2025-09-07 18:02:38.878381+03:30	2025-09-07 18:02:52.127329+03:30	24	34	1	25	25000.00	
474	f	delivered	unpaid		2025-09-07 18:02:03.052408+03:30	2025-09-07 18:02:59.342766+03:30	24	34	4	25	40000.00	
484	f	delivered	unpaid		2025-09-08 16:30:38.499169+03:30	2025-09-08 16:46:10.415363+03:30	25	34	1	33	15000.00	
480	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-09-08 15:43:21.305408+03:30	2025-09-08 16:04:37.275436+03:30	28	34	1	36	5000.00	
483	f	delivered	unpaid		2025-09-08 16:30:28.027126+03:30	2025-09-08 16:46:32.805838+03:30	25	34	4	33	20000.00	
481	f	delivered	unpaid		2025-09-08 15:56:24.285896+03:30	2025-09-08 16:15:55.585422+03:30	108	34	4	31	5000.00	
489	f	delivered	unpaid	انتهای نقاره خانه دوم  انبار طفله	2025-09-08 17:53:47.397844+03:30	2025-09-08 17:59:31.037478+03:30	111	34	4	50	20000.00	
482	f	delivered	unpaid		2025-09-08 16:08:42.143514+03:30	2025-09-08 16:46:47.725719+03:30	51	34	1	44	10000.00	
485	f	delivered	unpaid		2025-09-08 16:36:07.459589+03:30	2025-09-08 17:09:04.943895+03:30	16	34	1	17	5000.00	
486	f	delivered	unpaid		2025-09-08 16:40:25.024103+03:30	2025-09-08 17:15:47.751371+03:30	110	34	4	78	10000.00	
490	f	delivered	unpaid		2025-09-09 10:43:31.766871+03:30	2025-09-09 11:03:11.521901+03:30	74	34	4	45	5000.00	
487	f	delivered	unpaid		2025-09-08 17:38:20.543319+03:30	2025-09-08 17:38:45.447472+03:30	24	34	4	25	10000.00	
488	f	delivered	unpaid		2025-09-08 17:39:00.873171+03:30	2025-09-08 17:39:08.517561+03:30	24	34	1	25	10000.00	
493	f	delivered	unpaid		2025-09-09 13:37:59.957668+03:30	2025-09-09 14:12:31.228543+03:30	27	34	4	35	5000.00	
491	f	delivered	unpaid		2025-09-09 11:49:50.089159+03:30	2025-09-09 11:57:23.589805+03:30	22	34	1	29	5000.00	
494	f	delivered	unpaid		2025-09-09 14:01:36.417704+03:30	2025-09-09 14:22:04.507571+03:30	36	34	1	39	5000.00	
497	f	delivered	unpaid		2025-09-09 15:56:16.178198+03:30	2025-09-09 15:57:58.266678+03:30	25	34	4	33	5000.00	
495	f	delivered	unpaid		2025-09-09 15:30:51.570499+03:30	2025-09-09 15:42:27.931964+03:30	18	34	1	19	10000.00	
496	f	delivered	unpaid		2025-09-09 15:35:45.753718+03:30	2025-09-09 15:53:56.341426+03:30	112	34	4	31	5000.00	
498	f	delivered	unpaid		2025-09-09 16:10:35.357257+03:30	2025-09-09 16:20:35.338723+03:30	17	34	1	18	5000.00	
502	f	collected	unpaid		2025-09-09 17:06:30.734592+03:30	2025-09-09 17:12:04.242171+03:30	43	34	4	20	5000.00	
500	f	delivered	unpaid		2025-09-09 16:55:32.125375+03:30	2025-09-09 17:00:37.098485+03:30	82	34	4	64	10000.00	
499	f	delivered	unpaid		2025-09-09 16:33:26.951069+03:30	2025-09-09 17:01:01.663303+03:30	27	34	4	35	5000.00	
505	f	delivered	unpaid		2025-09-09 17:50:57.654665+03:30	2025-09-09 17:51:18.421745+03:30	24	34	1	25	15000.00	
501	f	delivered	unpaid		2025-09-09 16:58:17.267703+03:30	2025-09-09 17:17:35.940366+03:30	113	34	4	50	10000.00	
504	f	delivered	unpaid		2025-09-09 17:50:22.771351+03:30	2025-09-09 17:50:51.172251+03:30	24	34	4	25	20000.00	
503	f	delivered	unpaid		2025-09-09 17:08:08.68655+03:30	2025-09-09 17:46:13.536233+03:30	16	34	1	17	5000.00	
507	f	delivered	unpaid		2025-09-11 12:36:54.989788+03:30	2025-09-11 12:45:14.356592+03:30	51	34	1	44	10000.00	
506	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-09-11 11:56:53.832204+03:30	2025-09-11 13:19:02.995854+03:30	28	34	1	36	5000.00	
510	f	delivered	unpaid		2025-09-11 13:27:41.217181+03:30	2025-09-11 13:47:27.630704+03:30	16	34	4	17	5000.00	
508	f	delivered	unpaid		2025-09-11 13:09:46.402502+03:30	2025-09-11 13:38:16.107006+03:30	55	34	1	56	10000.00	
509	f	delivered	unpaid		2025-09-11 13:21:44.685432+03:30	2025-09-11 14:04:31.436473+03:30	25	34	1	33	20000.00	
511	f	delivered	unpaid		2025-09-11 13:34:54.474466+03:30	2025-09-11 14:21:30.146361+03:30	67	34	4	50	20000.00	
512	f	delivered	unpaid		2025-09-11 14:36:52.116262+03:30	2025-09-11 14:37:20.752566+03:30	24	34	4	25	25000.00	
513	f	delivered	unpaid		2025-09-13 11:47:10.344703+03:30	2025-09-13 11:59:30.436508+03:30	36	34	1	39	5000.00	
514	f	delivered	unpaid		2025-09-13 12:33:35.395295+03:30	2025-09-13 13:01:11.010286+03:30	89	34	1	72	5000.00	
515	f	delivered	unpaid		2025-09-13 12:39:32.116651+03:30	2025-09-13 13:10:06.891336+03:30	36	34	1	39	5000.00	
590	f	delivered	unpaid		2025-09-20 16:44:28.449414+03:30	2025-09-20 16:53:08.906221+03:30	25	34	1	33	5000.00	
516	f	delivered	unpaid		2025-09-13 13:38:29.618538+03:30	2025-09-13 13:57:23.714056+03:30	27	34	4	35	5000.00	
543	f	delivered	unpaid		2025-09-15 16:23:43.008266+03:30	2025-09-15 16:39:59.483135+03:30	22	34	1	29	5000.00	
517	f	delivered	unpaid		2025-09-13 13:58:13.788438+03:30	2025-09-13 14:10:10.469602+03:30	38	34	1	40	5000.00	
518	f	delivered	unpaid		2025-09-13 15:11:01.757673+03:30	2025-09-13 15:39:09.959449+03:30	20	34	1	22	5000.00	
528	f	delivered	unpaid		2025-09-14 15:26:08.445829+03:30	2025-09-14 15:46:54.479363+03:30	25	34	1	33	20000.00	
521	f	delivered	unpaid	پلاک ۱۸۵	2025-09-13 15:49:06.157399+03:30	2025-09-13 15:56:16.564356+03:30	75	34	1	61	5000.00	
537	f	delivered	unpaid		2025-09-15 13:26:54.26262+03:30	2025-09-15 13:39:02.799473+03:30	38	34	1	40	5000.00	
519	f	delivered	unpaid		2025-09-13 15:47:16.399448+03:30	2025-09-13 16:22:55.828487+03:30	16	34	1	17	5000.00	
520	f	delivered	unpaid		2025-09-13 15:47:34.483308+03:30	2025-09-13 16:33:11.290954+03:30	16	34	4	17	5000.00	
538	f	delivered	unpaid		2025-09-15 13:30:46.678617+03:30	2025-09-15 13:53:22.474057+03:30	114	34	4	31	5000.00	
545	f	delivered	unpaid		2025-09-15 16:34:31.817453+03:30	2025-09-15 16:48:50.546631+03:30	20	34	1	22	5000.00	
524	f	delivered	unpaid		2025-09-13 16:41:20.319275+03:30	2025-09-13 16:53:50.841726+03:30	25	34	1	33	40000.00	
522	f	delivered	unpaid		2025-09-13 16:28:17.217627+03:30	2025-09-13 16:54:33.512414+03:30	18	34	1	19	5000.00	
523	f	delivered	unpaid		2025-09-13 16:40:44.509962+03:30	2025-09-13 17:07:13.281212+03:30	27	34	4	35	15000.00	
539	f	delivered	unpaid		2025-09-15 13:32:10.258195+03:30	2025-09-15 14:12:19.252347+03:30	20	34	1	22	10000.00	
525	f	delivered	unpaid		2025-09-13 18:10:36.553153+03:30	2025-09-13 18:13:19.941025+03:30	24	34	1	25	15000.00	
529	f	delivered	unpaid		2025-09-14 15:39:59.809629+03:30	2025-09-14 16:18:42.40551+03:30	16	34	1	17	10000.00	
526	f	delivered	unpaid		2025-09-13 18:20:22.878981+03:30	2025-09-13 18:29:10.49718+03:30	24	34	4	25	30000.00	
531	f	delivered	unpaid		2025-09-14 15:51:42.72835+03:30	2025-09-14 16:27:46.159693+03:30	51	34	4	44	10000.00	
527	f	delivered	unpaid		2025-09-14 12:25:48.729261+03:30	2025-09-14 13:06:12.854049+03:30	38	34	1	40	10000.00	
532	f	delivered	unpaid		2025-09-14 16:06:59.75645+03:30	2025-09-14 16:34:30.944161+03:30	82	34	1	64	5000.00	
530	f	delivered	unpaid		2025-09-14 15:40:10.092774+03:30	2025-09-14 16:35:09.69178+03:30	16	34	4	17	5000.00	
533	f	delivered	unpaid		2025-09-14 16:12:41.905896+03:30	2025-09-14 16:40:39.252678+03:30	17	34	1	18	10000.00	
551	f	delivered	unpaid		2025-09-16 10:17:17.975684+03:30	2025-09-16 11:04:30.439967+03:30	97	34	1	73	5000.00	
534	f	delivered	unpaid		2025-09-14 16:40:07.50467+03:30	2025-09-14 17:07:25.542859+03:30	22	34	1	29	15000.00	
535	f	delivered	unpaid		2025-09-15 11:42:05.405371+03:30	2025-09-15 11:49:48.678753+03:30	36	34	1	39	5000.00	
540	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴	2025-09-15 14:19:40.642811+03:30	2025-09-15 15:08:23.894805+03:30	28	34	1	36	5000.00	
536	f	delivered	unpaid		2025-09-15 12:08:24.454959+03:30	2025-09-15 12:10:00.488184+03:30	20	34	4	22	10000.00	
541	f	delivered	unpaid		2025-09-15 14:44:33.880757+03:30	2025-09-15 15:15:58.624356+03:30	18	34	1	19	5000.00	
546	f	delivered	unpaid		2025-09-15 17:39:15.197016+03:30	2025-09-15 17:45:24.300107+03:30	25	34	4	33	5000.00	
556	f	delivered	unpaid		2025-09-16 13:22:49.988299+03:30	2025-09-16 14:09:40.049509+03:30	22	34	1	29	5000.00	
547	f	delivered	unpaid		2025-09-15 18:06:56.774086+03:30	2025-09-15 18:07:15.159199+03:30	24	34	4	25	40000.00	
544	f	delivered	unpaid		2025-09-15 16:27:19.780823+03:30	2025-09-15 16:35:53.44778+03:30	38	34	4	40	5000.00	
542	f	delivered	unpaid		2025-09-15 16:00:06.688406+03:30	2025-09-15 16:36:26.98024+03:30	82	34	4	64	5000.00	
548	f	delivered	unpaid		2025-09-15 18:07:31.84784+03:30	2025-09-15 18:07:44.517547+03:30	24	34	1	25	10000.00	
549	f	delivered	unpaid		2025-09-15 18:08:20.258863+03:30	2025-09-15 18:08:33.333866+03:30	24	34	4	25	30000.00	
550	f	delivered	unpaid		2025-09-15 18:08:40.30842+03:30	2025-09-15 18:08:50.450502+03:30	24	34	1	25	15000.00	
557	f	delivered	unpaid		2025-09-16 13:35:53.02219+03:30	2025-09-16 14:50:15.325965+03:30	119	34	1	46	5000.00	
553	f	delivered	unpaid		2025-09-16 11:26:40.484312+03:30	2025-09-16 14:50:43.482057+03:30	55	34	1	56	10000.00	
552	f	delivered	unpaid		2025-09-16 11:20:44.663602+03:30	2025-09-16 14:51:11.470488+03:30	115	34	1	77	5000.00	
555	f	delivered	unpaid		2025-09-16 12:38:14.333056+03:30	2025-09-16 13:57:43.474142+03:30	27	34	4	35	5000.00	
554	f	delivered	unpaid	پلاک ۱۸۵	2025-09-16 12:16:57.142039+03:30	2025-09-16 13:58:22.842476+03:30	75	34	4	61	5000.00	
558	f	delivered	unpaid		2025-09-16 15:34:50.302797+03:30	2025-09-16 16:12:08.172351+03:30	22	34	1	29	5000.00	
559	f	delivered	unpaid		2025-09-16 16:12:09.752606+03:30	2025-09-16 16:12:55.032364+03:30	22	34	1	29	5000.00	
563	f	delivered	unpaid		2025-09-16 18:28:59.436408+03:30	2025-09-16 18:31:53.925375+03:30	24	34	4	25	60000.00	
561	f	delivered	unpaid		2025-09-16 16:30:21.02538+03:30	2025-09-16 16:35:12.942569+03:30	25	34	1	33	15000.00	
562	f	delivered	unpaid		2025-09-16 16:30:34.645118+03:30	2025-09-16 16:45:22.379584+03:30	25	34	4	33	5000.00	
567	f	delivered	unpaid		2025-09-17 13:47:53.849382+03:30	2025-09-17 14:11:44.483763+03:30	16	34	4	17	5000.00	
560	f	delivered	unpaid		2025-09-16 16:29:36.05127+03:30	2025-09-16 17:00:46.982958+03:30	51	34	1	44	5000.00	
564	f	delivered	unpaid		2025-09-17 12:47:54.514712+03:30	2025-09-17 13:14:51.364338+03:30	17	34	1	18	5000.00	
566	f	collected	unpaid		2025-09-17 13:46:58.475626+03:30	2025-09-17 13:53:33.673956+03:30	17	34	1	18	5000.00	
565	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-09-17 13:15:42.39484+03:30	2025-09-17 13:59:19.299914+03:30	28	34	1	36	5000.00	
568	f	collected	unpaid		2025-09-17 14:02:27.06506+03:30	2025-09-17 14:03:25.699953+03:30	17	34	4	18	5000.00	
569	f	delivered	unpaid		2025-09-17 15:02:57.998471+03:30	2025-09-17 15:19:45.344305+03:30	120	34	4	31	5000.00	
571	f	delivered	unpaid		2025-09-17 15:42:21.284442+03:30	2025-09-17 16:07:54.639527+03:30	22	34	1	29	5000.00	
570	f	delivered	unpaid		2025-09-17 15:28:09.078806+03:30	2025-09-17 15:28:27.021773+03:30	25	34	1	33	20000.00	
572	f	delivered	unpaid		2025-09-17 16:14:11.140405+03:30	2025-09-17 16:46:00.448499+03:30	16	34	4	17	5000.00	
573	f	delivered	unpaid		2025-09-17 17:40:27.356977+03:30	2025-09-17 17:45:28.304921+03:30	24	34	1	25	10000.00	
574	f	delivered	unpaid		2025-09-17 17:49:53.411473+03:30	2025-09-17 17:54:30.973783+03:30	24	34	4	25	30000.00	
575	f	delivered	unpaid		2025-09-18 11:09:30.869081+03:30	2025-09-18 11:35:35.274589+03:30	38	34	4	40	5000.00	
576	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-09-18 12:30:39.554343+03:30	2025-09-18 13:22:52.716153+03:30	28	34	1	36	5000.00	
577	f	delivered	unpaid		2025-09-18 12:58:37.809538+03:30	2025-09-18 13:26:54.709398+03:30	20	34	4	22	5000.00	
578	f	delivered	unpaid		2025-09-18 13:15:51.169397+03:30	2025-09-18 13:34:54.099299+03:30	22	34	1	29	10000.00	
586	f	delivered	unpaid	پیش کرایه	2025-09-20 16:10:18.470668+03:30	2025-09-20 16:13:01.946478+03:30	19	34	4	20	5000.00	
579	f	delivered	unpaid		2025-09-18 13:46:17.032975+03:30	2025-09-18 13:59:10.262817+03:30	17	34	1	18	10000.00	
587	f	delivered	unpaid		2025-09-20 16:11:50.994159+03:30	2025-09-20 16:30:49.273089+03:30	40	34	4	41	5000.00	
589	f	delivered	unpaid		2025-09-20 16:42:49.657684+03:30	2025-09-20 16:43:22.41229+03:30	25	34	4	33	5000.00	
588	f	delivered	unpaid		2025-09-20 16:28:49.848397+03:30	2025-09-20 17:14:55.990028+03:30	16	34	1	17	15000.00	
581	f	delivered	unpaid		2025-09-18 14:18:12.603235+03:30	2025-09-18 15:49:15.398557+03:30	67	34	4	50	5000.00	
580	f	delivered	unpaid		2025-09-18 14:17:48.136369+03:30	2025-09-18 15:49:24.955437+03:30	67	34	4	50	10000.00	
582	f	delivered	unpaid		2025-09-20 12:58:00.976962+03:30	2025-09-20 13:34:10.4028+03:30	27	34	4	35	5000.00	
592	f	delivered	unpaid		2025-09-20 17:54:01.906483+03:30	2025-09-20 17:54:28.802539+03:30	24	34	1	25	20000.00	
593	f	delivered	unpaid		2025-09-20 17:54:39.584952+03:30	2025-09-20 17:55:09.43536+03:30	24	34	4	25	65000.00	
583	f	delivered	unpaid		2025-09-20 14:45:38.305909+03:30	2025-09-20 14:46:09.537029+03:30	25	34	1	33	10000.00	
584	f	delivered	unpaid		2025-09-20 14:54:35.001417+03:30	2025-09-20 14:57:24.891592+03:30	22	34	1	29	5000.00	
603	f	delivered	unpaid		2025-09-22 12:30:15.543956+03:30	2025-09-22 12:47:08.501056+03:30	97	34	4	73	5000.00	
585	f	delivered	unpaid		2025-09-20 15:54:02.747987+03:30	2025-09-20 16:04:23.579595+03:30	19	34	1	20	10000.00	
596	f	delivered	unpaid		2025-09-21 15:19:46.602578+03:30	2025-09-21 15:25:20.402837+03:30	25	34	1	33	5000.00	
595	f	delivered	unpaid		2025-09-21 15:15:29.527116+03:30	2025-09-21 15:25:25.230153+03:30	38	34	1	40	10000.00	
617	f	delivered	unpaid		2025-09-23 17:04:38.541512+03:30	2025-09-23 17:25:00.816834+03:30	51	34	1	44	5000.00	
604	f	delivered	unpaid		2025-09-22 13:06:12.217682+03:30	2025-09-22 13:28:04.662906+03:30	22	34	1	29	5000.00	
597	f	delivered	unpaid		2025-09-21 15:31:14.373802+03:30	2025-09-21 16:06:30.885105+03:30	16	34	1	17	5000.00	
599	f	delivered	unpaid		2025-09-21 16:15:44.876057+03:30	2025-09-21 16:15:58.952882+03:30	51	34	1	44	15000.00	
605	f	delivered	unpaid		2025-09-22 14:39:53.300767+03:30	2025-09-22 14:53:46.657677+03:30	22	34	1	29	5000.00	
598	f	delivered	unpaid		2025-09-21 16:13:30.023441+03:30	2025-09-21 16:50:32.278803+03:30	121	34	4	31	10000.00	
600	f	delivered	unpaid		2025-09-21 16:39:20.770715+03:30	2025-09-21 17:02:53.984005+03:30	22	34	1	29	5000.00	
611	f	delivered	unpaid		2025-09-23 10:38:05.72188+03:30	2025-09-23 11:14:48.858402+03:30	17	34	1	18	5000.00	
601	f	delivered	unpaid		2025-09-21 18:15:47.025321+03:30	2025-09-21 18:16:22.53343+03:30	24	34	1	25	20000.00	
606	f	delivered	unpaid		2025-09-22 15:10:31.928176+03:30	2025-09-22 15:17:59.020461+03:30	38	34	1	40	5000.00	
602	f	delivered	unpaid		2025-09-21 18:16:41.055434+03:30	2025-09-21 18:16:57.847732+03:30	24	34	4	25	20000.00	
612	f	delivered	unpaid		2025-09-23 10:59:20.695151+03:30	2025-09-23 11:20:43.794034+03:30	38	34	4	40	5000.00	
607	f	delivered	unpaid		2025-09-22 15:19:45.410331+03:30	2025-09-22 15:31:04.53919+03:30	122	34	4	31	10000.00	
608	f	delivered	unpaid		2025-09-22 15:47:40.900671+03:30	2025-09-22 16:01:02.707751+03:30	18	34	1	19	5000.00	
613	f	delivered	unpaid		2025-09-23 13:07:33.669754+03:30	2025-09-23 13:57:51.95468+03:30	89	34	1	72	5000.00	
609	f	delivered	unpaid		2025-09-22 17:39:27.450394+03:30	2025-09-22 17:40:26.12617+03:30	25	34	1	33	5000.00	
610	f	delivered	unpaid		2025-09-22 19:48:41.480015+03:30	2025-09-22 19:56:55.844766+03:30	24	34	4	25	15000.00	
614	f	delivered	unpaid		2025-09-23 13:59:00.534442+03:30	2025-09-23 14:00:17.282988+03:30	16	34	1	17	10000.00	
619	f	delivered	unpaid		2025-09-23 17:45:44.893836+03:30	2025-09-23 17:47:52.986184+03:30	24	34	1	25	10000.00	
615	f	delivered	unpaid		2025-09-23 14:59:08.091328+03:30	2025-09-23 15:07:06.432177+03:30	25	34	1	33	10000.00	
618	f	delivered	unpaid		2025-09-23 17:45:17.901642+03:30	2025-09-23 17:48:09.819508+03:30	24	34	4	25	35000.00	
616	f	delivered	unpaid		2025-09-23 16:44:28.02696+03:30	2025-09-23 16:53:53.274741+03:30	25	34	1	33	10000.00	
626	f	delivered	unpaid		2025-09-24 16:03:32.275014+03:30	2025-09-24 16:15:32.400672+03:30	25	34	1	33	15000.00	
620	f	delivered	unpaid		2025-09-23 18:25:17.995235+03:30	2025-09-23 18:27:21.312561+03:30	24	34	4	25	10000.00	
623	f	delivered	unpaid		2025-09-24 14:56:13.487543+03:30	2025-09-24 15:21:57.142427+03:30	38	34	1	40	15000.00	
621	f	delivered	unpaid		2025-09-24 12:49:43.741312+03:30	2025-09-24 12:53:57.315328+03:30	38	34	1	40	10000.00	
622	f	delivered	unpaid		2025-09-24 14:55:59.103955+03:30	2025-09-24 15:53:57.423617+03:30	104	34	1	77	5000.00	
625	f	delivered	unpaid		2025-09-24 15:34:14.671614+03:30	2025-09-24 16:05:18.464616+03:30	18	34	1	19	5000.00	
624	f	delivered	unpaid		2025-09-24 15:13:53.387078+03:30	2025-09-24 16:05:47.930664+03:30	50	34	1	53	5000.00	
630	f	delivered	unpaid		2025-09-24 17:04:05.44957+03:30	2025-09-24 17:04:14.348606+03:30	123	34	4	31	5000.00	
627	f	delivered	unpaid		2025-09-24 16:16:15.499151+03:30	2025-09-24 16:18:35.873208+03:30	16	34	1	17	10000.00	
628	f	delivered	unpaid		2025-09-24 16:17:49.977946+03:30	2025-09-24 16:29:56.00595+03:30	25	34	4	33	10000.00	
633	f	delivered	unpaid		2025-09-24 18:23:42.682389+03:30	2025-09-24 18:25:01.059443+03:30	24	34	1	25	10000.00	
629	f	collected	unpaid		2025-09-24 16:42:11.074194+03:30	2025-09-24 16:55:05.204777+03:30	22	34	1	29	5000.00	
632	f	delivered	unpaid		2025-09-24 18:23:12.073509+03:30	2025-09-24 18:25:09.660675+03:30	24	34	4	25	35000.00	
631	f	delivered	unpaid		2025-09-24 17:22:30.728666+03:30	2025-09-25 14:00:58.493453+03:30	51	34	1	44	10000.00	
634	f	delivered	unpaid		2025-09-25 10:56:27.753008+03:30	2025-09-25 12:54:39.245036+03:30	22	34	1	29	5000.00	
637	f	delivered	unpaid		2025-09-25 11:35:13.810355+03:30	2025-09-25 12:17:27.487073+03:30	38	34	1	40	10000.00	
640	f	delivered	unpaid		2025-09-25 11:49:20.683979+03:30	2025-09-25 12:24:03.780086+03:30	20	34	1	22	5000.00	
636	f	delivered	unpaid		2025-09-25 11:24:15.909236+03:30	2025-09-25 12:32:46.887864+03:30	17	34	1	18	10000.00	
639	f	delivered	unpaid		2025-09-25 11:48:17.728512+03:30	2025-09-25 12:54:30.412775+03:30	22	34	1	29	10000.00	
635	f	delivered	unpaid		2025-09-25 11:09:09.397506+03:30	2025-09-25 12:52:45.189559+03:30	124	34	4	31	15000.00	
643	f	delivered	unpaid		2025-09-25 12:26:23.522409+03:30	2025-09-25 12:51:56.258783+03:30	17	34	4	18	5000.00	
641	f	delivered	unpaid		2025-09-25 11:58:08.399563+03:30	2025-09-25 12:52:23.366964+03:30	27	34	4	35	5000.00	
642	f	delivered	unpaid		2025-09-25 12:23:32.700288+03:30	2025-09-25 13:05:56.838662+03:30	97	34	1	73	5000.00	
644	f	delivered	unpaid		2025-09-25 12:52:02.096472+03:30	2025-09-25 13:14:45.821472+03:30	51	34	1	44	20000.00	
638	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-09-25 11:37:39.261779+03:30	2025-09-25 14:00:50.706596+03:30	28	34	1	36	10000.00	
645	f	delivered	unpaid		2025-09-25 14:02:12.54755+03:30	2025-09-25 14:05:14.373876+03:30	16	34	1	17	5000.00	
658	f	delivered	unpaid		2025-09-27 18:23:59.046167+03:30	2025-09-27 18:25:58.291297+03:30	24	34	1	25	50000.00	
646	f	delivered	unpaid		2025-09-25 14:05:17.710391+03:30	2025-09-25 14:08:36.210807+03:30	25	34	4	33	10000.00	
647	f	delivered	unpaid		2025-09-27 10:07:57.188468+03:30	2025-09-27 11:13:49.482392+03:30	38	34	1	40	5000.00	
648	f	delivered	unpaid		2025-09-27 11:27:59.900431+03:30	2025-09-27 11:32:53.607321+03:30	38	34	1	40	15000.00	
659	f	delivered	unpaid		2025-09-28 11:47:04.845605+03:30	2025-09-28 12:15:02.064826+03:30	74	34	1	45	5000.00	
649	f	delivered	unpaid		2025-09-27 13:11:06.482973+03:30	2025-09-27 13:29:28.812475+03:30	38	34	1	40	5000.00	
650	f	delivered	unpaid		2025-09-27 14:32:02.225558+03:30	2025-09-27 14:44:21.054531+03:30	38	34	1	40	10000.00	
660	f	delivered	unpaid		2025-09-28 14:00:52.682712+03:30	2025-09-28 14:31:46.858564+03:30	16	34	1	17	5000.00	
668	f	delivered	unpaid		2025-09-28 17:02:08.98522+03:30	2025-09-28 17:08:07.18604+03:30	25	34	4	33	20000.00	
651	f	delivered	unpaid		2025-09-27 15:38:11.198357+03:30	2025-09-27 15:50:18.667451+03:30	22	34	1	29	5000.00	
676	f	delivered	unpaid		2025-09-29 15:59:29.484435+03:30	2025-09-29 16:21:12.910821+03:30	22	34	1	29	10000.00	
652	f	delivered	unpaid		2025-09-27 15:47:09.718701+03:30	2025-09-27 16:16:30.717522+03:30	16	34	1	17	10000.00	
661	f	delivered	unpaid		2025-09-28 14:46:09.765056+03:30	2025-09-28 14:58:42.555752+03:30	67	34	4	50	10000.00	
653	f	delivered	unpaid		2025-09-27 15:47:20.280783+03:30	2025-09-27 16:22:52.97438+03:30	16	34	4	17	5000.00	
654	f	delivered	unpaid		2025-09-27 16:03:24.585407+03:30	2025-09-27 16:53:25.828083+03:30	55	34	1	56	10000.00	
669	f	delivered	unpaid		2025-09-28 17:06:06.854996+03:30	2025-09-28 17:18:28.013437+03:30	113	34	4	50	10000.00	
656	f	delivered	unpaid		2025-09-27 17:53:48.63112+03:30	2025-09-27 17:59:41.193586+03:30	25	34	4	33	10000.00	
655	f	delivered	unpaid		2025-09-27 17:53:37.783061+03:30	2025-09-27 17:59:50.732711+03:30	25	34	1	33	25000.00	
662	f	delivered	unpaid		2025-09-28 15:05:55.316307+03:30	2025-09-28 15:09:59.47044+03:30	25	34	4	33	15000.00	
657	f	delivered	unpaid		2025-09-27 18:23:18.829429+03:30	2025-09-27 18:23:44.848963+03:30	24	34	4	25	70000.00	
663	f	delivered	unpaid		2025-09-28 15:06:06.555249+03:30	2025-09-28 15:15:57.052793+03:30	25	34	1	33	5000.00	
670	f	delivered	unpaid		2025-09-28 17:44:26.193803+03:30	2025-09-28 17:44:34.378263+03:30	24	34	4	25	10000.00	
664	f	delivered	unpaid		2025-09-28 15:35:28.359306+03:30	2025-09-28 15:44:14.791163+03:30	18	34	1	19	5000.00	
671	f	delivered	unpaid		2025-09-28 17:44:50.345727+03:30	2025-09-28 17:45:04.941045+03:30	24	34	1	25	25000.00	
665	f	delivered	unpaid		2025-09-28 15:51:03.966087+03:30	2025-09-28 16:36:39.782178+03:30	16	34	1	17	5000.00	
667	f	delivered	unpaid		2025-09-28 16:38:17.169255+03:30	2025-09-28 16:52:04.609218+03:30	27	34	4	35	5000.00	
666	f	delivered	unpaid		2025-09-28 15:51:24.582853+03:30	2025-09-28 16:52:08.514281+03:30	16	34	4	17	5000.00	
672	f	delivered	unpaid		2025-09-29 10:26:29.192568+03:30	2025-09-29 10:26:44.022861+03:30	111	34	4	50	5000.00	
673	f	delivered	unpaid		2025-09-29 11:43:40.414235+03:30	2025-09-29 11:56:05.865917+03:30	22	34	1	29	5000.00	
674	f	delivered	unpaid		2025-09-29 11:57:44.39018+03:30	2025-09-29 12:08:02.761215+03:30	97	34	1	73	5000.00	
677	f	delivered	unpaid		2025-09-29 16:54:08.785474+03:30	2025-09-29 17:15:06.19012+03:30	27	34	4	35	5000.00	
675	f	delivered	unpaid		2025-09-29 13:14:36.543156+03:30	2025-09-29 13:48:35.588289+03:30	104	34	1	77	5000.00	
682	f	delivered	unpaid		2025-09-29 18:02:10.166453+03:30	2025-09-29 18:26:42.147364+03:30	16	34	1	17	5000.00	
678	f	delivered	unpaid		2025-09-29 17:00:42.271559+03:30	2025-09-29 17:21:16.933613+03:30	111	34	4	50	5000.00	
679	f	delivered	unpaid		2025-09-29 17:04:34.707899+03:30	2025-09-29 17:32:25.65364+03:30	22	34	1	29	5000.00	
694	f	delivered	unpaid		2025-09-30 19:44:50.582886+03:30	2025-09-30 20:57:10.948455+03:30	24	34	1	25	25000.00	
680	f	delivered	unpaid		2025-09-29 17:53:33.271758+03:30	2025-09-29 17:54:09.434485+03:30	24	34	1	25	15000.00	
681	f	delivered	unpaid		2025-09-29 17:54:49.220872+03:30	2025-09-29 17:56:15.713713+03:30	24	34	4	25	15000.00	
684	f	delivered	unpaid		2025-09-29 18:28:47.442092+03:30	2025-09-29 18:35:19.131208+03:30	67	34	4	50	15000.00	
683	f	delivered	unpaid		2025-09-29 18:11:04.001359+03:30	2025-09-29 18:35:22.536386+03:30	113	34	4	50	5000.00	
685	f	delivered	unpaid		2025-09-30 10:13:41.685331+03:30	2025-09-30 11:02:08.070465+03:30	125	34	4	31	5000.00	
686	f	delivered	unpaid		2025-09-30 12:05:41.669207+03:30	2025-09-30 12:40:55.304532+03:30	84	34	4	66	5000.00	
691	f	delivered	unpaid		2025-09-30 15:46:57.137906+03:30	2025-09-30 15:53:22.845183+03:30	75	34	1	61	10000.00	
689	f	delivered	unpaid		2025-09-30 13:34:00.784323+03:30	2025-09-30 13:56:00.25923+03:30	22	34	1	29	5000.00	
687	f	delivered	unpaid		2025-09-30 13:03:38.286647+03:30	2025-09-30 13:56:06.113399+03:30	22	34	1	29	5000.00	
688	f	delivered	unpaid		2025-09-30 13:23:18.046095+03:30	2025-09-30 14:03:24.688789+03:30	87	34	1	67	10000.00	
690	f	delivered	unpaid		2025-09-30 15:06:51.284971+03:30	2025-09-30 15:17:22.939999+03:30	38	34	1	40	5000.00	
693	f	delivered	unpaid		2025-09-30 19:44:16.847909+03:30	2025-09-30 20:57:20.390414+03:30	24	34	4	25	40000.00	
692	f	delivered	unpaid		2025-09-30 17:04:52.528761+03:30	2025-09-30 17:13:49.283884+03:30	25	34	4	33	15000.00	
695	f	delivered	unpaid		2025-10-01 13:09:16.315627+03:30	2025-10-01 13:32:18.154491+03:30	27	34	4	35	5000.00	
696	f	delivered	unpaid		2025-10-01 15:04:51.864176+03:30	2025-10-01 15:34:54.030745+03:30	16	34	1	17	10000.00	
699	f	delivered	unpaid		2025-10-01 16:32:52.008753+03:30	2025-10-01 16:38:26.530233+03:30	51	34	1	44	10000.00	
697	f	delivered	unpaid		2025-10-01 15:23:48.39267+03:30	2025-10-01 15:42:17.277653+03:30	18	34	1	19	5000.00	
698	f	delivered	unpaid		2025-10-01 16:08:36.725818+03:30	2025-10-01 16:34:56.181168+03:30	126	34	1	70	5000.00	
700	f	transferred_to_pakro	unpaid		2025-10-01 16:53:02.096265+03:30	2025-10-01 17:01:17.242501+03:30	22	34	1	29	5000.00	
702	f	delivered	unpaid		2025-10-01 17:08:25.64402+03:30	2025-10-01 17:11:53.845838+03:30	25	34	1	33	5000.00	
701	f	delivered	unpaid		2025-10-01 17:03:16.282364+03:30	2025-10-01 17:03:45.83496+03:30	127	34	1	76	10000.00	
703	f	delivered	unpaid	لطفا کد بیاورید	2025-10-01 18:20:12.480959+03:30	2025-10-01 18:31:17.112734+03:30	111	34	4	50	15000.00	
706	f	delivered	unpaid		2025-10-02 12:17:27.689154+03:30	2025-10-02 13:11:32.283532+03:30	16	34	1	17	5000.00	
705	f	delivered	unpaid		2025-10-02 12:03:40.3157+03:30	2025-10-02 12:43:40.666296+03:30	22	34	1	29	5000.00	
704	f	delivered	unpaid		2025-10-02 12:00:00.509206+03:30	2025-10-02 12:52:02.450025+03:30	36	34	1	39	5000.00	
707	f	delivered	unpaid		2025-10-02 13:13:19.789955+03:30	2025-10-02 14:13:34.218112+03:30	104	34	4	77	5000.00	
708	f	delivered	unpaid		2025-10-02 13:44:50.279967+03:30	2025-10-02 14:26:17.599829+03:30	51	34	1	44	5000.00	
709	f	delivered	unpaid		2025-10-02 13:48:40.397787+03:30	2025-10-02 15:06:16.981452+03:30	111	34	4	50	5000.00	
710	f	delivered	unpaid		2025-10-02 14:27:58.848971+03:30	2025-10-02 14:35:10.543133+03:30	25	34	1	33	15000.00	
711	f	delivered	unpaid		2025-10-02 15:32:52.880879+03:30	2025-10-02 15:33:12.607489+03:30	24	34	4	25	60000.00	
712	f	delivered	unpaid		2025-10-02 15:33:28.514547+03:30	2025-10-02 15:34:47.921898+03:30	24	34	1	25	25000.00	
719	f	delivered	unpaid		2025-10-04 17:54:05.884238+03:30	2025-10-04 18:27:54.217131+03:30	111	34	4	50	10000.00	
713	f	delivered	unpaid		2025-10-04 13:35:56.980797+03:30	2025-10-04 13:55:13.717509+03:30	51	34	1	44	10000.00	
728	f	delivered	unpaid		2025-10-05 15:09:57.108586+03:30	2025-10-05 15:19:02.646977+03:30	16	34	4	17	5000.00	
714	f	delivered	unpaid	پلاک ۱۸۵	2025-10-04 15:11:02.736026+03:30	2025-10-04 15:22:27.283404+03:30	75	34	1	61	5000.00	
720	f	delivered	unpaid		2025-10-04 18:50:35.069817+03:30	2025-10-04 18:51:21.881521+03:30	24	34	4	25	20000.00	
715	f	delivered	unpaid		2025-10-04 15:45:18.738896+03:30	2025-10-04 15:57:39.443472+03:30	20	34	4	22	10000.00	
716	f	delivered	unpaid		2025-10-04 15:46:27.312822+03:30	2025-10-04 16:05:09.478028+03:30	20	34	1	22	5000.00	
721	f	delivered	unpaid		2025-10-05 10:49:37.569498+03:30	2025-10-05 11:30:10.190125+03:30	51	34	1	44	10000.00	
717	f	delivered	unpaid		2025-10-04 15:52:48.951553+03:30	2025-10-04 16:33:41.635221+03:30	16	34	4	17	15000.00	
718	f	delivered	unpaid		2025-10-04 15:53:25.756857+03:30	2025-10-04 16:38:36.06821+03:30	16	34	1	17	10000.00	
722	f	delivered	unpaid		2025-10-05 11:57:33.186054+03:30	2025-10-05 12:28:06.454498+03:30	22	34	1	29	5000.00	
726	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-05 14:36:49.463552+03:30	2025-10-05 15:08:19.241687+03:30	28	34	1	36	5000.00	
725	f	delivered	unpaid		2025-10-05 14:33:33.801959+03:30	2025-10-05 15:08:34.216767+03:30	128	34	1	70	5000.00	
724	f	delivered	unpaid		2025-10-05 13:32:38.898549+03:30	2025-10-05 13:56:10.163478+03:30	38	34	1	40	5000.00	
733	f	delivered	unpaid		2025-10-05 17:02:49.786805+03:30	2025-10-05 17:17:14.877999+03:30	25	34	1	33	5000.00	
723	f	delivered	unpaid		2025-10-05 13:21:16.603575+03:30	2025-10-05 13:56:35.678888+03:30	17	34	1	18	10000.00	
729	f	delivered	unpaid		2025-10-05 15:27:22.860786+03:30	2025-10-05 15:49:02.850854+03:30	75	34	1	61	10000.00	
727	f	delivered	unpaid		2025-10-05 15:09:41.834424+03:30	2025-10-05 15:10:39.663195+03:30	16	34	1	17	5000.00	
731	f	delivered	unpaid		2025-10-05 16:41:44.484122+03:30	2025-10-05 17:10:15.587584+03:30	132	34	4	31	5000.00	
730	f	delivered	unpaid		2025-10-05 16:26:15.154864+03:30	2025-10-05 16:50:43.759208+03:30	116	34	1	46	5000.00	
734	f	delivered	unpaid		2025-10-05 17:14:37.359181+03:30	2025-10-05 17:34:00.610377+03:30	51	34	4	44	5000.00	
732	f	delivered	unpaid		2025-10-05 17:02:34.130871+03:30	2025-10-05 17:10:51.754404+03:30	25	34	4	33	40000.00	
736	f	delivered	unpaid		2025-10-05 18:20:28.0729+03:30	2025-10-05 18:36:27.295483+03:30	24	34	4	25	40000.00	
735	f	delivered	unpaid		2025-10-05 17:55:13.587291+03:30	2025-10-05 17:58:44.484291+03:30	111	34	4	50	10000.00	
737	f	delivered	unpaid		2025-10-05 18:20:57.820695+03:30	2025-10-05 18:36:00.43021+03:30	24	34	1	25	15000.00	
738	f	delivered	unpaid		2025-10-06 10:49:20.117445+03:30	2025-10-06 10:56:51.729763+03:30	67	34	4	50	10000.00	
739	f	delivered	unpaid		2025-10-06 12:09:39.32154+03:30	2025-10-06 12:22:32.376135+03:30	22	34	1	29	5000.00	
740	f	delivered	unpaid		2025-10-06 13:26:59.711355+03:30	2025-10-06 13:43:30.504463+03:30	50	34	1	53	5000.00	
742	f	delivered	unpaid		2025-10-06 15:04:19.657049+03:30	2025-10-06 15:56:47.28856+03:30	27	34	4	35	5000.00	
741	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-06 14:57:58.117745+03:30	2025-10-06 15:44:30.07942+03:30	28	34	1	36	10000.00	
743	f	delivered	unpaid		2025-10-06 15:28:57.06359+03:30	2025-10-06 15:43:56.480325+03:30	16	34	1	17	10000.00	
744	f	delivered	unpaid		2025-10-06 15:29:10.864645+03:30	2025-10-06 15:56:04.475293+03:30	16	34	4	17	5000.00	
745	f	delivered	unpaid		2025-10-06 16:05:31.033282+03:30	2025-10-06 16:17:38.332935+03:30	25	34	4	33	25000.00	
746	f	delivered	unpaid		2025-10-06 16:13:32.572613+03:30	2025-10-06 16:17:35.452136+03:30	25	34	4	33	5000.00	
747	f	delivered	unpaid		2025-10-06 16:48:35.69313+03:30	2025-10-06 17:00:54.015847+03:30	36	34	1	39	5000.00	
748	f	delivered	unpaid		2025-10-06 16:48:54.021023+03:30	2025-10-06 17:00:35.157564+03:30	38	34	1	40	5000.00	
749	f	delivered	unpaid		2025-10-06 16:52:53.954606+03:30	2025-10-06 17:07:57.322332+03:30	51	34	4	44	10000.00	
750	f	delivered	unpaid		2025-10-06 17:11:42.493718+03:30	2025-10-06 17:14:52.237475+03:30	25	34	4	33	5000.00	
761	f	delivered	unpaid		2025-10-07 15:45:29.569081+03:30	2025-10-07 15:52:51.018867+03:30	25	34	4	33	40000.00	
778	f	delivered	unpaid		2025-10-08 17:14:01.034581+03:30	2025-10-08 17:20:08.810756+03:30	25	34	4	33	20000.00	
752	f	delivered	unpaid		2025-10-06 17:51:51.895609+03:30	2025-10-06 17:56:55.16491+03:30	24	34	4	25	25000.00	
751	f	delivered	unpaid		2025-10-06 17:51:28.493696+03:30	2025-10-06 17:57:18.653808+03:30	24	34	1	25	25000.00	
753	f	delivered	unpaid		2025-10-06 18:00:25.659836+03:30	2025-10-06 18:01:41.213447+03:30	111	34	4	50	5000.00	
762	f	delivered	unpaid		2025-10-07 15:56:32.358085+03:30	2025-10-07 16:37:06.228513+03:30	50	34	1	53	15000.00	
755	f	delivered	unpaid		2025-10-07 14:10:21.490467+03:30	2025-10-07 14:25:08.821342+03:30	22	34	1	29	5000.00	
771	f	delivered	unpaid		2025-10-08 10:44:47.683698+03:30	2025-10-08 10:50:37.00678+03:30	135	34	4	81	10000.00	
776	f	delivered	unpaid		2025-10-08 17:06:24.18038+03:30	2025-10-08 17:36:18.459858+03:30	98	34	1	74	10000.00	
770	f	delivered	unpaid		2025-10-08 09:43:19.35123+03:30	2025-10-08 10:50:42.647082+03:30	27	34	4	35	5000.00	
756	f	delivered	unpaid		2025-10-07 14:53:36.19508+03:30	2025-10-07 15:03:54.809865+03:30	16	34	1	17	10000.00	
754	f	delivered	unpaid		2025-10-07 14:06:26.15559+03:30	2025-10-07 15:04:36.099394+03:30	98	34	1	74	10000.00	
757	f	delivered	unpaid		2025-10-07 14:53:52.796898+03:30	2025-10-07 15:14:26.545929+03:30	16	34	4	17	5000.00	
763	f	delivered	unpaid		2025-10-07 16:31:50.125596+03:30	2025-10-07 17:00:34.798525+03:30	133	34	1	70	5000.00	
760	f	delivered	unpaid		2025-10-07 15:33:47.585289+03:30	2025-10-07 17:01:00.101971+03:30	16	34	1	17	5000.00	
759	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-07 15:11:02.122372+03:30	2025-10-07 15:38:29.291809+03:30	28	34	1	36	5000.00	
758	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-07 15:04:13.458978+03:30	2025-10-07 15:38:49.194251+03:30	28	34	1	36	5000.00	
795	f	delivered	unpaid		2025-10-11 16:02:00.969376+03:30	2025-10-11 16:22:38.482382+03:30	22	34	1	29	5000.00	
765	f	delivered	unpaid		2025-10-07 16:56:35.679023+03:30	2025-10-07 17:10:14.68712+03:30	82	34	1	64	5000.00	
764	f	delivered	unpaid		2025-10-07 16:53:51.884822+03:30	2025-10-07 17:10:35.4195+03:30	51	34	1	44	10000.00	
777	f	delivered	unpaid		2025-10-08 17:08:49.652437+03:30	2025-10-08 18:10:21.641847+03:30	67	34	4	50	20000.00	
772	f	delivered	unpaid		2025-10-08 13:08:12.070531+03:30	2025-10-08 13:28:57.810802+03:30	38	34	4	40	5000.00	
766	f	delivered	unpaid		2025-10-07 17:14:16.870912+03:30	2025-10-07 17:17:39.78215+03:30	25	34	1	33	10000.00	
767	f	delivered	unpaid		2025-10-07 17:22:47.793918+03:30	2025-10-07 17:22:57.70872+03:30	24	34	4	25	10000.00	
768	f	delivered	unpaid		2025-10-07 17:23:29.484289+03:30	2025-10-07 17:24:03.55114+03:30	24	34	1	25	10000.00	
773	f	delivered	unpaid		2025-10-08 13:41:28.342289+03:30	2025-10-08 13:45:47.415664+03:30	136	34	1	82	10000.00	
769	f	delivered	unpaid		2025-10-07 17:48:13.579654+03:30	2025-10-07 17:53:08.958786+03:30	111	34	4	50	15000.00	
788	f	delivered	unpaid		2025-10-11 12:24:23.481587+03:30	2025-10-11 12:34:17.040655+03:30	136	34	1	82	15000.00	
780	f	delivered	unpaid		2025-10-08 18:31:32.952935+03:30	2025-10-08 18:36:04.4331+03:30	24	34	4	25	20000.00	
775	f	delivered	unpaid		2025-10-08 16:54:16.451944+03:30	2025-10-08 17:03:17.479645+03:30	16	34	1	17	5000.00	
774	f	delivered	unpaid		2025-10-08 16:25:46.634194+03:30	2025-10-08 17:03:20.402961+03:30	16	34	1	17	5000.00	
779	f	delivered	unpaid		2025-10-08 18:30:37.64923+03:30	2025-10-08 18:37:54.017023+03:30	24	34	1	25	20000.00	
785	f	delivered	unpaid		2025-10-09 12:45:48.20019+03:30	2025-10-09 13:13:43.119826+03:30	137	34	4	83	5000.00	
781	f	delivered	unpaid		2025-10-09 10:24:58.689921+03:30	2025-10-09 10:43:21.449419+03:30	84	34	1	66	10000.00	
792	f	delivered	unpaid		2025-10-11 14:29:18.111355+03:30	2025-10-11 15:05:59.620914+03:30	38	34	1	40	10000.00	
786	f	delivered	unpaid		2025-10-09 13:04:38.465739+03:30	2025-10-09 13:21:31.771841+03:30	51	34	1	44	5000.00	
782	f	delivered	unpaid		2025-10-09 11:51:14.759204+03:30	2025-10-09 12:00:46.269829+03:30	38	34	4	40	5000.00	
783	f	delivered	unpaid		2025-10-09 12:39:24.795776+03:30	2025-10-09 13:42:21.865341+03:30	16	34	1	17	10000.00	
789	f	delivered	unpaid		2025-10-11 13:08:17.519334+03:30	2025-10-11 13:23:40.42106+03:30	87	34	1	67	5000.00	
784	f	delivered	unpaid		2025-10-09 12:41:01.013823+03:30	2025-10-09 13:50:34.152258+03:30	22	34	1	29	5000.00	
787	f	delivered	unpaid		2025-10-09 13:55:32.042261+03:30	2025-10-09 14:18:40.640119+03:30	111	34	4	50	15000.00	
790	f	delivered	unpaid		2025-10-11 14:12:04.458491+03:30	2025-10-11 14:43:13.329528+03:30	16	34	1	17	20000.00	
791	f	delivered	unpaid		2025-10-11 14:12:13.813323+03:30	2025-10-11 15:00:58.191906+03:30	16	34	4	17	5000.00	
794	f	delivered	unpaid		2025-10-11 15:36:00.418662+03:30	2025-10-11 15:39:51.770559+03:30	25	34	4	33	15000.00	
793	f	delivered	unpaid		2025-10-11 15:22:04.941968+03:30	2025-10-11 15:39:55.428894+03:30	139	34	4	31	5000.00	
798	f	delivered	unpaid		2025-10-11 16:58:31.195194+03:30	2025-10-11 17:12:14.333427+03:30	51	34	1	44	10000.00	
797	f	delivered	unpaid		2025-10-11 16:29:47.104391+03:30	2025-10-11 16:52:35.305692+03:30	16	34	1	17	5000.00	
796	f	delivered	unpaid		2025-10-11 16:28:38.424598+03:30	2025-10-11 16:55:03.251959+03:30	55	34	1	56	10000.00	
800	f	delivered	unpaid		2025-10-11 18:20:31.672281+03:30	2025-10-11 18:22:51.290757+03:30	24	34	4	25	15000.00	
801	f	delivered	unpaid		2025-10-11 18:27:38.213369+03:30	2025-10-11 18:28:17.232701+03:30	67	34	4	50	15000.00	
799	f	delivered	unpaid		2025-10-11 18:17:50.38575+03:30	2025-10-11 18:24:06.896379+03:30	24	34	1	25	25000.00	
802	f	delivered	unpaid		2025-10-12 14:06:50.039205+03:30	2025-10-12 14:13:39.620645+03:30	92	34	4	65	5000.00	
803	f	delivered	unpaid		2025-10-12 15:09:22.537906+03:30	2025-10-12 15:28:09.884365+03:30	18	34	1	19	5000.00	
804	f	delivered	unpaid		2025-10-12 15:50:32.021093+03:30	2025-10-12 16:10:18.831818+03:30	142	34	4	31	5000.00	
805	f	delivered	unpaid		2025-10-12 15:51:58.01499+03:30	2025-10-12 16:17:46.008557+03:30	38	34	1	40	5000.00	
806	f	delivered	unpaid		2025-10-12 16:10:59.907228+03:30	2025-10-12 16:56:46.638438+03:30	16	34	1	17	5000.00	
807	f	delivered	unpaid		2025-10-12 16:49:12.638555+03:30	2025-10-12 17:10:06.993653+03:30	51	34	1	44	5000.00	
808	f	delivered	unpaid		2025-10-12 17:20:01.193866+03:30	2025-10-12 17:27:25.308928+03:30	25	34	4	33	10000.00	
809	f	delivered	unpaid		2025-10-13 13:03:37.967106+03:30	2025-10-13 13:19:49.739064+03:30	144	34	1	76	5000.00	
810	f	delivered	unpaid		2025-10-13 14:16:28.640224+03:30	2025-10-13 14:45:58.411506+03:30	97	34	1	73	5000.00	
812	f	collected	unpaid		2025-10-13 16:03:50.936537+03:30	2025-10-13 16:10:07.943602+03:30	145	34	1	76	5000.00	
811	f	delivered	unpaid		2025-10-13 16:02:01.679856+03:30	2025-10-13 16:19:13.771571+03:30	50	34	1	53	20000.00	
813	f	delivered	unpaid		2025-10-13 16:08:33.654383+03:30	2025-10-13 16:29:39.60981+03:30	147	34	1	76	5000.00	
825	f	delivered	unpaid		2025-10-14 18:13:33.850884+03:30	2025-10-14 18:14:36.27824+03:30	24	34	4	25	55000.00	
814	f	delivered	unpaid		2025-10-13 16:11:37.664837+03:30	2025-10-13 16:54:21.756078+03:30	16	34	4	17	5000.00	
816	f	delivered	unpaid		2025-10-13 17:21:09.82125+03:30	2025-10-13 17:25:25.988467+03:30	67	34	4	50	5000.00	
815	f	delivered	unpaid		2025-10-13 17:00:49.669005+03:30	2025-10-13 17:25:29.45382+03:30	111	34	4	50	10000.00	
826	f	delivered	unpaid		2025-10-14 18:14:41.61109+03:30	2025-10-14 18:17:20.671927+03:30	26	34	1	25	20000.00	
817	f	delivered	unpaid		2025-10-13 17:52:44.569754+03:30	2025-10-13 17:52:53.774028+03:30	26	34	1	25	50000.00	
818	f	delivered	unpaid		2025-10-13 17:54:32.768268+03:30	2025-10-13 18:00:09.107152+03:30	24	34	4	25	15000.00	
827	f	delivered	unpaid	پلاک ۱۸۵	2025-10-15 11:33:19.980891+03:30	2025-10-15 11:41:16.369529+03:30	75	34	1	61	5000.00	
819	f	delivered	unpaid		2025-10-14 11:06:23.125113+03:30	2025-10-14 11:27:34.948911+03:30	38	34	1	40	5000.00	
820	f	delivered	unpaid		2025-10-14 13:38:27.645387+03:30	2025-10-14 13:49:49.714934+03:30	148	34	4	83	5000.00	
821	f	delivered	unpaid		2025-10-14 15:03:41.527098+03:30	2025-10-14 15:31:56.001014+03:30	16	34	1	17	5000.00	
835	f	delivered	unpaid		2025-10-15 16:35:51.000696+03:30	2025-10-15 16:39:13.335917+03:30	25	34	4	33	10000.00	
823	f	delivered	unpaid		2025-10-14 16:34:49.78557+03:30	2025-10-14 16:45:50.317564+03:30	74	34	4	45	5000.00	
822	f	delivered	unpaid		2025-10-14 16:28:37.172779+03:30	2025-10-14 16:46:09.437838+03:30	50	34	1	53	5000.00	
834	f	delivered	unpaid		2025-10-15 16:06:55.731342+03:30	2025-10-15 16:49:10.87438+03:30	22	34	1	29	5000.00	
824	f	delivered	unpaid		2025-10-14 17:58:04.409906+03:30	2025-10-14 18:05:16.75274+03:30	111	34	4	50	20000.00	
829	f	delivered	unpaid		2025-10-15 12:43:03.512094+03:30	2025-10-15 12:45:22.126729+03:30	51	34	1	44	10000.00	
841	f	delivered	unpaid		2025-10-16 12:26:19.314663+03:30	2025-10-16 13:22:22.768738+03:30	104	34	1	77	5000.00	
830	f	delivered	unpaid		2025-10-15 12:43:23.475322+03:30	2025-10-15 12:53:45.746933+03:30	51	34	4	44	5000.00	
828	f	delivered	unpaid		2025-10-15 12:26:15.376476+03:30	2025-10-15 13:18:49.365916+03:30	149	34	1	70	5000.00	
842	f	delivered	unpaid		2025-10-16 12:28:44.010275+03:30	2025-10-16 13:28:53.565534+03:30	104	34	4	77	5000.00	
836	f	delivered	unpaid		2025-10-15 16:57:41.955853+03:30	2025-10-15 18:22:59.315402+03:30	111	34	4	50	10000.00	
832	f	delivered	unpaid		2025-10-15 14:39:46.406823+03:30	2025-10-15 14:52:14.593595+03:30	16	34	1	17	15000.00	
831	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-15 14:23:12.712034+03:30	2025-10-15 14:52:48.334791+03:30	28	34	1	36	10000.00	
833	f	delivered	unpaid		2025-10-15 15:10:50.850759+03:30	2025-10-15 15:39:37.301434+03:30	50	34	1	53	5000.00	
838	f	delivered	unpaid		2025-10-15 19:30:37.146132+03:30	2025-10-15 19:31:59.247997+03:30	24	34	4	25	15000.00	
837	f	delivered	unpaid		2025-10-15 19:30:11.841302+03:30	2025-10-15 19:32:41.646805+03:30	24	34	1	25	15000.00	
844	f	delivered	unpaid		2025-10-16 14:12:02.698835+03:30	2025-10-16 14:12:37.554214+03:30	24	34	1	25	15000.00	
840	f	delivered	unpaid		2025-10-16 11:58:43.071193+03:30	2025-10-16 12:14:58.40004+03:30	16	34	1	17	5000.00	
839	f	delivered	unpaid		2025-10-16 11:30:17.644261+03:30	2025-10-16 12:21:03.489925+03:30	16	34	4	17	10000.00	
848	f	delivered	unpaid		2025-10-18 12:11:29.4104+03:30	2025-10-18 12:24:14.014195+03:30	150	34	1	51	5000.00	
847	f	delivered	unpaid		2025-10-18 11:41:11.919149+03:30	2025-10-18 12:24:17.146152+03:30	36	34	1	39	5000.00	
846	f	delivered	unpaid		2025-10-16 14:29:02.495628+03:30	2025-10-16 14:34:07.274364+03:30	111	34	4	50	10000.00	
843	f	delivered	unpaid		2025-10-16 14:11:35.936706+03:30	2025-10-16 14:37:56.477203+03:30	24	34	4	25	20000.00	
845	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-16 14:18:00.503451+03:30	2025-10-16 15:00:03.199323+03:30	28	34	1	36	5000.00	
855	f	delivered	unpaid		2025-10-18 16:47:10.308347+03:30	2025-10-18 16:50:52.156788+03:30	82	34	1	64	5000.00	
850	f	delivered	unpaid		2025-10-18 13:33:22.403623+03:30	2025-10-18 13:44:53.315822+03:30	153	34	1	84	5000.00	
849	f	delivered	unpaid		2025-10-18 13:20:40.938511+03:30	2025-10-18 13:50:59.22566+03:30	152	34	1	76	5000.00	
854	f	delivered	unpaid		2025-10-18 15:58:00.529344+03:30	2025-10-18 16:13:53.485954+03:30	16	34	1	17	10000.00	
851	f	delivered	unpaid		2025-10-18 15:33:48.259205+03:30	2025-10-18 16:14:18.524366+03:30	154	34	1	70	5000.00	
859	f	delivered	unpaid		2025-10-18 18:47:00.599277+03:30	2025-10-18 18:51:23.055583+03:30	24	34	4	25	5000.00	
856	f	delivered	unpaid		2025-10-18 17:18:48.100117+03:30	2025-10-18 17:30:28.945124+03:30	155	34	1	76	15000.00	
853	f	delivered	unpaid		2025-10-18 15:46:50.97556+03:30	2025-10-18 16:24:24.882597+03:30	20	34	1	22	10000.00	
852	f	delivered	unpaid		2025-10-18 15:41:49.302786+03:30	2025-10-18 16:25:13.155594+03:30	25	34	1	33	10000.00	
857	f	delivered	unpaid		2025-10-18 17:42:42.901908+03:30	2025-10-18 18:14:50.272403+03:30	111	34	4	50	5000.00	
858	f	delivered	unpaid		2025-10-18 18:45:41.386825+03:30	2025-10-18 18:51:30.40015+03:30	24	34	1	25	40000.00	
863	f	delivered	unpaid		2025-10-19 14:22:50.296776+03:30	2025-10-19 14:57:32.854455+03:30	157	34	1	86	10000.00	
860	f	delivered	unpaid		2025-10-19 12:15:29.828884+03:30	2025-10-19 12:25:01.287113+03:30	38	34	1	40	5000.00	
861	f	delivered	unpaid		2025-10-19 12:17:48.637124+03:30	2025-10-19 12:31:18.315663+03:30	75	34	1	61	5000.00	
862	f	delivered	unpaid		2025-10-19 12:18:31.600249+03:30	2025-10-19 14:58:01.685661+03:30	156	34	1	70	5000.00	
864	f	delivered	unpaid		2025-10-19 14:51:37.336254+03:30	2025-10-19 15:17:21.4137+03:30	159	34	1	76	5000.00	
865	f	transferred_to_pakro	unpaid		2025-10-19 16:10:14.052692+03:30	2025-10-19 16:59:58.091961+03:30	111	34	4	50	15000.00	
866	f	delivered	unpaid		2025-10-19 16:22:23.097729+03:30	2025-10-19 16:32:14.090308+03:30	25	34	4	33	10000.00	
867	f	delivered	unpaid		2025-10-19 16:22:32.482591+03:30	2025-10-19 16:22:50.742052+03:30	25	34	1	33	15000.00	
868	f	delivered	unpaid		2025-10-19 16:24:56.90909+03:30	2025-10-19 16:28:12.394415+03:30	161	34	4	87	5000.00	
869	f	delivered	unpaid		2025-10-19 16:50:51.677303+03:30	2025-10-19 17:36:00.374818+03:30	162	34	4	31	5000.00	
870	f	delivered	unpaid		2025-10-21 11:57:48.15042+03:30	2025-10-21 12:02:17.807374+03:30	51	34	1	44	5000.00	
871	f	delivered	unpaid		2025-10-21 12:01:04.132995+03:30	2025-10-21 12:09:53.820472+03:30	19	34	1	20	5000.00	
872	f	delivered	unpaid		2025-10-21 12:40:13.100746+03:30	2025-10-21 13:02:44.399373+03:30	127	34	1	76	10000.00	
873	f	delivered	unpaid		2025-10-21 12:47:34.073385+03:30	2025-10-21 13:23:34.726487+03:30	164	34	4	31	5000.00	
874	f	delivered	unpaid		2025-10-21 13:13:56.333491+03:30	2025-10-21 13:29:14.040888+03:30	19	34	1	20	5000.00	
1202	f	delivered	unpaid		2025-12-06 17:33:25.487554+03:30	2025-12-06 18:53:28.57286+03:30	55	108	4	56	15000.00	
875	f	delivered	unpaid		2025-10-21 14:23:57.639645+03:30	2025-10-21 14:58:39.096197+03:30	75	34	1	61	5000.00	
904	f	delivered	unpaid		2025-10-25 16:28:57.115835+03:30	2025-10-25 16:29:20.09667+03:30	25	34	1	33	10000.00	
889	f	delivered	unpaid		2025-10-22 17:01:37.180084+03:30	2025-10-22 17:15:02.71532+03:30	25	34	4	33	15000.00	
876	f	delivered	unpaid		2025-10-21 15:00:51.519073+03:30	2025-10-21 15:20:20.792229+03:30	127	34	1	76	5000.00	
877	f	delivered	unpaid		2025-10-21 15:19:27.026489+03:30	2025-10-21 15:30:42.964653+03:30	50	34	1	53	10000.00	
888	f	delivered	unpaid		2025-10-22 16:47:14.608856+03:30	2025-10-22 17:15:11.29137+03:30	25	34	1	33	5000.00	
878	f	delivered	unpaid		2025-10-21 16:01:46.69766+03:30	2025-10-21 16:25:16.603059+03:30	16	34	1	17	5000.00	
903	f	delivered	unpaid		2025-10-25 16:28:42.567721+03:30	2025-10-25 16:42:00.120422+03:30	25	34	4	33	15000.00	
887	f	delivered	unpaid		2025-10-22 16:25:49.182663+03:30	2025-10-22 17:15:17.226699+03:30	45	34	1	46	5000.00	
879	f	delivered	unpaid		2025-10-21 16:32:53.839653+03:30	2025-10-21 16:35:18.555355+03:30	25	34	4	33	10000.00	
898	f	delivered	unpaid		2025-10-23 15:04:32.135507+03:30	2025-10-23 15:05:26.42771+03:30	24	34	4	25	25000.00	
880	f	delivered	unpaid		2025-10-21 16:39:07.665336+03:30	2025-10-21 17:22:38.807364+03:30	165	34	1	42	5000.00	
881	f	collected	unpaid		2025-10-21 17:27:18.867398+03:30	2025-10-21 17:36:27.024222+03:30	111	34	4	50	5000.00	
890	f	delivered	unpaid		2025-10-22 18:05:36.338557+03:30	2025-10-22 18:05:52.661538+03:30	24	34	1	25	115000.00	
883	f	delivered	unpaid		2025-10-22 12:09:08.574098+03:30	2025-10-22 12:39:54.856476+03:30	127	34	1	76	5000.00	
882	f	delivered	unpaid		2025-10-22 09:25:55.748764+03:30	2025-10-22 14:07:59.731053+03:30	136	34	1	82	5000.00	
891	f	delivered	unpaid		2025-10-22 18:06:18.075926+03:30	2025-10-22 18:06:34.974274+03:30	24	34	4	25	50000.00	
885	f	delivered	unpaid		2025-10-22 15:12:32.314718+03:30	2025-10-22 15:58:50.259888+03:30	16	34	1	17	20000.00	
886	f	delivered	unpaid		2025-10-22 15:48:12.574624+03:30	2025-10-22 16:20:56.44492+03:30	127	34	1	76	5000.00	
884	f	delivered	unpaid		2025-10-22 15:12:11.332847+03:30	2025-10-22 16:21:13.796827+03:30	16	34	4	17	15000.00	
892	f	delivered	unpaid		2025-10-23 11:01:53.654224+03:30	2025-10-23 11:37:35.980895+03:30	38	34	1	40	10000.00	
900	f	delivered	unpaid		2025-10-25 12:49:02.618588+03:30	2025-10-25 13:19:05.93289+03:30	127	34	1	76	5000.00	
893	f	delivered	unpaid		2025-10-23 11:53:58.927408+03:30	2025-10-23 12:12:51.478031+03:30	38	34	1	40	10000.00	
915	f	collected	unpaid		2025-10-26 15:00:53.786026+03:30	2025-10-26 15:09:12.139195+03:30	22	34	1	29	5000.00	
894	f	delivered	unpaid		2025-10-23 13:34:11.678246+03:30	2025-10-23 14:01:59.118571+03:30	127	34	1	76	5000.00	
905	f	delivered	unpaid		2025-10-25 17:08:46.862378+03:30	2025-10-25 17:12:26.35621+03:30	92	34	1	65	10000.00	
895	f	delivered	unpaid		2025-10-23 14:32:32.499022+03:30	2025-10-23 14:33:54.25589+03:30	25	34	4	33	5000.00	
896	f	pending	unpaid	بازار تهران بازار جعفری دالان چهار جنوبی پلاک ۱۴۷	2025-10-23 14:46:53.690619+03:30	2025-10-23 14:46:53.704276+03:30	150	\N	1	51	5000.00	
897	f	delivered	unpaid		2025-10-23 15:02:27.847453+03:30	2025-10-23 15:02:35.531337+03:30	24	34	1	25	10000.00	
910	f	delivered	unpaid		2025-10-26 12:38:40.798895+03:30	2025-10-26 12:47:04.454139+03:30	16	34	4	17	10000.00	
902	f	delivered	unpaid		2025-10-25 14:09:29.172028+03:30	2025-10-25 14:25:52.330674+03:30	16	34	1	17	10000.00	
899	f	delivered	unpaid	2 فقره چک برای ارسال هست برای اهواز	2025-10-25 12:26:40.21702+03:30	2025-10-25 14:55:32.475033+03:30	55	34	4	56	5000.00	
901	f	delivered	unpaid	بازار جعفری دالان ۴ جنوبی پلاک ۱۴۷	2025-10-25 13:52:24.774766+03:30	2025-10-25 14:59:51.509143+03:30	150	34	1	51	5000.00	
906	f	delivered	unpaid		2025-10-25 18:19:19.1286+03:30	2025-10-25 18:19:30.90383+03:30	24	34	4	25	40000.00	
914	f	delivered	unpaid		2025-10-26 14:23:48.743339+03:30	2025-10-26 15:18:54.267839+03:30	16	34	1	17	10000.00	
912	f	collected	unpaid		2025-10-26 13:42:59.845773+03:30	2025-10-26 13:49:35.943752+03:30	170	34	4	31	10000.00	
907	f	delivered	unpaid		2025-10-25 18:20:00.310161+03:30	2025-10-25 18:24:27.596619+03:30	24	34	1	25	50000.00	
922	f	delivered	unpaid		2025-10-27 10:54:54.315552+03:30	2025-10-27 11:07:37.937767+03:30	87	34	1	67	5000.00	
909	f	delivered	unpaid		2025-10-26 11:06:16.022705+03:30	2025-10-26 11:26:59.970418+03:30	75	34	1	61	5000.00	
908	f	delivered	unpaid		2025-10-26 10:29:27.488202+03:30	2025-10-26 12:36:04.499881+03:30	167	34	1	88	5000.00	
919	f	delivered	unpaid		2025-10-26 17:50:39.62832+03:30	2025-10-26 17:58:15.369884+03:30	24	34	4	25	45000.00	
911	f	delivered	unpaid		2025-10-26 13:39:35.772218+03:30	2025-10-26 14:22:36.865763+03:30	169	34	4	31	5000.00	
916	f	delivered	unpaid		2025-10-26 15:52:45.318816+03:30	2025-10-26 16:09:06.535814+03:30	25	34	4	33	25000.00	
913	f	delivered	unpaid		2025-10-26 14:15:52.624304+03:30	2025-10-26 14:45:39.560625+03:30	51	34	1	44	10000.00	
926	f	delivered	unpaid		2025-10-27 13:23:00.183324+03:30	2025-10-27 13:33:53.974026+03:30	136	34	4	82	5000.00	
917	f	pending	unpaid		2025-10-26 16:29:02.435437+03:30	2025-10-26 16:29:02.465315+03:30	50	\N	1	53	5000.00	
918	f	delivered	unpaid		2025-10-26 17:49:28.234071+03:30	2025-10-26 17:49:44.171785+03:30	24	34	1	25	20000.00	
923	f	delivered	unpaid		2025-10-27 12:41:17.927977+03:30	2025-10-27 13:04:15.685144+03:30	16	34	4	17	15000.00	
921	f	delivered	unpaid		2025-10-27 10:23:02.252216+03:30	2025-10-27 10:57:26.196789+03:30	140	34	1	76	10000.00	
920	f	delivered	unpaid		2025-10-27 09:14:23.29392+03:30	2025-10-27 13:05:12.698009+03:30	16	34	1	17	5000.00	
925	f	delivered	unpaid		2025-10-27 13:09:20.835529+03:30	2025-10-27 13:34:02.161512+03:30	50	34	1	53	5000.00	
924	f	delivered	unpaid		2025-10-27 12:41:30.222064+03:30	2025-10-27 13:03:01.670727+03:30	16	34	1	17	5000.00	
929	f	delivered	unpaid		2025-10-27 15:30:23.851323+03:30	2025-10-27 15:50:54.666017+03:30	16	34	4	17	5000.00	
928	f	delivered	unpaid		2025-10-27 14:34:25.652645+03:30	2025-10-27 14:48:45.959488+03:30	140	34	1	76	5000.00	
930	f	delivered	unpaid		2025-10-27 15:32:22.844972+03:30	2025-10-27 16:00:42.637978+03:30	36	34	1	39	10000.00	
927	f	delivered	unpaid		2025-10-27 14:31:55.708223+03:30	2025-10-27 15:41:13.760925+03:30	171	34	1	70	5000.00	
931	f	delivered	unpaid		2025-10-27 16:12:21.700391+03:30	2025-10-27 16:20:36.129122+03:30	74	34	4	45	5000.00	
932	f	delivered	unpaid		2025-10-27 17:02:24.237644+03:30	2025-10-27 17:02:41.562597+03:30	25	34	1	33	20000.00	
933	f	delivered	unpaid		2025-10-27 17:02:37.458253+03:30	2025-10-27 17:08:48.030048+03:30	25	34	4	33	20000.00	
935	f	delivered	unpaid		2025-10-27 17:40:24.880055+03:30	2025-10-27 18:48:18.052797+03:30	24	34	4	25	40000.00	
934	f	delivered	unpaid		2025-10-27 17:37:18.430373+03:30	2025-10-27 18:48:25.54429+03:30	24	34	1	25	15000.00	
936	f	delivered	unpaid		2025-10-28 12:55:58.665948+03:30	2025-10-28 13:05:35.796678+03:30	127	34	1	76	10000.00	
937	f	delivered	unpaid		2025-10-28 13:02:44.627787+03:30	2025-10-28 14:03:26.112814+03:30	16	34	1	17	20000.00	
938	f	delivered	unpaid		2025-10-28 13:02:57.173113+03:30	2025-10-28 13:31:13.727648+03:30	16	34	4	17	5000.00	
940	f	delivered	unpaid		2025-10-28 15:43:28.287936+03:30	2025-10-28 15:49:06.286898+03:30	173	34	1	89	5000.00	
941	f	delivered	unpaid		2025-10-28 15:55:30.666459+03:30	2025-10-28 16:03:56.978917+03:30	51	34	1	44	10000.00	
939	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-10-28 14:26:07.333109+03:30	2025-10-28 14:59:44.313033+03:30	28	34	1	36	5000.00	
952	f	delivered	unpaid		2025-10-29 16:02:42.870551+03:30	2025-10-29 16:38:09.676589+03:30	41	34	1	42	5000.00	
942	f	delivered	unpaid		2025-10-28 15:59:22.273925+03:30	2025-10-28 16:13:39.147122+03:30	27	34	4	35	5000.00	
951	f	delivered	unpaid		2025-10-29 15:33:24.342542+03:30	2025-10-29 16:38:14.926832+03:30	16	34	1	17	20000.00	
953	f	delivered	unpaid		2025-10-29 16:24:09.583268+03:30	2025-10-29 16:38:18.445635+03:30	174	34	1	90	15000.00	
945	f	delivered	unpaid		2025-10-28 16:09:26.370367+03:30	2025-10-28 16:23:08.734282+03:30	22	34	1	29	5000.00	
944	f	delivered	unpaid		2025-10-28 16:04:11.112403+03:30	2025-10-28 16:23:25.206947+03:30	22	34	1	29	5000.00	
943	f	delivered	unpaid		2025-10-28 16:04:00.483606+03:30	2025-10-28 16:31:55.501713+03:30	38	34	1	40	5000.00	
963	f	delivered	unpaid		2025-10-30 13:27:26.010873+03:30	2025-10-30 13:40:39.130815+03:30	177	34	4	89	5000.00	
954	f	delivered	unpaid		2025-10-29 16:28:10.947372+03:30	2025-10-29 16:49:18.100752+03:30	27	34	4	35	5000.00	
947	f	delivered	unpaid		2025-10-28 17:30:17.215834+03:30	2025-10-28 17:30:42.239076+03:30	24	34	4	25	35000.00	
955	f	delivered	unpaid		2025-10-29 16:38:02.5725+03:30	2025-10-29 16:50:02.590714+03:30	22	34	1	29	5000.00	
946	f	delivered	unpaid		2025-10-28 17:29:09.647016+03:30	2025-10-28 17:30:48.238742+03:30	24	34	1	25	30000.00	
948	f	delivered	unpaid		2025-10-29 12:57:40.559389+03:30	2025-10-29 13:09:12.0566+03:30	74	34	1	45	5000.00	
949	f	delivered	unpaid		2025-10-29 13:07:16.887839+03:30	2025-10-29 13:42:49.211929+03:30	127	34	1	76	5000.00	
950	f	delivered	unpaid		2025-10-29 13:53:20.436763+03:30	2025-10-29 14:05:27.425261+03:30	127	34	1	76	5000.00	
956	f	delivered	unpaid		2025-10-29 18:15:41.049854+03:30	2025-10-29 18:17:46.424292+03:30	24	34	1	25	5000.00	
971	f	delivered	unpaid		2025-11-01 12:13:00.393123+03:30	2025-11-01 12:35:37.848957+03:30	127	34	1	76	5000.00	
957	f	delivered	unpaid		2025-10-29 18:16:27.109354+03:30	2025-10-29 18:18:01.144371+03:30	24	34	4	25	25000.00	
964	f	delivered	unpaid		2025-10-30 13:29:51.42937+03:30	2025-10-30 13:52:06.963504+03:30	38	34	1	40	10000.00	
958	f	delivered	unpaid		2025-10-30 12:14:24.86163+03:30	2025-10-30 12:28:24.044165+03:30	175	34	4	31	5000.00	
970	f	delivered	unpaid		2025-11-01 12:06:26.508287+03:30	2025-11-01 12:35:59.021097+03:30	97	34	1	73	10000.00	
966	f	delivered	unpaid		2025-10-30 13:54:17.090204+03:30	2025-10-30 13:54:44.556965+03:30	25	34	1	33	30000.00	
960	f	collected	unpaid		2025-10-30 12:51:15.296442+03:30	2025-10-30 12:52:58.964013+03:30	16	34	4	17	5000.00	
959	f	collected	unpaid		2025-10-30 12:50:50.187104+03:30	2025-10-30 12:58:09.021587+03:30	16	34	4	17	5000.00	
961	f	collected	unpaid		2025-10-30 12:52:58.869817+03:30	2025-10-30 12:58:15.27104+03:30	16	34	4	17	5000.00	
962	f	delivered	unpaid		2025-10-30 12:53:31.706304+03:30	2025-10-30 13:24:43.601426+03:30	16	34	4	17	5000.00	
965	f	delivered	unpaid		2025-10-30 13:41:24.264606+03:30	2025-10-30 14:21:49.430988+03:30	178	34	1	70	5000.00	
967	f	delivered	unpaid		2025-10-30 14:15:01.084343+03:30	2025-10-30 14:34:00.711725+03:30	38	34	1	40	5000.00	
968	f	delivered	unpaid		2025-10-30 14:53:02.942667+03:30	2025-10-30 15:00:15.096187+03:30	24	34	1	25	20000.00	
969	f	delivered	unpaid		2025-11-01 10:19:04.844591+03:30	2025-11-01 11:33:54.704229+03:30	104	34	4	77	5000.00	
972	f	delivered	unpaid		2025-11-01 13:54:41.103787+03:30	2025-11-01 14:10:25.789456+03:30	22	34	1	29	5000.00	
980	f	delivered	unpaid		2025-11-01 16:00:27.413116+03:30	2025-11-01 16:01:00.444613+03:30	180	2	3	16	15000.00	
974	f	delivered	unpaid		2025-11-01 14:32:53.987969+03:30	2025-11-01 14:33:26.820777+03:30	153	34	1	84	10000.00	
985	f	delivered	unpaid		2025-11-02 13:05:07.01491+03:30	2025-11-02 13:22:53.630267+03:30	127	34	1	76	5000.00	
984	f	delivered	unpaid		2025-11-01 19:15:07.520659+03:30	2025-11-01 19:16:04.989865+03:30	24	34	1	25	25000.00	
978	f	delivered	unpaid		2025-11-01 14:57:16.501122+03:30	2025-11-01 15:22:23.606345+03:30	157	34	4	86	10000.00	
977	f	delivered	unpaid		2025-11-01 14:57:01.140029+03:30	2025-11-01 15:22:27.384452+03:30	157	34	1	86	5000.00	
981	f	delivered	unpaid		2025-11-01 16:15:36.213304+03:30	2025-11-01 16:23:22.151747+03:30	51	34	1	44	10000.00	
976	f	delivered	unpaid		2025-11-01 14:54:46.124339+03:30	2025-11-01 15:22:38.316656+03:30	75	34	1	61	10000.00	
973	f	delivered	unpaid		2025-11-01 14:05:22.522272+03:30	2025-11-01 15:24:01.631085+03:30	100	34	1	70	5000.00	
975	f	delivered	unpaid		2025-11-01 14:41:35.612417+03:30	2025-11-01 15:25:18.011682+03:30	179	34	1	31	10000.00	
979	f	delivered	unpaid		2025-11-01 15:17:39.100554+03:30	2025-11-01 15:34:48.524087+03:30	38	34	1	40	5000.00	
982	f	delivered	unpaid		2025-11-01 16:35:31.424617+03:30	2025-11-01 16:52:04.741705+03:30	127	34	1	76	5000.00	
986	f	delivered	unpaid		2025-11-02 13:22:01.870731+03:30	2025-11-02 13:31:46.260574+03:30	38	34	4	40	5000.00	
983	f	delivered	unpaid		2025-11-01 19:14:38.114978+03:30	2025-11-01 19:16:15.033835+03:30	24	34	4	25	70000.00	
990	f	delivered	unpaid		2025-11-02 15:46:52.677185+03:30	2025-11-02 16:30:11.178053+03:30	16	34	4	17	10000.00	
991	f	delivered	unpaid		2025-11-02 16:09:01.201074+03:30	2025-11-02 17:09:31.879789+03:30	41	34	1	42	5000.00	
989	f	delivered	unpaid		2025-11-02 15:46:39.369012+03:30	2025-11-02 16:30:41.821863+03:30	16	34	1	17	25000.00	
988	f	delivered	unpaid		2025-11-02 15:38:42.575675+03:30	2025-11-02 15:50:14.059864+03:30	75	34	1	61	10000.00	
987	f	delivered	unpaid		2025-11-02 15:15:35.171714+03:30	2025-11-02 15:50:40.555891+03:30	127	34	1	76	5000.00	
994	f	delivered	unpaid		2025-11-02 18:44:09.354516+03:30	2025-11-02 18:57:37.216479+03:30	24	34	1	25	10000.00	
993	f	delivered	unpaid		2025-11-02 16:40:38.103094+03:30	2025-11-02 17:09:41.891637+03:30	127	34	1	76	10000.00	
992	f	delivered	unpaid		2025-11-02 16:31:14.495705+03:30	2025-11-02 17:10:19.976095+03:30	16	34	1	17	5000.00	
995	f	delivered	unpaid		2025-11-02 18:45:05.024381+03:30	2025-11-02 18:57:29.089733+03:30	24	34	4	25	50000.00	
998	f	delivered	unpaid		2025-11-03 14:18:25.232618+03:30	2025-11-03 14:51:59.892891+03:30	36	34	4	39	5000.00	
997	f	delivered	unpaid		2025-11-03 14:17:36.943537+03:30	2025-11-03 14:52:06.63786+03:30	36	34	1	39	5000.00	
996	f	delivered	unpaid		2025-11-03 14:09:18.795749+03:30	2025-11-03 15:29:48.260441+03:30	55	34	1	56	10000.00	
999	f	delivered	unpaid		2025-11-03 15:30:03.534317+03:30	2025-11-03 15:49:37.28959+03:30	36	34	1	39	5000.00	
1000	f	delivered	unpaid		2025-11-03 15:58:43.826772+03:30	2025-11-03 16:31:10.313988+03:30	16	34	1	17	20000.00	
1001	f	delivered	unpaid		2025-11-03 15:58:56.078442+03:30	2025-11-03 16:30:47.959501+03:30	16	34	4	17	5000.00	
1205	f	delivered	unpaid		2025-12-07 12:53:11.844668+03:30	2025-12-07 13:25:21.765663+03:30	214	108	1	113	10000.00	
1014	f	delivered	unpaid		2025-11-05 13:24:16.933706+03:30	2025-11-05 13:37:37.920673+03:30	136	34	1	82	10000.00	
1002	f	delivered	unpaid		2025-11-03 16:18:25.451141+03:30	2025-11-03 16:41:36.923156+03:30	51	34	1	44	5000.00	
1004	f	delivered	unpaid		2025-11-03 19:32:05.638475+03:30	2025-11-03 19:32:39.253616+03:30	24	34	4	25	15000.00	
1003	f	delivered	unpaid		2025-11-03 19:31:41.576497+03:30	2025-11-03 19:33:18.222989+03:30	24	34	1	25	20000.00	
1024	f	delivered	unpaid		2025-11-06 13:25:13.337945+03:30	2025-11-06 13:59:15.563359+03:30	16	34	4	17	5000.00	
1005	f	delivered	unpaid		2025-11-04 10:57:52.147351+03:30	2025-11-04 11:58:15.900434+03:30	27	34	4	35	5000.00	
1023	f	delivered	unpaid		2025-11-06 12:56:45.888394+03:30	2025-11-06 13:59:56.301745+03:30	16	34	4	17	5000.00	
1015	f	delivered	unpaid		2025-11-05 14:38:04.143038+03:30	2025-11-05 14:49:35.790915+03:30	22	34	1	29	5000.00	
1006	f	delivered	unpaid		2025-11-04 13:13:10.301445+03:30	2025-11-04 13:22:09.743879+03:30	22	34	1	29	5000.00	
1022	f	delivered	unpaid		2025-11-06 12:36:37.161746+03:30	2025-11-06 14:00:17.405229+03:30	16	34	4	17	5000.00	
1016	f	delivered	unpaid		2025-11-05 14:46:34.31413+03:30	2025-11-05 15:07:04.414921+03:30	38	34	1	40	5000.00	
1007	f	delivered	unpaid		2025-11-04 13:36:46.031752+03:30	2025-11-04 14:02:34.66809+03:30	127	34	1	76	5000.00	
1008	f	delivered	unpaid		2025-11-04 14:02:18.67202+03:30	2025-11-04 14:20:06.063013+03:30	38	34	4	40	5000.00	
1025	f	delivered	unpaid		2025-11-06 13:57:04.474909+03:30	2025-11-06 14:16:55.274161+03:30	27	34	4	35	5000.00	
1009	f	delivered	unpaid		2025-11-04 14:59:27.345601+03:30	2025-11-04 15:12:19.51757+03:30	185	34	4	31	10000.00	
1018	f	delivered	unpaid		2025-11-05 15:42:33.596002+03:30	2025-11-05 16:07:06.711215+03:30	75	34	1	61	5000.00	
1010	f	delivered	unpaid		2025-11-04 15:00:52.874473+03:30	2025-11-04 15:46:00.520615+03:30	16	34	1	17	25000.00	
1011	f	delivered	unpaid		2025-11-04 15:01:09.233947+03:30	2025-11-04 15:46:31.784236+03:30	16	34	4	17	10000.00	
1013	f	delivered	unpaid		2025-11-04 16:52:22.187006+03:30	2025-11-04 17:27:41.201998+03:30	87	34	4	67	5000.00	
1012	f	delivered	unpaid		2025-11-04 16:34:59.137103+03:30	2025-11-04 17:29:16.835418+03:30	87	34	1	67	10000.00	
1019	f	delivered	unpaid		2025-11-05 16:18:34.871053+03:30	2025-11-05 16:27:04.796744+03:30	75	34	1	61	5000.00	
1017	f	transferred_to_pakro	unpaid		2025-11-05 15:41:32.315428+03:30	2025-11-05 16:27:29.277558+03:30	16	34	1	17	5000.00	
1032	f	delivered	unpaid		2025-11-08 15:06:21.608975+03:30	2025-11-08 15:15:16.560228+03:30	92	34	1	65	5000.00	
1027	f	delivered	unpaid		2025-11-06 18:41:56.075513+03:30	2025-11-06 20:12:06.941378+03:30	24	34	4	25	45000.00	
1021	f	delivered	unpaid		2025-11-06 11:54:04.912389+03:30	2025-11-06 12:26:57.827081+03:30	22	34	1	29	5000.00	
1020	f	delivered	unpaid		2025-11-06 11:52:24.033392+03:30	2025-11-06 12:27:19.958032+03:30	22	34	1	29	5000.00	
1026	f	delivered	unpaid		2025-11-06 18:40:46.235194+03:30	2025-11-06 20:12:16.55134+03:30	24	34	1	25	50000.00	
1039	f	collected	unpaid		2025-11-08 16:33:49.804465+03:30	2025-11-08 16:41:18.531585+03:30	16	34	4	17	5000.00	
1028	f	delivered	unpaid		2025-11-08 11:47:49.568557+03:30	2025-11-08 12:06:00.446557+03:30	17	34	1	18	5000.00	
1033	f	delivered	unpaid		2025-11-08 15:17:04.402567+03:30	2025-11-08 16:03:01.730721+03:30	127	34	1	76	15000.00	
1034	f	delivered	unpaid		2025-11-08 16:01:48.534606+03:30	2025-11-08 16:20:24.762566+03:30	191	34	4	31	5000.00	
1031	f	delivered	unpaid		2025-11-08 12:37:48.356753+03:30	2025-11-08 13:09:15.479183+03:30	22	34	1	29	10000.00	
1029	f	delivered	unpaid		2025-11-08 12:10:04.931892+03:30	2025-11-08 13:09:50.584761+03:30	51	34	1	44	10000.00	
1043	f	delivered	unpaid		2025-11-08 18:30:29.076754+03:30	2025-11-08 18:31:05.739829+03:30	24	34	1	25	40000.00	
1030	f	delivered	unpaid		2025-11-08 12:24:23.256279+03:30	2025-11-08 13:39:56.75054+03:30	166	34	1	88	10000.00	
1035	f	collected	unpaid		2025-11-08 16:22:29.108863+03:30	2025-11-08 16:22:38.668293+03:30	192	34	1	99	5000.00	
1040	f	delivered	unpaid		2025-11-08 16:40:58.645049+03:30	2025-11-08 16:48:37.432756+03:30	174	34	4	90	5000.00	
1036	f	delivered	unpaid		2025-11-08 16:23:43.113272+03:30	2025-11-08 16:30:45.281564+03:30	193	34	1	99	5000.00	
1044	f	delivered	unpaid		2025-11-08 18:30:56.991016+03:30	2025-11-08 18:31:15.697019+03:30	24	34	4	25	20000.00	
1041	f	collected	unpaid		2025-11-08 16:43:40.20133+03:30	2025-11-08 16:57:49.671885+03:30	16	34	4	17	5000.00	
1037	f	delivered	unpaid		2025-11-08 16:28:06.274298+03:30	2025-11-08 16:57:59.071652+03:30	38	34	1	40	5000.00	
1042	f	delivered	unpaid		2025-11-08 16:53:57.894015+03:30	2025-11-08 17:33:39.175912+03:30	17	34	1	18	10000.00	
1038	f	delivered	unpaid		2025-11-08 16:33:33.466852+03:30	2025-11-08 17:33:45.737005+03:30	16	34	1	17	20000.00	
1051	f	pending	unpaid		2025-11-09 16:34:45.756916+03:30	2025-11-09 16:34:45.77122+03:30	16	\N	4	17	5000.00	
1045	f	delivered	unpaid		2025-11-09 10:54:22.81135+03:30	2025-11-09 12:35:38.365161+03:30	75	34	1	61	5000.00	
1048	f	delivered	unpaid		2025-11-09 15:26:48.93557+03:30	2025-11-09 15:41:04.426107+03:30	127	34	1	76	5000.00	
1046	f	delivered	unpaid		2025-11-09 11:54:25.956387+03:30	2025-11-09 12:37:01.194124+03:30	136	34	1	82	5000.00	
1047	f	delivered	unpaid		2025-11-09 15:15:00.672612+03:30	2025-11-09 15:41:08.01844+03:30	127	34	1	76	5000.00	
1050	f	delivered	unpaid		2025-11-09 16:12:46.25993+03:30	2025-11-09 17:08:23.54591+03:30	16	34	4	17	5000.00	
1049	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-11-09 16:12:23.846512+03:30	2025-11-09 17:08:41.828088+03:30	28	34	1	36	10000.00	
1056	f	delivered	unpaid		2025-11-09 19:43:25.209166+03:30	2025-11-09 19:44:08.064885+03:30	24	34	4	25	45000.00	
1052	f	delivered	unpaid		2025-11-09 16:35:37.928516+03:30	2025-11-09 17:08:02.119963+03:30	16	34	4	17	10000.00	
1055	f	delivered	unpaid		2025-11-09 19:10:24.381757+03:30	2025-11-09 19:40:35.580915+03:30	24	34	1	25	10000.00	
1054	f	delivered	unpaid		2025-11-09 18:50:32.635058+03:30	2025-11-09 18:51:41.830628+03:30	24	34	1	25	10000.00	
1053	f	delivered	unpaid		2025-11-09 17:08:55.664766+03:30	2025-11-09 17:16:01.531888+03:30	174	34	4	90	5000.00	
1057	f	delivered	unpaid	ارزش کالا یک میلیون ریال	2025-11-10 12:06:44.464124+03:30	2025-11-10 13:48:10.916612+03:30	193	34	4	99	5000.00	
1058	f	delivered	unpaid		2025-11-10 14:22:24.307188+03:30	2025-11-10 15:04:45.349023+03:30	194	34	1	70	5000.00	
1059	f	collected	unpaid		2025-11-10 14:48:16.454197+03:30	2025-11-10 15:04:41.122507+03:30	55	34	1	56	5000.00	
1061	f	delivered	unpaid		2025-11-10 15:22:00.241797+03:30	2025-11-10 15:58:05.513295+03:30	184	34	1	94	5000.00	
1060	f	delivered	unpaid		2025-11-10 14:54:35.445821+03:30	2025-11-10 16:30:04.933591+03:30	45	34	1	46	5000.00	
1063	f	confirmed	paid		2025-11-10 16:45:10.528004+03:30	2025-11-10 16:45:10.532205+03:30	25	\N	5	33	0.00	تیپاکس
1064	f	confirmed	paid		2025-11-10 16:46:34.961686+03:30	2025-11-10 16:46:34.966807+03:30	25	\N	5	33	0.00	تیپاکس
1065	f	confirmed	paid		2025-11-10 16:47:37.061792+03:30	2025-11-10 16:47:37.068403+03:30	174	\N	5	90	0.00	تیپاکس
1062	f	delivered	unpaid		2025-11-10 16:44:45.676902+03:30	2025-11-10 16:53:28.617132+03:30	25	34	1	33	15000.00	
1524	f	delivered	unpaid		2026-02-03 16:43:08.877119+03:30	2026-02-03 17:29:15.812331+03:30	249	116	1	134	45000.00	
1067	f	delivered	unpaid		2025-11-10 17:09:21.008183+03:30	2025-11-10 17:09:40.168351+03:30	2	2	5	2	10000.00	tipox
1068	f	confirmed	paid		2025-11-10 17:17:45.108667+03:30	2025-11-10 17:17:45.114665+03:30	25	\N	5	33	0.00	تیپاکس
1069	f	confirmed	paid		2025-11-10 17:20:06.562003+03:30	2025-11-10 17:20:06.564708+03:30	96	\N	5	34	0.00	تیپاکس
1066	f	delivered	unpaid		2025-11-10 17:06:53.481353+03:30	2025-11-10 17:25:11.179599+03:30	38	2	1	40	5000.00	
1070	f	delivered	unpaid		2025-11-10 17:24:33.695597+03:30	2025-11-10 17:47:34.526401+03:30	172	34	1	89	5000.00	
1071	f	delivered	unpaid		2025-11-10 19:12:59.025653+03:30	2025-11-10 19:13:29.920096+03:30	24	34	1	25	25000.00	
1072	f	confirmed	paid		2025-11-10 19:14:54.320445+03:30	2025-11-10 19:14:54.324653+03:30	96	\N	5	34	0.00	تیپاکس
1073	f	confirmed	paid		2025-11-10 19:15:35.051326+03:30	2025-11-10 19:15:35.053828+03:30	24	\N	5	25	0.00	تیپاکس
1074	f	delivered	unpaid		2025-11-11 09:42:59.735258+03:30	2025-11-11 09:43:37.409554+03:30	6	2	4	2	10000.00	
1083	f	delivered	unpaid		2025-11-11 15:47:30.15377+03:30	2025-11-11 15:53:27.265119+03:30	51	34	4	44	5000.00	
1090	f	delivered	unpaid		2025-11-12 13:32:16.519632+03:30	2025-11-12 14:05:20.661486+03:30	196	34	4	96	5000.00	
1075	f	delivered	unpaid		2025-11-11 12:11:35.703153+03:30	2025-11-11 12:25:19.625878+03:30	17	34	4	18	5000.00	
1080	f	delivered	unpaid		2025-11-11 15:34:56.143204+03:30	2025-11-11 16:02:54.275539+03:30	140	34	1	76	5000.00	
1076	f	delivered	unpaid		2025-11-11 12:20:09.179239+03:30	2025-11-11 12:34:50.760437+03:30	27	34	1	35	5000.00	
1077	f	delivered	unpaid		2025-11-11 13:29:47.171684+03:30	2025-11-11 13:45:26.159819+03:30	193	34	1	99	5000.00	
1079	f	delivered	unpaid		2025-11-11 14:18:55.756439+03:30	2025-11-11 14:38:17.359984+03:30	38	34	1	40	10000.00	
1081	f	delivered	unpaid		2025-11-11 15:43:34.900108+03:30	2025-11-11 16:30:39.019696+03:30	16	34	1	17	20000.00	
1078	f	delivered	unpaid		2025-11-11 14:14:15.622755+03:30	2025-11-11 15:09:18.478571+03:30	127	34	1	76	20000.00	
1082	f	delivered	unpaid		2025-11-11 15:43:46.217678+03:30	2025-11-11 16:31:37.447575+03:30	16	34	4	17	5000.00	
1084	f	delivered	unpaid		2025-11-11 16:13:37.489252+03:30	2025-11-11 16:44:43.701062+03:30	36	34	1	39	5000.00	
1085	f	delivered	unpaid		2025-11-11 17:04:22.213951+03:30	2025-11-11 17:09:23.760305+03:30	25	34	4	33	10000.00	
1109	f	pending	unpaid		2025-11-19 12:26:54.254623+03:30	2025-11-19 12:26:54.262579+03:30	75	\N	1	61	10000.00	
1086	f	delivered	unpaid		2025-11-11 18:37:22.615519+03:30	2025-11-11 18:37:47.23616+03:30	24	34	1	25	20000.00	
1093	f	delivered	unpaid		2025-11-12 15:30:25.048193+03:30	2025-11-12 15:35:27.052804+03:30	197	34	1	105	5000.00	
1087	f	delivered	unpaid		2025-11-11 18:38:05.067845+03:30	2025-11-11 18:38:34.020573+03:30	24	34	4	25	30000.00	
1098	f	delivered	unpaid		2025-11-12 19:21:08.026797+03:30	2025-11-12 19:22:39.660479+03:30	24	34	1	25	10000.00	
1088	f	delivered	unpaid		2025-11-12 09:50:36.781827+03:30	2025-11-12 11:06:14.58069+03:30	36	34	1	39	5000.00	
1089	f	delivered	unpaid		2025-11-12 12:25:43.086147+03:30	2025-11-12 12:41:15.171312+03:30	87	34	1	67	5000.00	
1103	f	delivered	unpaid		2025-11-13 12:43:58.35212+03:30	2025-11-13 12:49:44.278188+03:30	202	34	1	79	10000.00	
1095	f	delivered	unpaid	تیپاکس	2025-11-12 16:21:12.11109+03:30	2025-11-12 16:26:32.957316+03:30	174	34	4	90	5000.00	
1097	f	delivered	unpaid		2025-11-12 19:20:29.668675+03:30	2025-11-12 19:22:46.629069+03:30	24	34	4	25	15000.00	
1094	f	delivered	unpaid		2025-11-12 16:01:55.224518+03:30	2025-11-12 16:26:38.387589+03:30	51	34	1	44	10000.00	
1091	f	delivered	unpaid	دالان چهارم جنوبی پلاک ۱۴۷	2025-11-12 15:22:37.034466+03:30	2025-11-12 16:26:48.367306+03:30	150	34	1	51	10000.00	
1092	f	delivered	unpaid		2025-11-12 15:28:00.216408+03:30	2025-11-12 17:08:59.377935+03:30	16	34	1	17	10000.00	
1096	f	delivered	unpaid		2025-11-12 16:54:20.775218+03:30	2025-11-12 17:24:45.406082+03:30	17	34	1	18	10000.00	
1099	f	delivered	unpaid		2025-11-13 11:26:43.771495+03:30	2025-11-13 11:32:05.435071+03:30	136	34	1	82	5000.00	
1100	f	delivered	unpaid		2025-11-13 11:44:33.523148+03:30	2025-11-13 12:04:56.803717+03:30	74	34	1	45	5000.00	
1110	f	pending	unpaid		2025-11-19 12:27:27.070341+03:30	2025-11-19 12:27:27.07912+03:30	75	\N	4	61	15000.00	
1104	f	delivered	unpaid		2025-11-13 12:46:50.457116+03:30	2025-11-13 12:59:33.494856+03:30	203	34	4	31	5000.00	
1101	f	delivered	unpaid		2025-11-13 12:18:47.806985+03:30	2025-11-13 12:35:14.234438+03:30	193	34	4	99	5000.00	
1102	f	pending	unpaid		2025-11-13 12:39:47.476976+03:30	2025-11-13 12:39:47.486354+03:30	200	\N	1	79	10000.00	
1105	f	delivered	unpaid		2025-11-13 12:55:29.976583+03:30	2025-11-13 13:10:27.903084+03:30	27	34	1	35	5000.00	
1106	f	collected	unpaid		2025-11-13 13:40:20.511919+03:30	2025-11-13 13:46:48.167506+03:30	205	34	4	107	5000.00	
1107	f	delivered	unpaid		2025-11-13 13:57:14.509554+03:30	2025-11-13 14:02:10.886189+03:30	207	34	4	91	10000.00	
1108	f	pending	unpaid		2025-11-15 12:30:06.871767+03:30	2025-11-15 12:30:06.902314+03:30	38	\N	1	40	15000.00	
1111	f	delivered	unpaid		2025-11-23 12:34:48.912345+03:30	2025-11-23 13:04:05.556042+03:30	141	108	1	76	5000.00	
1113	f	delivered	unpaid		2025-11-23 14:31:15.793062+03:30	2025-11-23 14:39:12.501135+03:30	38	108	1	40	5000.00	
1112	f	delivered	unpaid		2025-11-23 13:20:48.127732+03:30	2025-11-23 13:34:05.616447+03:30	75	108	1	61	10000.00	
1117	f	delivered	unpaid		2025-11-25 13:24:46.558977+03:30	2025-11-25 13:40:04.596663+03:30	140	108	1	76	5000.00	
1116	f	delivered	unpaid		2025-11-23 16:05:40.860267+03:30	2025-11-23 16:22:01.838728+03:30	16	108	4	17	5000.00	
1115	f	delivered	unpaid		2025-11-23 15:56:26.39412+03:30	2025-11-23 16:22:08.901541+03:30	16	108	4	17	5000.00	
1114	f	delivered	unpaid		2025-11-23 15:56:10.810211+03:30	2025-11-23 16:22:16.609604+03:30	16	108	1	17	20000.00	
1119	f	delivered	unpaid		2025-11-25 14:44:15.035516+03:30	2025-11-25 14:56:28.84276+03:30	24	108	1	25	15000.00	
1118	f	delivered	unpaid		2025-11-25 14:41:11.982592+03:30	2025-11-25 14:57:46.54653+03:30	24	108	4	25	50000.00	
1120	f	delivered	unpaid		2025-11-25 15:22:10.372447+03:30	2025-11-25 16:44:08.410606+03:30	16	108	1	17	10000.00	
1121	f	delivered	unpaid		2025-11-25 16:10:30.957433+03:30	2025-11-25 16:48:57.255972+03:30	51	108	4	44	5000.00	
1122	f	delivered	unpaid		2025-11-26 11:28:30.345031+03:30	2025-11-26 11:49:53.440838+03:30	183	108	4	94	5000.00	
1123	f	delivered	unpaid		2025-11-26 11:45:49.665392+03:30	2025-11-26 11:49:07.598295+03:30	74	108	1	45	5000.00	
1124	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-11-26 14:37:13.75649+03:30	2025-11-26 15:25:51.832765+03:30	28	108	1	36	5000.00	
1127	f	delivered	unpaid		2025-11-26 16:00:59.925831+03:30	2025-11-26 16:17:45.338172+03:30	141	108	1	76	5000.00	
1128	f	delivered	unpaid		2025-11-26 16:04:10.093346+03:30	2025-11-26 16:31:46.407539+03:30	27	108	1	35	5000.00	
1126	f	delivered	unpaid		2025-11-26 15:42:38.165146+03:30	2025-11-26 16:32:41.991775+03:30	51	108	1	44	5000.00	
1125	f	delivered	unpaid		2025-11-26 15:04:03.398212+03:30	2025-11-26 16:33:55.800431+03:30	17	108	1	18	10000.00	
1141	f	delivered	unpaid		2025-11-29 15:24:53.013838+03:30	2025-11-29 15:46:45.973632+03:30	16	108	1	17	10000.00	
1129	f	delivered	unpaid		2025-11-26 16:34:45.296014+03:30	2025-11-26 16:48:38.932049+03:30	36	108	1	39	5000.00	
1140	f	delivered	unpaid		2025-11-29 15:24:37.669902+03:30	2025-11-29 15:46:55.340176+03:30	16	108	4	17	25000.00	
1130	f	delivered	unpaid		2025-11-27 11:58:01.430927+03:30	2025-11-27 12:06:45.799711+03:30	75	108	1	61	5000.00	
1150	f	delivered	unpaid		2025-11-30 16:27:45.181078+03:30	2025-11-30 17:52:18.262681+03:30	55	108	1	56	5000.00	
1527	f	delivered	unpaid		2026-02-05 11:34:57.262087+03:30	2026-02-05 12:20:58.206833+03:30	216	116	1	115	5000.00	
1131	f	delivered	unpaid		2025-11-27 12:44:22.211802+03:30	2025-11-27 13:37:14.479639+03:30	16	108	1	17	5000.00	
1142	f	delivered	unpaid		2025-11-29 15:54:20.789131+03:30	2025-11-29 16:16:00.707615+03:30	27	108	4	35	5000.00	
1132	f	delivered	unpaid		2025-11-27 13:24:45.987063+03:30	2025-11-27 14:27:24.40478+03:30	27	108	4	35	70000.00	
1134	f	delivered	unpaid		2025-11-27 14:07:11.458586+03:30	2025-11-27 14:37:58.428403+03:30	183	108	4	94	10000.00	
1139	f	delivered	unpaid		2025-11-29 15:23:31.291225+03:30	2025-11-29 16:16:28.075568+03:30	51	108	4	44	10000.00	
1133	f	delivered	unpaid	راسته آهنگران پلاک ۱۹	2025-11-27 14:02:20.487845+03:30	2025-11-27 14:59:46.142432+03:30	209	108	1	110	10000.00	
1135	f	delivered	unpaid		2025-11-29 12:17:37.954121+03:30	2025-11-29 12:20:16.802549+03:30	24	108	4	25	35000.00	
1143	f	delivered	unpaid		2025-11-29 16:08:43.596633+03:30	2025-11-29 16:57:42.751301+03:30	41	108	1	42	5000.00	
1136	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-11-29 12:39:32.380598+03:30	2025-11-29 13:51:36.86417+03:30	28	108	1	36	5000.00	
1159	f	delivered	unpaid		2025-12-01 16:06:20.438921+03:30	2025-12-01 16:07:53.604821+03:30	210	108	1	111	5000.00	
1137	f	delivered	unpaid		2025-11-29 14:24:24.478599+03:30	2025-11-29 14:40:32.552068+03:30	140	108	1	76	5000.00	
1138	f	delivered	unpaid		2025-11-29 14:33:23.900382+03:30	2025-11-29 15:00:11.467008+03:30	141	108	1	76	10000.00	
1151	f	delivered	unpaid		2025-12-01 12:57:03.22067+03:30	2025-12-01 13:20:07.924666+03:30	193	108	1	99	5000.00	
1164	f	delivered	unpaid		2025-12-01 16:39:16.85858+03:30	2025-12-01 17:09:44.938608+03:30	74	108	4	45	5000.00	
1152	f	delivered	unpaid		2025-12-01 13:17:16.696313+03:30	2025-12-01 14:04:34.166961+03:30	157	108	4	86	20000.00	
1144	f	delivered	unpaid		2025-11-30 10:12:20.100922+03:30	2025-11-30 12:49:06.83957+03:30	75	108	4	61	10000.00	
1146	f	delivered	unpaid		2025-11-30 12:22:28.910748+03:30	2025-11-30 12:52:24.638705+03:30	22	108	1	29	5000.00	
1157	f	delivered	unpaid		2025-12-01 15:46:32.064129+03:30	2025-12-01 16:08:36.00641+03:30	25	108	1	33	10000.00	
1145	f	delivered	unpaid		2025-11-30 12:00:07.503135+03:30	2025-11-30 13:20:51.324096+03:30	16	108	1	17	35000.00	
1147	f	delivered	unpaid		2025-11-30 15:28:47.430105+03:30	2025-11-30 16:13:07.609915+03:30	16	108	1	17	10000.00	
1158	f	delivered	unpaid		2025-12-01 16:06:08.065479+03:30	2025-12-01 16:22:19.943192+03:30	27	108	4	35	5000.00	
1148	f	delivered	unpaid		2025-11-30 15:45:25.751187+03:30	2025-11-30 16:18:13.517141+03:30	56	108	4	44	15000.00	
1153	f	delivered	unpaid		2025-12-01 14:26:18.293375+03:30	2025-12-01 14:31:40.489853+03:30	51	108	1	44	5000.00	
1149	f	delivered	unpaid		2025-11-30 15:50:44.676442+03:30	2025-11-30 16:34:07.180023+03:30	19	108	1	20	10000.00	
1154	f	delivered	unpaid		2025-12-01 14:29:42.661003+03:30	2025-12-01 14:47:08.766083+03:30	50	108	1	53	5000.00	
1155	f	delivered	unpaid		2025-12-01 14:42:35.673345+03:30	2025-12-01 15:10:46.431943+03:30	51	108	4	44	5000.00	
1156	f	delivered	unpaid		2025-12-01 15:19:30.855379+03:30	2025-12-01 15:51:11.15165+03:30	19	108	1	20	20000.00	
1166	f	delivered	unpaid		2025-12-02 11:15:57.920341+03:30	2025-12-02 11:50:24.617894+03:30	98	108	1	74	5000.00	
1162	f	collected	unpaid		2025-12-01 16:27:38.523325+03:30	2025-12-01 16:29:48.267902+03:30	92	108	1	65	5000.00	
1161	f	collected	unpaid		2025-12-01 16:27:37.599591+03:30	2025-12-01 16:29:58.32745+03:30	92	108	1	65	5000.00	
1160	f	collected	unpaid		2025-12-01 16:27:37.181282+03:30	2025-12-01 16:30:12.538126+03:30	92	108	1	65	5000.00	
1163	f	delivered	unpaid		2025-12-01 16:27:38.781223+03:30	2025-12-01 16:35:46.861273+03:30	92	108	1	65	5000.00	
1165	f	delivered	unpaid	کرمانشاه. رستمی	2025-12-01 16:48:48.522682+03:30	2025-12-01 17:04:52.303205+03:30	199	108	1	79	5000.00	
1168	f	delivered	unpaid		2025-12-02 13:51:34.531144+03:30	2025-12-02 14:31:41.255645+03:30	27	108	4	35	5000.00	
1170	f	delivered	unpaid		2025-12-02 14:53:17.210835+03:30	2025-12-02 15:27:14.076059+03:30	16	108	4	17	5000.00	
1169	f	delivered	unpaid		2025-12-02 14:53:06.447014+03:30	2025-12-02 15:27:35.742236+03:30	16	108	1	17	5000.00	
1167	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-12-02 13:45:30.860182+03:30	2025-12-02 15:28:00.905954+03:30	28	108	1	36	10000.00	
1171	f	delivered	unpaid		2025-12-02 14:53:53.284035+03:30	2025-12-02 15:39:57.392448+03:30	45	108	1	46	5000.00	
1172	f	delivered	unpaid		2025-12-02 15:44:40.493059+03:30	2025-12-02 16:25:41.75644+03:30	140	108	1	76	5000.00	
1174	f	delivered	unpaid		2025-12-02 16:35:20.226957+03:30	2025-12-02 16:47:14.178258+03:30	27	108	4	35	10000.00	
1176	f	delivered	unpaid		2025-12-02 17:07:13.811112+03:30	2025-12-02 18:09:30.04392+03:30	212	108	1	70	10000.00	
1173	f	delivered	unpaid		2025-12-02 16:28:42.525569+03:30	2025-12-02 16:47:24.431363+03:30	74	108	4	45	5000.00	
1175	f	delivered	unpaid		2025-12-02 16:35:24.103112+03:30	2025-12-02 16:58:29.190351+03:30	211	108	1	111	70000.00	
1178	f	delivered	unpaid		2025-12-03 14:03:59.68335+03:30	2025-12-03 15:32:42.110039+03:30	36	108	1	39	15000.00	
1177	f	delivered	unpaid		2025-12-03 13:39:49.575722+03:30	2025-12-03 14:32:44.600024+03:30	45	108	1	46	5000.00	
1181	f	delivered	unpaid		2025-12-03 14:46:09.002125+03:30	2025-12-03 14:47:51.489985+03:30	213	108	1	112	5000.00	
1179	f	delivered	unpaid		2025-12-03 14:26:59.387031+03:30	2025-12-03 15:32:15.954316+03:30	92	108	1	65	5000.00	
1182	f	delivered	unpaid		2025-12-03 14:54:18.223216+03:30	2025-12-03 16:31:50.690682+03:30	55	108	4	56	10000.00	
1180	f	delivered	unpaid		2025-12-03 14:31:09.048208+03:30	2025-12-03 16:32:10.772564+03:30	16	108	4	17	5000.00	
1183	f	delivered	unpaid		2025-12-03 15:48:32.453907+03:30	2025-12-03 16:43:58.658769+03:30	140	108	1	76	5000.00	
1185	f	delivered	unpaid		2025-12-03 16:23:56.874643+03:30	2025-12-03 16:43:48.525231+03:30	25	108	1	33	5000.00	
1184	f	delivered	unpaid		2025-12-03 15:53:33.00911+03:30	2025-12-03 16:46:14.733312+03:30	56	108	4	44	5000.00	
1186	f	delivered	unpaid		2025-12-03 16:24:18.270892+03:30	2025-12-03 16:53:18.528734+03:30	25	108	4	33	15000.00	
1187	f	delivered	unpaid		2025-12-04 12:14:36.356101+03:30	2025-12-04 13:37:33.19002+03:30	45	108	1	46	5000.00	
1188	f	delivered	unpaid		2025-12-04 13:22:33.742734+03:30	2025-12-04 13:58:24.826117+03:30	150	108	1	51	5000.00	
1189	f	delivered	unpaid		2025-12-04 13:43:02.814925+03:30	2025-12-04 16:07:12.553243+03:30	128	108	1	70	10000.00	
1190	f	delivered	unpaid		2025-12-06 12:30:13.267925+03:30	2025-12-06 13:30:41.703658+03:30	140	108	1	76	5000.00	
1191	f	delivered	unpaid		2025-12-06 14:00:04.707363+03:30	2025-12-06 15:47:09.248087+03:30	166	108	4	88	5000.00	
1521	f	delivered	unpaid		2026-02-03 12:40:29.271871+03:30	2026-02-03 13:28:22.986444+03:30	16	116	4	17	5000.00	
1192	f	delivered	unpaid		2025-12-06 14:06:19.384495+03:30	2025-12-06 14:31:14.998083+03:30	136	108	1	82	10000.00	
1204	f	delivered	unpaid		2025-12-07 12:51:08.736661+03:30	2025-12-07 13:24:58.779736+03:30	38	108	1	40	5000.00	
1206	f	delivered	unpaid		2025-12-07 13:44:15.678163+03:30	2025-12-07 14:30:31.667743+03:30	217	108	1	115	15000.00	
1203	f	delivered	unpaid	خرم آباد خانم حیدری	2025-12-07 11:32:06.821127+03:30	2025-12-07 14:36:51.082278+03:30	198	108	5	79	5000.00	ماهک
1197	f	delivered	unpaid		2025-12-06 15:05:52.20589+03:30	2025-12-06 15:45:37.486328+03:30	16	108	1	17	5000.00	
1196	f	delivered	unpaid		2025-12-06 14:40:06.946855+03:30	2025-12-06 15:45:44.080887+03:30	16	108	4	17	10000.00	
1195	f	delivered	unpaid		2025-12-06 14:39:54.322774+03:30	2025-12-06 15:46:13.917066+03:30	16	108	1	17	20000.00	
1214	f	delivered	unpaid		2025-12-07 15:38:31.197978+03:30	2025-12-07 17:17:45.128744+03:30	16	108	4	17	5000.00	
1218	f	delivered	unpaid		2025-12-07 16:51:47.110145+03:30	2025-12-07 17:32:49.00893+03:30	25	108	4	33	10000.00	
1194	f	delivered	unpaid		2025-12-06 14:35:08.689674+03:30	2025-12-06 16:08:12.20828+03:30	27	108	4	35	5000.00	
1199	f	delivered	unpaid		2025-12-06 15:42:41.361835+03:30	2025-12-06 16:25:40.843324+03:30	140	108	1	76	20000.00	
1230	f	delivered	unpaid		2025-12-09 13:06:37.963743+03:30	2025-12-09 13:21:02.685604+03:30	218	116	1	114	5000.00	
1198	f	delivered	unpaid		2025-12-06 15:30:45.501198+03:30	2025-12-06 16:36:33.113168+03:30	17	108	1	18	10000.00	
1193	f	delivered	unpaid		2025-12-06 14:20:57.906323+03:30	2025-12-06 16:36:50.430156+03:30	150	108	1	51	5000.00	
1201	f	delivered	unpaid		2025-12-06 15:55:01.978724+03:30	2025-12-06 16:41:12.56959+03:30	75	108	1	61	20000.00	
1200	f	delivered	unpaid		2025-12-06 15:50:27.004668+03:30	2025-12-06 16:42:47.223652+03:30	136	108	1	82	10000.00	
1217	f	delivered	unpaid		2025-12-07 16:51:33.08388+03:30	2025-12-07 17:33:23.046887+03:30	25	108	1	33	5000.00	
1207	f	delivered	unpaid		2025-12-07 13:52:30.136401+03:30	2025-12-07 15:48:29.67242+03:30	55	108	1	56	10000.00	
1212	f	delivered	unpaid		2025-12-07 15:22:22.170265+03:30	2025-12-07 15:49:16.175743+03:30	45	108	1	46	5000.00	
1210	f	delivered	unpaid		2025-12-07 15:04:49.523442+03:30	2025-12-07 15:49:35.616387+03:30	16	108	4	17	5000.00	
1209	f	delivered	unpaid		2025-12-07 15:04:25.036515+03:30	2025-12-07 15:50:20.173073+03:30	16	108	1	17	5000.00	
1215	f	collected	unpaid		2025-12-07 16:02:19.915757+03:30	2025-12-07 16:13:13.03197+03:30	51	108	4	44	5000.00	
1211	f	delivered	unpaid		2025-12-07 15:07:18.257237+03:30	2025-12-07 16:13:29.398218+03:30	75	108	1	61	10000.00	
1219	f	delivered	unpaid		2025-12-08 12:39:30.061558+03:30	2025-12-08 13:01:33.215586+03:30	214	108	1	113	5000.00	
1208	f	delivered	unpaid		2025-12-07 14:45:40.455723+03:30	2025-12-07 16:14:09.259177+03:30	27	108	1	35	5000.00	
1213	f	delivered	unpaid		2025-12-07 15:29:06.127801+03:30	2025-12-07 16:31:38.107819+03:30	36	108	1	39	20000.00	
1229	f	delivered	unpaid		2025-12-09 13:02:00.546814+03:30	2025-12-09 13:21:09.818288+03:30	141	116	1	76	10000.00	
1216	f	delivered	unpaid		2025-12-07 16:03:13.820381+03:30	2025-12-07 16:40:03.486016+03:30	27	108	4	35	5000.00	
1225	f	delivered	unpaid		2025-12-08 16:32:32.740859+03:30	2025-12-08 17:01:51.950677+03:30	74	108	4	45	5000.00	
1226	f	delivered	unpaid		2025-12-08 16:35:19.623368+03:30	2025-12-08 17:02:05.982433+03:30	19	108	1	20	10000.00	
1220	f	delivered	unpaid		2025-12-08 13:23:09.013447+03:30	2025-12-08 13:39:55.015022+03:30	74	108	4	45	5000.00	
1223	f	pending	unpaid		2025-12-08 13:47:53.566551+03:30	2025-12-08 13:47:53.573618+03:30	27	\N	4	35	5000.00	
1224	f	delivered	unpaid		2025-12-08 13:57:54.780262+03:30	2025-12-08 14:09:02.18542+03:30	150	108	1	51	5000.00	
1222	f	delivered	unpaid		2025-12-08 13:36:48.576216+03:30	2025-12-08 14:50:34.586399+03:30	98	108	1	74	5000.00	
1227	f	delivered	unpaid		2025-12-08 17:28:31.638547+03:30	2025-12-08 18:23:16.087987+03:30	166	108	1	88	5000.00	
1221	f	delivered	unpaid		2025-12-08 13:36:09.986117+03:30	2025-12-08 15:15:30.101188+03:30	166	108	4	88	5000.00	
1231	f	delivered	unpaid	بازار مفید همکف پلاک ۶	2025-12-09 13:18:49.136391+03:30	2025-12-09 13:37:09.294393+03:30	218	116	1	114	5000.00	
1228	f	delivered	unpaid		2025-12-09 11:49:24.17461+03:30	2025-12-09 12:04:58.21063+03:30	143	108	1	76	5000.00	
1232	f	delivered	unpaid		2025-12-09 13:28:50.658524+03:30	2025-12-09 13:37:23.348581+03:30	36	116	1	39	5000.00	
1235	f	delivered	unpaid		2025-12-09 14:24:13.987956+03:30	2025-12-09 14:26:34.022301+03:30	40	116	4	41	5000.00	
1234	f	delivered	unpaid		2025-12-09 14:02:31.844738+03:30	2025-12-09 14:13:56.976539+03:30	183	116	1	94	5000.00	
1233	f	delivered	unpaid		2025-12-09 13:40:39.030766+03:30	2025-12-09 14:14:01.538303+03:30	219	116	1	68	10000.00	
1237	f	delivered	unpaid		2025-12-09 15:30:16.300532+03:30	2025-12-09 15:51:21.882583+03:30	25	116	4	33	15000.00	
1236	f	delivered	unpaid		2025-12-09 15:29:57.772793+03:30	2025-12-09 15:59:55.203012+03:30	25	116	1	33	10000.00	
1238	f	delivered	unpaid		2025-12-09 16:23:50.200566+03:30	2025-12-09 16:38:00.974373+03:30	17	116	1	18	10000.00	
1239	f	delivered	unpaid		2025-12-09 16:47:07.46766+03:30	2025-12-09 17:09:54.648693+03:30	40	116	4	41	5000.00	
1242	f	delivered	unpaid		2025-12-10 13:27:09.006935+03:30	2025-12-10 13:56:30.094496+03:30	27	116	4	35	10000.00	
1240	f	delivered	unpaid		2025-12-09 17:03:02.269726+03:30	2025-12-09 17:58:58.685715+03:30	16	116	1	17	5000.00	
1241	f	delivered	unpaid		2025-12-09 17:03:16.651946+03:30	2025-12-09 18:00:06.615078+03:30	16	116	4	17	10000.00	
1245	f	delivered	unpaid		2025-12-10 13:53:31.91069+03:30	2025-12-10 13:55:31.920589+03:30	40	116	4	41	5000.00	
1244	f	delivered	unpaid		2025-12-10 13:47:26.882801+03:30	2025-12-10 14:14:10.670487+03:30	27	116	1	35	5000.00	
1243	f	delivered	unpaid	بازار مفید همکف پلاک  پلاک ۶	2025-12-10 13:28:07.257823+03:30	2025-12-10 13:56:00.390411+03:30	218	116	4	114	5000.00	
1246	f	delivered	unpaid		2025-12-10 14:19:14.273348+03:30	2025-12-10 14:54:33.929176+03:30	150	116	1	51	5000.00	
1247	f	delivered	unpaid		2025-12-10 15:56:44.132701+03:30	2025-12-10 16:06:19.797399+03:30	51	116	1	44	15000.00	
1248	f	delivered	unpaid		2025-12-10 16:04:53.713852+03:30	2025-12-10 16:44:18.818796+03:30	127	116	1	76	10000.00	
1251	f	delivered	unpaid		2025-12-10 16:25:31.06124+03:30	2025-12-10 16:44:10.437482+03:30	25	116	1	33	20000.00	
1250	f	delivered	unpaid		2025-12-10 16:10:20.489063+03:30	2025-12-10 17:25:40.849561+03:30	16	116	4	17	10000.00	
1249	f	delivered	unpaid		2025-12-10 16:10:01.27462+03:30	2025-12-10 17:14:40.506084+03:30	16	116	1	17	10000.00	
1252	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-12-11 10:55:02.117151+03:30	2025-12-11 11:44:24.001954+03:30	28	116	1	36	10000.00	
1253	f	delivered	unpaid		2025-12-11 12:09:02.530197+03:30	2025-12-11 12:40:01.685098+03:30	75	116	1	61	10000.00	
1254	f	delivered	unpaid		2025-12-11 12:44:55.50431+03:30	2025-12-11 13:10:32.247791+03:30	16	116	1	17	5000.00	
1256	f	delivered	unpaid		2025-12-11 13:22:52.40143+03:30	2025-12-11 13:51:45.273139+03:30	16	116	4	17	5000.00	
1257	f	delivered	unpaid		2025-12-11 13:36:13.778572+03:30	2025-12-11 13:56:41.344957+03:30	27	116	1	35	10000.00	
1255	f	delivered	unpaid		2025-12-11 13:00:12.54074+03:30	2025-12-11 13:51:06.543675+03:30	166	116	1	88	5000.00	
1258	f	delivered	unpaid		2025-12-11 13:50:30.026344+03:30	2025-12-11 13:56:31.940636+03:30	27	116	4	35	5000.00	
1525	f	delivered	unpaid		2026-02-03 16:53:09.631162+03:30	2026-02-03 17:48:56.598412+03:30	247	116	1	30	5000.00	
1269	f	delivered	unpaid		2025-12-13 16:21:10.00235+03:30	2025-12-13 16:39:38.50713+03:30	16	116	4	17	15000.00	
1279	f	delivered	unpaid		2025-12-14 15:47:56.563214+03:30	2025-12-15 12:45:11.053245+03:30	25	116	1	33	40000.00	
1267	f	delivered	unpaid		2025-12-13 15:59:10.789094+03:30	2025-12-13 16:41:21.794988+03:30	98	116	1	74	5000.00	
1260	f	delivered	unpaid		2025-12-13 11:56:37.523623+03:30	2025-12-13 12:21:52.584497+03:30	38	116	1	40	5000.00	
1526	f	delivered	unpaid		2026-02-05 09:54:28.076939+03:30	2026-02-05 11:04:23.445858+03:30	246	116	1	132	5000.00	
1268	f	delivered	unpaid		2025-12-13 16:12:50.468722+03:30	2025-12-13 16:52:01.331086+03:30	51	116	4	44	10000.00	
1261	f	delivered	unpaid		2025-12-13 12:40:54.162233+03:30	2025-12-13 13:01:50.799948+03:30	97	116	4	73	5000.00	
1271	f	delivered	unpaid		2025-12-13 16:30:58.898324+03:30	2025-12-13 17:13:13.21414+03:30	25	116	1	33	10000.00	
1280	f	delivered	unpaid		2025-12-14 15:48:25.230519+03:30	2025-12-14 16:22:51.214074+03:30	25	116	4	33	35000.00	
1265	f	delivered	unpaid		2025-12-13 13:16:06.078186+03:30	2025-12-13 13:41:51.295587+03:30	16	116	1	17	5000.00	
1262	f	delivered	unpaid		2025-12-13 12:51:03.098087+03:30	2025-12-13 13:42:36.784927+03:30	45	116	1	46	5000.00	
1277	f	delivered	unpaid		2025-12-14 15:16:18.851227+03:30	2025-12-14 16:25:13.024403+03:30	16	116	4	17	5000.00	
1259	f	delivered	unpaid		2025-12-11 16:10:46.490991+03:30	2025-12-13 13:43:18.579223+03:30	166	116	1	88	5000.00	
1264	f	delivered	unpaid		2025-12-13 13:15:50.0053+03:30	2025-12-13 14:29:39.007314+03:30	16	116	4	17	10000.00	
1263	f	delivered	unpaid		2025-12-13 13:10:45.554342+03:30	2025-12-13 14:59:53.959408+03:30	38	116	1	40	5000.00	
1272	f	delivered	unpaid		2025-12-14 11:17:28.696021+03:30	2025-12-14 11:46:47.570275+03:30	20	116	4	22	10000.00	
1266	f	delivered	unpaid		2025-12-13 15:17:50.165055+03:30	2025-12-13 15:29:59.549354+03:30	36	116	1	39	5000.00	
1273	f	delivered	unpaid		2025-12-14 11:23:47.122727+03:30	2025-12-14 12:28:51.862099+03:30	204	116	5	106	5000.00	اداره پست
1274	f	delivered	unpaid		2025-12-14 14:09:51.817409+03:30	2025-12-14 14:37:45.835618+03:30	38	116	4	40	5000.00	
1270	f	delivered	unpaid		2025-12-13 16:22:18.10365+03:30	2025-12-13 16:39:22.571201+03:30	16	116	4	17	5000.00	
1281	f	delivered	unpaid		2025-12-14 16:16:57.39271+03:30	2025-12-14 16:41:41.812584+03:30	75	116	1	61	5000.00	
1288	f	delivered	unpaid		2025-12-15 12:59:58.570258+03:30	2025-12-15 13:14:24.079341+03:30	51	116	1	44	5000.00	
1278	f	delivered	unpaid		2025-12-14 15:24:04.276062+03:30	2025-12-14 15:30:10.308023+03:30	51	116	1	44	5000.00	
1275	f	delivered	unpaid		2025-12-14 14:59:27.841939+03:30	2025-12-14 15:30:46.409859+03:30	38	116	1	40	5000.00	
1276	f	delivered	unpaid		2025-12-14 15:16:08.227285+03:30	2025-12-14 16:07:03.076487+03:30	16	116	1	17	20000.00	
1286	f	collected	unpaid		2025-12-14 17:06:25.77337+03:30	2025-12-14 17:16:17.449153+03:30	20	116	1	22	5000.00	
1284	f	delivered	unpaid		2025-12-14 17:00:55.248635+03:30	2025-12-14 17:32:44.285914+03:30	25	116	1	33	15000.00	
1282	f	delivered	unpaid		2025-12-14 16:26:47.514617+03:30	2025-12-14 17:32:58.808442+03:30	97	116	1	73	15000.00	
1289	f	collected	unpaid		2025-12-15 14:27:05.190611+03:30	2025-12-15 14:33:11.177748+03:30	221	116	1	117	10000.00	
1285	f	delivered	unpaid		2025-12-14 17:04:42.077275+03:30	2025-12-14 18:18:15.648766+03:30	55	116	1	56	5000.00	
1283	f	delivered	unpaid		2025-12-14 16:56:17.969068+03:30	2025-12-14 18:18:57.420358+03:30	41	116	1	42	5000.00	
1287	f	delivered	unpaid		2025-12-15 12:11:01.528528+03:30	2025-12-15 12:35:27.821701+03:30	27	116	4	35	5000.00	
1290	f	delivered	unpaid		2025-12-15 14:30:21.826229+03:30	2025-12-15 14:47:01.96264+03:30	222	116	1	117	5000.00	
1291	f	delivered	unpaid		2025-12-15 14:33:28.727593+03:30	2025-12-15 14:50:57.606653+03:30	17	116	1	18	10000.00	
1296	f	delivered	unpaid		2025-12-15 16:09:36.057511+03:30	2025-12-15 16:29:12.938447+03:30	223	116	1	119	15000.00	
1292	f	delivered	unpaid		2025-12-15 15:39:41.29399+03:30	2025-12-15 15:50:11.916046+03:30	25	116	1	33	15000.00	
1295	f	delivered	unpaid		2025-12-15 15:59:41.186644+03:30	2025-12-15 16:29:44.82672+03:30	20	116	1	22	5000.00	
1302	f	delivered	unpaid		2025-12-16 12:47:12.121879+03:30	2025-12-16 13:21:30.343105+03:30	127	116	1	76	5000.00	
1298	f	collected	unpaid		2025-12-15 16:33:00.421279+03:30	2025-12-15 16:46:06.114857+03:30	150	116	1	51	10000.00	
1301	f	delivered	unpaid		2025-12-16 12:23:40.869608+03:30	2025-12-16 13:21:48.597387+03:30	127	116	1	76	5000.00	
1294	f	delivered	unpaid		2025-12-15 15:45:09.586496+03:30	2025-12-15 17:28:57.05358+03:30	16	116	4	17	10000.00	
1299	f	delivered	unpaid		2025-12-15 17:51:05.154331+03:30	2025-12-16 11:00:06.031158+03:30	225	116	1	117	5000.00	
1293	f	delivered	unpaid		2025-12-15 15:45:00.225607+03:30	2025-12-15 17:29:34.225039+03:30	16	116	1	17	15000.00	
1300	f	delivered	unpaid		2025-12-16 10:21:03.574245+03:30	2025-12-16 11:05:36.596802+03:30	216	116	1	115	5000.00	
1297	f	delivered	unpaid		2025-12-15 16:12:48.256895+03:30	2025-12-15 17:49:54.048801+03:30	224	116	1	118	5000.00	
1303	f	delivered	unpaid		2025-12-16 13:10:23.384322+03:30	2025-12-16 13:33:23.167834+03:30	204	116	1	106	10000.00	
1306	f	delivered	unpaid		2025-12-16 14:26:00.996255+03:30	2025-12-16 14:34:25.107743+03:30	40	116	1	41	5000.00	
1305	f	delivered	unpaid		2025-12-16 14:20:08.430906+03:30	2025-12-16 14:35:19.716917+03:30	183	116	1	94	5000.00	
1304	f	delivered	unpaid		2025-12-16 13:52:43.41969+03:30	2025-12-16 14:35:29.232519+03:30	214	116	1	113	5000.00	
1307	f	delivered	unpaid		2025-12-16 15:00:39.832412+03:30	2025-12-16 15:20:36.150965+03:30	40	116	1	41	5000.00	
1308	f	delivered	unpaid		2025-12-16 15:12:59.4579+03:30	2025-12-16 16:13:26.051404+03:30	16	116	4	17	20000.00	
1311	f	delivered	unpaid		2025-12-16 16:02:11.402989+03:30	2025-12-16 16:41:28.777792+03:30	38	116	1	40	10000.00	
1310	f	delivered	unpaid		2025-12-16 15:41:34.876841+03:30	2025-12-16 16:42:26.057197+03:30	141	116	1	76	5000.00	
1315	f	delivered	unpaid		2025-12-16 16:50:50.140969+03:30	2025-12-16 17:07:14.07481+03:30	227	116	1	118	110000.00	
1314	f	delivered	unpaid		2025-12-16 16:45:49.378973+03:30	2025-12-16 17:08:57.957505+03:30	141	116	1	76	5000.00	
1313	f	delivered	unpaid		2025-12-16 16:27:05.298347+03:30	2025-12-16 17:09:26.804677+03:30	40	116	4	41	5000.00	
1312	f	delivered	unpaid		2025-12-16 16:15:21.014979+03:30	2025-12-16 17:10:01.195939+03:30	51	116	1	44	10000.00	
1309	f	delivered	unpaid		2025-12-16 15:29:33.828923+03:30	2025-12-16 17:10:31.604962+03:30	140	116	1	76	5000.00	
1316	f	delivered	unpaid		2025-12-16 16:54:38.185502+03:30	2025-12-16 17:26:52.5929+03:30	25	116	1	33	5000.00	
1317	f	delivered	unpaid		2025-12-17 10:56:00.151444+03:30	2025-12-17 11:02:05.231895+03:30	38	116	4	40	5000.00	
1318	f	delivered	unpaid		2025-12-17 11:34:36.035109+03:30	2025-12-17 12:13:56.042867+03:30	204	116	1	106	5000.00	
1319	f	delivered	unpaid		2025-12-17 14:00:04.591104+03:30	2025-12-17 14:51:12.738547+03:30	214	116	1	113	15000.00	
1320	f	delivered	unpaid		2025-12-17 14:53:43.355019+03:30	2025-12-17 15:43:33.890503+03:30	20	116	1	22	15000.00	
1520	f	delivered	unpaid		2026-02-03 12:40:16.522211+03:30	2026-02-03 13:44:39.36738+03:30	16	116	1	17	5000.00	
1322	f	delivered	unpaid		2025-12-17 15:53:25.141702+03:30	2025-12-17 16:01:55.5281+03:30	97	116	4	73	5000.00	
1325	f	delivered	unpaid		2025-12-17 16:02:23.708911+03:30	2025-12-17 16:33:52.982282+03:30	209	116	1	110	15000.00	
1321	f	delivered	unpaid		2025-12-17 15:47:36.779094+03:30	2025-12-17 16:34:17.68918+03:30	20	116	1	22	5000.00	
1336	f	delivered	unpaid		2025-12-18 12:41:35.424906+03:30	2025-12-18 12:52:24.839753+03:30	219	116	1	68	10000.00	
1324	f	delivered	unpaid		2025-12-17 16:02:05.580597+03:30	2025-12-17 17:10:22.872843+03:30	16	116	4	17	5000.00	
1323	f	delivered	unpaid		2025-12-17 16:01:53.099025+03:30	2025-12-17 17:10:56.313574+03:30	16	116	1	17	10000.00	
1335	f	delivered	unpaid		2025-12-18 12:37:35.991214+03:30	2025-12-18 12:52:46.467269+03:30	51	116	1	44	5000.00	
1327	f	delivered	unpaid		2025-12-17 16:53:28.246722+03:30	2025-12-17 17:25:55.319192+03:30	74	116	4	45	5000.00	
1343	f	delivered	unpaid		2025-12-20 11:46:41.076756+03:30	2025-12-20 12:12:38.419629+03:30	38	116	1	40	15000.00	
1326	f	delivered	unpaid		2025-12-17 16:37:06.150389+03:30	2025-12-17 17:26:02.436198+03:30	25	116	1	33	5000.00	
1333	f	delivered	unpaid		2025-12-18 12:17:33.200249+03:30	2025-12-18 12:53:21.584272+03:30	223	2	1	119	5000.00	
1350	f	delivered	unpaid		2025-12-21 13:35:39.083914+03:30	2025-12-21 14:10:16.099534+03:30	38	116	1	40	15000.00	
1329	f	delivered	unpaid		2025-12-17 19:24:02.722862+03:30	2025-12-17 23:37:07.630282+03:30	24	116	4	25	5000.00	
1328	f	delivered	unpaid		2025-12-17 19:22:56.122845+03:30	2025-12-17 23:37:15.339919+03:30	24	116	4	25	30000.00	
1344	f	delivered	unpaid		2025-12-20 12:01:56.117933+03:30	2025-12-20 12:26:42.834237+03:30	217	116	1	115	110000.00	
1330	f	delivered	unpaid		2025-12-18 09:27:52.106849+03:30	2025-12-18 10:15:11.063475+03:30	204	116	1	106	5000.00	
1338	f	delivered	unpaid		2025-12-18 13:22:22.435356+03:30	2025-12-18 13:48:29.191523+03:30	157	116	1	86	5000.00	
1331	f	delivered	unpaid		2025-12-18 11:24:52.779903+03:30	2025-12-18 11:48:30.910342+03:30	219	116	1	68	5000.00	
1332	f	delivered	unpaid		2025-12-18 11:28:40.718314+03:30	2025-12-18 12:17:19.000059+03:30	16	116	4	17	5000.00	
1337	f	delivered	unpaid		2025-12-18 12:55:33.53934+03:30	2025-12-18 13:58:00.609038+03:30	38	116	4	40	5000.00	
1334	f	delivered	unpaid		2025-12-18 12:32:06.350748+03:30	2025-12-18 13:58:24.554369+03:30	157	116	4	86	5000.00	
1351	f	delivered	unpaid		2025-12-21 13:46:37.985951+03:30	2025-12-21 14:19:06.291676+03:30	214	116	1	113	10000.00	
1339	f	delivered	unpaid		2025-12-18 14:18:41.697324+03:30	2025-12-18 14:29:48.252335+03:30	230	116	1	121	10000.00	
1340	f	delivered	unpaid		2025-12-18 14:35:50.988167+03:30	2025-12-18 14:43:35.534815+03:30	24	116	4	25	15000.00	
1346	f	delivered	unpaid		2025-12-20 13:30:42.707571+03:30	2025-12-20 13:34:50.059425+03:30	157	116	1	86	5000.00	
1345	f	delivered	unpaid		2025-12-20 12:41:02.265872+03:30	2025-12-20 13:52:11.767518+03:30	157	116	4	86	20000.00	
1341	f	delivered	unpaid		2025-12-20 10:35:06.446561+03:30	2025-12-20 10:49:58.155887+03:30	74	116	1	45	5000.00	
1342	f	delivered	unpaid		2025-12-20 10:44:47.600402+03:30	2025-12-20 11:04:48.913086+03:30	197	116	1	105	10000.00	
1357	f	delivered	unpaid		2025-12-22 12:07:23.16398+03:30	2025-12-22 12:53:59.165252+03:30	231	116	1	122	10000.00	
1347	f	delivered	unpaid		2025-12-20 13:56:20.461413+03:30	2025-12-20 14:12:58.839005+03:30	38	116	1	40	10000.00	
1348	f	delivered	unpaid		2025-12-21 12:32:04.884493+03:30	2025-12-21 12:58:28.048605+03:30	209	116	1	110	10000.00	
1349	f	delivered	unpaid		2025-12-21 12:41:05.528779+03:30	2025-12-21 13:21:46.580658+03:30	219	116	1	68	5000.00	
1354	f	delivered	unpaid		2025-12-21 15:19:39.058006+03:30	2025-12-21 15:34:28.038693+03:30	98	116	1	74	5000.00	
1352	f	delivered	unpaid		2025-12-21 14:49:06.74997+03:30	2025-12-21 15:34:36.959171+03:30	41	116	1	42	5000.00	
1353	f	delivered	unpaid		2025-12-21 15:11:22.828536+03:30	2025-12-21 15:49:58.958541+03:30	38	116	1	40	5000.00	
1355	f	collected	unpaid		2025-12-21 16:03:34.76742+03:30	2025-12-21 16:14:41.648962+03:30	197	116	1	105	10000.00	
1358	f	delivered	unpaid		2025-12-22 13:28:35.246363+03:30	2025-12-22 13:58:46.21766+03:30	136	116	1	82	5000.00	
1356	f	delivered	unpaid		2025-12-21 16:12:00.716347+03:30	2025-12-21 16:34:35.792544+03:30	197	116	1	105	10000.00	
1362	f	delivered	unpaid		2025-12-22 15:13:47.780458+03:30	2025-12-22 15:42:24.840065+03:30	193	116	1	99	5000.00	
1365	f	delivered	unpaid		2025-12-23 11:04:26.320181+03:30	2025-12-23 11:24:55.828757+03:30	209	116	1	110	5000.00	
1360	f	delivered	unpaid		2025-12-22 14:14:43.167058+03:30	2025-12-22 14:21:24.068694+03:30	16	116	1	17	5000.00	
1361	f	delivered	unpaid		2025-12-22 14:47:52.471491+03:30	2025-12-22 15:42:39.158074+03:30	17	116	1	18	5000.00	
1359	f	delivered	unpaid		2025-12-22 13:53:31.823994+03:30	2025-12-22 14:31:38.365733+03:30	234	116	1	123	5000.00	
1363	f	delivered	unpaid		2025-12-22 15:36:01.610432+03:30	2025-12-22 15:47:50.52282+03:30	40	116	1	41	5000.00	
1368	f	delivered	unpaid		2025-12-23 15:20:54.290834+03:30	2025-12-23 15:44:13.35014+03:30	150	116	1	51	5000.00	
1364	f	delivered	unpaid	چاپار	2025-12-22 16:41:04.938997+03:30	2025-12-22 16:47:05.677993+03:30	87	116	1	67	10000.00	
1366	f	delivered	unpaid		2025-12-23 12:21:50.549783+03:30	2025-12-23 13:03:19.031429+03:30	209	116	1	110	5000.00	
1367	f	delivered	unpaid		2025-12-23 13:35:19.374699+03:30	2025-12-23 13:53:06.296141+03:30	231	116	1	122	20000.00	
1369	f	delivered	unpaid		2025-12-23 15:57:07.262202+03:30	2025-12-23 16:18:55.99225+03:30	16	116	1	17	10000.00	
1371	f	delivered	unpaid		2025-12-23 16:13:35.212248+03:30	2025-12-23 16:43:09.770103+03:30	40	116	1	41	5000.00	
1373	f	delivered	unpaid		2025-12-23 16:26:48.585432+03:30	2025-12-23 16:42:46.046001+03:30	51	116	1	44	15000.00	
1372	f	delivered	unpaid		2025-12-23 16:26:25.750806+03:30	2025-12-23 16:42:58.461217+03:30	36	116	1	39	5000.00	
1375	f	delivered	unpaid		2025-12-23 16:28:47.989652+03:30	2025-12-23 17:42:39.406095+03:30	16	116	4	17	5000.00	
1370	f	delivered	unpaid		2025-12-23 16:05:10.158286+03:30	2025-12-23 17:11:04.803081+03:30	209	116	1	110	5000.00	
1374	f	delivered	unpaid		2025-12-23 16:28:34.594089+03:30	2025-12-23 17:32:03.725846+03:30	16	116	1	17	5000.00	
1376	f	delivered	unpaid		2025-12-24 11:19:03.46967+03:30	2025-12-24 11:33:06.690499+03:30	216	116	1	115	20000.00	
1377	f	delivered	unpaid		2025-12-24 12:20:49.827552+03:30	2025-12-24 12:51:31.346826+03:30	235	116	1	70	5000.00	
1378	f	delivered	unpaid		2025-12-24 14:55:21.384531+03:30	2025-12-24 15:37:11.898977+03:30	50	116	1	53	5000.00	
1380	f	delivered	unpaid		2025-12-24 16:32:18.331013+03:30	2025-12-24 17:25:04.43828+03:30	40	116	1	41	5000.00	
1379	f	delivered	unpaid		2025-12-24 16:31:04.364284+03:30	2025-12-24 17:52:47.17261+03:30	140	116	1	76	10000.00	
1381	f	delivered	unpaid		2025-12-25 09:50:44.729762+03:30	2025-12-25 10:46:13.445684+03:30	236	116	1	70	5000.00	
1382	f	delivered	unpaid		2025-12-25 10:22:14.894337+03:30	2025-12-25 11:27:14.911667+03:30	237	116	1	30	10000.00	
1384	f	delivered	unpaid		2025-12-25 11:41:20.214082+03:30	2025-12-25 12:57:31.995602+03:30	16	116	4	17	10000.00	
1385	f	delivered	unpaid		2025-12-25 12:31:11.188826+03:30	2025-12-25 13:06:08.589245+03:30	25	116	1	33	10000.00	
1383	f	delivered	unpaid		2025-12-25 11:41:10.485229+03:30	2025-12-25 12:31:17.003099+03:30	16	116	1	17	10000.00	
1399	f	pending	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-12-27 15:11:45.138328+03:30	2025-12-27 15:11:45.145592+03:30	28	\N	1	36	5000.00	
1400	f	pending	unpaid		2025-12-27 16:09:44.548984+03:30	2025-12-27 16:09:44.560231+03:30	223	\N	1	119	25000.00	
1401	f	pending	unpaid		2025-12-27 16:11:42.003388+03:30	2025-12-27 16:11:42.01924+03:30	92	\N	1	65	10000.00	
1388	f	delivered	unpaid		2025-12-25 13:02:07.495055+03:30	2025-12-25 13:27:20.327991+03:30	51	116	1	44	5000.00	
1387	f	delivered	unpaid	مجموعا دو بسته بزرگ و دو بسته کوچک\nبسته های بزرگ چاپار و بسته های کوچک تیپاکس	2025-12-25 12:39:30.523889+03:30	2025-12-25 13:37:07.58638+03:30	209	116	1	110	20000.00	
1417	f	collected	unpaid		2025-12-29 10:23:35.91884+03:30	2025-12-29 10:32:52.98675+03:30	233	116	1	123	5000.00	
1386	f	delivered	unpaid		2025-12-25 12:38:20.736057+03:30	2025-12-25 13:37:45.458225+03:30	209	116	1	110	10000.00	
1391	f	delivered	unpaid		2025-12-25 13:33:53.102932+03:30	2025-12-25 13:58:13.304228+03:30	219	116	4	68	10000.00	
1398	f	delivered	unpaid		2025-12-27 15:01:03.383457+03:30	2025-12-27 16:34:28.71202+03:30	16	124	4	17	5000.00	
1390	f	delivered	unpaid		2025-12-25 13:17:01.927152+03:30	2025-12-25 13:58:41.660911+03:30	193	116	4	99	5000.00	
1397	f	delivered	unpaid		2025-12-27 15:00:49.941625+03:30	2025-12-27 16:35:24.651584+03:30	16	124	1	17	15000.00	
1389	f	delivered	unpaid		2025-12-25 13:16:25.957533+03:30	2025-12-25 13:59:10.772152+03:30	193	116	1	99	5000.00	
1392	f	collected	unpaid		2025-12-25 14:16:24.261264+03:30	2025-12-25 14:24:59.510347+03:30	51	116	4	44	10000.00	
1393	f	delivered	unpaid		2025-12-25 14:17:44.798971+03:30	2025-12-25 14:31:40.369273+03:30	51	116	4	44	10000.00	
1402	f	delivered	unpaid		2025-12-27 16:23:33.000631+03:30	2025-12-27 17:39:13.989841+03:30	16	116	4	17	5000.00	
1394	f	delivered	unpaid		2025-12-27 13:14:22.770565+03:30	2025-12-27 14:23:46.905916+03:30	36	116	1	39	15000.00	
1411	f	collected	unpaid		2025-12-28 14:59:24.915353+03:30	2025-12-28 15:25:28.99751+03:30	238	116	1	84	5000.00	
1395	f	collected	unpaid		2025-12-27 14:24:49.119463+03:30	2025-12-27 14:25:36.872227+03:30	214	124	1	113	5000.00	
1403	f	delivered	unpaid		2025-12-27 17:03:46.388673+03:30	2025-12-27 17:46:57.268746+03:30	27	116	4	35	5000.00	
1396	f	collected	unpaid		2025-12-27 14:57:45.719082+03:30	2025-12-27 15:10:08.921481+03:30	27	124	1	35	5000.00	
1404	f	collected	unpaid		2025-12-28 09:55:42.339216+03:30	2025-12-28 10:16:15.404709+03:30	223	124	1	119	15000.00	
1405	f	collected	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2025-12-28 10:23:29.129378+03:30	2025-12-28 10:39:58.477237+03:30	28	116	1	36	10000.00	
1418	f	delivered	unpaid		2025-12-29 10:25:14.20745+03:30	2025-12-29 11:14:09.2412+03:30	55	116	1	56	5000.00	
1407	f	delivered	unpaid		2025-12-28 11:12:32.655337+03:30	2025-12-28 11:42:19.298007+03:30	25	116	4	33	10000.00	
1406	f	collected	unpaid		2025-12-28 11:10:41.009779+03:30	2025-12-28 12:16:48.969364+03:30	233	116	1	123	5000.00	
1410	f	collected	unpaid		2025-12-28 14:17:54.760828+03:30	2025-12-28 14:21:50.492822+03:30	214	124	1	113	10000.00	
1409	f	delivered	unpaid		2025-12-28 14:15:04.247684+03:30	2025-12-28 14:48:33.418282+03:30	27	116	4	35	5000.00	
1419	f	collected	unpaid		2025-12-29 12:15:23.937256+03:30	2025-12-29 12:25:13.336607+03:30	223	116	1	119	5000.00	
1416	f	delivered	unpaid		2025-12-28 16:10:51.639873+03:30	2025-12-28 16:23:55.204934+03:30	228	116	4	121	5000.00	
1415	f	delivered	unpaid		2025-12-28 16:04:35.026851+03:30	2025-12-28 16:24:23.122365+03:30	204	116	4	106	15000.00	
1412	f	delivered	unpaid		2025-12-28 15:09:21.526754+03:30	2025-12-28 16:25:41.900931+03:30	51	116	4	44	15000.00	
1413	f	delivered	unpaid		2025-12-28 15:31:59.487792+03:30	2025-12-28 16:41:05.844669+03:30	16	116	4	17	5000.00	
1414	f	delivered	unpaid		2025-12-28 15:39:57.913455+03:30	2025-12-28 16:48:07.471172+03:30	231	116	1	122	5000.00	
1408	f	delivered	unpaid		2025-12-28 12:22:07.684599+03:30	2025-12-28 16:54:35.961033+03:30	98	116	1	74	5000.00	
1429	f	delivered	unpaid		2026-01-04 15:30:58.912453+03:30	2026-01-04 16:03:05.631836+03:30	51	116	1	44	10000.00	
1421	f	delivered	unpaid		2025-12-29 13:07:06.22312+03:30	2025-12-29 13:17:08.091599+03:30	219	116	1	68	10000.00	
1422	f	delivered	unpaid		2025-12-29 13:17:40.051946+03:30	2025-12-29 13:18:40.901304+03:30	193	116	4	99	5000.00	
1425	f	delivered	unpaid	دلگشا منفی ۳ پلاک ۴۸	2026-01-04 12:58:41.479708+03:30	2026-01-04 13:12:28.865596+03:30	240	124	1	128	10000.00	
1420	f	delivered	unpaid		2025-12-29 12:38:02.664597+03:30	2025-12-29 13:19:12.963096+03:30	40	116	4	41	5000.00	
1423	f	collected	unpaid		2026-01-04 11:21:03.103922+03:30	2026-01-04 11:40:51.285903+03:30	231	116	1	122	5000.00	
1426	f	delivered	unpaid		2026-01-04 13:02:39.583288+03:30	2026-01-04 13:19:09.635919+03:30	16	116	4	17	5000.00	
1424	f	delivered	unpaid		2026-01-04 12:25:06.669985+03:30	2026-01-04 13:31:42.99128+03:30	239	116	1	127	10000.00	
1430	f	delivered	unpaid		2026-01-04 15:53:44.665355+03:30	2026-01-04 16:16:42.63184+03:30	223	116	1	119	5000.00	
1428	f	delivered	unpaid		2026-01-04 15:02:20.475341+03:30	2026-01-04 15:35:11.512577+03:30	25	116	4	33	15000.00	
1431	f	pending	unpaid		2026-01-04 16:26:45.924334+03:30	2026-01-04 16:26:45.933045+03:30	241	\N	1	118	10000.00	
1432	f	delivered	unpaid		2026-01-05 11:08:01.127324+03:30	2026-01-05 12:05:34.816892+03:30	38	116	4	40	5000.00	
1435	f	delivered	unpaid		2026-01-05 12:47:25.606944+03:30	2026-01-05 12:50:30.252268+03:30	38	124	1	40	10000.00	
1427	f	delivered	unpaid	لطفا یه جعبه برای ارسال ۱ عدد عینک با پست	2026-01-04 13:41:02.735809+03:30	2026-01-05 11:42:05.515925+03:30	209	116	5	110	5000.00	پست
1436	f	delivered	unpaid		2026-01-05 15:31:54.028038+03:30	2026-01-05 16:16:48.715218+03:30	16	116	4	17	5000.00	
1433	f	delivered	unpaid		2026-01-05 12:16:53.670258+03:30	2026-01-05 12:51:25.501175+03:30	219	116	1	68	5000.00	
1434	f	delivered	unpaid		2026-01-05 12:37:04.582289+03:30	2026-01-05 13:02:30.266173+03:30	40	116	4	41	5000.00	
1438	f	collected	unpaid		2026-01-05 16:57:22.322253+03:30	2026-01-05 17:10:35.101975+03:30	17	116	1	18	10000.00	
1437	f	delivered	unpaid		2026-01-05 15:59:48.155971+03:30	2026-01-05 16:27:04.905402+03:30	74	116	1	45	5000.00	
1439	f	delivered	unpaid		2026-01-06 11:13:25.165713+03:30	2026-01-06 11:32:15.72486+03:30	219	116	4	68	15000.00	
1440	f	delivered	unpaid		2026-01-07 10:24:23.723606+03:30	2026-01-07 12:46:03.845242+03:30	166	116	4	88	5000.00	
1441	f	delivered	unpaid		2026-01-08 09:34:44.806624+03:30	2026-01-08 11:54:11.730781+03:30	16	116	1	17	5000.00	
1442	f	delivered	unpaid		2026-01-08 13:20:04.7661+03:30	2026-01-08 14:47:14.630441+03:30	209	116	1	110	10000.00	
1443	f	collected	unpaid		2026-01-11 10:50:32.640141+03:30	2026-01-18 13:32:08.254658+03:30	55	116	1	56	5000.00	
1444	f	delivered	unpaid		2026-01-18 14:41:37.818757+03:30	2026-01-18 14:51:23.648838+03:30	216	116	1	115	10000.00	
1445	f	delivered	unpaid		2026-01-18 14:49:11.572519+03:30	2026-01-18 15:26:41.255166+03:30	16	116	4	17	5000.00	
1446	f	delivered	unpaid		2026-01-18 15:38:32.919265+03:30	2026-01-18 15:50:36.262017+03:30	244	116	1	130	15000.00	
1469	f	delivered	unpaid		2026-01-26 13:51:51.477982+03:30	2026-01-26 14:17:09.323115+03:30	98	116	1	74	5000.00	
1447	f	delivered	unpaid		2026-01-18 16:15:15.857649+03:30	2026-01-18 16:47:01.088928+03:30	216	116	1	115	5000.00	
1460	f	delivered	unpaid		2026-01-24 18:47:22.044687+03:30	2026-01-24 18:57:11.007732+03:30	24	116	4	25	5000.00	
1448	f	delivered	unpaid		2026-01-19 14:25:04.313338+03:30	2026-01-19 14:35:16.274655+03:30	193	116	1	99	5000.00	
1449	f	delivered	unpaid		2026-01-20 12:13:31.781561+03:30	2026-01-20 12:35:08.055008+03:30	16	124	4	17	10000.00	
1450	f	delivered	unpaid		2026-01-20 15:39:59.500882+03:30	2026-01-20 16:39:17.735195+03:30	38	124	1	40	5000.00	
1451	f	delivered	unpaid		2026-01-21 12:57:35.454913+03:30	2026-01-21 13:21:26.290432+03:30	27	116	1	35	5000.00	
1452	f	delivered	unpaid		2026-01-21 13:17:51.614712+03:30	2026-01-21 13:32:35.546916+03:30	193	116	1	99	5000.00	
1477	f	delivered	unpaid		2026-01-28 12:21:40.283758+03:30	2026-01-28 12:46:11.843312+03:30	38	116	1	40	5000.00	
1453	f	delivered	unpaid		2026-01-21 13:41:10.318265+03:30	2026-01-21 13:42:44.454125+03:30	24	116	1	25	5000.00	
1454	f	delivered	unpaid		2026-01-21 13:41:57.164292+03:30	2026-01-21 14:19:08.000381+03:30	24	116	4	25	10000.00	
1462	f	delivered	unpaid		2026-01-25 11:20:49.204235+03:30	2026-01-25 13:54:01.363311+03:30	246	116	1	132	125000.00	
1455	f	delivered	unpaid		2026-01-21 15:02:16.830871+03:30	2026-01-21 15:45:23.574489+03:30	75	116	4	61	10000.00	
1459	f	delivered	unpaid		2026-01-24 17:14:11.809092+03:30	2026-01-25 13:56:35.752166+03:30	245	116	1	70	10000.00	
1456	f	collected	unpaid		2026-01-22 12:40:29.988523+03:30	2026-01-22 12:49:35.809037+03:30	216	124	1	115	10000.00	
1464	f	delivered	unpaid		2026-01-25 13:23:15.738255+03:30	2026-01-25 14:02:06.624758+03:30	150	116	1	51	5000.00	
1457	f	delivered	unpaid		2026-01-24 13:59:30.307386+03:30	2026-01-24 14:30:11.54499+03:30	223	116	1	119	5000.00	
1470	f	delivered	unpaid		2026-01-26 14:20:03.146488+03:30	2026-01-26 14:39:21.472758+03:30	16	116	1	17	25000.00	
1458	f	delivered	unpaid		2026-01-24 16:16:30.178288+03:30	2026-01-24 16:52:32.101407+03:30	16	116	4	17	5000.00	
1463	f	delivered	unpaid		2026-01-25 11:57:24.870152+03:30	2026-01-25 14:02:16.100605+03:30	38	116	1	40	5000.00	
1471	f	delivered	unpaid		2026-01-26 14:20:15.429666+03:30	2026-01-26 14:41:20.361882+03:30	16	116	4	17	5000.00	
1461	f	delivered	unpaid		2026-01-25 09:08:43.056751+03:30	2026-01-25 14:11:34.302129+03:30	216	124	1	115	10000.00	
1465	f	delivered	unpaid		2026-01-25 14:02:15.222568+03:30	2026-01-25 14:38:48.423822+03:30	136	116	1	82	10000.00	
1466	f	delivered	unpaid		2026-01-25 14:54:35.700694+03:30	2026-01-25 15:10:42.977121+03:30	223	116	1	119	5000.00	
1472	f	delivered	unpaid		2026-01-26 16:40:41.258292+03:30	2026-01-26 17:42:51.109163+03:30	55	116	1	56	5000.00	
1467	f	delivered	unpaid		2026-01-25 15:20:09.488644+03:30	2026-01-25 15:27:20.459114+03:30	193	116	4	99	5000.00	
1468	f	delivered	unpaid		2026-01-26 13:31:00.128605+03:30	2026-01-26 14:06:51.905558+03:30	246	116	1	132	5000.00	
1484	f	delivered	unpaid		2026-01-29 10:50:47.972327+03:30	2026-01-29 11:34:53.449989+03:30	16	116	4	17	5000.00	
1473	f	delivered	unpaid		2026-01-27 10:40:21.647726+03:30	2026-01-27 11:43:31.676575+03:30	36	116	1	39	5000.00	
1483	f	delivered	unpaid		2026-01-29 10:50:38.472605+03:30	2026-01-29 11:34:57.983418+03:30	16	116	1	17	5000.00	
1474	f	delivered	unpaid		2026-01-27 12:02:14.358664+03:30	2026-01-27 12:23:55.741213+03:30	246	116	1	132	15000.00	
1475	f	delivered	unpaid		2026-01-27 12:49:49.640721+03:30	2026-01-27 13:26:37.290987+03:30	247	116	1	30	5000.00	
1479	f	collected	unpaid		2026-01-28 13:43:33.32707+03:30	2026-01-28 14:07:52.151718+03:30	16	116	4	17	20000.00	
1476	f	delivered	unpaid		2026-01-27 17:01:42.320868+03:30	2026-01-27 17:42:45.726294+03:30	248	116	1	133	35000.00	
1478	f	delivered	unpaid		2026-01-28 13:29:08.233083+03:30	2026-01-28 14:14:04.078962+03:30	219	116	1	68	5000.00	
1481	f	delivered	unpaid		2026-01-28 13:43:42.148546+03:30	2026-01-28 14:40:52.328317+03:30	16	116	1	17	10000.00	
1480	f	delivered	unpaid		2026-01-28 13:43:33.643005+03:30	2026-01-28 14:49:21.808269+03:30	16	116	4	17	20000.00	
1482	f	delivered	unpaid		2026-01-28 17:00:52.116982+03:30	2026-01-28 17:53:50.894265+03:30	248	116	1	133	75000.00	
1490	f	delivered	unpaid		2026-01-29 13:11:27.470954+03:30	2026-01-29 13:18:31.171526+03:30	248	116	1	133	15000.00	
1486	f	delivered	unpaid		2026-01-29 12:14:47.667286+03:30	2026-01-29 12:39:14.659629+03:30	184	116	1	94	5000.00	
1485	f	delivered	unpaid		2026-01-29 12:03:05.925283+03:30	2026-01-29 12:39:23.992837+03:30	74	116	1	45	5000.00	
1487	f	delivered	unpaid		2026-01-29 12:31:39.133971+03:30	2026-01-29 12:46:35.982008+03:30	75	116	1	61	5000.00	
1488	f	delivered	unpaid		2026-01-29 12:46:58.249845+03:30	2026-01-29 14:13:16.939688+03:30	27	116	1	35	5000.00	
1495	f	delivered	unpaid		2026-01-29 13:43:26.681074+03:30	2026-01-29 13:50:56.988125+03:30	239	116	1	127	5000.00	
1498	f	delivered	unpaid		2026-01-31 11:32:57.983395+03:30	2026-01-31 12:02:39.917772+03:30	246	116	1	132	15000.00	
1494	f	pending	unpaid		2026-01-29 13:43:13.258551+03:30	2026-01-29 13:43:13.2867+03:30	239	\N	1	127	5000.00	
1496	f	delivered	unpaid		2026-01-29 13:51:53.061854+03:30	2026-01-29 14:09:50.375143+03:30	51	116	4	44	5000.00	
1492	f	delivered	unpaid		2026-01-29 13:38:33.994352+03:30	2026-01-29 14:36:53.879567+03:30	16	116	4	17	5000.00	
1493	f	delivered	unpaid		2026-01-29 13:42:18.4644+03:30	2026-01-29 13:51:06.896111+03:30	27	116	1	35	5000.00	
1497	f	delivered	unpaid		2026-01-29 14:01:43.964015+03:30	2026-01-29 14:11:00.771696+03:30	74	116	1	45	10000.00	
1489	f	delivered	unpaid		2026-01-29 13:04:09.447671+03:30	2026-01-29 14:11:35.435998+03:30	75	116	1	61	5000.00	
1491	f	delivered	unpaid		2026-01-29 13:38:24.908701+03:30	2026-01-29 14:37:05.620405+03:30	16	116	1	17	5000.00	
1499	f	delivered	unpaid		2026-01-31 12:53:48.166474+03:30	2026-01-31 13:14:08.031109+03:30	219	116	4	68	5000.00	
1500	f	delivered	unpaid		2026-01-31 13:28:28.567448+03:30	2026-01-31 14:10:33.25438+03:30	250	116	1	134	35000.00	
1501	f	delivered	unpaid		2026-01-31 13:57:03.425562+03:30	2026-01-31 14:59:37.256748+03:30	16	116	4	17	10000.00	
1502	f	delivered	unpaid		2026-01-31 13:57:14.328346+03:30	2026-01-31 14:59:24.391776+03:30	16	116	1	17	5000.00	
1503	f	delivered	unpaid		2026-01-31 16:55:48.030649+03:30	2026-01-31 17:46:40.295539+03:30	248	116	1	133	40000.00	
1505	f	delivered	unpaid		2026-02-01 14:33:17.425442+03:30	2026-02-01 14:59:01.055975+03:30	240	116	1	128	50000.00	
1504	f	delivered	unpaid		2026-02-01 14:25:16.607199+03:30	2026-02-01 15:06:17.81035+03:30	16	116	4	17	15000.00	
1506	f	delivered	unpaid		2026-02-01 14:34:54.660894+03:30	2026-02-01 15:26:53.944622+03:30	98	116	1	74	5000.00	
1508	f	delivered	unpaid		2026-02-01 15:54:26.448359+03:30	2026-02-01 16:26:59.895885+03:30	27	116	1	35	5000.00	
1507	f	delivered	unpaid		2026-02-01 15:03:23.778157+03:30	2026-02-01 16:27:07.351609+03:30	223	116	1	119	5000.00	
1509	f	delivered	unpaid		2026-02-01 16:28:34.79631+03:30	2026-02-01 17:38:19.207396+03:30	55	116	1	56	5000.00	
1510	f	delivered	unpaid		2026-02-01 17:12:10.762771+03:30	2026-02-01 18:00:04.002378+03:30	247	116	1	30	20000.00	
1511	f	delivered	unpaid		2026-02-02 10:49:46.438282+03:30	2026-02-02 11:33:44.987534+03:30	247	116	1	30	25000.00	
1519	f	delivered	unpaid		2026-02-02 16:59:10.33182+03:30	2026-02-02 17:42:38.877117+03:30	248	116	1	133	40000.00	
1518	f	delivered	unpaid		2026-02-02 16:57:39.864873+03:30	2026-02-02 17:55:43.545755+03:30	27	116	4	35	5000.00	
1514	f	delivered	unpaid		2026-02-02 13:17:39.308513+03:30	2026-02-02 13:42:46.885177+03:30	240	116	1	128	40000.00	
1522	f	delivered	unpaid		2026-02-03 15:32:51.278952+03:30	2026-02-03 16:01:02.251889+03:30	36	116	1	39	5000.00	
1512	f	delivered	unpaid		2026-02-02 13:13:24.80098+03:30	2026-02-02 13:44:11.183617+03:30	16	116	4	17	5000.00	
1523	f	delivered	unpaid		2026-02-03 16:38:45.273073+03:30	2026-02-03 17:18:30.694775+03:30	248	116	1	133	35000.00	
1513	f	delivered	unpaid		2026-02-02 13:13:41.970817+03:30	2026-02-02 13:45:14.097551+03:30	16	116	1	17	5000.00	
1539	f	delivered	unpaid		2026-02-07 15:01:49.800045+03:30	2026-02-07 15:07:36.079649+03:30	20	116	1	22	5000.00	
1528	f	delivered	unpaid		2026-02-05 11:45:58.490757+03:30	2026-02-05 12:21:03.448755+03:30	216	116	1	115	10000.00	
1538	f	delivered	unpaid		2026-02-07 14:32:40.427143+03:30	2026-02-07 15:07:50.032523+03:30	25	116	1	33	5000.00	
1516	f	delivered	unpaid		2026-02-02 14:41:23.658841+03:30	2026-02-02 15:48:41.914228+03:30	247	116	1	30	10000.00	
1517	f	delivered	unpaid		2026-02-02 14:58:15.714176+03:30	2026-02-02 16:13:43.003413+03:30	36	116	4	39	5000.00	
1515	f	delivered	unpaid		2026-02-02 14:00:22.718928+03:30	2026-02-02 16:13:49.924212+03:30	16	116	4	17	5000.00	
1533	f	collected	unpaid		2026-02-05 14:06:26.972682+03:30	2026-02-05 14:16:38.585154+03:30	20	116	1	22	10000.00	
1531	f	delivered	unpaid		2026-02-05 13:19:05.830371+03:30	2026-02-05 14:19:10.182887+03:30	248	116	1	133	30000.00	
1530	f	delivered	unpaid		2026-02-05 13:10:55.376371+03:30	2026-02-05 14:22:30.784851+03:30	240	116	1	128	15000.00	
1532	f	delivered	unpaid		2026-02-05 13:41:05.403002+03:30	2026-02-05 14:32:25.777768+03:30	74	116	4	45	5000.00	
1529	f	delivered	unpaid		2026-02-05 12:43:01.408649+03:30	2026-02-05 14:32:37.628843+03:30	16	116	4	17	10000.00	
1536	f	delivered	unpaid		2026-02-07 13:49:32.347777+03:30	2026-02-07 14:27:14.816592+03:30	249	116	1	134	30000.00	
1535	f	delivered	unpaid		2026-02-07 13:05:18.573892+03:30	2026-02-07 14:28:26.607727+03:30	16	116	1	17	15000.00	
1548	f	delivered	unpaid		2026-02-07 20:13:33.480617+03:30	2026-02-08 10:09:26.21848+03:30	24	116	1	25	20000.00	
1534	f	delivered	unpaid		2026-02-07 13:05:03.919949+03:30	2026-02-07 14:29:45.265486+03:30	16	116	4	17	20000.00	
1541	f	collected	unpaid		2026-02-07 15:41:51.66797+03:30	2026-02-07 15:58:21.631558+03:30	92	116	1	65	10000.00	
1537	f	delivered	unpaid		2026-02-07 14:28:16.460638+03:30	2026-02-07 14:53:24.67864+03:30	27	116	1	35	10000.00	
1547	f	delivered	unpaid		2026-02-07 20:13:00.174662+03:30	2026-02-08 10:13:45.581871+03:30	24	116	4	25	70000.00	
1543	f	delivered	unpaid		2026-02-07 15:53:22.887651+03:30	2026-02-07 16:07:54.931197+03:30	248	116	1	133	40000.00	
1557	f	delivered	unpaid		2026-02-08 14:31:59.184457+03:30	2026-02-08 14:59:47.507131+03:30	20	116	1	22	5000.00	
1542	f	delivered	unpaid		2026-02-07 15:46:13.535834+03:30	2026-02-07 16:08:44.341449+03:30	16	116	1	17	10000.00	
1540	f	delivered	unpaid		2026-02-07 15:16:25.81815+03:30	2026-02-07 16:09:57.925371+03:30	247	116	1	30	10000.00	
1544	f	delivered	unpaid		2026-02-07 15:58:18.784565+03:30	2026-02-07 16:20:58.654416+03:30	92	116	1	65	10000.00	
1555	f	delivered	unpaid		2026-02-08 13:18:41.005728+03:30	2026-02-08 13:35:27.648748+03:30	231	116	1	122	10000.00	
1546	f	delivered	unpaid		2026-02-07 16:45:46.033079+03:30	2026-02-07 17:13:54.494894+03:30	36	116	1	39	5000.00	
1545	f	delivered	unpaid		2026-02-07 16:03:26.693103+03:30	2026-02-07 17:14:02.263697+03:30	246	116	1	132	5000.00	
1550	f	delivered	unpaid		2026-02-08 11:08:40.292365+03:30	2026-02-08 11:37:08.656108+03:30	16	116	4	17	10000.00	
1554	f	delivered	unpaid		2026-02-08 13:18:31.36753+03:30	2026-02-08 13:48:02.048505+03:30	75	116	1	61	5000.00	
1549	f	delivered	unpaid		2026-02-08 10:26:34.082407+03:30	2026-02-08 11:37:31.43798+03:30	166	116	4	88	5000.00	
1552	f	pending	unpaid		2026-02-08 12:48:05.842927+03:30	2026-02-08 12:48:05.864791+03:30	20	\N	1	22	5000.00	
1553	f	delivered	unpaid		2026-02-08 12:48:23.23901+03:30	2026-02-08 13:14:09.856532+03:30	20	116	1	22	5000.00	
1556	f	delivered	unpaid		2026-02-08 14:21:20.64767+03:30	2026-02-08 14:41:26.39874+03:30	249	116	1	134	10000.00	
1559	f	delivered	unpaid		2026-02-08 14:53:46.232627+03:30	2026-02-08 15:45:09.74824+03:30	214	116	1	113	5000.00	
1551	f	delivered	unpaid		2026-02-08 12:28:18.308471+03:30	2026-02-08 14:42:17.161159+03:30	98	116	1	74	20000.00	
1558	f	delivered	unpaid		2026-02-08 14:52:03.788878+03:30	2026-02-08 15:54:15.679929+03:30	16	116	4	17	5000.00	
1569	f	delivered	unpaid		2026-02-09 15:23:40.856848+03:30	2026-02-09 15:50:58.348821+03:30	16	116	1	17	10000.00	
1563	f	delivered	unpaid		2026-02-09 09:08:36.637098+03:30	2026-02-09 11:30:55.865349+03:30	74	116	4	45	10000.00	
1561	f	delivered	unpaid		2026-02-08 15:57:15.829349+03:30	2026-02-08 17:14:09.962117+03:30	38	116	1	40	5000.00	
1567	f	collected	unpaid		2026-02-09 14:16:53.768483+03:30	2026-02-09 14:49:24.781824+03:30	27	116	1	35	5000.00	
1564	f	delivered	unpaid		2026-02-09 11:02:46.146247+03:30	2026-02-09 12:05:25.030771+03:30	174	116	1	90	10000.00	
1566	f	delivered	unpaid		2026-02-09 13:33:52.316043+03:30	2026-02-09 14:07:49.852536+03:30	214	116	1	113	5000.00	
1562	f	delivered	unpaid		2026-02-08 17:11:50.716041+03:30	2026-02-09 12:06:11.482228+03:30	36	116	1	39	5000.00	
1565	f	delivered	unpaid		2026-02-09 12:10:59.004497+03:30	2026-02-09 14:08:39.909692+03:30	244	116	1	130	10000.00	
1560	f	delivered	unpaid		2026-02-08 15:07:39.298944+03:30	2026-02-09 15:52:51.136161+03:30	98	116	1	74	10000.00	
1570	f	delivered	unpaid		2026-02-09 15:33:01.934875+03:30	2026-02-09 15:50:24.510921+03:30	249	116	1	134	10000.00	
1571	f	delivered	unpaid		2026-02-09 15:42:39.83552+03:30	2026-02-09 16:39:28.250836+03:30	51	116	4	44	5000.00	
1572	f	delivered	unpaid		2026-02-09 15:57:43.131857+03:30	2026-02-09 17:17:14.699017+03:30	247	116	1	30	5000.00	
1568	f	delivered	unpaid		2026-02-09 14:41:22.151654+03:30	2026-02-09 16:40:13.164503+03:30	27	116	1	35	5000.00	
1575	f	delivered	unpaid		2026-02-09 16:38:54.108248+03:30	2026-02-09 16:57:06.777013+03:30	184	116	1	94	5000.00	
1576	f	delivered	unpaid		2026-02-09 16:39:38.4204+03:30	2026-02-09 17:14:53.05962+03:30	25	116	1	33	15000.00	
1574	f	delivered	unpaid		2026-02-09 16:18:42.281584+03:30	2026-02-09 17:15:40.543783+03:30	247	116	1	30	5000.00	
1573	f	delivered	unpaid		2026-02-09 15:58:08.424536+03:30	2026-02-09 17:17:09.000858+03:30	247	116	1	30	5000.00	
1577	f	delivered	unpaid		2026-02-09 17:39:22.992033+03:30	2026-02-09 20:03:30.912523+03:30	248	116	1	133	55000.00	
1578	f	delivered	unpaid		2026-02-10 12:47:54.352823+03:30	2026-02-10 14:45:34.509795+03:30	74	116	4	45	15000.00	
1581	f	delivered	unpaid		2026-02-10 15:05:42.889115+03:30	2026-02-10 15:31:55.885528+03:30	249	116	1	134	10000.00	
1580	f	delivered	unpaid		2026-02-10 13:41:45.960104+03:30	2026-02-10 15:32:28.138743+03:30	16	116	4	17	5000.00	
1579	f	delivered	unpaid		2026-02-10 12:49:39.170076+03:30	2026-02-10 15:33:19.81561+03:30	16	116	4	17	5000.00	
1605	f	delivered	unpaid		2026-02-15 15:27:47.430215+03:30	2026-02-15 17:11:43.457036+03:30	25	116	1	33	25000.00	
1597	f	delivered	unpaid		2026-02-14 15:52:47.56367+03:30	2026-02-14 16:17:55.128348+03:30	231	116	1	122	15000.00	
1583	f	collected	unpaid		2026-02-10 15:55:07.919043+03:30	2026-02-10 16:10:39.118593+03:30	183	116	1	94	5000.00	
1596	f	delivered	unpaid		2026-02-14 15:03:35.335459+03:30	2026-02-14 16:18:16.480169+03:30	214	116	1	113	10000.00	
1584	f	delivered	unpaid		2026-02-10 16:01:44.838306+03:30	2026-02-10 16:20:15.112778+03:30	184	116	1	94	5000.00	
1582	f	delivered	unpaid		2026-02-10 15:51:29.027642+03:30	2026-02-10 16:55:01.213259+03:30	51	116	4	44	5000.00	
1610	f	delivered	unpaid		2026-02-16 15:23:00.138883+03:30	2026-02-16 17:14:20.860658+03:30	250	116	1	134	80000.00	
1591	f	delivered	unpaid		2026-02-12 15:40:58.496188+03:30	2026-02-14 16:18:49.057995+03:30	98	116	1	74	5000.00	
1585	f	delivered	unpaid		2026-02-12 11:39:38.869238+03:30	2026-02-12 11:59:36.742052+03:30	251	116	1	135	5000.00	
1588	f	collected	unpaid		2026-02-12 12:13:39.634784+03:30	2026-02-12 12:23:09.627112+03:30	20	116	1	22	5000.00	
1587	f	collected	unpaid		2026-02-12 12:13:36.003722+03:30	2026-02-12 12:23:15.988973+03:30	20	116	1	22	5000.00	
1624	f	delivered	unpaid		2026-02-17 16:08:05.309074+03:30	2026-02-17 16:20:16.107951+03:30	51	116	4	44	5000.00	
1586	f	delivered	unpaid		2026-02-12 12:00:00.358286+03:30	2026-02-12 13:22:37.175797+03:30	38	116	1	40	10000.00	
1589	f	collected	unpaid		2026-02-12 13:46:30.558026+03:30	2026-02-12 13:50:20.16386+03:30	25	116	4	33	5000.00	
1606	f	delivered	unpaid		2026-02-16 12:54:28.676903+03:30	2026-02-16 13:40:14.349576+03:30	38	116	1	40	20000.00	
1590	f	collected	unpaid		2026-02-12 13:56:56.072691+03:30	2026-02-12 14:35:21.515725+03:30	251	116	1	135	5000.00	
1592	f	delivered	unpaid		2026-02-14 10:10:11.107855+03:30	2026-02-14 10:58:26.789188+03:30	27	116	4	35	5000.00	
1612	f	delivered	unpaid		2026-02-16 15:31:06.13533+03:30	2026-02-16 18:16:04.075159+03:30	16	116	4	17	15000.00	
1593	f	delivered	unpaid		2026-02-14 12:45:17.448309+03:30	2026-02-14 13:40:15.274464+03:30	246	116	1	132	5000.00	
1594	f	delivered	unpaid		2026-02-14 13:39:15.485959+03:30	2026-02-14 14:02:06.714609+03:30	38	116	1	40	5000.00	
1595	f	delivered	unpaid		2026-02-14 14:17:30.250983+03:30	2026-02-14 15:45:21.81309+03:30	16	116	4	17	10000.00	
1601	f	delivered	unpaid		2026-02-14 16:48:14.447889+03:30	2026-02-14 17:49:13.295462+03:30	252	116	1	70	10000.00	
1607	f	delivered	unpaid		2026-02-16 14:19:26.401949+03:30	2026-02-16 14:56:33.250609+03:30	74	116	1	45	5000.00	
1600	f	delivered	unpaid		2026-02-14 16:36:33.598077+03:30	2026-02-14 17:49:51.894565+03:30	226	116	1	118	5000.00	
1598	f	delivered	unpaid		2026-02-14 16:28:44.106346+03:30	2026-02-14 17:52:24.24078+03:30	166	116	1	88	10000.00	
1620	f	delivered	unpaid		2026-02-17 15:03:21.979821+03:30	2026-02-17 15:14:23.34286+03:30	150	116	1	51	5000.00	
1602	f	delivered	unpaid		2026-02-14 17:22:41.513774+03:30	2026-02-14 18:09:40.590881+03:30	248	116	1	133	75000.00	
1599	f	delivered	unpaid		2026-02-14 16:30:06.979917+03:30	2026-02-14 18:32:09.567716+03:30	251	116	1	135	15000.00	
1604	f	delivered	unpaid		2026-02-15 15:22:26.061472+03:30	2026-02-15 16:04:49.328453+03:30	16	116	4	17	5000.00	
1603	f	delivered	unpaid		2026-02-15 15:05:53.883155+03:30	2026-02-15 16:04:59.336139+03:30	16	116	4	17	10000.00	
1615	f	delivered	unpaid		2026-02-17 10:46:32.544297+03:30	2026-02-17 11:40:19.842435+03:30	223	116	1	119	10000.00	
1611	f	pending	unpaid	بسته پستی یک عدد عینک	2026-02-16 15:30:48.379796+03:30	2026-02-16 15:30:48.387331+03:30	209	\N	5	110	70000.00	پست
1617	f	delivered	unpaid		2026-02-17 14:15:57.455534+03:30	2026-02-17 15:21:18.371605+03:30	74	116	1	45	10000.00	
1609	f	delivered	unpaid		2026-02-16 15:22:28.625564+03:30	2026-02-16 15:41:44.282187+03:30	25	116	1	33	10000.00	
1608	f	delivered	unpaid		2026-02-16 15:21:25.221781+03:30	2026-02-16 15:42:29.976165+03:30	40	116	4	41	5000.00	
1614	f	pending	unpaid		2026-02-16 15:46:29.372408+03:30	2026-02-16 15:46:29.38063+03:30	251	\N	1	135	5000.00	
1613	f	delivered	unpaid		2026-02-16 15:31:44.780225+03:30	2026-02-16 17:12:08.245176+03:30	16	116	1	17	5000.00	
1623	f	delivered	unpaid		2026-02-17 15:36:43.841483+03:30	2026-02-17 16:20:42.296001+03:30	27	116	1	35	5000.00	
1616	f	delivered	unpaid	بارکد چاپارم میخوام	2026-02-17 11:58:02.659428+03:30	2026-02-17 14:37:19.095275+03:30	214	116	1	113	10000.00	
1625	f	delivered	unpaid		2026-02-17 16:16:49.308821+03:30	2026-02-17 16:26:57.109519+03:30	251	116	1	135	10000.00	
1618	f	delivered	unpaid		2026-02-17 14:21:49.749559+03:30	2026-02-17 15:10:42.587616+03:30	217	116	1	115	5000.00	
1629	f	collected	unpaid		2026-02-17 16:49:29.916921+03:30	2026-02-17 17:06:14.154843+03:30	217	116	1	115	5000.00	
1619	f	delivered	unpaid		2026-02-17 14:56:42.203095+03:30	2026-02-17 16:19:54.285066+03:30	232	116	1	122	10000.00	
1627	f	delivered	unpaid		2026-02-17 16:33:08.421202+03:30	2026-02-17 17:51:16.645351+03:30	234	116	1	123	5000.00	
1635	f	delivered	unpaid		2026-02-18 15:53:10.669629+03:30	2026-02-18 16:36:11.651968+03:30	16	116	1	17	15000.00	
1626	f	delivered	unpaid		2026-02-17 16:32:21.304924+03:30	2026-02-17 16:34:56.221724+03:30	251	116	1	135	5000.00	
1630	f	delivered	unpaid		2026-02-18 09:58:46.462868+03:30	2026-02-18 10:55:18.395014+03:30	27	116	4	35	10000.00	
1622	f	delivered	unpaid		2026-02-17 15:30:04.228036+03:30	2026-02-17 17:52:11.488455+03:30	16	116	4	17	5000.00	
1621	f	delivered	unpaid		2026-02-17 15:29:53.784626+03:30	2026-02-17 17:53:46.970471+03:30	16	116	1	17	5000.00	
1628	f	delivered	unpaid		2026-02-17 16:37:16.002071+03:30	2026-02-17 18:14:22.857614+03:30	250	116	1	134	20000.00	
1631	f	delivered	unpaid	پاساژ دلگشا طبقه منفی ۴ پلاک ۴۹	2026-02-18 14:46:02.991626+03:30	2026-02-18 15:48:48.410151+03:30	28	116	1	36	10000.00	
1637	f	delivered	unpaid		2026-02-18 15:59:27.018884+03:30	2026-02-18 16:44:23.423036+03:30	22	116	1	29	5000.00	
1634	f	delivered	unpaid		2026-02-18 15:51:31.903807+03:30	2026-02-18 16:39:40.99611+03:30	250	116	1	134	40000.00	
1636	f	delivered	unpaid		2026-02-18 15:56:11.601692+03:30	2026-02-18 16:37:43.424037+03:30	248	116	1	133	45000.00	
1632	f	delivered	unpaid		2026-02-18 15:32:39.764731+03:30	2026-02-18 17:03:03.065741+03:30	150	116	1	51	10000.00	
1633	f	delivered	unpaid		2026-02-18 15:41:24.089647+03:30	2026-02-18 17:02:14.380424+03:30	75	116	1	61	10000.00	
1638	f	delivered	unpaid		2026-02-18 16:46:51.753854+03:30	2026-02-18 17:08:21.272079+03:30	51	116	4	44	15000.00	
1640	f	delivered	unpaid		2026-02-19 11:24:44.178918+03:30	2026-02-19 11:58:50.699423+03:30	22	116	1	29	10000.00	
1641	f	delivered	unpaid		2026-02-19 12:04:53.505185+03:30	2026-02-19 12:27:09.766062+03:30	36	116	1	39	5000.00	
1643	f	delivered	unpaid		2026-02-19 12:55:58.452929+03:30	2026-02-19 13:45:21.750102+03:30	16	116	1	17	10000.00	
1642	f	delivered	unpaid		2026-02-19 12:21:50.338778+03:30	2026-02-19 13:46:07.840754+03:30	214	116	1	113	5000.00	
1639	f	delivered	unpaid		2026-02-19 11:11:23.416617+03:30	2026-02-19 13:46:53.864537+03:30	16	116	1	17	10000.00	
1644	f	delivered	unpaid		2026-02-19 13:19:22.323104+03:30	2026-02-19 13:58:43.297659+03:30	74	116	4	45	5000.00	
1645	f	pending	unpaid		2026-02-19 17:18:21.876651+03:30	2026-02-19 17:18:21.886011+03:30	253	\N	1	70	10000.00	
1668	f	delivered	unpaid		2026-02-22 16:51:00.51905+03:30	2026-02-22 17:39:28.694879+03:30	250	116	1	134	25000.00	
1648	f	delivered	unpaid		2026-02-21 12:18:36.731626+03:30	2026-02-21 13:40:22.146351+03:30	16	116	4	17	5000.00	
1647	f	delivered	unpaid		2026-02-21 12:18:14.72034+03:30	2026-02-21 14:02:19.149581+03:30	16	116	1	17	10000.00	
1646	f	delivered	unpaid		2026-02-21 12:05:27.818305+03:30	2026-02-21 14:02:40.993577+03:30	255	116	1	70	10000.00	
1660	f	delivered	unpaid		2026-02-22 11:29:58.697373+03:30	2026-02-22 12:12:51.662387+03:30	38	116	4	40	5000.00	
1650	f	delivered	unpaid		2026-02-21 15:03:44.436423+03:30	2026-02-21 15:37:53.305382+03:30	17	116	1	18	10000.00	
1661	f	delivered	unpaid		2026-02-22 11:31:08.733068+03:30	2026-02-22 12:42:58.919557+03:30	246	116	1	132	10000.00	
1658	f	delivered	unpaid		2026-02-22 10:06:30.254045+03:30	2026-02-22 12:44:06.990461+03:30	102	116	1	18	10000.00	
1669	f	delivered	unpaid		2026-02-23 13:01:09.566212+03:30	2026-02-23 13:32:29.979223+03:30	256	116	1	96	10000.00	
1654	f	collected	unpaid		2026-02-21 16:44:37.531703+03:30	2026-02-21 16:59:59.509816+03:30	27	116	4	35	5000.00	
1651	f	delivered	unpaid		2026-02-21 15:54:56.438506+03:30	2026-02-21 17:00:36.11752+03:30	16	116	1	17	5000.00	
1652	f	delivered	unpaid		2026-02-21 16:06:36.504523+03:30	2026-02-21 17:01:34.595773+03:30	250	116	1	134	25000.00	
1659	f	delivered	unpaid		2026-02-22 10:35:52.234978+03:30	2026-02-22 13:58:12.463756+03:30	166	116	4	88	5000.00	
1657	f	delivered	unpaid		2026-02-21 17:07:38.16083+03:30	2026-02-21 17:15:07.636468+03:30	51	116	4	44	5000.00	
1662	f	delivered	unpaid		2026-02-22 13:10:41.552464+03:30	2026-02-22 14:23:20.726957+03:30	27	116	1	35	5000.00	
1656	f	delivered	unpaid		2026-02-21 16:53:20.420634+03:30	2026-02-21 17:15:36.078958+03:30	51	116	4	44	10000.00	
1655	f	delivered	unpaid		2026-02-21 16:49:34.933252+03:30	2026-02-21 17:16:03.536394+03:30	102	116	1	18	10000.00	
1653	f	delivered	unpaid		2026-02-21 16:22:24.142951+03:30	2026-02-21 17:38:28.406292+03:30	75	116	1	61	5000.00	
1649	f	delivered	unpaid		2026-02-21 14:59:53.246438+03:30	2026-02-21 17:53:04.323718+03:30	74	116	4	45	5000.00	
1678	f	delivered	unpaid		2026-02-23 16:14:46.234252+03:30	2026-02-23 16:19:22.424375+03:30	257	116	4	138	5000.00	
1670	f	delivered	unpaid		2026-02-23 13:59:41.860302+03:30	2026-02-23 14:16:42.979458+03:30	251	116	1	135	5000.00	
1665	f	delivered	unpaid		2026-02-22 15:08:28.670351+03:30	2026-02-22 15:43:11.081973+03:30	16	116	1	17	10000.00	
1664	f	delivered	unpaid		2026-02-22 15:03:41.549503+03:30	2026-02-22 15:44:26.854573+03:30	38	116	1	40	5000.00	
1663	f	delivered	unpaid		2026-02-22 14:46:46.387499+03:30	2026-02-22 15:58:16.489213+03:30	192	116	1	99	10000.00	
1667	f	delivered	unpaid		2026-02-22 16:26:18.269158+03:30	2026-02-22 17:24:51.726307+03:30	232	116	1	122	5000.00	
1666	f	delivered	unpaid		2026-02-22 15:08:36.424161+03:30	2026-02-22 17:30:52.737443+03:30	16	116	4	17	5000.00	
1679	f	delivered	unpaid	کرمان	2026-02-23 16:53:20.550552+03:30	2026-02-23 17:09:30.955773+03:30	202	116	1	79	10000.00	
1677	f	delivered	unpaid	ساوه ناموری	2026-02-23 16:13:37.789257+03:30	2026-02-23 17:10:20.201564+03:30	202	116	1	79	5000.00	
1671	f	delivered	unpaid		2026-02-23 14:27:48.539796+03:30	2026-02-23 16:05:37.246842+03:30	250	116	1	134	10000.00	
1672	f	delivered	unpaid		2026-02-23 15:18:40.904054+03:30	2026-02-23 16:07:19.012268+03:30	16	116	1	17	30000.00	
1676	f	delivered	unpaid		2026-02-23 16:12:23.012088+03:30	2026-02-23 17:10:51.440242+03:30	214	116	1	113	15000.00	
1673	f	delivered	unpaid		2026-02-23 15:18:58.240964+03:30	2026-02-23 16:07:55.080638+03:30	16	116	4	17	10000.00	
1675	f	delivered	unpaid		2026-02-23 15:33:02.523763+03:30	2026-02-23 17:11:13.312368+03:30	20	116	4	22	5000.00	
1683	f	delivered	unpaid	برهانی عباس	2026-02-24 14:35:49.424511+03:30	2026-02-24 15:14:37.913206+03:30	202	116	1	79	10000.00	
1674	f	delivered	unpaid		2026-02-23 15:32:26.666277+03:30	2026-02-23 17:11:43.890105+03:30	20	116	1	22	5000.00	
1682	f	delivered	unpaid		2026-02-24 14:08:54.166941+03:30	2026-02-24 15:15:03.22281+03:30	22	116	1	29	5000.00	
1680	f	delivered	unpaid		2026-02-24 13:23:24.197801+03:30	2026-02-24 13:48:09.070164+03:30	251	116	1	135	5000.00	
1684	f	delivered	unpaid		2026-02-24 15:12:50.084351+03:30	2026-02-24 17:05:33.682133+03:30	250	116	1	134	15000.00	
1681	f	delivered	unpaid		2026-02-24 14:05:23.835047+03:30	2026-02-24 15:15:43.150632+03:30	223	116	1	119	5000.00	
1685	f	delivered	unpaid		2026-02-24 15:55:44.90376+03:30	2026-02-24 15:57:02.836856+03:30	27	116	4	35	5000.00	
1690	f	delivered	unpaid		2026-02-25 11:28:20.859745+03:30	2026-02-25 12:11:57.537528+03:30	258	116	4	141	10000.00	
1689	f	delivered	unpaid		2026-02-24 17:10:10.077159+03:30	2026-02-24 17:18:25.901325+03:30	195	116	1	96	5000.00	
1686	f	delivered	unpaid		2026-02-24 16:13:20.508623+03:30	2026-02-24 17:19:18.294737+03:30	38	116	1	40	5000.00	
1688	f	delivered	unpaid		2026-02-24 16:37:01.02931+03:30	2026-02-24 17:33:35.782958+03:30	92	116	1	65	5000.00	
1687	f	delivered	unpaid		2026-02-24 16:25:21.913099+03:30	2026-02-24 17:46:41.409725+03:30	51	116	4	44	15000.00	
1693	f	delivered	unpaid		2026-02-25 14:56:53.343527+03:30	2026-02-25 15:19:54.471354+03:30	74	116	1	45	5000.00	
1692	f	delivered	unpaid		2026-02-25 14:40:12.034529+03:30	2026-02-25 15:21:58.386838+03:30	251	116	1	135	5000.00	
1695	f	delivered	unpaid		2026-02-25 15:07:55.481275+03:30	2026-02-25 15:18:33.394274+03:30	204	116	1	106	5000.00	
1694	f	delivered	unpaid		2026-02-25 15:05:12.036765+03:30	2026-02-25 15:19:02.183879+03:30	27	116	1	35	5000.00	
1696	f	delivered	unpaid		2026-02-25 15:11:11.935514+03:30	2026-02-25 16:46:07.89189+03:30	22	116	1	29	5000.00	
1697	f	delivered	unpaid		2026-02-25 15:45:54.152579+03:30	2026-02-25 16:52:55.40456+03:30	16	116	1	17	20000.00	
1698	f	delivered	unpaid		2026-02-25 15:46:10.816329+03:30	2026-02-25 17:12:00.415778+03:30	16	116	4	17	10000.00	
1691	f	delivered	unpaid		2026-02-25 14:34:59.164601+03:30	2026-02-25 17:13:32.166761+03:30	55	116	1	56	5000.00	
1699	f	delivered	unpaid		2026-02-25 16:12:26.062341+03:30	2026-02-25 17:14:42.210179+03:30	16	116	4	17	5000.00	
1700	f	delivered	unpaid		2026-02-25 16:21:38.635715+03:30	2026-02-25 17:20:16.210607+03:30	16	116	4	17	5000.00	
1702	f	delivered	unpaid		2026-02-25 16:36:25.905707+03:30	2026-02-25 17:21:46.317449+03:30	240	116	4	128	15000.00	
1701	f	delivered	unpaid		2026-02-25 16:36:10.908111+03:30	2026-02-25 17:22:33.857254+03:30	240	116	1	128	15000.00	
1703	f	delivered	unpaid		2026-02-25 16:47:10.070212+03:30	2026-02-25 17:30:47.15761+03:30	51	116	4	44	10000.00	
1705	f	delivered	unpaid		2026-02-25 17:35:06.105393+03:30	2026-02-25 18:04:38.124295+03:30	251	116	1	135	10000.00	
1704	f	delivered	unpaid		2026-02-25 17:04:28.106322+03:30	2026-02-25 18:04:59.14968+03:30	251	116	1	135	10000.00	
1706	f	delivered	unpaid		2026-02-26 10:59:31.688467+03:30	2026-02-26 11:42:35.020541+03:30	223	116	1	119	5000.00	
1707	f	delivered	unpaid		2026-02-26 11:38:09.48484+03:30	2026-02-26 12:59:50.921079+03:30	16	116	4	17	20000.00	
1708	f	delivered	unpaid		2026-02-26 11:56:15.814226+03:30	2026-02-26 13:00:30.784216+03:30	250	116	1	134	5000.00	
1709	f	delivered	unpaid		2026-02-26 11:56:40.286314+03:30	2026-02-26 13:17:01.9199+03:30	214	116	1	113	10000.00	
1724	f	collected	unpaid		2026-03-15 11:11:34.258841+03:30	2026-03-15 11:21:23.131395+03:30	217	116	1	115	5000.00	
1725	f	pending	unpaid		2026-03-15 11:36:09.453137+03:30	2026-03-15 11:36:09.47237+03:30	166	\N	1	88	10000.00	
1710	f	delivered	unpaid		2026-02-26 12:06:12.194705+03:30	2026-02-26 13:28:47.505329+03:30	38	116	1	40	10000.00	
1711	f	delivered	unpaid		2026-02-26 12:44:33.07049+03:30	2026-02-26 13:29:34.289228+03:30	27	116	1	35	5000.00	
1715	f	delivered	unpaid		2026-02-26 13:35:46.546406+03:30	2026-02-26 13:37:19.883404+03:30	51	116	4	44	5000.00	
1716	f	pending	unpaid		2026-02-26 13:50:57.003177+03:30	2026-02-26 13:50:57.020591+03:30	260	\N	1	70	5000.00	
1714	f	delivered	unpaid		2026-02-26 13:18:46.005659+03:30	2026-02-26 14:19:57.440874+03:30	195	116	1	96	5000.00	
1713	f	delivered	unpaid		2026-02-26 13:17:16.017127+03:30	2026-02-26 14:22:42.348143+03:30	150	116	1	51	5000.00	
1712	f	delivered	unpaid		2026-02-26 12:48:31.44098+03:30	2026-02-26 14:25:08.674297+03:30	74	116	4	45	15000.00	
1718	f	delivered	unpaid		2026-02-26 14:31:55.840267+03:30	2026-02-26 14:47:40.643444+03:30	27	116	4	35	5000.00	
1717	f	delivered	unpaid		2026-02-26 14:29:13.152175+03:30	2026-02-26 14:47:52.445866+03:30	27	116	1	35	5000.00	
1719	f	collected	unpaid	اصفهان	2026-02-28 10:34:58.562362+03:30	2026-02-28 10:44:52.669241+03:30	202	116	1	79	5000.00	
1720	f	delivered	unpaid		2026-02-28 10:55:48.6764+03:30	2026-02-28 11:16:31.058129+03:30	51	116	4	44	5000.00	
1721	f	delivered	unpaid		2026-03-09 12:15:44.218984+03:30	2026-03-09 12:52:47.337934+03:30	38	116	4	40	10000.00	
1722	f	collected	unpaid		2026-03-12 12:36:30.844587+03:30	2026-03-14 11:40:37.879156+03:30	195	116	1	96	5000.00	
1723	f	delivered	unpaid		2026-03-14 10:56:10.693028+03:30	2026-03-14 12:49:13.126478+03:30	74	116	4	45	5000.00	
\.


--
-- Data for Name: orders_orderimage; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.orders_orderimage (id, image, created_at, order_id, uploaded_by_id) FROM stdin;
1	order_images/image.jpg	2025-07-09 18:18:59.186769+03:30	2	2
2	order_images/IMG_7368.png	2025-07-09 18:25:58.767204+03:30	3	2
3	order_images/IMG_7395.png	2025-07-12 13:17:56.96685+03:30	10	2
4	order_images/image.jpg	2025-07-12 13:18:18.552551+03:30	10	2
5	order_images/image_6mtEJRz.jpg	2025-07-12 13:39:33.249205+03:30	12	2
6	order_images/Screenshot_2025-07-09_at_10.17.57.png	2025-07-12 15:20:48.806561+03:30	8	1
7	order_images/Screenshot_2025-07-09_at_10.17.57_tqSMvhq.png	2025-07-12 16:05:54.20144+03:30	17	1
8	order_images/IMG_7402.png	2025-07-12 17:03:52.108417+03:30	20	2
9	order_images/IMG_7412.jpeg	2025-07-13 15:14:41.5536+03:30	28	2
10	order_images/IMG_7413.jpeg	2025-07-13 16:24:58.008386+03:30	29	2
11	order_images/IMG_7414.jpeg	2025-07-13 16:25:34.140592+03:30	30	2
12	order_images/IMG_7415.jpeg	2025-07-13 16:57:14.629158+03:30	31	2
13	order_images/IMG_7416.jpeg	2025-07-13 17:06:57.838354+03:30	32	2
14	order_images/IMG_74162.jpeg	2025-07-14 10:27:06.806912+03:30	32	14
15	order_images/tipax.jpg	2025-07-14 15:23:05.737047+03:30	36	14
16	order_images/IMG_7441.jpeg	2025-07-14 17:38:57.245989+03:30	42	2
17	order_images/IMG_7438.jpeg	2025-07-14 17:39:04.092337+03:30	42	2
18	order_images/IMG_7437.jpeg	2025-07-14 17:39:10.012238+03:30	42	2
19	order_images/IMG_7438_nwcthjo.jpeg	2025-07-14 17:39:16.334366+03:30	42	2
20	order_images/IMG_7437_CAoxHEb.jpeg	2025-07-14 17:39:23.773273+03:30	42	2
21	order_images/IMG_7436.jpeg	2025-07-14 17:39:29.805573+03:30	42	2
22	order_images/IMG_7437_B8JKAwb.jpeg	2025-07-14 17:40:38.306278+03:30	42	2
23	order_images/IMG_7436_ciAgTQd.jpeg	2025-07-14 17:40:47.894242+03:30	42	2
24	order_images/IMG_7441_gPGjCG5.jpeg	2025-07-14 17:41:06.216017+03:30	41	2
25	order_images/IMG_7444.jpeg	2025-07-14 17:43:44.851601+03:30	40	2
26	order_images/IMG_7445.jpeg	2025-07-14 17:44:39.632666+03:30	39	2
27	order_images/IMG_7446.jpeg	2025-07-14 17:45:24.540331+03:30	34	2
28	order_images/IMG_7449.jpeg	2025-07-14 17:46:27.234677+03:30	35	2
29	order_images/IMG_7448.jpeg	2025-07-14 17:46:32.05598+03:30	35	2
30	order_images/IMG_7447.jpeg	2025-07-14 17:46:37.322077+03:30	35	2
31	order_images/IMG_7455.jpeg	2025-07-15 14:05:06.494549+03:30	43	2
32	order_images/IMG_7457.jpeg	2025-07-15 15:18:40.459947+03:30	45	2
33	order_images/IMG_7458.jpeg	2025-07-15 15:21:21.306652+03:30	44	2
34	order_images/IMG_7460.jpeg	2025-07-15 15:47:45.98368+03:30	46	2
35	order_images/IMG_7459.jpeg	2025-07-15 15:47:51.328764+03:30	46	2
36	order_images/IMG_7465.jpeg	2025-07-15 17:30:11.051834+03:30	47	2
37	order_images/IMG_7468.jpeg	2025-07-15 17:35:27.143788+03:30	48	2
38	order_images/IMG_7467.jpeg	2025-07-15 17:35:32.648073+03:30	48	2
39	order_images/IMG_7466.jpeg	2025-07-15 17:35:37.748217+03:30	48	2
40	order_images/IMG_7469.jpeg	2025-07-15 17:44:01.716364+03:30	49	2
41	order_images/IMG_7469_mFCAGDD.jpeg	2025-07-15 18:10:42.845723+03:30	49	2
42	order_images/IMG_7481.jpeg	2025-07-16 12:36:28.810892+03:30	50	2
43	order_images/IMG_7480.jpeg	2025-07-16 12:36:34.068072+03:30	50	2
44	order_images/IMG_7479.jpeg	2025-07-16 12:36:39.509147+03:30	50	2
45	order_images/IMG_7485.jpeg	2025-07-16 14:55:44.802302+03:30	51	2
46	order_images/IMG_7486.jpeg	2025-07-16 15:19:55.03549+03:30	53	2
47	order_images/IMG_7487.jpeg	2025-07-16 15:20:21.991888+03:30	52	2
48	order_images/IMG_7488.jpeg	2025-07-16 15:43:45.18864+03:30	54	2
49	order_images/IMG_7495.jpeg	2025-07-16 18:26:00.237963+03:30	56	2
50	order_images/IMG_7494.jpeg	2025-07-16 18:26:06.03304+03:30	56	2
51	order_images/IMG_7493.jpeg	2025-07-16 18:26:12.661425+03:30	56	2
52	order_images/IMG_7492.jpeg	2025-07-16 18:26:18.041168+03:30	56	2
53	order_images/IMG_7491.jpeg	2025-07-16 18:26:28.314803+03:30	56	2
54	order_images/IMG_7490.jpeg	2025-07-16 18:26:35.729703+03:30	56	2
55	order_images/IMG_7490_vZ7fAiH.jpeg	2025-07-16 18:26:50.343995+03:30	57	2
56	order_images/IMG_7499.jpeg	2025-07-16 18:27:46.387504+03:30	55	2
57	order_images/IMG_7498.jpeg	2025-07-16 18:27:51.450118+03:30	55	2
58	order_images/IMG_7497.jpeg	2025-07-16 18:27:57.006382+03:30	55	2
59	order_images/IMG_7496.jpeg	2025-07-16 18:28:02.092465+03:30	55	2
60	order_images/IMG_7508.jpeg	2025-07-17 10:48:01.186551+03:30	58	2
61	order_images/IMG_7507.jpeg	2025-07-17 10:48:07.898094+03:30	58	2
62	order_images/IMG_7511.jpeg	2025-07-17 10:48:58.574614+03:30	60	2
63	order_images/IMG_7510.jpeg	2025-07-17 10:49:08.806371+03:30	59	2
64	order_images/IMG_7509.jpeg	2025-07-17 10:49:14.240183+03:30	59	2
65	order_images/IMG_7515.jpeg	2025-07-17 12:52:43.848287+03:30	61	2
66	order_images/IMG_7519.jpeg	2025-07-17 19:39:37.921269+03:30	63	2
67	order_images/IMG_7526.jpeg	2025-07-17 19:43:06.998021+03:30	62	2
68	order_images/IMG_7525.jpeg	2025-07-17 19:43:12.686601+03:30	62	2
69	order_images/IMG_7524.jpeg	2025-07-17 19:43:18.513026+03:30	62	2
70	order_images/IMG_7523.jpeg	2025-07-17 19:43:24.974116+03:30	62	2
71	order_images/IMG_7522.jpeg	2025-07-17 19:43:33.797185+03:30	62	2
72	order_images/IMG_7521.jpeg	2025-07-17 19:43:40.852554+03:30	62	2
73	order_images/IMG_7520.jpeg	2025-07-17 19:43:46.874945+03:30	62	2
74	order_images/IMG_7534.jpeg	2025-07-19 13:45:21.683081+03:30	68	2
75	order_images/IMG_7535.jpeg	2025-07-19 13:46:17.405134+03:30	69	2
76	order_images/IMG_7536.jpeg	2025-07-19 13:46:57.301285+03:30	67	2
77	order_images/IMG_7538.jpeg	2025-07-19 13:49:14.442274+03:30	66	2
78	order_images/IMG_7537.jpeg	2025-07-19 13:49:19.428228+03:30	66	2
79	order_images/IMG_7543.jpeg	2025-07-19 13:51:18.839062+03:30	65	2
80	order_images/IMG_7542.jpeg	2025-07-19 13:51:26.270233+03:30	65	2
81	order_images/IMG_7541.jpeg	2025-07-19 13:51:30.491143+03:30	65	2
82	order_images/IMG_7540.jpeg	2025-07-19 13:51:35.727781+03:30	65	2
83	order_images/IMG_7539.jpeg	2025-07-19 13:51:51.690769+03:30	65	2
84	order_images/IMG_7539_bRQpNGw.jpeg	2025-07-19 13:53:22.608657+03:30	65	2
85	order_images/IMG_7545.jpeg	2025-07-19 14:40:14.435786+03:30	67	2
86	order_images/IMG_7546.jpeg	2025-07-19 14:41:04.046773+03:30	70	2
87	order_images/IMG_7550.jpeg	2025-07-19 16:15:54.717334+03:30	71	2
88	order_images/IMG_7551.jpeg	2025-07-19 16:16:24.047199+03:30	73	2
89	order_images/IMG_7555.jpeg	2025-07-19 16:40:51.163137+03:30	74	2
90	order_images/IMG_7554.jpeg	2025-07-19 16:40:56.525174+03:30	74	2
91	order_images/IMG_7553.jpeg	2025-07-19 16:41:06.803254+03:30	74	2
92	order_images/IMG_7557.jpeg	2025-07-19 17:20:30.74281+03:30	78	2
93	order_images/IMG_7558.jpeg	2025-07-19 17:21:05.565376+03:30	75	2
94	order_images/IMG_7561.jpeg	2025-07-19 17:22:42.316945+03:30	77	2
95	order_images/IMG_7560.jpeg	2025-07-19 17:22:48.601691+03:30	77	2
96	order_images/IMG_7559.jpeg	2025-07-19 17:22:59.782191+03:30	76	2
97	order_images/IMG_7560_grx4QZH.jpeg	2025-07-19 17:23:06.406606+03:30	76	2
98	order_images/IMG_7569.jpeg	2025-07-19 18:14:46.014805+03:30	80	2
99	order_images/IMG_7568.jpeg	2025-07-19 18:14:50.583676+03:30	80	2
100	order_images/IMG_7567.jpeg	2025-07-19 18:14:54.938221+03:30	80	2
101	order_images/IMG_7566.jpeg	2025-07-19 18:14:59.315363+03:30	80	2
102	order_images/IMG_7565.jpeg	2025-07-19 18:15:05.750154+03:30	80	2
103	order_images/IMG_7564.jpeg	2025-07-19 18:15:11.306549+03:30	80	2
104	order_images/IMG_7572.jpeg	2025-07-19 18:15:54.353014+03:30	79	2
105	order_images/IMG_7571.jpeg	2025-07-19 18:15:58.721723+03:30	79	2
106	order_images/IMG_7570.jpeg	2025-07-19 18:16:03.057517+03:30	79	2
107	order_images/IMG_7582.jpeg	2025-07-20 11:53:21.984475+03:30	81	2
108	order_images/IMG_7585.jpeg	2025-07-20 13:14:36.06165+03:30	82	2
109	order_images/IMG_7589.jpeg	2025-07-20 15:49:25.18746+03:30	83	2
110	order_images/IMG_7590.jpeg	2025-07-20 15:50:26.664138+03:30	84	2
111	order_images/IMG_7591.jpeg	2025-07-20 15:51:09.389628+03:30	85	2
112	order_images/IMG_7593.jpeg	2025-07-20 16:11:04.251753+03:30	86	2
113	order_images/IMG_7601.jpeg	2025-07-20 17:07:30.707572+03:30	87	2
114	order_images/IMG_7600.jpeg	2025-07-20 17:07:37.665888+03:30	87	2
115	order_images/IMG_7599.jpeg	2025-07-20 17:07:44.052814+03:30	87	2
116	order_images/IMG_7598.jpeg	2025-07-20 17:07:49.989535+03:30	87	2
117	order_images/IMG_7597.jpeg	2025-07-20 17:07:59.29002+03:30	87	2
118	order_images/IMG_7596.jpeg	2025-07-20 17:08:05.50469+03:30	87	2
119	order_images/IMG_7595.jpeg	2025-07-20 17:08:12.954344+03:30	87	2
120	order_images/IMG_7602.jpeg	2025-07-20 17:08:44.248986+03:30	88	2
121	order_images/IMG_7612.jpeg	2025-07-21 11:27:16.301477+03:30	89	2
122	order_images/IMG_7615.jpeg	2025-07-21 13:45:09.417775+03:30	90	2
123	order_images/IMG_7621.jpeg	2025-07-21 15:20:10.794266+03:30	91	2
124	order_images/IMG_7630.jpeg	2025-07-21 17:37:01.40133+03:30	92	2
125	order_images/IMG_7629.jpeg	2025-07-21 17:37:06.174883+03:30	92	2
126	order_images/IMG_7628.jpeg	2025-07-21 17:37:11.098708+03:30	92	2
127	order_images/IMG_7627.jpeg	2025-07-21 17:37:16.369926+03:30	92	2
128	order_images/IMG_7626.jpeg	2025-07-21 17:37:22.764914+03:30	92	2
129	order_images/IMG_7625.jpeg	2025-07-21 17:37:29.846721+03:30	92	2
130	order_images/IMG_7624.jpeg	2025-07-21 17:37:36.362415+03:30	92	2
131	order_images/IMG_7623.jpeg	2025-07-21 17:37:42.60692+03:30	92	2
132	order_images/IMG_7648.jpeg	2025-07-22 15:12:03.750211+03:30	93	2
133	order_images/IMG_7649.jpeg	2025-07-22 15:13:05.607379+03:30	94	2
134	order_images/IMG_7650.jpeg	2025-07-22 15:13:43.230233+03:30	95	2
135	order_images/IMG_7651.jpeg	2025-07-22 16:18:53.397953+03:30	97	2
136	order_images/IMG_7652.jpeg	2025-07-22 16:20:27.357501+03:30	96	2
137	order_images/IMG_7655.jpeg	2025-07-22 18:15:26.966463+03:30	99	2
138	order_images/IMG_7657.jpeg	2025-07-22 18:16:23.02405+03:30	98	2
139	order_images/IMG_7656.jpeg	2025-07-22 18:16:27.999683+03:30	98	2
140	order_images/IMG_7673.jpeg	2025-07-23 19:01:07.124913+03:30	109	2
141	order_images/IMG_7672.jpeg	2025-07-23 19:01:11.879111+03:30	109	2
142	order_images/IMG_7671.jpeg	2025-07-23 19:01:16.375267+03:30	109	2
143	order_images/IMG_7670.jpeg	2025-07-23 19:01:21.097327+03:30	109	2
144	order_images/IMG_7669.jpeg	2025-07-23 19:01:27.948936+03:30	109	2
145	order_images/IMG_7668.jpeg	2025-07-23 19:01:33.870388+03:30	109	2
146	order_images/IMG_7675.jpeg	2025-07-23 19:02:20.037506+03:30	108	2
147	order_images/IMG_7674.jpeg	2025-07-23 19:02:24.915181+03:30	108	2
148	order_images/IMG_7677.jpeg	2025-07-23 19:03:07.190643+03:30	107	2
149	order_images/IMG_7676.jpeg	2025-07-23 19:03:11.722013+03:30	107	2
150	order_images/IMG_7678.jpeg	2025-07-23 19:03:45.851819+03:30	106	2
151	order_images/IMG_7679.jpeg	2025-07-23 19:04:18.735239+03:30	105	2
152	order_images/IMG_7681.jpeg	2025-07-23 19:05:01.249694+03:30	104	2
153	order_images/IMG_7680.jpeg	2025-07-23 19:05:08.115156+03:30	104	2
154	order_images/IMG_7683.jpeg	2025-07-23 19:06:05.232893+03:30	103	2
155	order_images/IMG_7682.jpeg	2025-07-23 19:06:09.808611+03:30	103	2
156	order_images/IMG_7684.jpeg	2025-07-23 19:07:19.536983+03:30	102	2
157	order_images/IMG_7685.jpeg	2025-07-23 19:07:50.134174+03:30	101	2
158	order_images/IMG_7693.jpeg	2025-07-24 15:11:54.690212+03:30	118	2
159	order_images/IMG_7697.jpeg	2025-07-24 15:13:10.594436+03:30	117	2
160	order_images/IMG_7696.jpeg	2025-07-24 15:13:15.653955+03:30	117	2
161	order_images/IMG_7695.jpeg	2025-07-24 15:13:21.267672+03:30	117	2
162	order_images/IMG_7694.jpeg	2025-07-24 15:13:26.356211+03:30	117	2
163	order_images/IMG_7698.jpeg	2025-07-24 15:13:50.787494+03:30	116	2
164	order_images/IMG_7699.jpeg	2025-07-24 15:14:19.192607+03:30	115	2
165	order_images/IMG_7700.jpeg	2025-07-24 15:14:48.476067+03:30	114	2
166	order_images/IMG_7701.jpeg	2025-07-24 15:15:20.83815+03:30	113	2
167	order_images/IMG_7702.jpeg	2025-07-24 15:15:49.548913+03:30	112	2
168	order_images/IMG_7703.jpeg	2025-07-24 15:16:17.760474+03:30	111	2
169	order_images/IMG_7704.jpeg	2025-07-24 15:17:10.247534+03:30	110	2
170	order_images/IMG_7742.jpeg	2025-07-26 18:06:50.15223+03:30	128	2
171	order_images/IMG_7741.jpeg	2025-07-26 18:06:54.742526+03:30	128	2
172	order_images/IMG_7740.jpeg	2025-07-26 18:06:59.533663+03:30	128	2
173	order_images/IMG_7739.jpeg	2025-07-26 18:07:04.245754+03:30	128	2
174	order_images/IMG_7738.jpeg	2025-07-26 18:07:10.103105+03:30	128	2
175	order_images/IMG_7737.jpeg	2025-07-26 18:07:15.944916+03:30	128	2
176	order_images/IMG_7736.jpeg	2025-07-26 18:07:21.825131+03:30	128	2
177	order_images/IMG_7735.jpeg	2025-07-26 18:07:27.779926+03:30	128	2
178	order_images/IMG_7734.jpeg	2025-07-26 18:07:33.822485+03:30	128	2
179	order_images/IMG_7733.jpeg	2025-07-26 18:07:40.068525+03:30	128	2
180	order_images/IMG_7732.jpeg	2025-07-26 18:07:49.36172+03:30	128	2
181	order_images/IMG_7731.jpeg	2025-07-26 18:07:56.741075+03:30	128	2
182	order_images/IMG_7730.jpeg	2025-07-26 18:08:03.621808+03:30	128	2
183	order_images/IMG_7729.jpeg	2025-07-26 18:08:10.16292+03:30	128	2
184	order_images/IMG_7748.jpeg	2025-07-26 18:09:30.166692+03:30	127	2
185	order_images/IMG_7747.jpeg	2025-07-26 18:09:34.795962+03:30	127	2
186	order_images/IMG_7746.jpeg	2025-07-26 18:09:39.095702+03:30	127	2
187	order_images/IMG_7745.jpeg	2025-07-26 18:09:44.150791+03:30	127	2
188	order_images/IMG_7744.jpeg	2025-07-26 18:09:49.315583+03:30	127	2
189	order_images/IMG_7743.jpeg	2025-07-26 18:09:55.01561+03:30	127	2
190	order_images/IMG_7749.jpeg	2025-07-26 18:10:41.147493+03:30	124	2
191	order_images/IMG_7751.jpeg	2025-07-26 18:11:19.71525+03:30	126	2
192	order_images/IMG_7750.jpeg	2025-07-26 18:11:24.281654+03:30	126	2
193	order_images/IMG_7752.jpeg	2025-07-26 18:12:04.117148+03:30	125	2
194	order_images/IMG_7753.jpeg	2025-07-26 18:12:36.283181+03:30	123	2
195	order_images/IMG_7754.jpeg	2025-07-26 18:13:52.10711+03:30	121	2
196	order_images/IMG_7755.jpeg	2025-07-26 18:14:38.968649+03:30	120	2
197	order_images/IMG_7761.jpeg	2025-07-26 19:30:10.885818+03:30	122	2
198	order_images/IMG_7760.jpeg	2025-07-26 19:30:15.185749+03:30	122	2
199	order_images/IMG_7759.jpeg	2025-07-26 19:30:19.271362+03:30	122	2
200	order_images/IMG_7758.jpeg	2025-07-26 19:30:23.273566+03:30	122	2
201	order_images/IMG_7783.jpeg	2025-07-27 19:33:57.314371+03:30	135	2
202	order_images/IMG_7782.jpeg	2025-07-27 19:34:13.623458+03:30	135	2
203	order_images/IMG_7781.jpeg	2025-07-27 19:34:18.528027+03:30	135	2
204	order_images/IMG_7780.jpeg	2025-07-27 19:34:23.222128+03:30	135	2
205	order_images/IMG_7779.jpeg	2025-07-27 19:34:30.149151+03:30	135	2
206	order_images/IMG_7778.jpeg	2025-07-27 19:34:39.25855+03:30	135	2
207	order_images/IMG_7777.jpeg	2025-07-27 19:34:44.812495+03:30	135	2
208	order_images/IMG_7786.jpeg	2025-07-27 19:35:27.81866+03:30	134	2
209	order_images/IMG_7785.jpeg	2025-07-27 19:35:32.486386+03:30	134	2
210	order_images/IMG_7784.jpeg	2025-07-27 19:35:37.695834+03:30	134	2
211	order_images/IMG_7787.jpeg	2025-07-27 19:36:12.676857+03:30	133	2
212	order_images/IMG_7788.jpeg	2025-07-27 19:36:45.030916+03:30	132	2
213	order_images/IMG_7790.jpeg	2025-07-27 19:37:59.576359+03:30	131	2
214	order_images/IMG_7789.jpeg	2025-07-27 19:38:04.192474+03:30	131	2
215	order_images/IMG_7791.jpeg	2025-07-27 19:38:29.834856+03:30	130	2
216	order_images/IMG_7792.jpeg	2025-07-27 19:38:56.035304+03:30	129	2
217	order_images/IMG_7820.jpeg	2025-07-29 18:18:19.671589+03:30	152	2
218	order_images/IMG_7825.jpeg	2025-07-29 18:19:22.540766+03:30	151	2
219	order_images/IMG_7824.jpeg	2025-07-29 18:19:29.619252+03:30	151	2
220	order_images/IMG_7823.jpeg	2025-07-29 18:19:37.283581+03:30	151	2
221	order_images/IMG_7822.jpeg	2025-07-29 18:19:44.637189+03:30	151	2
222	order_images/IMG_7821.jpeg	2025-07-29 18:19:55.086272+03:30	151	2
223	order_images/IMG_7821_7e0T9vB.jpeg	2025-07-29 18:20:57.954698+03:30	150	2
224	order_images/IMG_7829.jpeg	2025-07-29 18:22:35.738844+03:30	150	2
225	order_images/IMG_7828.jpeg	2025-07-29 18:22:42.619874+03:30	150	2
226	order_images/IMG_7827.jpeg	2025-07-29 18:22:49.214982+03:30	150	2
227	order_images/IMG_7830.jpeg	2025-07-29 18:23:47.909931+03:30	149	2
228	order_images/IMG_7831.jpeg	2025-07-29 18:24:26.898682+03:30	148	2
229	order_images/IMG_7832.jpeg	2025-07-29 18:25:01.928196+03:30	147	2
230	order_images/IMG_7834.jpeg	2025-07-29 18:25:41.112478+03:30	146	2
231	order_images/IMG_7833.jpeg	2025-07-29 18:25:46.046828+03:30	146	2
232	order_images/IMG_7835.jpeg	2025-07-29 18:26:21.318508+03:30	145	2
233	order_images/IMG_7836.jpeg	2025-07-29 18:26:50.53629+03:30	144	2
234	order_images/IMG_7827_y7yhkUm.jpeg	2025-07-29 18:27:15.039442+03:30	143	2
235	order_images/IMG_7838.jpeg	2025-07-29 18:28:08.508979+03:30	142	2
236	order_images/IMG_7848.jpeg	2025-07-30 18:17:37.51688+03:30	159	2
237	order_images/IMG_7849.jpeg	2025-07-30 18:18:00.170458+03:30	158	2
238	order_images/IMG_7850.jpeg	2025-07-30 18:18:37.720914+03:30	157	2
239	order_images/IMG_7850_UqFawnJ.jpeg	2025-07-30 18:18:41.920718+03:30	157	2
240	order_images/IMG_7857.jpeg	2025-07-30 18:20:25.62457+03:30	156	2
241	order_images/IMG_7856.jpeg	2025-07-30 18:20:30.152132+03:30	156	2
242	order_images/IMG_7855.jpeg	2025-07-30 18:20:34.298085+03:30	156	2
243	order_images/IMG_7854.jpeg	2025-07-30 18:20:38.434159+03:30	156	2
244	order_images/IMG_7853.jpeg	2025-07-30 18:20:43.756912+03:30	156	2
245	order_images/IMG_7852.jpeg	2025-07-30 18:20:49.257428+03:30	156	2
246	order_images/IMG_7851.jpeg	2025-07-30 18:20:54.751013+03:30	156	2
247	order_images/IMG_7862.jpeg	2025-07-30 18:22:26.739492+03:30	155	2
248	order_images/IMG_7861.jpeg	2025-07-30 18:22:31.168999+03:30	155	2
249	order_images/IMG_7860.jpeg	2025-07-30 18:22:36.134848+03:30	155	2
250	order_images/IMG_7859.jpeg	2025-07-30 18:22:41.000486+03:30	155	2
251	order_images/IMG_7858.jpeg	2025-07-30 18:22:46.216314+03:30	155	2
252	order_images/IMG_7864.jpeg	2025-07-30 18:23:31.349703+03:30	154	2
253	order_images/IMG_7863.jpeg	2025-07-30 18:23:35.523054+03:30	154	2
254	order_images/IMG_7865.jpeg	2025-07-30 18:23:59.906632+03:30	153	2
255	order_images/IMG_7878.jpeg	2025-08-01 23:24:16.081469+03:30	164	2
256	order_images/IMG_7877.jpeg	2025-08-01 23:24:21.078829+03:30	164	2
257	order_images/IMG_7876.jpeg	2025-08-01 23:24:26.461048+03:30	164	2
258	order_images/IMG_7879.jpeg	2025-08-01 23:24:50.237015+03:30	163	2
259	order_images/IMG_7880.jpeg	2025-08-01 23:25:19.925725+03:30	162	2
260	order_images/IMG_7881.jpeg	2025-08-01 23:25:46.247935+03:30	161	2
261	order_images/IMG_7882.jpeg	2025-08-01 23:26:22.348597+03:30	160	2
262	order_images/IMG_7907.jpeg	2025-08-02 20:35:17.100023+03:30	170	2
263	order_images/IMG_7906.jpeg	2025-08-02 20:35:21.730582+03:30	170	2
264	order_images/IMG_7905.jpeg	2025-08-02 20:35:26.186925+03:30	170	2
265	order_images/IMG_7916.jpeg	2025-08-02 20:37:23.376425+03:30	169	2
266	order_images/IMG_7915.jpeg	2025-08-02 20:37:27.782253+03:30	169	2
267	order_images/IMG_7914.jpeg	2025-08-02 20:37:32.393115+03:30	169	2
268	order_images/IMG_7913.jpeg	2025-08-02 20:37:36.603306+03:30	169	2
269	order_images/IMG_7912.jpeg	2025-08-02 20:37:41.292666+03:30	169	2
270	order_images/IMG_7911.jpeg	2025-08-02 20:37:45.752919+03:30	169	2
271	order_images/IMG_7910.jpeg	2025-08-02 20:37:50.894723+03:30	169	2
272	order_images/IMG_7909.jpeg	2025-08-02 20:37:56.340446+03:30	169	2
273	order_images/IMG_7908.jpeg	2025-08-02 20:38:01.523668+03:30	169	2
274	order_images/IMG_7920.jpeg	2025-08-02 20:38:53.451733+03:30	168	2
275	order_images/IMG_7919.jpeg	2025-08-02 20:38:57.797984+03:30	168	2
276	order_images/IMG_7918.jpeg	2025-08-02 20:39:01.897809+03:30	168	2
277	order_images/IMG_7917.jpeg	2025-08-02 20:39:06.580581+03:30	168	2
278	order_images/IMG_7922.jpeg	2025-08-02 20:39:40.250479+03:30	167	2
279	order_images/IMG_7921.jpeg	2025-08-02 20:39:46.239404+03:30	167	2
280	order_images/IMG_7923.jpeg	2025-08-02 20:40:25.910527+03:30	166	2
281	order_images/IMG_7924.jpeg	2025-08-02 20:40:56.473394+03:30	165	2
282	order_images/IMG_7949.jpeg	2025-08-04 14:25:05.710054+03:30	181	2
283	order_images/IMG_7948.jpeg	2025-08-04 14:25:11.880632+03:30	181	2
284	order_images/IMG_7947.jpeg	2025-08-04 14:25:17.056947+03:30	181	2
285	order_images/IMG_7946.jpeg	2025-08-04 14:25:21.500694+03:30	181	2
286	order_images/IMG_7945.jpeg	2025-08-04 14:25:26.412049+03:30	181	2
287	order_images/IMG_7944.jpeg	2025-08-04 14:25:31.538927+03:30	181	2
288	order_images/IMG_7952.jpeg	2025-08-04 14:26:47.055572+03:30	180	2
289	order_images/IMG_7951.jpeg	2025-08-04 14:26:51.149222+03:30	180	2
290	order_images/IMG_7950.jpeg	2025-08-04 14:26:55.466034+03:30	180	2
291	order_images/IMG_7955.jpeg	2025-08-04 14:27:40.999727+03:30	179	2
292	order_images/IMG_7954.jpeg	2025-08-04 14:27:45.370105+03:30	179	2
293	order_images/IMG_7953.jpeg	2025-08-04 14:27:49.266253+03:30	179	2
294	order_images/IMG_7956.jpeg	2025-08-04 14:28:12.370628+03:30	178	2
295	order_images/IMG_7957.jpeg	2025-08-04 14:28:41.371239+03:30	177	2
296	order_images/IMG_7958.jpeg	2025-08-04 14:29:01.821935+03:30	176	2
297	order_images/IMG_7960.jpeg	2025-08-04 14:29:42.437159+03:30	175	2
298	order_images/IMG_7959.jpeg	2025-08-04 14:29:47.550358+03:30	175	2
299	order_images/IMG_7962.jpeg	2025-08-04 14:30:49.888201+03:30	174	2
300	order_images/IMG_7961.jpeg	2025-08-04 14:30:54.137226+03:30	174	2
301	order_images/IMG_7963.jpeg	2025-08-04 14:31:21.092143+03:30	173	2
302	order_images/IMG_7964.jpeg	2025-08-04 14:31:49.875274+03:30	172	2
303	order_images/IMG_7965.jpeg	2025-08-04 14:32:20.610459+03:30	171	2
304	order_images/IMG_7976.jpeg	2025-08-05 12:32:37.155163+03:30	189	2
305	order_images/IMG_7977.jpeg	2025-08-05 12:32:58.860415+03:30	188	2
306	order_images/IMG_7980.jpeg	2025-08-05 12:33:56.351707+03:30	187	2
307	order_images/IMG_7979.jpeg	2025-08-05 12:34:00.416659+03:30	187	2
308	order_images/IMG_7978.jpeg	2025-08-05 12:34:04.686541+03:30	187	2
309	order_images/IMG_7984.jpeg	2025-08-05 12:35:01.541047+03:30	186	2
310	order_images/IMG_7983.jpeg	2025-08-05 12:35:05.834159+03:30	186	2
311	order_images/IMG_7982.jpeg	2025-08-05 12:35:10.14637+03:30	186	2
312	order_images/IMG_7981.jpeg	2025-08-05 12:35:15.32118+03:30	186	2
313	order_images/IMG_7985.jpeg	2025-08-05 12:35:50.212561+03:30	185	2
314	order_images/IMG_7986.jpeg	2025-08-05 12:36:16.221925+03:30	184	2
342	order_images/IMG_7987.jpeg	2025-08-05 12:40:01.495578+03:30	183	2
343	order_images/IMG_7989.jpeg	2025-08-05 12:40:56.742641+03:30	182	2
344	order_images/IMG_7988.jpeg	2025-08-05 12:41:01.271439+03:30	182	2
345	order_images/IMG_8009.jpeg	2025-08-06 13:06:59.729176+03:30	196	2
346	order_images/IMG_8010.jpeg	2025-08-06 13:07:50.581231+03:30	195	2
347	order_images/IMG_8012.jpeg	2025-08-06 13:08:21.677008+03:30	194	2
348	order_images/IMG_8011.jpeg	2025-08-06 13:08:25.800146+03:30	194	2
349	order_images/IMG_8013.jpeg	2025-08-06 13:08:51.828929+03:30	193	2
350	order_images/IMG_8014.jpeg	2025-08-06 13:09:15.111966+03:30	192	2
351	order_images/IMG_8015.jpeg	2025-08-06 13:09:39.766758+03:30	191	2
352	order_images/IMG_8017.jpeg	2025-08-06 13:10:15.58401+03:30	190	2
353	order_images/IMG_8016.jpeg	2025-08-06 13:10:19.62608+03:30	190	2
354	order_images/IMG_8027.jpeg	2025-08-07 11:36:26.932952+03:30	202	2
355	order_images/IMG_8026.jpeg	2025-08-07 11:36:34.52567+03:30	202	2
356	order_images/IMG_8025.jpeg	2025-08-07 11:36:40.17174+03:30	202	2
357	order_images/IMG_8024.jpeg	2025-08-07 11:36:45.56466+03:30	202	2
358	order_images/IMG_8023.jpeg	2025-08-07 11:36:51.166816+03:30	202	2
359	order_images/IMG_8032.jpeg	2025-08-07 11:40:44.527144+03:30	201	2
360	order_images/IMG_8031.jpeg	2025-08-07 11:40:49.383788+03:30	201	2
361	order_images/IMG_8030.jpeg	2025-08-07 11:40:55.374193+03:30	201	2
362	order_images/IMG_8029.jpeg	2025-08-07 11:41:01.026858+03:30	201	2
363	order_images/IMG_8028.jpeg	2025-08-07 11:41:07.530342+03:30	201	2
364	order_images/IMG_8033.jpeg	2025-08-07 11:41:35.699021+03:30	200	2
365	order_images/IMG_8034.jpeg	2025-08-07 11:42:01.514823+03:30	199	2
366	order_images/IMG_8036.jpeg	2025-08-07 11:42:44.97496+03:30	198	2
367	order_images/IMG_8035.jpeg	2025-08-07 11:42:51.408862+03:30	198	2
368	order_images/IMG_8037.jpeg	2025-08-07 11:44:01.99322+03:30	197	2
369	order_images/IMG_8072.jpeg	2025-08-10 13:06:40.632171+03:30	224	2
370	order_images/IMG_8071.jpeg	2025-08-10 13:06:44.763897+03:30	224	2
371	order_images/IMG_8070.jpeg	2025-08-10 13:06:49.29596+03:30	224	2
372	order_images/IMG_8069.jpeg	2025-08-10 13:06:54.45187+03:30	224	2
373	order_images/IMG_8068.jpeg	2025-08-10 13:06:59.050578+03:30	224	2
374	order_images/IMG_8067.jpeg	2025-08-10 13:07:04.189551+03:30	224	2
375	order_images/IMG_8075.jpeg	2025-08-10 13:07:59.799443+03:30	223	2
376	order_images/IMG_8074.jpeg	2025-08-10 13:08:07.842418+03:30	223	2
377	order_images/IMG_8073.jpeg	2025-08-10 13:08:12.334212+03:30	223	2
378	order_images/IMG_8076.jpeg	2025-08-10 13:08:35.172476+03:30	222	2
379	order_images/IMG_8077.jpeg	2025-08-10 13:09:00.742272+03:30	221	2
380	order_images/IMG_8078.jpeg	2025-08-10 13:10:00.017123+03:30	220	2
381	order_images/IMG_8080.jpeg	2025-08-10 13:10:47.243443+03:30	219	2
382	order_images/IMG_8079.jpeg	2025-08-10 13:10:51.470511+03:30	219	2
383	order_images/IMG_8081.jpeg	2025-08-10 13:11:19.628789+03:30	218	2
384	order_images/IMG_8082.jpeg	2025-08-10 13:11:44.946781+03:30	217	2
385	order_images/IMG_8083.jpeg	2025-08-10 13:12:21.989962+03:30	216	2
386	order_images/IMG_8084.jpeg	2025-08-10 13:12:53.325394+03:30	215	2
387	order_images/IMG_8085.jpeg	2025-08-10 13:13:20.260782+03:30	214	2
388	order_images/IMG_8086.jpeg	2025-08-10 13:14:05.715282+03:30	213	2
389	order_images/IMG_8087.jpeg	2025-08-10 13:14:56.681789+03:30	210	2
390	order_images/IMG_8088.jpeg	2025-08-10 13:15:35.078268+03:30	208	2
391	order_images/IMG_8090.jpeg	2025-08-10 13:16:18.39862+03:30	207	2
392	order_images/IMG_8089.jpeg	2025-08-10 13:16:24.123679+03:30	207	2
393	order_images/IMG_8092.jpeg	2025-08-10 13:17:42.708274+03:30	204	2
394	order_images/IMG_8091.jpeg	2025-08-10 13:17:58.811274+03:30	206	2
395	order_images/IMG_8093.jpeg	2025-08-10 13:18:40.70596+03:30	203	2
396	order_images/IMG_8107.jpeg	2025-08-11 14:01:30.009611+03:30	234	2
397	order_images/IMG_8106.jpeg	2025-08-11 14:01:34.355403+03:30	234	2
398	order_images/IMG_8113.jpeg	2025-08-11 14:02:58.907842+03:30	235	2
399	order_images/IMG_8112.jpeg	2025-08-11 14:03:02.995966+03:30	235	2
400	order_images/IMG_8111.jpeg	2025-08-11 14:03:07.012792+03:30	235	2
401	order_images/IMG_8110.jpeg	2025-08-11 14:03:11.456977+03:30	235	2
402	order_images/IMG_8109.jpeg	2025-08-11 14:03:15.492363+03:30	235	2
403	order_images/IMG_8108.jpeg	2025-08-11 14:03:20.329416+03:30	235	2
404	order_images/IMG_8117.jpeg	2025-08-11 14:04:13.159082+03:30	233	2
405	order_images/IMG_8116.jpeg	2025-08-11 14:04:17.071517+03:30	233	2
406	order_images/IMG_8115.jpeg	2025-08-11 14:04:21.264864+03:30	233	2
407	order_images/IMG_8114.jpeg	2025-08-11 14:04:26.047426+03:30	233	2
408	order_images/IMG_8119.jpeg	2025-08-11 14:05:00.949775+03:30	232	2
409	order_images/IMG_8118.jpeg	2025-08-11 14:05:05.090795+03:30	232	2
410	order_images/IMG_8120.jpeg	2025-08-11 14:05:31.942216+03:30	230	2
411	order_images/IMG_8121.jpeg	2025-08-11 14:05:54.180936+03:30	229	2
412	order_images/IMG_8127.jpeg	2025-08-11 14:07:32.496048+03:30	228	2
413	order_images/IMG_8126.jpeg	2025-08-11 14:07:36.732203+03:30	228	2
414	order_images/IMG_8125.jpeg	2025-08-11 14:07:40.745382+03:30	228	2
415	order_images/IMG_8124.jpeg	2025-08-11 14:07:45.343409+03:30	228	2
416	order_images/IMG_8123.jpeg	2025-08-11 14:07:49.772538+03:30	228	2
417	order_images/IMG_8122.jpeg	2025-08-11 14:07:54.77141+03:30	228	2
418	order_images/IMG_8128.jpeg	2025-08-11 14:08:22.213627+03:30	226	2
419	order_images/IMG_8129.jpeg	2025-08-11 14:08:47.275077+03:30	225	2
420	order_images/IMG_8147.jpeg	2025-08-13 12:52:44.942249+03:30	252	2
421	order_images/IMG_8146.jpeg	2025-08-13 12:52:49.581306+03:30	252	2
422	order_images/IMG_8145.jpeg	2025-08-13 12:52:54.195157+03:30	252	2
423	order_images/IMG_8144.jpeg	2025-08-13 12:52:58.461962+03:30	252	2
424	order_images/IMG_8153.jpeg	2025-08-13 12:54:30.14103+03:30	251	2
425	order_images/IMG_8152.jpeg	2025-08-13 12:54:34.613564+03:30	251	2
426	order_images/IMG_8151.jpeg	2025-08-13 12:54:38.892421+03:30	251	2
427	order_images/IMG_8150.jpeg	2025-08-13 12:54:43.101184+03:30	251	2
428	order_images/IMG_8149.jpeg	2025-08-13 12:54:48.320146+03:30	251	2
429	order_images/IMG_8148.jpeg	2025-08-13 12:54:55.071121+03:30	251	2
430	order_images/IMG_8154.jpeg	2025-08-13 12:55:18.210043+03:30	250	2
431	order_images/IMG_8156.jpeg	2025-08-13 12:55:54.113109+03:30	249	2
432	order_images/IMG_8155.jpeg	2025-08-13 12:56:08.247596+03:30	247	2
433	order_images/IMG_8157.jpeg	2025-08-13 12:56:33.990377+03:30	248	2
434	order_images/IMG_8158.jpeg	2025-08-13 12:56:59.247808+03:30	246	2
435	order_images/IMG_8159.jpeg	2025-08-13 12:58:09.895066+03:30	244	2
436	order_images/IMG_8188.jpeg	2025-08-17 11:12:24.618284+03:30	269	2
437	order_images/IMG_8187.jpeg	2025-08-17 11:12:28.951588+03:30	269	2
438	order_images/IMG_8186.jpeg	2025-08-17 11:12:33.03501+03:30	269	2
439	order_images/IMG_8185.jpeg	2025-08-17 11:12:37.054622+03:30	269	2
440	order_images/IMG_8184.jpeg	2025-08-17 11:12:42.08908+03:30	269	2
441	order_images/IMG_8183.jpeg	2025-08-17 11:12:47.136397+03:30	269	2
442	order_images/IMG_8182.jpeg	2025-08-17 11:12:53.112466+03:30	269	2
443	order_images/IMG_8189.jpeg	2025-08-17 11:13:41.815381+03:30	268	2
444	order_images/IMG_8191.jpeg	2025-08-17 11:14:13.007912+03:30	267	2
445	order_images/IMG_8190.jpeg	2025-08-17 11:14:17.366573+03:30	267	2
446	order_images/IMG_8192.jpeg	2025-08-17 11:14:46.387636+03:30	266	2
447	order_images/IMG_8193.jpeg	2025-08-17 11:15:48.446232+03:30	265	2
448	order_images/IMG_8195.jpeg	2025-08-17 11:17:56.768598+03:30	264	2
449	order_images/IMG_8194.jpeg	2025-08-17 11:18:06.686623+03:30	264	2
450	order_images/IMG_8196.jpeg	2025-08-17 11:18:40.766147+03:30	263	2
451	order_images/IMG_8213.jpeg	2025-08-18 12:41:48.80356+03:30	279	2
452	order_images/IMG_8212.jpeg	2025-08-18 12:41:54.694042+03:30	279	2
453	order_images/IMG_8211.jpeg	2025-08-18 12:42:00.066646+03:30	279	2
454	order_images/IMG_8218.jpeg	2025-08-18 12:43:05.671799+03:30	278	2
455	order_images/IMG_8217.jpeg	2025-08-18 12:43:11.260727+03:30	278	2
456	order_images/IMG_8216.jpeg	2025-08-18 12:43:16.004826+03:30	278	2
457	order_images/IMG_8215.jpeg	2025-08-18 12:43:20.809194+03:30	278	2
458	order_images/IMG_8214.jpeg	2025-08-18 12:43:26.131473+03:30	278	2
459	order_images/IMG_8219.jpeg	2025-08-18 12:43:49.750428+03:30	277	2
460	order_images/IMG_8220.jpeg	2025-08-18 12:44:44.104603+03:30	275	2
461	order_images/IMG_8223.jpeg	2025-08-18 12:45:30.607754+03:30	274	2
462	order_images/IMG_8222.jpeg	2025-08-18 12:45:34.708381+03:30	274	2
463	order_images/IMG_8221.jpeg	2025-08-18 12:45:39.040811+03:30	274	2
464	order_images/IMG_8225.jpeg	2025-08-18 12:46:12.674644+03:30	273	2
465	order_images/IMG_8224.jpeg	2025-08-18 12:46:16.569134+03:30	273	2
466	order_images/IMG_8227.jpeg	2025-08-18 12:46:50.92284+03:30	272	2
467	order_images/IMG_8226.jpeg	2025-08-18 12:46:54.887623+03:30	272	2
468	order_images/IMG_8228.jpeg	2025-08-18 12:47:24.034118+03:30	271	2
469	order_images/IMG_8229.jpeg	2025-08-18 12:47:50.657212+03:30	270	2
470	order_images/IMG_8239.jpeg	2025-08-19 13:35:41.565327+03:30	293	2
471	order_images/IMG_8238.jpeg	2025-08-19 13:35:46.59291+03:30	293	2
472	order_images/IMG_8240.jpeg	2025-08-19 13:36:12.458848+03:30	292	2
473	order_images/IMG_8241.jpeg	2025-08-19 13:36:44.537487+03:30	291	2
474	order_images/IMG_8250.jpeg	2025-08-19 13:39:24.784722+03:30	290	2
475	order_images/IMG_8249.jpeg	2025-08-19 13:39:31.576954+03:30	290	2
476	order_images/IMG_8248.jpeg	2025-08-19 13:39:37.425787+03:30	290	2
477	order_images/IMG_8247.jpeg	2025-08-19 13:39:42.728171+03:30	290	2
478	order_images/IMG_8246.jpeg	2025-08-19 13:39:50.11665+03:30	290	2
479	order_images/IMG_8245.jpeg	2025-08-19 13:39:58.061869+03:30	290	2
480	order_images/IMG_8244.jpeg	2025-08-19 13:40:04.189772+03:30	290	2
481	order_images/IMG_8240_zr70Gzn.jpeg	2025-08-19 13:40:11.149826+03:30	290	2
482	order_images/IMG_8242.jpeg	2025-08-19 13:40:17.397659+03:30	290	2
483	order_images/IMG_8252.jpeg	2025-08-19 13:41:51.01744+03:30	289	2
484	order_images/IMG_8251.jpeg	2025-08-19 13:41:55.553148+03:30	289	2
485	order_images/IMG_8251_YnUDtrX.jpeg	2025-08-19 13:42:31.98343+03:30	288	2
486	order_images/IMG_8254.jpeg	2025-08-19 13:43:18.17119+03:30	287	2
487	order_images/IMG_8253.jpeg	2025-08-19 13:43:23.438277+03:30	287	2
488	order_images/IMG_8253_nu5wkiC.jpeg	2025-08-19 13:43:43.43831+03:30	285	2
489	order_images/IMG_8257.jpeg	2025-08-19 13:44:40.091981+03:30	284	2
490	order_images/IMG_8256.jpeg	2025-08-19 13:44:44.943816+03:30	284	2
491	order_images/IMG_8255.jpeg	2025-08-19 13:44:49.413862+03:30	284	2
492	order_images/IMG_8258.jpeg	2025-08-19 13:45:16.089704+03:30	286	2
493	order_images/IMG_8259.jpeg	2025-08-19 13:47:37.607738+03:30	281	2
494	order_images/IMG_8261.jpeg	2025-08-19 13:48:18.767495+03:30	282	2
495	order_images/IMG_8260.jpeg	2025-08-19 13:48:23.037634+03:30	282	2
496	order_images/IMG_8262.jpeg	2025-08-19 13:49:10.17753+03:30	283	2
497	order_images/profile.png	2025-09-13 18:04:38.308181+03:30	524	34
498	order_images/Screenshot_2025-09-13_at_18.13.58.png	2025-09-13 18:14:09.486449+03:30	525	34
499	order_images/IMG_۲۰۲۵۱۰۰۲_۱۵۲۶۴۹.jpg	2025-10-04 12:13:47.602012+03:30	712	34
500	order_images/IMG_۲۰۲۵۱۰۰۴_۱۳۵۴۲۳.jpg	2025-10-04 13:55:27.988703+03:30	713	34
501	order_images/IMG_۲۰۲۵۱۰۰۴_۱۵۲۲۲۱.jpg	2025-10-04 15:27:08.211812+03:30	714	34
502	order_images/IMG_۲۰۲۵۱۰۰۴_۱۶۰۴۳۴.jpg	2025-10-04 17:06:29.885708+03:30	716	34
503	order_images/IMG_۲۰۲۵۱۰۰۴_۱۶۳۸۲۵.jpg	2025-10-04 17:08:32.145725+03:30	718	34
504	order_images/IMG_۲۰۲۵۱۰۰۴_۱۳۵۴۲۳_yGddPTT.jpg	2025-10-04 17:29:31.556713+03:30	713	34
505	order_images/IMG_۲۰۲۵۱۰۰۴_۱۶۳۸۲۵_ImWwMKh.jpg	2025-10-04 17:30:31.896645+03:30	718	34
506	order_images/IMG_۲۰۲۵۱۰۰۴_۱۶۳۸۱۹.jpg	2025-10-04 17:30:44.713792+03:30	718	34
507	order_images/Screenshot_2025-10-04_at_13.09.48.png	2025-10-04 17:57:00.837347+03:30	718	1
508	order_images/Screenshot_2025-10-04_at_13.29.28.png	2025-10-04 17:57:12.553996+03:30	718	1
509	order_images/Screenshot_2025-10-04_at_13.09.48_XHabOkT.png	2025-10-04 17:57:24.371497+03:30	718	1
510	order_images/IMG_20251004_163825.jpg	2025-10-04 18:02:00.414233+03:30	718	1
511	order_images/IMG_20251004_163819.jpg	2025-10-04 18:03:45.970308+03:30	718	34
512	order_images/IMG_20251004_163131.jpg	2025-10-04 18:04:12.137989+03:30	717	34
513	order_images/IMG_20251004_163053.jpg	2025-10-04 18:05:03.956078+03:30	717	34
514	order_images/IMG_20251004_163131_mXnbkLW.jpg	2025-10-04 18:05:39.158202+03:30	717	34
515	order_images/IMG_20251004_182738.jpg	2025-10-04 18:28:05.606123+03:30	719	34
516	order_images/IMG_20251004_135423.jpg	2025-10-04 18:31:21.06421+03:30	713	34
517	order_images/IMG_20251004_160434.jpg	2025-10-04 18:31:51.036555+03:30	716	34
518	order_images/IMG_20251004_155653.jpg	2025-10-04 18:32:10.496878+03:30	715	34
519	order_images/IMG_20251004_155656.jpg	2025-10-04 18:32:22.133372+03:30	715	34
520	order_images/IMG_20251004_152221.jpg	2025-10-04 18:33:12.9117+03:30	714	34
521	order_images/IMG_20251004_164609.jpg	2025-10-04 18:51:44.236669+03:30	720	34
522	order_images/IMG_20251004_164606.jpg	2025-10-04 18:51:53.746641+03:30	720	34
523	order_images/IMG_20251004_182337.jpg	2025-10-04 18:52:07.954384+03:30	720	34
524	order_images/IMG_20251002_152649.jpg	2025-10-04 18:52:18.385487+03:30	720	34
525	order_images/IMG_20251005_121053.jpg	2025-10-05 12:11:17.708633+03:30	721	34
526	order_images/IMG_20251005_122813.jpg	2025-10-05 12:28:25.691115+03:30	722	34
527	order_images/IMG_20251005_134242.jpg	2025-10-05 13:56:24.022289+03:30	724	34
528	order_images/IMG-20251005-WA0000.jpg	2025-10-05 13:56:41.381378+03:30	723	34
529	order_images/IMG_20251005_150722.jpg	2025-10-05 15:08:29.539465+03:30	726	34
530	order_images/IMG_20251005_144444.jpg	2025-10-05 15:08:47.785336+03:30	725	34
531	order_images/IMG_20251005_150742.jpg	2025-10-05 15:12:18.244012+03:30	727	34
532	order_images/IMG_20251005_154856.jpg	2025-10-05 15:49:14.080535+03:30	729	34
533	order_images/IMG_20251005_151336.jpg	2025-10-05 15:49:27.775767+03:30	728	34
534	order_images/IMG_20251005_165034.jpg	2025-10-05 16:50:53.977348+03:30	730	34
535	order_images/IMG_20251005_170837.jpg	2025-10-05 17:16:50.350123+03:30	731	34
536	order_images/IMG_20251005_171659.jpg	2025-10-05 17:17:26.720034+03:30	733	34
537	order_images/IMG_20251005_172829.jpg	2025-10-05 17:34:11.980221+03:30	734	34
538	order_images/IMG_20251005_175932.jpg	2025-10-05 17:59:58.624695+03:30	735	34
539	order_images/IMG_20251005_175924.jpg	2025-10-05 18:00:14.515675+03:30	735	34
540	order_images/IMG_20251005_171659_keP2aXQ.jpg	2025-10-05 18:04:50.75533+03:30	732	34
541	order_images/IMG_20251005_170801.jpg	2025-10-05 18:06:22.656944+03:30	732	34
542	order_images/IMG_20251005_170758.jpg	2025-10-05 18:08:46.651367+03:30	732	34
543	order_images/IMG_20251005_170754.jpg	2025-10-05 18:08:58.906264+03:30	732	34
544	order_images/IMG_20251005_170749.jpg	2025-10-05 18:09:14.54353+03:30	732	34
545	order_images/IMG_20251005_170735.jpg	2025-10-05 18:09:29.219501+03:30	732	34
546	order_images/IMG-20251005-WA0008.jpg	2025-10-05 18:36:06.329384+03:30	737	34
547	order_images/IMG-20251005-WA0009.jpg	2025-10-05 18:36:09.885466+03:30	737	34
548	order_images/IMG-20251005-WA0010.jpg	2025-10-05 18:36:15.39695+03:30	737	34
549	order_images/IMG-20251005-WA0006.jpg	2025-10-05 18:36:42.370799+03:30	736	34
550	order_images/IMG-20251005-WA0007.jpg	2025-10-05 18:36:51.243944+03:30	736	34
551	order_images/IMG-20251002-WA0000.jpg	2025-10-05 18:36:55.571447+03:30	736	34
552	order_images/IMG-20251005-WA0003.jpg	2025-10-05 18:37:00.808242+03:30	736	34
553	order_images/IMG-20251005-WA0005.jpg	2025-10-05 18:37:06.724133+03:30	736	34
554	order_images/IMG-20251005-WA0004.jpg	2025-10-05 18:37:14.010749+03:30	736	34
555	order_images/IMG-20251005-WA0002.jpg	2025-10-05 18:37:19.159604+03:30	736	34
556	order_images/IMG-20251005-WA00021.jpg	2025-10-05 18:37:24.49351+03:30	736	34
557	order_images/IMG_20251006_103447.jpg	2025-10-06 10:57:02.676675+03:30	738	34
558	order_images/1000110332.jpg	2025-10-06 12:48:49.715111+03:30	739	34
559	order_images/1000110333.jpg	2025-10-06 13:43:57.774065+03:30	740	34
560	order_images/IMG_20251006_154256.jpg	2025-10-06 15:44:13.195854+03:30	743	34
561	order_images/IMG_20251006_154247.jpg	2025-10-06 15:44:23.154948+03:30	743	34
562	order_images/IMG_20251006_154331.jpg	2025-10-06 15:44:48.643368+03:30	741	34
563	order_images/IMG_20251006_161658.jpg	2025-10-06 16:21:14.548701+03:30	746	34
564	order_images/IMG_20251006_155547.jpg	2025-10-06 16:21:46.389978+03:30	744	34
565	order_images/IMG_20251006_155551.jpg	2025-10-06 16:22:13.447616+03:30	742	34
566	order_images/IMG_20251006_161654.jpg	2025-10-06 16:24:22.849128+03:30	745	34
567	order_images/IMG_20251006_161651.jpg	2025-10-06 16:24:33.688647+03:30	745	34
568	order_images/IMG_20251006_161021.jpg	2025-10-06 16:24:46.418442+03:30	745	34
569	order_images/IMG_20251006_161018.jpg	2025-10-06 16:24:58.96849+03:30	745	34
570	order_images/IMG_20251006_170016.jpg	2025-10-06 17:00:45.501354+03:30	748	34
571	order_images/IMG_20251006_170008.jpg	2025-10-06 17:01:03.96513+03:30	747	34
572	order_images/IMG_20251006_171423.jpg	2025-10-06 17:18:04.169875+03:30	750	34
573	order_images/IMG_20251006_170748.jpg	2025-10-06 17:18:25.314627+03:30	749	34
574	order_images/IMG_20251006_170741.jpg	2025-10-06 17:18:41.794628+03:30	749	34
575	order_images/IMG_20251006_171954.jpg	2025-10-06 17:57:30.767391+03:30	752	34
576	order_images/IMG_20251006_171951.jpg	2025-10-06 17:57:38.455277+03:30	752	34
577	order_images/IMG_20251006_171423_Vp9hTxW.jpg	2025-10-06 17:57:47.492818+03:30	752	34
578	order_images/IMG_20251006_165115.jpg	2025-10-06 17:57:56.571881+03:30	752	34
579	order_images/IMG_20251006_165108.jpg	2025-10-06 17:58:09.5753+03:30	752	34
580	order_images/IMG_20251006_174449.jpg	2025-10-06 17:58:24.464529+03:30	751	34
581	order_images/IMG_20251006_171911.jpg	2025-10-06 17:58:37.4702+03:30	751	34
582	order_images/IMG_20251006_164436.jpg	2025-10-06 17:58:49.076805+03:30	751	34
583	order_images/IMG_20251006_164427.jpg	2025-10-06 17:58:58.393669+03:30	751	34
584	order_images/IMG_20251006_162529.jpg	2025-10-06 17:59:08.492005+03:30	751	34
585	order_images/IMG_20251006_180149.jpg	2025-10-06 18:02:03.108389+03:30	753	34
586	order_images/IMG_20251007_141926.jpg	2025-10-07 14:25:22.225892+03:30	755	34
587	order_images/IMG_20251007_150337.jpg	2025-10-07 15:04:12.331564+03:30	756	34
588	order_images/IMG_20251007_150329.jpg	2025-10-07 15:04:21.898491+03:30	756	34
589	order_images/IMG_20251007_150334.jpg	2025-10-07 15:04:51.485497+03:30	754	34
590	order_images/IMG_20251007_151043.jpg	2025-10-07 15:14:40.466769+03:30	757	34
591	order_images/IMG_20251007_153821.jpg	2025-10-07 15:38:43.257937+03:30	759	34
592	order_images/IMG_20251007_153812.jpg	2025-10-07 15:39:53.518677+03:30	758	34
593	order_images/IMG_20251007_163657.jpg	2025-10-07 16:37:22.113453+03:30	762	34
594	order_images/IMG_20251007_163647.jpg	2025-10-07 16:39:16.360529+03:30	762	34
595	order_images/IMG_20251007_170023.jpg	2025-10-07 17:00:45.91925+03:30	763	34
596	order_images/IMG_20251007_170017.jpg	2025-10-07 17:01:44.774349+03:30	760	34
597	order_images/IMG_20251007_170947.jpg	2025-10-07 17:10:25.089064+03:30	765	34
598	order_images/IMG_20251007_170908.jpg	2025-10-07 17:10:46.987971+03:30	764	34
599	order_images/IMG_20251007_170858.jpg	2025-10-07 17:10:59.121589+03:30	764	34
600	order_images/IMG_20251007_171734.jpg	2025-10-07 17:19:17.21129+03:30	766	34
601	order_images/IMG_20251007_162851.jpg	2025-10-07 17:26:49.726495+03:30	768	34
602	order_images/IMG_20251007_162854.jpg	2025-10-07 17:27:16.767322+03:30	768	34
603	order_images/IMG_20251007_160307.jpg	2025-10-07 17:27:52.049495+03:30	767	34
604	order_images/IMG_20251007_160309.jpg	2025-10-07 17:28:49.316057+03:30	767	34
605	order_images/IMG_20251007_175244.jpg	2025-10-07 17:54:54.940652+03:30	769	34
606	order_images/IMG_20251007_175241.jpg	2025-10-07 17:55:03.851934+03:30	769	34
607	order_images/IMG_20251007_175238.jpg	2025-10-07 17:55:12.438657+03:30	769	34
608	order_images/IMG_20251008_105018.jpg	2025-10-08 10:55:12.259868+03:30	771	34
609	order_images/IMG_20251008_105023.jpg	2025-10-08 10:56:16.373974+03:30	770	34
610	order_images/IMG_20251008_132851.jpg	2025-10-08 13:45:34.944145+03:30	772	34
611	order_images/IMG_20251008_134539.jpg	2025-10-08 13:45:56.401686+03:30	773	34
612	order_images/IMG_20251008_170310.jpg	2025-10-08 17:03:31.093626+03:30	775	34
613	order_images/IMG_20251008_170302.jpg	2025-10-08 17:03:45.182375+03:30	774	34
614	order_images/IMG_20251008_171932.jpg	2025-10-08 17:22:23.816389+03:30	778	34
615	order_images/IMG_20251008_171929.jpg	2025-10-08 17:22:34.381603+03:30	778	34
616	order_images/IMG_20251008_173601.jpg	2025-10-08 17:36:29.718733+03:30	776	34
617	order_images/IMG_20251008_182032.jpg	2025-10-08 18:21:58.227818+03:30	777	34
618	order_images/IMG_20251008_182028.jpg	2025-10-08 18:22:04.930927+03:30	777	34
619	order_images/IMG_20251008_182020.jpg	2025-10-08 18:22:19.34874+03:30	777	34
620	order_images/IMG_20251008_174450.jpg	2025-10-08 18:36:21.371912+03:30	780	34
621	order_images/IMG_20251008_174448.jpg	2025-10-08 18:36:35.104225+03:30	780	34
622	order_images/IMG_20251008_174446.jpg	2025-10-08 18:36:45.552268+03:30	780	34
623	order_images/IMG_20251008_174443.jpg	2025-10-08 18:36:53.346019+03:30	780	34
624	order_images/IMG_20251008_181127.jpg	2025-10-08 18:38:06.121861+03:30	779	34
625	order_images/IMG_20251008_181123.jpg	2025-10-08 18:38:17.579728+03:30	779	34
626	order_images/IMG_20251008_173857.jpg	2025-10-08 18:38:28.001374+03:30	779	34
627	order_images/IMG_20251008_173841.jpg	2025-10-08 18:38:37.459862+03:30	779	34
628	order_images/IMG_20251009_104255.jpg	2025-10-09 10:43:31.894187+03:30	781	34
629	order_images/IMG_20251009_120033.jpg	2025-10-09 12:35:52.221924+03:30	782	34
630	order_images/IMG_20251009_132017.jpg	2025-10-09 13:21:42.114252+03:30	786	34
631	order_images/IMG_20251009_131329.jpg	2025-10-09 13:21:57.632207+03:30	785	34
632	order_images/IMG_20251009_134153.jpg	2025-10-09 13:42:36.731438+03:30	783	34
633	order_images/IMG_20251009_134141.jpg	2025-10-09 13:42:44.993687+03:30	783	34
634	order_images/IMG_20251011_123351.jpg	2025-10-11 12:34:36.081055+03:30	788	34
635	order_images/IMG_20251011_131713.jpg	2025-10-11 13:23:52.794913+03:30	789	34
636	order_images/IMG_20251011_144254.jpg	2025-10-11 14:44:59.632272+03:30	790	34
637	order_images/IMG_20251011_144246.jpg	2025-10-11 14:46:07.295521+03:30	790	34
638	order_images/IMG_20251011_144241.jpg	2025-10-11 14:46:18.767964+03:30	790	34
639	order_images/IMG_20251011_144229.jpg	2025-10-11 14:46:30.49702+03:30	790	34
640	order_images/IMG_20251011_150554.jpg	2025-10-11 15:06:16.301858+03:30	792	34
641	order_images/IMG_20251011_150045.jpg	2025-10-11 15:06:31.733715+03:30	791	34
642	order_images/IMG_20251011_153937.jpg	2025-10-11 15:59:44.429639+03:30	794	34
643	order_images/IMG_20251011_153935.jpg	2025-10-11 16:00:24.185527+03:30	794	34
644	order_images/IMG_20251011_162225.jpg	2025-10-11 16:22:56.685535+03:30	795	34
645	order_images/IMG_20251011_153935_iahL0MX.jpg	2025-10-11 16:23:14.105478+03:30	794	34
646	order_images/IMG_20251011_153940.jpg	2025-10-11 16:23:30.74729+03:30	793	34
647	order_images/IMG_0002.jpeg	2025-10-11 16:54:53.061654+03:30	797	34
648	order_images/IMG_0001.jpeg	2025-10-11 16:55:18.667843+03:30	796	34
649	order_images/IMG-20251011-WA0001.jpg	2025-10-11 17:13:04.550706+03:30	798	34
650	order_images/Screenshot_2025-10-11-17-12-50-968_com.whatsapp.jpg	2025-10-11 17:13:08.599911+03:30	798	34
651	order_images/IMG_20251011_181037.jpg	2025-10-11 18:23:02.431044+03:30	800	34
652	order_images/IMG_0003.jpeg	2025-10-11 18:23:32.638656+03:30	800	34
653	order_images/IMG_0004.jpeg	2025-10-11 18:23:41.559389+03:30	800	34
654	order_images/IMG_20251011_180301.jpg	2025-10-11 18:24:22.450938+03:30	799	34
655	order_images/IMG_20251011_180254.jpg	2025-10-11 18:24:34.098904+03:30	799	34
656	order_images/IMG_20251011_180249.jpg	2025-10-11 18:24:46.826646+03:30	799	34
657	order_images/IMG_20251011_135924.jpg	2025-10-11 18:25:06.14091+03:30	799	34
658	order_images/IMG_20251011_163336.jpg	2025-10-11 18:25:20.331295+03:30	799	34
659	order_images/IMG_20251011_182212.jpg	2025-10-11 18:28:30.295994+03:30	801	34
660	order_images/IMG_20251011_182207.jpg	2025-10-11 18:28:42.131301+03:30	801	34
661	order_images/IMG_0017.jpeg	2025-10-12 14:13:59.112344+03:30	802	34
662	order_images/IMG_20251012_152412.jpg	2025-10-12 15:28:22.678996+03:30	803	34
663	order_images/IMG_0020.jpeg	2025-10-12 16:10:57.400372+03:30	804	34
664	order_images/IMG_20251012_161715.jpg	2025-10-12 16:18:49.38555+03:30	805	34
665	order_images/IMG_20251012_165127.jpg	2025-10-12 16:57:00.156721+03:30	806	34
666	order_images/IMG_20251012_170952.jpg	2025-10-12 17:11:00.555902+03:30	807	34
667	order_images/IMG_20251013_131955.jpg	2025-10-13 13:21:06.954615+03:30	809	34
668	order_images/IMG_0031.jpeg	2025-10-13 14:46:51.081328+03:30	810	34
669	order_images/IMG_0031_cLQeeYW.jpeg	2025-10-13 16:19:29.117483+03:30	811	34
670	order_images/IMG_0035.jpeg	2025-10-13 16:19:41.15535+03:30	811	34
671	order_images/IMG_20251013_163235_134.jpg	2025-10-13 16:33:09.622695+03:30	813	34
672	order_images/IMG_20251013_165414.jpg	2025-10-13 17:17:11.07306+03:30	814	34
673	order_images/IMG_20251013_172505.jpg	2025-10-13 17:26:32.000321+03:30	816	34
674	order_images/IMG_20251013_172501.jpg	2025-10-13 17:26:47.380841+03:30	815	34
675	order_images/IMG_20251013_172455.jpg	2025-10-13 17:26:58.635185+03:30	815	34
676	order_images/IMG_20251013_175604.jpg	2025-10-13 17:56:18.192992+03:30	817	34
677	order_images/IMG_20251013_175553.jpg	2025-10-13 17:56:28.837432+03:30	817	34
678	order_images/IMG_20251013_170853.jpg	2025-10-13 17:56:38.437918+03:30	817	34
679	order_images/IMG_20251013_170846.jpg	2025-10-13 17:56:48.511486+03:30	817	34
680	order_images/IMG_20251013_140823.jpg	2025-10-13 17:57:08.332782+03:30	817	34
681	order_images/IMG_20251013_145102_221.jpg	2025-10-13 17:57:23.137589+03:30	817	34
682	order_images/IMG_20251013_140803.jpg	2025-10-13 17:58:04.813006+03:30	817	34
683	order_images/IMG_20251012_180501.jpg	2025-10-13 17:58:29.499878+03:30	817	34
684	order_images/IMG_20251013_170853_Ofk2L3W.jpg	2025-10-13 17:58:46.885631+03:30	817	34
685	order_images/IMG_20251013_180205.jpg	2025-10-13 18:09:30.211463+03:30	818	34
686	order_images/IMG_20251013_171426.jpg	2025-10-13 18:09:41.329527+03:30	818	34
687	order_images/IMG_20251013_150418.jpg	2025-10-13 18:09:51.068686+03:30	818	34
688	order_images/IMG_20251012_180501_3L7yFIi.jpg	2025-10-13 18:14:48.144461+03:30	817	34
689	order_images/IMG_20251012_180450.jpg	2025-10-13 18:15:01.038798+03:30	817	34
690	order_images/FFD6E59B-0429-4B49-A015-12BF96FE503B.jpeg	2025-10-14 11:27:48.82864+03:30	819	34
691	order_images/DB196101-89F6-470F-B644-1C869E0A520C.jpeg	2025-10-14 13:50:06.990388+03:30	820	34
692	order_images/C020B325-14E8-4F86-B3F4-65E725501DCB.jpeg	2025-10-14 15:33:34.79044+03:30	821	34
693	order_images/9E50CA3F-C497-474C-9F59-E9EBE2F396ED.jpeg	2025-10-14 16:46:02.988942+03:30	823	34
694	order_images/E9A223AC-1424-485C-8F1A-3308F4833E7C.jpeg	2025-10-14 16:46:22.780082+03:30	822	34
695	order_images/EE8A43DA-7AFE-42A1-B800-1D6E97090777.jpeg	2025-10-14 18:07:39.744079+03:30	824	34
696	order_images/A60B430B-FF43-4CC8-9A50-BC6517E1F051.jpeg	2025-10-14 18:07:48.095617+03:30	824	34
697	order_images/8404C3BB-B41B-4E24-B71B-04C0C13DD3B4.jpeg	2025-10-14 18:07:57.209878+03:30	824	34
698	order_images/4288A708-2A7E-4509-9B35-005ABFC29F36.jpeg	2025-10-14 18:08:05.075225+03:30	824	34
699	order_images/E6DE7E7A-3891-4252-99C4-86150BE140E5.jpeg	2025-10-14 18:16:13.306439+03:30	825	34
700	order_images/F61BB56F-6003-459A-B798-ACF6333DC471.jpeg	2025-10-14 18:16:22.208947+03:30	825	34
701	order_images/195A8DE8-BF3C-4097-9F71-D7F9BB69742F.jpeg	2025-10-14 18:16:37.213777+03:30	825	34
702	order_images/E85F9B63-170E-4A9E-87B7-0EFC02772351.jpeg	2025-10-14 18:16:50.938136+03:30	825	34
703	order_images/6D0D0D3A-C5DA-4764-BAAE-F13C1B3912CA.jpeg	2025-10-14 18:17:08.149157+03:30	825	34
704	order_images/EF2B7DF5-6C57-4C2C-B9CD-EC99F920A55A.jpeg	2025-10-14 18:17:37.578516+03:30	826	34
705	order_images/F0977F46-5A58-41F3-A7F6-F8FA22775ED0.jpeg	2025-10-14 18:17:48.789013+03:30	826	34
706	order_images/D09B403E-37B0-4385-ABE2-139F23DFEEFB.jpeg	2025-10-14 18:17:59.752387+03:30	826	34
707	order_images/IMG_20251014_173126.jpg	2025-10-14 18:21:33.970411+03:30	826	34
708	order_images/IMG_20251014_173834.jpg	2025-10-14 18:21:50.301303+03:30	825	34
709	order_images/IMG_20251012_183123.jpg	2025-10-14 18:22:00.141489+03:30	825	34
710	order_images/IMG_20251012_183125.jpg	2025-10-14 18:22:10.318601+03:30	825	34
711	order_images/IMG_20251012_182240.jpg	2025-10-14 18:22:21.717429+03:30	825	34
712	order_images/IMG_20251012_182227.jpg	2025-10-14 18:22:33.502186+03:30	825	34
713	order_images/IMG_20251012_172702.jpg	2025-10-14 18:22:48.274098+03:30	825	34
714	order_images/B098B20A-9142-41D6-AAEC-AA82829C423A.jpeg	2025-10-15 11:41:27.205908+03:30	827	34
715	order_images/D65EABD7-7E1E-4740-BDA3-8F021C175C6E.jpeg	2025-10-15 12:45:37.068825+03:30	829	34
716	order_images/917050F7-28AE-4DE9-B17B-07679F061A02.jpeg	2025-10-15 13:19:04.048356+03:30	828	34
717	order_images/70CC4D03-4815-4BD2-AB18-D979D31FA8F2.jpeg	2025-10-15 14:52:27.266384+03:30	832	34
718	order_images/8DE52A68-B36C-4C58-B2B3-C55B8AF7460B.jpeg	2025-10-15 14:52:35.532559+03:30	832	34
719	order_images/186948E3-487C-4991-B00C-9C6A4287D466.jpeg	2025-10-15 14:52:43.513212+03:30	832	34
720	order_images/FF4E86A6-D5B5-4BEB-B3EB-7AF2AEE4A29D.jpeg	2025-10-15 14:53:00.228599+03:30	831	34
721	order_images/61F6C01C-1E54-4EB9-9F41-FA81716146DA.png	2025-10-15 15:45:36.995606+03:30	833	34
722	order_images/3EE55363-2C1E-4961-BE10-C556E84D05C2.jpeg	2025-10-15 16:41:05.166391+03:30	835	34
723	order_images/CBEC724C-C884-4A0C-A067-BD12419D3337.jpeg	2025-10-15 16:41:14.584181+03:30	835	34
724	order_images/D12382EA-E905-47B2-A29D-51AF8989CA77.jpeg	2025-10-15 16:49:24.773369+03:30	834	34
725	order_images/BE441704-217E-4AC4-B33F-3CC6B2E5D7A4.jpeg	2025-10-15 19:32:10.999045+03:30	838	34
726	order_images/68A117E6-DC70-4F56-8E82-5FACF7025C81.jpeg	2025-10-15 19:32:21.534416+03:30	838	34
727	order_images/3D3721CD-F34F-4B5B-9FDD-0F28117BCC9E.jpeg	2025-10-15 19:32:32.469517+03:30	838	34
728	order_images/F5B02668-B56A-447A-9ADB-0C34698F8B59.jpeg	2025-10-15 19:32:53.553103+03:30	837	34
729	order_images/C7C34A79-319D-4AA3-A1A1-A59621255E60.jpeg	2025-10-15 19:33:01.083806+03:30	837	34
730	order_images/1C931063-8D55-4750-BEE8-A3859FA69602.jpeg	2025-10-15 19:33:09.133342+03:30	837	34
731	order_images/2A78C841-2A26-4D88-8FD5-2A72040B08B7.jpeg	2025-10-16 12:15:10.555353+03:30	840	34
732	order_images/6A2B7BD4-9752-4F20-82A1-B0703EC3AF28.jpeg	2025-10-16 12:26:33.633698+03:30	839	34
733	order_images/0258D3D4-3E49-46C2-900B-AB0E0246FE88.jpeg	2025-10-16 12:26:46.545713+03:30	839	34
734	order_images/3260F0E2-5134-49A4-8297-A8E7E6D5DF5D.jpeg	2025-10-16 13:22:34.929057+03:30	841	34
735	order_images/229838DD-CCC9-441A-B9DE-2BC614ECE988.jpeg	2025-10-16 13:39:44.226236+03:30	842	34
736	order_images/0A6F7941-2ABD-4C98-A71E-9A4A6DE9D3B0.jpeg	2025-10-16 14:14:24.830694+03:30	844	34
737	order_images/B5F12FDE-F786-4C90-BC84-E715F5DF4DAF.jpeg	2025-10-16 14:14:34.581948+03:30	844	34
738	order_images/0E9B717C-30A3-4C89-9B95-A48AEBBE21A8.jpeg	2025-10-16 14:14:43.713939+03:30	844	34
739	order_images/74A2B4EA-6E1D-4D0B-89B4-2BADF4B3F6CE.jpeg	2025-10-16 14:37:26.347835+03:30	846	34
740	order_images/B5C8B85B-ECFB-43BC-A1E3-B937228F475D.jpeg	2025-10-16 14:37:39.315531+03:30	846	34
741	order_images/0337FD7C-1C04-4CF2-AFB3-900036A6E88D.jpeg	2025-10-16 14:38:11.002232+03:30	843	34
742	order_images/821BEA82-BB30-4024-A7B9-5C9F960ACE13.jpeg	2025-10-16 14:38:20.523243+03:30	843	34
743	order_images/0CD66B2E-F87E-4445-92B4-C383888AC9FE.jpeg	2025-10-16 14:40:23.316571+03:30	843	34
744	order_images/1EBE7E6F-EC8F-4052-AF45-E7C41AE07192.jpeg	2025-10-16 15:01:48.689779+03:30	845	34
745	order_images/D8537DF3-4F79-4C69-90F7-9348E057E73D.jpeg	2025-10-18 12:24:31.037898+03:30	848	34
746	order_images/B7D15177-FF1D-4C6A-A75C-06D96A14E424.jpeg	2025-10-18 12:24:46.895525+03:30	847	34
747	order_images/1E0E02C8-3BAB-4F18-A4A6-ACDEAEF477FF.jpeg	2025-10-18 13:45:05.106061+03:30	850	34
748	order_images/4F837D67-137D-4702-990B-8763D3DEC411.jpeg	2025-10-18 13:51:09.61541+03:30	849	34
749	order_images/B06126A1-3343-430E-94D9-3A14FA0D1220.jpeg	2025-10-18 16:14:04.694057+03:30	854	34
750	order_images/6EB648CB-C258-4093-A15E-322C05A2F3EA.jpeg	2025-10-18 16:14:11.775717+03:30	854	34
751	order_images/3DC9B5AA-6424-4880-8707-A185EE674249.jpeg	2025-10-18 16:14:31.479027+03:30	851	34
752	order_images/6072B363-640F-4D9E-ABC0-003EC736A2A9.jpeg	2025-10-18 16:24:38.560686+03:30	853	34
753	order_images/033CD6E1-0782-4FC4-8CA9-4D216D07EC35.jpeg	2025-10-18 16:24:58.773554+03:30	853	34
754	order_images/F030E35A-B2B0-4888-9078-F8E243E4759E.jpeg	2025-10-18 16:25:28.812752+03:30	852	34
755	order_images/43BD379D-9933-49FD-AE06-F7692A03C564.jpeg	2025-10-18 16:25:38.724773+03:30	852	34
756	order_images/3DCD749B-59FA-4FBA-940A-7E905410006B.jpeg	2025-10-18 16:53:27.299096+03:30	855	34
757	order_images/3ACC50A3-D42F-4441-A63D-91207970D899.jpeg	2025-10-18 17:30:40.969836+03:30	856	34
758	order_images/2A7AC2E1-7AA8-4822-BDDC-0B14C265FC5E.jpeg	2025-10-18 17:30:49.667421+03:30	856	34
759	order_images/3C7A22B5-DB61-4E6B-8368-96F5700F7404.jpeg	2025-10-18 17:31:00.875555+03:30	856	34
760	order_images/IMG_20251018_181039.jpg	2025-10-18 18:15:01.529654+03:30	857	34
761	order_images/IMG_20251018_180156.jpg	2025-10-18 18:53:20.165353+03:30	859	34
762	order_images/IMG_20251018_175744.jpg	2025-10-18 18:53:34.859554+03:30	858	34
763	order_images/IMG_20251018_175722.jpg	2025-10-18 18:53:45.050712+03:30	858	34
764	order_images/IMG_20251018_175713.jpg	2025-10-18 18:53:55.386991+03:30	858	34
765	order_images/IMG_20251018_180156_CpwDHVI.jpg	2025-10-18 18:54:06.136868+03:30	858	34
766	order_images/IMG_20251018_182001.jpg	2025-10-18 18:54:21.124047+03:30	858	34
767	order_images/IMG_20251018_175705.jpg	2025-10-18 19:00:04.979273+03:30	858	34
768	order_images/IMG_20251018_173551.jpg	2025-10-18 19:00:18.502614+03:30	858	34
769	order_images/IMG_20251018_173547.jpg	2025-10-18 19:00:32.626841+03:30	858	34
770	order_images/858D9C8D-E964-4518-8596-06A2CADA57AD.jpeg	2025-10-19 12:25:18.463123+03:30	860	34
771	order_images/36DCFBFE-D1D6-4F35-A679-CE2EF90C1C78.jpeg	2025-10-19 12:31:36.596951+03:30	861	34
772	order_images/0E115275-EEE8-40F3-A049-70A01DE75D51.jpeg	2025-10-19 14:57:43.888588+03:30	863	34
773	order_images/0FF3201F-BFD8-426B-A4DA-7128B5BD6FDA.jpeg	2025-10-19 14:57:51.114266+03:30	863	34
774	order_images/16B1EDF5-A9CE-486C-AB3A-DE4DB25422C4.jpeg	2025-10-19 14:58:14.135386+03:30	862	34
775	order_images/616D2647-6418-4B51-A2EE-2449C862CC50.jpeg	2025-10-19 15:17:32.61726+03:30	864	34
776	order_images/03137982-47B2-422D-9BBA-0C33F7AF8B4E.jpeg	2025-10-19 16:31:36.611788+03:30	868	34
777	order_images/BC549361-476B-470F-AE44-FE7714AAE90C.jpeg	2025-10-19 17:36:14.527802+03:30	869	34
778	order_images/C9C90C01-DE92-4689-87A6-969E1A0527E6.jpeg	2025-10-21 12:02:31.389956+03:30	870	34
779	order_images/728E01B4-3AF1-4706-9738-1DCD2B68917B.jpeg	2025-10-21 12:10:03.936311+03:30	871	34
780	order_images/76F709BD-6B06-4D06-AF82-68C33A082B1A.jpeg	2025-10-21 13:02:53.304753+03:30	872	34
781	order_images/D99E8A40-2454-4D74-825F-1700F2432C01.jpeg	2025-10-21 13:02:59.206514+03:30	872	34
782	order_images/DA135DEB-0A65-4E0A-9199-7F4BCAC19FC0.jpeg	2025-10-21 13:29:30.12009+03:30	874	34
783	order_images/FFEB1DFB-E6DC-4709-9476-E417404AEAAD.jpeg	2025-10-21 13:29:45.95853+03:30	873	34
784	order_images/A2C9EE56-D1AD-45C1-B0DE-35B250DCC29B.jpeg	2025-10-21 14:58:47.573587+03:30	875	34
785	order_images/AB65AFC7-9960-4CB1-A3D1-DA7A9308A58F.jpeg	2025-10-21 15:20:30.397776+03:30	876	34
786	order_images/B9FED630-91EA-4009-8A65-EAD4147376DD.jpeg	2025-10-21 15:30:55.759656+03:30	877	34
787	order_images/E1E1319C-6292-4E98-A1CB-69696056B690.jpeg	2025-10-21 16:25:26.050276+03:30	878	34
788	order_images/IMG_20251021_171433.jpg	2025-10-21 17:49:36.574602+03:30	880	34
789	order_images/F9742280-6CD1-4B33-ABA0-FA118220E046.jpeg	2025-10-22 12:52:13.717472+03:30	883	34
790	order_images/2DA67F3D-F68B-4775-A94A-75F1DDF63100.jpeg	2025-10-22 14:08:18.293755+03:30	882	34
791	order_images/AF4519C9-4C1D-49D1-8872-5F5038DB78E7.jpeg	2025-10-22 14:08:31.555957+03:30	882	34
792	order_images/A073FC44-14D3-4D1B-8ABB-96CFCBC42ECF.jpeg	2025-10-22 15:59:55.30972+03:30	885	34
793	order_images/9F883B75-12C9-4A41-AEFA-34A67C5B1657.jpeg	2025-10-22 16:00:01.785388+03:30	885	34
794	order_images/8484BBD3-317C-42FB-B435-DB850DF5BA28.jpeg	2025-10-22 16:21:08.764338+03:30	886	34
795	order_images/4439CDD8-AA77-4304-A3B7-B04D8034F625.jpeg	2025-10-22 16:21:28.169276+03:30	884	34
796	order_images/60B00F99-5C0C-40C2-9688-64B7CCE9850C.jpeg	2025-10-22 16:21:37.385365+03:30	884	34
797	order_images/D23D887D-5BB8-4F87-A44F-AD23E3BB0AAB.jpeg	2025-10-22 16:21:46.50032+03:30	884	34
798	order_images/EA74B8B2-F79C-4827-83D8-3F83AD05DD26.jpeg	2025-10-23 11:37:47.599194+03:30	892	34
799	order_images/4FDA3E6C-3ECE-423F-9333-9337B730B9AC.jpeg	2025-10-23 12:13:03.32998+03:30	893	34
800	order_images/AFE10E31-75A4-4DD9-812B-B5214BE371A0.jpeg	2025-10-23 14:02:33.638519+03:30	894	34
801	order_images/3689CBD3-D1EB-401F-8275-A16954EBFD95.jpeg	2025-10-23 14:37:31.466121+03:30	895	34
802	order_images/AE6F6651-0A7C-4B4F-825F-8D5C4F19025B.jpeg	2025-10-23 15:02:53.911242+03:30	897	34
803	order_images/796D2979-95EE-482F-9867-1608AD5F01B4.jpeg	2025-10-23 15:03:51.265536+03:30	897	34
804	order_images/7838589C-66CA-4FD4-8236-374886477FDD.jpeg	2025-10-23 15:05:37.101289+03:30	898	34
805	order_images/920D1877-794B-4DE3-BC0C-60E9763134B8.jpeg	2025-10-23 15:05:46.461454+03:30	898	34
806	order_images/55776C1D-1CED-499B-9E7D-439B90791F3D.jpeg	2025-10-23 15:05:56.806862+03:30	898	34
807	order_images/29753D1F-6123-4DFC-9100-03234A186F84.jpeg	2025-10-23 15:06:13.040384+03:30	898	34
808	order_images/0C7E4323-D646-4089-96E9-BA5579A0FD36.jpeg	2025-10-23 15:06:33.578362+03:30	898	34
809	order_images/IMG_20251025_130805.jpg	2025-10-25 13:19:51.578648+03:30	900	34
810	order_images/IMG_20251025_142407.jpg	2025-10-25 14:26:07.116813+03:30	902	34
811	order_images/IMG_20251025_142354.jpg	2025-10-25 14:26:19.444998+03:30	902	34
812	order_images/IMG_20251025_145940.jpg	2025-10-25 15:00:07.374783+03:30	901	34
813	order_images/IMG_20251025_145118.jpg	2025-10-25 15:00:29.755768+03:30	899	34
814	order_images/IMG_20251025_160723.jpg	2025-10-25 16:54:24.543896+03:30	904	34
815	order_images/IMG_20251025_163259.jpg	2025-10-25 16:54:40.616342+03:30	903	34
816	order_images/IMG_20251025_163256.jpg	2025-10-25 16:54:49.243475+03:30	903	34
817	order_images/IMG_20251025_155531.jpg	2025-10-25 16:55:02.837673+03:30	903	34
818	order_images/IMG_20251025_171231.jpg	2025-10-25 17:12:44.134674+03:30	905	34
819	order_images/IMG_20251025_180451.jpg	2025-10-25 18:25:20.794336+03:30	907	34
820	order_images/IMG_20251025_180443.jpg	2025-10-25 18:25:34.555827+03:30	907	34
821	order_images/IMG_20251025_165403.jpg	2025-10-25 18:25:48.687107+03:30	907	34
822	order_images/IMG_20251025_165351.jpg	2025-10-25 18:26:00.420035+03:30	907	34
823	order_images/IMG_20251025_161401.jpg	2025-10-25 18:29:42.639431+03:30	907	34
824	order_images/IMG_20251025_161347.jpg	2025-10-25 18:29:56.339858+03:30	907	34
825	order_images/IMG_20251025_153525.jpg	2025-10-25 18:30:12.719515+03:30	907	34
826	order_images/IMG_20251025_153522.jpg	2025-10-26 09:42:05.254118+03:30	907	34
827	order_images/IMG_20251025_151221.jpg	2025-10-26 09:42:17.916283+03:30	907	34
828	order_images/IMG_20251025_151216.jpg	2025-10-26 09:42:31.953623+03:30	907	34
829	order_images/IMG_20251025_181744.jpg	2025-10-26 09:42:47.630455+03:30	906	34
830	order_images/IMG_20251025_173420.jpg	2025-10-26 09:42:56.752738+03:30	906	34
831	order_images/IMG_20251025_173418.jpg	2025-10-26 09:43:05.288013+03:30	906	34
832	order_images/IMG_20251025_173415.jpg	2025-10-26 09:43:15.454339+03:30	906	34
833	order_images/IMG_20251025_170313.jpg	2025-10-26 09:43:36.869352+03:30	906	34
834	order_images/IMG_20251025_170311.jpg	2025-10-26 09:43:47.038603+03:30	906	34
835	order_images/IMG_20251025_170308.jpg	2025-10-26 09:43:58.597442+03:30	906	34
836	order_images/IMG_20251025_153522_cwShhRE.jpg	2025-10-26 09:44:12.31926+03:30	906	34
837	order_images/IMG_20251026_112601.jpg	2025-10-26 11:27:12.148665+03:30	909	34
838	order_images/8FF5F242-CC57-4ED1-A4B8-10EE9BAE0D3D.jpeg	2025-10-26 12:36:18.95254+03:30	908	34
839	order_images/1FDD494F-D83C-4430-9C72-501BA35D0095.jpeg	2025-10-26 12:47:36.478835+03:30	910	34
840	order_images/33AEA112-EC1F-4D16-AEB6-E20F8FC7BAC4.jpeg	2025-10-26 12:47:46.259257+03:30	910	34
841	order_images/IMG_20251026_141729.jpg	2025-10-26 14:37:13.28034+03:30	911	34
842	order_images/IMG-20251026-WA0003.jpg	2025-10-26 16:19:51.0321+03:30	916	34
843	order_images/IMG-20251026-WA0002.jpg	2025-10-26 16:19:56.316549+03:30	916	34
844	order_images/IMG-20251026-WA0001.jpg	2025-10-26 16:20:00.258084+03:30	916	34
845	order_images/IMG-20251026-WA0000.jpg	2025-10-26 16:20:06.778382+03:30	916	34
846	order_images/IMG_20251026_151211.jpg	2025-10-26 16:22:05.087017+03:30	914	34
847	order_images/IMG_20251026_175519.jpg	2025-10-26 21:35:22.302201+03:30	919	34
848	order_images/IMG_20251026_175502.jpg	2025-10-26 21:35:32.275147+03:30	919	34
849	order_images/IMG_20251026_172335.jpg	2025-10-26 21:35:43.943843+03:30	919	34
850	order_images/IMG_20251026_172333.jpg	2025-10-26 21:35:55.887031+03:30	919	34
851	order_images/IMG_20251026_172330.jpg	2025-10-26 21:36:18.011566+03:30	919	34
852	order_images/IMG_20251026_125914.jpg	2025-10-26 21:36:31.64666+03:30	919	34
853	order_images/IMG_20251026_125912.jpg	2025-10-26 21:36:47.807956+03:30	919	34
854	order_images/IMG_20251026_125909.jpg	2025-10-26 21:37:04.162209+03:30	919	34
855	order_images/IMG_20251026_125907.jpg	2025-10-26 21:37:19.61597+03:30	919	34
856	order_images/IMG_20251026_124629.jpg	2025-10-26 21:37:59.69708+03:30	918	34
857	order_images/IMG_20251026_124625.jpg	2025-10-26 21:38:08.599712+03:30	918	34
858	order_images/IMG_20251026_124619.jpg	2025-10-26 21:38:17.946519+03:30	918	34
859	order_images/IMG_20251026_124612.jpg	2025-10-26 21:38:28.028879+03:30	918	34
860	order_images/IMG_20251027_105720.jpg	2025-10-27 10:57:38.330093+03:30	921	34
861	order_images/IMG_20251027_110723.jpg	2025-10-27 11:07:48.881137+03:30	922	34
862	order_images/IMG_20251027_125714.jpg	2025-10-27 13:04:32.09968+03:30	923	34
863	order_images/IMG_20251027_125709.jpg	2025-10-27 13:04:46.074656+03:30	923	34
864	order_images/IMG_20251027_125704.jpg	2025-10-27 13:05:02.293605+03:30	923	34
865	order_images/IMG_20251027_125737.jpg	2025-10-27 13:05:27.064144+03:30	920	34
866	order_images/IMG_20251027_125758.jpg	2025-10-27 13:06:50.402626+03:30	924	34
867	order_images/IMG-20251027-WA0000.jpg	2025-10-27 13:35:40.994415+03:30	926	34
868	order_images/IMG-20251027-WA0001.jpg	2025-10-27 13:35:50.592329+03:30	925	34
869	order_images/IMG_20251027_144933.jpg	2025-10-27 14:50:51.671095+03:30	928	34
870	order_images/IMG_20251027_154102.jpg	2025-10-27 15:41:27.487348+03:30	927	34
871	order_images/IMG_20251027_160033.jpg	2025-10-27 16:01:52.411626+03:30	930	34
872	order_images/IMG_20251027_155040.jpg	2025-10-27 16:02:13.863018+03:30	929	34
873	order_images/IMG_20251027_162023.jpg	2025-10-27 16:20:50.282452+03:30	931	34
874	order_images/IMG_20251027_162023_bUH5pdk.jpg	2025-10-27 16:21:03.516837+03:30	931	34
875	order_images/IMG_20251027_165551.jpg	2025-10-27 17:08:27.222006+03:30	932	34
876	order_images/IMG_20251027_165542.jpg	2025-10-27 17:09:03.957791+03:30	932	34
877	order_images/IMG_20251027_165537.jpg	2025-10-27 17:09:31.192833+03:30	932	34
878	order_images/IMG_20251027_170658.jpg	2025-10-27 17:21:07.681694+03:30	933	34
879	order_images/IMG_20251027_170654.jpg	2025-10-27 17:21:19.239336+03:30	933	34
880	order_images/IMG_20251027_170650.jpg	2025-10-27 17:21:31.4099+03:30	933	34
881	order_images/IMG_20251027_172041.jpg	2025-10-27 18:48:47.828458+03:30	934	34
882	order_images/IMG_20251027_172033.jpg	2025-10-27 18:49:00.659362+03:30	934	34
883	order_images/IMG_20251027_145607.jpg	2025-10-27 18:49:11.678155+03:30	934	34
884	order_images/IMG_20251027_173411.jpg	2025-10-27 18:49:34.081816+03:30	935	34
885	order_images/IMG_20251027_150239.jpg	2025-10-27 18:49:46.276791+03:30	935	34
886	order_images/IMG_20251027_150237.jpg	2025-10-27 18:49:59.782781+03:30	935	34
887	order_images/IMG_20251027_141508.jpg	2025-10-27 18:50:14.808267+03:30	935	34
888	order_images/IMG_20251026_125905.jpg	2025-10-27 18:51:02.815752+03:30	935	34
889	order_images/IMG_20251026_125902.jpg	2025-10-27 18:51:18.361292+03:30	935	34
890	order_images/IMG_20251026_125900.jpg	2025-10-27 18:51:31.322655+03:30	935	34
891	order_images/IMG_20251026_125858.jpg	2025-10-27 18:51:43.626302+03:30	935	34
892	order_images/IMG_20251028_130504.jpg	2025-10-28 13:05:50.00686+03:30	936	34
893	order_images/IMG_20251028_130500.jpg	2025-10-28 13:06:01.865462+03:30	936	34
894	order_images/IMG_20251028_133035.jpg	2025-10-28 14:03:18.870243+03:30	938	34
895	order_images/IMG_20251028_133026.jpg	2025-10-28 14:03:45.930933+03:30	937	34
896	order_images/IMG_20251028_133021.jpg	2025-10-28 14:03:59.539271+03:30	937	34
897	order_images/IMG_20251028_133017.jpg	2025-10-28 14:04:27.314579+03:30	937	34
898	order_images/IMG_20251028_133012.jpg	2025-10-28 14:04:39.160648+03:30	937	34
899	order_images/IMG_20251028_150023.jpg	2025-10-28 15:00:37.617871+03:30	939	34
900	order_images/IMG_20251028_154851.jpg	2025-10-28 15:49:18.763971+03:30	940	34
901	order_images/IMG_20251028_160343.jpg	2025-10-28 16:05:21.337237+03:30	941	34
902	order_images/IMG_20251028_162256.jpg	2025-10-28 16:23:20.02869+03:30	945	34
903	order_images/IMG_20251028_162253.jpg	2025-10-28 16:23:36.939034+03:30	944	34
904	order_images/IMG_20251028_161327.jpg	2025-10-28 16:23:54.051417+03:30	942	34
905	order_images/IMG_20251028_163141.jpg	2025-10-28 16:32:06.71353+03:30	943	34
906	order_images/IMG_20251028_172251.jpg	2025-10-28 17:31:02.837172+03:30	947	34
907	order_images/IMG_20251028_172249.jpg	2025-10-28 17:31:12.108572+03:30	947	34
908	order_images/IMG_20251028_163900.jpg	2025-10-28 17:31:23.797873+03:30	947	34
909	order_images/IMG_20251028_163855.jpg	2025-10-28 17:31:33.558901+03:30	947	34
910	order_images/IMG_20251028_163833.jpg	2025-10-28 17:31:46.764319+03:30	947	34
911	order_images/IMG_20251028_133627.jpg	2025-10-28 17:32:03.39955+03:30	947	34
912	order_images/IMG_20251028_133624.jpg	2025-10-28 17:32:16.831068+03:30	947	34
913	order_images/IMG_20251028_165036.jpg	2025-10-28 17:32:51.065671+03:30	946	34
914	order_images/IMG_20251028_163141_0fnTobI.jpg	2025-10-28 17:33:04.846325+03:30	946	34
915	order_images/IMG_20251028_135549.jpg	2025-10-28 17:33:20.150694+03:30	946	34
916	order_images/IMG_20251028_135546.jpg	2025-10-28 17:33:35.964224+03:30	946	34
917	order_images/IMG_20251028_135544.jpg	2025-10-28 17:33:55.107029+03:30	946	34
918	order_images/IMG_20251028_135542.jpg	2025-10-28 17:34:05.632399+03:30	946	34
919	order_images/IMG_20251029_130816.jpg	2025-10-29 13:16:09.567243+03:30	948	34
920	order_images/IMG_20251029_133826.jpg	2025-10-29 13:43:43.089108+03:30	949	34
921	order_images/IMG_20251029_140438.jpg	2025-10-29 14:05:37.378045+03:30	950	34
922	order_images/IMG_20251029_152740.jpg	2025-10-29 16:14:33.862147+03:30	951	34
923	order_images/IMG_20251029_152736.jpg	2025-10-29 16:15:00.499432+03:30	951	34
924	order_images/IMG_20251029_152733.jpg	2025-10-29 16:15:29.236616+03:30	951	34
925	order_images/IMG_20251029_164428.jpg	2025-10-29 16:49:31.377957+03:30	954	34
926	order_images/IMG_20251029_164425.jpg	2025-10-29 16:49:45.529534+03:30	953	34
927	order_images/IMG_20251029_164414.jpg	2025-10-29 16:49:54.841797+03:30	953	34
928	order_images/IMG_20251029_165011.jpg	2025-10-29 16:50:25.595517+03:30	955	34
929	order_images/IMG_20251029_163457.jpg	2025-10-29 16:53:19.176885+03:30	952	34
930	order_images/IMG_20251029_163506.jpg	2025-10-29 16:54:43.180064+03:30	951	34
931	order_images/IMG_20251029_123111.jpg	2025-10-29 18:17:52.834747+03:30	956	34
932	order_images/IMG_20251029_171908.jpg	2025-10-29 18:18:05.792483+03:30	957	34
933	order_images/IMG_20251029_171915.jpg	2025-10-29 18:18:08.873408+03:30	957	34
934	order_images/IMG_20251029_171928.jpg	2025-10-29 18:18:12.33149+03:30	957	34
935	order_images/IMG_20251029_171920.jpg	2025-10-29 18:18:16.827426+03:30	957	34
936	order_images/IMG_20251029_134916.jpg	2025-10-29 18:18:40.642571+03:30	957	34
937	order_images/IMG_20251030_130446.jpg	2025-10-30 13:05:13.877022+03:30	958	34
938	order_images/IMG_20251030_132435.jpg	2025-10-30 13:24:55.711707+03:30	962	34
939	order_images/IMG_20251030_135241.jpg	2025-10-30 13:52:48.913889+03:30	964	34
940	order_images/IMG_20251030_135134.jpg	2025-10-30 13:52:58.947662+03:30	964	34
941	order_images/IMG_20251030_135241_yTee1lW.jpg	2025-10-30 13:55:00.385881+03:30	966	34
942	order_images/IMG_20251030_135236.jpg	2025-10-30 14:13:49.089578+03:30	966	34
943	order_images/IMG_20251030_135231.jpg	2025-10-30 14:13:59.451821+03:30	966	34
944	order_images/IMG_20251030_142102.jpg	2025-10-30 14:22:04.142844+03:30	965	34
945	order_images/IMG_1112.jpeg	2025-10-30 14:36:50.486896+03:30	967	34
946	order_images/IMG_20251030_130446_sSoXN6S.jpg	2025-10-30 15:00:35.537571+03:30	968	34
947	order_images/IMG_20251030_130437.jpg	2025-10-30 15:00:46.458115+03:30	968	34
948	order_images/IMG-20251030-WA0001.jpg	2025-10-30 15:02:38.660277+03:30	968	34
949	order_images/IMG_20251101_113404_437.jpg	2025-11-01 11:34:12.324023+03:30	969	34
950	order_images/IMG_20251101_123438.jpg	2025-11-01 12:35:48.7101+03:30	971	34
951	order_images/IMG_20251101_123445.jpg	2025-11-01 12:36:12.77551+03:30	970	34
952	order_images/IMG_20251101_123441.jpg	2025-11-01 12:36:26.826101+03:30	970	34
953	order_images/IMG_20251101_140238.jpg	2025-11-01 14:10:39.52329+03:30	972	34
954	order_images/IMG_20251101_151423.jpg	2025-11-01 15:23:06.635828+03:30	978	34
955	order_images/IMG_20251101_151419.jpg	2025-11-01 15:23:18.464942+03:30	978	34
956	order_images/IMG_20251101_150521.jpg	2025-11-01 15:23:52.059678+03:30	977	34
957	order_images/IMG_20251101_150517.jpg	2025-11-01 15:24:19.518763+03:30	973	34
958	order_images/IMG_20251101_152427.jpg	2025-11-01 15:24:59.262582+03:30	976	34
959	order_images/IMG_20251101_152440.jpg	2025-11-01 15:25:38.047333+03:30	975	34
960	order_images/IMG_20251101_153841.jpg	2025-11-01 15:39:29.574849+03:30	975	34
961	order_images/IMG_20251101_154547_972.jpg	2025-11-01 15:46:11.111314+03:30	979	34
962	order_images/IMG_20251101_163552_617.jpg	2025-11-01 16:35:57.783382+03:30	981	34
963	order_images/IMG_20251101_164013.jpg	2025-11-01 17:13:55.997183+03:30	982	34
964	order_images/IMG_20251101_172108.jpg	2025-11-01 19:47:32.9482+03:30	984	34
965	order_images/IMG_20251101_170031.jpg	2025-11-01 19:47:42.8352+03:30	984	34
966	order_images/IMG_20251101_154959.jpg	2025-11-01 19:47:56.430223+03:30	984	34
967	order_images/IMG_20251101_154957.jpg	2025-11-01 19:48:06.949611+03:30	984	34
968	order_images/IMG_20251101_154955.jpg	2025-11-01 19:48:18.148262+03:30	984	34
969	order_images/IMG_20251101_182922.jpg	2025-11-01 19:48:33.654362+03:30	983	34
970	order_images/IMG_20251101_182820.jpg	2025-11-01 19:48:45.406325+03:30	983	34
971	order_images/IMG_20251101_182756.jpg	2025-11-01 19:48:58.240639+03:30	983	34
972	order_images/IMG_20251101_182741.jpg	2025-11-01 19:49:07.892394+03:30	983	34
973	order_images/IMG_20251101_182728.jpg	2025-11-01 19:49:16.608007+03:30	983	34
974	order_images/IMG_20251101_174513.jpg	2025-11-01 19:49:26.361524+03:30	983	34
975	order_images/IMG_20251101_174237.jpg	2025-11-01 19:49:39.241348+03:30	983	34
976	order_images/IMG_20251101_173255.jpg	2025-11-01 19:49:53.107857+03:30	983	34
977	order_images/IMG_20251101_173235.jpg	2025-11-01 19:50:04.26188+03:30	983	34
978	order_images/IMG_20251101_172358_943.jpg	2025-11-01 19:50:10.420929+03:30	983	34
979	order_images/IMG_20251101_162302.jpg	2025-11-01 19:50:28.322052+03:30	983	34
980	order_images/IMG_20251101_153824.jpg	2025-11-01 19:50:46.601751+03:30	983	34
981	order_images/IMG_20251101_153817.jpg	2025-11-01 19:51:01.942359+03:30	983	34
982	order_images/IMG_20251101_153814.jpg	2025-11-01 19:51:18.991216+03:30	983	34
983	order_images/IMG_20251102_132236.jpg	2025-11-02 13:23:04.566048+03:30	985	34
984	order_images/IMG_20251102_155003.jpg	2025-11-02 15:50:27.2261+03:30	988	34
985	order_images/IMG_20251102_160416.jpg	2025-11-02 17:01:50.373861+03:30	990	34
986	order_images/IMG_20251102_160340.jpg	2025-11-02 17:02:01.149124+03:30	990	34
987	order_images/IMG_20251102_160419.jpg	2025-11-02 17:02:19.513468+03:30	989	34
988	order_images/IMG_20251102_160413.jpg	2025-11-02 17:02:28.665939+03:30	989	34
989	order_images/IMG_20251102_160407.jpg	2025-11-02 17:02:37.265605+03:30	989	34
990	order_images/IMG_20251102_160356.jpg	2025-11-02 17:02:46.107834+03:30	989	34
991	order_images/IMG_20251102_160346.jpg	2025-11-02 17:02:55.578541+03:30	989	34
992	order_images/IMG_20251102_152916.jpg	2025-11-02 17:03:32.025779+03:30	987	34
993	order_images/IMG_20251102_170933.jpg	2025-11-02 17:09:55.510021+03:30	993	34
994	order_images/IMG_20251102_170928.jpg	2025-11-02 17:10:07.293903+03:30	993	34
995	order_images/IMG_20251102_171435_576.jpg	2025-11-02 18:14:14.908953+03:30	992	34
996	order_images/IMG_20251102_171439_499.jpg	2025-11-02 18:14:23.502134+03:30	991	34
997	order_images/IMG_20251102_173046_634.jpg	2025-11-02 18:57:46.085446+03:30	994	34
998	order_images/IMG_20251102_173043_809.jpg	2025-11-02 18:57:50.271606+03:30	994	34
999	order_images/IMG_20251102_173041_133.jpg	2025-11-02 18:57:57.281712+03:30	995	34
1000	order_images/IMG_20251102_165718.jpg	2025-11-02 18:58:06.551674+03:30	995	34
1001	order_images/IMG_20251102_165714.jpg	2025-11-02 18:58:17.450493+03:30	995	34
1002	order_images/IMG_20251102_134348.jpg	2025-11-02 18:58:45.932388+03:30	995	34
1003	order_images/IMG_20251102_134346.jpg	2025-11-02 18:58:57.775598+03:30	995	34
1004	order_images/IMG_20251102_134343.jpg	2025-11-02 18:59:08.683767+03:30	995	34
1005	order_images/IMG_20251102_134339.jpg	2025-11-02 18:59:22.135766+03:30	995	34
1006	order_images/IMG_20251102_134337.jpg	2025-11-02 18:59:36.555664+03:30	995	34
1007	order_images/IMG_20251102_134334.jpg	2025-11-02 18:59:50.446203+03:30	995	34
1008	order_images/IMG_20251102_134330.jpg	2025-11-02 19:00:06.200344+03:30	995	34
1009	order_images/IMG_20251103_152852_294.jpg	2025-11-03 15:29:17.556066+03:30	998	34
1010	order_images/IMG_20251103_152855_305.jpg	2025-11-03 15:29:41.461092+03:30	997	34
1011	order_images/IMG_20251103_152857_021.jpg	2025-11-03 15:29:53.884358+03:30	996	34
1012	order_images/IMG_20251103_154917_260.jpg	2025-11-03 15:49:44.286898+03:30	999	34
1013	order_images/IMG_1135.jpeg	2025-11-03 16:31:02.120975+03:30	1001	34
1014	order_images/IMG_1137.jpeg	2025-11-03 16:31:25.097582+03:30	1000	34
1015	order_images/IMG_1136.jpeg	2025-11-03 16:31:34.454663+03:30	1000	34
1016	order_images/IMG_1133.jpeg	2025-11-03 16:31:43.824557+03:30	1000	34
1017	order_images/IMG_1134.jpeg	2025-11-03 16:31:54.071765+03:30	1000	34
1018	order_images/IMG_20251103_163740.jpg	2025-11-03 16:42:06.918697+03:30	1002	34
1019	order_images/edf017b9-4b60-4b73-9162-2c66c02037a5.jpeg	2025-11-03 19:32:52.704515+03:30	1004	34
1020	order_images/904df01c-e1f2-4ac5-a86c-af9e5261c4be.jpeg	2025-11-03 19:33:00.139967+03:30	1004	34
1021	order_images/1bfd1b59-63cd-4004-bbfc-54e5c0e88444.jpeg	2025-11-03 19:33:06.562649+03:30	1004	34
1022	order_images/78d0e916-0e11-4d11-88a6-1a67ec220504.jpeg	2025-11-03 19:33:34.095325+03:30	1003	34
1023	order_images/084c15f3-7712-4cb7-a495-35f1f4f2de63.jpeg	2025-11-03 19:33:39.116208+03:30	1003	34
1024	order_images/7ce8d529-f950-46c6-8133-dd86853cd9bc.jpeg	2025-11-03 19:33:44.38864+03:30	1003	34
1025	order_images/IMG_1111.jpeg	2025-11-03 19:33:56.012902+03:30	1003	34
1026	order_images/IMG_20251104_131736_274.jpg	2025-11-04 13:17:53.285238+03:30	1005	34
1027	order_images/IMG_1147.jpeg	2025-11-04 13:22:20.866821+03:30	1006	34
1028	order_images/IMG_1148.jpeg	2025-11-04 14:03:28.15506+03:30	1007	34
1029	order_images/IMG_1150.jpeg	2025-11-04 15:13:14.240188+03:30	1009	34
1030	order_images/IMG_1151.jpeg	2025-11-04 15:13:24.586234+03:30	1009	34
1031	order_images/IMG_1149.jpeg	2025-11-04 15:14:06.686225+03:30	1008	34
1032	order_images/IMG_1155.jpeg	2025-11-04 15:44:02.4228+03:30	1010	34
1033	order_images/IMG_1156.jpeg	2025-11-04 15:44:10.69673+03:30	1010	34
1034	order_images/IMG_1157.jpeg	2025-11-04 15:44:18.669996+03:30	1010	34
1035	order_images/IMG_1152.jpeg	2025-11-04 15:44:32.577264+03:30	1010	34
1036	order_images/IMG_1153.jpeg	2025-11-04 15:46:18.348446+03:30	1011	34
1037	order_images/IMG_1154.jpeg	2025-11-04 15:46:26.447608+03:30	1011	34
1038	order_images/IMG_20251104_164840.jpg	2025-11-04 17:28:52.065679+03:30	1013	34
1039	order_images/IMG_20251104_172903_762.jpg	2025-11-04 17:29:22.916433+03:30	1012	34
1040	order_images/IMG_20251105_133313.jpg	2025-11-05 14:49:29.933114+03:30	1014	34
1041	order_images/IMG_20251105_144559.jpg	2025-11-05 14:49:47.066392+03:30	1015	34
1042	order_images/8c073c8d-2d05-45dd-92ee-5d427a9ba694.jpeg	2025-11-05 15:10:44.168619+03:30	1016	34
1043	order_images/IMG_1169.jpeg	2025-11-05 16:07:20.651526+03:30	1018	34
1044	order_images/IMG_1169_fdPZLYI.jpeg	2025-11-05 16:56:43.271258+03:30	1019	34
1045	order_images/IMG_1177.jpeg	2025-11-06 12:27:10.976219+03:30	1021	34
1046	order_images/IMG_1178.jpeg	2025-11-06 12:27:31.854112+03:30	1020	34
1047	order_images/IMG_1189.jpeg	2025-11-06 13:59:32.036916+03:30	1024	34
1048	order_images/IMG_1190.jpeg	2025-11-06 14:00:09.067237+03:30	1023	34
1049	order_images/IMG_1191.jpeg	2025-11-06 14:00:33.020434+03:30	1022	34
1050	order_images/IMG_1184.jpeg	2025-11-06 20:16:01.906136+03:30	1027	34
1051	order_images/IMG_1186.jpeg	2025-11-06 20:16:09.70881+03:30	1027	34
1052	order_images/IMG_1171.jpeg	2025-11-06 20:16:22.274645+03:30	1027	34
1053	order_images/IMG_1172.jpeg	2025-11-06 20:16:31.83914+03:30	1027	34
1054	order_images/IMG_1173.jpeg	2025-11-06 20:16:41.229196+03:30	1027	34
1055	order_images/IMG_1161.jpeg	2025-11-06 20:16:53.519251+03:30	1027	34
1056	order_images/IMG_1162.jpeg	2025-11-06 20:17:04.907306+03:30	1027	34
1057	order_images/IMG_1163.jpeg	2025-11-06 20:17:15.156117+03:30	1027	34
1058	order_images/IMG_1192.jpeg	2025-11-06 20:17:31.326926+03:30	1026	34
1059	order_images/IMG_1193.jpeg	2025-11-06 20:17:37.508385+03:30	1026	34
1060	order_images/IMG_1183.jpeg	2025-11-06 20:17:49.07792+03:30	1026	34
1061	order_images/IMG_1181.jpeg	2025-11-06 20:18:00.34528+03:30	1026	34
1062	order_images/IMG_1181_ZKBIqjX.jpeg	2025-11-06 20:18:34.6619+03:30	1026	34
1063	order_images/IMG_1182.jpeg	2025-11-06 20:18:45.468028+03:30	1026	34
1064	order_images/IMG_1174.jpeg	2025-11-06 20:19:04.147954+03:30	1026	34
1065	order_images/IMG_1175.jpeg	2025-11-06 20:19:19.861291+03:30	1026	34
1066	order_images/IMG_1179.jpeg	2025-11-06 20:19:29.947444+03:30	1026	34
1067	order_images/72aae7d3-252b-41f3-9bd8-8a09072e4812.jpeg	2025-11-06 20:19:46.323668+03:30	1026	34
1068	order_images/IMG_1208.jpeg	2025-11-08 12:06:14.928329+03:30	1028	34
1069	order_images/IMG_1214.jpeg	2025-11-08 13:09:31.909144+03:30	1031	34
1070	order_images/IMG_1215.jpeg	2025-11-08 13:09:40.945297+03:30	1031	34
1071	order_images/IMG_1216.jpeg	2025-11-08 13:10:01.050828+03:30	1029	34
1072	order_images/IMG_1218.jpeg	2025-11-08 13:40:11.157053+03:30	1030	34
1073	order_images/IMG_1223.jpeg	2025-11-08 15:15:28.478889+03:30	1032	34
1074	order_images/IMG_1226.jpeg	2025-11-08 16:03:53.673407+03:30	1033	34
1075	order_images/IMG_1227.jpeg	2025-11-08 16:04:01.616713+03:30	1033	34
1076	order_images/IMG_1231.jpeg	2025-11-08 16:31:03.627273+03:30	1036	34
1077	order_images/IMG_1230.jpeg	2025-11-08 16:31:19.537135+03:30	1034	34
1078	order_images/IMG_1232.jpeg	2025-11-08 16:58:33.706174+03:30	1040	34
1079	order_images/IMG_1234.jpeg	2025-11-08 16:59:05.95481+03:30	1037	34
1080	order_images/IMG_1239.jpeg	2025-11-08 17:49:16.316617+03:30	1042	34
1081	order_images/IMG_1237.jpeg	2025-11-08 17:49:34.158139+03:30	1038	34
1082	order_images/IMG_1238.jpeg	2025-11-08 17:49:49.582217+03:30	1038	34
1083	order_images/IMG_1235.jpeg	2025-11-08 17:49:57.79071+03:30	1038	34
1084	order_images/IMG_1236.jpeg	2025-11-08 17:50:06.306575+03:30	1038	34
1085	order_images/IMG_1220.jpeg	2025-11-08 18:40:00.756452+03:30	1044	34
1086	order_images/IMG_1233.jpeg	2025-11-08 18:40:08.967036+03:30	1044	34
1087	order_images/IMG_1213.jpeg	2025-11-08 18:40:29.963797+03:30	1044	34
1088	order_images/180d7c47-47c2-4d24-b262-a93075529997.jpeg	2025-11-08 18:41:47.638972+03:30	1043	34
1089	order_images/e98a4824-2152-4f9c-bd9d-04b8410db011.jpeg	2025-11-08 18:41:53.077566+03:30	1043	34
1090	order_images/f9249666-4fbd-4165-9bd3-a016c3f76cc4.jpeg	2025-11-08 18:41:57.670472+03:30	1043	34
1091	order_images/IMG_1219.jpeg	2025-11-08 18:42:13.026127+03:30	1043	34
1092	order_images/IMG_1210.jpeg	2025-11-08 18:42:23.717297+03:30	1043	34
1093	order_images/IMG_1211.jpeg	2025-11-08 18:42:33.856521+03:30	1043	34
1094	order_images/IMG_1209.jpeg	2025-11-08 18:42:44.715222+03:30	1043	34
1095	order_images/IMG_1243.jpeg	2025-11-09 12:39:32.286649+03:30	1046	34
1096	order_images/IMG_1244.jpeg	2025-11-09 12:39:48.971238+03:30	1045	34
1097	order_images/IMG_1246.jpeg	2025-11-09 15:41:23.776961+03:30	1048	34
1098	order_images/IMG_1247.jpeg	2025-11-09 15:41:35.817626+03:30	1047	34
1099	order_images/IMG_1253.jpeg	2025-11-09 17:08:15.7373+03:30	1052	34
1100	order_images/IMG_1254.jpeg	2025-11-09 17:08:35.778558+03:30	1050	34
1101	order_images/IMG_1256.jpeg	2025-11-09 17:08:54.031604+03:30	1049	34
1102	order_images/IMG_1259.jpeg	2025-11-09 17:16:20.098906+03:30	1053	34
1103	order_images/8e57d7e8-c9c6-4580-bd6c-07f1b4379593.jpeg	2025-11-09 19:40:43.992431+03:30	1055	34
1104	order_images/IMG_1248.jpeg	2025-11-09 19:40:53.83476+03:30	1055	34
1105	order_images/bdd80c96-d5f8-42f2-ad07-70b9b9312da0.jpeg	2025-11-09 19:44:15.324667+03:30	1056	34
1106	order_images/IMG_1260.jpeg	2025-11-09 19:44:37.949785+03:30	1056	34
1107	order_images/cfec167e-ddd7-4c4d-a322-20cf046b1fb8.jpeg	2025-11-09 19:44:42.713674+03:30	1056	34
1108	order_images/IMG_1261.jpeg	2025-11-09 19:44:51.492727+03:30	1056	34
1109	order_images/IMG_1262.jpeg	2025-11-09 19:45:01.774781+03:30	1056	34
1110	order_images/IMG_1250.jpeg	2025-11-09 19:45:12.074953+03:30	1056	34
1111	order_images/IMG_1251.jpeg	2025-11-09 19:45:22.394774+03:30	1056	34
1112	order_images/IMG_1252.jpeg	2025-11-09 19:45:33.110871+03:30	1056	34
1113	order_images/IMG_1249.jpeg	2025-11-09 19:45:45.524198+03:30	1056	34
1114	order_images/IMG_20251110_162754.jpg	2025-11-10 16:30:19.320637+03:30	1060	34
1115	order_images/IMG_20251110_153429.jpg	2025-11-10 16:31:07.090648+03:30	1061	34
1116	order_images/IMG_1272.jpeg	2025-11-10 16:32:53.370145+03:30	1058	34
1117	order_images/IMG_1277.jpeg	2025-11-10 16:53:43.291926+03:30	1062	34
1118	order_images/IMG_1278.jpeg	2025-11-10 16:53:52.49031+03:30	1062	34
1119	order_images/IMG_1286.jpeg	2025-11-10 17:47:50.946117+03:30	1070	34
1120	order_images/IMG_1300.jpeg	2025-11-10 19:13:41.865225+03:30	1071	34
1121	order_images/IMG_1276.jpeg	2025-11-10 19:13:50.119918+03:30	1071	34
1122	order_images/IMG_1292.jpeg	2025-11-10 19:13:59.040442+03:30	1071	34
1123	order_images/IMG_1274.jpeg	2025-11-10 19:14:07.461113+03:30	1071	34
1124	order_images/IMG_1275.jpeg	2025-11-10 19:14:20.638869+03:30	1071	34
1125	order_images/IMG_1311.jpeg	2025-11-11 12:35:03.698214+03:30	1076	34
1126	order_images/IMG_1309.jpeg	2025-11-11 12:35:18.497818+03:30	1075	34
1127	order_images/IMG_1313.jpeg	2025-11-11 13:45:39.618667+03:30	1077	34
1128	order_images/IMG_1314.jpeg	2025-11-11 14:38:30.060989+03:30	1079	34
1129	order_images/IMG_1320.jpeg	2025-11-11 15:09:32.224969+03:30	1078	34
1130	order_images/IMG_1321.jpeg	2025-11-11 15:09:39.186584+03:30	1078	34
1131	order_images/IMG_1322.jpeg	2025-11-11 15:09:47.223006+03:30	1078	34
1132	order_images/IMG_1319.jpeg	2025-11-11 15:09:56.370736+03:30	1078	34
1133	order_images/IMG_1324.jpeg	2025-11-11 16:02:46.965237+03:30	1083	34
1134	order_images/IMG_1325.jpeg	2025-11-11 16:04:13.321607+03:30	1080	34
1135	order_images/IMG_1328.jpeg	2025-11-11 16:30:56.343869+03:30	1081	34
1136	order_images/IMG_1329.jpeg	2025-11-11 16:31:09.951869+03:30	1081	34
1137	order_images/IMG_1330.jpeg	2025-11-11 16:31:17.637935+03:30	1081	34
1138	order_images/IMG_1326.jpeg	2025-11-11 16:31:28.884424+03:30	1081	34
1139	order_images/IMG_1327.jpeg	2025-11-11 16:31:50.374479+03:30	1082	34
1140	order_images/IMG_1331.jpeg	2025-11-11 16:44:57.074029+03:30	1084	34
1141	order_images/IMG_20251111_170822.jpg	2025-11-11 17:21:13.010076+03:30	1085	34
1142	order_images/b9db485f-6075-4e06-adb5-0fa80f657f46.jpeg	2025-11-11 18:37:59.78118+03:30	1086	34
1143	order_images/ca1d185c-b588-4f04-afd6-3c93f5fc748e.jpeg	2025-11-11 18:38:06.225272+03:30	1086	34
1144	order_images/8617c586-7674-4ba9-97d5-d70aeea67b4d.jpeg	2025-11-11 18:38:13.639059+03:30	1086	34
1145	order_images/4a07cb7f-ffa6-44da-9505-b508d6023a5b.jpeg	2025-11-11 18:38:23.464054+03:30	1086	34
1146	order_images/70b8c21e-3280-450e-92b1-2e880354b036.jpeg	2025-11-11 18:38:42.168503+03:30	1087	34
1147	order_images/9b9e8e7a-5911-4729-8b3b-d9ce0fdc397b.jpeg	2025-11-11 18:38:51.056069+03:30	1087	34
1148	order_images/IMG_1317.jpeg	2025-11-11 18:39:00.824541+03:30	1087	34
1149	order_images/c948f0ac-f61f-4cdc-aea1-5a641a24f570.jpeg	2025-11-11 18:39:07.77063+03:30	1087	34
1150	order_images/IMG_1315.jpeg	2025-11-11 18:39:19.117171+03:30	1087	34
1151	order_images/IMG_1316.jpeg	2025-11-11 18:39:27.590235+03:30	1087	34
1152	order_images/IMG_1346.jpeg	2025-11-12 11:14:00.339599+03:30	1088	34
1153	order_images/IMG_1352.jpeg	2025-11-12 14:05:36.609461+03:30	1090	34
1154	order_images/IMG_1355.jpeg	2025-11-12 15:35:39.638877+03:30	1093	34
1155	order_images/IMG_1356.jpeg	2025-11-12 16:27:09.12861+03:30	1095	34
1156	order_images/IMG_1357.jpeg	2025-11-12 16:27:23.726355+03:30	1094	34
1157	order_images/IMG_20251112_171816.jpg	2025-11-12 18:09:56.339506+03:30	1096	34
1158	order_images/IMG_20251112_165527.jpg	2025-11-12 18:10:26.775781+03:30	1092	34
1159	order_images/IMG_20251112_165533.jpg	2025-11-12 18:10:35.708249+03:30	1092	34
1160	order_images/IMG_1351.jpeg	2025-11-12 19:23:28.448726+03:30	1098	34
1161	order_images/542d8052-4ae7-4d47-861e-5de59c90e01f.jpeg	2025-11-12 19:24:13.057867+03:30	1097	34
1162	order_images/cf6ef6cf-b214-4a88-979f-730fdeec1a19.jpeg	2025-11-12 19:24:21.833189+03:30	1097	34
1163	order_images/IMG_1350.jpeg	2025-11-12 20:26:57.600076+03:30	1098	34
1164	order_images/IMG-20251112-WA0010.jpg	2025-11-12 20:39:54.847756+03:30	1097	34
1165	order_images/IMG_20251113_113155.jpg	2025-11-13 11:32:17.361114+03:30	1099	34
1166	order_images/IMG_20251113_120258.jpg	2025-11-13 12:05:27.583444+03:30	1100	34
1167	order_images/IMG_1378.jpeg	2025-11-13 12:49:56.971608+03:30	1103	34
1168	order_images/IMG_1377.jpeg	2025-11-13 12:50:37.946329+03:30	1101	34
1169	order_images/IMG_1380.jpeg	2025-11-13 13:10:41.39196+03:30	1105	34
1170	order_images/IMG_1379.jpeg	2025-11-13 13:11:22.859192+03:30	1104	34
1171	order_images/IMG_9762.jpeg	2025-11-23 13:16:48.020948+03:30	1111	2
1172	order_images/1000116422.jpg	2025-11-23 13:34:15.965083+03:30	1112	108
1173	order_images/1000116423.jpg	2025-11-23 14:39:21.048532+03:30	1113	108
1174	order_images/1000116427.jpg	2025-11-23 16:26:22.674941+03:30	1116	108
1175	order_images/1000116426.jpg	2025-11-23 16:27:29.053676+03:30	1115	108
1176	order_images/1000116425.jpg	2025-11-23 16:27:48.14518+03:30	1114	108
1177	order_images/1000116424.jpg	2025-11-23 16:27:53.939327+03:30	1114	108
1178	order_images/1000116511.jpg	2025-11-25 13:42:14.79829+03:30	1117	108
1179	order_images/1000116439.jpg	2025-11-25 14:56:45.754432+03:30	1119	108
1180	order_images/1000116438.jpg	2025-11-25 14:57:19.149617+03:30	1119	108
1181	order_images/1000116437.jpg	2025-11-25 14:57:31.050317+03:30	1119	108
1182	order_images/1000116440.jpg	2025-11-25 14:58:30.304878+03:30	1118	108
1183	order_images/1000116436.jpg	2025-11-25 14:58:38.050303+03:30	1118	108
1184	order_images/1000116435.jpg	2025-11-25 14:58:45.362931+03:30	1118	108
1185	order_images/1000116434.jpg	2025-11-25 14:59:04.851902+03:30	1118	108
1186	order_images/1000116433.jpg	2025-11-25 14:59:20.089775+03:30	1118	108
1187	order_images/1000116432.jpg	2025-11-25 14:59:33.712597+03:30	1118	108
1188	order_images/1000116431.jpg	2025-11-25 14:59:53.439148+03:30	1118	108
1189	order_images/1000116430.jpg	2025-11-25 15:00:06.680814+03:30	1118	108
1190	order_images/1000116429.jpg	2025-11-25 15:00:21.150911+03:30	1118	108
1191	order_images/1000116428.jpg	2025-11-25 15:00:28.46281+03:30	1118	108
1192	order_images/1000116518.jpg	2025-11-25 17:17:03.075014+03:30	1121	108
1193	order_images/1000116517.jpg	2025-11-25 17:17:16.382584+03:30	1120	108
1194	order_images/1000116516.jpg	2025-11-25 17:17:21.979246+03:30	1120	108
1195	order_images/1000116655.jpg	2025-11-26 11:58:15.183918+03:30	1122	108
1196	order_images/1000116654.jpg	2025-11-26 11:58:32.695118+03:30	1122	108
1197	order_images/1000116655_RSGToMf.jpg	2025-11-26 11:59:02.918093+03:30	1123	108
1198	order_images/1000116687.jpg	2025-11-26 15:26:05.51201+03:30	1124	108
1199	order_images/1000116798.jpg	2025-11-26 16:31:03.01027+03:30	1127	108
1200	order_images/1000116799.jpg	2025-11-26 16:32:04.05837+03:30	1128	108
1201	order_images/1000116800.jpg	2025-11-26 16:33:29.305756+03:30	1126	108
1202	order_images/1000116801.jpg	2025-11-26 16:34:17.609436+03:30	1125	108
1203	order_images/1000116802.jpg	2025-11-26 16:48:47.444391+03:30	1129	108
1204	order_images/1000116863.jpg	2025-11-27 12:06:56.030684+03:30	1130	108
1205	order_images/1000116864.jpg	2025-11-27 13:37:30.851197+03:30	1131	108
1206	order_images/1000116872.jpg	2025-11-27 14:41:46.637282+03:30	1134	108
1207	order_images/1000116870.jpg	2025-11-27 14:42:16.85307+03:30	1132	108
1208	order_images/1000116871.jpg	2025-11-27 14:42:40.632699+03:30	1134	108
1209	order_images/1000116875.jpg	2025-11-27 15:00:19.133282+03:30	1133	108
1210	order_images/1000116874.jpg	2025-11-27 15:02:21.448214+03:30	1133	108
1211	order_images/1000116980.jpg	2025-11-29 12:35:37.949597+03:30	1135	108
1212	order_images/1000116979.jpg	2025-11-29 12:35:44.04789+03:30	1135	108
1213	order_images/1000116978.jpg	2025-11-29 12:35:50.395992+03:30	1135	108
1214	order_images/1000116977.jpg	2025-11-29 12:35:54.979965+03:30	1135	108
1215	order_images/1000116976.jpg	2025-11-29 12:35:59.554531+03:30	1135	108
1216	order_images/1000116975.jpg	2025-11-29 12:36:06.825625+03:30	1135	108
1217	order_images/1000116974.jpg	2025-11-29 12:36:14.129553+03:30	1135	108
1218	order_images/1000116985.jpg	2025-11-29 14:07:52.803205+03:30	1136	108
1219	order_images/1000116987.jpg	2025-11-29 14:40:43.888774+03:30	1137	108
1220	order_images/1000116990.jpg	2025-11-29 15:00:23.401697+03:30	1138	108
1221	order_images/1000116996.jpg	2025-11-29 15:50:22.783725+03:30	1141	108
1222	order_images/1000116994.jpg	2025-11-29 15:58:17.31079+03:30	1141	108
1223	order_images/1000116997.jpg	2025-11-29 15:58:50.237189+03:30	1140	108
1224	order_images/1000116995.jpg	2025-11-29 15:58:56.093852+03:30	1140	108
1225	order_images/1000116993.jpg	2025-11-29 15:59:01.42271+03:30	1140	108
1226	order_images/1000116992.jpg	2025-11-29 15:59:10.408213+03:30	1140	108
1227	order_images/1000116991.jpg	2025-11-29 15:59:17.644572+03:30	1140	108
1228	order_images/1000117000.jpg	2025-11-29 16:25:38.567037+03:30	1139	108
1229	order_images/1000116999.jpg	2025-11-29 16:25:43.178937+03:30	1139	108
1230	order_images/1000116998.jpg	2025-11-29 16:25:54.355914+03:30	1142	108
1231	order_images/1000117001.jpg	2025-11-29 18:24:27.044643+03:30	1143	108
1232	order_images/1000117121.jpg	2025-11-30 12:49:17.62661+03:30	1144	108
1233	order_images/1000117122.jpg	2025-11-30 12:52:32.078499+03:30	1146	108
1234	order_images/1000117127.jpg	2025-11-30 13:21:20.602757+03:30	1145	108
1235	order_images/1000117126.jpg	2025-11-30 13:21:26.14453+03:30	1145	108
1236	order_images/1000117125.jpg	2025-11-30 13:21:31.738173+03:30	1145	108
1237	order_images/1000117124.jpg	2025-11-30 13:21:37.072653+03:30	1145	108
1238	order_images/1000117123.jpg	2025-11-30 13:21:43.496143+03:30	1145	108
1239	order_images/1000117148.jpg	2025-11-30 17:11:03.312399+03:30	1149	108
1240	order_images/1000117147.jpg	2025-11-30 17:11:31.012182+03:30	1149	108
1241	order_images/1000117146.jpg	2025-11-30 17:11:44.897598+03:30	1148	108
1242	order_images/1000117145.jpg	2025-11-30 17:11:49.930647+03:30	1148	108
1243	order_images/1000117144.jpg	2025-11-30 17:11:55.150644+03:30	1148	108
1244	order_images/1000117141.jpg	2025-11-30 17:12:13.505708+03:30	1147	108
1245	order_images/1000117159.jpg	2025-11-30 17:56:02.489683+03:30	1150	108
1246	order_images/1000117204.jpg	2025-12-01 14:04:41.875255+03:30	1152	108
1247	order_images/1000117203.jpg	2025-12-01 14:04:46.326063+03:30	1152	108
1248	order_images/1000117202.jpg	2025-12-01 14:04:51.441015+03:30	1152	108
1249	order_images/1000117201.jpg	2025-12-01 14:04:56.387645+03:30	1152	108
1250	order_images/1000117198.jpg	2025-12-01 14:05:10.506749+03:30	1151	108
1251	order_images/1000117214.jpg	2025-12-01 14:38:29.277963+03:30	1153	108
1252	order_images/1000117215.jpg	2025-12-01 14:47:23.250179+03:30	1154	108
1253	order_images/1000117219.jpg	2025-12-01 15:55:34.928289+03:30	1156	108
1254	order_images/1000117218.jpg	2025-12-01 15:55:39.495348+03:30	1156	108
1255	order_images/1000117217.jpg	2025-12-01 15:55:45.296931+03:30	1156	108
1256	order_images/1000117216.jpg	2025-12-01 15:56:05.960242+03:30	1155	108
1257	order_images/1000117220.jpg	2025-12-01 16:08:03.341441+03:30	1159	108
1258	order_images/1000117219_T3a8xgF.jpg	2025-12-01 16:08:44.744215+03:30	1157	108
1259	order_images/1000117218_bMVImCe.jpg	2025-12-01 16:08:49.813427+03:30	1157	108
1260	order_images/1000117222.jpg	2025-12-01 16:36:43.540949+03:30	1163	108
1261	order_images/1000117224.jpg	2025-12-01 17:08:26.738973+03:30	1165	108
1262	order_images/1000117224_oZvqAhC.jpg	2025-12-01 17:09:35.740609+03:30	1165	108
1263	order_images/1000117223.jpg	2025-12-01 17:46:58.161195+03:30	1164	108
1264	order_images/1000117438.jpg	2025-12-02 11:50:33.925384+03:30	1166	108
1265	order_images/1000117439.jpg	2025-12-02 14:31:48.388501+03:30	1168	108
1266	order_images/1000117441.jpg	2025-12-02 15:27:27.798909+03:30	1170	108
1267	order_images/1000117442.jpg	2025-12-02 15:27:50.4243+03:30	1169	108
1268	order_images/1000117443.jpg	2025-12-02 15:28:16.815745+03:30	1167	108
1269	order_images/1000117451.jpg	2025-12-02 16:25:53.846349+03:30	1172	108
1270	order_images/1000117454.jpg	2025-12-02 16:47:38.101657+03:30	1173	108
1271	order_images/1000117453.jpg	2025-12-02 16:47:56.137217+03:30	1174	108
1272	order_images/1000117455.jpg	2025-12-02 16:58:45.281606+03:30	1175	108
1273	order_images/1000117490.jpg	2025-12-02 18:09:42.027083+03:30	1176	108
1274	order_images/1000117531.jpg	2025-12-03 14:32:55.262509+03:30	1177	108
1275	order_images/1000117532.jpg	2025-12-03 15:31:53.792165+03:30	1181	108
1276	order_images/1000117533.jpg	2025-12-03 15:32:25.583677+03:30	1179	108
1277	order_images/1000117537.jpg	2025-12-03 15:32:53.393929+03:30	1178	108
1278	order_images/1000117536.jpg	2025-12-03 15:32:57.896427+03:30	1178	108
1279	order_images/1000117540.jpg	2025-12-03 16:31:22.803427+03:30	1182	108
1280	order_images/1000117539.jpg	2025-12-03 16:31:27.489147+03:30	1182	108
1281	order_images/1000117541.jpg	2025-12-03 16:32:25.530941+03:30	1180	108
1282	order_images/1000117543.jpg	2025-12-03 16:43:35.094096+03:30	1185	108
1283	order_images/1000117542.jpg	2025-12-03 16:44:11.139121+03:30	1183	108
1284	order_images/1000117544.jpg	2025-12-03 16:53:07.276748+03:30	1184	108
1285	order_images/1000117547.jpg	2025-12-03 16:53:29.911076+03:30	1186	108
1286	order_images/1000117546.jpg	2025-12-03 16:54:35.089318+03:30	1186	108
1287	order_images/1000117545.jpg	2025-12-03 16:54:45.507021+03:30	1186	108
1288	order_images/1000117604.jpg	2025-12-04 13:37:11.025853+03:30	1187	108
1289	order_images/1000117607.jpg	2025-12-04 14:36:09.127242+03:30	1188	108
1290	order_images/1000117624.jpg	2025-12-04 16:07:21.064402+03:30	1189	108
1291	order_images/1000117667.jpg	2025-12-06 14:20:05.920772+03:30	1190	108
1292	order_images/1000117687.jpg	2025-12-06 14:31:25.695371+03:30	1192	108
1293	order_images/1000117695.jpg	2025-12-06 15:45:08.004948+03:30	1197	108
1294	order_images/1000117692.jpg	2025-12-06 15:45:58.460423+03:30	1196	108
1295	order_images/1000117693.jpg	2025-12-06 15:46:04.570494+03:30	1196	108
1296	order_images/1000117695_WZ31WEV.jpg	2025-12-06 15:46:29.521914+03:30	1195	108
1297	order_images/1000117691.jpg	2025-12-06 15:46:35.08633+03:30	1195	108
1298	order_images/1000117690.jpg	2025-12-06 15:46:40.671628+03:30	1195	108
1299	order_images/1000117689.jpg	2025-12-06 15:46:46.485093+03:30	1195	108
1300	order_images/1000117688.jpg	2025-12-06 15:46:52.563777+03:30	1195	108
1301	order_images/1000117694.jpg	2025-12-06 15:47:23.056771+03:30	1191	108
1302	order_images/1000117696.jpg	2025-12-06 16:08:25.061687+03:30	1194	108
1303	order_images/1000117702.jpg	2025-12-06 16:36:18.458635+03:30	1198	108
1304	order_images/1000117701.jpg	2025-12-06 16:37:10.618658+03:30	1193	108
1305	order_images/1000117704.jpg	2025-12-06 16:42:36.163825+03:30	1201	108
1306	order_images/1000117703.jpg	2025-12-06 16:42:56.390793+03:30	1200	108
1307	order_images/1000117708.jpg	2025-12-06 18:53:38.758071+03:30	1202	108
1308	order_images/1000117851.jpg	2025-12-07 13:40:18.632739+03:30	1205	108
1309	order_images/1000117852.jpg	2025-12-07 13:40:30.982711+03:30	1204	108
1310	order_images/1000117854.jpg	2025-12-07 14:36:28.6544+03:30	1206	108
1311	order_images/1000117853.jpg	2025-12-07 14:36:37.189679+03:30	1206	108
1312	order_images/1000117855.jpg	2025-12-07 14:37:06.826182+03:30	1203	108
1313	order_images/1000117872.jpg	2025-12-07 15:48:42.248898+03:30	1207	108
1314	order_images/1000117871.jpg	2025-12-07 15:48:46.899592+03:30	1207	108
1315	order_images/1000117870.jpg	2025-12-07 15:49:25.123951+03:30	1212	108
1316	order_images/1000117869.jpg	2025-12-07 15:49:54.087807+03:30	1210	108
1317	order_images/1000117868.jpg	2025-12-07 15:50:12.009198+03:30	1209	108
1318	order_images/1000117874.jpg	2025-12-07 16:13:41.698803+03:30	1211	108
1319	order_images/1000117873.jpg	2025-12-07 16:14:21.89721+03:30	1208	108
1320	order_images/1000117880.jpg	2025-12-07 16:25:17.03231+03:30	1213	108
1321	order_images/1000117879.jpg	2025-12-07 16:25:21.820583+03:30	1213	108
1322	order_images/1000117878.jpg	2025-12-07 16:25:26.925385+03:30	1213	108
1323	order_images/1000117877.jpg	2025-12-07 16:25:32.014943+03:30	1213	108
1324	order_images/1000117875.jpg	2025-12-07 16:25:38.325051+03:30	1213	108
1325	order_images/1000117881.jpg	2025-12-07 16:40:13.74288+03:30	1216	108
1326	order_images/1000117882.jpg	2025-12-07 17:18:01.975895+03:30	1214	108
1327	order_images/1000117887.jpg	2025-12-07 17:46:07.580068+03:30	1218	108
1328	order_images/1000117885.jpg	2025-12-07 17:46:12.54703+03:30	1218	108
1329	order_images/1000117884.jpg	2025-12-07 17:46:28.4258+03:30	1217	108
1330	order_images/1000117997.jpg	2025-12-08 13:27:44.11597+03:30	1219	108
1331	order_images/1000117999.jpg	2025-12-08 14:09:11.168926+03:30	1224	108
1332	order_images/1000117998.jpg	2025-12-08 14:09:23.714159+03:30	1220	108
1333	order_images/1000118000.jpg	2025-12-08 15:15:09.350633+03:30	1222	108
1334	order_images/1000118006.jpg	2025-12-08 15:15:45.455446+03:30	1221	108
1335	order_images/1000118024.jpg	2025-12-08 17:03:11.017364+03:30	1226	108
1336	order_images/1000118025.jpg	2025-12-08 17:03:24.573139+03:30	1225	108
1337	order_images/1000118027.jpg	2025-12-08 18:23:31.340987+03:30	1227	108
1338	order_images/1000118078.jpg	2025-12-09 14:02:02.131367+03:30	1232	116
1339	order_images/1000118079.jpg	2025-12-09 14:02:31.206441+03:30	1231	116
1340	order_images/1000118076.jpg	2025-12-09 14:05:42.996717+03:30	1230	116
1341	order_images/1000118077.jpg	2025-12-09 14:06:05.996644+03:30	1229	116
1342	order_images/1000118081.jpg	2025-12-09 14:14:21.731051+03:30	1233	116
1343	order_images/1000118080.jpg	2025-12-09 14:14:45.711817+03:30	1234	116
1344	order_images/1000118082.jpg	2025-12-09 14:26:45.222136+03:30	1235	116
1345	order_images/1000118092.jpg	2025-12-09 15:52:13.830986+03:30	1237	116
1346	order_images/1000118091.jpg	2025-12-09 15:52:44.233728+03:30	1237	116
1347	order_images/1000118090.jpg	2025-12-09 15:53:34.935072+03:30	1237	116
1348	order_images/1000118089.jpg	2025-12-09 15:53:44.352922+03:30	1237	116
1349	order_images/1000118093.jpg	2025-12-09 16:00:03.170213+03:30	1236	116
1350	order_images/1000118112.jpg	2025-12-09 16:38:11.437725+03:30	1238	116
1351	order_images/1000118227.jpg	2025-12-09 17:10:11.223426+03:30	1239	116
1352	order_images/1000118230.jpg	2025-12-09 17:58:44.966591+03:30	1240	116
1353	order_images/1000118229.jpg	2025-12-09 18:04:04.55521+03:30	1241	116
1354	order_images/1000118228.jpg	2025-12-09 18:04:14.628658+03:30	1241	116
1355	order_images/1000118281.jpg	2025-12-10 13:55:42.910853+03:30	1245	116
1356	order_images/1000118278.jpg	2025-12-10 13:56:12.705069+03:30	1243	116
1357	order_images/1000118280.jpg	2025-12-10 13:56:41.836367+03:30	1242	116
1358	order_images/1000118279.jpg	2025-12-10 13:56:52.338157+03:30	1242	116
1359	order_images/1000118282.jpg	2025-12-10 14:54:57.073965+03:30	1244	116
1360	order_images/1000118283.jpg	2025-12-10 14:55:10.836014+03:30	1246	116
1361	order_images/1000118287.jpg	2025-12-10 16:06:29.191564+03:30	1247	116
1362	order_images/1000118286.jpg	2025-12-10 16:06:36.735049+03:30	1247	116
1363	order_images/1000118289.jpg	2025-12-10 16:43:59.328299+03:30	1251	116
1364	order_images/1000118288.jpg	2025-12-10 16:44:27.695755+03:30	1248	116
1365	order_images/1000118290.jpg	2025-12-10 17:16:02.783125+03:30	1249	116
1366	order_images/1000118293.jpg	2025-12-10 17:16:20.655727+03:30	1249	116
1367	order_images/1000118292.jpg	2025-12-10 17:16:32.111714+03:30	1249	116
1368	order_images/1000118296.jpg	2025-12-10 17:26:21.734093+03:30	1250	116
1369	order_images/1000118323.jpg	2025-12-11 11:51:15.518166+03:30	1252	116
1370	order_images/1000118326.jpg	2025-12-11 12:40:10.925919+03:30	1253	116
1371	order_images/1000118324.jpg	2025-12-11 13:10:56.898583+03:30	1254	116
1372	order_images/1000118327.jpg	2025-12-11 13:51:28.52737+03:30	1255	116
1373	order_images/1000118329.jpg	2025-12-11 13:51:54.234547+03:30	1256	116
1374	order_images/1000118330.jpg	2025-12-11 13:56:25.08296+03:30	1258	116
1375	order_images/1000118332.jpg	2025-12-11 13:56:49.638183+03:30	1257	116
1376	order_images/1000118331.jpg	2025-12-11 13:56:54.760472+03:30	1257	116
1377	order_images/1000118599.jpg	2025-12-13 12:22:02.7841+03:30	1260	116
1378	order_images/1000118608.jpg	2025-12-13 13:42:06.403549+03:30	1265	116
1379	order_images/1000118607.jpg	2025-12-13 13:42:49.411125+03:30	1262	116
1380	order_images/1000118606.jpg	2025-12-13 13:43:35.919474+03:30	1259	116
1381	order_images/1000118611.jpg	2025-12-13 14:30:58.16153+03:30	1264	116
1382	order_images/1000118610.jpg	2025-12-13 14:31:04.072026+03:30	1264	116
1383	order_images/1000118618.jpg	2025-12-13 15:00:09.242725+03:30	1263	116
1384	order_images/1000118619.jpg	2025-12-13 15:30:10.648425+03:30	1266	116
1385	order_images/1000118629.jpg	2025-12-13 16:39:03.847027+03:30	1270	116
1386	order_images/1000118628.jpg	2025-12-13 16:39:47.42368+03:30	1269	116
1387	order_images/1000118627.jpg	2025-12-13 16:39:52.301418+03:30	1269	116
1388	order_images/1000118625.jpg	2025-12-13 16:40:01.10735+03:30	1269	116
1389	order_images/1000118624.jpg	2025-12-13 16:41:02.919367+03:30	1267	116
1390	order_images/1000118627_ovtXJHL.jpg	2025-12-13 16:51:28.70497+03:30	1268	116
1391	order_images/1000118631.jpg	2025-12-13 16:51:42.174828+03:30	1268	116
1392	order_images/1000118630.jpg	2025-12-13 16:51:49.397676+03:30	1268	116
1393	order_images/1000118639.jpg	2025-12-13 17:13:04.902812+03:30	1271	116
1394	order_images/1000118682.jpg	2025-12-14 11:47:06.231616+03:30	1272	116
1395	order_images/1000118681.jpg	2025-12-14 11:47:17.061177+03:30	1272	116
1396	order_images/1000118685.jpg	2025-12-14 12:29:13.981582+03:30	1273	116
1397	order_images/1000118693.jpg	2025-12-14 14:42:22.161953+03:30	1274	116
1398	order_images/1000118719.jpg	2025-12-14 15:30:21.374892+03:30	1278	116
1399	order_images/1000118720.jpg	2025-12-14 15:30:59.86144+03:30	1275	116
1400	order_images/1000118727.jpg	2025-12-14 16:07:15.467077+03:30	1276	116
1401	order_images/1000118725.jpg	2025-12-14 16:07:24.598244+03:30	1276	116
1402	order_images/1000118722.jpg	2025-12-14 16:07:32.44902+03:30	1276	116
1403	order_images/1000118721.jpg	2025-12-14 16:07:41.480023+03:30	1276	116
1404	order_images/1000118731.jpg	2025-12-14 16:23:35.749258+03:30	1280	116
1405	order_images/1000118730.jpg	2025-12-14 16:24:00.617735+03:30	1280	116
1406	order_images/1000118729.jpg	2025-12-14 16:24:22.09641+03:30	1280	116
1407	order_images/1000118728.jpg	2025-12-14 16:24:47.213587+03:30	1277	116
1408	order_images/1000118735.jpg	2025-12-14 16:41:29.839889+03:30	1281	116
1409	order_images/1000118734.jpg	2025-12-14 16:42:51.523055+03:30	1279	116
1410	order_images/1000118733.jpg	2025-12-14 16:43:01.984505+03:30	1279	116
1411	order_images/1000118732.jpg	2025-12-14 16:43:12.381372+03:30	1279	116
1412	order_images/1000118740.jpg	2025-12-14 17:30:24.737704+03:30	1284	116
1413	order_images/1000118741.jpg	2025-12-14 17:32:04.066988+03:30	1282	116
1414	order_images/1000118742.jpg	2025-12-14 17:32:13.982175+03:30	1282	116
1415	order_images/1000118746.jpg	2025-12-14 18:18:01.52275+03:30	1285	116
1416	order_images/1000118747.jpg	2025-12-14 18:18:32.906005+03:30	1283	116
1417	order_images/1000118848.jpg	2025-12-15 12:48:45.70042+03:30	1287	116
1418	order_images/1000118849.jpg	2025-12-15 13:14:34.890443+03:30	1288	116
1419	order_images/1000118855.jpg	2025-12-15 14:47:12.905808+03:30	1290	116
1420	order_images/1000118858.jpg	2025-12-15 14:51:12.916619+03:30	1291	116
1421	order_images/1000118864.jpg	2025-12-15 16:28:22.463148+03:30	1296	116
1422	order_images/1000118863.jpg	2025-12-15 16:28:45.397294+03:30	1296	116
1423	order_images/1000118862.jpg	2025-12-15 16:28:56.89103+03:30	1296	116
1424	order_images/1000118861.jpg	2025-12-15 16:29:27.927353+03:30	1295	116
1425	order_images/1000118873.jpg	2025-12-15 17:29:09.991587+03:30	1294	116
1426	order_images/1000118872.jpg	2025-12-15 17:29:15.513594+03:30	1294	116
1427	order_images/1000118871.jpg	2025-12-15 17:30:08.412689+03:30	1293	116
1428	order_images/1000118871_G7hYw31.jpg	2025-12-15 17:31:47.520293+03:30	1293	116
1429	order_images/1000118869.jpg	2025-12-15 17:32:06.53405+03:30	1293	116
1430	order_images/1000118867.jpg	2025-12-15 17:32:30.339641+03:30	1293	116
1431	order_images/1000118874.jpg	2025-12-15 17:50:04.441691+03:30	1297	116
1432	order_images/1000118956.jpg	2025-12-16 10:59:39.859387+03:30	1299	116
1433	order_images/1000118957.jpg	2025-12-16 11:05:46.005006+03:30	1300	116
1434	order_images/1000118960.jpg	2025-12-16 13:21:40.071057+03:30	1302	116
1435	order_images/1000118958.jpg	2025-12-16 13:21:59.766572+03:30	1301	116
1436	order_images/1000118962.jpg	2025-12-16 13:33:40.174436+03:30	1303	116
1437	order_images/1000118961.jpg	2025-12-16 13:33:51.823882+03:30	1303	116
1438	order_images/1000118968.jpg	2025-12-16 14:34:36.068841+03:30	1306	116
1439	order_images/1000118967.jpg	2025-12-16 14:34:54.869125+03:30	1305	116
1440	order_images/1000118965.jpg	2025-12-16 14:35:07.534384+03:30	1304	116
1441	order_images/1000118969.jpg	2025-12-16 15:20:15.875309+03:30	1307	116
1442	order_images/1000118973.jpg	2025-12-16 16:12:46.377921+03:30	1308	116
1443	order_images/1000118972.jpg	2025-12-16 16:13:02.807657+03:30	1308	116
1444	order_images/1000118971.jpg	2025-12-16 16:13:07.008108+03:30	1308	116
1445	order_images/1000118970.jpg	2025-12-16 16:13:11.866812+03:30	1308	116
1446	order_images/1000118975.jpg	2025-12-16 16:41:41.391951+03:30	1311	116
1447	order_images/1000118974.jpg	2025-12-16 16:42:09.572848+03:30	1310	116
1448	order_images/1000118983.jpg	2025-12-16 17:07:03.782931+03:30	1315	116
1449	order_images/1000118985.jpg	2025-12-16 17:08:43.55609+03:30	1314	116
1450	order_images/1000118980.jpg	2025-12-16 17:09:14.050886+03:30	1313	116
1451	order_images/1000118977.jpg	2025-12-16 17:09:38.95552+03:30	1312	116
1452	order_images/1000118976.jpg	2025-12-16 17:09:47.037243+03:30	1312	116
1453	order_images/1000118984.jpg	2025-12-16 17:10:13.886855+03:30	1309	116
1454	order_images/1000119006.jpg	2025-12-16 17:26:43.123832+03:30	1316	116
1455	order_images/1000119255.jpg	2025-12-17 12:13:46.06896+03:30	1318	116
1456	order_images/1000119253.jpg	2025-12-17 12:43:01.891202+03:30	1317	116
1457	order_images/1000119258.jpg	2025-12-17 14:50:50.978225+03:30	1319	116
1458	order_images/1000119257.jpg	2025-12-17 14:50:55.187251+03:30	1319	116
1459	order_images/1000119261.jpg	2025-12-17 15:42:53.831042+03:30	1320	116
1460	order_images/1000119260.jpg	2025-12-17 15:43:02.294729+03:30	1320	116
1461	order_images/1000119259.jpg	2025-12-17 15:43:19.691295+03:30	1320	116
1462	order_images/1000119262.jpg	2025-12-17 16:01:43.617719+03:30	1322	116
1463	order_images/1000119268.jpg	2025-12-17 16:33:36.261706+03:30	1325	116
1464	order_images/1000119267.jpg	2025-12-17 16:33:40.967094+03:30	1325	116
1465	order_images/1000119266.jpg	2025-12-17 16:34:03.72698+03:30	1321	116
1466	order_images/1000119272.jpg	2025-12-17 17:10:05.901391+03:30	1324	116
1467	order_images/1000119271.jpg	2025-12-17 17:10:32.362212+03:30	1323	116
1468	order_images/1000119270.jpg	2025-12-17 17:10:37.075338+03:30	1323	116
1469	order_images/1000119269.jpg	2025-12-17 17:10:43.459163+03:30	1323	116
1470	order_images/1000119274.jpg	2025-12-17 17:25:14.49624+03:30	1327	116
1471	order_images/1000119273.jpg	2025-12-17 17:25:29.30588+03:30	1326	116
1472	order_images/1000119280.jpg	2025-12-17 23:36:04.695643+03:30	1329	116
1473	order_images/1000119279.jpg	2025-12-17 23:36:13.261521+03:30	1328	116
1474	order_images/1000119278.jpg	2025-12-17 23:36:18.572504+03:30	1328	116
1475	order_images/1000119277.jpg	2025-12-17 23:36:23.168165+03:30	1328	116
1476	order_images/1000119276.jpg	2025-12-17 23:36:28.296351+03:30	1328	116
1477	order_images/1000119275.jpg	2025-12-17 23:36:34.498611+03:30	1328	116
1478	order_images/1000119264.jpg	2025-12-17 23:36:57.505314+03:30	1328	116
1479	order_images/1000119327.jpg	2025-12-18 10:14:59.88147+03:30	1330	116
1480	order_images/1000119328.jpg	2025-12-18 11:48:11.303473+03:30	1331	116
1481	order_images/1000119329.jpg	2025-12-18 12:17:06.54994+03:30	1332	116
1482	order_images/1000119333.jpg	2025-12-18 12:52:01.134845+03:30	1336	116
1483	order_images/1000119332.jpg	2025-12-18 12:52:11.548244+03:30	1336	116
1484	order_images/1000119331.jpg	2025-12-18 12:52:35.420575+03:30	1335	116
1485	order_images/1000119334.jpg	2025-12-18 13:48:12.593864+03:30	1338	116
1486	order_images/1000119336.jpg	2025-12-18 13:57:46.352155+03:30	1337	116
1487	order_images/1000119334_pmdBSTo.jpg	2025-12-18 13:58:10.837417+03:30	1334	116
1488	order_images/1000119339.jpg	2025-12-18 14:28:43.389179+03:30	1339	116
1489	order_images/1000119341.jpg	2025-12-18 14:42:04.13868+03:30	1340	116
1490	order_images/1000119340.jpg	2025-12-18 14:43:12.854232+03:30	1340	116
1491	order_images/1000119338.jpg	2025-12-18 14:43:19.774478+03:30	1340	116
1492	order_images/1000119440.jpg	2025-12-20 10:49:45.661833+03:30	1341	116
1493	order_images/1000119441.jpg	2025-12-20 11:04:36.749438+03:30	1342	116
1494	order_images/1000119444.jpg	2025-12-20 12:00:31.301306+03:30	1343	116
1495	order_images/1000119443.jpg	2025-12-20 12:11:55.744511+03:30	1343	116
1496	order_images/1000119442.jpg	2025-12-20 12:12:18.040962+03:30	1343	116
1497	order_images/1000119475.jpg	2025-12-20 12:26:33.379881+03:30	1344	116
1498	order_images/1000119476.jpg	2025-12-20 13:34:40.028863+03:30	1346	116
1499	order_images/1000119480.jpg	2025-12-20 13:47:32.708319+03:30	1345	116
1500	order_images/1000119479.jpg	2025-12-20 13:51:24.023528+03:30	1345	116
1501	order_images/1000119478.jpg	2025-12-20 13:51:36.982303+03:30	1345	116
1502	order_images/1000119477.jpg	2025-12-20 13:51:45.965802+03:30	1345	116
1503	order_images/1000119481.jpg	2025-12-20 14:12:42.993873+03:30	1347	116
1504	order_images/1000119519.jpg	2025-12-21 12:58:18.076074+03:30	1348	116
1505	order_images/1000119520.jpg	2025-12-21 13:21:37.967231+03:30	1349	116
1506	order_images/1000119522.jpg	2025-12-21 14:09:47.444239+03:30	1350	116
1507	order_images/1000119521.jpg	2025-12-21 14:10:04.817808+03:30	1350	116
1508	order_images/1000119523.jpg	2025-12-21 14:18:41.416683+03:30	1351	116
1509	order_images/1000119525.jpg	2025-12-21 15:33:54.968811+03:30	1354	116
1510	order_images/1000119524.jpg	2025-12-21 15:34:00.068423+03:30	1354	116
1511	order_images/1000119524_ZmgpC8y.jpg	2025-12-21 15:34:18.039296+03:30	1352	116
1512	order_images/1000119526.jpg	2025-12-21 15:49:48.144752+03:30	1353	116
1513	order_images/1000119527.jpg	2025-12-21 16:34:26.740261+03:30	1356	116
1514	order_images/1000119555.jpg	2025-12-22 12:56:54.577168+03:30	1357	116
1515	order_images/1000119555_kBns2gH.jpg	2025-12-22 12:57:13.994483+03:30	1357	116
1516	order_images/1000119554.jpg	2025-12-22 12:57:35.145244+03:30	1357	116
1517	order_images/1000119556.jpg	2025-12-22 13:58:32.812928+03:30	1358	116
1518	order_images/1000119557.jpg	2025-12-22 14:21:08.084663+03:30	1360	116
1519	order_images/1000119558.jpg	2025-12-22 14:31:17.452004+03:30	1359	116
1520	order_images/1000119559.jpg	2025-12-22 15:41:49.258752+03:30	1361	116
1521	order_images/1000119560.jpg	2025-12-22 15:42:06.743886+03:30	1362	116
1522	order_images/1000119561.jpg	2025-12-22 15:47:16.712075+03:30	1363	116
1523	order_images/1000119566.jpg	2025-12-22 16:46:54.721466+03:30	1364	116
1524	order_images/1000119637.jpg	2025-12-23 11:24:43.42309+03:30	1365	116
1525	order_images/1000119638.jpg	2025-12-23 13:03:01.971455+03:30	1366	116
1526	order_images/1000119641.jpg	2025-12-23 13:52:26.413989+03:30	1367	116
1527	order_images/1000119640.jpg	2025-12-23 13:52:58.848236+03:30	1367	116
1528	order_images/1000119646.jpg	2025-12-23 15:44:03.007184+03:30	1368	116
1529	order_images/1000119657.jpg	2025-12-23 16:42:03.386806+03:30	1372	116
1530	order_images/1000119655.jpg	2025-12-23 16:42:15.728052+03:30	1373	116
1531	order_images/1000119654.jpg	2025-12-23 16:42:20.933112+03:30	1373	116
1532	order_images/1000119656.jpg	2025-12-23 16:42:34.384074+03:30	1371	116
1533	order_images/1000119653.jpg	2025-12-23 16:43:25.338547+03:30	1369	116
1534	order_images/1000119652.jpg	2025-12-23 16:43:33.309516+03:30	1369	116
1535	order_images/1000119659.jpg	2025-12-23 17:10:42.730726+03:30	1370	116
1536	order_images/1000119658.jpg	2025-12-23 17:10:51.113857+03:30	1370	116
1537	order_images/1000119660.jpg	2025-12-23 17:31:52.854919+03:30	1374	116
1538	order_images/1000119661.jpg	2025-12-23 17:42:23.838424+03:30	1375	116
1539	order_images/1000119687.jpg	2025-12-24 11:32:44.937385+03:30	1376	116
1540	order_images/1000119686.jpg	2025-12-24 11:32:54.998595+03:30	1376	116
1541	order_images/1000119695.jpg	2025-12-24 12:51:18.285006+03:30	1377	116
1542	order_images/1000119700.jpg	2025-12-24 15:36:47.431149+03:30	1378	116
1543	order_images/1000119705.jpg	2025-12-24 17:24:50.844728+03:30	1380	116
1544	order_images/1000119706.jpg	2025-12-24 17:52:34.936863+03:30	1379	116
1545	order_images/1000119745.jpg	2025-12-25 10:45:39.550672+03:30	1381	116
1546	order_images/1000119746.jpg	2025-12-25 11:27:04.384094+03:30	1382	116
1547	order_images/1000119748.jpg	2025-12-25 12:30:56.588645+03:30	1383	116
1548	order_images/1000119747.jpg	2025-12-25 12:31:01.682305+03:30	1383	116
1549	order_images/1000119750.jpg	2025-12-25 12:57:12.544597+03:30	1384	116
1550	order_images/1000119749.jpg	2025-12-25 12:57:17.609379+03:30	1384	116
1551	order_images/1000119752.jpg	2025-12-25 13:05:40.757245+03:30	1385	116
1552	order_images/1000119751.jpg	2025-12-25 13:05:52.115493+03:30	1385	116
1553	order_images/1000119757.jpg	2025-12-25 13:27:03.856243+03:30	1388	116
1554	order_images/1000119770.jpg	2025-12-25 13:34:22.225555+03:30	1387	116
1555	order_images/1000119766.jpg	2025-12-25 13:34:25.63875+03:30	1387	116
1556	order_images/1000119774.jpg	2025-12-25 13:37:24.297619+03:30	1386	116
1557	order_images/1000119773.jpg	2025-12-25 13:37:28.526579+03:30	1386	116
1558	order_images/1000119772.jpg	2025-12-25 13:37:32.736564+03:30	1386	116
1559	order_images/1000119776.jpg	2025-12-25 13:57:31.746132+03:30	1391	116
1560	order_images/1000119777.jpg	2025-12-25 13:58:29.119594+03:30	1390	116
1561	order_images/1000119775.jpg	2025-12-25 13:58:54.028463+03:30	1389	116
1562	order_images/1000119782.jpg	2025-12-25 14:31:29.917715+03:30	1393	116
1563	order_images/1000119832.jpg	2025-12-27 14:24:56.972551+03:30	1394	116
1564	order_images/1000119833.jpg	2025-12-27 14:24:59.987217+03:30	1394	116
1565	order_images/1000119831.jpg	2025-12-27 14:25:03.405797+03:30	1394	116
1566	order_images/IMG_20251227_162602.jpg	2025-12-27 16:34:15.453102+03:30	1398	124
1567	order_images/IMG_20251227_162556.jpg	2025-12-27 16:34:49.752147+03:30	1397	124
1568	order_images/IMG_20251227_162550.jpg	2025-12-27 16:35:00.08774+03:30	1397	124
1569	order_images/IMG_20251227_162545.jpg	2025-12-27 16:35:09.697639+03:30	1397	124
1570	order_images/1000119855.jpg	2025-12-27 17:46:30.772468+03:30	1403	116
1571	order_images/1000119855_0BcjV84.jpg	2025-12-27 17:46:47.242651+03:30	1402	116
1572	order_images/1000119857.jpg	2025-12-27 17:51:51.350296+03:30	1403	116
1573	order_images/1000119859.jpg	2025-12-28 11:38:17.522131+03:30	1407	116
1574	order_images/1000119915.jpg	2025-12-28 11:54:12.602272+03:30	1407	116
1575	order_images/1000119918.jpg	2025-12-28 11:54:15.145773+03:30	1407	116
1576	order_images/1000119923.jpg	2025-12-28 15:58:17.163401+03:30	1409	116
1577	order_images/1000119929.jpg	2025-12-28 16:23:46.453239+03:30	1416	116
1578	order_images/1000119932.jpg	2025-12-28 16:24:03.344583+03:30	1415	116
1579	order_images/1000119931.jpg	2025-12-28 16:24:08.017499+03:30	1415	116
1580	order_images/1000119930.jpg	2025-12-28 16:24:13.244673+03:30	1415	116
1581	order_images/1000119928.jpg	2025-12-28 16:24:35.929448+03:30	1412	116
1582	order_images/1000119926.jpg	2025-12-28 16:24:48.628436+03:30	1412	116
1583	order_images/1000119932_N5XoT7K.jpg	2025-12-28 16:25:06.371409+03:30	1412	116
1584	order_images/1000119943.jpg	2025-12-28 16:47:52.622813+03:30	1414	116
1585	order_images/1000119948.jpg	2025-12-28 16:50:32.859274+03:30	1413	116
1586	order_images/1000119949.jpg	2025-12-28 16:54:12.800027+03:30	1408	116
1587	order_images/1000119974.jpg	2025-12-29 11:15:41.825486+03:30	1418	116
1588	order_images/1000119977.jpg	2025-12-29 13:16:48.032643+03:30	1421	116
1589	order_images/1000119979.jpg	2025-12-29 13:18:26.774956+03:30	1422	116
1590	order_images/1000119978.jpg	2025-12-29 13:18:59.577897+03:30	1420	116
1591	order_images/1000120094.jpg	2026-01-04 13:21:16.989666+03:30	1426	116
1592	order_images/1000120095.jpg	2026-01-04 13:31:24.807842+03:30	1424	116
1593	order_images/1000120125.jpg	2026-01-04 15:34:44.120013+03:30	1428	116
1594	order_images/1000120124.jpg	2026-01-04 15:34:49.182424+03:30	1428	116
1595	order_images/1000120123.jpg	2026-01-04 15:34:54.786638+03:30	1428	116
1596	order_images/1000120126.jpg	2026-01-04 16:02:52.224866+03:30	1429	116
1597	order_images/1000120127.jpg	2026-01-04 16:16:30.577952+03:30	1430	116
1598	order_images/1000120170.jpg	2026-01-05 11:41:46.351026+03:30	1427	116
1599	order_images/1000120284.jpg	2026-01-05 12:07:12.429169+03:30	1432	116
1600	order_images/1000120285.jpg	2026-01-05 12:50:50.110022+03:30	1433	116
1601	order_images/1000120286.jpg	2026-01-05 13:02:10.428501+03:30	1434	116
1602	order_images/1000120292.jpg	2026-01-05 16:16:39.707917+03:30	1436	116
1603	order_images/1000120293.jpg	2026-01-05 16:26:52.112672+03:30	1437	116
1604	order_images/1000120327.jpg	2026-01-06 11:50:24.487031+03:30	1439	116
1605	order_images/1000120326.jpg	2026-01-06 11:50:35.649951+03:30	1439	116
1606	order_images/1000120347.jpg	2026-01-07 12:45:52.771187+03:30	1440	116
1607	order_images/1000120366.jpg	2026-01-08 11:53:58.59483+03:30	1441	116
1608	order_images/1000120369.jpg	2026-01-08 14:47:05.599529+03:30	1442	116
1609	order_images/1000120559.jpg	2026-01-18 14:51:09.363906+03:30	1444	116
1610	order_images/1000120562.jpg	2026-01-18 15:26:31.043603+03:30	1445	116
1611	order_images/1000120558.jpg	2026-01-18 15:50:26.896074+03:30	1446	116
1612	order_images/1000120564.jpg	2026-01-18 16:46:35.688857+03:30	1447	116
1613	order_images/1000120607.jpg	2026-01-19 14:35:06.539658+03:30	1448	116
1614	order_images/IMG_20260120_123425.jpg	2026-01-20 12:35:57.864277+03:30	1449	124
1615	order_images/IMG_20260120_123412.jpg	2026-01-20 14:48:37.203446+03:30	1449	124
1616	order_images/IMG_20260120_163014.jpg	2026-01-20 16:39:35.838761+03:30	1450	124
1617	order_images/1000120660.jpg	2026-01-21 13:21:15.032212+03:30	1451	116
1618	order_images/1000120662.jpg	2026-01-21 13:32:24.223709+03:30	1452	116
1619	order_images/1000120661.jpg	2026-01-21 13:42:31.912843+03:30	1453	116
1620	order_images/1000120665.jpg	2026-01-21 14:40:59.321506+03:30	1454	116
1621	order_images/1000120664.jpg	2026-01-21 14:41:04.913208+03:30	1454	116
1622	order_images/1000120666.jpg	2026-01-21 15:45:13.71838+03:30	1455	116
1623	order_images/1000120708.jpg	2026-01-24 14:29:44.787863+03:30	1457	116
1624	order_images/1000120711.jpg	2026-01-24 16:52:08.767074+03:30	1458	116
1625	order_images/1000120710.jpg	2026-01-24 18:56:50.634463+03:30	1460	116
1626	order_images/1000120721.jpg	2026-01-25 13:53:41.036424+03:30	1462	116
1627	order_images/1000120720.jpg	2026-01-25 13:53:44.828425+03:30	1462	116
1628	order_images/IMG_20260125_135553_374.jpg	2026-01-25 13:57:28.109328+03:30	1461	124
1629	order_images/1000120722.jpg	2026-01-25 14:01:43.742632+03:30	1463	116
1630	order_images/1000120723.jpg	2026-01-25 14:01:55.39394+03:30	1464	116
1631	order_images/1000120725.jpg	2026-01-25 14:38:36.167176+03:30	1465	116
1632	order_images/1000120726.jpg	2026-01-25 15:10:33.091292+03:30	1466	116
1633	order_images/1000120727.jpg	2026-01-25 15:27:09.236676+03:30	1467	116
1634	order_images/1000120733.jpg	2026-01-26 14:06:41.076132+03:30	1468	116
1635	order_images/1000120734.jpg	2026-01-26 14:17:00.063346+03:30	1469	116
1636	order_images/1000120738.jpg	2026-01-26 14:38:40.496217+03:30	1470	116
1637	order_images/1000120737.jpg	2026-01-26 14:38:50.299569+03:30	1470	116
1638	order_images/1000120736.jpg	2026-01-26 14:39:00.757119+03:30	1470	116
1639	order_images/1000120735.jpg	2026-01-26 14:39:07.953431+03:30	1470	116
1640	order_images/1000120739.jpg	2026-01-26 14:41:04.118936+03:30	1471	116
1641	order_images/1000120741.jpg	2026-01-26 17:42:40.702937+03:30	1472	116
1642	order_images/1000120761.jpg	2026-01-27 11:43:11.333893+03:30	1473	116
1643	order_images/1000120764.jpg	2026-01-27 12:23:14.184973+03:30	1474	116
1644	order_images/1000120763.jpg	2026-01-27 12:23:28.565863+03:30	1474	116
1645	order_images/1000120762.jpg	2026-01-27 12:23:41.783255+03:30	1474	116
1646	order_images/1000120766.jpg	2026-01-27 13:26:20.657967+03:30	1475	116
1647	order_images/1000120778.jpg	2026-01-27 17:02:21.717875+03:30	1476	116
1648	order_images/1000120777.jpg	2026-01-27 17:02:32.210271+03:30	1476	116
1649	order_images/1000120776.jpg	2026-01-27 17:02:43.799449+03:30	1476	116
1650	order_images/1000120775.jpg	2026-01-27 17:13:24.746468+03:30	1476	116
1651	order_images/1000120774.jpg	2026-01-27 17:14:59.221541+03:30	1476	116
1652	order_images/1000120773.jpg	2026-01-27 17:15:06.168895+03:30	1476	116
1653	order_images/1000120791.jpg	2026-01-28 12:46:02.070533+03:30	1477	116
1654	order_images/1000120794.jpg	2026-01-28 14:13:27.363065+03:30	1478	116
1655	order_images/1000120796.jpg	2026-01-28 14:40:32.346314+03:30	1481	116
1656	order_images/1000120795.jpg	2026-01-28 14:40:42.351731+03:30	1481	116
1657	order_images/1000120800.jpg	2026-01-28 14:41:02.335945+03:30	1480	116
1658	order_images/1000120799.jpg	2026-01-28 14:41:10.126988+03:30	1480	116
1659	order_images/1000120798.jpg	2026-01-28 14:41:20.736026+03:30	1480	116
1660	order_images/1000120797.jpg	2026-01-28 14:49:06.503144+03:30	1480	116
1661	order_images/1000120824.jpg	2026-01-28 17:50:27.783778+03:30	1482	116
1662	order_images/1000120823.jpg	2026-01-28 17:50:37.90465+03:30	1482	116
1663	order_images/1000120822.jpg	2026-01-28 17:50:47.830141+03:30	1482	116
1664	order_images/1000120821.jpg	2026-01-28 17:50:57.200899+03:30	1482	116
1665	order_images/1000120820.jpg	2026-01-28 17:51:07.666049+03:30	1482	116
1666	order_images/1000120819.jpg	2026-01-28 17:51:18.940276+03:30	1482	116
1667	order_images/1000120818.jpg	2026-01-28 17:51:28.093218+03:30	1482	116
1668	order_images/1000120817.jpg	2026-01-28 17:51:35.676865+03:30	1482	116
1669	order_images/1000120816.jpg	2026-01-28 17:51:43.70186+03:30	1482	116
1670	order_images/1000120815.jpg	2026-01-28 17:51:52.715308+03:30	1482	116
1671	order_images/1000120814.jpg	2026-01-28 17:52:01.603418+03:30	1482	116
1672	order_images/1000120813.jpg	2026-01-28 17:52:17.600035+03:30	1482	116
1673	order_images/1000120812.jpg	2026-01-28 17:52:30.896983+03:30	1482	116
1674	order_images/1000120812_PcwAFqH.jpg	2026-01-28 17:53:17.389386+03:30	1482	116
1675	order_images/1000120810.jpg	2026-01-28 17:53:30.151967+03:30	1482	116
1676	order_images/1000120834.jpg	2026-01-29 11:33:59.633257+03:30	1483	116
1677	order_images/1000120835.jpg	2026-01-29 11:34:16.180533+03:30	1484	116
1678	order_images/1000120839.jpg	2026-01-29 12:36:28.832364+03:30	1485	116
1679	order_images/1000120838.jpg	2026-01-29 12:39:00.378979+03:30	1486	116
1680	order_images/1000120840.jpg	2026-01-29 12:46:13.470225+03:30	1487	116
1681	order_images/1000120842.jpg	2026-01-29 13:18:14.838416+03:30	1490	116
1682	order_images/1000120841.jpg	2026-01-29 13:18:20.732303+03:30	1490	116
1683	order_images/1000120843.jpg	2026-01-29 13:50:05.707524+03:30	1495	116
1684	order_images/1000120844.jpg	2026-01-29 13:50:34.547567+03:30	1493	116
1685	order_images/1000120845.jpg	2026-01-29 14:02:28.53672+03:30	1496	116
1686	order_images/1000120847.jpg	2026-01-29 14:10:51.707131+03:30	1497	116
1687	order_images/1000120848.jpg	2026-01-29 14:11:18.918807+03:30	1489	116
1688	order_images/1000120850.jpg	2026-01-29 14:36:30.555341+03:30	1492	116
1689	order_images/1000120849.jpg	2026-01-29 14:36:41.921199+03:30	1491	116
1690	order_images/1000120907.jpg	2026-01-31 12:00:52.465305+03:30	1498	116
1691	order_images/1000120906.jpg	2026-01-31 12:02:16.849547+03:30	1498	116
1692	order_images/1000120905.jpg	2026-01-31 12:02:26.292298+03:30	1498	116
1693	order_images/1000120908.jpg	2026-01-31 13:13:54.530254+03:30	1499	116
1694	order_images/1000120914.jpg	2026-01-31 14:07:11.943646+03:30	1500	116
1695	order_images/1000120913.jpg	2026-01-31 14:07:41.101326+03:30	1500	116
1696	order_images/1000120912.jpg	2026-01-31 14:07:48.2291+03:30	1500	116
1697	order_images/1000120911.jpg	2026-01-31 14:07:56.603436+03:30	1500	116
1698	order_images/1000120922.jpg	2026-01-31 14:58:54.466913+03:30	1502	116
1699	order_images/1000120921.jpg	2026-01-31 14:59:06.572001+03:30	1501	116
1700	order_images/1000120920.jpg	2026-01-31 14:59:11.279023+03:30	1501	116
1701	order_images/1000120926.jpg	2026-01-31 17:46:08.865043+03:30	1503	116
1702	order_images/1000120925.jpg	2026-01-31 17:46:15.433946+03:30	1503	116
1703	order_images/1000120924.jpg	2026-01-31 17:46:21.880897+03:30	1503	116
1704	order_images/1000120923.jpg	2026-01-31 17:46:27.509959+03:30	1503	116
1705	order_images/1000121208.jpg	2026-02-01 14:48:30.196202+03:30	1505	116
1706	order_images/1000121207.jpg	2026-02-01 14:48:38.141447+03:30	1505	116
1707	order_images/1000121206.jpg	2026-02-01 14:48:46.372807+03:30	1505	116
1708	order_images/1000121205.jpg	2026-02-01 14:48:55.258744+03:30	1505	116
1709	order_images/1000121204.jpg	2026-02-01 14:49:09.071462+03:30	1505	116
1710	order_images/1000121203.jpg	2026-02-01 14:58:46.936515+03:30	1505	116
1711	order_images/1000121211.jpg	2026-02-01 15:01:07.574864+03:30	1504	116
1712	order_images/1000121210.jpg	2026-02-01 15:05:51.666184+03:30	1504	116
1713	order_images/1000121209.jpg	2026-02-01 15:05:59.133797+03:30	1504	116
1714	order_images/1000121212.jpg	2026-02-01 15:26:41.964383+03:30	1506	116
1715	order_images/1000121214.jpg	2026-02-01 16:26:00.297559+03:30	1508	116
1716	order_images/1000121213.jpg	2026-02-01 16:26:15.191978+03:30	1507	116
1717	order_images/1000121221.jpg	2026-02-01 17:37:42.730453+03:30	1509	116
1718	order_images/1000120564_9i0k2J3.jpg	2026-02-01 17:59:53.575667+03:30	1510	116
1719	order_images/1000121233.jpg	2026-02-02 11:33:05.819567+03:30	1511	116
1720	order_images/1000121232.jpg	2026-02-02 11:33:14.862759+03:30	1511	116
1721	order_images/1000121231.jpg	2026-02-02 11:33:22.308369+03:30	1511	116
1722	order_images/1000121230.jpg	2026-02-02 11:33:28.348582+03:30	1511	116
1723	order_images/1000121229.jpg	2026-02-02 11:33:33.512368+03:30	1511	116
1724	order_images/1000121240.jpg	2026-02-02 13:38:45.092431+03:30	1514	116
1725	order_images/1000121238.jpg	2026-02-02 13:41:22.723102+03:30	1514	116
1726	order_images/1000121237.jpg	2026-02-02 13:41:34.891418+03:30	1514	116
1727	order_images/1000121236.jpg	2026-02-02 13:42:04.881535+03:30	1514	116
1728	order_images/1000121235.jpg	2026-02-02 13:42:32.553388+03:30	1514	116
1729	order_images/1000121241.jpg	2026-02-02 13:43:27.997948+03:30	1512	116
1730	order_images/1000121239.jpg	2026-02-02 13:44:55.894136+03:30	1513	116
1731	order_images/1000121246.jpg	2026-02-02 15:32:47.651589+03:30	1516	116
1732	order_images/1000121245.jpg	2026-02-02 15:32:57.96213+03:30	1516	116
1733	order_images/1000121242.jpg	2026-02-02 15:33:13.10298+03:30	1515	116
1734	order_images/1000121247.jpg	2026-02-02 16:46:29.367608+03:30	1517	116
1735	order_images/1000121256.jpg	2026-02-02 17:41:48.307732+03:30	1519	116
1736	order_images/1000121255.jpg	2026-02-02 17:41:57.501835+03:30	1519	116
1737	order_images/1000121254.jpg	2026-02-02 17:42:05.109981+03:30	1519	116
1738	order_images/1000121253.jpg	2026-02-02 17:42:12.592484+03:30	1519	116
1739	order_images/1000121252.jpg	2026-02-02 17:42:18.936782+03:30	1519	116
1740	order_images/1000121251.jpg	2026-02-02 17:42:27.516292+03:30	1519	116
1741	order_images/1000121261.jpg	2026-02-02 17:55:30.812478+03:30	1518	116
1742	order_images/1000121268.jpg	2026-02-03 13:27:32.977667+03:30	1521	116
1743	order_images/1000121270.jpg	2026-02-03 13:43:37.781606+03:30	1520	116
1744	order_images/1000121271.jpg	2026-02-03 16:00:49.383983+03:30	1522	116
1745	order_images/1000121277.jpg	2026-02-03 17:17:21.621201+03:30	1523	116
1746	order_images/1000121276.jpg	2026-02-03 17:17:28.387077+03:30	1523	116
1747	order_images/1000121275.jpg	2026-02-03 17:17:35.821803+03:30	1523	116
1748	order_images/1000121274.jpg	2026-02-03 17:17:45.79664+03:30	1523	116
1749	order_images/1000121273.jpg	2026-02-03 17:18:02.586295+03:30	1523	116
1750	order_images/1000121272.jpg	2026-02-03 17:18:09.933555+03:30	1523	116
1751	order_images/1000121289.jpg	2026-02-03 17:28:35.468452+03:30	1524	116
1752	order_images/1000121288.jpg	2026-02-03 17:28:40.777509+03:30	1524	116
1753	order_images/1000121287.jpg	2026-02-03 17:28:46.799839+03:30	1524	116
1754	order_images/1000121281.jpg	2026-02-03 17:28:55.757047+03:30	1524	116
1755	order_images/1000121280.jpg	2026-02-03 17:29:02.28838+03:30	1524	116
1756	order_images/1000121295.jpg	2026-02-03 17:48:34.566201+03:30	1525	116
1757	order_images/1000121396.jpg	2026-02-05 11:03:54.92916+03:30	1526	116
1758	order_images/1000121397.jpg	2026-02-05 12:19:59.22287+03:30	1527	116
1759	order_images/1000121398.jpg	2026-02-05 12:20:12.326812+03:30	1528	116
1760	order_images/1000121405.jpg	2026-02-05 14:18:14.5834+03:30	1531	116
1761	order_images/1000121404.jpg	2026-02-05 14:18:23.269499+03:30	1531	116
1762	order_images/1000121403.jpg	2026-02-05 14:18:33.072454+03:30	1531	116
1763	order_images/1000121401.jpg	2026-02-05 14:18:40.130372+03:30	1531	116
1764	order_images/1000121400.jpg	2026-02-05 14:18:55.373473+03:30	1531	116
1765	order_images/1000121402.jpg	2026-02-05 14:22:09.214717+03:30	1530	116
1766	order_images/1000121399.jpg	2026-02-05 14:22:16.326682+03:30	1530	116
1767	order_images/1000121408.jpg	2026-02-05 14:31:45.688777+03:30	1532	116
1768	order_images/1000121406.jpg	2026-02-05 14:31:50.81494+03:30	1532	116
1769	order_images/1000121409.jpg	2026-02-05 14:32:04.964101+03:30	1529	116
1770	order_images/1000121407.jpg	2026-02-05 14:32:12.45938+03:30	1529	116
1771	order_images/1000121541.jpg	2026-02-07 14:26:23.793502+03:30	1536	116
1772	order_images/1000121540.jpg	2026-02-07 14:26:34.164718+03:30	1536	116
1773	order_images/1000121539.jpg	2026-02-07 14:26:45.299156+03:30	1536	116
1774	order_images/1000121538.jpg	2026-02-07 14:26:53.652241+03:30	1536	116
1775	order_images/1000121537.jpg	2026-02-07 14:27:03.284395+03:30	1536	116
1776	order_images/1000121536.jpg	2026-02-07 14:27:33.984129+03:30	1535	116
1777	order_images/1000121535.jpg	2026-02-07 14:27:46.232877+03:30	1535	116
1778	order_images/1000121534.jpg	2026-02-07 14:28:13.932169+03:30	1535	116
1779	order_images/1000121533.jpg	2026-02-07 14:28:41.36937+03:30	1534	116
1780	order_images/1000121532.jpg	2026-02-07 14:28:52.943331+03:30	1534	116
1781	order_images/1000121531.jpg	2026-02-07 14:29:04.897955+03:30	1534	116
1782	order_images/1000121530.jpg	2026-02-07 14:29:19.331306+03:30	1534	116
1783	order_images/1000121543.jpg	2026-02-07 14:52:57.893659+03:30	1537	116
1784	order_images/1000121542.jpg	2026-02-07 14:53:10.28968+03:30	1537	116
1785	order_images/1000121546.jpg	2026-02-07 15:06:44.922046+03:30	1538	116
1786	order_images/1000121559.jpg	2026-02-07 16:06:44.309347+03:30	1543	116
1787	order_images/1000121558.jpg	2026-02-07 16:06:50.126107+03:30	1543	116
1788	order_images/1000121557.jpg	2026-02-07 16:06:55.845339+03:30	1543	116
1789	order_images/1000121556.jpg	2026-02-07 16:07:02.912275+03:30	1543	116
1790	order_images/1000121555.jpg	2026-02-07 16:07:09.389253+03:30	1543	116
1791	order_images/1000121554.jpg	2026-02-07 16:07:23.019576+03:30	1543	116
1792	order_images/1000121553.jpg	2026-02-07 16:07:32.479771+03:30	1543	116
1793	order_images/1000121550.jpg	2026-02-07 16:08:15.098725+03:30	1542	116
1794	order_images/1000121549.jpg	2026-02-07 16:08:23.8522+03:30	1542	116
1795	order_images/1000121552.jpg	2026-02-07 16:09:14.380167+03:30	1540	116
1796	order_images/1000121551.jpg	2026-02-07 16:09:27.961011+03:30	1540	116
1797	order_images/1000121561.jpg	2026-02-07 16:20:16.741851+03:30	1544	116
1798	order_images/1000121576.jpg	2026-02-07 17:13:29.779708+03:30	1546	116
1799	order_images/1000121575.jpg	2026-02-07 17:13:44.146694+03:30	1545	116
1800	order_images/1000121747.jpg	2026-02-08 10:08:50.300598+03:30	1548	116
1801	order_images/1000121746.jpg	2026-02-08 10:08:55.085982+03:30	1548	116
1802	order_images/1000121579.jpg	2026-02-08 10:09:13.2029+03:30	1548	116
1803	order_images/1000121750.jpg	2026-02-08 10:10:59.416012+03:30	1547	116
1804	order_images/1000121751.jpg	2026-02-08 10:11:04.146955+03:30	1547	116
1805	order_images/1000121752.jpg	2026-02-08 10:11:09.541997+03:30	1547	116
1806	order_images/1000121753.jpg	2026-02-08 10:11:14.762129+03:30	1547	116
1807	order_images/1000121754.jpg	2026-02-08 10:11:18.508029+03:30	1547	116
1808	order_images/1000121755.jpg	2026-02-08 10:11:25.02764+03:30	1547	116
1809	order_images/1000121756.jpg	2026-02-08 10:11:29.972067+03:30	1547	116
1810	order_images/1000121757.jpg	2026-02-08 10:11:36.766736+03:30	1547	116
1811	order_images/1000121758.jpg	2026-02-08 10:11:46.364823+03:30	1547	116
1812	order_images/1000121759.jpg	2026-02-08 10:11:51.919239+03:30	1547	116
1813	order_images/1000121760.jpg	2026-02-08 10:12:00.17703+03:30	1547	116
1814	order_images/1000121761.jpg	2026-02-08 10:12:06.608927+03:30	1547	116
1815	order_images/1000121749.jpg	2026-02-08 10:12:17.020008+03:30	1547	116
1816	order_images/1000121748.jpg	2026-02-08 10:12:37.349269+03:30	1547	116
1817	order_images/1000121870.jpg	2026-02-08 11:36:38.887499+03:30	1550	116
1818	order_images/1000121869.jpg	2026-02-08 11:36:49.668744+03:30	1550	116
1819	order_images/1000121867.jpg	2026-02-08 11:37:18.613847+03:30	1549	116
1820	order_images/1000121886.jpg	2026-02-08 13:13:54.015297+03:30	1553	116
1821	order_images/1000121888.jpg	2026-02-08 13:35:07.397922+03:30	1555	116
1822	order_images/1000121887.jpg	2026-02-08 13:35:12.360238+03:30	1555	116
1823	order_images/1000121889.jpg	2026-02-08 13:47:45.092026+03:30	1554	116
1824	order_images/1000121898.jpg	2026-02-08 14:41:05.357924+03:30	1556	116
1825	order_images/1000121897.jpg	2026-02-08 14:41:14.708513+03:30	1556	116
1826	order_images/1000121896.jpg	2026-02-08 14:41:54.255925+03:30	1551	116
1827	order_images/1000121895.jpg	2026-02-08 14:42:01.463564+03:30	1551	116
1828	order_images/1000121899.jpg	2026-02-08 14:59:31.513358+03:30	1557	116
1829	order_images/1000121900.jpg	2026-02-08 15:44:50.023941+03:30	1559	116
1830	order_images/1000121906.jpg	2026-02-08 15:53:54.383636+03:30	1558	116
1831	order_images/1000121914.jpg	2026-02-08 17:05:51.66829+03:30	1561	116
1832	order_images/1000121992.jpg	2026-02-09 11:30:43.774111+03:30	1563	116
1833	order_images/1000121996.jpg	2026-02-09 12:04:56.446556+03:30	1564	116
1834	order_images/1000121995.jpg	2026-02-09 12:05:05.634933+03:30	1564	116
1835	order_images/1000121994.jpg	2026-02-09 12:05:55.126538+03:30	1562	116
1836	order_images/1000121999.jpg	2026-02-09 14:07:14.693945+03:30	1566	116
1837	order_images/1000121998.jpg	2026-02-09 14:08:21.306217+03:30	1565	116
1838	order_images/1000122012.jpg	2026-02-09 15:49:56.665569+03:30	1570	116
1839	order_images/1000122011.jpg	2026-02-09 15:50:08.679097+03:30	1570	116
1840	order_images/1000122014.jpg	2026-02-09 15:50:38.224433+03:30	1569	116
1841	order_images/1000122013.jpg	2026-02-09 15:50:46.602671+03:30	1569	116
1842	order_images/1000122009.jpg	2026-02-09 15:51:17.998431+03:30	1560	116
1843	order_images/1000122015.jpg	2026-02-09 16:39:04.630677+03:30	1571	116
1844	order_images/1000122017.jpg	2026-02-09 16:39:43.97504+03:30	1568	116
1845	order_images/1000122025.jpg	2026-02-09 16:56:56.199616+03:30	1575	116
1846	order_images/1000122024.jpg	2026-02-09 17:14:22.134307+03:30	1576	116
1847	order_images/1000122023.jpg	2026-02-09 17:14:30.218113+03:30	1576	116
1848	order_images/1000122022.jpg	2026-02-09 17:14:41.669338+03:30	1576	116
1849	order_images/1000122021.jpg	2026-02-09 17:15:09.941527+03:30	1574	116
1850	order_images/1000122020.jpg	2026-02-09 17:15:51.446084+03:30	1573	116
1851	order_images/1000122019.jpg	2026-02-09 17:16:03.418551+03:30	1572	116
1852	order_images/1000122038.jpg	2026-02-09 19:39:40.039766+03:30	1577	116
1853	order_images/1000122037.jpg	2026-02-09 19:39:45.641116+03:30	1577	116
1854	order_images/1000122036.jpg	2026-02-09 19:39:53.75505+03:30	1577	116
1855	order_images/1000122035.jpg	2026-02-09 19:40:01.460139+03:30	1577	116
1856	order_images/1000122034.jpg	2026-02-09 19:40:07.96511+03:30	1577	116
1857	order_images/1000122033.jpg	2026-02-09 19:40:19.800146+03:30	1577	116
1858	order_images/1000122031.jpg	2026-02-09 19:40:27.008607+03:30	1577	116
1859	order_images/1000122029.jpg	2026-02-09 19:40:48.150063+03:30	1577	116
1860	order_images/1000122030.jpg	2026-02-09 19:40:58.35579+03:30	1577	116
1861	order_images/1000122027.jpg	2026-02-09 19:41:11.746868+03:30	1577	116
1862	order_images/1000122094.jpg	2026-02-10 14:45:00.652387+03:30	1578	116
1863	order_images/1000122093.jpg	2026-02-10 14:45:06.9349+03:30	1578	116
1864	order_images/1000122096.jpg	2026-02-10 15:24:21.598186+03:30	1581	116
1865	order_images/1000122095.jpg	2026-02-10 15:31:46.984436+03:30	1581	116
1866	order_images/1000122098.jpg	2026-02-10 15:32:05.700399+03:30	1579	116
1867	order_images/1000122097.jpg	2026-02-10 15:32:50.614598+03:30	1580	116
1868	order_images/1000122105.jpg	2026-02-10 16:20:00.084043+03:30	1584	116
1869	order_images/1000122103.jpg	2026-02-10 16:54:46.562265+03:30	1582	116
1870	order_images/1000122120.jpg	2026-02-12 11:59:24.26619+03:30	1585	116
1871	order_images/1000122121.jpg	2026-02-12 13:22:18.570875+03:30	1586	116
1872	order_images/1000122239.jpg	2026-02-14 10:58:13.055831+03:30	1592	116
1873	order_images/1000122240.jpg	2026-02-14 13:39:49.452816+03:30	1593	116
1874	order_images/1000122241.jpg	2026-02-14 14:01:57.707993+03:30	1594	116
1875	order_images/1000122516.jpg	2026-02-14 15:44:47.772486+03:30	1595	116
1876	order_images/1000122515.jpg	2026-02-14 15:45:02.1648+03:30	1595	116
1877	order_images/1000122534.jpg	2026-02-14 16:17:07.624839+03:30	1597	116
1878	order_images/1000122533.jpg	2026-02-14 16:17:20.436414+03:30	1597	116
1879	order_images/1000122532.jpg	2026-02-14 16:17:38.998038+03:30	1597	116
1880	order_images/1000122530.jpg	2026-02-14 16:18:05.627548+03:30	1596	116
1881	order_images/1000122531.jpg	2026-02-14 16:18:35.555936+03:30	1591	116
1882	order_images/1000122536.jpg	2026-02-14 17:48:13.547861+03:30	1601	116
1883	order_images/1000122535.jpg	2026-02-14 17:49:25.483925+03:30	1600	116
1884	order_images/1000122537.jpg	2026-02-14 17:52:07.987044+03:30	1598	116
1885	order_images/1000122550.jpg	2026-02-14 18:04:22.18077+03:30	1602	116
1886	order_images/1000122549.jpg	2026-02-14 18:04:31.93878+03:30	1602	116
1887	order_images/1000122548.jpg	2026-02-14 18:04:55.425978+03:30	1602	116
1888	order_images/1000122547.jpg	2026-02-14 18:06:09.46061+03:30	1602	116
1889	order_images/1000122546.jpg	2026-02-14 18:06:16.421914+03:30	1602	116
1890	order_images/1000122545.jpg	2026-02-14 18:06:45.178279+03:30	1602	116
1891	order_images/1000122544.jpg	2026-02-14 18:07:04.664161+03:30	1602	116
1892	order_images/1000122543.jpg	2026-02-14 18:07:44.874465+03:30	1602	116
1893	order_images/1000122542.jpg	2026-02-14 18:08:04.497357+03:30	1602	116
1894	order_images/1000122541.jpg	2026-02-14 18:08:27.293471+03:30	1602	116
1895	order_images/1000122540.jpg	2026-02-14 18:08:44.845842+03:30	1602	116
1896	order_images/1000122553.jpg	2026-02-14 18:31:39.079318+03:30	1599	116
1897	order_images/1000122552.jpg	2026-02-14 18:31:45.830842+03:30	1599	116
1898	order_images/1000122551.jpg	2026-02-14 18:31:52.826163+03:30	1599	116
1899	order_images/1000122844.jpg	2026-02-15 16:03:35.553464+03:30	1603	116
1900	order_images/1000122843.jpg	2026-02-15 16:04:06.646445+03:30	1603	116
1901	order_images/1000122845.jpg	2026-02-15 16:04:29.994613+03:30	1604	116
1902	order_images/1000122850.jpg	2026-02-15 16:52:52.172171+03:30	1605	116
1903	order_images/1000122849.jpg	2026-02-15 17:11:15.391497+03:30	1605	116
1904	order_images/1000122847.jpg	2026-02-15 17:11:24.561093+03:30	1605	116
1905	order_images/1000122846.jpg	2026-02-15 17:11:32.078513+03:30	1605	116
1906	order_images/1000122926.jpg	2026-02-16 13:39:28.853878+03:30	1606	116
1907	order_images/1000122925.jpg	2026-02-16 13:39:36.803969+03:30	1606	116
1908	order_images/1000122924.jpg	2026-02-16 13:39:48.146828+03:30	1606	116
1909	order_images/1000123052.jpg	2026-02-16 14:56:53.793524+03:30	1607	116
1910	order_images/1000123079.jpg	2026-02-16 15:41:17.971102+03:30	1609	116
1911	order_images/1000123078.jpg	2026-02-16 15:41:25.045637+03:30	1609	116
1912	order_images/1000123080.jpg	2026-02-16 15:42:09.771471+03:30	1608	116
1913	order_images/1000123085.jpg	2026-02-16 17:11:55.922568+03:30	1613	116
1914	order_images/1000123099.jpg	2026-02-16 17:12:21.290829+03:30	1610	116
1915	order_images/1000123098.jpg	2026-02-16 17:12:26.136071+03:30	1610	116
1916	order_images/1000123097.jpg	2026-02-16 17:12:31.107908+03:30	1610	116
1917	order_images/1000123096.jpg	2026-02-16 17:12:35.875192+03:30	1610	116
1918	order_images/1000123095.jpg	2026-02-16 17:12:40.510625+03:30	1610	116
1919	order_images/1000123094.jpg	2026-02-16 17:12:45.677649+03:30	1610	116
1920	order_images/1000123093.jpg	2026-02-16 17:12:51.149352+03:30	1610	116
1921	order_images/1000123092.jpg	2026-02-16 17:12:57.727312+03:30	1610	116
1922	order_images/1000123091.jpg	2026-02-16 17:13:03.906697+03:30	1610	116
1923	order_images/1000123090.jpg	2026-02-16 17:13:24.510911+03:30	1610	116
1924	order_images/1000123089.jpg	2026-02-16 17:13:34.159191+03:30	1610	116
1925	order_images/1000123088.jpg	2026-02-16 17:13:45.611041+03:30	1610	116
1926	order_images/1000123087.jpg	2026-02-16 17:13:55.35686+03:30	1610	116
1927	order_images/1000123086.jpg	2026-02-16 17:14:03.079265+03:30	1610	116
1928	order_images/1000123106.jpg	2026-02-16 18:44:36.377172+03:30	1612	116
1929	order_images/1000123105.jpg	2026-02-16 18:44:40.697204+03:30	1612	116
1930	order_images/1000123104.jpg	2026-02-16 18:44:47.055643+03:30	1612	116
1931	order_images/1000123140.jpg	2026-02-17 11:40:02.399051+03:30	1615	116
1932	order_images/1000123139.jpg	2026-02-17 11:40:08.810304+03:30	1615	116
1933	order_images/1000123148.jpg	2026-02-17 14:36:23.236732+03:30	1616	116
1934	order_images/1000123147.jpg	2026-02-17 14:36:56.768473+03:30	1616	116
1935	order_images/1000123153.jpg	2026-02-17 15:09:45.572859+03:30	1618	116
1936	order_images/1000123154.jpg	2026-02-17 15:14:04.059336+03:30	1620	116
1937	order_images/1000123155.jpg	2026-02-17 15:21:06.082318+03:30	1617	116
1938	order_images/1000123160.jpg	2026-02-17 16:19:35.506326+03:30	1619	116
1939	order_images/1000123162.jpg	2026-02-17 16:20:04.877896+03:30	1624	116
1940	order_images/1000123161.jpg	2026-02-17 16:20:25.868606+03:30	1623	116
1941	order_images/1000123163.jpg	2026-02-17 16:26:45.073839+03:30	1625	116
1942	order_images/1000123163_CcAVCHP.jpg	2026-02-17 16:34:45.615659+03:30	1626	116
1943	order_images/1000123176.jpg	2026-02-17 17:51:02.68741+03:30	1627	116
1944	order_images/1000123174.jpg	2026-02-17 17:51:52.836297+03:30	1622	116
1945	order_images/1000123175.jpg	2026-02-17 17:53:01.073877+03:30	1621	116
1946	order_images/1000123185.jpg	2026-02-17 18:14:05.44393+03:30	1628	116
1947	order_images/1000123183.jpg	2026-02-17 18:14:12.918301+03:30	1628	116
1948	order_images/1000123200.jpg	2026-02-18 10:54:54.290177+03:30	1630	116
1949	order_images/1000123199.jpg	2026-02-18 10:55:08.307936+03:30	1630	116
1950	order_images/1000123262.jpg	2026-02-18 15:48:37.00832+03:30	1631	116
1951	order_images/1000123267.jpg	2026-02-18 16:35:44.660472+03:30	1635	116
1952	order_images/1000123266.jpg	2026-02-18 16:35:50.940726+03:30	1635	116
1953	order_images/1000123265.jpg	2026-02-18 16:36:00.210373+03:30	1635	116
1954	order_images/1000123277.jpg	2026-02-18 16:36:35.785308+03:30	1636	116
1955	order_images/1000123276.jpg	2026-02-18 16:36:41.031695+03:30	1636	116
1956	order_images/1000123275.jpg	2026-02-18 16:36:47.923617+03:30	1636	116
1957	order_images/1000123274.jpg	2026-02-18 16:36:53.650769+03:30	1636	116
1958	order_images/1000123273.jpg	2026-02-18 16:36:59.40137+03:30	1636	116
1959	order_images/1000123272.jpg	2026-02-18 16:37:11.539198+03:30	1636	116
1960	order_images/1000123271.jpg	2026-02-18 16:37:21.364093+03:30	1636	116
1961	order_images/1000123270.jpg	2026-02-18 16:37:32.324279+03:30	1636	116
1962	order_images/1000123285.jpg	2026-02-18 16:38:09.852663+03:30	1634	116
1963	order_images/1000123284.jpg	2026-02-18 16:38:21.163066+03:30	1634	116
1964	order_images/1000123283.jpg	2026-02-18 16:38:32.267722+03:30	1634	116
1965	order_images/1000123282.jpg	2026-02-18 16:38:43.444797+03:30	1634	116
1966	order_images/1000123281.jpg	2026-02-18 16:38:55.782838+03:30	1634	116
1967	order_images/1000123279.jpg	2026-02-18 16:39:05.702463+03:30	1634	116
1968	order_images/1000123278.jpg	2026-02-18 16:39:15.263814+03:30	1634	116
1969	order_images/1000123286.jpg	2026-02-18 16:44:13.049417+03:30	1637	116
1970	order_images/1000123288.jpg	2026-02-18 17:01:51.279648+03:30	1633	116
1971	order_images/1000123289.jpg	2026-02-18 17:02:30.081141+03:30	1632	116
1972	order_images/1000123287.jpg	2026-02-18 17:02:37.534617+03:30	1632	116
1973	order_images/1000123293.jpg	2026-02-18 17:07:45.609254+03:30	1638	116
1974	order_images/1000123292.jpg	2026-02-18 17:07:56.524263+03:30	1638	116
1975	order_images/1000123291.jpg	2026-02-18 17:08:04.148996+03:30	1638	116
1976	order_images/1000123310.jpg	2026-02-19 11:58:40.571578+03:30	1640	116
1977	order_images/1000123311.jpg	2026-02-19 12:27:00.637277+03:30	1641	116
1978	order_images/1000123317.jpg	2026-02-19 13:45:04.159424+03:30	1643	116
1979	order_images/1000123316.jpg	2026-02-19 13:45:10.635398+03:30	1643	116
1980	order_images/1000123315.jpg	2026-02-19 13:45:44.062333+03:30	1642	116
1981	order_images/1000123314.jpg	2026-02-19 13:46:21.143713+03:30	1639	116
1982	order_images/1000123313.jpg	2026-02-19 13:46:27.649815+03:30	1639	116
1983	order_images/1000123319.jpg	2026-02-19 13:58:17.85268+03:30	1644	116
1984	order_images/1000123650.jpg	2026-02-21 13:39:55.481135+03:30	1648	116
1985	order_images/1000123649.jpg	2026-02-21 13:40:06.151126+03:30	1648	116
1986	order_images/1000123653.jpg	2026-02-21 14:01:58.540655+03:30	1647	116
1987	order_images/1000123652.jpg	2026-02-21 14:02:05.922563+03:30	1647	116
1988	order_images/1000123655.jpg	2026-02-21 14:02:28.504482+03:30	1646	116
1989	order_images/1000123712.jpg	2026-02-21 15:37:42.426321+03:30	1650	116
1990	order_images/1000123718.jpg	2026-02-21 17:00:23.399814+03:30	1651	116
1991	order_images/1000123717.jpg	2026-02-21 17:00:47.235742+03:30	1652	116
1992	order_images/1000123716.jpg	2026-02-21 17:00:53.192216+03:30	1652	116
1993	order_images/1000123715.jpg	2026-02-21 17:01:00.427897+03:30	1652	116
1994	order_images/1000123721.jpg	2026-02-21 17:14:56.663077+03:30	1657	116
1995	order_images/1000123720.jpg	2026-02-21 17:15:17.036377+03:30	1656	116
1996	order_images/1000123719.jpg	2026-02-21 17:15:22.980861+03:30	1656	116
1997	order_images/1000123722.jpg	2026-02-21 17:15:46.131985+03:30	1655	116
1998	order_images/1000123723.jpg	2026-02-21 17:38:13.97633+03:30	1653	116
1999	order_images/1000123855.jpg	2026-02-22 12:12:33.043807+03:30	1660	116
2000	order_images/1000123906.jpg	2026-02-22 12:42:41.686847+03:30	1661	116
2001	order_images/1000123905.jpg	2026-02-22 12:42:48.331822+03:30	1661	116
2002	order_images/1000123904.jpg	2026-02-22 12:43:08.975154+03:30	1659	116
2003	order_images/1000123904_Whspwib.jpg	2026-02-22 12:43:37.98041+03:30	1658	116
2004	order_images/1000123910.jpg	2026-02-22 13:57:51.488999+03:30	1659	116
2005	order_images/1000123911.jpg	2026-02-22 14:22:37.547297+03:30	1662	116
2006	order_images/1000123909.jpg	2026-02-22 15:42:51.128776+03:30	1665	116
2007	order_images/1000123908.jpg	2026-02-22 15:42:59.322142+03:30	1665	116
2008	order_images/1000123912.jpg	2026-02-22 15:44:09.049483+03:30	1664	116
2009	order_images/1000123913.jpg	2026-02-22 15:57:25.833272+03:30	1663	116
2010	order_images/1000123933.jpg	2026-02-22 17:24:31.207307+03:30	1666	116
2011	order_images/1000123930.jpg	2026-02-22 17:33:08.04873+03:30	1668	116
2012	order_images/1000123929.jpg	2026-02-22 17:33:15.664148+03:30	1668	116
2013	order_images/1000123928.jpg	2026-02-22 17:33:30.567116+03:30	1668	116
2014	order_images/1000123927.jpg	2026-02-22 17:33:38.443421+03:30	1668	116
2015	order_images/1000123936.jpg	2026-02-22 17:47:55.116408+03:30	1667	116
2016	order_images/1000124040.jpg	2026-02-23 13:25:39.519945+03:30	1669	116
2017	order_images/1000124039.jpg	2026-02-23 13:32:16.747125+03:30	1669	116
2018	order_images/1000124041.jpg	2026-02-23 14:16:12.037941+03:30	1670	116
2019	order_images/1000124042.jpg	2026-02-23 16:03:38.869042+03:30	1671	116
2020	order_images/1000124049.jpg	2026-02-23 16:05:48.092619+03:30	1672	116
2021	order_images/1000124048.jpg	2026-02-23 16:05:58.733044+03:30	1672	116
2022	order_images/1000124047.jpg	2026-02-23 16:06:07.461633+03:30	1672	116
2023	order_images/1000124046.jpg	2026-02-23 16:06:19.364833+03:30	1672	116
2024	order_images/1000124045.jpg	2026-02-23 16:06:33.595374+03:30	1672	116
2025	order_images/1000124044.jpg	2026-02-23 16:06:49.822622+03:30	1672	116
2026	order_images/1000124043.jpg	2026-02-23 16:07:01.447051+03:30	1672	116
2027	order_images/1000124050.jpg	2026-02-23 16:07:31.921469+03:30	1673	116
2028	order_images/1000124051.jpg	2026-02-23 16:19:05.831193+03:30	1678	116
2029	order_images/1000124052.jpg	2026-02-23 16:25:11.9861+03:30	1675	116
2030	order_images/1000124056.jpg	2026-02-23 17:09:12.777885+03:30	1679	116
2031	order_images/1000124055.jpg	2026-02-23 17:10:01.546094+03:30	1677	116
2032	order_images/1000124054.jpg	2026-02-23 17:10:30.742531+03:30	1676	116
2033	order_images/1000124053.jpg	2026-02-23 17:10:37.903178+03:30	1676	116
2034	order_images/1000124058.jpg	2026-02-23 17:11:29.789522+03:30	1674	116
2035	order_images/1000124168.jpg	2026-02-24 13:47:53.894644+03:30	1680	116
2036	order_images/1000124173.jpg	2026-02-24 15:14:25.617992+03:30	1683	116
2037	order_images/1000124172.jpg	2026-02-24 15:14:48.747488+03:30	1682	116
2038	order_images/1000124170.jpg	2026-02-24 15:15:19.307363+03:30	1681	116
2039	order_images/1000124174.jpg	2026-02-24 15:56:35.55302+03:30	1685	116
2040	order_images/1000124180.jpg	2026-02-24 17:04:53.711193+03:30	1684	116
2041	order_images/1000124179.jpg	2026-02-24 17:05:01.307914+03:30	1684	116
2042	order_images/1000124183.jpg	2026-02-24 17:16:35.917281+03:30	1689	116
2043	order_images/1000124184.jpg	2026-02-24 17:18:54.698198+03:30	1686	116
2044	order_images/1000124185.jpg	2026-02-24 17:32:40.470705+03:30	1688	116
2045	order_images/1000124188.jpg	2026-02-24 17:46:17.193439+03:30	1687	116
2046	order_images/1000124187.jpg	2026-02-24 17:46:23.787073+03:30	1687	116
2047	order_images/1000124186.jpg	2026-02-24 17:46:29.520365+03:30	1687	116
2048	order_images/1000124214.jpg	2026-02-25 12:11:37.4897+03:30	1690	116
2049	order_images/1000124216.jpg	2026-02-25 15:18:17.270229+03:30	1695	116
2050	order_images/1000124215.jpg	2026-02-25 15:18:47.05965+03:30	1694	116
2051	order_images/1000124217.jpg	2026-02-25 15:19:31.751097+03:30	1693	116
2052	order_images/1000124218.jpg	2026-02-25 15:21:28.760129+03:30	1692	116
2053	order_images/1000124221.jpg	2026-02-25 16:45:32.562753+03:30	1696	116
2054	order_images/1000124225.jpg	2026-02-25 16:51:49.297077+03:30	1697	116
2055	order_images/1000124224.jpg	2026-02-25 16:51:55.625025+03:30	1697	116
2056	order_images/1000124230.jpg	2026-02-25 16:53:32.462136+03:30	1698	116
2057	order_images/1000124229.jpg	2026-02-25 17:11:44.536089+03:30	1698	116
2058	order_images/1000124231.jpg	2026-02-25 17:12:58.951126+03:30	1691	116
2059	order_images/1000124223.jpg	2026-02-25 17:14:01.683342+03:30	1699	116
2060	order_images/1000124223_KsVETDo.jpg	2026-02-25 17:18:53.307543+03:30	1700	116
2061	order_images/1000124226.jpg	2026-02-25 17:21:00.08039+03:30	1697	116
2062	order_images/1000124234.jpg	2026-02-25 17:21:19.781087+03:30	1702	116
2063	order_images/1000124233.jpg	2026-02-25 17:21:25.371291+03:30	1702	116
2064	order_images/1000124232.jpg	2026-02-25 17:21:32.669619+03:30	1702	116
2065	order_images/1000124237.jpg	2026-02-25 17:22:03.574629+03:30	1701	116
2066	order_images/1000124236.jpg	2026-02-25 17:22:09.418848+03:30	1701	116
2067	order_images/1000124235.jpg	2026-02-25 17:22:15.241336+03:30	1701	116
2068	order_images/1000124239.jpg	2026-02-25 17:30:27.610671+03:30	1703	116
2069	order_images/1000124238.jpg	2026-02-25 17:30:34.259595+03:30	1703	116
2070	order_images/1000124242.jpg	2026-02-25 18:04:21.439944+03:30	1705	116
2071	order_images/1000124241.jpg	2026-02-25 18:04:27.9226+03:30	1705	116
2072	order_images/1000124240.jpg	2026-02-25 18:04:49.099796+03:30	1704	116
2073	order_images/1000124337.jpg	2026-02-26 11:42:12.364116+03:30	1706	116
2074	order_images/1000124341.jpg	2026-02-26 12:58:45.007815+03:30	1707	116
2075	order_images/1000124340.jpg	2026-02-26 12:58:56.562394+03:30	1707	116
2076	order_images/1000124339.jpg	2026-02-26 12:59:13.108783+03:30	1707	116
2077	order_images/1000124338.jpg	2026-02-26 12:59:26.19518+03:30	1707	116
2078	order_images/1000124342.jpg	2026-02-26 13:00:05.55952+03:30	1708	116
2079	order_images/1000124343.jpg	2026-02-26 13:16:42.184964+03:30	1709	116
2080	order_images/1000124346.jpg	2026-02-26 13:28:26.811324+03:30	1710	116
2081	order_images/1000124345.jpg	2026-02-26 13:29:07.706503+03:30	1711	116
2082	order_images/1000124351.jpg	2026-02-26 13:37:07.179645+03:30	1715	116
2083	order_images/1000124347.jpg	2026-02-26 13:37:44.576504+03:30	1710	116
2084	order_images/1000124350.jpg	2026-02-26 13:38:05.808213+03:30	1712	116
2085	order_images/1000124354.jpg	2026-02-26 14:19:45.163921+03:30	1714	116
2086	order_images/1000124353.jpg	2026-02-26 14:20:21.920511+03:30	1713	116
2087	order_images/1000124349.jpg	2026-02-26 14:24:42.920455+03:30	1712	116
2088	order_images/1000124348.jpg	2026-02-26 14:24:54.636278+03:30	1712	116
2089	order_images/1000124355.jpg	2026-02-26 14:47:27.749621+03:30	1718	116
2090	order_images/1000124544.jpg	2026-02-28 11:16:20.319367+03:30	1720	116
2091	order_images/1000125070.jpg	2026-03-09 12:52:32.423505+03:30	1721	116
2092	order_images/1000125069.jpg	2026-03-09 12:52:37.381926+03:30	1721	116
2093	order_images/1000125201.jpg	2026-03-14 12:48:58.905528+03:30	1723	116
\.


--
-- Data for Name: orders_orderpackage; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.orders_orderpackage (id, quantity, packaging_quantity, order_id, package_id) FROM stdin;
1	1	0	1	1
2	1	0	1	2
3	1	0	2	1
4	1	0	2	2
5	1	0	3	1
6	5	1	3	2
7	1	0	4	1
8	1	0	5	1
9	1	0	5	2
10	2	0	6	1
11	1	0	7	1
12	1	0	7	2
13	1	0	8	1
14	1	0	8	2
15	1	0	9	1
16	1	0	10	1
17	1	0	10	2
18	1	1	11	2
19	1	0	12	1
20	1	0	13	1
21	1	1	13	2
22	1	1	14	1
23	2	1	14	2
24	1	0	15	1
25	1	0	15	2
26	1	0	16	1
27	1	1	16	2
28	1	1	17	1
29	1	0	17	2
30	1	0	18	1
31	1	0	19	1
32	1	0	20	1
33	1	1	21	1
34	1	1	21	2
35	1	0	22	1
36	1	0	23	1
37	1	0	24	1
38	1	0	25	2
39	1	0	26	2
40	1	0	27	1
41	1	0	28	2
42	1	0	29	1
43	1	0	29	2
44	1	0	30	1
45	1	0	31	1
46	1	0	32	2
47	1	0	33	1
48	1	0	34	2
49	3	0	35	2
50	1	0	36	1
51	1	0	37	1
52	1	0	38	1
53	1	0	39	2
54	1	1	40	2
55	1	0	41	2
56	7	0	42	2
57	1	0	43	2
58	1	0	44	2
59	1	0	45	2
60	2	0	46	2
61	1	0	47	2
62	3	0	48	2
63	1	0	49	2
64	3	0	50	2
65	1	1	51	2
66	1	0	52	2
67	1	0	53	2
68	1	0	54	2
69	4	0	55	2
70	5	0	56	2
71	1	0	57	2
72	2	0	58	2
73	2	0	59	2
74	1	0	60	2
75	1	0	61	1
76	7	0	62	2
77	1	0	63	2
78	2	0	64	2
79	6	0	65	2
80	2	0	66	2
81	1	0	67	1
82	1	0	67	2
83	1	0	68	2
84	1	0	69	2
85	1	0	70	2
86	1	0	71	2
87	1	0	72	2
88	1	0	73	2
89	3	0	74	1
90	1	0	75	1
91	2	1	76	1
92	2	1	77	1
93	1	1	78	1
94	3	0	79	2
95	6	0	80	2
96	1	0	81	2
97	1	0	82	2
98	1	0	83	2
99	1	0	84	2
100	1	0	85	2
101	1	0	86	2
102	7	0	87	2
103	1	0	88	2
104	1	0	89	2
105	1	0	90	2
106	1	0	91	2
107	7	0	92	2
108	1	0	93	2
109	1	0	94	2
110	1	0	95	1
111	1	0	96	2
112	1	0	97	2
113	2	0	98	2
114	1	0	99	1
115	1	0	100	1
116	1	0	101	1
117	1	1	102	2
118	2	0	103	2
119	2	0	104	2
120	1	0	105	2
121	1	0	106	1
122	2	0	107	1
123	2	0	108	2
124	7	0	109	2
125	1	0	110	2
126	1	0	111	2
127	1	0	112	2
128	1	0	113	2
129	1	0	114	2
130	1	0	115	2
131	1	0	116	2
132	4	0	117	2
133	1	0	118	2
134	1	0	119	1
135	1	0	120	2
136	1	0	121	2
137	4	0	122	2
138	1	0	123	2
139	1	0	124	2
140	1	0	125	2
141	2	0	126	2
142	6	0	127	2
143	14	0	128	2
144	1	0	129	2
145	1	0	130	2
146	2	0	131	2
147	1	0	132	2
148	1	0	133	1
149	1	0	133	2
150	3	0	134	2
151	7	0	135	2
152	3	0	136	2
153	2	0	137	2
154	1	0	138	1
155	1	0	139	2
156	1	0	140	2
157	1	0	141	1
158	1	0	141	2
159	1	1	142	2
160	1	0	143	2
161	1	0	144	2
162	1	0	145	2
163	2	0	146	2
164	1	0	147	2
165	1	0	148	2
166	1	0	149	2
167	1	0	150	1
168	3	0	150	2
169	5	0	151	2
170	1	0	152	2
171	1	0	153	1
172	2	0	154	2
173	4	0	155	2
174	7	0	156	2
175	1	0	157	2
176	1	0	158	2
177	1	0	159	2
178	1	1	160	1
179	1	0	161	2
180	1	0	162	2
181	1	0	163	1
182	3	0	164	2
183	1	0	165	2
184	1	0	166	2
185	2	0	167	2
186	4	0	168	2
187	9	0	169	2
188	3	0	170	2
189	1	0	171	2
190	1	0	172	2
191	1	1	173	1
192	2	0	174	2
193	2	0	175	2
194	1	0	176	2
195	1	0	177	2
196	1	0	178	2
197	3	0	179	2
198	3	0	180	2
199	6	0	181	2
200	2	0	182	2
201	1	0	183	2
202	1	0	184	2
203	1	0	185	2
204	2	0	186	1
205	4	0	186	2
206	3	0	187	2
207	1	0	188	1
208	1	0	189	2
209	2	0	190	2
210	1	0	191	1
211	1	0	192	2
212	1	0	193	2
213	2	0	194	2
214	1	0	195	2
215	1	0	196	2
216	1	0	197	2
217	2	0	198	2
218	1	0	199	2
219	1	0	200	2
220	5	0	201	2
221	5	0	202	2
222	1	0	203	2
223	1	0	204	2
224	1	0	205	2
225	1	0	206	2
226	1	1	207	1
227	1	1	207	2
228	1	0	208	2
229	1	0	209	2
230	1	0	210	2
231	1	0	211	2
232	1	0	212	2
233	1	0	213	2
234	1	0	214	2
235	1	0	215	2
236	1	0	216	2
237	1	0	217	2
238	1	0	218	2
239	2	0	219	2
240	1	0	220	2
241	1	1	221	2
242	1	0	222	2
243	3	0	223	2
244	6	0	224	2
245	1	0	225	2
246	1	0	226	2
247	4	0	227	2
248	2	0	228	2
249	1	0	229	2
250	1	0	230	2
251	1	0	231	2
252	2	0	232	2
253	1	0	233	1
254	3	0	233	2
255	2	0	234	2
256	6	0	235	2
257	2	2	236	2
258	1	1	237	1
259	2	0	238	2
260	1	0	239	1
261	1	0	239	2
262	2	0	240	1
263	4	0	240	2
264	1	0	241	2
265	1	0	242	2
266	4	0	243	2
267	1	0	244	2
268	1	0	245	2
269	1	0	246	2
270	1	0	247	2
271	1	1	248	2
272	1	0	249	2
273	1	0	250	2
274	6	0	251	2
275	4	0	252	2
276	1	1	253	2
277	2	0	254	2
278	1	0	255	2
279	2	0	256	2
280	1	0	257	2
281	1	1	258	2
282	1	1	259	2
283	4	0	260	2
284	4	0	261	2
285	1	0	262	2
286	1	0	263	2
287	1	0	264	1
288	1	0	264	2
289	1	0	265	2
290	1	0	266	2
291	2	0	267	2
292	1	0	268	2
293	7	0	269	2
294	1	0	270	2
295	1	0	271	1
296	2	0	272	2
297	2	0	273	2
298	3	0	274	2
299	1	0	275	2
300	1	0	276	1
301	1	0	277	1
302	5	0	278	2
303	3	0	279	2
304	1	0	280	2
305	1	0	281	1
306	2	0	282	2
307	1	0	283	2
308	3	0	284	2
309	1	0	285	1
310	1	0	285	2
311	1	0	286	2
312	1	0	287	1
313	1	0	288	2
314	1	0	289	2
315	9	0	290	2
316	1	0	291	2
317	1	0	292	2
318	2	0	293	2
319	1	0	294	2
320	1	0	295	2
321	2	0	296	2
322	1	0	297	2
323	3	0	298	2
324	1	0	299	2
325	1	0	300	1
326	1	0	300	2
327	1	0	301	2
328	1	0	302	2
329	1	0	303	2
330	1	0	304	2
331	5	0	305	2
332	2	0	306	2
333	3	0	307	2
334	1	0	308	2
335	1	0	309	1
336	3	0	310	1
337	2	0	310	2
338	1	0	311	2
339	1	0	312	2
340	2	0	313	2
341	1	0	314	1
342	1	0	315	2
343	5	0	316	2
344	2	0	317	2
345	1	0	318	2
346	1	0	319	2
347	1	0	320	2
348	1	0	321	1
349	1	0	321	2
350	1	0	322	2
351	1	0	323	2
352	1	0	324	2
353	1	0	325	2
354	1	0	326	2
355	1	0	327	2
356	1	0	328	1
357	1	0	329	2
358	1	0	330	2
359	1	0	331	1
360	1	0	332	1
361	1	0	333	2
362	1	0	334	2
363	1	0	335	2
364	3	0	336	2
365	1	0	337	2
366	1	0	338	2
367	1	0	339	1
368	1	0	340	2
369	1	0	341	1
370	1	0	342	1
371	1	0	343	1
372	1	0	343	2
373	7	0	344	2
374	1	0	345	2
375	1	0	346	1
376	1	0	346	2
377	1	0	347	1
378	1	0	348	1
379	1	0	349	1
380	1	0	350	1
381	1	0	351	1
382	1	0	352	2
383	1	0	353	2
384	1	0	354	2
385	5	0	355	2
386	4	0	356	2
387	1	0	357	1
388	1	0	358	2
389	2	0	359	2
390	1	0	360	2
391	1	0	361	2
392	1	0	362	1
393	3	0	362	2
394	1	0	363	1
395	1	0	364	2
396	1	0	365	2
397	7	0	366	2
398	1	0	367	2
399	1	1	368	2
400	1	0	369	2
401	2	0	370	2
402	2	0	371	2
403	2	0	372	2
404	1	0	373	2
405	1	0	374	1
406	1	0	375	2
407	1	0	376	2
408	2	0	377	2
409	4	0	378	2
410	5	0	379	2
411	1	0	380	2
412	1	0	381	2
413	1	0	382	2
414	1	0	383	2
415	2	0	384	2
416	1	0	385	2
417	1	0	386	2
418	1	0	387	1
419	2	0	387	2
420	1	0	388	2
421	4	0	389	2
422	4	0	390	2
423	1	0	391	2
424	1	0	392	2
425	1	0	393	1
426	1	0	394	2
427	1	0	395	2
428	1	0	396	2
429	2	0	397	2
430	1	0	398	2
431	2	0	399	1
432	1	0	400	2
433	3	0	401	2
434	2	0	402	2
435	1	0	403	2
436	1	0	404	2
437	1	0	405	1
438	4	0	405	2
439	4	0	406	2
440	1	0	407	2
441	1	0	408	2
442	1	0	409	2
443	3	0	410	2
444	1	0	411	2
445	1	0	412	2
446	2	0	413	2
447	9	0	414	2
448	1	0	415	2
449	1	1	416	2
450	2	0	417	2
451	4	0	418	2
452	1	0	419	2
453	2	0	420	2
454	1	0	421	2
455	2	0	422	2
456	1	0	423	2
457	2	0	424	2
458	1	0	425	2
459	2	0	426	2
460	7	0	427	2
461	5	0	428	2
462	1	0	429	2
463	1	0	430	2
464	1	0	431	1
465	1	0	432	2
466	1	0	433	2
467	1	0	434	2
468	2	0	435	2
469	1	0	436	2
470	1	0	437	2
471	8	0	438	2
472	1	0	439	2
473	1	0	440	2
474	1	0	441	2
475	1	0	442	2
476	4	0	443	2
477	1	0	444	2
478	6	0	445	2
479	1	0	446	2
480	1	0	447	2
481	1	0	448	1
482	2	0	449	2
483	1	0	450	2
484	1	0	451	2
485	3	0	452	2
486	1	0	453	2
487	1	0	454	2
488	1	0	455	2
489	1	0	456	2
490	4	0	457	2
491	1	0	458	2
492	1	0	459	2
493	1	0	460	2
494	10	0	461	2
495	5	0	462	2
496	1	0	463	2
497	1	0	464	1
498	3	0	464	2
499	1	0	465	2
500	1	0	466	2
501	2	0	467	2
502	2	0	468	2
503	1	0	469	2
504	1	0	470	1
505	1	1	471	2
506	1	0	472	2
507	1	0	473	2
508	8	0	474	2
509	5	0	475	2
510	1	0	476	2
511	1	0	477	2
512	1	0	478	1
513	1	0	479	1
514	1	0	480	2
515	1	0	481	2
516	2	0	482	2
517	4	0	483	2
518	1	0	484	1
519	1	0	484	2
520	1	0	485	2
521	1	0	486	1
522	2	0	487	2
523	2	0	488	2
524	4	0	489	2
525	1	0	490	2
526	1	0	491	2
527	1	0	492	2
528	1	0	493	2
529	1	0	494	2
530	1	0	495	1
531	1	0	496	2
532	1	0	497	2
533	1	0	498	2
534	1	0	499	2
535	1	0	500	1
536	2	0	501	2
537	1	0	502	2
538	1	0	503	2
539	4	0	504	2
540	3	0	505	2
541	1	0	506	2
542	2	0	507	2
543	1	0	508	1
544	4	0	509	2
545	1	0	510	2
546	2	0	511	1
547	5	0	512	2
548	1	0	513	2
549	1	0	514	2
550	1	0	515	2
551	1	0	516	2
552	1	0	517	2
553	1	0	518	2
554	1	0	519	2
555	1	0	520	2
556	1	0	521	2
557	1	0	522	2
558	1	0	523	1
559	1	0	523	2
560	4	0	524	1
561	3	0	525	2
562	6	0	526	2
563	1	0	527	1
564	1	0	528	1
565	2	0	528	2
566	2	0	529	2
567	1	0	530	2
568	2	0	531	2
569	1	0	532	2
570	1	0	533	1
571	3	0	534	2
572	1	0	535	2
573	2	0	536	2
574	1	0	537	2
575	1	0	538	2
576	2	0	539	2
577	1	0	540	2
578	1	0	541	2
579	1	0	542	2
580	1	0	543	2
581	1	0	544	2
582	1	0	545	2
583	1	0	546	2
584	8	0	547	2
585	2	0	548	2
586	6	0	549	2
587	3	0	550	2
588	1	0	551	2
589	1	0	552	2
590	1	0	553	1
591	1	0	554	2
592	1	0	555	2
593	1	0	556	2
594	1	0	557	2
595	1	0	558	2
596	1	0	559	2
597	1	0	560	2
598	3	0	561	2
599	1	0	562	2
600	12	0	563	2
601	1	0	564	2
602	1	0	565	2
603	1	0	566	2
604	1	0	567	2
605	1	0	568	2
606	1	0	569	2
607	4	0	570	2
608	1	0	571	2
609	1	0	572	2
610	2	0	573	2
611	6	0	574	2
612	1	0	575	2
613	1	0	576	2
614	1	0	577	2
615	2	0	578	2
616	1	0	579	1
617	2	0	580	2
618	1	0	581	2
619	1	0	582	2
620	2	0	583	2
621	1	0	584	2
622	1	0	585	1
623	1	0	586	2
624	1	0	587	2
625	3	0	588	2
626	1	0	589	2
627	1	0	590	2
628	1	0	591	2
629	4	0	592	2
630	13	0	593	2
631	1	0	594	2
632	1	0	595	1
633	1	0	596	2
634	1	0	597	2
635	1	0	598	1
636	1	0	599	1
637	1	0	599	2
638	1	0	600	2
639	4	0	601	2
640	4	0	602	2
641	1	0	603	2
642	1	0	604	2
643	1	0	605	2
644	1	0	606	2
645	2	0	607	2
646	1	0	608	2
647	1	0	609	2
648	3	0	610	2
649	1	0	611	2
650	1	0	612	2
651	1	0	613	2
652	2	0	614	2
653	2	0	615	2
654	2	0	616	2
655	1	0	617	2
656	7	0	618	2
657	2	0	619	2
658	2	0	620	2
659	2	0	621	2
660	1	0	622	2
661	1	0	623	1
662	1	0	623	2
663	1	0	624	2
664	1	0	625	2
665	1	0	626	1
666	1	0	626	2
667	2	0	627	2
668	2	0	628	2
669	1	0	629	2
670	1	0	630	2
671	1	0	631	1
672	7	0	632	2
673	2	0	633	2
674	1	0	634	2
675	1	0	635	1
676	1	0	635	2
677	1	0	636	1
678	1	0	637	1
679	1	0	638	1
680	2	0	639	2
681	1	0	640	2
682	1	0	641	2
683	1	0	642	2
684	1	0	643	2
685	1	0	644	1
686	2	0	644	2
687	1	0	645	2
688	2	0	646	2
689	1	0	647	2
690	1	0	648	1
691	1	0	648	2
692	1	0	649	2
693	1	0	650	1
694	1	0	651	2
695	2	0	652	2
696	1	0	653	2
697	1	0	654	1
698	5	0	655	2
699	1	0	656	1
700	14	0	657	2
701	10	0	658	2
702	1	0	659	2
703	1	0	660	2
704	2	0	661	2
705	1	0	662	1
706	1	0	662	2
707	1	0	663	2
708	1	0	664	2
709	1	0	665	2
710	1	0	666	2
711	1	0	667	2
712	1	0	668	1
713	2	0	668	2
714	2	0	669	2
715	2	0	670	2
716	5	0	671	2
717	1	0	672	2
718	1	0	673	2
719	1	0	674	2
720	1	0	675	2
721	2	0	676	2
722	1	0	677	2
723	1	0	678	2
724	1	0	679	2
725	3	0	680	2
726	3	0	681	2
727	1	0	682	2
728	1	0	683	2
729	3	0	684	2
730	1	0	685	2
731	1	0	686	2
732	1	0	687	2
733	2	0	688	2
734	1	0	689	2
735	1	0	690	2
736	2	0	691	2
737	3	0	692	2
738	8	0	693	2
739	5	0	694	2
740	1	0	695	2
741	2	0	696	2
742	1	0	697	2
743	1	0	698	2
744	1	0	699	1
745	1	0	700	2
746	1	0	701	1
747	1	0	702	2
748	3	0	703	2
749	1	0	704	2
750	1	0	705	2
751	1	0	706	2
752	1	0	707	2
753	1	0	708	2
754	1	0	709	2
755	3	0	710	2
756	12	0	711	2
757	5	0	712	2
758	1	0	713	1
759	1	0	714	2
760	2	0	715	2
761	1	0	716	2
762	3	0	717	2
763	2	0	718	2
764	2	0	719	2
765	4	0	720	2
766	1	0	721	1
767	1	0	722	2
768	1	0	723	1
769	1	0	724	2
770	1	0	725	2
771	1	0	726	2
772	1	0	727	2
773	1	0	728	2
774	1	0	729	1
775	1	0	730	2
776	1	0	731	2
777	2	0	732	1
778	4	0	732	2
779	1	0	733	2
780	1	0	734	2
781	2	0	735	2
782	8	0	736	2
783	3	0	737	2
784	1	0	738	1
785	1	0	739	2
786	1	0	740	2
787	1	0	741	1
788	1	0	742	2
789	2	0	743	2
790	1	0	744	2
791	1	0	745	1
792	3	0	745	2
793	1	0	746	2
794	1	0	747	2
795	1	0	748	2
796	2	0	749	2
797	1	0	750	2
798	5	0	751	2
799	5	0	752	2
800	1	0	753	2
801	1	0	754	1
802	1	0	755	2
803	2	0	756	2
804	1	0	757	2
805	1	0	758	2
806	1	0	759	2
807	1	0	760	2
808	8	0	761	2
809	1	0	762	1
810	1	0	762	2
811	1	0	763	2
812	2	0	764	2
813	1	0	765	2
814	1	0	766	1
815	2	0	767	2
816	2	0	768	2
817	3	0	769	2
818	1	0	770	2
819	1	0	771	1
820	1	0	772	2
821	1	0	773	1
822	1	0	774	2
823	1	0	775	2
824	1	0	776	1
825	4	0	777	2
826	2	0	778	1
827	4	0	779	2
828	4	0	780	2
829	1	0	781	1
830	1	0	782	2
831	2	0	783	2
832	1	0	784	2
833	1	0	785	2
834	1	0	786	2
835	3	0	787	2
836	1	0	788	1
837	1	0	788	2
838	1	0	789	2
839	4	0	790	2
840	1	0	791	2
841	1	0	792	1
842	1	0	793	2
843	3	0	794	2
844	1	0	795	2
845	1	0	796	1
846	1	0	797	2
847	2	0	798	2
848	5	0	799	2
849	3	0	800	2
850	1	0	801	1
851	1	0	801	2
852	1	0	802	2
853	1	0	803	2
854	1	0	804	2
855	1	0	805	2
856	1	0	806	2
857	1	0	807	2
858	2	0	808	2
859	1	0	809	2
860	1	0	810	2
861	2	0	811	1
862	1	0	812	2
863	1	0	813	2
864	1	0	814	2
865	2	0	815	2
866	1	0	816	2
867	10	0	817	2
868	3	0	818	2
869	1	0	819	2
870	1	0	820	2
871	1	0	821	2
872	1	0	822	2
873	1	0	823	2
874	4	0	824	2
875	11	0	825	2
876	4	0	826	2
877	1	0	827	2
878	1	0	828	2
879	1	0	829	1
880	1	0	830	2
881	1	0	831	1
882	3	0	832	2
883	1	0	833	2
884	1	0	834	2
885	2	0	835	2
886	2	0	836	2
887	3	0	837	2
888	3	0	838	2
889	2	0	839	2
890	1	0	840	2
891	1	0	841	2
892	1	0	842	2
893	4	0	843	2
894	3	0	844	2
895	1	0	845	2
896	2	0	846	2
897	1	0	847	2
898	1	0	848	2
899	1	0	849	2
900	1	0	850	2
901	1	0	851	2
902	2	0	852	2
903	2	0	853	2
904	2	0	854	2
905	1	0	855	2
906	3	0	856	2
907	1	0	857	2
908	8	0	858	2
909	1	0	859	2
910	1	0	860	2
911	1	0	861	2
912	1	0	862	2
913	2	0	863	2
914	1	0	864	2
915	3	0	865	2
916	1	0	866	1
917	3	0	867	2
918	1	0	868	2
919	1	0	869	2
920	1	0	870	2
921	1	0	871	2
922	2	0	872	2
923	1	0	873	2
924	1	0	874	2
925	1	0	875	2
926	1	0	876	2
927	1	0	877	1
928	1	0	878	2
929	2	0	879	2
930	1	0	880	2
931	1	0	881	2
932	1	0	882	2
933	1	0	883	2
934	3	0	884	2
935	2	0	885	1
936	1	0	886	2
937	1	0	887	2
938	1	0	888	2
939	3	0	889	2
940	23	0	890	2
941	10	0	891	2
942	1	0	892	1
943	1	0	893	1
944	1	0	894	2
945	1	0	895	2
946	1	0	896	2
947	2	0	897	2
948	5	0	898	2
949	1	0	899	2
950	1	0	900	2
951	1	0	901	2
952	2	0	902	2
953	3	0	903	2
954	1	0	904	1
955	1	0	905	1
956	8	0	906	2
957	10	0	907	2
958	1	0	908	2
959	1	0	909	2
960	2	0	910	2
961	1	0	911	2
962	2	0	912	2
963	1	0	913	1
964	2	0	914	2
965	1	0	915	2
966	1	0	916	1
967	3	0	916	2
968	1	0	917	2
969	4	0	918	2
970	9	0	919	2
971	1	0	920	2
972	1	0	921	1
973	1	0	922	2
974	3	0	923	2
975	1	0	924	2
976	1	0	925	2
977	1	0	926	2
978	1	0	927	2
979	1	0	928	2
980	1	0	929	2
981	1	0	930	1
982	1	0	931	2
983	1	0	932	1
984	2	0	932	2
985	1	0	933	1
986	2	0	933	2
987	3	0	934	2
988	8	0	935	2
989	2	0	936	2
990	4	0	937	2
991	1	0	938	2
992	1	0	939	2
993	1	0	940	2
994	1	0	941	1
995	1	0	942	2
996	1	0	943	2
997	1	0	944	2
998	1	0	945	2
999	6	0	946	2
1000	7	0	947	2
1001	1	0	948	2
1002	1	0	949	2
1003	1	0	950	2
1004	4	0	951	2
1005	1	0	952	2
1006	1	0	953	1
1007	1	0	953	2
1008	1	0	954	2
1009	1	0	955	2
1010	1	0	956	2
1011	5	0	957	2
1012	1	0	958	2
1013	1	0	959	2
1014	1	0	960	2
1015	1	0	961	2
1016	1	0	962	2
1017	1	0	963	2
1018	1	0	964	1
1019	1	0	965	2
1020	3	0	966	1
1021	1	0	967	2
1022	4	0	968	2
1023	1	0	969	2
1024	2	0	970	2
1025	1	0	971	2
1026	1	0	972	2
1027	1	0	973	2
1028	1	0	974	1
1029	2	0	975	2
1030	1	0	976	1
1031	1	0	977	2
1032	2	0	978	2
1033	1	0	979	2
1034	1	0	980	1
1035	1	0	980	2
1036	1	0	981	1
1037	1	0	982	2
1038	14	0	983	2
1039	5	0	984	2
1040	1	0	985	2
1041	1	0	986	2
1042	1	0	987	2
1043	1	0	988	1
1044	5	0	989	2
1045	2	0	990	2
1046	1	0	991	2
1047	1	0	992	2
1048	2	0	993	2
1049	2	0	994	2
1050	10	0	995	2
1051	1	0	996	1
1052	1	0	997	2
1053	1	0	998	2
1054	1	0	999	2
1055	4	0	1000	2
1056	1	0	1001	2
1057	1	0	1002	2
1058	4	0	1003	2
1059	3	0	1004	2
1060	1	0	1005	2
1061	1	0	1006	2
1062	1	0	1007	2
1063	1	0	1008	2
1064	2	0	1009	2
1065	1	0	1010	1
1066	3	0	1010	2
1067	2	0	1011	2
1068	1	0	1012	1
1069	1	0	1013	2
1070	1	0	1014	1
1071	1	0	1015	2
1072	1	0	1016	2
1073	1	0	1017	2
1074	1	0	1018	2
1075	1	0	1019	2
1076	1	0	1020	2
1077	1	0	1021	2
1078	1	0	1022	2
1079	1	0	1023	2
1080	1	0	1024	2
1081	1	0	1025	2
1082	10	0	1026	2
1083	9	0	1027	2
1084	1	0	1028	2
1085	1	0	1029	1
1086	1	0	1030	1
1087	2	0	1031	2
1088	1	0	1032	2
1089	1	0	1033	1
1090	1	0	1033	2
1091	1	0	1034	2
1092	1	0	1035	2
1093	1	0	1036	2
1094	1	0	1037	2
1095	4	0	1038	2
1096	1	0	1039	2
1097	1	0	1040	2
1098	1	0	1041	2
1099	1	0	1042	1
1100	8	0	1043	2
1101	4	0	1044	2
1102	1	0	1045	2
1103	1	0	1046	2
1104	1	0	1047	2
1105	1	0	1048	2
1106	1	0	1049	1
1107	1	0	1050	2
1108	1	0	1051	2
1109	1	0	1052	1
1110	1	0	1053	2
1111	2	0	1054	2
1112	2	0	1055	2
1113	9	0	1056	2
1114	1	0	1057	2
1115	1	0	1058	2
1116	1	0	1059	2
1117	1	0	1060	2
1118	1	0	1061	2
1119	3	0	1062	2
1120	5	0	1063	2
1121	5	0	1064	2
1122	1	0	1065	2
1123	1	0	1066	2
1124	1	0	1067	1
1125	5	0	1068	2
1126	1	0	1069	2
1127	1	0	1070	2
1128	5	0	1071	2
1129	1	0	1072	2
1130	3	0	1073	2
1131	1	0	1074	1
1132	1	0	1075	2
1133	1	0	1076	2
1134	1	0	1077	2
1135	4	0	1078	2
1136	1	0	1079	1
1137	1	0	1080	2
1138	4	0	1081	2
1139	1	0	1082	2
1140	1	0	1083	2
1141	1	0	1084	2
1142	1	0	1085	1
1143	4	0	1086	2
1144	6	0	1087	2
1145	1	0	1088	2
1146	1	0	1089	2
1147	1	0	1090	2
1148	1	0	1091	1
1149	2	0	1092	2
1150	1	0	1093	2
1151	1	0	1094	1
1152	1	0	1095	2
1153	1	0	1096	1
1154	3	0	1097	2
1155	2	0	1098	2
1156	1	0	1099	2
1157	1	0	1100	2
1158	1	0	1101	2
1159	1	0	1102	1
1160	1	0	1103	1
1161	1	0	1104	2
1162	1	0	1105	2
1163	1	0	1106	2
1164	1	0	1107	1
1165	3	0	1108	2
1166	1	0	1109	1
1167	1	0	1110	1
1168	1	0	1110	2
1169	1	0	1111	2
1170	1	0	1112	1
1171	1	0	1113	2
1172	1	0	1114	1
1173	2	0	1114	2
1174	1	0	1115	2
1175	1	0	1116	2
1176	1	0	1117	2
1177	10	0	1118	2
1178	3	0	1119	2
1179	2	0	1120	2
1180	1	0	1121	2
1181	1	0	1122	2
1182	1	0	1123	2
1183	1	0	1124	2
1184	1	0	1125	1
1185	1	0	1126	2
1186	1	0	1127	2
1187	1	0	1128	2
1188	1	0	1129	2
1189	1	0	1130	2
1190	1	0	1131	2
1191	1	1	1132	2
1192	1	0	1133	1
1193	2	0	1134	2
1194	7	0	1135	2
1195	1	0	1136	2
1196	1	0	1137	2
1197	1	0	1138	1
1198	2	0	1139	2
1199	5	0	1140	2
1200	2	0	1141	2
1201	1	0	1142	2
1202	1	0	1143	2
1203	1	0	1144	1
1204	2	0	1145	1
1205	3	0	1145	2
1206	1	0	1146	2
1207	1	0	1147	1
1208	3	0	1148	2
1209	2	0	1149	2
1210	1	0	1150	2
1211	1	0	1151	2
1212	4	0	1152	2
1213	1	0	1153	2
1214	1	0	1154	2
1215	1	0	1155	2
1216	1	0	1156	1
1217	2	0	1156	2
1218	2	0	1157	2
1219	1	0	1158	2
1220	1	0	1159	2
1221	1	0	1160	2
1222	1	0	1161	2
1223	1	0	1162	2
1224	1	0	1163	2
1225	1	0	1164	2
1226	1	0	1165	2
1227	1	0	1166	2
1228	1	0	1167	1
1229	1	0	1168	2
1230	1	0	1169	2
1231	1	0	1170	2
1232	1	0	1171	2
1233	1	0	1172	2
1234	1	0	1173	2
1235	2	0	1174	2
1236	1	1	1175	2
1237	1	0	1176	1
1238	1	0	1177	2
1239	1	0	1178	1
1240	1	0	1178	2
1241	1	0	1179	2
1242	1	0	1180	2
1243	1	0	1181	2
1244	2	0	1182	2
1245	1	0	1183	2
1246	1	0	1184	2
1247	1	0	1185	2
1248	3	0	1186	2
1249	1	0	1187	2
1250	1	0	1188	2
1251	1	0	1189	1
1252	1	0	1190	2
1253	1	0	1191	2
1254	1	0	1192	1
1255	1	0	1193	2
1256	1	0	1194	2
1257	4	0	1195	2
1258	2	0	1196	2
1259	1	0	1197	2
1260	1	0	1198	1
1261	2	0	1199	1
1262	1	0	1200	1
1263	2	0	1201	1
1264	1	0	1202	1
1265	1	0	1202	2
1266	1	0	1203	2
1267	1	0	1204	2
1268	1	0	1205	1
1269	1	0	1206	1
1270	1	0	1206	2
1271	2	0	1207	2
1272	1	0	1208	2
1273	1	0	1209	2
1274	1	0	1210	2
1275	1	0	1211	1
1276	1	0	1212	2
1277	1	0	1213	1
1278	2	0	1213	2
1279	1	0	1214	2
1280	1	0	1215	2
1281	1	0	1216	2
1282	1	0	1217	2
1283	2	0	1218	2
1284	1	0	1219	2
1285	1	0	1220	2
1286	1	0	1221	2
1287	1	0	1222	2
1288	1	0	1223	2
1289	1	0	1224	2
1290	1	0	1225	2
1291	1	0	1226	1
1292	1	0	1227	2
1293	1	0	1228	2
1294	1	0	1229	1
1295	1	0	1230	2
1296	1	0	1231	2
1297	1	0	1232	2
1298	1	0	1233	1
1299	1	0	1234	2
1300	1	0	1235	2
1301	1	0	1236	1
1302	3	0	1237	2
1303	1	0	1238	1
1304	1	0	1239	2
1305	1	0	1240	2
1306	2	0	1241	2
1307	2	0	1242	2
1308	1	0	1243	2
1309	1	0	1244	2
1310	1	0	1245	2
1311	1	0	1246	2
1312	1	0	1247	1
1313	1	0	1247	2
1314	1	0	1248	1
1315	2	0	1249	2
1316	2	0	1250	2
1317	2	0	1251	1
1318	1	0	1252	1
1319	1	0	1253	1
1320	1	0	1254	2
1321	1	0	1255	2
1322	1	0	1256	2
1323	2	0	1257	2
1324	1	0	1258	2
1325	1	0	1259	2
1326	1	0	1260	2
1327	1	0	1261	2
1328	1	0	1262	2
1329	1	0	1263	2
1330	2	0	1264	2
1331	1	0	1265	2
1332	1	0	1266	2
1333	1	0	1267	2
1334	2	0	1268	2
1335	3	0	1269	2
1336	1	0	1270	2
1337	1	0	1271	1
1338	2	0	1272	2
1339	1	0	1273	2
1340	1	0	1274	2
1341	1	0	1275	2
1342	4	0	1276	2
1343	1	0	1277	2
1344	1	0	1278	2
1345	4	0	1279	1
1346	2	0	1280	1
1347	3	0	1280	2
1348	1	0	1281	2
1349	1	0	1282	1
1350	1	0	1282	2
1351	1	0	1283	2
1352	1	0	1284	1
1353	1	0	1284	2
1354	1	0	1285	2
1355	1	0	1286	2
1356	1	0	1287	2
1357	1	0	1288	2
1358	1	0	1289	1
1359	1	0	1290	2
1360	1	0	1291	1
1361	1	0	1292	1
1362	1	0	1292	2
1363	3	0	1293	2
1364	2	0	1294	2
1365	1	0	1295	2
1366	3	0	1296	2
1367	1	0	1297	2
1368	1	0	1298	1
1369	1	0	1299	2
1370	1	0	1300	2
1371	1	0	1301	2
1372	1	0	1302	2
1373	2	0	1303	2
1374	1	0	1304	2
1375	1	0	1305	2
1376	1	0	1306	2
1377	1	0	1307	2
1378	4	0	1308	2
1379	1	0	1309	2
1380	1	0	1310	2
1381	1	0	1311	1
1382	2	0	1312	2
1383	1	0	1313	2
1384	1	0	1314	2
1385	1	1	1315	1
1386	1	0	1316	2
1387	1	0	1317	2
1388	1	0	1318	2
1389	1	0	1319	1
1390	1	0	1319	2
1391	3	0	1320	2
1392	1	0	1321	2
1393	1	0	1322	2
1394	2	0	1323	2
1395	1	0	1324	2
1396	1	0	1325	1
1397	1	0	1325	2
1398	1	0	1326	2
1399	1	0	1327	2
1400	6	0	1328	2
1401	1	0	1329	2
1402	1	0	1330	2
1403	1	0	1331	2
1404	1	0	1332	2
1405	1	0	1333	2
1406	1	0	1334	2
1407	1	0	1335	2
1408	2	0	1336	2
1409	1	0	1337	2
1410	1	0	1338	2
1411	1	0	1339	1
1412	3	0	1340	2
1413	1	0	1341	2
1414	1	0	1342	1
1415	3	0	1343	2
1416	1	1	1344	1
1417	4	0	1345	2
1418	1	0	1346	2
1419	1	0	1347	1
1420	1	0	1348	1
1421	1	0	1349	2
1422	1	0	1350	1
1423	1	0	1350	2
1424	1	0	1351	1
1425	1	0	1352	2
1426	1	0	1353	2
1427	1	0	1354	2
1428	1	0	1355	1
1429	1	0	1356	1
1430	2	0	1357	2
1431	1	0	1358	2
1432	1	0	1359	2
1433	1	0	1360	2
1434	1	0	1361	2
1435	1	0	1362	2
1436	1	0	1363	2
1437	1	0	1364	1
1438	1	0	1365	2
1439	1	0	1366	2
1440	2	0	1367	1
1441	1	0	1368	2
1442	2	0	1369	2
1443	1	0	1370	2
1444	1	0	1371	2
1445	1	0	1372	2
1446	1	0	1373	1
1447	1	0	1373	2
1448	1	0	1374	2
1449	1	0	1375	2
1450	2	0	1376	1
1451	1	0	1377	2
1452	1	0	1378	2
1453	1	0	1379	1
1454	1	0	1380	2
1455	1	0	1381	2
1456	1	0	1382	1
1457	2	0	1383	2
1458	2	0	1384	2
1459	2	0	1385	2
1460	1	0	1386	1
1461	1	0	1387	1
1462	2	0	1387	2
1463	1	0	1388	2
1464	1	0	1389	2
1465	1	0	1390	2
1466	1	0	1391	1
1467	1	0	1392	1
1468	1	0	1393	1
1469	3	0	1394	2
1470	1	0	1395	2
1471	1	0	1396	2
1472	3	0	1397	2
1473	1	0	1398	2
1474	1	0	1399	2
1475	1	0	1400	1
1476	3	0	1400	2
1477	1	0	1401	1
1478	1	0	1402	2
1479	1	0	1403	2
1480	1	0	1404	1
1481	1	0	1404	2
1482	2	0	1405	2
1483	1	0	1406	2
1484	2	0	1407	2
1485	1	0	1408	2
1486	1	0	1409	2
1487	2	0	1410	2
1488	1	0	1411	2
1489	3	0	1412	2
1490	1	0	1413	2
1491	1	0	1414	2
1492	3	0	1415	2
1493	1	0	1416	2
1494	1	0	1417	2
1495	1	0	1418	2
1496	1	0	1419	2
1497	1	0	1420	2
1498	1	0	1421	1
1499	1	0	1422	2
1500	1	0	1423	2
1501	1	0	1424	1
1502	1	0	1425	1
1503	1	0	1426	2
1504	1	0	1427	2
1505	3	0	1428	2
1506	1	0	1429	1
1507	1	0	1430	2
1508	1	0	1431	1
1509	1	0	1432	2
1510	1	0	1433	2
1511	1	0	1434	2
1512	1	0	1435	1
1513	1	0	1436	2
1514	1	0	1437	2
1515	1	0	1438	1
1516	1	0	1439	1
1517	1	0	1439	2
1518	1	0	1440	2
1519	1	0	1441	2
1520	1	0	1442	1
1521	1	0	1443	2
1522	1	0	1444	1
1523	1	0	1445	2
1524	1	0	1446	1
1525	1	0	1446	2
1526	1	0	1447	2
1527	1	0	1448	2
1528	2	0	1449	2
1529	1	0	1450	2
1530	1	0	1451	2
1531	1	0	1452	2
1532	1	0	1453	2
1533	2	0	1454	2
1534	1	0	1455	1
1535	1	0	1456	1
1536	1	0	1457	2
1537	1	0	1458	2
1538	1	0	1459	1
1539	1	0	1460	2
1540	1	0	1461	1
1541	2	1	1462	1
1542	1	0	1462	2
1543	1	0	1463	2
1544	1	0	1464	2
1545	1	0	1465	1
1546	1	0	1466	2
1547	1	0	1467	2
1548	1	0	1468	2
1549	1	0	1469	2
1550	1	0	1470	1
1551	3	0	1470	2
1552	1	0	1471	2
1553	1	0	1472	2
1554	1	0	1473	2
1555	3	0	1474	2
1556	1	0	1475	2
1557	1	0	1476	1
1558	5	0	1476	2
1559	1	0	1477	2
1560	1	0	1478	2
1561	4	0	1479	2
1562	4	0	1480	2
1563	2	0	1481	2
1564	15	0	1482	2
1565	1	0	1483	2
1566	1	0	1484	2
1567	1	0	1485	2
1568	1	0	1486	2
1569	1	0	1487	2
1570	1	0	1488	2
1571	1	0	1489	2
1572	1	0	1490	1
1573	1	0	1490	2
1574	1	0	1491	2
1575	1	0	1492	2
1576	1	0	1493	2
1577	1	0	1494	2
1578	1	0	1495	2
1579	1	0	1496	2
1580	1	0	1497	1
1581	3	0	1498	2
1582	1	0	1499	2
1583	3	0	1500	1
1584	1	0	1500	2
1585	2	0	1501	2
1586	1	0	1502	2
1587	4	0	1503	1
1588	3	0	1504	2
1589	4	0	1505	1
1590	2	0	1505	2
1591	1	0	1506	2
1592	1	0	1507	2
1593	1	0	1508	2
1594	1	0	1509	2
1595	4	0	1510	2
1596	5	0	1511	2
1597	1	0	1512	2
1598	1	0	1513	2
1599	3	0	1514	1
1600	2	0	1514	2
1601	1	0	1515	2
1602	2	0	1516	2
1603	1	0	1517	2
1604	1	0	1518	2
1605	2	0	1519	1
1606	4	0	1519	2
1607	1	0	1520	2
1608	1	0	1521	2
1609	1	0	1522	2
1610	1	0	1523	1
1611	5	0	1523	2
1612	2	0	1524	1
1613	5	0	1524	2
1614	1	0	1525	2
1615	1	0	1526	2
1616	1	0	1527	2
1617	1	0	1528	1
1618	2	0	1529	2
1619	1	0	1530	1
1620	1	0	1530	2
1621	1	0	1531	1
1622	4	0	1531	2
1623	1	0	1532	2
1624	1	0	1533	1
1625	4	0	1534	2
1626	3	0	1535	2
1627	1	0	1536	1
1628	4	0	1536	2
1629	2	0	1537	2
1630	1	0	1538	2
1631	1	0	1539	2
1632	2	0	1540	2
1633	1	0	1541	1
1634	2	0	1542	2
1635	1	0	1543	1
1636	6	0	1543	2
1637	1	0	1544	1
1638	1	0	1545	2
1639	1	0	1546	2
1640	14	0	1547	2
1641	4	0	1548	2
1642	1	0	1549	2
1643	2	0	1550	2
1644	2	0	1551	1
1645	1	0	1552	2
1646	1	0	1553	2
1647	1	0	1554	2
1648	2	0	1555	2
1649	2	0	1556	2
1650	1	0	1557	2
1651	1	0	1558	2
1652	1	0	1559	2
1653	1	0	1560	1
1654	1	0	1561	2
1655	1	0	1562	2
1656	1	0	1563	1
1657	2	0	1564	2
1658	1	0	1565	1
1659	1	0	1566	2
1660	1	0	1567	2
1661	1	0	1568	2
1662	2	0	1569	2
1663	2	0	1570	2
1664	1	0	1571	2
1665	1	0	1572	2
1666	1	0	1573	2
1667	1	0	1574	2
1668	1	0	1575	2
1669	3	0	1576	2
1670	1	0	1577	1
1671	9	0	1577	2
1672	1	0	1578	1
1673	1	0	1578	2
1674	1	0	1579	2
1675	1	0	1580	2
1676	2	0	1581	2
1677	1	0	1582	2
1678	1	0	1583	2
1679	1	0	1584	2
1680	1	0	1585	2
1681	1	0	1586	1
1682	1	0	1587	2
1683	1	0	1588	2
1684	1	0	1589	2
1685	1	0	1590	2
1686	1	0	1591	2
1687	1	0	1592	2
1688	1	0	1593	2
1689	1	0	1594	2
1690	2	0	1595	2
1691	1	0	1596	1
1692	3	0	1597	2
1693	1	0	1598	1
1694	3	0	1599	2
1695	1	0	1600	2
1696	1	0	1601	1
1697	4	0	1602	1
1698	7	0	1602	2
1699	2	0	1603	2
1700	1	0	1604	2
1701	1	0	1605	1
1702	3	0	1605	2
1703	4	0	1606	2
1704	1	0	1607	2
1705	1	0	1608	2
1706	2	0	1609	2
1707	3	0	1610	1
1708	10	0	1610	2
1709	1	1	1611	2
1710	3	0	1612	2
1711	1	0	1613	2
1712	1	0	1614	2
1713	2	0	1615	2
1714	2	0	1616	2
1715	1	0	1617	1
1716	1	0	1618	2
1717	1	0	1619	1
1718	1	0	1620	2
1719	1	0	1621	2
1720	1	0	1622	2
1721	1	0	1623	2
1722	1	0	1624	2
1723	1	0	1625	1
1724	1	0	1626	2
1725	1	0	1627	2
1726	2	0	1628	1
1727	1	0	1629	2
1728	2	0	1630	2
1729	1	0	1631	1
1730	2	0	1632	2
1731	1	0	1633	1
1732	1	0	1634	1
1733	6	0	1634	2
1734	3	0	1635	2
1735	1	0	1636	1
1736	7	0	1636	2
1737	1	0	1637	2
1738	3	0	1638	2
1739	2	0	1639	2
1740	1	0	1640	1
1741	1	0	1641	2
1742	1	0	1642	2
1743	2	0	1643	2
1744	1	0	1644	2
1745	1	0	1645	1
1746	1	0	1646	1
1747	2	0	1647	2
1748	1	0	1648	2
1749	1	0	1649	2
1750	1	0	1650	1
1751	1	0	1651	2
1752	1	0	1652	1
1753	3	0	1652	2
1754	1	0	1653	2
1755	1	0	1654	2
1756	1	0	1655	1
1757	2	0	1656	2
1758	1	0	1657	2
1759	1	0	1658	1
1760	1	0	1659	2
1761	1	0	1660	2
1762	1	0	1661	1
1763	1	0	1662	2
1764	2	0	1663	2
1765	1	0	1664	2
1766	2	0	1665	2
1767	1	0	1666	2
1768	1	0	1667	2
1769	1	0	1668	1
1770	3	0	1668	2
1771	2	0	1669	2
1772	1	0	1670	2
1773	1	0	1671	1
1774	6	0	1672	2
1775	2	0	1673	2
1776	1	0	1674	2
1777	1	0	1675	2
1778	1	0	1676	1
1779	1	0	1676	2
1780	1	0	1677	2
1781	1	0	1678	2
1782	1	0	1679	1
1783	1	0	1680	2
1784	1	0	1681	2
1785	1	0	1682	2
1786	1	0	1683	1
1787	1	0	1684	1
1788	1	0	1684	2
1789	1	0	1685	2
1790	1	0	1686	2
1791	3	0	1687	2
1792	1	0	1688	2
1793	1	0	1689	2
1794	1	0	1690	1
1795	1	0	1691	2
1796	1	0	1692	2
1797	1	0	1693	2
1798	1	0	1694	2
1799	1	0	1695	2
1800	1	0	1696	2
1801	2	0	1697	1
1802	2	0	1698	2
1803	1	0	1699	2
1804	1	0	1700	2
1805	3	0	1701	2
1806	3	0	1702	2
1807	2	0	1703	2
1808	1	0	1704	1
1809	2	0	1705	2
1810	1	0	1706	2
1811	4	0	1707	2
1812	1	0	1708	2
1813	1	0	1709	1
1814	2	0	1710	2
1815	1	0	1711	2
1816	3	0	1712	2
1817	1	0	1713	2
1818	1	0	1714	2
1819	1	0	1715	2
1820	1	0	1716	2
1821	1	0	1717	2
1822	1	0	1718	2
1823	1	0	1719	2
1824	1	0	1720	2
1825	2	0	1721	2
1826	1	0	1722	2
1827	1	0	1723	2
1828	1	0	1724	2
1829	2	0	1725	2
\.


--
-- Data for Name: packages_package; Type: TABLE DATA; Schema: public; Owner: packsroi_db
--

COPY public.packages_package (id, name, price, width, height, length, is_active, created_at, packaging_price) FROM stdin;
1	بسته بزرگ	10000.00	\N	\N	\N	t	2025-07-09 10:50:41.642409+03:30	100000.00
2	بسته کوچک	5000.00	\N	\N	\N	t	2025-07-09 10:50:49.774409+03:30	65000.00
\.


--
-- Name: accounts_address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_address_id_seq', 262, true);


--
-- Name: accounts_customuser_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_customuser_id_seq', 141, true);


--
-- Name: accounts_profile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_profile_id_seq', 141, true);


--
-- Name: accounts_profile_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_profile_roles_id_seq', 149, true);


--
-- Name: accounts_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_role_id_seq', 3, true);


--
-- Name: accounts_transaction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_transaction_id_seq', 1721, true);


--
-- Name: accounts_verificationcode_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_verificationcode_id_seq', 650, true);


--
-- Name: accounts_walletbalance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.accounts_walletbalance_id_seq', 249, true);


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 68, true);


--
-- Name: carriers_carriertype_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.carriers_carriertype_id_seq', 5, true);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.django_admin_log_id_seq', 1, false);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 17, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 34, true);


--
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 1725, true);


--
-- Name: orders_orderimage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.orders_orderimage_id_seq', 2093, true);


--
-- Name: orders_orderpackage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.orders_orderpackage_id_seq', 1829, true);


--
-- Name: packages_package_id_seq; Type: SEQUENCE SET; Schema: public; Owner: packsroi_db
--

SELECT pg_catalog.setval('public.packages_package_id_seq', 2, true);


--
-- Name: accounts_address accounts_address_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_address
    ADD CONSTRAINT accounts_address_pkey PRIMARY KEY (id);


--
-- Name: accounts_customuser accounts_customuser_mobile_key; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_customuser
    ADD CONSTRAINT accounts_customuser_mobile_key UNIQUE (mobile);


--
-- Name: accounts_customuser accounts_customuser_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_customuser
    ADD CONSTRAINT accounts_customuser_pkey PRIMARY KEY (id);


--
-- Name: accounts_profile accounts_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile
    ADD CONSTRAINT accounts_profile_pkey PRIMARY KEY (id);


--
-- Name: accounts_profile_roles accounts_profile_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile_roles
    ADD CONSTRAINT accounts_profile_roles_pkey PRIMARY KEY (id);


--
-- Name: accounts_profile_roles accounts_profile_roles_profile_id_role_id_fd7cc097_uniq; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile_roles
    ADD CONSTRAINT accounts_profile_roles_profile_id_role_id_fd7cc097_uniq UNIQUE (profile_id, role_id);


--
-- Name: accounts_profile accounts_profile_user_id_key; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile
    ADD CONSTRAINT accounts_profile_user_id_key UNIQUE (user_id);


--
-- Name: accounts_role accounts_role_name_key; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_role
    ADD CONSTRAINT accounts_role_name_key UNIQUE (name);


--
-- Name: accounts_role accounts_role_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_role
    ADD CONSTRAINT accounts_role_pkey PRIMARY KEY (id);


--
-- Name: accounts_transaction accounts_transaction_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_transaction
    ADD CONSTRAINT accounts_transaction_pkey PRIMARY KEY (id);


--
-- Name: accounts_verificationcode accounts_verificationcode_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_verificationcode
    ADD CONSTRAINT accounts_verificationcode_pkey PRIMARY KEY (id);


--
-- Name: accounts_walletbalance accounts_walletbalance_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_walletbalance
    ADD CONSTRAINT accounts_walletbalance_pkey PRIMARY KEY (id);


--
-- Name: accounts_walletbalance accounts_walletbalance_user_id_role_id_2513f840_uniq; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_walletbalance
    ADD CONSTRAINT accounts_walletbalance_user_id_role_id_2513f840_uniq UNIQUE (user_id, role_id);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: carriers_carriertype carriers_carriertype_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.carriers_carriertype
    ADD CONSTRAINT carriers_carriertype_pkey PRIMARY KEY (id);


--
-- Name: carriers_carriertype carriers_carriertype_title_key; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.carriers_carriertype
    ADD CONSTRAINT carriers_carriertype_title_key UNIQUE (title);


--
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: orders_order orders_order_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_order
    ADD CONSTRAINT orders_order_pkey PRIMARY KEY (id);


--
-- Name: orders_orderimage orders_orderimage_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderimage
    ADD CONSTRAINT orders_orderimage_pkey PRIMARY KEY (id);


--
-- Name: orders_orderpackage orders_orderpackage_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderpackage
    ADD CONSTRAINT orders_orderpackage_pkey PRIMARY KEY (id);


--
-- Name: packages_package packages_package_name_key; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.packages_package
    ADD CONSTRAINT packages_package_name_key UNIQUE (name);


--
-- Name: packages_package packages_package_pkey; Type: CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.packages_package
    ADD CONSTRAINT packages_package_pkey PRIMARY KEY (id);


--
-- Name: accounts_address_user_id_c8c74ddf; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_address_user_id_c8c74ddf ON public.accounts_address USING btree (user_id);


--
-- Name: accounts_customuser_mobile_a211a2ea_like; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_customuser_mobile_a211a2ea_like ON public.accounts_customuser USING btree (mobile varchar_pattern_ops);


--
-- Name: accounts_profile_roles_profile_id_37478ac9; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_profile_roles_profile_id_37478ac9 ON public.accounts_profile_roles USING btree (profile_id);


--
-- Name: accounts_profile_roles_role_id_7804d31c; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_profile_roles_role_id_7804d31c ON public.accounts_profile_roles USING btree (role_id);


--
-- Name: accounts_role_name_2b60d248_like; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_role_name_2b60d248_like ON public.accounts_role USING btree (name varchar_pattern_ops);


--
-- Name: accounts_transaction_wallet_balance_id_6fad97a6; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_transaction_wallet_balance_id_6fad97a6 ON public.accounts_transaction USING btree (wallet_balance_id);


--
-- Name: accounts_verificationcode_user_id_91ba36e2; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_verificationcode_user_id_91ba36e2 ON public.accounts_verificationcode USING btree (user_id);


--
-- Name: accounts_walletbalance_role_id_1f91a88c; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_walletbalance_role_id_1f91a88c ON public.accounts_walletbalance USING btree (role_id);


--
-- Name: accounts_walletbalance_user_id_65027ada; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX accounts_walletbalance_user_id_65027ada ON public.accounts_walletbalance USING btree (user_id);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: carriers_carriertype_title_b3be78f3_like; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX carriers_carriertype_title_b3be78f3_like ON public.carriers_carriertype USING btree (title varchar_pattern_ops);


--
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: orders_order_address_id_0daf897b; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_order_address_id_0daf897b ON public.orders_order USING btree (address_id);


--
-- Name: orders_order_carrier_id_3cfb3f7a; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_order_carrier_id_3cfb3f7a ON public.orders_order USING btree (carrier_id);


--
-- Name: orders_order_carrier_type_id_97f8c64a; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_order_carrier_type_id_97f8c64a ON public.orders_order USING btree (carrier_type_id);


--
-- Name: orders_order_user_id_e9b59eb1; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_order_user_id_e9b59eb1 ON public.orders_order USING btree (user_id);


--
-- Name: orders_orderimage_order_id_139d0fba; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_orderimage_order_id_139d0fba ON public.orders_orderimage USING btree (order_id);


--
-- Name: orders_orderimage_uploaded_by_id_4a435e53; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_orderimage_uploaded_by_id_4a435e53 ON public.orders_orderimage USING btree (uploaded_by_id);


--
-- Name: orders_orderpackage_order_id_ae3fa795; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_orderpackage_order_id_ae3fa795 ON public.orders_orderpackage USING btree (order_id);


--
-- Name: orders_orderpackage_package_id_62beeb9e; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX orders_orderpackage_package_id_62beeb9e ON public.orders_orderpackage USING btree (package_id);


--
-- Name: packages_package_name_00867446_like; Type: INDEX; Schema: public; Owner: packsroi_db
--

CREATE INDEX packages_package_name_00867446_like ON public.packages_package USING btree (name varchar_pattern_ops);


--
-- Name: accounts_address accounts_address_user_id_c8c74ddf_fk_accounts_customuser_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_address
    ADD CONSTRAINT accounts_address_user_id_c8c74ddf_fk_accounts_customuser_id FOREIGN KEY (user_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_profile_roles accounts_profile_rol_profile_id_37478ac9_fk_accounts_; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile_roles
    ADD CONSTRAINT accounts_profile_rol_profile_id_37478ac9_fk_accounts_ FOREIGN KEY (profile_id) REFERENCES public.accounts_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_profile_roles accounts_profile_roles_role_id_7804d31c_fk_accounts_role_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile_roles
    ADD CONSTRAINT accounts_profile_roles_role_id_7804d31c_fk_accounts_role_id FOREIGN KEY (role_id) REFERENCES public.accounts_role(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_profile accounts_profile_user_id_49a85d32_fk_accounts_customuser_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_profile
    ADD CONSTRAINT accounts_profile_user_id_49a85d32_fk_accounts_customuser_id FOREIGN KEY (user_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_transaction accounts_transaction_wallet_balance_id_6fad97a6_fk_accounts_; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_transaction
    ADD CONSTRAINT accounts_transaction_wallet_balance_id_6fad97a6_fk_accounts_ FOREIGN KEY (wallet_balance_id) REFERENCES public.accounts_walletbalance(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_verificationcode accounts_verificatio_user_id_91ba36e2_fk_accounts_; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_verificationcode
    ADD CONSTRAINT accounts_verificatio_user_id_91ba36e2_fk_accounts_ FOREIGN KEY (user_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_walletbalance accounts_walletbalan_user_id_65027ada_fk_accounts_; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_walletbalance
    ADD CONSTRAINT accounts_walletbalan_user_id_65027ada_fk_accounts_ FOREIGN KEY (user_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_walletbalance accounts_walletbalance_role_id_1f91a88c_fk_accounts_role_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.accounts_walletbalance
    ADD CONSTRAINT accounts_walletbalance_role_id_1f91a88c_fk_accounts_role_id FOREIGN KEY (role_id) REFERENCES public.accounts_role(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_accounts_customuser_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_accounts_customuser_id FOREIGN KEY (user_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_order orders_order_address_id_0daf897b_fk_accounts_address_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_order
    ADD CONSTRAINT orders_order_address_id_0daf897b_fk_accounts_address_id FOREIGN KEY (address_id) REFERENCES public.accounts_address(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_order orders_order_carrier_id_3cfb3f7a_fk_accounts_customuser_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_order
    ADD CONSTRAINT orders_order_carrier_id_3cfb3f7a_fk_accounts_customuser_id FOREIGN KEY (carrier_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_order orders_order_carrier_type_id_97f8c64a_fk_carriers_; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_order
    ADD CONSTRAINT orders_order_carrier_type_id_97f8c64a_fk_carriers_ FOREIGN KEY (carrier_type_id) REFERENCES public.carriers_carriertype(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_order orders_order_user_id_e9b59eb1_fk_accounts_customuser_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_order
    ADD CONSTRAINT orders_order_user_id_e9b59eb1_fk_accounts_customuser_id FOREIGN KEY (user_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_orderimage orders_orderimage_order_id_139d0fba_fk_orders_order_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderimage
    ADD CONSTRAINT orders_orderimage_order_id_139d0fba_fk_orders_order_id FOREIGN KEY (order_id) REFERENCES public.orders_order(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_orderimage orders_orderimage_uploaded_by_id_4a435e53_fk_accounts_; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderimage
    ADD CONSTRAINT orders_orderimage_uploaded_by_id_4a435e53_fk_accounts_ FOREIGN KEY (uploaded_by_id) REFERENCES public.accounts_customuser(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_orderpackage orders_orderpackage_order_id_ae3fa795_fk_orders_order_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderpackage
    ADD CONSTRAINT orders_orderpackage_order_id_ae3fa795_fk_orders_order_id FOREIGN KEY (order_id) REFERENCES public.orders_order(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: orders_orderpackage orders_orderpackage_package_id_62beeb9e_fk_packages_package_id; Type: FK CONSTRAINT; Schema: public; Owner: packsroi_db
--

ALTER TABLE ONLY public.orders_orderpackage
    ADD CONSTRAINT orders_orderpackage_package_id_62beeb9e_fk_packages_package_id FOREIGN KEY (package_id) REFERENCES public.packages_package(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

