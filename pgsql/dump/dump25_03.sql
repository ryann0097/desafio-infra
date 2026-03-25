--
-- PostgreSQL database dump
--

\restrict GzDDxyxXwkWxmIuV2tBkBbxaisqzmFTPzBd3kd8qYqoozVDMggZ0oBwWkVkDIBk

-- Dumped from database version 15.17 (Debian 15.17-1.pgdg13+1)
-- Dumped by pg_dump version 15.17 (Debian 15.17-1.pgdg13+1)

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
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id uuid NOT NULL,
    usuario_id uuid NOT NULL,
    endereco character varying(255)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- Name: item_pedido; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item_pedido (
    preco_unitario numeric(38,2) NOT NULL,
    quantidade integer NOT NULL,
    subtotal numeric(38,2),
    id uuid NOT NULL,
    id_pedido uuid NOT NULL,
    salgado_id uuid,
    descricao character varying(255) NOT NULL
);


ALTER TABLE public.item_pedido OWNER TO postgres;

--
-- Name: pedido; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pedido (
    pago boolean NOT NULL,
    valor_total numeric(38,2) NOT NULL,
    data_pedido timestamp(6) without time zone NOT NULL,
    cliente_id uuid NOT NULL,
    id uuid NOT NULL,
    status_pedido character varying(255),
    CONSTRAINT pedido_status_pedido_check CHECK (((status_pedido)::text = ANY ((ARRAY['CRIADO'::character varying, 'EM_PRODUCAO'::character varying, 'PRONTO'::character varying, 'PARA_ENTREGAR'::character varying, 'FINALIZADO'::character varying])::text[])))
);


ALTER TABLE public.pedido OWNER TO postgres;

--
-- Name: salgado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.salgado (
    preco numeric(38,2),
    id uuid NOT NULL,
    massa character varying(255),
    nome character varying(255),
    tamanho character varying(255),
    CONSTRAINT salgado_massa_check CHECK (((massa)::text = ANY ((ARRAY['FRITO'::character varying, 'ASSADO'::character varying])::text[]))),
    CONSTRAINT salgado_tamanho_check CHECK (((tamanho)::text = ANY ((ARRAY['NORMAL'::character varying, 'DE_FESTA'::character varying])::text[])))
);


ALTER TABLE public.salgado OWNER TO postgres;

--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    ativo boolean,
    data_token_aprovacao timestamp(6) without time zone,
    id uuid NOT NULL,
    email character varying(255) NOT NULL,
    nome character varying(255),
    role character varying(255),
    senha character varying(255) NOT NULL,
    status character varying(255),
    telefone character varying(255),
    token_aprovacao character varying(255),
    CONSTRAINT usuarios_role_check CHECK (((role)::text = ANY ((ARRAY['ADMIN'::character varying, 'CLIENTE'::character varying])::text[]))),
    CONSTRAINT usuarios_status_check CHECK (((status)::text = ANY ((ARRAY['ATIVO'::character varying, 'PENDENTE'::character varying, 'REJEITADO'::character varying])::text[])))
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- Name: vitrine; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vitrine (
    ativo boolean NOT NULL,
    data_ativo date,
    id uuid NOT NULL
);


ALTER TABLE public.vitrine OWNER TO postgres;

--
-- Name: vitrine_item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vitrine_item (
    disponivel boolean,
    preco numeric(38,2),
    id uuid NOT NULL,
    vitrine_id uuid NOT NULL,
    massa character varying(255),
    nome character varying(255),
    tamanho character varying(255),
    CONSTRAINT vitrine_item_massa_check CHECK (((massa)::text = ANY ((ARRAY['FRITO'::character varying, 'ASSADO'::character varying])::text[]))),
    CONSTRAINT vitrine_item_tamanho_check CHECK (((tamanho)::text = ANY ((ARRAY['NORMAL'::character varying, 'DE_FESTA'::character varying])::text[])))
);


ALTER TABLE public.vitrine_item OWNER TO postgres;

--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id, usuario_id, endereco) FROM stdin;
550e8400-e29b-41d4-a716-446655440100	550e8400-e29b-41d4-a716-446655440000	Rua Teste, 123
\.


--
-- Data for Name: item_pedido; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.item_pedido (preco_unitario, quantidade, subtotal, id, id_pedido, salgado_id, descricao) FROM stdin;
\.


--
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedido (pago, valor_total, data_pedido, cliente_id, id, status_pedido) FROM stdin;
f	13.00	2026-03-24 18:05:29.358671	550e8400-e29b-41d4-a716-446655440100	550e8400-e29b-41d4-a716-446655440200	CRIADO
\.


--
-- Data for Name: salgado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salgado (preco, id, massa, nome, tamanho) FROM stdin;
6.50	a05884c8-54d0-4512-a04a-51cb74574bb0	FRITO	Coxinha	NORMAL
10.00	2abdd7b3-e011-4fa5-925d-27b28dfc17c6	FRITO	Coxinha Festa	DE_FESTA
7.00	0c51b229-4410-4b89-b75e-c73355b1ff36	ASSADO	Esfirra	NORMAL
12.00	1d5cece4-8e47-4cac-acbb-25402833705a	ASSADO	Esfirra Festa	DE_FESTA
8.50	72e279f8-e319-40dc-819a-7fb93f20e5a3	FRITO	Pastel	NORMAL
14.00	e8244ef0-5b14-4a50-a991-0287e4bd4236	FRITO	Pastel Festa	DE_FESTA
7.50	75971f1b-3080-45a3-b4ba-1dcb983077bb	ASSADO	Empada	NORMAL
13.00	4c2123ec-0067-4b0a-8abd-1f8b92c5648a	ASSADO	Empada Festa	DE_FESTA
5.50	aac8609c-51c4-4a03-9b30-b79d9808690b	FRITO	Bolinho de queijo	NORMAL
9.00	ecd733d3-48c4-46a9-8703-9e83013fa0db	FRITO	Bolinho de queijo Festa	DE_FESTA
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (ativo, data_token_aprovacao, id, email, nome, role, senha, status, telefone, token_aprovacao) FROM stdin;
t	\N	550e8400-e29b-41d4-a716-446655440000	cliente@test.com	Cliente Teste	CLIENTE	$2a$10$2Ojtg6c7Ui4EzMS3V2rvP.59s0ZO1zqHgW1N5vYzDbBuOcQeMjS5O	ATIVO	11987654321	\N
t	\N	550e8400-e29b-41d4-a716-446655440001	admin@test.com	Admin Teste	ADMIN	$2a$10$2Ojtg6c7Ui4EzMS3V2rvP.59s0ZO1zqHgW1N5vYzDbBuOcQeMjS5O	ATIVO	11987654322	\N
\.


--
-- Data for Name: vitrine; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vitrine (ativo, data_ativo, id) FROM stdin;
\.


--
-- Data for Name: vitrine_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vitrine_item (disponivel, preco, id, vitrine_id, massa, nome, tamanho) FROM stdin;
\.


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id);


--
-- Name: clientes clientes_usuario_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_usuario_id_key UNIQUE (usuario_id);


--
-- Name: item_pedido item_pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_pedido
    ADD CONSTRAINT item_pedido_pkey PRIMARY KEY (id);


--
-- Name: pedido pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_pkey PRIMARY KEY (id);


--
-- Name: salgado salgado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salgado
    ADD CONSTRAINT salgado_pkey PRIMARY KEY (id);


--
-- Name: usuarios usuarios_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_email_key UNIQUE (email);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- Name: vitrine_item vitrine_item_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vitrine_item
    ADD CONSTRAINT vitrine_item_pkey PRIMARY KEY (id);


--
-- Name: vitrine vitrine_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vitrine
    ADD CONSTRAINT vitrine_pkey PRIMARY KEY (id);


--
-- Name: vitrine_item fk7hdlo9wv22pabwr5fk8luf1xv; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vitrine_item
    ADD CONSTRAINT fk7hdlo9wv22pabwr5fk8luf1xv FOREIGN KEY (vitrine_id) REFERENCES public.vitrine(id);


--
-- Name: pedido fkdaj89qjvckr7m387qpkvuqw5s; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT fkdaj89qjvckr7m387qpkvuqw5s FOREIGN KEY (cliente_id) REFERENCES public.clientes(id);


--
-- Name: clientes fkk6iwsq3kts1bblivkjy6epajx; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT fkk6iwsq3kts1bblivkjy6epajx FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- Name: item_pedido fknjghutiejefh2auj9bnpf9sp7; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_pedido
    ADD CONSTRAINT fknjghutiejefh2auj9bnpf9sp7 FOREIGN KEY (id_pedido) REFERENCES public.pedido(id);


--
-- Name: item_pedido fkqgb049jcn07lqnjyxybsnnmst; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_pedido
    ADD CONSTRAINT fkqgb049jcn07lqnjyxybsnnmst FOREIGN KEY (salgado_id) REFERENCES public.salgado(id);


--
-- PostgreSQL database dump complete
--

\unrestrict GzDDxyxXwkWxmIuV2tBkBbxaisqzmFTPzBd3kd8qYqoozVDMggZ0oBwWkVkDIBk

