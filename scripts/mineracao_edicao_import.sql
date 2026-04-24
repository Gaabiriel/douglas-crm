-- ═══════════════════════════════════════════════════════
--  INSERT — Edição Mineração (351 empresas + contatos)
--  Publicação vinculada: Edição Mineração (type = 'revista')
--  Execute no Supabase SQL Editor
-- ═══════════════════════════════════════════════════════
-- Substitua <SEU_USER_ID> pelo UUID do seu usuário

DO $$
DECLARE
  uid     uuid := '<SEU_USER_ID>';
  pub_id  uuid;
  co_id   uuid;
BEGIN
  SELECT id INTO pub_id FROM publications
    WHERE name ILIKE '%mineraç%' AND type = 'revista'
    LIMIT 1;

  IF pub_id IS NULL THEN
    RAISE NOTICE 'Publicação Edição Mineração não encontrada. Crie-a primeiro.';
    RETURN;
  END IF;


  -- All Indústria De Lubrificantes Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('All Indústria De Lubrificantes Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia. José Benedito De Paiva, 4185'),
      city    = COALESCE(NULLIF(city,''),    'São Gonçalo Do Sapucaí'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '37490-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('José Rodrigues'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'José Rodrigues', 'executivo', now());
    END IF;
  END IF;

  -- 4Tech
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('4Tech')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Gerônimo Braga, 595'),
      city    = COALESCE(NULLIF(city,''),    'Americana'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13478-713'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Miriane Morita'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Miriane Morita', 'executivo', now());
    END IF;
  END IF;

  -- A.T. I. Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('A.T. I. Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Omilio Monteiro Soares, 260'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81030-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fernando Petri'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fernando Petri', 'executivo', now());
    END IF;
  END IF;

  -- ABA CORRENTES E ENGRENAGES EIRELI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ABA CORRENTES E ENGRENAGES EIRELI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dr. Thomaz Alberto Wateley 1191'),
      city    = COALESCE(NULLIF(city,''),    'Batatais'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '14315-790'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ADAUTO LUIS MARINHEIRO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ADAUTO LUIS MARINHEIRO', 'executivo', now());
    END IF;
  END IF;

  -- Açovisa Indústria e Comercio e Aços Especiais Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Açovisa Indústria e Comercio e Aços Especiais Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. João Bassi, 503 - Parque Industrial Ferreira Fernandes'),
      city    = COALESCE(NULLIF(city,''),    'GUARULHOS'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07172-440'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Giovanni Marques'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Giovanni Marques', 'executivo', now());
    END IF;
  END IF;

  -- ACRO CABOS DE AÇO
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ACRO CABOS DE AÇO')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Nilton Coelho de Andrade, 1326 - Parque Novo Mundo'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '02167-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Thais Domingues'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Thais Domingues', 'executivo', now());
    END IF;
  END IF;

  -- Africa DDB Brasil Publicidade LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Africa DDB Brasil Publicidade LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AV BRIGADEIRO FARIA LIMA, 3477 - - 3º ANDAR-BL B'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04538-133'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ramon Andrade'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ramon Andrade', 'executivo', now());
    END IF;
  END IF;

  -- AIZ INDUSTRIA DE MAQUINAS E IMPLEMENTOS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('AIZ INDUSTRIA DE MAQUINAS E IMPLEMENTOS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA JOROSLAU SOCHAKI, 389'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83324-432'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('GILSILENE VICILLI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'GILSILENE VICILLI', 'executivo', now());
    END IF;
  END IF;

  -- ALTAVE INDUSTRIA COM. E EXP DE AERONAVES S/A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ALTAVE INDUSTRIA COM. E EXP DE AERONAVES S/A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada Doutor Altino Bondensan, 500 Parque Tecnológico - Sala 1102'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12.247-016'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JOÃO MARCELO ZANROSSO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JOÃO MARCELO ZANROSSO', 'executivo', now());
    END IF;
  END IF;

  -- Altmann S.A Importação e Comercio
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Altmann S.A Importação e Comercio')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Dr Chucri Zaidan, 1550 – Conj 1701 - 17° andar'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04711-130'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Juliana Franciscon'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Juliana Franciscon', 'executivo', now());
    END IF;
  END IF;

  -- Amatools Ferramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Amatools Ferramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Dois Córregos, 2650'),
      city    = COALESCE(NULLIF(city,''),    'Piracicaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13420-835'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabricio Montanari'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabricio Montanari', 'executivo', now());
    END IF;
  END IF;

  -- Amazonlab Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Amazonlab Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Antonio Moleta Filho 970'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83.015-500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('VAGNER GARCIA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'VAGNER GARCIA', 'executivo', now());
    END IF;
  END IF;

  -- Amperi Soluções Industriais - HT Instruments
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Amperi Soluções Industriais - HT Instruments')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Joaquim Francisco Castelar, 55 Faz. Sta Cândida'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13087-550'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ana Carolina Luciano'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ana Carolina Luciano', 'executivo', now());
    END IF;
  END IF;

  -- Anamet
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Anamet')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Olavo Bilac, 242'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04671-050'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Hernan Murua'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Hernan Murua', 'executivo', now());
    END IF;
  END IF;

  -- Andmax Equipamentos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Andmax Equipamentos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Papa João Paulo I, 2135'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07170-350'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sueli Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sueli Silva', 'executivo', now());
    END IF;
  END IF;

  -- Andorinha Comercial Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Andorinha Comercial Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Estácio de Sá, 1.360'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13080-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabricio Pereira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabricio Pereira', 'executivo', now());
    END IF;
  END IF;

  -- Andrade Máquinas Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Andrade Máquinas Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida São Paulo, 125'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07052-160'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Cesar Augusto'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Cesar Augusto', 'executivo', now());
    END IF;
  END IF;

  -- ANDRITZ SEPARATION Ind. e Com. de Equip. de Filtração Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ANDRITZ SEPARATION Ind. e Com. de Equip. de Filtração Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Progresso, 450'),
      city    = COALESCE(NULLIF(city,''),    'Pomerode'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89107-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('SHEILA IVERS'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'SHEILA IVERS', 'executivo', now());
    END IF;
  END IF;

  -- ANDRITZ SEPARATION Ind. e Com. de Equip. de Filtração Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ANDRITZ SEPARATION Ind. e Com. de Equip. de Filtração Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Progresso, 450'),
      city    = COALESCE(NULLIF(city,''),    'Pomerode'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89107-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Thyana Hansen'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Thyana Hansen', 'executivo', now());
    END IF;
  END IF;

  -- Anhanguera Ferrramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Anhanguera Ferrramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ronald Cladstone Negri, 375'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13069-472'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Priscila Procópio'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Priscila Procópio', 'executivo', now());
    END IF;
  END IF;

  -- Anhanguera Ferrramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Anhanguera Ferrramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ronald Cladstone Negri, 375'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13069-472'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Bruno Cotrin'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Bruno Cotrin', 'executivo', now());
    END IF;
  END IF;

  -- Anhanguera Ferrramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Anhanguera Ferrramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ronald Cladstone Negri, 375'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13069-472'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Hugo Cotrin'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Hugo Cotrin', 'executivo', now());
    END IF;
  END IF;

  -- Antares Acoplamentos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Antares Acoplamentos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Mario Soldatelli, 301'),
      city    = COALESCE(NULLIF(city,''),    'Caxias do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95041-350'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('José Cristiano Daudt'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'José Cristiano Daudt', 'executivo', now());
    END IF;
  END IF;

  -- Antares Acoplamentos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Antares Acoplamentos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Mario Soldatelli, 302'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95041-350'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Suzana Elisa Siqueira Daudt'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Suzana Elisa Siqueira Daudt', 'executivo', now());
    END IF;
  END IF;

  -- API
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('API')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Doutor Altino Bondesan, 500'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12247 016'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mariana Batista'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mariana Batista', 'executivo', now());
    END IF;
  END IF;

  -- AQUASTAR INDÚSTRIA E COMÉRCIO LTDA - ME
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('AQUASTAR INDÚSTRIA E COMÉRCIO LTDA - ME')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia BR-277 Ponta Grossa – Curitiba nº 1455 – Barracão 02'),
      city    = COALESCE(NULLIF(city,''),    'Campo Largo'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83.608-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('José Donizete dos Santos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'José Donizete dos Santos', 'executivo', now());
    END IF;
  END IF;

  -- ARSTA INDUSTRIA E COMERCIO ELETRÔNICA EIRELI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ARSTA INDUSTRIA E COMERCIO ELETRÔNICA EIRELI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Frei Tiago de Cavedine n.º 35'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04387-350'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sérgio Teixeira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sérgio Teixeira', 'executivo', now());
    END IF;
  END IF;

  -- Aumaq RS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Aumaq RS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Delmar Machado dos Santos, 188'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95112 280'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Maicon  Forchesato'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Maicon  Forchesato', 'executivo', now());
    END IF;
  END IF;

  -- AUTONICS DO BRASIL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('AUTONICS DO BRASIL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Bragança Paulista, 678'),
      city    = COALESCE(NULLIF(city,''),    'SÃO PAULO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04727-001'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JULIANA CARPINELLI BARBOSA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JULIANA CARPINELLI BARBOSA', 'executivo', now());
    END IF;
  END IF;

  -- Autrax Equipamentos Ambiental
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Autrax Equipamentos Ambiental')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Águia, 210'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89220-140'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sebastião Cavagnolli Filho'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sebastião Cavagnolli Filho', 'executivo', now());
    END IF;
  END IF;

  -- B.LOTTI MOVIMENTACAO DE CARGAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('B.LOTTI MOVIMENTACAO DE CARGAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Km 60, BR-280, 15765'),
      city    = COALESCE(NULLIF(city,''),    'Guaramirim'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89270-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabiano Pilotti'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabiano Pilotti', 'executivo', now());
    END IF;
  END IF;

  -- B.LOTTI MOVIMENTACAO DE CARGAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('B.LOTTI MOVIMENTACAO DE CARGAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Km 60, BR-280, 15765'),
      city    = COALESCE(NULLIF(city,''),    'Guaramirim'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89270-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Lucimar Dressler'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Lucimar Dressler', 'executivo', now());
    END IF;
  END IF;

  -- Balmer
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Balmer')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'BR 285 - KM 456,4 - s/n'),
      city    = COALESCE(NULLIF(city,''),    'Ijuí'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '98700-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Maiquel Silva Kelm'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Maiquel Silva Kelm', 'executivo', now());
    END IF;
  END IF;

  -- Bastian Solutions
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Bastian Solutions')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua: Mário Giordano 146, bloco 02, salas 21 e 22, 2º Andar Condomínio Villa Bella Office'),
      city    = COALESCE(NULLIF(city,''),    'Paulínia'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13.140-614'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Alexandre Araújo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Alexandre Araújo', 'executivo', now());
    END IF;
  END IF;

  -- BAW Brasil Indústria e Comércio
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BAW Brasil Indústria e Comércio')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Antônio Rossato, 147'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95013-090'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Darci Afonso Haas'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Darci Afonso Haas', 'executivo', now());
    END IF;
  END IF;

  -- BBA - Belgo Bekaert Arames
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BBA - Belgo Bekaert Arames')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. General David Sarnoff, 909 A'),
      city    = COALESCE(NULLIF(city,''),    'Contagem'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '32210-110'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Flavia Lopes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Flavia Lopes', 'executivo', now());
    END IF;
  END IF;

  -- Bel Air Pneumática
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Bel Air Pneumática')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Itapetininga, 28'),
      city    = COALESCE(NULLIF(city,''),    'Novo Hamburgo'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93330-080'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Raquel Godoy'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Raquel Godoy', 'executivo', now());
    END IF;
  END IF;

  -- BELENUS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BELENUS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA COMENDADOR JOÃO LUCAS, 300'),
      city    = COALESCE(NULLIF(city,''),    'VINHEDO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13280-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('FABIO RODRIGUES'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'FABIO RODRIGUES', 'executivo', now());
    END IF;
  END IF;

  -- Benner
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Benner')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Iracema Lucas, 450'),
      city    = COALESCE(NULLIF(city,''),    'Vinhedo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13288-172'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Paula Neves'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Paula Neves', 'executivo', now());
    END IF;
  END IF;

  -- BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Princesa Isabel, 71'),
      city    = COALESCE(NULLIF(city,''),    'Araras'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13601-051'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JOSÉ ANTÔNIO RAMPAZZO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JOSÉ ANTÔNIO RAMPAZZO', 'executivo', now());
    END IF;
  END IF;

  -- BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Princesa Isabel, 71'),
      city    = COALESCE(NULLIF(city,''),    'Araras'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13601-051'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JOSÉ ABÍLIO BAGGIO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JOSÉ ABÍLIO BAGGIO', 'executivo', now());
    END IF;
  END IF;

  -- BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Princesa Isabel, 71'),
      city    = COALESCE(NULLIF(city,''),    'Araras'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13601-051'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JOÃO BATISTA BOSCHIERO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JOÃO BATISTA BOSCHIERO', 'executivo', now());
    END IF;
  END IF;

  -- BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BERG STEEL S/A. FÁBRICA BRASILEIRA DE FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Princesa Isabel, 71'),
      city    = COALESCE(NULLIF(city,''),    'Araras'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13601-051'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Talitha Baggio Chiarotti'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Talitha Baggio Chiarotti', 'executivo', now());
    END IF;
  END IF;

  -- Beta
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Beta')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada Velha de Cotia, 480'),
      city    = COALESCE(NULLIF(city,''),    'Cotia'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06712 430'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Lucas Moraes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Lucas Moraes', 'executivo', now());
    END IF;
  END IF;

  -- Betomaq Industrial Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Betomaq Industrial Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Berna, 105'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04774-020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('WALTER Gianfaldoni'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'WALTER Gianfaldoni', 'executivo', now());
    END IF;
  END IF;

  -- Betomaq Industrial Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Betomaq Industrial Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Berna, 105'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04774-020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gabriel Batbosa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gabriel Batbosa', 'executivo', now());
    END IF;
  END IF;

  -- Bompel Indústria de Calçados Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Bompel Indústria de Calçados Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Luiz Segundo Rossoni, 539'),
      city    = COALESCE(NULLIF(city,''),    'Toledo'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '85901 170'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Patrícia Coser'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Patrícia Coser', 'executivo', now());
    END IF;
  END IF;

  -- Bracol - BSB Safety
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Bracol - BSB Safety')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida São Paulo 1805'),
      city    = COALESCE(NULLIF(city,''),    'Lins'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '16403266'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jhones Robison'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jhones Robison', 'executivo', now());
    END IF;
  END IF;

  -- BRANCO MOTORES LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BRANCO MOTORES LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA TENENTE BENEDITO NEPOMUCENO 153'),
      city    = COALESCE(NULLIF(city,''),    'Araucária'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83705-190'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mayara Amaral'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mayara Amaral', 'executivo', now());
    END IF;
  END IF;

  -- Brenner Queimadores
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Brenner Queimadores')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tiradentes, 798'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89211 135'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carlos Eduardo Mattos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carlos Eduardo Mattos', 'executivo', now());
    END IF;
  END IF;

  -- Brevil Bremer & Marcovil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Brevil Bremer & Marcovil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Lilly Bremer, 111 - BR - 470, Km 137'),
      city    = COALESCE(NULLIF(city,''),    'Rio do Sul'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89162-454'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gabriela Pageno'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gabriela Pageno', 'executivo', now());
    END IF;
  END IF;

  -- BSBIOS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BSBIOS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'BR 285, KM 294, s/nº'),
      city    = COALESCE(NULLIF(city,''),    'Passo Fundo'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '99050-700'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Leticia Fazolin'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Leticia Fazolin', 'executivo', now());
    END IF;
  END IF;

  -- BTFIXO – COMÉRCIO DE FERRAMENTAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('BTFIXO – COMÉRCIO DE FERRAMENTAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Jacob Cemin, 68'),
      city    = COALESCE(NULLIF(city,''),    'Caxias do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95.041-230'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Neimar Tonin'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Neimar Tonin', 'executivo', now());
    END IF;
  END IF;

  -- Carbografite Equipamentos Industriais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Carbografite Equipamentos Industriais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada União e Indústria, 15.500'),
      city    = COALESCE(NULLIF(city,''),    'Petrópolis'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '25750-226'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Patricia Carvalho'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Patricia Carvalho', 'executivo', now());
    END IF;
  END IF;

  -- CARLOS MAGNO CARDOSO DE JESUS ME (MAG EQUIPAMENTOS)
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CARLOS MAGNO CARDOSO DE JESUS ME (MAG EQUIPAMENTOS)')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Rolf Brumer, 136'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89.237-220'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carlos Magno Cardoso de Jesus'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carlos Magno Cardoso de Jesus', 'executivo', now());
    END IF;
  END IF;

  -- CASA DOS RODIZIOS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CASA DOS RODIZIOS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua do Gasômetro, 683'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03004-001'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Renato Schioppa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Renato Schioppa', 'executivo', now());
    END IF;
  END IF;

  -- Cavaco Store
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Cavaco Store')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Odair Rotella 90'),
      city    = COALESCE(NULLIF(city,''),    'Vinhedo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13280-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Patricia Parra Scaff'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Patricia Parra Scaff', 'executivo', now());
    END IF;
  END IF;

  -- CBD
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CBD')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Mitsuharu Matsushita, 298'),
      city    = COALESCE(NULLIF(city,''),    'Suzano'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '08653 015'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Kátia Ueda'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Kátia Ueda', 'executivo', now());
    END IF;
  END IF;

  -- CEJN
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CEJN')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia BR 277 Km 2 - 2050'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '82305 100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Michelli Petryk'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Michelli Petryk', 'executivo', now());
    END IF;
  END IF;

  -- Celmar
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Celmar')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Condessa Elisabeth de Rabiano, 930'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03074 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ingrid Caliman'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ingrid Caliman', 'executivo', now());
    END IF;
  END IF;

  -- Ciser
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Ciser')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Carlos Frederico Adolfo Schneider, 70'),
      city    = COALESCE(NULLIF(city,''),    'Joinvile'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89205-070'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jaqueline Weis'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jaqueline Weis', 'executivo', now());
    END IF;
  END IF;

  -- Clarus Technology
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Clarus Technology')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Via Anhanguera, KM 123 - Bosque dos Ipes'),
      city    = COALESCE(NULLIF(city,''),    'Americana'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13475-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fernando Penachin'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fernando Penachin', 'executivo', now());
    END IF;
  END IF;

  -- Cofermeta Ferramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Cofermeta Ferramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Manoel Pereira Mendes, 333'),
      city    = COALESCE(NULLIF(city,''),    'Contagem'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '32010-040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Leonardo Henrique'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Leonardo Henrique', 'executivo', now());
    END IF;
  END IF;

  -- Colson Rodas & Rodízios
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Colson Rodas & Rodízios')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua das Palmeiras, 350'),
      city    = COALESCE(NULLIF(city,''),    'Araucária'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83705-500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Michele Muniz'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Michele Muniz', 'executivo', now());
    END IF;
  END IF;

  -- Colson Rodas & Rodízios
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Colson Rodas & Rodízios')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua das Palmeiras, 350'),
      city    = COALESCE(NULLIF(city,''),    'Araucária'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83705-500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Eloir Padilha Junior'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Eloir Padilha Junior', 'executivo', now());
    END IF;
  END IF;

  -- Colson Rodas & Rodízios
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Colson Rodas & Rodízios')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua das Palmeiras, 350'),
      city    = COALESCE(NULLIF(city,''),    'Araucária'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83705-500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Johnny Bassani'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Johnny Bassani', 'executivo', now());
    END IF;
  END IF;

  -- COMIL SILOS E SECADORES LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('COMIL SILOS E SECADORES LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Aracy Tanaka Biazetto, Distrito Industrial, nº 16450'),
      city    = COALESCE(NULLIF(city,''),    'Cascavel'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '85804-605'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Daiane Paula Souza Monteiro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Daiane Paula Souza Monteiro', 'executivo', now());
    END IF;
  END IF;

  -- CONAULT
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CONAULT')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada Louís Pasteur, 382 Parque Industrial do Pinheirinho'),
      city    = COALESCE(NULLIF(city,''),    'Embu das Artes'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06835-701'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('LUCAS OLIVEIRA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'LUCAS OLIVEIRA', 'executivo', now());
    END IF;
  END IF;

  -- Conforto Artefatos de Couro Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Conforto Artefatos de Couro Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Vital Brasil, 65'),
      city    = COALESCE(NULLIF(city,''),    'Estância Velha'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93.608-210'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rochele Veit'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rochele Veit', 'executivo', now());
    END IF;
  END IF;

  -- CONOZCA, FABRICAÇÃO, COMÉRCIO E SERVIÇOS DE GERADORES LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CONOZCA, FABRICAÇÃO, COMÉRCIO E SERVIÇOS DE GERADORES LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Presidente Tancredo Neves, 297'),
      city    = COALESCE(NULLIF(city,''),    'Paulista'),
      state   = COALESCE(NULLIF(state,''),   'PE'),
      cep     = COALESCE(NULLIF(cep,''),     '53.409-190'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JONATHAS GOUVEIA DE SOUZA LUNA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JONATHAS GOUVEIA DE SOUZA LUNA', 'executivo', now());
    END IF;
  END IF;

  -- CONTECH INDÚSTRIA E COMERCIO DE EQUIPAMENTOS ELETRÔNICOS LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CONTECH INDÚSTRIA E COMERCIO DE EQUIPAMENTOS ELETRÔNICOS LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Dr. Lino de Moraes Leme, 1094'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04360 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('IVAN NOGUEIRA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'IVAN NOGUEIRA', 'executivo', now());
    END IF;
  END IF;

  -- CONTINENTAL FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CONTINENTAL FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA SÃO PAULO 603'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95050-450'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ALEXANDRE DANI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ALEXANDRE DANI', 'executivo', now());
    END IF;
  END IF;

  -- CONTINENTAL FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CONTINENTAL FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA SÃO PAULO 603'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95050-450'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Paula Dani'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Paula Dani', 'executivo', now());
    END IF;
  END IF;

  -- CONTINENTAL FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CONTINENTAL FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA SÃO PAULO 603'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95050-450'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gustavo Dani'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gustavo Dani', 'executivo', now());
    END IF;
  END IF;

  -- COPEL COMERCIALIZAÇÃO S.A.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('COPEL COMERCIALIZAÇÃO S.A.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA CORONEL  DULCIDIO, 800'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '80420-170'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Daniela Castiti'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Daniela Castiti', 'executivo', now());
    END IF;
  END IF;

  -- Coppercabos - Fios e Cabos Elétricos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Coppercabos - Fios e Cabos Elétricos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Doutor Sebastião H. da Cunha Pontes, 8500, - Galpão Q2'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12.238-365'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Joyce Perpetuo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Joyce Perpetuo', 'executivo', now());
    END IF;
  END IF;

  -- Croácia Elevação e Movimentação de Cargas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Croácia Elevação e Movimentação de Cargas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dr. Simão Kossobudski, 917'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81730-410'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Viviane de Melo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Viviane de Melo', 'executivo', now());
    END IF;
  END IF;

  -- Croácia Elevação e Movimentação de Cargas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Croácia Elevação e Movimentação de Cargas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dr. Simão Kossobudski, 917'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81730-410'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Vera Gorges'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Vera Gorges', 'executivo', now());
    END IF;
  END IF;

  -- CTA ULTRASONIC SYSTEMS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('CTA ULTRASONIC SYSTEMS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia Vital Brazil 99 - BR 267'),
      city    = COALESCE(NULLIF(city,''),    'Campanha'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '37400-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mariangela Ayres Fonseca'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mariangela Ayres Fonseca', 'executivo', now());
    END IF;
  END IF;

  -- D.G.E. INDUSTRIA MECÂNICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('D.G.E. INDUSTRIA MECÂNICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA DAVID CAMPISTA, 1300'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83045-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Edmar Dias'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Edmar Dias', 'executivo', now());
    END IF;
  END IF;

  -- Dalca do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Dalca do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Antônio Longhi, Lot. Industrial Panazzolo 505'),
      city    = COALESCE(NULLIF(city,''),    'Bento Gonçalves'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95705-758'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Bruno Dal Fré'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Bruno Dal Fré', 'executivo', now());
    END IF;
  END IF;

  -- DANNY EPI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DANNY EPI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Joseph Zarzour, nº 93, 15º andar'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07020-081'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ANDRÉ SUDRÉ'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ANDRÉ SUDRÉ', 'executivo', now());
    END IF;
  END IF;

  -- DANNY EPI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DANNY EPI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Joseph Zarzour, nº 93, 15º andar'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07020-081'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Viviane Fernandes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Viviane Fernandes', 'executivo', now());
    END IF;
  END IF;

  -- DCTech Systems
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DCTech Systems')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida dos Estados, 6144 Predio K05'),
      city    = COALESCE(NULLIF(city,''),    'Santo André'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09290 520'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('André Bernal'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'André Bernal', 'executivo', now());
    END IF;
  END IF;

  -- Decatec
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Decatec')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Guilherme Ceolin, 615C'),
      city    = COALESCE(NULLIF(city,''),    'Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83321-220'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luis Fernando Callegari'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luis Fernando Callegari', 'executivo', now());
    END IF;
  END IF;

  -- Delta Mobilidade Industrial
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Delta Mobilidade Industrial')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua José Monteiro Nunes, 300'),
      city    = COALESCE(NULLIF(city,''),    'Itatiba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13255-160'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gustavo Basilio'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gustavo Basilio', 'executivo', now());
    END IF;
  END IF;

  -- Delta Mobilidade Industrial
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Delta Mobilidade Industrial')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua José Monteiro Nunes, 300'),
      city    = COALESCE(NULLIF(city,''),    'Itatiba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13255-160'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Henrique Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Henrique Silva', 'executivo', now());
    END IF;
  END IF;

  -- Digimess Instrumentos de Precisão Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Digimess Instrumentos de Precisão Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua da Mooca, 1807'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03103-003'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Juliana Carrillo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Juliana Carrillo', 'executivo', now());
    END IF;
  END IF;

  -- DJ Primus
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DJ Primus')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Francisco Isoldi, 251'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05441 040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gisele Nobre'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gisele Nobre', 'executivo', now());
    END IF;
  END IF;

  -- DMS GRUPO DE COMUNICAÇÃO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DMS GRUPO DE COMUNICAÇÃO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA DA GLORIA, 72 7o ANDAR'),
      city    = COALESCE(NULLIF(city,''),    'CURITIBA'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '80030-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mayara Novaes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mayara Novaes', 'executivo', now());
    END IF;
  END IF;

  -- Drawind Engenharia de Projetos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Drawind Engenharia de Projetos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua dos Timbiras 2237 - 4 andar'),
      city    = COALESCE(NULLIF(city,''),    'Belo Horizonte'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '30140-069'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carollyne Alessandra'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carollyne Alessandra', 'executivo', now());
    END IF;
  END IF;

  -- DURAFERRO Indústria e Comércio Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DURAFERRO Indústria e Comércio Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada Municipal Elihu Root, KM 3 - Núcleo Araruna'),
      city    = COALESCE(NULLIF(city,''),    'ARARAS'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '013600-970'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fagner Santos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fagner Santos', 'executivo', now());
    END IF;
  END IF;

  -- DVP BRASIL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DVP BRASIL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Dr. Souza Brito, 122'),
      city    = COALESCE(NULLIF(city,''),    'CAMPINAS'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13040-012'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('DIRCE CONSORTE'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'DIRCE CONSORTE', 'executivo', now());
    END IF;
  END IF;

  -- DYNAR AUTOMATIZAÇÃO INDUSTRIAL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DYNAR AUTOMATIZAÇÃO INDUSTRIAL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Maratona, 71'),
      city    = COALESCE(NULLIF(city,''),    'SÃO PAULO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04635-040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marta Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marta Silva', 'executivo', now());
    END IF;
  END IF;

  -- DYNAR AUTOMATIZAÇÃO INDUSTRIAL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('DYNAR AUTOMATIZAÇÃO INDUSTRIAL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Maratona, 71'),
      city    = COALESCE(NULLIF(city,''),    'SÃO PAULO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04635-040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('João Eduardo Dmitruk Veiga'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'João Eduardo Dmitruk Veiga', 'executivo', now());
    END IF;
  END IF;

  -- EFD Induction
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('EFD Induction')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Engenheiro Carlos A. Calandrino, 400'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-161'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rafael Herrero'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rafael Herrero', 'executivo', now());
    END IF;
  END IF;

  -- EIXOMAQ INDUSTRIA DE MAQUINAS E EQUIPAMENTOS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('EIXOMAQ INDUSTRIA DE MAQUINAS E EQUIPAMENTOS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Pedro Trevisan, 350'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83025-580'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Antonio Cesar de Quadra'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Antonio Cesar de Quadra', 'executivo', now());
    END IF;
  END IF;

  -- Energyarc Industrial Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Energyarc Industrial Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Rejente Feijó, 813'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03342-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marcelo Moreno'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marcelo Moreno', 'executivo', now());
    END IF;
  END IF;

  -- EQUACIONAL ELETRICA E MECANICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('EQUACIONAL ELETRICA E MECANICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA SECUNDINO DOMINGUES, 787'),
      city    = COALESCE(NULLIF(city,''),    'SÃO PAULO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '3223110'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Elizabete Rodrigues'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Elizabete Rodrigues', 'executivo', now());
    END IF;
  END IF;

  -- ERBR SOLUÇÕES EM ENERGIA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ERBR SOLUÇÕES EM ENERGIA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua João Guilherme, 589 Parque Industrial Kiugo Takata'),
      city    = COALESCE(NULLIF(city,''),    'LONDRINA'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '86042-290'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('CRISTIANE MARTINS ALVES'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'CRISTIANE MARTINS ALVES', 'executivo', now());
    END IF;
  END IF;

  -- Eroma
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Eroma')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Egon Muller, 43'),
      city    = COALESCE(NULLIF(city,''),    'Itajai'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '88307 322'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Dayse Cristine de Maria'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Dayse Cristine de Maria', 'executivo', now());
    END IF;
  END IF;

  -- Erzinger
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Erzinger')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Miguel Alfredo Erzinger, 400'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89239-225'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Lucas Souza'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Lucas Souza', 'executivo', now());
    END IF;
  END IF;

  -- FAMAC INDÚSTRIA DE MÁQUINAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FAMAC INDÚSTRIA DE MÁQUINAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ponte Pênsil, 608'),
      city    = COALESCE(NULLIF(city,''),    'Schroeder'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89275-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ticiane Zaika'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ticiane Zaika', 'executivo', now());
    END IF;
  END IF;

  -- Faro Technologies do Brasil Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Faro Technologies do Brasil Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua San Jose 360'),
      city    = COALESCE(NULLIF(city,''),    'COTIA'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06715-862'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rinaldo Arlei Zocolaro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rinaldo Arlei Zocolaro', 'executivo', now());
    END IF;
  END IF;

  -- Fechos Garcia
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Fechos Garcia')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Manoel de Mattos Godinho, 265'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03814 020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Lucas Guinaldo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Lucas Guinaldo', 'executivo', now());
    END IF;
  END IF;

  -- FERRAMENTAS GEDORE DO BRASIL S.A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FERRAMENTAS GEDORE DO BRASIL S.A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Marques de São Vicente, 1619 - Sala 2416'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '01139-003'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Evelyn Fraine de Oliveira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Evelyn Fraine de Oliveira', 'executivo', now());
    END IF;
  END IF;

  -- FERRAMENTAS GEDORE DO BRASIL S.A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FERRAMENTAS GEDORE DO BRASIL S.A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Marques de São Vicente, 1619 - Sala 2416'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '01139-003'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fábio Siqueira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fábio Siqueira', 'executivo', now());
    END IF;
  END IF;

  -- FERRAMENTAS GEDORE DO BRASIL S.A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FERRAMENTAS GEDORE DO BRASIL S.A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Vicentina de Maria Fidelis 275'),
      city    = COALESCE(NULLIF(city,''),    'São Leopoldo'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93025-340'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Danielle de Mattos Tomazio'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Danielle de Mattos Tomazio', 'executivo', now());
    END IF;
  END IF;

  -- Fiofort
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Fiofort')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Itajuba, 632'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07222 030'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Edson Barboza'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Edson Barboza', 'executivo', now());
    END IF;
  END IF;

  -- Flexbimec Brazil Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Flexbimec Brazil Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Francisco Silveira Bitencourt, 1369 – PAV. 24'),
      city    = COALESCE(NULLIF(city,''),    'Porto Alegre'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '91150-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marcio Pontes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marcio Pontes', 'executivo', now());
    END IF;
  END IF;

  -- FLOTTWEG DO BRASIL COMERCIO DE CENTRIFUGAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FLOTTWEG DO BRASIL COMERCIO DE CENTRIFUGAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua José Mamprim 930 casa 18 - Condomínio Bosque dos Cambaras'),
      city    = COALESCE(NULLIF(city,''),    'VALINHOS'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13279-700'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ricardo Rehder'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ricardo Rehder', 'executivo', now());
    END IF;
  END IF;

  -- FLUKE DO BRASIL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FLUKE DO BRASIL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Maria Coelho Aguiar, 215 - Bloco G'),
      city    = COALESCE(NULLIF(city,''),    'SÃO PAULO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05804-900'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ADRIANA CATELLI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ADRIANA CATELLI', 'executivo', now());
    END IF;
  END IF;

  -- FORT EQUIPAMENTOS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FORT EQUIPAMENTOS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA PEDRO EBLING,147'),
      city    = COALESCE(NULLIF(city,''),    'São Leopoldo'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93.125-470'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ismael Kaiber'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ismael Kaiber', 'executivo', now());
    END IF;
  END IF;

  -- FRM
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FRM')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Rudi Labsch, 123'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81350 210'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Michelle Correira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Michelle Correira', 'executivo', now());
    END IF;
  END IF;

  -- Fundição Agua Vermelha - FAV
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Fundição Agua Vermelha - FAV')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. José Osvaldo Marques, 1486'),
      city    = COALESCE(NULLIF(city,''),    'Sertãozinho'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '14173-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Samuel Mazer'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Samuel Mazer', 'executivo', now());
    END IF;
  END IF;

  -- Fundição Agua Vermelha - FAV
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Fundição Agua Vermelha - FAV')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. José Osvaldo Marques, 1486'),
      city    = COALESCE(NULLIF(city,''),    'Sertãozinho'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '14173-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Lucia Ribeiro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Lucia Ribeiro', 'executivo', now());
    END IF;
  END IF;

  -- FUNDIÇÃO MADEMIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FUNDIÇÃO MADEMIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Giácomo Milanez, nº708 - Distrito Industrial Jerônimo Spillere'),
      city    = COALESCE(NULLIF(city,''),    'Nova Veneza'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '88868 - 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Antonio Carlos Gazolla'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Antonio Carlos Gazolla', 'executivo', now());
    END IF;
  END IF;

  -- FUNDIÇÃO MADEMIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('FUNDIÇÃO MADEMIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Giácomo Milanez, nº708 - Distrito Industrial Jerônimo Spillere'),
      city    = COALESCE(NULLIF(city,''),    'Nova Veneza'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '88868 - 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Vitor Frigo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Vitor Frigo', 'executivo', now());
    END IF;
  END IF;

  -- Fundimazza Indústria e Comércio de Microfundidos Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Fundimazza Indústria e Comércio de Microfundidos Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Fazenda Ibicaba, 280'),
      city    = COALESCE(NULLIF(city,''),    'Cordeirópolis'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13.494-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Emanuel Demetre Skyvalakis'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Emanuel Demetre Skyvalakis', 'executivo', now());
    END IF;
  END IF;

  -- Gamma Ferramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Gamma Ferramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Pref. Domingos Mocelin Neto, 155, Cond. Borda do Campo'),
      city    = COALESCE(NULLIF(city,''),    'Quatro Barras'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83420-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Arno Grahl'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Arno Grahl', 'executivo', now());
    END IF;
  END IF;

  -- GAUSTEC TECNOLOGIA MAGNÉTICA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GAUSTEC TECNOLOGIA MAGNÉTICA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Kerban, 35,'),
      city    = COALESCE(NULLIF(city,''),    'Nova Lima'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '34.007-676'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Juliana Portela'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Juliana Portela', 'executivo', now());
    END IF;
  END IF;

  -- GECO CORRETORA DE SEGUROS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GECO CORRETORA DE SEGUROS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA PAULISTA, 2006 - CONJ 709'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '01.310-200'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Eric Brabenec'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Eric Brabenec', 'executivo', now());
    END IF;
  END IF;

  -- Geoprojetos Engenharia Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Geoprojetos Engenharia Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua da Assembleia 10, sl 2513'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '20.011-901'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Victor Avelar'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Victor Avelar', 'executivo', now());
    END IF;
  END IF;

  -- Geoprojetos Engenharia Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Geoprojetos Engenharia Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua da Assembleia 10, sl 2513'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '20.011-901'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fernanda Brandt'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fernanda Brandt', 'executivo', now());
    END IF;
  END IF;

  -- GIGA AUTOMAÇÃO DE MÁQUINAS E EQUIPAMENTOS LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GIGA AUTOMAÇÃO DE MÁQUINAS E EQUIPAMENTOS LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA HORTÊNCIO ROSA N.10'),
      city    = COALESCE(NULLIF(city,''),    'RIO DE JANEIRO'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '23082-150'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Alexandre da Silva Zanini'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Alexandre da Silva Zanini', 'executivo', now());
    END IF;
  END IF;

  -- Glorystar
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Glorystar')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Sabara, 88'),
      city    = COALESCE(NULLIF(city,''),    'Santo André'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09080 630'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Reginaldo Faqueiro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Reginaldo Faqueiro', 'executivo', now());
    END IF;
  END IF;

  -- Grefortec
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Grefortec')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Estrada Estancia Velha 1134'),
      city    = COALESCE(NULLIF(city,''),    'Portão'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93180 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rodrigo Peres'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rodrigo Peres', 'executivo', now());
    END IF;
  END IF;

  -- Grupo Alltech
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Grupo Alltech')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dona Francisca, 8300 - Bloco 2 Módulos C e D'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89219-600'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Thiago Rigon'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Thiago Rigon', 'executivo', now());
    END IF;
  END IF;

  -- Grupo Alltech
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Grupo Alltech')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dona Francisca, 8300 – Bloco 2 – Módulo C e D'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89.219-600'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ricardo da Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ricardo da Silva', 'executivo', now());
    END IF;
  END IF;

  -- Grupo Marafon
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Grupo Marafon')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Doutor Plinio Camilo, 345'),
      city    = COALESCE(NULLIF(city,''),    'Piracicaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13413 081'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Yves Schmit'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Yves Schmit', 'executivo', now());
    END IF;
  END IF;

  -- GRUPO NILKO
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GRUPO NILKO')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Maringá, 1900'),
      city    = COALESCE(NULLIF(city,''),    'Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83325-360'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('LUIZ GUSTAVO SIMINO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'LUIZ GUSTAVO SIMINO', 'executivo', now());
    END IF;
  END IF;

  -- GRUPO PH
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GRUPO PH')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Antônio de Albuquerque, 156 – 16°andar'),
      city    = COALESCE(NULLIF(city,''),    'Belo Horizonte'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '30112-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marina de Magalhaes Miranda'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marina de Magalhaes Miranda', 'executivo', now());
    END IF;
  END IF;

  -- GUAPORE CONTAINERS EIRELI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GUAPORE CONTAINERS EIRELI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Heitor Pallu, 568'),
      city    = COALESCE(NULLIF(city,''),    'Piraquara'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83.310-446'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JOÃO CARLOS'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JOÃO CARLOS', 'executivo', now());
    END IF;
  END IF;

  -- GUAPORE CONTAINERS EIRELI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('GUAPORE CONTAINERS EIRELI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Heitor Pallu, 568'),
      city    = COALESCE(NULLIF(city,''),    'Piraquara'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83.310-446'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('MANOEL NETO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'MANOEL NETO', 'executivo', now());
    END IF;
  END IF;

  -- Guimepa Soluções Industriais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Guimepa Soluções Industriais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Frei Teófilo, 465'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81130-070'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jean Carlos Meira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jean Carlos Meira', 'executivo', now());
    END IF;
  END IF;

  -- HAIMER DO BRASIL - COMERCIO DE FERRAMENTAS INDUSTRIAIS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HAIMER DO BRASIL - COMERCIO DE FERRAMENTAS INDUSTRIAIS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Dermival Bernardes Siqueira, 2952 - Swiss Park'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13049-252'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marilia Fonseca'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marilia Fonseca', 'executivo', now());
    END IF;
  END IF;

  -- Hansa Flex
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Hansa Flex')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Eng. Antonio Ponzio Ippolito, 71'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05117 090'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Alex Keitlow da Costa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Alex Keitlow da Costa', 'executivo', now());
    END IF;
  END IF;

  -- Harris Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Harris Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Rosa Kasinski, 525'),
      city    = COALESCE(NULLIF(city,''),    'Mauá'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09380-128'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Graziela Medeiros'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Graziela Medeiros', 'executivo', now());
    END IF;
  END IF;

  -- HENNINGS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HENNINGS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA ENGENHEIRO UDO DEEKE, 1116'),
      city    = COALESCE(NULLIF(city,''),    'BLUMENAU'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89065-101'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JULIO CESAR MULLER'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JULIO CESAR MULLER', 'executivo', now());
    END IF;
  END IF;

  -- HENNINGS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HENNINGS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA ENGENHEIRO UDO DEEKE, 1116'),
      city    = COALESCE(NULLIF(city,''),    'BLUMENAU'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89065-101'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rafael P. Molina'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rafael P. Molina', 'executivo', now());
    END IF;
  END IF;

  -- Hércules Motores Elétricos Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Hércules Motores Elétricos Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Chapecó, 590'),
      city    = COALESCE(NULLIF(city,''),    'Timbó'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89.120-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Maicon Muraro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Maicon Muraro', 'executivo', now());
    END IF;
  END IF;

  -- HOIGÁ INDUSTRIA E COMERCIO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HOIGÁ INDUSTRIA E COMERCIO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Via Ubaldo Lolli, 1270'),
      city    = COALESCE(NULLIF(city,''),    'Pirapora do Bom Jesus'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06550-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ISAAC FERNANDES'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ISAAC FERNANDES', 'executivo', now());
    END IF;
  END IF;

  -- Hovam
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Hovam')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia Brigadeiro Faria Lima km342'),
      city    = COALESCE(NULLIF(city,''),    'Jaboticabal'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '14982 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gabriela Barbato'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gabriela Barbato', 'executivo', now());
    END IF;
  END IF;

  -- HT Micron Semicondutores
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HT Micron Semicondutores')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Unisinos, 1550'),
      city    = COALESCE(NULLIF(city,''),    'São Leopoldo'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93022-750'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ines Gartner'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ines Gartner', 'executivo', now());
    END IF;
  END IF;

  -- HYVA DO BRASIL HIDRÁULICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HYVA DO BRASIL HIDRÁULICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ernesto Zanrosso, Nº 2794, Unidade 1'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95.030-310'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Bruna Keiber'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Bruna Keiber', 'executivo', now());
    END IF;
  END IF;

  -- HYVA DO BRASIL HIDRÁULICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('HYVA DO BRASIL HIDRÁULICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ernesto Zanrosso, Nº 2794, Unidade 1'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95.030-310'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ROGÉRIO DE ANTONI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ROGÉRIO DE ANTONI', 'executivo', now());
    END IF;
  END IF;

  -- Ibatech
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Ibatech')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada da Arrozeira, 90'),
      city    = COALESCE(NULLIF(city,''),    'Eldorado do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '92990 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Renato Colombi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Renato Colombi', 'executivo', now());
    END IF;
  END IF;

  -- IBR Redutores
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('IBR Redutores')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Jacob Luchesi, 2751'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95032-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Tiago Neumann'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Tiago Neumann', 'executivo', now());
    END IF;
  END IF;

  -- IEC Instalações e Engenharia de Corrosão Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('IEC Instalações e Engenharia de Corrosão Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Presidente Vargas, 633 - 20 andar Salas. 2001 a 2003 e 2010 a 2019'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '20.071-905'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mauro Barreto'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mauro Barreto', 'executivo', now());
    END IF;
  END IF;

  -- Ifla Ferramentas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Ifla Ferramentas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Henrique Bier, 2444'),
      city    = COALESCE(NULLIF(city,''),    'São Leopoldo'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93135-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Christiane Lange'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Christiane Lange', 'executivo', now());
    END IF;
  END IF;

  -- IFM ELECTRONIC LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('IFM ELECTRONIC LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Eleonora Cintra, 140'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03337-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Vinicius Lopardo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Vinicius Lopardo', 'executivo', now());
    END IF;
  END IF;

  -- Igus do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Igus do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Antônio Christi, 611 - Parque Industrial III'),
      city    = COALESCE(NULLIF(city,''),    'Jundiaí'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13213-183'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rebeca Moreno Tarragô'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rebeca Moreno Tarragô', 'executivo', now());
    END IF;
  END IF;

  -- Induscabos Condutores Elétricos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Induscabos Condutores Elétricos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Induscabos, 300'),
      city    = COALESCE(NULLIF(city,''),    'Poá'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '08559-300'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Juliete Paiva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Juliete Paiva', 'executivo', now());
    END IF;
  END IF;

  -- Industria de Peças Inpel S/A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Industria de Peças Inpel S/A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Impel, 29'),
      city    = COALESCE(NULLIF(city,''),    'Sapucaia do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93212-280'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ARMANDO MARCON JUNIOR'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ARMANDO MARCON JUNIOR', 'executivo', now());
    END IF;
  END IF;

  -- Industrilas do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Industrilas do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Vereador Wadislau Bugalski, 6496'),
      city    = COALESCE(NULLIF(city,''),    'Almirante Tamandaré'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83512-440'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sérgio Kern'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sérgio Kern', 'executivo', now());
    END IF;
  END IF;

  -- INEBRAS ESCOVAS INDUSTRIAIS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('INEBRAS ESCOVAS INDUSTRIAIS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Sérgio Ferreira de Carvalho, n° 120'),
      city    = COALESCE(NULLIF(city,''),    'Suzano'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '08630-182'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('BENEDITO DE ALMEIDA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'BENEDITO DE ALMEIDA', 'executivo', now());
    END IF;
  END IF;

  -- INFINIUM AUTOMACAO INDUSTRIAL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('INFINIUM AUTOMACAO INDUSTRIAL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Maria Dolores da Motta, 990'),
      city    = COALESCE(NULLIF(city,''),    'Cascavel'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '85811-250'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jeyson Belanda'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jeyson Belanda', 'executivo', now());
    END IF;
  END IF;

  -- INFRABRASIL OBRAS PESADAS E MINERAÇÃO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('INFRABRASIL OBRAS PESADAS E MINERAÇÃO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'ESTRADA DAS NACOES, 156'),
      city    = COALESCE(NULLIF(city,''),    'BARUERI'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06422-100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Claudia Lopes Kunzler'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Claudia Lopes Kunzler', 'executivo', now());
    END IF;
  END IF;

  -- Inovalaser
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Inovalaser')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Nanuque, 482'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05302 031'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Cristina Martins'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Cristina Martins', 'executivo', now());
    END IF;
  END IF;

  -- Instituto de Pesquisa, Educação e Tecnologia Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Instituto de Pesquisa, Educação e Tecnologia Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Buenos Aires, 90 - 3º andar'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '83015-500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Márcia Pedra'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Márcia Pedra', 'executivo', now());
    END IF;
  END IF;

  -- INTELLTECH
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('INTELLTECH')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Marechal Floriano Peixoto, 960, Ed. Torre Marechal, 12º andar'),
      city    = COALESCE(NULLIF(city,''),    'Foz do Iguaçu'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '85851-020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('DOUGLAS LOPES GOMES'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'DOUGLAS LOPES GOMES', 'executivo', now());
    END IF;
  END IF;

  -- INTERNOX
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('INTERNOX')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Murta do Campo, 555 Portão 2'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03210-010'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('IVO POPAZOCLO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'IVO POPAZOCLO', 'executivo', now());
    END IF;
  END IF;

  -- ISCAR DO BRASIL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ISCAR DO BRASIL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RODOVIA MIGUEL MELHADO CAMPOS KM79'),
      city    = COALESCE(NULLIF(city,''),    'VINHEDO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13288-003'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('MARCOS SILVA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'MARCOS SILVA', 'executivo', now());
    END IF;
  END IF;

  -- Itaipu Binacional
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Itaipu Binacional')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Silvio Américo Sasdeli, 800'),
      city    = COALESCE(NULLIF(city,''),    'Foz do Iguaçu'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '85866-900'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Daniel Luis de Lara Reis'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Daniel Luis de Lara Reis', 'executivo', now());
    END IF;
  END IF;

  -- ITAL EQUIPAMENTOS MAGNÉTICOS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ITAL EQUIPAMENTOS MAGNÉTICOS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua San José 622'),
      city    = COALESCE(NULLIF(city,''),    'Cotia'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06715-862'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Italo Mendonça Rodrigues'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Italo Mendonça Rodrigues', 'executivo', now());
    END IF;
  END IF;

  -- Italbronze
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Italbronze')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tamotsu Iwasse, 1415'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07176 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Antonio Carlos Lacerda'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Antonio Carlos Lacerda', 'executivo', now());
    END IF;
  END IF;

  -- Jamo
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Jamo')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Geraldo Harnack, 300'),
      city    = COALESCE(NULLIF(city,''),    'Jaragua do Sul'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89256-340'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sidnei Juchum'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sidnei Juchum', 'executivo', now());
    END IF;
  END IF;

  -- Jaraguá Equipamentos Industriais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Jaraguá Equipamentos Industriais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Jaraguá, 300'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-380'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Aislan Campos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Aislan Campos', 'executivo', now());
    END IF;
  END IF;

  -- Jaraguá Equipamentos Industriais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Jaraguá Equipamentos Industriais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Jaraguá, 300'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-380'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mara Liberi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mara Liberi', 'executivo', now());
    END IF;
  END IF;

  -- JINGJIN DO BRASIL REPRESENTACOES COMERCIAIS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('JINGJIN DO BRASIL REPRESENTACOES COMERCIAIS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA CANADA, 275 – QUADRA 000171 LOTE 0021'),
      city    = COALESCE(NULLIF(city,''),    'NOVA LIMA'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '34.007-654'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Tayara Miranda'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Tayara Miranda', 'executivo', now());
    END IF;
  END IF;

  -- Jock
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Jock')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Paraná, 2146'),
      city    = COALESCE(NULLIF(city,''),    'Garuva'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89248 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gustavo Jock Granado'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gustavo Jock Granado', 'executivo', now());
    END IF;
  END IF;

  -- Kadesh Equipamentos Prosfissionais Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Kadesh Equipamentos Prosfissionais Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Antônio Lourenço, 08'),
      city    = COALESCE(NULLIF(city,''),    'Imbituva'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '84.430-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Valdemir Bastos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Valdemir Bastos', 'executivo', now());
    END IF;
  END IF;

  -- Kalatec Automação
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Kalatec Automação')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Salto, 99'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13030-145'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Edilson Cravo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Edilson Cravo', 'executivo', now());
    END IF;
  END IF;

  -- Kent do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Kent do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Mafalda Barnabe Solane, 454'),
      city    = COALESCE(NULLIF(city,''),    'Indaiatuba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13347 610'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Guilherme Varella'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Guilherme Varella', 'executivo', now());
    END IF;
  END IF;

  -- Kito do Brasil Comércio de Talhas e Guindastes Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Kito do Brasil Comércio de Talhas e Guindastes Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua José Semião Rodrigues Agostinho, 1.370 - Unidade 38 do CLE – Centro Logístico Embu'),
      city    = COALESCE(NULLIF(city,''),    'Embu das Artes'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06833-370'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Markus Grallert'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Markus Grallert', 'executivo', now());
    END IF;
  END IF;

  -- Klüber Lubrication Lubrificantes Especiais Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Klüber Lubrication Lubrificantes Especiais Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua São Paulo, 345'),
      city    = COALESCE(NULLIF(city,''),    'Barueri'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06465-902'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Everton Braga'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Everton Braga', 'executivo', now());
    END IF;
  END IF;

  -- Klüber Lubrication Lubrificantes Especiais Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Klüber Lubrication Lubrificantes Especiais Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua São Paulo, 345'),
      city    = COALESCE(NULLIF(city,''),    'Barueri'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06465-902'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Felipe Figueiredo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Felipe Figueiredo', 'executivo', now());
    END IF;
  END IF;

  -- Krona Tubos e Conexões
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Krona Tubos e Conexões')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua dos Suíços, 715'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89237-720'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jorge Henrique Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jorge Henrique Silva', 'executivo', now());
    END IF;
  END IF;

  -- KS EQUIPAMENTOS INDUSTRIAIS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('KS EQUIPAMENTOS INDUSTRIAIS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua: Santa Fé, 327'),
      city    = COALESCE(NULLIF(city,''),    'Gravataí'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '94060-100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Claudio Klein'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Claudio Klein', 'executivo', now());
    END IF;
  END IF;

  -- KTR do Brasil Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('KTR do Brasil Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Jandaia do Sul 471'),
      city    = COALESCE(NULLIF(city,''),    'Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83324-440'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Felipe Rocha'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Felipe Rocha', 'executivo', now());
    END IF;
  END IF;

  -- Lanfranco Amsud Comércio e Importação de Fixadores Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Lanfranco Amsud Comércio e Importação de Fixadores Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Olaria, 1450 - Galpão 1'),
      city    = COALESCE(NULLIF(city,''),    'São Francisco do Sul'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89240-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Telma Resin'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Telma Resin', 'executivo', now());
    END IF;
  END IF;

  -- Larjac
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Larjac')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Alzira Fett Martins, 232'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03266-180'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luciano Alves'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luciano Alves', 'executivo', now());
    END IF;
  END IF;

  -- LEÃO ENERGIA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('LEÃO ENERGIA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA BRASILIA, 4411'),
      city    = COALESCE(NULLIF(city,''),    'LONDRINA'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '86079-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('FABIO PEGORARO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'FABIO PEGORARO', 'executivo', now());
    END IF;
  END IF;

  -- Linde White Martins Gases Industriais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Linde White Martins Gases Industriais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Pastor Martin Luther King Jr, 126 Bloco 10 Ala A Sala 401'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '20760 005'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gisele Tavares'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gisele Tavares', 'executivo', now());
    END IF;
  END IF;

  -- Logica
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Logica')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Konrad Adenauer, 1543'),
      city    = COALESCE(NULLIF(city,''),    'Panambi'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '98280-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mathias Alegransi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mathias Alegransi', 'executivo', now());
    END IF;
  END IF;

  -- LUBVAP LUBRIFICANTES
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('LUBVAP LUBRIFICANTES')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Cassiano Ricardo, 601 - Salas 61 e 63'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12246-870'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luis Carlos Maldonado'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luis Carlos Maldonado', 'executivo', now());
    END IF;
  END IF;

  -- Lupus Lubrificação
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Lupus Lubrificação')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Lupo Panelli, 303'),
      city    = COALESCE(NULLIF(city,''),    'Cerquilo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18528-620'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Elaine Camargo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Elaine Camargo', 'executivo', now());
    END IF;
  END IF;

  -- Maclinea
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Maclinea')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida das Industrias, 2420'),
      city    = COALESCE(NULLIF(city,''),    'Araucaria'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81310 060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sanito Moretti'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sanito Moretti', 'executivo', now());
    END IF;
  END IF;

  -- MAGMA ENGENHARIA DO BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MAGMA ENGENHARIA DO BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Alexandre Dumas 1708 1 andar'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04717-004'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Kleber Souza'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Kleber Souza', 'executivo', now());
    END IF;
  END IF;

  -- MAGTEK - IMÃS E EQUIPAMENTOS MAGNÉTICOS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MAGTEK - IMÃS E EQUIPAMENTOS MAGNÉTICOS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Osvaldo Cruz, 919'),
      city    = COALESCE(NULLIF(city,''),    'São Caetano do Sul'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09540-280'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('RAFAEL RIBEIRO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'RAFAEL RIBEIRO', 'executivo', now());
    END IF;
  END IF;

  -- Mahr do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Mahr do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida João Pascarini, 590'),
      city    = COALESCE(NULLIF(city,''),    'Vinhedo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13280 144'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marco Turco'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marco Turco', 'executivo', now());
    END IF;
  END IF;

  -- MAKITA BRASIL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MAKITA BRASIL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Makita Brasil 200'),
      city    = COALESCE(NULLIF(city,''),    'São Bernardo do Campo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09852-080'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luan Caio Santos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luan Caio Santos', 'executivo', now());
    END IF;
  END IF;

  -- MAMUTH TRANSPORTE DE MÁQUINAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MAMUTH TRANSPORTE DE MÁQUINAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada Turística do Jaraguá, 606'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05161-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marcos Duarte'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marcos Duarte', 'executivo', now());
    END IF;
  END IF;

  -- Maq Injet
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Maq Injet')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Coronel José Rufino Freire, 305'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05159 500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marcelo Delio'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marcelo Delio', 'executivo', now());
    END IF;
  END IF;

  -- Marcon Indústria Metalúrgica Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Marcon Indústria Metalúrgica Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Coelho Neto,48'),
      city    = COALESCE(NULLIF(city,''),    'Marília'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '17510-013'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Daniele Rocha'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Daniele Rocha', 'executivo', now());
    END IF;
  END IF;

  -- Marluvas Equipamentos Profissionais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Marluvas Equipamentos Profissionais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia Dores de Campos Barroso, s/n - km2'),
      city    = COALESCE(NULLIF(city,''),    'Dores de Campos'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '36213-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gisah Lopes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gisah Lopes', 'executivo', now());
    END IF;
  END IF;

  -- Materializa
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Materializa')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Dr. Orlando Feirabend Filho 230 Sala 712 - Bloco C'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12246 190'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Nathalia Bertolina B Franco'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Nathalia Bertolina B Franco', 'executivo', now());
    END IF;
  END IF;

  -- Matripolo
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Matripolo')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Angelo Prezzi, 250'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95088-030'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Valderes Vanassi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Valderes Vanassi', 'executivo', now());
    END IF;
  END IF;

  -- MCK Automação
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MCK Automação')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida dos Autonomistas 4900'),
      city    = COALESCE(NULLIF(city,''),    'Osasco'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06194 060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carlos Eduardo  Silva (Kadu)'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carlos Eduardo  Silva (Kadu)', 'executivo', now());
    END IF;
  END IF;

  -- Merkle do Brasil Equipamentos de Soldagem
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Merkle do Brasil Equipamentos de Soldagem')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Maria Mercedes Serrano Munhoz Gallo, 96'),
      city    = COALESCE(NULLIF(city,''),    'Vinhedo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13285-334'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Silvia Osogui'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Silvia Osogui', 'executivo', now());
    END IF;
  END IF;

  -- METAL TECNICA BOVENAU LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('METAL TECNICA BOVENAU LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Oswaldo Cruz Nº 164'),
      city    = COALESCE(NULLIF(city,''),    'RIO DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89165-519'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Catia Justen Petry'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Catia Justen Petry', 'executivo', now());
    END IF;
  END IF;

  -- Metalique
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Metalique')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Reinaldo Raulino dos Santos, 79'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18086 796'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Leticia Spolador'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Leticia Spolador', 'executivo', now());
    END IF;
  END IF;

  -- METALMATRIX INDÚSTRIA METALURGICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('METALMATRIX INDÚSTRIA METALURGICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Hónorato Bazei, 300 A'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95112-140'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Cristiano Grillo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Cristiano Grillo', 'executivo', now());
    END IF;
  END IF;

  -- METALMATRIX INDÚSTRIA METALURGICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('METALMATRIX INDÚSTRIA METALURGICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Hónorato Bazei, 300 A'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95112-140'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabiola Spiandorello'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabiola Spiandorello', 'executivo', now());
    END IF;
  END IF;

  -- Metalsinagem Ind. Mec. Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Metalsinagem Ind. Mec. Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Severino Massigna, 294'),
      city    = COALESCE(NULLIF(city,''),    'Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83322-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jucelaine Morawski'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jucelaine Morawski', 'executivo', now());
    END IF;
  END IF;

  -- Metalúrgica Ecoplan Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Metalúrgica Ecoplan Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Tancredo Neves, 100'),
      city    = COALESCE(NULLIF(city,''),    'Cachoeirinha'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '94930-540'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('José Luiz Da Rocha Junior'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'José Luiz Da Rocha Junior', 'executivo', now());
    END IF;
  END IF;

  -- Metalúrgica Ecoplan Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Metalúrgica Ecoplan Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Tancredo Neves, 100'),
      city    = COALESCE(NULLIF(city,''),    'Cachoeirinha'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '94930-540'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Elisa Dietrich'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Elisa Dietrich', 'executivo', now());
    END IF;
  END IF;

  -- Milwaukee Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Milwaukee Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA ERIVAN CURTOLO, 61'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95012-615'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('PAULO RICARDO DANI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'PAULO RICARDO DANI', 'executivo', now());
    END IF;
  END IF;

  -- Milwaukee Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Milwaukee Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA ERIVAN CURTOLO, 61'),
      city    = COALESCE(NULLIF(city,''),    'CAXIAS DO SUL'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95012-615'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('GUSTAVO DANI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'GUSTAVO DANI', 'executivo', now());
    END IF;
  END IF;

  -- Mineral Technologies Comercio de Equipamentos Para Processamento de Minerais Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Mineral Technologies Comercio de Equipamentos Para Processamento de Minerais Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Álvares Cabral 593 sala 1303'),
      city    = COALESCE(NULLIF(city,''),    'Belo Horizonte'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '30170912'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Leopoldo Bigarella'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Leopoldo Bigarella', 'executivo', now());
    END IF;
  END IF;

  -- Minipa do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Minipa do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Carlos Liviero, 59'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04186-100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Monyck Poli Novais Oliveira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Monyck Poli Novais Oliveira', 'executivo', now());
    END IF;
  END IF;

  -- MKT Sorocaba - All Lubrificantes
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MKT Sorocaba - All Lubrificantes')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Walter Pinto Ribeiro, 187'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18052-382'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('MARCELO PACHECO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'MARCELO PACHECO', 'executivo', now());
    END IF;
  END IF;

  -- MODASA BRASIL COMÉRCIO IMPORTAÇÃO EXPORTAÇÃO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MODASA BRASIL COMÉRCIO IMPORTAÇÃO EXPORTAÇÃO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA TRIBUNA, 75'),
      city    = COALESCE(NULLIF(city,''),    'Betim'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '32.689-346'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('LEONIDAS PAGOTO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'LEONIDAS PAGOTO', 'executivo', now());
    END IF;
  END IF;

  -- MSI-Forks Garfos Industriais Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MSI-Forks Garfos Industriais Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Professor Campos de Oliveira, 310'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04675-100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Jacqueline Gomes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Jacqueline Gomes', 'executivo', now());
    END IF;
  END IF;

  -- Multmotores
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Multmotores')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estrada dos Romeiros, 5100'),
      city    = COALESCE(NULLIF(city,''),    'Santana de Parnaiba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06515-001'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sérgio Zucoloto'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sérgio Zucoloto', 'executivo', now());
    END IF;
  END IF;

  -- Nederman
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Nederman')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. José Alves de Oliveira 710 Conj. Majestic B-1'),
      city    = COALESCE(NULLIF(city,''),    'Jundiaí'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13213 105'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Emilly Oliveira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Emilly Oliveira', 'executivo', now());
    END IF;
  END IF;

  -- NEMA ELETROTÉCNICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NEMA ELETROTÉCNICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua XV de Novembro, 1122'),
      city    = COALESCE(NULLIF(city,''),    'Rio do Sul'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89167-328'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sara Lehmkuhl de Oliveira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sara Lehmkuhl de Oliveira', 'executivo', now());
    END IF;
  END IF;

  -- NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Hermann Weege, 2383'),
      city    = COALESCE(NULLIF(city,''),    'Pomerode'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89107-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mariah Baehr'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mariah Baehr', 'executivo', now());
    END IF;
  END IF;

  -- NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Hermann Weege, 2383'),
      city    = COALESCE(NULLIF(city,''),    'Pomerode'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89107-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marcos Izidoro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marcos Izidoro', 'executivo', now());
    END IF;
  END IF;

  -- NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Samuel Morse, 120 – Conjuntos 121 e 122 - 12 andar - Edif. Itaju'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04576-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ANDRÉ BATAGIN ANDRETO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ANDRÉ BATAGIN ANDRETO', 'executivo', now());
    END IF;
  END IF;

  -- NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Hermann Weege, 2383'),
      city    = COALESCE(NULLIF(city,''),    'Pomerode'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89107-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Joana Vitória Probst'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Joana Vitória Probst', 'executivo', now());
    END IF;
  END IF;

  -- NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Hermann Weege, 2383'),
      city    = COALESCE(NULLIF(city,''),    'Pomerode'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89107-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('OSVALDO LAMEIRO FERREIRA JUNIOR'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'OSVALDO LAMEIRO FERREIRA JUNIOR', 'executivo', now());
    END IF;
  END IF;

  -- NORD DRIVESYSTEMS DO BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NORD DRIVESYSTEMS DO BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dr. Moacyr Antonio de Moraes, 127'),
      city    = COALESCE(NULLIF(city,''),    'Guarulhos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07140-285'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Claudio Falcão'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Claudio Falcão', 'executivo', now());
    END IF;
  END IF;

  -- NOVA MOTORES E FIOS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NOVA MOTORES E FIOS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ponte Pênsil, 743'),
      city    = COALESCE(NULLIF(city,''),    'Schroeder'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89275-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('GUILHERME MORITA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'GUILHERME MORITA', 'executivo', now());
    END IF;
  END IF;

  -- NOVA MOTORES E FIOS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NOVA MOTORES E FIOS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ponte Pênsil, 743'),
      city    = COALESCE(NULLIF(city,''),    'Schroeder'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89275-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('PAULO MORITA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'PAULO MORITA', 'executivo', now());
    END IF;
  END IF;

  -- NOVA TECNOLOGIA INDÚSTRIA E COMÉRCIO DE MÁQUINAS E EQUIPAMENTOS EIRELI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NOVA TECNOLOGIA INDÚSTRIA E COMÉRCIO DE MÁQUINAS E EQUIPAMENTOS EIRELI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA BARÃO DE MONTE SANTO, 500'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03123-020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('LUCA SCURACCHIO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'LUCA SCURACCHIO', 'executivo', now());
    END IF;
  END IF;

  -- NOVO AR PNEUMÁTICA E HIDRÁULICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NOVO AR PNEUMÁTICA E HIDRÁULICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Profª Aloysia Amparo, 525'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-156'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Felipe D´Elia'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Felipe D´Elia', 'executivo', now());
    END IF;
  END IF;

  -- NTN Rolamentos do Brasil LTDA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('NTN Rolamentos do Brasil LTDA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA DAS INDÚSTRIAS, 380'),
      city    = COALESCE(NULLIF(city,''),    'FAZENDA RIO GRANDE'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83820-332'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Thaytiane Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Thaytiane Silva', 'executivo', now());
    END IF;
  END IF;

  -- OBR EQUIPAMENTOS INDUSTRIAIS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('OBR EQUIPAMENTOS INDUSTRIAIS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua: Dona Francisca, 10.190 - Galpão 4 - Zona Industrial Norte'),
      city    = COALESCE(NULLIF(city,''),    'JOINVILE'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89.219-615'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('JEILA KÉZIA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'JEILA KÉZIA', 'executivo', now());
    END IF;
  END IF;

  -- OBR EQUIPAMENTOS INDUSTRIAIS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('OBR EQUIPAMENTOS INDUSTRIAIS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua: Dona Francisca, 10.190 - Galpão 4 - Zona Industrial Norte'),
      city    = COALESCE(NULLIF(city,''),    'JOINVILE'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89.219-615'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ANDRÉ SCHIER'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ANDRÉ SCHIER', 'executivo', now());
    END IF;
  END IF;

  -- Orica Brasil LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Orica Brasil LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Mantiqueira, 317'),
      city    = COALESCE(NULLIF(city,''),    'Lorena'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12611-030'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Nathalia Lacerda'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Nathalia Lacerda', 'executivo', now());
    END IF;
  END IF;

  -- OVD Importação e Distribuição Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('OVD Importação e Distribuição Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua João Bettega 2876'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81070-900'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Elisângela Emanuele Durães'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Elisângela Emanuele Durães', 'executivo', now());
    END IF;
  END IF;

  -- OVD Importação e Distribuição Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('OVD Importação e Distribuição Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua João Bettega 2876'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81070-900'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Valter Lima Santos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Valter Lima Santos', 'executivo', now());
    END IF;
  END IF;

  -- Oximag
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Oximag')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Príncipe de Gales, 256'),
      city    = COALESCE(NULLIF(city,''),    'Santo André'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09060-650'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabio Gomes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabio Gomes', 'executivo', now());
    END IF;
  END IF;

  -- PALÁCIO DAS FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PALÁCIO DAS FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Santos Dumont, 1100'),
      city    = COALESCE(NULLIF(city,''),    'Franca'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '14405-268'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Guilherme Costa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Guilherme Costa', 'executivo', now());
    END IF;
  END IF;

  -- PALÁCIO DAS FERRAMENTAS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PALÁCIO DAS FERRAMENTAS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Santos Dumont, 1100'),
      city    = COALESCE(NULLIF(city,''),    'Franca'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '14405-268'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Eraldo Costa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Eraldo Costa', 'executivo', now());
    END IF;
  END IF;

  -- Pan Electric Indústria Eletroeletrônica Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Pan Electric Indústria Eletroeletrônica Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Luiz Pedro de Marco, 799'),
      city    = COALESCE(NULLIF(city,''),    'Bento Gonçalves'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95701-040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Andréa Marenzi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Andréa Marenzi', 'executivo', now());
    END IF;
  END IF;

  -- Pan Machine
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Pan Machine')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Rizieri Negrine, 334'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04257 143'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabio Luna Panageiro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabio Luna Panageiro', 'executivo', now());
    END IF;
  END IF;

  -- PCL ENGATES RÁPIDOS
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PCL ENGATES RÁPIDOS')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Coronel Antônio Ferraz, 9'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '02055-070'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('THAIS MEDEIROS'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'THAIS MEDEIROS', 'executivo', now());
    END IF;
  END IF;

  -- PERFOR INDÚSTRIA DE MÁQUINAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PERFOR INDÚSTRIA DE MÁQUINAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Vila Nova, 192'),
      city    = COALESCE(NULLIF(city,''),    'Ascurra'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89138-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('SHA MOSER'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'SHA MOSER', 'executivo', now());
    END IF;
  END IF;

  -- PESA S/A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PESA S/A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia BR-116, 11807'),
      city    = COALESCE(NULLIF(city,''),    'CURITIBA'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81690-100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fabio Saporiti'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fabio Saporiti', 'executivo', now());
    END IF;
  END IF;

  -- PG Talhas - Elevação de Cargas Industriais
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PG Talhas - Elevação de Cargas Industriais')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Jaime Canelli, 141 - Distrito Industrial III'),
      city    = COALESCE(NULLIF(city,''),    'Araras'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13602-100'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Renato Cabrini'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Renato Cabrini', 'executivo', now());
    END IF;
  END IF;

  -- PIZZANI LUBRIFICANTES
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PIZZANI LUBRIFICANTES')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Arnaldo Domingos Mota N˚ 225'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12238-572'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luciano Prado'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luciano Prado', 'executivo', now());
    END IF;
  END IF;

  -- Pneumax Group
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Pneumax Group')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Apucarana, 211'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83010-050'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Denise Alves Manzi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Denise Alves Manzi', 'executivo', now());
    END IF;
  END IF;

  -- Powermig
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Powermig')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Vico Costa, 399'),
      city    = COALESCE(NULLIF(city,''),    'Caxias do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95112-095'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Theofilo lemos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Theofilo lemos', 'executivo', now());
    END IF;
  END IF;

  -- Projelmec
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Projelmec')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia BR 116, km 6,5 6687'),
      city    = COALESCE(NULLIF(city,''),    'Sapucaia do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93230-390'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sheila Camargo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sheila Camargo', 'executivo', now());
    END IF;
  END IF;

  -- Promarking
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Promarking')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Doutor Altino Bondesan, 500, PqTEC SALA 1201'),
      city    = COALESCE(NULLIF(city,''),    'São José dos campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12247-016'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Vitor Alencar'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Vitor Alencar', 'executivo', now());
    END IF;
  END IF;

  -- Promarking Tecnologia e Automação Industrial
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Promarking Tecnologia e Automação Industrial')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Doutor Altino Bondesan, 500 - Pq Tecnologico - sala 1201 - Centro empresarial II'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Campos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12247-016'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Matheus Ferrão Claudino'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Matheus Ferrão Claudino', 'executivo', now());
    END IF;
  END IF;

  -- Proteplus Comércio Importação Exportação Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Proteplus Comércio Importação Exportação Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Dois Córregos, 2200'),
      city    = COALESCE(NULLIF(city,''),    'Piracicaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13420-835'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gabriela Murback'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gabriela Murback', 'executivo', now());
    END IF;
  END IF;

  -- PUTZMEISTER BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PUTZMEISTER BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'EST. MUNICIPAL DO MINGU, 1407'),
      city    = COALESCE(NULLIF(city,''),    'ATIBAIA'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12.952-720'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rodrigo Satiro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rodrigo Satiro', 'executivo', now());
    END IF;
  END IF;

  -- PUTZMEISTER BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('PUTZMEISTER BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'EST. MUNICIPAL DO MINGU, 1407'),
      city    = COALESCE(NULLIF(city,''),    'ATIBAIA'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '12.952-720'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Maximiliano Josef Wagner'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Maximiliano Josef Wagner', 'executivo', now());
    END IF;
  END IF;

  -- QSI Inspeção e Manutenção de Talhas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('QSI Inspeção e Manutenção de Talhas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida João Paulo 1, 157'),
      city    = COALESCE(NULLIF(city,''),    'Mogi Guaçu'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13843104'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Paulo Junior'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Paulo Junior', 'executivo', now());
    END IF;
  END IF;

  -- Quality Fix do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Quality Fix do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Capitão João, 126'),
      city    = COALESCE(NULLIF(city,''),    'Santo André'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09290-342'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Robson Braga'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Robson Braga', 'executivo', now());
    END IF;
  END IF;

  -- RB Energia
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('RB Energia')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Carlos Frederico Adolfo Schneider, 70'),
      city    = COALESCE(NULLIF(city,''),    'Joinvile'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89205-070'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Santiago Schmitt'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Santiago Schmitt', 'executivo', now());
    END IF;
  END IF;

  -- Reis & Reis
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Reis & Reis')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Imbuia 121'),
      city    = COALESCE(NULLIF(city,''),    'Limeira'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13481 211'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ariovaldo Reis'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ariovaldo Reis', 'executivo', now());
    END IF;
  END IF;

  -- RETENFOR INDÚSTRIA E COMÉRCIO DE CORREIAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('RETENFOR INDÚSTRIA E COMÉRCIO DE CORREIAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA ALFREDO KAESTNER,575'),
      city    = COALESCE(NULLIF(city,''),    'BLUMENAU'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89015-540'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('MIGUEL ROTH'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'MIGUEL ROTH', 'executivo', now());
    END IF;
  END IF;

  -- Rezler
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Rezler')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Anselmo Crippa, 127'),
      city    = COALESCE(NULLIF(city,''),    'Caxias do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95099-510'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ubiratã Rezler'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ubiratã Rezler', 'executivo', now());
    END IF;
  END IF;

  -- Rocha Tools
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Rocha Tools')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Alameda Princesa Izabel, 395'),
      city    = COALESCE(NULLIF(city,''),    'São Bernardo do Campo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09771-110'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fernando Rocha'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fernando Rocha', 'executivo', now());
    END IF;
  END IF;

  -- ROVELA INDUSTRIA E COMERCIO EIRELI
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ROVELA INDUSTRIA E COMERCIO EIRELI')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Grão Pará, 150 - Quinta da Boa Vista'),
      city    = COALESCE(NULLIF(city,''),    'Itaquaquecetuba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '08597-600'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ernani Lacerda de Assuncao'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ernani Lacerda de Assuncao', 'executivo', now());
    END IF;
  END IF;

  -- Roxtec Latin America Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Roxtec Latin America Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. das Américas, 3500  - Bloco 7 - 4° Andar'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '22640-102'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rodrigo Cabral'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rodrigo Cabral', 'executivo', now());
    END IF;
  END IF;

  -- Sait Abrasivos Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sait Abrasivos Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Hugo Creplive Filho 693'),
      city    = COALESCE(NULLIF(city,''),    'Quatro Barras'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83.420-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Léo Teixeira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Léo Teixeira', 'executivo', now());
    END IF;
  END IF;

  -- Sandvik Mining and Rock Solutions
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sandvik Mining and Rock Solutions')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida do Contorno, 5919 – 8º andar'),
      city    = COALESCE(NULLIF(city,''),    'Belo Horizonte'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '30110-927'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rita Cardoso'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rita Cardoso', 'executivo', now());
    END IF;
  END IF;

  -- Schenck Rotec
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Schenck Rotec')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Arnaldo Magniccaro, 500'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04691 903'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ana Paula'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ana Paula', 'executivo', now());
    END IF;
  END IF;

  -- Schulz
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Schulz')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Dona Francisca 6901A'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89219 600'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Daniela Geremias'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Daniela Geremias', 'executivo', now());
    END IF;
  END IF;

  -- Seiki Luvas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Seiki Luvas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Padre Raposo, 1015'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03118-001'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Wilson Park'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Wilson Park', 'executivo', now());
    END IF;
  END IF;

  -- Selltis Máquinas
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Selltis Máquinas')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Mario de Boni, 1982'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95012-580'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('André Vecchi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'André Vecchi', 'executivo', now());
    END IF;
  END IF;

  -- SERTHI HIDRAULICA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SERTHI HIDRAULICA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Alberto Magnusson 407'),
      city    = COALESCE(NULLIF(city,''),    'Indaiatuba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09581-160'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gustavo Chernichenco'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gustavo Chernichenco', 'executivo', now());
    END IF;
  END IF;

  -- SERTHI HIDRAULICA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SERTHI HIDRAULICA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Alberto Magnusson 407'),
      city    = COALESCE(NULLIF(city,''),    'Indaiatuba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09581-160'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ulisses Oliveira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ulisses Oliveira', 'executivo', now());
    END IF;
  END IF;

  -- SERVEND INDÚSTRIA E COMERCIO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SERVEND INDÚSTRIA E COMERCIO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Prudente de Moraes, 580'),
      city    = COALESCE(NULLIF(city,''),    'Diadema'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09960-500'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('José Carlos Paioli'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'José Carlos Paioli', 'executivo', now());
    END IF;
  END IF;

  -- SEYCONEL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SEYCONEL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Wenceslau Prodo, nº 181'),
      city    = COALESCE(NULLIF(city,''),    'COLOMBO'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83402-125'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ALEXANDRE PAVINATTO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ALEXANDRE PAVINATTO', 'executivo', now());
    END IF;
  END IF;

  -- SEYCONEL AUTOMAÇÃO INDUSTRIAL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SEYCONEL AUTOMAÇÃO INDUSTRIAL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA WENCESLAU PRODO, 181'),
      city    = COALESCE(NULLIF(city,''),    'COLOMBO'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83402-125'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('EDSEL RODRIGUES TRINDADE'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'EDSEL RODRIGUES TRINDADE', 'executivo', now());
    END IF;
  END IF;

  -- SHELL BRASIL PETRÓLEO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SHELL BRASIL PETRÓLEO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida República do Chile, 330 – Bloco 2 – Sala 2001 – 2301 – 2401 e 2501'),
      city    = COALESCE(NULLIF(city,''),    'Rio de Janeiro'),
      state   = COALESCE(NULLIF(state,''),   'RJ'),
      cep     = COALESCE(NULLIF(cep,''),     '20.031-170'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ana Gonçalves'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ana Gonçalves', 'executivo', now());
    END IF;
  END IF;

  -- SICREDI COOPERATIVA CENTRAL DE CREDITO E INVESTIMENTO DO SUL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SICREDI COOPERATIVA CENTRAL DE CREDITO E INVESTIMENTO DO SUL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA ALCIDES MUNHOZ N 165 : SOBRELOJA'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '80810-040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rogerio de Lorenzo Leal'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rogerio de Lorenzo Leal', 'executivo', now());
    END IF;
  END IF;

  -- Sidrasul Matriz
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sidrasul Matriz')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Vereador Abrahão João Francisco, 4201'),
      city    = COALESCE(NULLIF(city,''),    'Itajaí'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '88307-303'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Marcos Cunha'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Marcos Cunha', 'executivo', now());
    END IF;
  END IF;

  -- Sigmatek Systems Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sigmatek Systems Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Comendador Torlogo Dauntre, 74'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13025 270'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Pedro Lagoa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Pedro Lagoa', 'executivo', now());
    END IF;
  END IF;

  -- SIMCO
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SIMCO')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Anton Von Zuben, 4049'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13051 145'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Sarah Vasconcelos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Sarah Vasconcelos', 'executivo', now());
    END IF;
  END IF;

  -- SINDICATO DAS INDUSTRIAS EXTRATIVAS DE MINERAIS METALICOS METAIS NOBRES E PRECIOSOS PEDRAS PRECIOSAS E SEMIPRECIOSAS E MAGNESITA NO ESTADO DA BAHIA - SINDIMIBA - MINERACAO NA BAHIA.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SINDICATO DAS INDUSTRIAS EXTRATIVAS DE MINERAIS METALICOS METAIS NOBRES E PRECIOSOS PEDRAS PRECIOSAS E SEMIPRECIOSAS E MAGNESITA NO ESTADO DA BAHIA - SINDIMIBA - MINERACAO NA BAHIA.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA EDISTIO PONDE 342 ANDAR 2 SALA'),
      city    = COALESCE(NULLIF(city,''),    'SALVADOR'),
      state   = COALESCE(NULLIF(state,''),   'BA'),
      cep     = COALESCE(NULLIF(cep,''),     '41.770-395'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Itla Pamela'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Itla Pamela', 'executivo', now());
    END IF;
  END IF;

  -- SKA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SKA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua São Gabriel, 1555 Sala 09'),
      city    = COALESCE(NULLIF(city,''),    'Americana'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13473 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Aline Angelo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Aline Angelo', 'executivo', now());
    END IF;
  END IF;

  -- SKF DO BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SKF DO BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Marginal do Ribeirão dos Cristais, 200 - Bloco 1100'),
      city    = COALESCE(NULLIF(city,''),    'Cajamar'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07770-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Maria Fernanda Prado Garcia'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Maria Fernanda Prado Garcia', 'executivo', now());
    END IF;
  END IF;

  -- SKF DO BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SKF DO BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Marginal do Ribeirão dos Cristais, 200  - Bloco 1100'),
      city    = COALESCE(NULLIF(city,''),    'Cajamar'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07770-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carla Mayerhofer'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carla Mayerhofer', 'executivo', now());
    END IF;
  END IF;

  -- SKF DO BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SKF DO BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Marginal do Ribeirão dos Cristais, 200  - Bloco 1100'),
      city    = COALESCE(NULLIF(city,''),    'Cajamar'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07770-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Claudio Preto'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Claudio Preto', 'executivo', now());
    END IF;
  END IF;

  -- SKF DO BRASIL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SKF DO BRASIL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Marginal do Ribeirão dos Cristais, 200 - Bloco 1100'),
      city    = COALESCE(NULLIF(city,''),    'Cajamar'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '07770-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Alex Pereira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Alex Pereira', 'executivo', now());
    END IF;
  END IF;

  -- Sold
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sold')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Alcides Sabedot, 192'),
      city    = COALESCE(NULLIF(city,''),    'Canoas'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '92032-450'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ana Nobrega'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ana Nobrega', 'executivo', now());
    END IF;
  END IF;

  -- Soma Solution
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Soma Solution')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Bartolomeu Lourenço de Gusmão, 2259'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81650 050'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mayara Moreira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mayara Moreira', 'executivo', now());
    END IF;
  END IF;

  -- SORETTO FÁBRICA DE CABOS AUTOMOTIVOS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SORETTO FÁBRICA DE CABOS AUTOMOTIVOS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA PRESIDENTE JUSCELINO KUBITSCHEK, 401'),
      city    = COALESCE(NULLIF(city,''),    'São Carlos'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13.571-410'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('EDUARDO LUIS ORSINI HEHL'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'EDUARDO LUIS ORSINI HEHL', 'executivo', now());
    END IF;
  END IF;

  -- SOTREQ
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('SOTREQ')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Ápio Cardoso, 850'),
      city    = COALESCE(NULLIF(city,''),    'Contagem'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '32371-630'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Paloma Almeida'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Paloma Almeida', 'executivo', now());
    END IF;
  END IF;

  -- Star Seiki Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Star Seiki Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida do Estado, 1677'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '01107 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Pamela Alves'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Pamela Alves', 'executivo', now());
    END IF;
  END IF;

  -- Star Seiki Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Star Seiki Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida do Estado, 1677'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '01107 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Roberto Eiji Kimura'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Roberto Eiji Kimura', 'executivo', now());
    END IF;
  END IF;

  -- Steute do Brasil
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Steute do Brasil')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Avelino Capellato, 270'),
      city    = COALESCE(NULLIF(city,''),    'Vinhedo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13284-480'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carlos Montoro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carlos Montoro', 'executivo', now());
    END IF;
  END IF;

  -- Subra
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Subra')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Guaianazes 1536'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '01204 001'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Henry ou Richard'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Henry ou Richard', 'executivo', now());
    END IF;
  END IF;

  -- Sul Corte Importadora de Ferramentas Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sul Corte Importadora de Ferramentas Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia RST 453, KM 80, nº. 32843'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95044-090'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gustavo Spanholi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gustavo Spanholi', 'executivo', now());
    END IF;
  END IF;

  -- Sumig Soluções para Corte e Solda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Sumig Soluções para Corte e Solda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Ângelo Corsetti, 1281'),
      city    = COALESCE(NULLIF(city,''),    'Caxias do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95042-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('DIEGO SUSIN'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'DIEGO SUSIN', 'executivo', now());
    END IF;
  END IF;

  -- Super Ar Rquipamentos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Super Ar Rquipamentos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Cambara do Sul, 407'),
      city    = COALESCE(NULLIF(city,''),    'Caxias Do Sul'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95096 130'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rodrigo Alves'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rodrigo Alves', 'executivo', now());
    END IF;
  END IF;

  -- Teclaser
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Teclaser')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'ROD. PR 317, 1222'),
      city    = COALESCE(NULLIF(city,''),    'Maringá'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '87065 005'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Weliton Cavalcanti'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Weliton Cavalcanti', 'executivo', now());
    END IF;
  END IF;

  -- Tecmaf
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Tecmaf')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Interdistrital Com Emilio Romi921'),
      city    = COALESCE(NULLIF(city,''),    'Santa Barbara do Oeste'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13456 120'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Felipe dos Santos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Felipe dos Santos', 'executivo', now());
    END IF;
  END IF;

  -- Tecnomira
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Tecnomira')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua do Manifesto, 2361'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04209 002'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Silvia Golfar'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Silvia Golfar', 'executivo', now());
    END IF;
  END IF;

  -- Tectronix
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Tectronix')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua George Ohm, 206 Torre B - 10° Andar - CJ 101'),
      city    = COALESCE(NULLIF(city,''),    'Monções'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04576-020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luciane Cardoso'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luciane Cardoso', 'executivo', now());
    END IF;
  END IF;

  -- TEKNIKAO INDÚSTRIA E COMÉRCIO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TEKNIKAO INDÚSTRIA E COMÉRCIO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Agenor Couto de Magalhães, 1110'),
      city    = COALESCE(NULLIF(city,''),    'PIRITUBA'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05174-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('PEROLA CAMPOS'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'PEROLA CAMPOS', 'executivo', now());
    END IF;
  END IF;

  -- Telwin
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Telwin')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Matheus Pereira Carvalho, 976'),
      city    = COALESCE(NULLIF(city,''),    'Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83323 220'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Alvaro Costa'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Alvaro Costa', 'executivo', now());
    END IF;
  END IF;

  -- Texsa Lubrificantes Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Texsa Lubrificantes Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Florivaldo R. Tampelini, 1470'),
      city    = COALESCE(NULLIF(city,''),    'Umuarama'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '87.507-070'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ivan Paisca'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ivan Paisca', 'executivo', now());
    END IF;
  END IF;

  -- Tornos
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Tornos')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Ramira Urbano Burghi, 90'),
      city    = COALESCE(NULLIF(city,''),    'Campinas'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13052-483'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Vinicius Torres'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Vinicius Torres', 'executivo', now());
    END IF;
  END IF;

  -- TRACTIAN TECNOLOGIA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRACTIAN TECNOLOGIA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida dos Imarés, 437'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04085-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Camille Deduque'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Camille Deduque', 'executivo', now());
    END IF;
  END IF;

  -- TRACTIAN TECNOLOGIA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRACTIAN TECNOLOGIA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida dos Imarés, 437'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04085-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Igor Marinelli'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Igor Marinelli', 'executivo', now());
    END IF;
  END IF;

  -- Tramontina
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Tramontina')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tramontina, 600'),
      city    = COALESCE(NULLIF(city,''),    'Garibaldi'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95720 000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Clesio Carniel'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Clesio Carniel', 'executivo', now());
    END IF;
  END IF;

  -- TRAMONTINA CENTRAL DE ADMINISTRAÇÃO LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRAMONTINA CENTRAL DE ADMINISTRAÇÃO LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. Ivo Tramontina, 1024'),
      city    = COALESCE(NULLIF(city,''),    'Carlos Barbosa'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95185-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Moisés Danieli'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Moisés Danieli', 'executivo', now());
    END IF;
  END IF;

  -- TRAMONTINA ESCRITÓRIO CENTRAL - MARKETING
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRAMONTINA ESCRITÓRIO CENTRAL - MARKETING')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Av. 25 de Setembro, 1024'),
      city    = COALESCE(NULLIF(city,''),    'Carlos Barbosa'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95185-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Caroline Moschetta'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Caroline Moschetta', 'executivo', now());
    END IF;
  END IF;

  -- TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tramontina 600'),
      city    = COALESCE(NULLIF(city,''),    'Garibaldi'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95720-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Felisberto Moraes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Felisberto Moraes', 'executivo', now());
    END IF;
  END IF;

  -- TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tramontina 600'),
      city    = COALESCE(NULLIF(city,''),    'Garibaldi'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95720-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Tiago Beal'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Tiago Beal', 'executivo', now());
    END IF;
  END IF;

  -- TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tramontina 600'),
      city    = COALESCE(NULLIF(city,''),    'Garibaldi'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95720-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Everton Damiani'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Everton Damiani', 'executivo', now());
    END IF;
  END IF;

  -- TRANSOR FILTER
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRANSOR FILTER')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Doutor Granco da Rocha 336 apto 181'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '05015 040'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ADRIANA R. SOLDI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ADRIANA R. SOLDI', 'executivo', now());
    END IF;
  END IF;

  -- TRIONIC – Produtos e Equipamentos para Perfurações Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRIONIC – Produtos e Equipamentos para Perfurações Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Guajarás, nº 404'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '02262-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Joel Soares'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Joel Soares', 'executivo', now());
    END IF;
  END IF;

  -- TRIONIC – Produtos e Equipamentos para Perfurações Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TRIONIC – Produtos e Equipamentos para Perfurações Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Guajarás, nº 404'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '02262-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Daniela Carrieri'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Daniela Carrieri', 'executivo', now());
    END IF;
  END IF;

  -- TSUBAKI BRASIL
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TSUBAKI BRASIL')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua: Dom Bernardo Nogueira, 55'),
      city    = COALESCE(NULLIF(city,''),    'SÃO PAULO'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04134-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('CARLOS ROMANI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'CARLOS ROMANI', 'executivo', now());
    END IF;
  END IF;

  -- TUPY S/A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TUPY S/A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Albano Schmidt, 3.400'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89227-901'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rafael Lucchesi'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rafael Lucchesi', 'executivo', now());
    END IF;
  END IF;

  -- TUPY S/A
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TUPY S/A')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Albano Schmidt, 3.400'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89227-901'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Juliana Lucindo'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Juliana Lucindo', 'executivo', now());
    END IF;
  END IF;

  -- TVH BRASIL PECAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('TVH BRASIL PECAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Francisco Foga, 840, Distrito Industrial de Vinhedo'),
      city    = COALESCE(NULLIF(city,''),    'Vinhedo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '13288-166'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('ANA CARPENTIERI'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'ANA CARPENTIERI', 'executivo', now());
    END IF;
  END IF;

  -- Unicom
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Unicom')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Nicolino Stoffa, 146/148'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '02550-020'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Giovanni Fuzaro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Giovanni Fuzaro', 'executivo', now());
    END IF;
  END IF;

  -- US Mess
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('US Mess')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Alameda Mexico, 355'),
      city    = COALESCE(NULLIF(city,''),    'Santo André'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09220-120'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('André Luiz de Souza'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'André Luiz de Souza', 'executivo', now());
    END IF;
  END IF;

  -- Valmec Equipamentros Hidráulicos Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Valmec Equipamentros Hidráulicos Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Pastor Agenor Caldeira Diniz, 1.270'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03935-080'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Carlos Roberto Nasario'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Carlos Roberto Nasario', 'executivo', now());
    END IF;
  END IF;

  -- Valmec Equipamentros Hidráulicos Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Valmec Equipamentros Hidráulicos Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Pastor Agenor Caldeira Diniz, 1.270'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03935-080'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Stela Silva'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Stela Silva', 'executivo', now());
    END IF;
  END IF;

  -- Valmet Celulose, Papel e Energia Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Valmet Celulose, Papel e Energia Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Pedro de Alcântara Meira, 1301'),
      city    = COALESCE(NULLIF(city,''),    'Araucaria'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83.704-530'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luiza Giovanini Callado'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luiza Giovanini Callado', 'executivo', now());
    END IF;
  END IF;

  -- Valmet Flow Control Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Valmet Flow Control Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Independência, 2500 - ,Edif.P70'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-101'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Livia Kurtz Bianco'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Livia Kurtz Bianco', 'executivo', now());
    END IF;
  END IF;

  -- Valmet Flow Control Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Valmet Flow Control Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Independência, 2500 - ,Edif.P70'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-101'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rodrigo Bonas'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rodrigo Bonas', 'executivo', now());
    END IF;
  END IF;

  -- Valmet Flow Control Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Valmet Flow Control Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Independência, 2500 - ,Edif.P70'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18087-101'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Helcio Penser'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Helcio Penser', 'executivo', now());
    END IF;
  END IF;

  -- VASTEC Equipamentos Industriais Ltda.
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('VASTEC Equipamentos Industriais Ltda.')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Vasco Massafeli, 725'),
      city    = COALESCE(NULLIF(city,''),    'Cotia'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06703-600'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Nilso da Silva Filgueiras'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Nilso da Silva Filgueiras', 'executivo', now());
    END IF;
  END IF;

  -- VEDAMEC INDUSTRIA E COMERCIO DE JUNTAS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('VEDAMEC INDUSTRIA E COMERCIO DE JUNTAS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'AVENIDA  COMENDADOR FRANCO, 4175'),
      city    = COALESCE(NULLIF(city,''),    'CURITIBA'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81.530-440'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ceres Caroline Klamas Pereira'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ceres Caroline Klamas Pereira', 'executivo', now());
    END IF;
  END IF;

  -- VIA COMERCIO DE MAQUINAS E EQUIPAMENTOS LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('VIA COMERCIO DE MAQUINAS E EQUIPAMENTOS LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Tailândia, 150, Sala 10'),
      city    = COALESCE(NULLIF(city,''),    'Balneário Camburiu'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '88338-150'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('MARCELO KOZAR'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'MARCELO KOZAR', 'executivo', now());
    END IF;
  END IF;

  -- Vibra - Stop
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Vibra - Stop')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua das Taquaras, 319'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04370-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Adriana Kolbe'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Adriana Kolbe', 'executivo', now());
    END IF;
  END IF;

  -- VIBRA-STOP AMORTECEDORES DE IMPACTO E VIBRAÇÃO
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('VIBRA-STOP AMORTECEDORES DE IMPACTO E VIBRAÇÃO')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua das Taquaras, 319'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '04370-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('RICARDO NERIS'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'RICARDO NERIS', 'executivo', now());
    END IF;
  END IF;

  -- VILAGE
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('VILAGE')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua XV de Novembro, 3171 - 16o andar - Sala 165 - Ed. Metropolitan Center'),
      city    = COALESCE(NULLIF(city,''),    'São José do Rio Preto'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '15015-110'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Cristiane Dottore'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Cristiane Dottore', 'executivo', now());
    END IF;
  END IF;

  -- Viso
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Viso')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Eduardo Sprada, 50'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81220-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Francielli Freitas'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Francielli Freitas', 'executivo', now());
    END IF;
  END IF;

  -- Viterbo
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Viterbo')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Estr. de Mario Campos, 700'),
      city    = COALESCE(NULLIF(city,''),    'Betim'),
      state   = COALESCE(NULLIF(state,''),   'MG'),
      cep     = COALESCE(NULLIF(cep,''),     '32657-002'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Yunara Moraes'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Yunara Moraes', 'executivo', now());
    END IF;
  END IF;

  -- Vogelsang Brasil Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Vogelsang Brasil Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RS 240, n° 140'),
      city    = COALESCE(NULLIF(city,''),    'PORTÃO'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93.180-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('DRAUSIO LIMA'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'DRAUSIO LIMA', 'executivo', now());
    END IF;
  END IF;

  -- W3HAUS COMUNICAÇÃO INTERATIVA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('W3HAUS COMUNICAÇÃO INTERATIVA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Tv. São José, 455, 2º andar (Sala Stefanini)'),
      city    = COALESCE(NULLIF(city,''),    'Porto Alegre'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '90240-200'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Amanda Coutinho'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Amanda Coutinho', 'executivo', now());
    END IF;
  END IF;

  -- Walter
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Walter')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Santa Clara, 284'),
      city    = COALESCE(NULLIF(city,''),    'Cotia'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06715 867'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Christian Navarro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Christian Navarro', 'executivo', now());
    END IF;
  END IF;

  -- Walter Indústria e Comércio
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Walter Indústria e Comércio')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Santa Clara, 284 – Pq. Indl. San José'),
      city    = COALESCE(NULLIF(city,''),    'Cotia'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06715-867'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Fatima Lima'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Fatima Lima', 'executivo', now());
    END IF;
  END IF;

  -- WATSON
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('WATSON')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Alameda Oceania, 63 - Polo Empresarial Tamboré'),
      city    = COALESCE(NULLIF(city,''),    'Santana de Parnaíba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '06543-308'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('GISELA POSO'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'GISELA POSO', 'executivo', now());
    END IF;
  END IF;

  -- Weld Vision
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Weld Vision')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia BR-101 Km 37'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89237-005'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Gabriel Pruner'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Gabriel Pruner', 'executivo', now());
    END IF;
  END IF;

  -- Weld Vision Importação e Exportação
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Weld Vision Importação e Exportação')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rodovia BR-101 Km 37'),
      city    = COALESCE(NULLIF(city,''),    'Joinville'),
      state   = COALESCE(NULLIF(state,''),   'SC'),
      cep     = COALESCE(NULLIF(cep,''),     '89237-005'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Juvenal Souza Santos'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Juvenal Souza Santos', 'executivo', now());
    END IF;
  END IF;

  -- Wilson Tools
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Wilson Tools')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Alvares Cabral 979'),
      city    = COALESCE(NULLIF(city,''),    'Diadema'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09981 030'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rogerio Nepomuceno'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rogerio Nepomuceno', 'executivo', now());
    END IF;
  END IF;

  -- WS CRANES INDUSTRIA METALURGICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('WS CRANES INDUSTRIA METALURGICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Avenida Papa Joao XXIII, 949'),
      city    = COALESCE(NULLIF(city,''),    'Cachoeirinha'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '94910-170'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Ricardo Emilio Schwanke'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Ricardo Emilio Schwanke', 'executivo', now());
    END IF;
  END IF;

  -- Zaba Equipamentos Industriais Ltda (Brobras)
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Zaba Equipamentos Industriais Ltda (Brobras)')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Oneda, 360'),
      city    = COALESCE(NULLIF(city,''),    'São Bernardo do Campo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '09895-280'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Mari Carmen'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Mari Carmen', 'executivo', now());
    END IF;
  END IF;

  -- ZOOM FOCCUS COMUNICAÇÃO
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('ZOOM FOCCUS COMUNICAÇÃO')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'R. Isolina Leite Nascimento, 123'),
      city    = COALESCE(NULLIF(city,''),    'Sorocaba'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '18047-390'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('LETICIA CELER'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'LETICIA CELER', 'executivo', now());
    END IF;
  END IF;

  -- Zurich Pressão & Temperatura
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Zurich Pressão & Temperatura')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Serra da Piedade, 183'),
      city    = COALESCE(NULLIF(city,''),    'São Paulo'),
      state   = COALESCE(NULLIF(state,''),   'SP'),
      cep     = COALESCE(NULLIF(cep,''),     '03131-080'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Kleber Alvarenga'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Kleber Alvarenga', 'executivo', now());
    END IF;
  END IF;

  -- D.G.E. INDUSTRIA MECÂNICA LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('D.G.E. INDUSTRIA MECÂNICA LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA DAVID CAMPISTA, 1300'),
      city    = COALESCE(NULLIF(city,''),    'São José dos Pinhais'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83045-060'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Edmar Dias'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Edmar Dias', 'executivo', now());
    END IF;
  END IF;

  -- Maxi Trust Power Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Maxi Trust Power Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Cyro Correia Pereira, 2400 - Bloco D'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81460-050'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Eduardo Donikian'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Eduardo Donikian', 'executivo', now());
    END IF;
  END IF;

  -- Maxi Trust Power Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Maxi Trust Power Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Cyro Correia Pereira, 2400 - Bloco D'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81460-050'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Rodrigo Fávaro'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Rodrigo Fávaro', 'executivo', now());
    END IF;
  END IF;

  -- Maxi Trust Power Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Maxi Trust Power Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Cyro Correia Pereira, 2400 - Bloco D'),
      city    = COALESCE(NULLIF(city,''),    'Curitiba'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '81460-050'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Doris Weiss'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Doris Weiss', 'executivo', now());
    END IF;
  END IF;

  -- Imobras Indústria de Motores Elétricos Ltda
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Imobras Indústria de Motores Elétricos Ltda')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua João Rodolfo Ost, 155'),
      city    = COALESCE(NULLIF(city,''),    'Alto Feliz'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '95.773-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Richard Wiederkehr'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Richard Wiederkehr', 'executivo', now());
    END IF;
  END IF;

  -- Douglas Garcia
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('Douglas Garcia')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'Rua Campo Mourão 486'),
      city    = COALESCE(NULLIF(city,''),    'Colombo'),
      state   = COALESCE(NULLIF(state,''),   'PR'),
      cep     = COALESCE(NULLIF(cep,''),     '83410-280'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Douglas Garcia'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Douglas Garcia', 'executivo', now());
    END IF;
  END IF;

  -- MAHINDRA DO BRASIL INDUSTRIAL LTDA
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('MAHINDRA DO BRASIL INDUSTRIAL LTDA')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), 'RUA 10 DE SETEMBRO - 1097'),
      city    = COALESCE(NULLIF(city,''),    'Dois Irmãos'),
      state   = COALESCE(NULLIF(state,''),   'RS'),
      cep     = COALESCE(NULLIF(cep,''),     '93950-000'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('Luciana Brambilha'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, 'Luciana Brambilha', 'executivo', now());
    END IF;
  END IF;

  RAISE NOTICE 'Importação Mineração concluída. pub_id: %', pub_id;
END;
$$;
