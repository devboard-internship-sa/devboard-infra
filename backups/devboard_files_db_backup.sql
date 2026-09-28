--
-- PostgreSQL database dump
--

\restrict PqbFppgZ8BZOxi2wxqNMjmSisExkTzJhnyeTXoYKt7y9WO41nzyP0kVgkOocjLR

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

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
-- Name: upload_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.upload_status AS ENUM (
    'pending',
    'completed',
    'failed'
);


ALTER TYPE public.upload_status OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO postgres;

--
-- Name: files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.files (
    id uuid NOT NULL,
    bucket_name character varying(60) NOT NULL,
    object_key text NOT NULL,
    original_filename character varying(255) NOT NULL,
    declared_content_type character varying(100) NOT NULL,
    detected_content_type character varying(100),
    file_size_bytes bigint,
    checksum_sha256 character varying(64),
    status public.upload_status NOT NULL,
    entity_type character varying(50) NOT NULL,
    entity_id uuid NOT NULL,
    uploader_id uuid NOT NULL,
    metadata jsonb NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.files OWNER TO postgres;

--
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alembic_version (version_num) FROM stdin;
059e18bc2833
\.


--
-- Data for Name: files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.files (id, bucket_name, object_key, original_filename, declared_content_type, detected_content_type, file_size_bytes, checksum_sha256, status, entity_type, entity_id, uploader_id, metadata, created_at, updated_at) FROM stdin;
060aa9e5-2e99-4503-af61-c16ce2b58293	file-uploads	project/5175e110-f6f0-48fe-b134-c4f1b6503998/2026/09/060aa9e5-2e99-4503-af61-c16ce2b58293/architecture_d2.txt	architecture_d2.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	5175e110-f6f0-48fe-b134-c4f1b6503998	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-18 09:51:18.926379+03	2026-09-18 09:57:01.846025+03
18751158-b6ae-4d37-a2dd-7a68d42b903e	file-uploads	project/6abe17e9-d153-41f1-a223-b82bcd905a6a/2026/09/18751158-b6ae-4d37-a2dd-7a68d42b903e/architecture_d1.txt	architecture_d1.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	6abe17e9-d153-41f1-a223-b82bcd905a6a	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-18 09:51:15.032327+03	2026-09-18 09:57:10.812251+03
476f25c4-9f79-4ba8-9406-f0210ce25bd5	file-uploads	project/05bc8765-eba8-4328-bf09-54de9a3484b8/2026/09/476f25c4-9f79-4ba8-9406-f0210ce25bd5/architecture_b1.txt	architecture_b1.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	05bc8765-eba8-4328-bf09-54de9a3484b8	60a19b80-8405-4382-9bfd-ea5d62834bab	{}	2026-09-18 09:51:01.143637+03	2026-09-18 09:57:21.080793+03
58f867f2-8fd6-4cd5-9fdf-17a1670f3507	file-uploads	project/d42dac3b-56fa-4428-80d0-ac021e42f9e5/2026/09/58f867f2-8fd6-4cd5-9fdf-17a1670f3507/architecture_c2.txt	architecture_c2.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	d42dac3b-56fa-4428-80d0-ac021e42f9e5	6cf75dd4-2a5d-4939-8669-907eff0b655e	{}	2026-09-18 09:51:10.90311+03	2026-09-18 09:57:27.872569+03
7eccafe9-cd20-4d20-a548-2427046c69ce	file-uploads	project/3f23952a-1136-41e5-b425-c7c3abcc5b0b/2026/09/7eccafe9-cd20-4d20-a548-2427046c69ce/architecture_a2.txt	architecture_a2.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	3f23952a-1136-41e5-b425-c7c3abcc5b0b	42935222-4f27-4b4d-8d05-c50e05ce2431	{}	2026-09-18 09:50:58.135933+03	2026-09-18 09:57:34.65601+03
93d5f3b2-c260-43c2-b0f3-09438eb24435	file-uploads	project/044d3701-8178-4d53-a9b5-b394da568bcb/2026/09/93d5f3b2-c260-43c2-b0f3-09438eb24435/architecture_b2.txt	architecture_b2.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	044d3701-8178-4d53-a9b5-b394da568bcb	60a19b80-8405-4382-9bfd-ea5d62834bab	{}	2026-09-18 09:51:04.405194+03	2026-09-18 09:57:39.340672+03
9c6d9efc-2c49-49e2-bd92-37d28d6f946b	file-uploads	project/a269884d-4704-4aaa-8b09-2b9f60da9d24/2026/09/9c6d9efc-2c49-49e2-bd92-37d28d6f946b/architecture_c1.txt	architecture_c1.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	a269884d-4704-4aaa-8b09-2b9f60da9d24	6cf75dd4-2a5d-4939-8669-907eff0b655e	{}	2026-09-18 09:51:07.552859+03	2026-09-18 09:57:46.552203+03
f6bc064b-4d9c-4835-8fb0-75492fdd4bd8	file-uploads	project/012a318c-7ab9-4eda-9d5b-6af054f85be4/2026/09/f6bc064b-4d9c-4835-8fb0-75492fdd4bd8/architecture_a1.txt	architecture_a1.txt	text/plain	text/plain	71	112a88c17530caf9c73a750af30edd5ac31acad0341e836dfcab4498e8fc2a0f	completed	project	012a318c-7ab9-4eda-9d5b-6af054f85be4	42935222-4f27-4b4d-8d05-c50e05ce2431	{}	2026-09-18 09:50:55.16314+03	2026-09-18 09:57:52.07792+03
e2d086a0-0a74-4b53-b37b-a3e5824e16ca	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/e2d086a0-0a74-4b53-b37b-a3e5824e16ca/Screenshot_2026-08-13_111329.png	Screenshot_2026-08-13_111329.png	image/png	image/png	86024	4ca41f52ba2bb3251406eedf42afbb70db46fb65bfe8bef05e53cb7a11eb0a43	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 08:25:44.483553+03	2026-09-25 08:25:47.651125+03
4d993291-1c09-4152-aa15-a57410f08ab1	file-uploads	ticket/42c7e0b7-d497-4139-bc97-3647c1294d4e/2026/09/4d993291-1c09-4152-aa15-a57410f08ab1/profile_avatar.png	profile_avatar.png	image/png	image/png	122803	3f64ec195171199832fce543a0cfa9346bc1a40c51806b0e75337727e4756083	completed	ticket	42c7e0b7-d497-4139-bc97-3647c1294d4e	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 08:30:03.796276+03	2026-09-25 08:30:06.919052+03
e0530da4-ff60-44f6-a624-b402a9ea6e8b	file-uploads	comment/ea704dc3-d7c0-4b92-b5b1-822a373d8592/2026/09/e0530da4-ff60-44f6-a624-b402a9ea6e8b/profile_avatar.png	profile_avatar.png	image/png	image/png	122803	3f64ec195171199832fce543a0cfa9346bc1a40c51806b0e75337727e4756083	completed	comment	ea704dc3-d7c0-4b92-b5b1-822a373d8592	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 08:43:06.156562+03	2026-09-25 08:43:09.037635+03
f1dd0473-be77-493d-9d4c-54f0e0f563a9	file-uploads	user/d80086fc-ad36-46f1-9a1a-a2f08050a3ab/2026/09/f1dd0473-be77-493d-9d4c-54f0e0f563a9/pdf.png	pdf.png	image/png	image/png	171226	c2aa6f4066c5bffb50104c5527200cb68f3389cd514b355e17143426dbe6834e	completed	user	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 08:55:53.051561+03	2026-09-25 08:55:56.34925+03
1893b5c9-f294-4ccc-953b-48d873174819	file-uploads	ticket/49681548-2f69-42d7-ada5-52e353a655f0/2026/09/1893b5c9-f294-4ccc-953b-48d873174819/profile_avatar.png	profile_avatar.png	image/png	image/png	122803	3f64ec195171199832fce543a0cfa9346bc1a40c51806b0e75337727e4756083	completed	ticket	49681548-2f69-42d7-ada5-52e353a655f0	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:05:25.277783+03	2026-09-25 09:05:28.595195+03
2df4719e-e6d7-45f3-8b5a-9cc8f3f4d0d0	file-uploads	user/b728ed3a-4542-4e0a-8822-35531dc61a86/2026/09/2df4719e-e6d7-45f3-8b5a-9cc8f3f4d0d0/Screenshot_2026-08-10_081743.png	Screenshot_2026-08-10_081743.png	image/png	image/png	9335	8c302f0f24b918a6ff34586d9fd4906520f967ea6a786d032f6768235834162f	completed	user	b728ed3a-4542-4e0a-8822-35531dc61a86	b728ed3a-4542-4e0a-8822-35531dc61a86	{}	2026-09-25 09:07:30.890284+03	2026-09-25 09:07:34.129666+03
556609b7-f74c-4d3f-a34d-25e9ebe0ce3e	file-uploads	user/94a8e248-63a6-43a4-99b5-a14716518605/2026/09/556609b7-f74c-4d3f-a34d-25e9ebe0ce3e/pdf.png	pdf.png	image/png	image/png	171226	c2aa6f4066c5bffb50104c5527200cb68f3389cd514b355e17143426dbe6834e	completed	user	94a8e248-63a6-43a4-99b5-a14716518605	94a8e248-63a6-43a4-99b5-a14716518605	{}	2026-09-25 09:19:00.84076+03	2026-09-25 09:19:04.356862+03
14674d81-a4f7-412b-bf47-fa0dd5328376	file-uploads	project/6abe17e9-d153-41f1-a223-b82bcd905a6a/2026/09/14674d81-a4f7-412b-bf47-fa0dd5328376/Teme_proiecte_diploma_lucrari_disertatie_2026.pdf	Teme_proiecte_diploma_lucrari_disertatie_2026.pdf	application/pdf	application/pdf	687495	dafb005fd6ebf7f0ab70d039aa7fdfedba6951c36a2f99c73b028640bcb81276	completed	project	6abe17e9-d153-41f1-a223-b82bcd905a6a	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:29:30.362428+03	2026-09-25 09:29:33.754317+03
d7e287ef-a5e1-4514-bb63-963009c9d58d	file-uploads	project/6abe17e9-d153-41f1-a223-b82bcd905a6a/2026/09/d7e287ef-a5e1-4514-bb63-963009c9d58d/Model_conventie_practica_licenta-2026-orodnator.doc	Model_conventie_practica_licenta-2026-orodnator.doc	application/msword	\N	\N	\N	failed	project	6abe17e9-d153-41f1-a223-b82bcd905a6a	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:29:58.290689+03	2026-09-25 09:30:02.016495+03
7bb4267f-52d7-44fc-9351-834abcf80b6c	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/7bb4267f-52d7-44fc-9351-834abcf80b6c/Model_conventie_practica_licenta-2026-orodnator.doc	Model_conventie_practica_licenta-2026-orodnator.doc	application/msword	\N	\N	\N	failed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:36:55.345165+03	2026-09-25 09:36:58.21615+03
a54003aa-17a7-4ee5-af73-27b84e90f8d9	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/a54003aa-17a7-4ee5-af73-27b84e90f8d9/Model_conventie_practica_licenta-2026-orodnator.doc	Model_conventie_practica_licenta-2026-orodnator.doc	application/msword	\N	\N	\N	failed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:43:44.115085+03	2026-09-25 09:43:47.431148+03
cd97eaeb-9f3c-48a3-8d30-ec436674b887	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/cd97eaeb-9f3c-48a3-8d30-ec436674b887/OIP.webp	OIP.webp	image/webp	image/webp	3420	db877a39e0f0bb5e7d720978d978fa310b17b108fde614887be07aac4d187d0a	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:44:33.609342+03	2026-09-25 09:44:36.847967+03
a8978535-e602-4990-81ce-c8ea3c12f928	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/a8978535-e602-4990-81ce-c8ea3c12f928/Teme_proiecte_diploma_lucrari_disertatie_2026.pdf	Teme_proiecte_diploma_lucrari_disertatie_2026.pdf	application/pdf	application/pdf	687495	dafb005fd6ebf7f0ab70d039aa7fdfedba6951c36a2f99c73b028640bcb81276	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:44:43.479016+03	2026-09-25 09:44:46.939416+03
ea981c55-db8b-4f70-9e8b-4c0236a8ce8b	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/ea981c55-db8b-4f70-9e8b-4c0236a8ce8b/giphy_gif.crdownload	giphy.gif.crdownload	application/octet-stream	\N	\N	\N	failed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:45:56.295215+03	2026-09-25 09:45:59.595951+03
f0dbb04f-47d0-4cfc-8ea4-0b4c1d72e7f6	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/f0dbb04f-47d0-4cfc-8ea4-0b4c1d72e7f6/giphy.gif	giphy.gif	image/gif	image/gif	931478	c5d371b5d04376508b2e19a8d5f5273226c6b00b20cc24ee1f123ced4b8883be	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:46:39.843595+03	2026-09-25 09:46:43.261362+03
c5efb11a-2d20-4985-9c0b-c1615c47bfda	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/c5efb11a-2d20-4985-9c0b-c1615c47bfda/Model_conventie_practica_licenta-2026-orodnator.doc	Model_conventie_practica_licenta-2026-orodnator.doc	application/msword	application/msword	120320	1d8282ffd580953bb4f7fe7414b5654919351478851fabe2564ca69a8a50976f	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:48:45.758216+03	2026-09-25 09:48:48.946755+03
94c2857b-69ee-4de3-b7fc-90359ad9ef9e	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/94c2857b-69ee-4de3-b7fc-90359ad9ef9e/Document_fr_titlu.docx	Document_fr_titlu.docx	application/vnd.openxmlformats-officedocument.wordprocessingml.document	application/vnd.openxmlformats-officedocument.wordprocessingml.document	6503	df1e1f2a3e75126ac7ebb72766e703fcc9cab1f3a798df70b9fb475ea9b8a4ef	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:49:17.523939+03	2026-09-25 09:49:20.874568+03
3fb9ff8e-9ec7-40d0-b6e6-29b347242cb8	file-uploads	team/f34a0b2f-7e4e-401a-804d-bcc29b64ce70/2026/09/3fb9ff8e-9ec7-40d0-b6e6-29b347242cb8/Stoica_Maria_Alexandra_Prezentare.pptx	Stoica_Maria_Alexandra_Prezentare.pptx	application/vnd.openxmlformats-officedocument.presentationml.presentation	application/vnd.openxmlformats-officedocument.presentationml.presentation	1410662	6159d281018e423911d5bb2179b5ec43d914ab056d452fb8bdd9351a802bdf4d	completed	team	f34a0b2f-7e4e-401a-804d-bcc29b64ce70	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 09:50:35.202693+03	2026-09-25 09:50:38.52429+03
364edc8a-973f-4e18-8292-8667f4317356	file-uploads	project/5175e110-f6f0-48fe-b134-c4f1b6503998/2026/09/364edc8a-973f-4e18-8292-8667f4317356/pdf.png	pdf.png	image/png	image/png	171226	c2aa6f4066c5bffb50104c5527200cb68f3389cd514b355e17143426dbe6834e	completed	project	5175e110-f6f0-48fe-b134-c4f1b6503998	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 13:43:36.043459+03	2026-09-25 13:43:39.417559+03
38a68436-c2ad-4566-a322-ea2191ff6694	file-uploads	user/5f13262e-2b89-41ed-9c2a-0fc8daed9bf4/2026/09/38a68436-c2ad-4566-a322-ea2191ff6694/8bc4b82008bb055366e6e46d9e657b19.gif	8bc4b82008bb055366e6e46d9e657b19.gif	image/gif	image/gif	868537	5c263461b4f9870b396b5a80a41e64912f3f6cd40dfa7514d8e0262fef3618d9	completed	user	5f13262e-2b89-41ed-9c2a-0fc8daed9bf4	5f13262e-2b89-41ed-9c2a-0fc8daed9bf4	{}	2026-09-25 13:45:29.3081+03	2026-09-25 13:45:32.528286+03
98cbce0a-1b04-42ba-8c70-112c125b4a4e	file-uploads	comment/5ab1c218-1428-4544-b1f5-c954777a2ee6/2026/09/98cbce0a-1b04-42ba-8c70-112c125b4a4e/8bc4b82008bb055366e6e46d9e657b19.gif	8bc4b82008bb055366e6e46d9e657b19.gif	image/gif	image/gif	868537	5c263461b4f9870b396b5a80a41e64912f3f6cd40dfa7514d8e0262fef3618d9	completed	comment	5ab1c218-1428-4544-b1f5-c954777a2ee6	5f13262e-2b89-41ed-9c2a-0fc8daed9bf4	{}	2026-09-25 13:49:14.841969+03	2026-09-25 13:49:18.211072+03
1b63224e-7f26-41bf-8c7d-7e71664781d1	file-uploads	user/bf35298b-eaf7-4e28-9603-a30a853a3163/2026/09/1b63224e-7f26-41bf-8c7d-7e71664781d1/Chart-run-cycle.gif	Chart-run-cycle.gif	image/gif	image/gif	128384	8ebaa1231c8ecd423e0a6ced9fb7b434c46ff2736ea2ce13519fa8567ceaca40	completed	user	bf35298b-eaf7-4e28-9603-a30a853a3163	bf35298b-eaf7-4e28-9603-a30a853a3163	{}	2026-09-25 13:52:09.702837+03	2026-09-25 13:52:12.858478+03
8a06ca82-1b70-4213-a70a-37a57935430f	file-uploads	user/457e1016-edcc-434d-87cf-0c9b776502f3/2026/09/8a06ca82-1b70-4213-a70a-37a57935430f/bob-minion-bye-bye-wvq1ppzf4iv2ubmz.gif	bob-minion-bye-bye-wvq1ppzf4iv2ubmz.gif	image/gif	image/gif	1348572	ae2b9596cf430e5743adb64d7281e2e0ab51ae3622c068b093cef7e3379e77b0	completed	user	457e1016-edcc-434d-87cf-0c9b776502f3	457e1016-edcc-434d-87cf-0c9b776502f3	{}	2026-09-25 13:55:24.531569+03	2026-09-25 13:55:29.273462+03
df7c0afc-e32e-463c-b6d8-fc5962ebc1db	file-uploads	team/672daac8-68a1-41f6-a0d7-fdd2adb798ce/2026/09/df7c0afc-e32e-463c-b6d8-fc5962ebc1db/profile_avatar.png	profile_avatar.png	image/png	image/png	122803	3f64ec195171199832fce543a0cfa9346bc1a40c51806b0e75337727e4756083	completed	team	672daac8-68a1-41f6-a0d7-fdd2adb798ce	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 14:51:03.566119+03	2026-09-25 14:51:06.741381+03
0912a13f-58b9-4e4c-99ee-52636e65cdb9	file-uploads	comment/05b8e226-0fcb-40c8-8e1a-2a320f905c6e/2026/09/0912a13f-58b9-4e4c-99ee-52636e65cdb9/Screenshot_2026-08-10_081743.png	Screenshot_2026-08-10_081743.png	image/png	image/png	9335	8c302f0f24b918a6ff34586d9fd4906520f967ea6a786d032f6768235834162f	completed	comment	05b8e226-0fcb-40c8-8e1a-2a320f905c6e	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 14:52:39.880851+03	2026-09-25 14:52:43.378791+03
cddc24c6-2280-48c9-9d67-b0de4f9aa588	file-uploads	ticket/3f0754f3-1e31-474f-b7ba-61795f38d006/2026/09/cddc24c6-2280-48c9-9d67-b0de4f9aa588/Screenshot_2026-08-10_083309.png	Screenshot_2026-08-10_083309.png	image/png	image/png	27880	3d643612f100c28e8853ef4cdd1b45b5b27513339fa3decf31b029b0c1800148	completed	ticket	3f0754f3-1e31-474f-b7ba-61795f38d006	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 14:52:44.840329+03	2026-09-25 14:52:47.965826+03
81713889-7877-4c23-8879-33328ce15470	file-uploads	ticket/3f0754f3-1e31-474f-b7ba-61795f38d006/2026/09/81713889-7877-4c23-8879-33328ce15470/Screenshot_2026-08-06_154853.png	Screenshot_2026-08-06_154853.png	image/png	image/png	31521	0ad16018430f4191fb1fcbfd57aff213bdcaf8aed65d1fc490e7fbfb9cfe2b26	completed	ticket	3f0754f3-1e31-474f-b7ba-61795f38d006	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-25 14:52:53.518419+03	2026-09-25 14:52:56.743537+03
d6fda527-dd18-4707-aae9-520944ac5342	file-uploads	project/5175e110-f6f0-48fe-b134-c4f1b6503998/2026/09/d6fda527-dd18-4707-aae9-520944ac5342/Teme_proiecte_diploma_lucrari_disertatie_2026.pdf	Teme_proiecte_diploma_lucrari_disertatie_2026.pdf	application/pdf	application/pdf	687495	dafb005fd6ebf7f0ab70d039aa7fdfedba6951c36a2f99c73b028640bcb81276	completed	project	5175e110-f6f0-48fe-b134-c4f1b6503998	d80086fc-ad36-46f1-9a1a-a2f08050a3ab	{}	2026-09-28 13:20:00.796796+03	2026-09-28 13:20:04.039038+03
\.


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: files files_object_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_object_key_key UNIQUE (object_key);


--
-- Name: files files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (id);


--
-- Name: idx_files_entity; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_files_entity ON public.files USING btree (entity_type, entity_id);


--
-- Name: ix_files_checksum_sha256; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_files_checksum_sha256 ON public.files USING btree (checksum_sha256);


--
-- Name: ix_files_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_files_created_at ON public.files USING btree (created_at);


--
-- Name: ix_files_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_files_status ON public.files USING btree (status);


--
-- Name: ix_files_uploader_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_files_uploader_id ON public.files USING btree (uploader_id);


--
-- PostgreSQL database dump complete
--

\unrestrict PqbFppgZ8BZOxi2wxqNMjmSisExkTzJhnyeTXoYKt7y9WO41nzyP0kVgkOocjLR

