--
-- PostgreSQL database dump
--

\restrict IoqT6bIlc9IXR9GIM5Vm2q743YM7FOI2UyhEbNbbyMnQr0KqP2TFv2b2cLuUfDo

-- Dumped from database version 15.15 (Debian 15.15-1.pgdg13+1)
-- Dumped by pg_dump version 15.15 (Debian 15.15-1.pgdg13+1)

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
-- Name: alertas_notificacoes; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.alertas_notificacoes (
    id_alerta integer NOT NULL,
    id_validacao integer,
    tipo_destinatario character varying(100),
    identificador_destinatario character varying(255),
    tipo_alerta character varying(100) NOT NULL,
    mensagem text NOT NULL,
    status_alerta character varying(50) DEFAULT 'PENDENTE'::character varying,
    prioridade_alerta character varying(50) DEFAULT 'MEDIA'::character varying,
    data_criacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    data_dismissao timestamp without time zone
);


ALTER TABLE public.alertas_notificacoes OWNER TO onboarding;

--
-- Name: alertas_notificacoes_id_alerta_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.alertas_notificacoes_id_alerta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.alertas_notificacoes_id_alerta_seq OWNER TO onboarding;

--
-- Name: alertas_notificacoes_id_alerta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.alertas_notificacoes_id_alerta_seq OWNED BY public.alertas_notificacoes.id_alerta;


--
-- Name: candidatos; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.candidatos (
    id_candidato integer NOT NULL,
    nome_primeiro character varying(100) NOT NULL,
    nome_ultimo character varying(100) NOT NULL,
    email character varying(255),
    cpf_numero character varying(14),
    rg_numero character varying(20),
    data_nascimento date,
    numero_telefone character varying(20),
    endereco_completo text,
    status_candidato character varying(50) DEFAULT 'PENDENTE'::character varying,
    genero character varying(20),
    estado_civil character varying(50),
    nacionalidade character varying(100),
    ocupacao_atual character varying(255),
    data_criacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.candidatos OWNER TO onboarding;

--
-- Name: candidatos_id_candidato_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.candidatos_id_candidato_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.candidatos_id_candidato_seq OWNER TO onboarding;

--
-- Name: candidatos_id_candidato_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.candidatos_id_candidato_seq OWNED BY public.candidatos.id_candidato;


--
-- Name: documentos; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.documentos (
    id_documento integer NOT NULL,
    id_candidato integer,
    tipo_documento character varying(50) NOT NULL,
    numero_documento character varying(50),
    data_emissao date,
    data_validade date,
    caminho_arquivo text,
    hash_valor character varying(64),
    status_documento character varying(50) DEFAULT 'AGUARDANDO_OCR'::character varying,
    metadata_json jsonb,
    data_criacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.documentos OWNER TO onboarding;

--
-- Name: documentos_id_documento_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.documentos_id_documento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.documentos_id_documento_seq OWNER TO onboarding;

--
-- Name: documentos_id_documento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.documentos_id_documento_seq OWNED BY public.documentos.id_documento;


--
-- Name: logs_integracao; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.logs_integracao (
    id_log integer NOT NULL,
    nome_integracao character varying(100) NOT NULL,
    tipo_entidade character varying(100),
    id_entidade integer,
    status_integracao character varying(50) NOT NULL,
    mensagem text,
    detalhes_erro text,
    quantidade_tentativas integer DEFAULT 0,
    timestamp_log timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.logs_integracao OWNER TO onboarding;

--
-- Name: logs_integracao_id_log_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.logs_integracao_id_log_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.logs_integracao_id_log_seq OWNER TO onboarding;

--
-- Name: logs_integracao_id_log_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.logs_integracao_id_log_seq OWNED BY public.logs_integracao.id_log;


--
-- Name: logs_sistema; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.logs_sistema (
    id_log_sistema integer NOT NULL,
    nome_servico character varying(100),
    nivel_log character varying(50) NOT NULL,
    mensagem text NOT NULL,
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_trace character varying(255),
    id_sessao character varying(255),
    id_usuario character varying(255)
);


ALTER TABLE public.logs_sistema OWNER TO onboarding;

--
-- Name: logs_sistema_id_log_sistema_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.logs_sistema_id_log_sistema_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.logs_sistema_id_log_sistema_seq OWNER TO onboarding;

--
-- Name: logs_sistema_id_log_sistema_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.logs_sistema_id_log_sistema_seq OWNED BY public.logs_sistema.id_log_sistema;


--
-- Name: regras_validacao; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.regras_validacao (
    id_regra integer NOT NULL,
    nome_regra character varying(100) NOT NULL,
    descricao_regra text,
    expressao_regra text,
    ativa boolean DEFAULT true,
    criada_por character varying(100),
    data_vigencia date DEFAULT CURRENT_DATE,
    data_expiracao date,
    data_criacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.regras_validacao OWNER TO onboarding;

--
-- Name: regras_validacao_id_regra_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.regras_validacao_id_regra_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.regras_validacao_id_regra_seq OWNER TO onboarding;

--
-- Name: regras_validacao_id_regra_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.regras_validacao_id_regra_seq OWNED BY public.regras_validacao.id_regra;


--
-- Name: resultados_ocr; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.resultados_ocr (
    id_resultado_ocr integer NOT NULL,
    id_documento integer,
    texto_extraido text,
    campos_extraidos_json jsonb,
    versao_engine_ocr character varying(100),
    data_processamento timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    score_confianca numeric(5,2),
    saida_ocr_bruta jsonb,
    data_criacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.resultados_ocr OWNER TO onboarding;

--
-- Name: resultados_ocr_id_resultado_ocr_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.resultados_ocr_id_resultado_ocr_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.resultados_ocr_id_resultado_ocr_seq OWNER TO onboarding;

--
-- Name: resultados_ocr_id_resultado_ocr_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.resultados_ocr_id_resultado_ocr_seq OWNED BY public.resultados_ocr.id_resultado_ocr;


--
-- Name: validacoes; Type: TABLE; Schema: public; Owner: onboarding
--

CREATE TABLE public.validacoes (
    id_validacao integer NOT NULL,
    id_documento integer,
    id_regra_validacao integer,
    status_validacao character varying(50) NOT NULL,
    data_validacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_usuario_validador integer,
    comentarios_validador text,
    comentarios_revisor text,
    score_confianca numeric(5,2),
    data_criacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.validacoes OWNER TO onboarding;

--
-- Name: validacoes_id_validacao_seq; Type: SEQUENCE; Schema: public; Owner: onboarding
--

CREATE SEQUENCE public.validacoes_id_validacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.validacoes_id_validacao_seq OWNER TO onboarding;

--
-- Name: validacoes_id_validacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: onboarding
--

ALTER SEQUENCE public.validacoes_id_validacao_seq OWNED BY public.validacoes.id_validacao;


--
-- Name: alertas_notificacoes id_alerta; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.alertas_notificacoes ALTER COLUMN id_alerta SET DEFAULT nextval('public.alertas_notificacoes_id_alerta_seq'::regclass);


--
-- Name: candidatos id_candidato; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.candidatos ALTER COLUMN id_candidato SET DEFAULT nextval('public.candidatos_id_candidato_seq'::regclass);


--
-- Name: documentos id_documento; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.documentos ALTER COLUMN id_documento SET DEFAULT nextval('public.documentos_id_documento_seq'::regclass);


--
-- Name: logs_integracao id_log; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.logs_integracao ALTER COLUMN id_log SET DEFAULT nextval('public.logs_integracao_id_log_seq'::regclass);


--
-- Name: logs_sistema id_log_sistema; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.logs_sistema ALTER COLUMN id_log_sistema SET DEFAULT nextval('public.logs_sistema_id_log_sistema_seq'::regclass);


--
-- Name: regras_validacao id_regra; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.regras_validacao ALTER COLUMN id_regra SET DEFAULT nextval('public.regras_validacao_id_regra_seq'::regclass);


--
-- Name: resultados_ocr id_resultado_ocr; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.resultados_ocr ALTER COLUMN id_resultado_ocr SET DEFAULT nextval('public.resultados_ocr_id_resultado_ocr_seq'::regclass);


--
-- Name: validacoes id_validacao; Type: DEFAULT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.validacoes ALTER COLUMN id_validacao SET DEFAULT nextval('public.validacoes_id_validacao_seq'::regclass);


--
-- Name: alertas_notificacoes alertas_notificacoes_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.alertas_notificacoes
    ADD CONSTRAINT alertas_notificacoes_pkey PRIMARY KEY (id_alerta);


--
-- Name: candidatos candidatos_cpf_numero_key; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.candidatos
    ADD CONSTRAINT candidatos_cpf_numero_key UNIQUE (cpf_numero);


--
-- Name: candidatos candidatos_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.candidatos
    ADD CONSTRAINT candidatos_pkey PRIMARY KEY (id_candidato);


--
-- Name: candidatos candidatos_rg_numero_key; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.candidatos
    ADD CONSTRAINT candidatos_rg_numero_key UNIQUE (rg_numero);


--
-- Name: documentos documentos_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.documentos
    ADD CONSTRAINT documentos_pkey PRIMARY KEY (id_documento);


--
-- Name: logs_integracao logs_integracao_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.logs_integracao
    ADD CONSTRAINT logs_integracao_pkey PRIMARY KEY (id_log);


--
-- Name: logs_sistema logs_sistema_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.logs_sistema
    ADD CONSTRAINT logs_sistema_pkey PRIMARY KEY (id_log_sistema);


--
-- Name: regras_validacao regras_validacao_nome_regra_key; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.regras_validacao
    ADD CONSTRAINT regras_validacao_nome_regra_key UNIQUE (nome_regra);


--
-- Name: regras_validacao regras_validacao_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.regras_validacao
    ADD CONSTRAINT regras_validacao_pkey PRIMARY KEY (id_regra);


--
-- Name: resultados_ocr resultados_ocr_id_documento_key; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.resultados_ocr
    ADD CONSTRAINT resultados_ocr_id_documento_key UNIQUE (id_documento);


--
-- Name: resultados_ocr resultados_ocr_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.resultados_ocr
    ADD CONSTRAINT resultados_ocr_pkey PRIMARY KEY (id_resultado_ocr);


--
-- Name: validacoes validacoes_pkey; Type: CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.validacoes
    ADD CONSTRAINT validacoes_pkey PRIMARY KEY (id_validacao);


--
-- Name: idx_candidatos_cpf; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_candidatos_cpf ON public.candidatos USING btree (cpf_numero);


--
-- Name: idx_candidatos_email; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_candidatos_email ON public.candidatos USING btree (email);


--
-- Name: idx_candidatos_rg; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_candidatos_rg ON public.candidatos USING btree (rg_numero);


--
-- Name: idx_documentos_candidato; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_documentos_candidato ON public.documentos USING btree (id_candidato);


--
-- Name: idx_documentos_tipo_numero; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_documentos_tipo_numero ON public.documentos USING btree (tipo_documento, numero_documento);


--
-- Name: idx_validacoes_documento; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_validacoes_documento ON public.validacoes USING btree (id_documento);


--
-- Name: idx_validacoes_regra; Type: INDEX; Schema: public; Owner: onboarding
--

CREATE INDEX idx_validacoes_regra ON public.validacoes USING btree (id_regra_validacao);


--
-- Name: alertas_notificacoes alertas_notificacoes_id_validacao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.alertas_notificacoes
    ADD CONSTRAINT alertas_notificacoes_id_validacao_fkey FOREIGN KEY (id_validacao) REFERENCES public.validacoes(id_validacao);


--
-- Name: documentos documentos_id_candidato_fkey; Type: FK CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.documentos
    ADD CONSTRAINT documentos_id_candidato_fkey FOREIGN KEY (id_candidato) REFERENCES public.candidatos(id_candidato);


--
-- Name: resultados_ocr resultados_ocr_id_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.resultados_ocr
    ADD CONSTRAINT resultados_ocr_id_documento_fkey FOREIGN KEY (id_documento) REFERENCES public.documentos(id_documento);


--
-- Name: validacoes validacoes_id_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.validacoes
    ADD CONSTRAINT validacoes_id_documento_fkey FOREIGN KEY (id_documento) REFERENCES public.documentos(id_documento);


--
-- Name: validacoes validacoes_id_regra_validacao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: onboarding
--

ALTER TABLE ONLY public.validacoes
    ADD CONSTRAINT validacoes_id_regra_validacao_fkey FOREIGN KEY (id_regra_validacao) REFERENCES public.regras_validacao(id_regra);


--
-- PostgreSQL database dump complete
--

\unrestrict IoqT6bIlc9IXR9GIM5Vm2q743YM7FOI2UyhEbNbbyMnQr0KqP2TFv2b2cLuUfDo

