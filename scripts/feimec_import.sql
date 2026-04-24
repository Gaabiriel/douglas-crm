-- ═══════════════════════════════════════════════════════
--  INSERT — Edição FEIMEC (338 empresas)
--  Publicação vinculada: Edição FEIMEC (type = 'revista')
--  Execute no Supabase SQL Editor
-- ═══════════════════════════════════════════════════════
-- Substitua <SEU_USER_ID> pelo UUID do seu usuário

DO $$
DECLARE
  uid    uuid := '<SEU_USER_ID>';
  pub_id uuid;
BEGIN
  SELECT id INTO pub_id FROM publications
    WHERE name ILIKE '%feimec%'
    LIMIT 1;

  IF pub_id IS NULL THEN
    RAISE NOTICE 'Publicação Edição FEIMEC não encontrada. Crie-a primeiro no sistema.';
    RETURN;
  END IF;


  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('2NEURON SOLUCOES EM INTELIGENCIA ARTIFICIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), '2NEURON SOLUCOES EM INTELIGENCIA ARTIFICIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('2NEURON SOLUCOES EM INTELIGENCIA ARTIFICIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('3D CRIAR CONSULTORIA E COMERCIO DE SOLUCOES DIGITAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), '3D CRIAR CONSULTORIA E COMERCIO DE SOLUCOES DIGITAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('3D CRIAR CONSULTORIA E COMERCIO DE SOLUCOES DIGITAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('A.Brisolla Consultoria Com e Imp de Máquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'A.Brisolla Consultoria Com e Imp de Máquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('A.Brisolla Consultoria Com e Imp de Máquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('A.L. PARRA - EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'A.L. PARRA - EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('A.L. PARRA - EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('A.V.A COM. IMP. E EXP. DE EQUIP. INDS. LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'A.V.A COM. IMP. E EXP. DE EQUIP. INDS. LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('A.V.A COM. IMP. E EXP. DE EQUIP. INDS. LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ABB AUTOMACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ABB AUTOMACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ABB AUTOMACAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ACIONAC INDÚSTRIA E COMÉRCIO LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ACIONAC INDÚSTRIA E COMÉRCIO LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ACIONAC INDÚSTRIA E COMÉRCIO LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ACOS F SACCHELLI LIMITADA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ACOS F SACCHELLI LIMITADA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ACOS F SACCHELLI LIMITADA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ACRIFLEX INDUSTRIA E COMERCIO DE ACOPLAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ACRIFLEX INDUSTRIA E COMERCIO DE ACOPLAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ACRIFLEX INDUSTRIA E COMERCIO DE ACOPLAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ACT - SISTEMAS HIDRAULICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ACT - SISTEMAS HIDRAULICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ACT - SISTEMAS HIDRAULICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Action Technology Industria E Comercio De Eletroeletronicos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Action Technology Industria E Comercio De Eletroeletronicos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Action Technology Industria E Comercio De Eletroeletronicos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Aeroville Indústria e Comércio LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Aeroville Indústria e Comércio LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Aeroville Indústria e Comércio LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Agel Aneis Gaxetas Equipamentos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Agel Aneis Gaxetas Equipamentos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Agel Aneis Gaxetas Equipamentos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AGORATEC COMERCIO E INDUSTRIA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AGORATEC COMERCIO E INDUSTRIA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AGORATEC COMERCIO E INDUSTRIA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALFAMACH IMPORTACAO E COMERCIO DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALFAMACH IMPORTACAO E COMERCIO DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALFAMACH IMPORTACAO E COMERCIO DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALL INDUSTRIA DE LUBRIFICANTES LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALL INDUSTRIA DE LUBRIFICANTES LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALL INDUSTRIA DE LUBRIFICANTES LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALLANCLEI PEREIRA BATISTA & CIA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALLANCLEI PEREIRA BATISTA & CIA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALLANCLEI PEREIRA BATISTA & CIA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALLSERVICE MANUTENÇÃO LTDA  (ASSOCIADOS ABIMAQ)'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALLSERVICE MANUTENÇÃO LTDA  (ASSOCIADOS ABIMAQ)', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALLSERVICE MANUTENÇÃO LTDA  (ASSOCIADOS ABIMAQ)'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALPHARED EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALPHARED EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALPHARED EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALUMAQ LOCACAO E COMERCIO DE MAQUINAS DE SOLDA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALUMAQ LOCACAO E COMERCIO DE MAQUINAS DE SOLDA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALUMAQ LOCACAO E COMERCIO DE MAQUINAS DE SOLDA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Amada Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Amada Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Amada Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AMERICA CNC DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AMERICA CNC DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AMERICA CNC DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Ametek Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Ametek Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Ametek Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AMOB S.A.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AMOB S.A.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AMOB S.A.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ANDELI COMERCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ANDELI COMERCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ANDELI COMERCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ANDORINHA COMERCIAL EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ANDORINHA COMERCIAL EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ANDORINHA COMERCIAL EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ANDRADE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ANDRADE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ANDRADE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Apexfil Indústria  E Comércio Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Apexfil Indústria  E Comércio Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Apexfil Indústria  E Comércio Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('APLITECNO INDUSTRIA E COMERCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'APLITECNO INDUSTRIA E COMERCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('APLITECNO INDUSTRIA E COMERCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ARCEL AUTOMAÇÃO INDUSTRIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ARCEL AUTOMAÇÃO INDUSTRIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ARCEL AUTOMAÇÃO INDUSTRIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Assahi Máquinas e Equipamentos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Assahi Máquinas e Equipamentos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Assahi Máquinas e Equipamentos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Assistemaq Soluções e Serviços LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Assistemaq Soluções e Serviços LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Assistemaq Soluções e Serviços LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Associação Brasileira da Indústria de Ferramentais - ABINFER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Associação Brasileira da Indústria de Ferramentais - ABINFER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Associação Brasileira da Indústria de Ferramentais - ABINFER'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AUMAQ RS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AUMAQ RS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AUMAQ RS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AUTOMATISA SISTEMAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AUTOMATISA SISTEMAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AUTOMATISA SISTEMAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('B&Bartoni Do Brasil Imp & Exp De Equip para a Industria Ltda - ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'B&Bartoni Do Brasil Imp & Exp De Equip para a Industria Ltda - ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('B&Bartoni Do Brasil Imp & Exp De Equip para a Industria Ltda - ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('B.lotti Movimentação de Cargas LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'B.lotti Movimentação de Cargas LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('B.lotti Movimentação de Cargas LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Baltec do Brasil Ltd'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Baltec do Brasil Ltd', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Baltec do Brasil Ltd'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Barbosa Solda e Corte Indústria e Comércio Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Barbosa Solda e Corte Indústria e Comércio Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Barbosa Solda e Corte Indústria e Comércio Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Baw Brasil Indústria E Comércio Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Baw Brasil Indústria E Comércio Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Baw Brasil Indústria E Comércio Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Bel Air Pneumática LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Bel Air Pneumática LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Bel Air Pneumática LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Belton Pneumatica Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Belton Pneumatica Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Belton Pneumatica Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Bener Comercial Importadora Exportadora LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Bener Comercial Importadora Exportadora LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Bener Comercial Importadora Exportadora LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BERG STEEL S A FABRICA BRASILEIRA DE FERRAMENTAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BERG STEEL S A FABRICA BRASILEIRA DE FERRAMENTAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BERG STEEL S A FABRICA BRASILEIRA DE FERRAMENTAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BERGER TECHNIK LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BERGER TECHNIK LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BERGER TECHNIK LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Beta Brasil Comércio de Máquinas e Ferramentas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Beta Brasil Comércio de Máquinas e Ferramentas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Beta Brasil Comércio de Máquinas e Ferramentas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BGT - SERVICOS E REPRESENTACOES INDUSTRIAIS LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BGT - SERVICOS E REPRESENTACOES INDUSTRIAIS LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BGT - SERVICOS E REPRESENTACOES INDUSTRIAIS LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Blum Novotest Sistemas de Medição Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Blum Novotest Sistemas de Medição Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Blum Novotest Sistemas de Medição Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BMI FOURS INDUSTRIELS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BMI FOURS INDUSTRIELS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BMI FOURS INDUSTRIELS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Bomboleo Brasil Comercio de Autopecas e Servicos LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Bomboleo Brasil Comercio de Autopecas e Servicos LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Bomboleo Brasil Comercio de Autopecas e Servicos LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BPC Automação, Comércio e Industria de Equipamentos Industriais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BPC Automação, Comércio e Industria de Equipamentos Industriais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BPC Automação, Comércio e Industria de Equipamentos Industriais Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BRASFER FERRAMENTARIA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BRASFER FERRAMENTARIA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BRASFER FERRAMENTARIA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BRASFIXO FIXOS DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BRASFIXO FIXOS DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BRASFIXO FIXOS DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BRASILUX EXIN LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BRASILUX EXIN LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BRASILUX EXIN LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BRENNER COMÉRCIO DE QUEIMADORES LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BRENNER COMÉRCIO DE QUEIMADORES LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BRENNER COMÉRCIO DE QUEIMADORES LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BREVIL - BREMER METALMECÂNICA LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BREVIL - BREMER METALMECÂNICA LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BREVIL - BREMER METALMECÂNICA LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BTFIXO Comércio de Ferramentas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BTFIXO Comércio de Ferramentas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BTFIXO Comércio de Ferramentas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Bülbüloğlu Vinç San. ve Tic. A.Ş.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Bülbüloğlu Vinç San. ve Tic. A.Ş.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Bülbüloğlu Vinç San. ve Tic. A.Ş.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Bystronic do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Bystronic do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Bystronic do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('C4 Perfis de Alumínio e Serviços de Manutenção em Instalações Industriais LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'C4 Perfis de Alumínio e Serviços de Manutenção em Instalações Industriais LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('C4 Perfis de Alumínio e Serviços de Manutenção em Instalações Industriais LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CALDEIRAS INDUSTRIAIS E MARITIMAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CALDEIRAS INDUSTRIAIS E MARITIMAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CALDEIRAS INDUSTRIAIS E MARITIMAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Carl Zeiss Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Carl Zeiss Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Carl Zeiss Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Cbd Mecanica Industrial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Cbd Mecanica Industrial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Cbd Mecanica Industrial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CEJN DO BRASIL IND E COM DE PROD HIDRAULICOS E PNEUMATICOS LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CEJN DO BRASIL IND E COM DE PROD HIDRAULICOS E PNEUMATICOS LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CEJN DO BRASIL IND E COM DE PROD HIDRAULICOS E PNEUMATICOS LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CENTRO MANUFATUREIRO DO AÇO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CENTRO MANUFATUREIRO DO AÇO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CENTRO MANUFATUREIRO DO AÇO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CHEN HSONG SOUTH AMERICA IMPORTACAO, EXPORTACAO E COMERCIO DE EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CHEN HSONG SOUTH AMERICA IMPORTACAO, EXPORTACAO E COMERCIO DE EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CHEN HSONG SOUTH AMERICA IMPORTACAO, EXPORTACAO E COMERCIO DE EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CHMT BRASIL COMÉRCIO DE MÁQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CHMT BRASIL COMÉRCIO DE MÁQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CHMT BRASIL COMÉRCIO DE MÁQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Cliente Em Foco Ind Com E Manutencao de Maqs Ltda Epp'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Cliente Em Foco Ind Com E Manutencao de Maqs Ltda Epp', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Cliente Em Foco Ind Com E Manutencao de Maqs Ltda Epp'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CMBA INDUSTRIA MECANICA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CMBA INDUSTRIA MECANICA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CMBA INDUSTRIA MECANICA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COLSON DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COLSON DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COLSON DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COLUMBIA COMERCIAL DE FERRAMENTAS ELETRICAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COLUMBIA COMERCIAL DE FERRAMENTAS ELETRICAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COLUMBIA COMERCIAL DE FERRAMENTAS ELETRICAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COMERCIAL HAFFNER LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COMERCIAL HAFFNER LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COMERCIAL HAFFNER LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COMERCIAL JOPEWIDIA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COMERCIAL JOPEWIDIA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COMERCIAL JOPEWIDIA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COMÉRCIO DE POLÍMEROS INDS DO BRASIL - COPOLBRA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COMÉRCIO DE POLÍMEROS INDS DO BRASIL - COPOLBRA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COMÉRCIO DE POLÍMEROS INDS DO BRASIL - COPOLBRA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COMEX10 DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COMEX10 DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COMEX10 DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CONAN INDUSTRIA E COMERCIO DE PRODUTOS ELETRO ELETRONICO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CONAN INDUSTRIA E COMERCIO DE PRODUTOS ELETRO ELETRONICO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CONAN INDUSTRIA E COMERCIO DE PRODUTOS ELETRO ELETRONICO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CONDAT LUBRIFICANTES DO BRASIL INDÚSTRIA E COMÉRCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CONDAT LUBRIFICANTES DO BRASIL INDÚSTRIA E COMÉRCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CONDAT LUBRIFICANTES DO BRASIL INDÚSTRIA E COMÉRCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CONDUZCABOS - INDUSTRIA E COMERCIO DE ACESSORIOS PORTA CABOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CONDUZCABOS - INDUSTRIA E COMERCIO DE ACESSORIOS PORTA CABOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CONDUZCABOS - INDUSTRIA E COMERCIO DE ACESSORIOS PORTA CABOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Conte Solar Energia LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Conte Solar Energia LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Conte Solar Energia LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CONTINENTAL FERRAMENTAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CONTINENTAL FERRAMENTAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CONTINENTAL FERRAMENTAS E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COR DOB - INDUSTRIA E COMERCIO DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COR DOB - INDUSTRIA E COMERCIO DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COR DOB - INDUSTRIA E COMERCIO DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COVER PLASTIC TERMOPLASTICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COVER PLASTIC TERMOPLASTICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COVER PLASTIC TERMOPLASTICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CSM ENGENHARIA DE MOVIMENTAÇÃO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CSM ENGENHARIA DE MOVIMENTAÇÃO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CSM ENGENHARIA DE MOVIMENTAÇÃO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CT SERVICE CENTER MANUTENCAO DE MAQUINAS EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CT SERVICE CENTER MANUTENCAO DE MAQUINAS EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CT SERVICE CENTER MANUTENCAO DE MAQUINAS EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Cutlite do Brasil Alta Tecnologia a Laser Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Cutlite do Brasil Alta Tecnologia a Laser Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Cutlite do Brasil Alta Tecnologia a Laser Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('D&M PRES DE SERV E PROMO DE VENDAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'D&M PRES DE SERV E PROMO DE VENDAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('D&M PRES DE SERV E PROMO DE VENDAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('D.J. Primus Comércio de Máquinas e Ferramentas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'D.J. Primus Comércio de Máquinas e Ferramentas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('D.J. Primus Comércio de Máquinas e Ferramentas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DCTech Systems Automação Industrial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DCTech Systems Automação Industrial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DCTech Systems Automação Industrial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DECATEC LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DECATEC LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DECATEC LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Deerfos Latino America, Imp. Exp. e Comercio de Abrasivos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Deerfos Latino America, Imp. Exp. e Comercio de Abrasivos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Deerfos Latino America, Imp. Exp. e Comercio de Abrasivos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DELTA  COMERCIO, IMPORTAÇÃO E EXPORTAÇÃO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DELTA  COMERCIO, IMPORTAÇÃO E EXPORTAÇÃO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DELTA  COMERCIO, IMPORTAÇÃO E EXPORTAÇÃO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DELTA ULTRASSONS INDÚSTRIA E COMÉRCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DELTA ULTRASSONS INDÚSTRIA E COMÉRCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DELTA ULTRASSONS INDÚSTRIA E COMÉRCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DERATECH BRASIL COMERCIO DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DERATECH BRASIL COMERCIO DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DERATECH BRASIL COMERCIO DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DEUMEX DO BRASIL COMERCIAL IMPORTACAO E EXPORTACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DEUMEX DO BRASIL COMERCIAL IMPORTACAO E EXPORTACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DEUMEX DO BRASIL COMERCIAL IMPORTACAO E EXPORTACAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DGE - FABRICANTE DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DGE - FABRICANTE DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DGE - FABRICANTE DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DIALP INDUSTRIA E COMERCIO DE AUTO PECAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DIALP INDUSTRIA E COMERCIO DE AUTO PECAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DIALP INDUSTRIA E COMERCIO DE AUTO PECAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Divimec Tecnologia Industrial Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Divimec Tecnologia Industrial Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Divimec Tecnologia Industrial Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DNA VEDAÇÕES TÉCNICAS EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DNA VEDAÇÕES TÉCNICAS EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DNA VEDAÇÕES TÉCNICAS EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DOBER IND E COM DE PEÇAS DE FIXAÇÃO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DOBER IND E COM DE PEÇAS DE FIXAÇÃO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DOBER IND E COM DE PEÇAS DE FIXAÇÃO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DOCKSTEEL INDUSTRIA,COMERCIO E REPRESENTACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DOCKSTEEL INDUSTRIA,COMERCIO E REPRESENTACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DOCKSTEEL INDUSTRIA,COMERCIO E REPRESENTACAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DÜREN EQUIPAMENTOS INDUSTRIAIS LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DÜREN EQUIPAMENTOS INDUSTRIAIS LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DÜREN EQUIPAMENTOS INDUSTRIAIS LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('E R Soluções e Serviços de Instalação de Máquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'E R Soluções e Serviços de Instalação de Máquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('E R Soluções e Serviços de Instalação de Máquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('E1TG COMERCIO DE TRANSMISSOES MECANICAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'E1TG COMERCIO DE TRANSMISSOES MECANICAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('E1TG COMERCIO DE TRANSMISSOES MECANICAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ELETRO BUSCARIOLI LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ELETRO BUSCARIOLI LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ELETRO BUSCARIOLI LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Elite Pecas E Acessorios Para Soldagem Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Elite Pecas E Acessorios Para Soldagem Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Elite Pecas E Acessorios Para Soldagem Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Emax Engenharia e Automacao Industrial LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Emax Engenharia e Automacao Industrial LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Emax Engenharia e Automacao Industrial LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Emka Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Emka Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Emka Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EMOV BRASIL INDUSTRIA E COMERCIO EM TECNOLOGIA E MOVIMENTO LINEAR LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EMOV BRASIL INDUSTRIA E COMERCIO EM TECNOLOGIA E MOVIMENTO LINEAR LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EMOV BRASIL INDUSTRIA E COMERCIO EM TECNOLOGIA E MOVIMENTO LINEAR LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EMPREMAQ MÁQUINAS OPERATRIZES LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EMPREMAQ MÁQUINAS OPERATRIZES LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EMPREMAQ MÁQUINAS OPERATRIZES LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Energyarc Industrial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Energyarc Industrial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Energyarc Industrial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Engemarkc Engenharia Robotica LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Engemarkc Engenharia Robotica LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Engemarkc Engenharia Robotica LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ENTERFIX INDUSTRIA COMERCIO E SERVIÇOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ENTERFIX INDUSTRIA COMERCIO E SERVIÇOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ENTERFIX INDUSTRIA COMERCIO E SERVIÇOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Erwin Junker Máquinas LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Erwin Junker Máquinas LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Erwin Junker Máquinas LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Erzinger Industria Mecanica Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Erzinger Industria Mecanica Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Erzinger Industria Mecanica Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Essentra Indústria e Comércio Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Essentra Indústria e Comércio Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Essentra Indústria e Comércio Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ExpoJoy International Exhibition (Beijing) Co.,Ltd.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ExpoJoy International Exhibition (Beijing) Co.,Ltd.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ExpoJoy International Exhibition (Beijing) Co.,Ltd.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FABRIFIX FIXADORES'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FABRIFIX FIXADORES', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FABRIFIX FIXADORES'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FACHINI MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FACHINI MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FACHINI MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Fagor Arrasate, S. Coop.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Fagor Arrasate, S. Coop.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Fagor Arrasate, S. Coop.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Faro Technologies Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Faro Technologies Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Faro Technologies Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FEBRATEC IND. COMÉRCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FEBRATEC IND. COMÉRCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FEBRATEC IND. COMÉRCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FERRAMENTAS GEDORE DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FERRAMENTAS GEDORE DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FERRAMENTAS GEDORE DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Fesma Industria E Comercio De Ferramentas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Fesma Industria E Comercio De Ferramentas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Fesma Industria E Comercio De Ferramentas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FIX ENERGY INDUSTRIA E COMERCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FIX ENERGY INDUSTRIA E COMERCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FIX ENERGY INDUSTRIA E COMERCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FKL-MAQUINAS HIDRAULICAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FKL-MAQUINAS HIDRAULICAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FKL-MAQUINAS HIDRAULICAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FORT EQUIPAMENTOS E PRODUTOS PARA INDUSTRIA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FORT EQUIPAMENTOS E PRODUTOS PARA INDUSTRIA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FORT EQUIPAMENTOS E PRODUTOS PARA INDUSTRIA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Fricke Soldas Ltda. (balmer)'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Fricke Soldas Ltda. (balmer)', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Fricke Soldas Ltda. (balmer)'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FTM MECÂNICA DE PRECISÃO LTDA-ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FTM MECÂNICA DE PRECISÃO LTDA-ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FTM MECÂNICA DE PRECISÃO LTDA-ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FUJI FERRAMENTAS E MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FUJI FERRAMENTAS E MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FUJI FERRAMENTAS E MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Fundicao Mademil LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Fundicao Mademil LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Fundicao Mademil LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FUSOPAR PARAFUSOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FUSOPAR PARAFUSOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FUSOPAR PARAFUSOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GAA INDUSTRIA E COMERCIO DE MAQUINAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GAA INDUSTRIA E COMERCIO DE MAQUINAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GAA INDUSTRIA E COMERCIO DE MAQUINAS E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Gasparini Mercosul - Industria e Comercio de Maquinas LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Gasparini Mercosul - Industria e Comercio de Maquinas LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Gasparini Mercosul - Industria e Comercio de Maquinas LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GCR Máq. Indústria e Comércio de Máquinas Eireli'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GCR Máq. Indústria e Comércio de Máquinas Eireli', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GCR Máq. Indústria e Comércio de Máquinas Eireli'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GDB METALMACHINERY INDUSTRIA E COMERCIO DE MÁQUINAS - EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GDB METALMACHINERY INDUSTRIA E COMERCIO DE MÁQUINAS - EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GDB METALMACHINERY INDUSTRIA E COMERCIO DE MÁQUINAS - EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GERDAU ACOS LONGOS S.A.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GERDAU ACOS LONGOS S.A.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GERDAU ACOS LONGOS S.A.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GN SIMOES PROMOCAO DE VENDAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GN SIMOES PROMOCAO DE VENDAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GN SIMOES PROMOCAO DE VENDAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GOLDEN EGRET BRASIL IMP. E EXP. DE CARBIDE LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GOLDEN EGRET BRASIL IMP. E EXP. DE CARBIDE LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GOLDEN EGRET BRASIL IMP. E EXP. DE CARBIDE LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GRAVOMARK GRAVAÇÃO E MARCAÇÃO INDUSTRIAL Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GRAVOMARK GRAVAÇÃO E MARCAÇÃO INDUSTRIAL Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GRAVOMARK GRAVAÇÃO E MARCAÇÃO INDUSTRIAL Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Grupo Goncalves Dias S A'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Grupo Goncalves Dias S A', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Grupo Goncalves Dias S A'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GRV Software LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GRV Software LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GRV Software LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GSK BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GSK BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GSK BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GZERO TECNOLOGIA E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GZERO TECNOLOGIA E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GZERO TECNOLOGIA E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('H SOLDAS MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'H SOLDAS MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('H SOLDAS MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Haimer Do Brasil Comercio De Ferramentas Industriais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Haimer Do Brasil Comercio De Ferramentas Industriais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Haimer Do Brasil Comercio De Ferramentas Industriais Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HELUKABEL DO BRASIL COMERCIO DE CABOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HELUKABEL DO BRASIL COMERCIO DE CABOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HELUKABEL DO BRASIL COMERCIO DE CABOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Hércules Motores Elétricos Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Hércules Motores Elétricos Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Hércules Motores Elétricos Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HIGH-TEC IND E COM DE MAQUINAS - MATRIZ'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HIGH-TEC IND E COM DE MAQUINAS - MATRIZ', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HIGH-TEC IND E COM DE MAQUINAS - MATRIZ'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HIGH-TEC INDUSTRIA E COMERCIO DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HIGH-TEC INDUSTRIA E COMERCIO DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HIGH-TEC INDUSTRIA E COMERCIO DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HOVAM DO BRASIL MAQUINAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HOVAM DO BRASIL MAQUINAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HOVAM DO BRASIL MAQUINAS E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HYPERTECH ROBOTICA E AUTOMACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HYPERTECH ROBOTICA E AUTOMACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HYPERTECH ROBOTICA E AUTOMACAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('I P Comércio e Assessoria de Serviços de Produção Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'I P Comércio e Assessoria de Serviços de Produção Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('I P Comércio e Assessoria de Serviços de Produção Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('IARE Eficiência Energética em Ar Comprimido'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'IARE Eficiência Energética em Ar Comprimido', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('IARE Eficiência Energética em Ar Comprimido'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Ibatech Tecnologia Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Ibatech Tecnologia Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Ibatech Tecnologia Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ICAGL EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ICAGL EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ICAGL EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('IFM ELECTRONIC LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'IFM ELECTRONIC LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('IFM ELECTRONIC LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('IMMAC DO BRASIL COMERCIO DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'IMMAC DO BRASIL COMERCIO DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('IMMAC DO BRASIL COMERCIO DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Inter CNC Maquinas'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Inter CNC Maquinas', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Inter CNC Maquinas'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Intermáquinas Com de Máquinas e Equipamentos'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Intermáquinas Com de Máquinas e Equipamentos', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Intermáquinas Com de Máquinas e Equipamentos'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Ipanema Importadora Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Ipanema Importadora Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Ipanema Importadora Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ISOMAQ'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ISOMAQ', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ISOMAQ'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Isotron LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Isotron LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Isotron LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('JAGUALUM IND COM DE ALUMÍNIO EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'JAGUALUM IND COM DE ALUMÍNIO EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('JAGUALUM IND COM DE ALUMÍNIO EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Jamo Equipamentos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Jamo Equipamentos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Jamo Equipamentos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('JR ACESSORIOS EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'JR ACESSORIOS EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('JR ACESSORIOS EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Jrg Saturno Comercial Ltda Me'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Jrg Saturno Comercial Ltda Me', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Jrg Saturno Comercial Ltda Me'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('K&T COMERCIO EXPORTAÇÃO E IMPORTAÇÃO DE LAMINAS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'K&T COMERCIO EXPORTAÇÃO E IMPORTAÇÃO DE LAMINAS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('K&T COMERCIO EXPORTAÇÃO E IMPORTAÇÃO DE LAMINAS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Kamp Automatização Industrial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Kamp Automatização Industrial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Kamp Automatização Industrial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('KITO CROSBY BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'KITO CROSBY BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('KITO CROSBY BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('KRIAT IMPORTACAO E EXPORTACAO DE ARTIGOS PARA PRESENTES LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'KRIAT IMPORTACAO E EXPORTACAO DE ARTIGOS PARA PRESENTES LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('KRIAT IMPORTACAO E EXPORTACAO DE ARTIGOS PARA PRESENTES LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('L V. D. DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'L V. D. DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('L V. D. DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Laser Optics Do Brasil Comercio De Acessorios Para Maquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Laser Optics Do Brasil Comercio De Acessorios Para Maquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Laser Optics Do Brasil Comercio De Acessorios Para Maquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LBZ COMAZA MÁQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LBZ COMAZA MÁQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LBZ COMAZA MÁQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Lenzi Importacao Exportacao E Treinamento Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Lenzi Importacao Exportacao E Treinamento Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Lenzi Importacao Exportacao E Treinamento Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LHF SISTEMAS DE TESTE E MEDICAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LHF SISTEMAS DE TESTE E MEDICAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LHF SISTEMAS DE TESTE E MEDICAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LIBELLULA SOFTWARE LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LIBELLULA SOFTWARE LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LIBELLULA SOFTWARE LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Linak Do Brasil Comercio De Atuadores Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Linak Do Brasil Comercio De Atuadores Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Linak Do Brasil Comercio De Atuadores Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Linear Comércio de Equipamentos LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Linear Comércio de Equipamentos LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Linear Comércio de Equipamentos LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LINGATEC SOLUÇÃO EM MOVIMENTAÇÃO DE CARGAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LINGATEC SOLUÇÃO EM MOVIMENTAÇÃO DE CARGAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LINGATEC SOLUÇÃO EM MOVIMENTAÇÃO DE CARGAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LÓGICA INFORMÁTICA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LÓGICA INFORMÁTICA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LÓGICA INFORMÁTICA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Longa Industrial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Longa Industrial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Longa Industrial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('M. SYSTEMS MANUTENCAO, MEDICAO E COMERCIO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'M. SYSTEMS MANUTENCAO, MEDICAO E COMERCIO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('M. SYSTEMS MANUTENCAO, MEDICAO E COMERCIO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MAG LAVADORAS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MAG LAVADORAS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MAG LAVADORAS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MANTRADE SUPRIMENTOS, MANUTENCAO E AUTOMACAO INDUSTRIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MANTRADE SUPRIMENTOS, MANUTENCAO E AUTOMACAO INDUSTRIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MANTRADE SUPRIMENTOS, MANUTENCAO E AUTOMACAO INDUSTRIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MARAFON INDUSTRIA DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MARAFON INDUSTRIA DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MARAFON INDUSTRIA DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MAS COMERCIO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MAS COMERCIO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MAS COMERCIO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Materializa Tecnologia Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Materializa Tecnologia Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Materializa Tecnologia Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Megaplasma Comercial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Megaplasma Comercial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Megaplasma Comercial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Mep do Brasil Imp e Com de Máquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Mep do Brasil Imp e Com de Máquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Mep do Brasil Imp e Com de Máquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MERCOSUL INDUSTRIA DE MOTORES S/A'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MERCOSUL INDUSTRIA DE MOTORES S/A', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MERCOSUL INDUSTRIA DE MOTORES S/A'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Metalúrgica Cortesa Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Metalúrgica Cortesa Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Metalúrgica Cortesa Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Metalúrgica Várzea Paulista S.A'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Metalúrgica Várzea Paulista S.A', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Metalúrgica Várzea Paulista S.A'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('METAMAK DISTRIBUIDORA DE MAQUINAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'METAMAK DISTRIBUIDORA DE MAQUINAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('METAMAK DISTRIBUIDORA DE MAQUINAS E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MG PORTO BELO EMPREENDIMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MG PORTO BELO EMPREENDIMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MG PORTO BELO EMPREENDIMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MHP INDÚSTRIA COMERCIO E ASSISTÊNCIA DE MÁQUINAS LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MHP INDÚSTRIA COMERCIO E ASSISTÊNCIA DE MÁQUINAS LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MHP INDÚSTRIA COMERCIO E ASSISTÊNCIA DE MÁQUINAS LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Micro Metal Industria e Comercio Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Micro Metal Industria e Comercio Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Micro Metal Industria e Comercio Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MODERTECH ASSISTENCIA TECNICA CNC LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MODERTECH ASSISTENCIA TECNICA CNC LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MODERTECH ASSISTENCIA TECNICA CNC LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MOOVIT MÁQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MOOVIT MÁQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MOOVIT MÁQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MOROTO INDUSTRIA E COMERCIO DE ASPIRADORES INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MOROTO INDUSTRIA E COMERCIO DE ASPIRADORES INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MOROTO INDUSTRIA E COMERCIO DE ASPIRADORES INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Motor Spindle Brasil Importacao E Exportacao Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Motor Spindle Brasil Importacao E Exportacao Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Motor Spindle Brasil Importacao E Exportacao Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MOVAI LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MOVAI LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MOVAI LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Mrx Rodas e Rodizios LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Mrx Rodas e Rodizios LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Mrx Rodas e Rodizios LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MULTIMOLAS INDUSTRIA DE MOLAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MULTIMOLAS INDUSTRIA DE MOLAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MULTIMOLAS INDUSTRIA DE MOLAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NADEL CNC AUTOMAÇÃO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NADEL CNC AUTOMAÇÃO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NADEL CNC AUTOMAÇÃO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NASCHOLD ELEMENTOS DE FIXACAO INDUSTRIA E COMERCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NASCHOLD ELEMENTOS DE FIXACAO INDUSTRIA E COMERCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NASCHOLD ELEMENTOS DE FIXACAO INDUSTRIA E COMERCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NEADE INDUSTRIA E COMERCIO DE PRODUTOS PARA ELEVACAO E MOVIMENTACAO DE CARGAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NEADE INDUSTRIA E COMERCIO DE PRODUTOS PARA ELEVACAO E MOVIMENTACAO DE CARGAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NEADE INDUSTRIA E COMERCIO DE PRODUTOS PARA ELEVACAO E MOVIMENTACAO DE CARGAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NEOPECAS COMERCIO E IMPORTACAO DE PECAS PARA MAQUINAS EM GERAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NEOPECAS COMERCIO E IMPORTACAO DE PECAS PARA MAQUINAS EM GERAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NEOPECAS COMERCIO E IMPORTACAO DE PECAS PARA MAQUINAS EM GERAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL IND. E COM. LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NETZSCH DO BRASIL IND. E COM. LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NETZSCH DO BRASIL IND. E COM. LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NEWFAN FABRICACAO E INSTALACAO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NEWFAN FABRICACAO E INSTALACAO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NEWFAN FABRICACAO E INSTALACAO DE MAQUINAS E EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NEWTEC FILTROS E PEÇAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NEWTEC FILTROS E PEÇAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NEWTEC FILTROS E PEÇAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Newton Indústria E Comércio Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Newton Indústria E Comércio Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Newton Indústria E Comércio Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NIEDAX BRASIL SISTEMAS PARA INFRAESTRUTURAS ELETRICAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NIEDAX BRASIL SISTEMAS PARA INFRAESTRUTURAS ELETRICAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NIEDAX BRASIL SISTEMAS PARA INFRAESTRUTURAS ELETRICAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Nitrocut Comercial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Nitrocut Comercial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Nitrocut Comercial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Nord Drivesystems Brasil LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Nord Drivesystems Brasil LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Nord Drivesystems Brasil LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OBR EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OBR EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OBR EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OKE FERRAMENTAS DE USINAGEM DE PRECISAO DO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OKE FERRAMENTAS DE USINAGEM DE PRECISAO DO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OKE FERRAMENTAS DE USINAGEM DE PRECISAO DO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Omis Brasil Indústria e Comércio de Máquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Omis Brasil Indústria e Comércio de Máquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Omis Brasil Indústria e Comércio de Máquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Operatrix A. L. David'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Operatrix A. L. David', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Operatrix A. L. David'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OR BRASIL COMERCIAL IMPORTADORA E EXPORTADORA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OR BRASIL COMERCIAL IMPORTADORA E EXPORTADORA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OR BRASIL COMERCIAL IMPORTADORA E EXPORTADORA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ORC ORCAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ORC ORCAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ORC ORCAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ORTHOMETRIC - INDUSTRIA E COMERCIO DE PRODUTOS MEDICOS E ODONTOLOGICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ORTHOMETRIC - INDUSTRIA E COMERCIO DE PRODUTOS MEDICOS E ODONTOLOGICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ORTHOMETRIC - INDUSTRIA E COMERCIO DE PRODUTOS MEDICOS E ODONTOLOGICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('P.S. PRODUTOS E SOLUCOES PARA COMBUSTAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'P.S. PRODUTOS E SOLUCOES PARA COMBUSTAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('P.S. PRODUTOS E SOLUCOES PARA COMBUSTAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Patagonia CNC Machines Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Patagonia CNC Machines Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Patagonia CNC Machines Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PCL ACOPLAMENTOS HIDRÁULICOS E PNEUMÁTICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PCL ACOPLAMENTOS HIDRÁULICOS E PNEUMÁTICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PCL ACOPLAMENTOS HIDRÁULICOS E PNEUMÁTICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PEZARIN INDUSTRIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PEZARIN INDUSTRIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PEZARIN INDUSTRIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PIROW INDÚSTRIA E COMERCIO DE FILTROS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PIROW INDÚSTRIA E COMERCIO DE FILTROS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PIROW INDÚSTRIA E COMERCIO DE FILTROS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Plmx Solucoes Para Negocios Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Plmx Solucoes Para Negocios Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Plmx Solucoes Para Negocios Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('POLICOMP COMERCIO DE COMPONENTES INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'POLICOMP COMERCIO DE COMPONENTES INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('POLICOMP COMERCIO DE COMPONENTES INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PR2 IMPORTACAO E EXPORTACAO - EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PR2 IMPORTACAO E EXPORTACAO - EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PR2 IMPORTACAO E EXPORTACAO - EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PRENSAS HIDRAULICAS DO BRASIL, FABRICACAO, COMERCIO E MANUTENCAO DE MAQUINAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PRENSAS HIDRAULICAS DO BRASIL, FABRICACAO, COMERCIO E MANUTENCAO DE MAQUINAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PRENSAS HIDRAULICAS DO BRASIL, FABRICACAO, COMERCIO E MANUTENCAO DE MAQUINAS E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Pressmatik Equipamentos Hidráulicos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Pressmatik Equipamentos Hidráulicos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Pressmatik Equipamentos Hidráulicos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PREVISÃO PRESILHAS COMÉRCIO DE ACESSÓRIOS LTDA ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PREVISÃO PRESILHAS COMÉRCIO DE ACESSÓRIOS LTDA ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PREVISÃO PRESILHAS COMÉRCIO DE ACESSÓRIOS LTDA ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PRODUTOS ELETRÔNICOS METALTEX LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PRODUTOS ELETRÔNICOS METALTEX LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PRODUTOS ELETRÔNICOS METALTEX LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PROFFIXO DO BRASIL INDUSTRIA E COMERCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PROFFIXO DO BRASIL INDUSTRIA E COMERCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PROFFIXO DO BRASIL INDUSTRIA E COMERCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PROMARKING TECNOLOGIA E AUTOMACAO INDUSTRIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PROMARKING TECNOLOGIA E AUTOMACAO INDUSTRIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PROMARKING TECNOLOGIA E AUTOMACAO INDUSTRIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Promob Softwares S A'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Promob Softwares S A', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Promob Softwares S A'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PWM MANUTENÇÃO E INSTALAÇÃO EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PWM MANUTENÇÃO E INSTALAÇÃO EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PWM MANUTENÇÃO E INSTALAÇÃO EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PWM Réguas Digitais ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PWM Réguas Digitais ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PWM Réguas Digitais ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Rapid Engrenagens de Precisao LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Rapid Engrenagens de Precisao LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Rapid Engrenagens de Precisao LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RATTS INDUSTRIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RATTS INDUSTRIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RATTS INDUSTRIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RB INDUSTRIA DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RB INDUSTRIA DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RB INDUSTRIA DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RCM IMPORTADORA DE FERRAMENTAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RCM IMPORTADORA DE FERRAMENTAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RCM IMPORTADORA DE FERRAMENTAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('REDUTORES IBR LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'REDUTORES IBR LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('REDUTORES IBR LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('REGO-FIX BRASIL COMERCIO DE PEÇAS E EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'REGO-FIX BRASIL COMERCIO DE PEÇAS E EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('REGO-FIX BRASIL COMERCIO DE PEÇAS E EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('REIS & REIS INDUSTRIA E COMERCIO DE MAQUINAS ESPECIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'REIS & REIS INDUSTRIA E COMERCIO DE MAQUINAS ESPECIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('REIS & REIS INDUSTRIA E COMERCIO DE MAQUINAS ESPECIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Restoclean do Brasil Comércio  Importação e exportação  Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Restoclean do Brasil Comércio  Importação e exportação  Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Restoclean do Brasil Comércio  Importação e exportação  Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RHD SOLUÇÕES EM PERFIS DE ALUMÍNIO MODULAR LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RHD SOLUÇÕES EM PERFIS DE ALUMÍNIO MODULAR LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RHD SOLUÇÕES EM PERFIS DE ALUMÍNIO MODULAR LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RN INDUSTRIAL, IMPORTACAO E EXPORTACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RN INDUSTRIAL, IMPORTACAO E EXPORTACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RN INDUSTRIAL, IMPORTACAO E EXPORTACAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RS Systems Industrial Automation Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RS Systems Industrial Automation Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RS Systems Industrial Automation Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RTC DO BRASIL EQUIPAMENTOS INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RTC DO BRASIL EQUIPAMENTOS INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RTC DO BRASIL EQUIPAMENTOS INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RUD CORRENTES INDUSTRIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RUD CORRENTES INDUSTRIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RUD CORRENTES INDUSTRIAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RUFIX LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RUFIX LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RUFIX LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Salvagnini Italia S.p.A.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Salvagnini Italia S.p.A.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Salvagnini Italia S.p.A.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SAMEACH INDUSTRIA E COMERCIO DE ACESSORIOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SAMEACH INDUSTRIA E COMERCIO DE ACESSORIOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SAMEACH INDUSTRIA E COMERCIO DE ACESSORIOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SAMES EQUIPAMENTOS DE PULVERIZACAO E EXTRUSAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SAMES EQUIPAMENTOS DE PULVERIZACAO E EXTRUSAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SAMES EQUIPAMENTOS DE PULVERIZACAO E EXTRUSAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SANTEC COMBUSTÃO, AUTOMAÇÃO, INDÚSTRIA E COMERCIO LTDA - ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SANTEC COMBUSTÃO, AUTOMAÇÃO, INDÚSTRIA E COMERCIO LTDA - ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SANTEC COMBUSTÃO, AUTOMAÇÃO, INDÚSTRIA E COMERCIO LTDA - ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SBI SOLUÇÕES EM EQUIPAMENTOS DE SOLDAGEM LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SBI SOLUÇÕES EM EQUIPAMENTOS DE SOLDAGEM LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SBI SOLUÇÕES EM EQUIPAMENTOS DE SOLDAGEM LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SCANSYSTEM LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SCANSYSTEM LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SCANSYSTEM LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SELETO COMERCIAL IMPORTADORA E EXPORTADORA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SELETO COMERCIAL IMPORTADORA E EXPORTADORA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SELETO COMERCIAL IMPORTADORA E EXPORTADORA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Seyconel Automação Industrial Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Seyconel Automação Industrial Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Seyconel Automação Industrial Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SÍDEROS Consultoria e Representações Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SÍDEROS Consultoria e Representações Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SÍDEROS Consultoria e Representações Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SIGMATEK SYSTEMS BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SIGMATEK SYSTEMS BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SIGMATEK SYSTEMS BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Signode Brasileira Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Signode Brasileira Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Signode Brasileira Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SINDICATO PATRONAL DA INDÚSTRIA MECÂNICA DE JOINVILLE E DA INDUSTRIA MECANICA, METALUGICA E DO MATERIAL ELETRICO REGIÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SINDICATO PATRONAL DA INDÚSTRIA MECÂNICA DE JOINVILLE E DA INDUSTRIA MECANICA, METALUGICA E DO MATERIAL ELETRICO REGIÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SINDICATO PATRONAL DA INDÚSTRIA MECÂNICA DE JOINVILLE E DA INDUSTRIA MECANICA, METALUGICA E DO MATERIAL ELETRICO REGIÃO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SOLIDCAM LATAM SOFTWARES E SERVICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SOLIDCAM LATAM SOFTWARES E SERVICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SOLIDCAM LATAM SOFTWARES E SERVICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SONDA IMPORT LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SONDA IMPORT LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SONDA IMPORT LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Sorg Indústria E Comércio De Máquinas Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Sorg Indústria E Comércio De Máquinas Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Sorg Indústria E Comércio De Máquinas Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SOS BOX FABRICACAO DE EMBALAGENS DE MADEIRA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SOS BOX FABRICACAO DE EMBALAGENS DE MADEIRA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SOS BOX FABRICACAO DE EMBALAGENS DE MADEIRA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SpiraxSarco Indústria E Comércio Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SpiraxSarco Indústria E Comércio Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SpiraxSarco Indústria E Comércio Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Stahl Talhas Equipamentos De Movimentação Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Stahl Talhas Equipamentos De Movimentação Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Stahl Talhas Equipamentos De Movimentação Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('STAR CNC Machine Tool Corp.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'STAR CNC Machine Tool Corp.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('STAR CNC Machine Tool Corp.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('STEMMER IMAGING LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'STEMMER IMAGING LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('STEMMER IMAGING LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Strada Representacoes Comerciais Ltda Me'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Strada Representacoes Comerciais Ltda Me', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Strada Representacoes Comerciais Ltda Me'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUBRA DO BRASIL IND. COM. REPRES. LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUBRA DO BRASIL IND. COM. REPRES. LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUBRA DO BRASIL IND. COM. REPRES. LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUKHA - AUTOMAÇÃO DE MÁQUINAS INDUSTRIAIS EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUKHA - AUTOMAÇÃO DE MÁQUINAS INDUSTRIAIS EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUKHA - AUTOMAÇÃO DE MÁQUINAS INDUSTRIAIS EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Sul Corte Importadora de Ferramentas LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Sul Corte Importadora de Ferramentas LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Sul Corte Importadora de Ferramentas LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Sumig Solucoes Para Solda E Corte Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Sumig Solucoes Para Solda E Corte Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Sumig Solucoes Para Solda E Corte Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Super Ar Industria e Comercio de Suprimentos e Equipamentos Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Super Ar Industria e Comercio de Suprimentos e Equipamentos Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Super Ar Industria e Comercio de Suprimentos e Equipamentos Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUPRASONIC EMPREENDIMENTOS E COMERCIO ELETRONICA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUPRASONIC EMPREENDIMENTOS E COMERCIO ELETRONICA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUPRASONIC EMPREENDIMENTOS E COMERCIO ELETRONICA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Suprimas Industria e comercio LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Suprimas Industria e comercio LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Suprimas Industria e comercio LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SVL - COMERCIO IMPORTACAO E EXPORTACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SVL - COMERCIO IMPORTACAO E EXPORTACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SVL - COMERCIO IMPORTACAO E EXPORTACAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Sysadvance – Sistemas de Engenharia SA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Sysadvance – Sistemas de Engenharia SA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Sysadvance – Sistemas de Engenharia SA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TABANO CURVAS EM TUBOS LTDA EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TABANO CURVAS EM TUBOS LTDA EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TABANO CURVAS EM TUBOS LTDA EPP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TAREFA REFORMAS E MANUTENCOES LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TAREFA REFORMAS E MANUTENCOES LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TAREFA REFORMAS E MANUTENCOES LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tasco Limitada'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tasco Limitada', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tasco Limitada'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tauana Comercio Industria LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tauana Comercio Industria LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tauana Comercio Industria LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TECC DESENVOLVIMENTO E SOLUCOES TECNOLOGICAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TECC DESENVOLVIMENTO E SOLUCOES TECNOLOGICAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TECC DESENVOLVIMENTO E SOLUCOES TECNOLOGICAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Techno Safe Soluções Industriais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Techno Safe Soluções Industriais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Techno Safe Soluções Industriais Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TECHPOSTO TECNOLOGIA EM EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TECHPOSTO TECNOLOGIA EM EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TECHPOSTO TECNOLOGIA EM EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tecnigrav Industria E Comercio Ltda EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tecnigrav Industria E Comercio Ltda EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tecnigrav Industria E Comercio Ltda EPP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TECNOTRAT BRASIL LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TECNOTRAT BRASIL LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TECNOTRAT BRASIL LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TEKFAB'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TEKFAB', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TEKFAB'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TEKNİK CUTTİNG TOOLS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TEKNİK CUTTİNG TOOLS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TEKNİK CUTTİNG TOOLS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TELE RADIO BRASIL SISTEMAS DE CONTROLE REMOTO LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TELE RADIO BRASIL SISTEMAS DE CONTROLE REMOTO LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TELE RADIO BRASIL SISTEMAS DE CONTROLE REMOTO LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TF -TOP.FUSIÓN INDUSTRIA DE TUBOS E CONEXÕES LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TF -TOP.FUSIÓN INDUSTRIA DE TUBOS E CONEXÕES LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TF -TOP.FUSIÓN INDUSTRIA DE TUBOS E CONEXÕES LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Thomas Tecnica Comercial Elementos De Transmissao Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Thomas Tecnica Comercial Elementos De Transmissao Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Thomas Tecnica Comercial Elementos De Transmissao Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tiesse Sul Robótica – Indústria e Comércio de Máquinas Automáticas LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tiesse Sul Robótica – Indústria e Comércio de Máquinas Automáticas LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tiesse Sul Robótica – Indústria e Comércio de Máquinas Automáticas LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TM Maquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TM Maquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TM Maquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TORNOS TECHNOLOGIES BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TORNOS TECHNOLOGIES BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TORNOS TECHNOLOGIES BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Torvel Equipamentos Hidraulicos LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Torvel Equipamentos Hidraulicos LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Torvel Equipamentos Hidraulicos LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TOTALCAD COMERCIO E SERVICOS TECNOLÓGICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TOTALCAD COMERCIO E SERVICOS TECNOLÓGICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TOTALCAD COMERCIO E SERVICOS TECNOLÓGICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TPI – TECNICA EM PINTURA INDUSTRIAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TPI – TECNICA EM PINTURA INDUSTRIAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TPI – TECNICA EM PINTURA INDUSTRIAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TRACTIAN TECNOLOGIA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TRACTIAN TECNOLOGIA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TRACTIAN TECNOLOGIA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tramontina Garibaldi S.A Indústria Metalúrgica'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tramontina Garibaldi S.A Indústria Metalúrgica', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tramontina Garibaldi S.A Indústria Metalúrgica'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Transmec Redutores & Serviços Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Transmec Redutores & Serviços Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Transmec Redutores & Serviços Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TREFILACAO UNIAO DE METAIS S A'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TREFILACAO UNIAO DE METAIS S A', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TREFILACAO UNIAO DE METAIS S A'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Triaxis Industria E Comercio de Máquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Triaxis Industria E Comercio de Máquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Triaxis Industria E Comercio de Máquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TRIMBLE BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TRIMBLE BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TRIMBLE BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TRS COMERCIAL E IMPORTADORA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TRS COMERCIAL E IMPORTADORA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TRS COMERCIAL E IMPORTADORA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tsubaki Brasil Equipamentos Industriais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tsubaki Brasil Equipamentos Industriais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tsubaki Brasil Equipamentos Industriais Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Uhag Service Máquinas e Equipamentos LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Uhag Service Máquinas e Equipamentos LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Uhag Service Máquinas e Equipamentos LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Uniarc Industria de Soldas Automaticas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Uniarc Industria de Soldas Automaticas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Uniarc Industria de Soldas Automaticas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('UNICMAQ BRASIL COM DE MÁQUINAS E INSTRUMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'UNICMAQ BRASIL COM DE MÁQUINAS E INSTRUMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('UNICMAQ BRASIL COM DE MÁQUINAS E INSTRUMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('UNITEC INDUSTRIA E COMERCIO DE ABRASIVOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'UNITEC INDUSTRIA E COMERCIO DE ABRASIVOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('UNITEC INDUSTRIA E COMERCIO DE ABRASIVOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('UP3D TECNOLOGIA COMERCIO E SERVICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'UP3D TECNOLOGIA COMERCIO E SERVICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('UP3D TECNOLOGIA COMERCIO E SERVICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('USI BRASIL LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'USI BRASIL LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('USI BRASIL LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('USICAST INDÚSTRIA E COMÉRCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'USICAST INDÚSTRIA E COMÉRCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('USICAST INDÚSTRIA E COMÉRCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('V&F IMPORTACAO EXPORTACAO E SERVICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'V&F IMPORTACAO EXPORTACAO E SERVICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('V&F IMPORTACAO EXPORTACAO E SERVICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('V8 EQUIPAMENTOS TRANSFORMACAO DO ACO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'V8 EQUIPAMENTOS TRANSFORMACAO DO ACO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('V8 EQUIPAMENTOS TRANSFORMACAO DO ACO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Vahle Sistemas Elétricos LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Vahle Sistemas Elétricos LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Vahle Sistemas Elétricos LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VALENTIN COMERCIO DE MAQUINAS, PECAS E SOLUCOES TECNICAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VALENTIN COMERCIO DE MAQUINAS, PECAS E SOLUCOES TECNICAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VALENTIN COMERCIO DE MAQUINAS, PECAS E SOLUCOES TECNICAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VALVULAS E MICROFUSAO G4 LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VALVULAS E MICROFUSAO G4 LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VALVULAS E MICROFUSAO G4 LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Ventowag Tecnologia Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Ventowag Tecnologia Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Ventowag Tecnologia Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VLB TEC, S.A. - PT513 552 049'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VLB TEC, S.A. - PT513 552 049', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VLB TEC, S.A. - PT513 552 049'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Vps Máquinas Indústria Comércio e Importação De Máquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Vps Máquinas Indústria Comércio e Importação De Máquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Vps Máquinas Indústria Comércio e Importação De Máquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WALTER IND E COM LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WALTER IND E COM LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WALTER IND E COM LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WELD VISION'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WELD VISION', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WELD VISION'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WELD VISION INDUSTRIA E COMERCIO DE EQUIPAMENTOS PARA SOLDA E CORTE LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WELD VISION INDUSTRIA E COMERCIO DE EQUIPAMENTOS PARA SOLDA E CORTE LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WELD VISION INDUSTRIA E COMERCIO DE EQUIPAMENTOS PARA SOLDA E CORTE LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Wgb Com de Imp e Exp Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Wgb Com de Imp e Exp Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Wgb Com de Imp e Exp Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WHITE MAMMOTH IMPORTACAO EXPORTACAO E SERVICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WHITE MAMMOTH IMPORTACAO EXPORTACAO E SERVICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WHITE MAMMOTH IMPORTACAO EXPORTACAO E SERVICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WISKA DO BRASIL ELETROTÉCNICA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WISKA DO BRASIL ELETROTÉCNICA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WISKA DO BRASIL ELETROTÉCNICA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WITTENSTEIN DO BRASIL SISTEMAS MECATRONICOS LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WITTENSTEIN DO BRASIL SISTEMAS MECATRONICOS LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WITTENSTEIN DO BRASIL SISTEMAS MECATRONICOS LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WS CRANES INDUSTRIA METALURGICA LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WS CRANES INDUSTRIA METALURGICA LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WS CRANES INDUSTRIA METALURGICA LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('YAWEI BRASIL COMERCIO DE MAQUINAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'YAWEI BRASIL COMERCIO DE MAQUINAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('YAWEI BRASIL COMERCIO DE MAQUINAS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Zagonel Iluminação S.A.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Zagonel Iluminação S.A.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Zagonel Iluminação S.A.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Zikeli Indústria Mecânica Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Zikeli Indústria Mecânica Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Zikeli Indústria Mecânica Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ZIMMER GROUP SOUTH AMERICA IMP. E EXP. LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ZIMMER GROUP SOUTH AMERICA IMP. E EXP. LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ZIMMER GROUP SOUTH AMERICA IMP. E EXP. LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ZOLLER DO BRASIL SOLUCOES PARA A OTIMIZACAO DE PRODUCAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ZOLLER DO BRASIL SOLUCOES PARA A OTIMIZACAO DE PRODUCAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ZOLLER DO BRASIL SOLUCOES PARA A OTIMIZACAO DE PRODUCAO LTDA'));
  END IF;

  RAISE NOTICE 'Importação FEIMEC concluída. pub_id: %', pub_id;
END;
$$;
