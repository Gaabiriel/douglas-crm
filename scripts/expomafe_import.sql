-- ═══════════════════════════════════════════════════════
--  INSERT — Edição EXPOMAFE (291 empresas)
--  Publicação vinculada: Edição EXPOMAFE (type = 'revista')
--  Execute no Supabase SQL Editor
-- ═══════════════════════════════════════════════════════
-- Substitua <SEU_USER_ID> pelo UUID do seu usuário

DO $$
DECLARE
  uid    uuid := '<SEU_USER_ID>';
  pub_id uuid;
BEGIN
  SELECT id INTO pub_id FROM publications
    WHERE name ILIKE '%expomafe%'
    LIMIT 1;

  IF pub_id IS NULL THEN
    RAISE NOTICE 'Publicação Edição EXPOMAFE não encontrada. Crie-a primeiro no sistema.';
    RETURN;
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ABMAQ'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ABMAQ', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ABMAQ'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ACCURL BRASIL LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ACCURL BRASIL LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ACCURL BRASIL LTDA.'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ADEPTMEC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ADEPTMEC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ADEPTMEC'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALLSERVICE MANUTENCAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALLSERVICE MANUTENCAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALLSERVICE MANUTENCAO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALL LUBRIFICANTES'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALL LUBRIFICANTES', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALL LUBRIFICANTES'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ALUMAQ LOCAÇÃO E COMÉRCIO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ALUMAQ LOCAÇÃO E COMÉRCIO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ALUMAQ LOCAÇÃO E COMÉRCIO'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Amatools Comercial e Importadora Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Amatools Comercial e Importadora Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Amatools Comercial e Importadora Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AMERICA CNC DO BRASIL LTDA - 41 9 9711 0143'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AMERICA CNC DO BRASIL LTDA - 41 9 9711 0143', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AMERICA CNC DO BRASIL LTDA - 41 9 9711 0143'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AMF INDUSTECNICA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AMF INDUSTECNICA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AMF INDUSTECNICA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ANDELI SOLDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ANDELI SOLDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ANDELI SOLDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('AMOB'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'AMOB', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('AMOB'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Anca Do Brasil Retificas De Precisão Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Anca Do Brasil Retificas De Precisão Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Anca Do Brasil Retificas De Precisão Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('API METROLOGIC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'API METROLOGIC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('API METROLOGIC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('APLITECNO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'APLITECNO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('APLITECNO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Arbustec Representacao De Equipamentos Idustriais Ltda - EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Arbustec Representacao De Equipamentos Idustriais Ltda - EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Arbustec Representacao De Equipamentos Idustriais Ltda - EPP'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ASSISTEMAQ'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ASSISTEMAQ', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ASSISTEMAQ'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Automatisa Sistemas Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Automatisa Sistemas Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Automatisa Sistemas Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Ava Comercio Importacao E Export De Equip Industriais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Ava Comercio Importacao E Export De Equip Industriais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Ava Comercio Importacao E Export De Equip Industriais Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BALMER TRADIÇÃO EM SOLDAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BALMER TRADIÇÃO EM SOLDAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BALMER TRADIÇÃO EM SOLDAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BALTEC EQUIPAMENTOS INDUSTRIAIS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BALTEC EQUIPAMENTOS INDUSTRIAIS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BALTEC EQUIPAMENTOS INDUSTRIAIS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BEL AIR PNEUMÁTICA E HIDRAULICA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BEL AIR PNEUMÁTICA E HIDRAULICA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BEL AIR PNEUMÁTICA E HIDRAULICA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BELA MÁQUINAS SOLUÇÕES'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BELA MÁQUINAS SOLUÇÕES', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BELA MÁQUINAS SOLUÇÕES'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Belgo Bekaert Arames Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Belgo Bekaert Arames Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Belgo Bekaert Arames Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BGT Serviços e Representações Industriais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BGT Serviços e Representações Industriais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BGT Serviços e Representações Industriais Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BONDMANN QUIMICA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BONDMANN QUIMICA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BONDMANN QUIMICA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BOXER SOLDAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BOXER SOLDAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BOXER SOLDAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Brasfixo Fixos Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Brasfixo Fixos Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Brasfixo Fixos Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BRASFER FERRAMENTARIA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BRASFER FERRAMENTARIA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BRASFER FERRAMENTARIA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Brevil - Bremer & Marcovil Metalomecânica LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Brevil - Bremer & Marcovil Metalomecânica LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Brevil - Bremer & Marcovil Metalomecânica LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('BTB TRANSFER SPA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'BTB TRANSFER SPA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('BTB TRANSFER SPA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CABEÇOTES TASSI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CABEÇOTES TASSI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CABEÇOTES TASSI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CARNIER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CARNIER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CARNIER'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Cavaco Store LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Cavaco Store LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Cavaco Store LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CHMT MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CHMT MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CHMT MAQUINAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CNC FACIL MAQUINAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CNC FACIL MAQUINAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CNC FACIL MAQUINAS E EQUIPAMENTOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CNCShop Parts For CNC LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CNCShop Parts For CNC LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CNCShop Parts For CNC LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Codinter do Brasil Equipamentos Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Codinter do Brasil Equipamentos Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Codinter do Brasil Equipamentos Ltda.'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('COMPRINT'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'COMPRINT', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('COMPRINT'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Conan Industria e Comercio de Produtos Eletro Eletronico'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Conan Industria e Comercio de Produtos Eletro Eletronico', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Conan Industria e Comercio de Produtos Eletro Eletronico'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CONFORMEAÇO MÁQUINAS E EQUIPAMENTOS Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CONFORMEAÇO MÁQUINAS E EQUIPAMENTOS Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CONFORMEAÇO MÁQUINAS E EQUIPAMENTOS Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Consultora Macroscope Chile Limitada'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Consultora Macroscope Chile Limitada', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Consultora Macroscope Chile Limitada'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CONTROL ARC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CONTROL ARC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CONTROL ARC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Corelmaq Soluções Industriais LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Corelmaq Soluções Industriais LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Corelmaq Soluções Industriais LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CORTESA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CORTESA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CORTESA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CRV INDUSTRIAL PARAFUSOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CRV INDUSTRIAL PARAFUSOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CRV INDUSTRIAL PARAFUSOS LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('CRIPPA BRASIL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'CRIPPA BRASIL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('CRIPPA BRASIL'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DARD WATERJET LASER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DARD WATERJET LASER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DARD WATERJET LASER'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DEUMEX DO BRASIL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DEUMEX DO BRASIL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DEUMEX DO BRASIL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DISTRIBUIDORA RODILINE'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DISTRIBUIDORA RODILINE', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DISTRIBUIDORA RODILINE'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DJ PRIMUS MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DJ PRIMUS MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DJ PRIMUS MAQUINAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Dhalmar Bauru Industria E Comercio De Maquinas Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Dhalmar Bauru Industria E Comercio De Maquinas Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Dhalmar Bauru Industria E Comercio De Maquinas Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('DOBER FIXAÇÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'DOBER FIXAÇÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('DOBER FIXAÇÃO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Drillmaster Indústria e Comércio de Máquinas Ltda Epp'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Drillmaster Indústria e Comércio de Máquinas Ltda Epp', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Drillmaster Indústria e Comércio de Máquinas Ltda Epp'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EASA ROLAMENTOS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EASA ROLAMENTOS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EASA ROLAMENTOS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EFD INDUCAO BRASIL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EFD INDUCAO BRASIL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EFD INDUCAO BRASIL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EMBRATOP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EMBRATOP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EMBRATOP'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ENERGYARC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ENERGYARC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ENERGYARC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ENOMOTO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ENOMOTO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ENOMOTO'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Erasmo José Barbosa -EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Erasmo José Barbosa -EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Erasmo José Barbosa -EPP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Eroma Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Eroma Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Eroma Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EUROBOOR'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EUROBOOR', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EUROBOOR'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('EUROIMPIANTI DO BRASIL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'EUROIMPIANTI DO BRASIL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('EUROIMPIANTI DO BRASIL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FACHINI MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FACHINI MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FACHINI MAQUINAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FEBRATEC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FEBRATEC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FEBRATEC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FESMA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FESMA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FESMA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FICEP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FICEP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FICEP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FITAS DE AÇO MCM'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FITAS DE AÇO MCM', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FITAS DE AÇO MCM'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FERNANDO PEZARIN DE OLIVEIRA - ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FERNANDO PEZARIN DE OLIVEIRA - ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FERNANDO PEZARIN DE OLIVEIRA - ME'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FOCCO SOLUÇÕES EM GESTÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FOCCO SOLUÇÕES EM GESTÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FOCCO SOLUÇÕES EM GESTÃO'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('FUTURA TECNOLOGIA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'FUTURA TECNOLOGIA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('FUTURA TECNOLOGIA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GAHOTECH MAQUINAS E EQUIPAMENTOS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GAHOTECH MAQUINAS E EQUIPAMENTOS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GAHOTECH MAQUINAS E EQUIPAMENTOS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GERDAU'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GERDAU', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GERDAU'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GESAC DO BRASIL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GESAC DO BRASIL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GESAC DO BRASIL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GGD METALS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GGD METALS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GGD METALS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GIOVENZANA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GIOVENZANA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GIOVENZANA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GLORYMAQ'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GLORYMAQ', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GLORYMAQ'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GNS MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GNS MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GNS MAQUINAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GIMI BONOMI LATIN AMERICA S/A'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GIMI BONOMI LATIN AMERICA S/A', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GIMI BONOMI LATIN AMERICA S/A'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GOLDEN EGRET BRASIL IMP. E EXP. DE CARBIDE LTDA. - GESAC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GOLDEN EGRET BRASIL IMP. E EXP. DE CARBIDE LTDA. - GESAC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GOLDEN EGRET BRASIL IMP. E EXP. DE CARBIDE LTDA. - GESAC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GOMASUL BORRACHAS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GOMASUL BORRACHAS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GOMASUL BORRACHAS LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GRUPO ALLTECH'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GRUPO ALLTECH', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GRUPO ALLTECH'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GRUPO ARPI ASPERSUL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GRUPO ARPI ASPERSUL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GRUPO ARPI ASPERSUL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GRUPO BAW'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GRUPO BAW', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GRUPO BAW'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('GUARNIERI / AVVO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'GUARNIERI / AVVO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('GUARNIERI / AVVO'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HANS LASER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HANS LASER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HANS LASER'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Hansa Flex Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Hansa Flex Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Hansa Flex Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HELUKABEL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HELUKABEL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HELUKABEL'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('HIGH-TEC IND E COM DE MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'HIGH-TEC IND E COM DE MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('HIGH-TEC IND E COM DE MAQUINAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Hovam do Brasil Máquinas e Equipamentos'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Hovam do Brasil Máquinas e Equipamentos', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Hovam do Brasil Máquinas e Equipamentos'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('IC Porto Comércio e Importação de Ferramentas – Eireli'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'IC Porto Comércio e Importação de Ferramentas – Eireli', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('IC Porto Comércio e Importação de Ferramentas – Eireli'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('IGNA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'IGNA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('IGNA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('IMETEX INDUSTRIA E COMERCIO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'IMETEX INDUSTRIA E COMERCIO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('IMETEX INDUSTRIA E COMERCIO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Industria e Comercio de Molas Futura LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Industria e Comercio de Molas Futura LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Industria e Comercio de Molas Futura LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('INTERCNC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'INTERCNC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('INTERCNC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Inova Laser Gravacoes Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Inova Laser Gravacoes Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Inova Laser Gravacoes Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Instrutemp Instrumentos De Medição Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Instrutemp Instrumentos De Medição Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Instrutemp Instrumentos De Medição Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Isotron Eireli'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Isotron Eireli', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Isotron Eireli'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('JEDEL FERRAMENTAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'JEDEL FERRAMENTAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('JEDEL FERRAMENTAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('JRG SATURNO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'JRG SATURNO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('JRG SATURNO'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('JUNKER  - LTA - ZEMA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'JUNKER  - LTA - ZEMA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('JUNKER  - LTA - ZEMA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('KDB Industrial Importação e Exportação Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'KDB Industrial Importação e Exportação Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('KDB Industrial Importação e Exportação Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('KMW EQUIPAMENTOS DE PINTURA EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'KMW EQUIPAMENTOS DE PINTURA EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('KMW EQUIPAMENTOS DE PINTURA EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Lama Eventos e Viagens LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Lama Eventos e Viagens LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Lama Eventos e Viagens LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LASERLINE GMBH'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LASERLINE GMBH', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LASERLINE GMBH'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LHF SISTEMAS DE TESTES E MEDIÇÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LHF SISTEMAS DE TESTES E MEDIÇÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LHF SISTEMAS DE TESTES E MEDIÇÃO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Libellula do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Libellula do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Libellula do Brasil Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Lupus Equipamentos Para Lubrificação E Abastecimento Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Lupus Equipamentos Para Lubrificação E Abastecimento Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Lupus Equipamentos Para Lubrificação E Abastecimento Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LUKAS ERZETT GMBH CO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LUKAS ERZETT GMBH CO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LUKAS ERZETT GMBH CO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('LVD'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'LVD', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('LVD'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MAG LAVADORAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MAG LAVADORAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MAG LAVADORAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MAQTECH'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MAQTECH', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MAQTECH'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Marcelo Fernandes Decoração'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Marcelo Fernandes Decoração', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Marcelo Fernandes Decoração'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Marcon Indústria Metalúrgica LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Marcon Indústria Metalúrgica LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Marcon Indústria Metalúrgica LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MÁRIO HENRIQUE VERDI LOPES – ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MÁRIO HENRIQUE VERDI LOPES – ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MÁRIO HENRIQUE VERDI LOPES – ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Marposs Aparelhos Eletronicos De Medicao Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Marposs Aparelhos Eletronicos De Medicao Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Marposs Aparelhos Eletronicos De Medicao Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MAS COMERCIO DE MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MAS COMERCIO DE MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MAS COMERCIO DE MAQUINAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Matripolo Moldes E Injetados Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Matripolo Moldes E Injetados Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Matripolo Moldes E Injetados Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MAX PHOTONICS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MAX PHOTONICS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MAX PHOTONICS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MECANICA BONFANTI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MECANICA BONFANTI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MECANICA BONFANTI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MEGAPLASMA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MEGAPLASMA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MEGAPLASMA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MERAX   DISTRIBUICAO  IMPORTACAO E EXPORTACAO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MERAX   DISTRIBUICAO  IMPORTACAO E EXPORTACAO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MERAX   DISTRIBUICAO  IMPORTACAO E EXPORTACAO LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MICRO AUTOMAÇÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MICRO AUTOMAÇÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MICRO AUTOMAÇÃO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MILWAUKEE'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MILWAUKEE', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MILWAUKEE'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Minipa Do Brasil Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Minipa Do Brasil Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Minipa Do Brasil Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MODERTECH TECNOLOGIA EM MANUTENÇÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MODERTECH TECNOLOGIA EM MANUTENÇÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MODERTECH TECNOLOGIA EM MANUTENÇÃO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MOTORCLEAN'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MOTORCLEAN', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MOTORCLEAN'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MOVAI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MOVAI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MOVAI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MOROTÓ INDÚSTRIA E COMÉRCIO DE ASPIRADORES INDUSTRIAIS LTDA - EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MOROTÓ INDÚSTRIA E COMÉRCIO DE ASPIRADORES INDUSTRIAIS LTDA - EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MOROTÓ INDÚSTRIA E COMÉRCIO DE ASPIRADORES INDUSTRIAIS LTDA - EPP'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('MW DESENVOLVIMENTO DE NEGOCIOS INTERNACIONAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'MW DESENVOLVIMENTO DE NEGOCIOS INTERNACIONAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('MW DESENVOLVIMENTO DE NEGOCIOS INTERNACIONAIS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('N4 CONSULTING'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'N4 CONSULTING', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('N4 CONSULTING'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NEWFAN'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NEWFAN', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NEWFAN'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NR MAQUINAS E FERRAMENTAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NR MAQUINAS E FERRAMENTAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NR MAQUINAS E FERRAMENTAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('NZN Indústria e Comércio de Equipamentos LTDA - ARPI ASPERSUL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'NZN Indústria e Comércio de Equipamentos LTDA - ARPI ASPERSUL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('NZN Indústria e Comércio de Equipamentos LTDA - ARPI ASPERSUL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OBR Equipamentos Ind. Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OBR Equipamentos Ind. Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OBR Equipamentos Ind. Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ODIN COMPRESSORES'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ODIN COMPRESSORES', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ODIN COMPRESSORES'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OKE FERRAMENTAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OKE FERRAMENTAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OKE FERRAMENTAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OMP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OMP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OMP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OR BRASIL FIXAÇÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OR BRASIL FIXAÇÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OR BRASIL FIXAÇÃO'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('OXIBRAS CORTE E SOLDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'OXIBRAS CORTE E SOLDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('OXIBRAS CORTE E SOLDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PEMA WELDING AUTOMATION'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PEMA WELDING AUTOMATION', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PEMA WELDING AUTOMATION'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PARTNERVISION TECNOLOGIAS E CONSULTORIA PARA AUTOMAÇÃO INDUSTRIAL 4.0 IMPORTAÇÃO E EXPORTAÇÃO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PARTNERVISION TECNOLOGIAS E CONSULTORIA PARA AUTOMAÇÃO INDUSTRIAL 4.0 IMPORTAÇÃO E EXPORTAÇÃO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PARTNERVISION TECNOLOGIAS E CONSULTORIA PARA AUTOMAÇÃO INDUSTRIAL 4.0 IMPORTAÇÃO E EXPORTAÇÃO LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PRETEND CONTINENTAL CONTITECH'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PRETEND CONTINENTAL CONTITECH', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PRETEND CONTINENTAL CONTITECH'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Promarking Tecnologia E Automacao Industrial Ltda Epp'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Promarking Tecnologia E Automacao Industrial Ltda Epp', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Promarking Tecnologia E Automacao Industrial Ltda Epp'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('PWM Réguas Digitais ltda - Pablo Grunfeld ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'PWM Réguas Digitais ltda - Pablo Grunfeld ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('PWM Réguas Digitais ltda - Pablo Grunfeld ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Recia Indústria e Comércio de Equipamentos Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Recia Indústria e Comércio de Equipamentos Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Recia Indústria e Comércio de Equipamentos Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RAYTU DO BRASIL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RAYTU DO BRASIL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RAYTU DO BRASIL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RCM FERRAMENTAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RCM FERRAMENTAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RCM FERRAMENTAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RED LASER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RED LASER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RED LASER'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('REDUTORES IBR LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'REDUTORES IBR LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('REDUTORES IBR LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('REIS & REIS MAQUINAS ESPECIAIS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'REIS & REIS MAQUINAS ESPECIAIS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('REIS & REIS MAQUINAS ESPECIAIS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RESCANM 3D DIGITALIZACOES ESPECIAIS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RESCANM 3D DIGITALIZACOES ESPECIAIS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RESCANM 3D DIGITALIZACOES ESPECIAIS LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RK COMPONENTES INDUSTRIAIS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RK COMPONENTES INDUSTRIAIS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RK COMPONENTES INDUSTRIAIS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RN INDUSTRIAL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RN INDUSTRIAL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RN INDUSTRIAL'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ROCHATOOLS COMÉRCIO DE FERRAMENTAS EM GERAL LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ROCHATOOLS COMÉRCIO DE FERRAMENTAS EM GERAL LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ROCHATOOLS COMÉRCIO DE FERRAMENTAS EM GERAL LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ROLLOMATIC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ROLLOMATIC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ROLLOMATIC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Roleste Rolamentos LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Roleste Rolamentos LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Roleste Rolamentos LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('RVS3D'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'RVS3D', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('RVS3D'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SANSEI TALHAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SANSEI TALHAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SANSEI TALHAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SCAN SYSTEM'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SCAN SYSTEM', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SCAN SYSTEM'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SANCHES BLANES S/A INDÚSTRIA DE MÁQUINAS E FERRAMENTAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SANCHES BLANES S/A INDÚSTRIA DE MÁQUINAS E FERRAMENTAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SANCHES BLANES S/A INDÚSTRIA DE MÁQUINAS E FERRAMENTAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SigmaTEK Systems Brasil Ltda.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SigmaTEK Systems Brasil Ltda.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SigmaTEK Systems Brasil Ltda.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SINDIMEC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SINDIMEC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SINDIMEC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SOUTHWIND COMERCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SOUTHWIND COMERCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SOUTHWIND COMERCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SOLBERG'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SOLBERG', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SOLBERG'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SOLIDCAM'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SOLIDCAM', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SOLIDCAM'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SOS LASER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SOS LASER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SOS LASER'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SPIN'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SPIN', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SPIN'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Spinula Systems Eireli - EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Spinula Systems Eireli - EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Spinula Systems Eireli - EPP'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('STUD WELDING'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'STUD WELDING', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('STUD WELDING'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUKHA SOLUÇÕES EM SOLDAGEM'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUKHA SOLUÇÕES EM SOLDAGEM', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUKHA SOLUÇÕES EM SOLDAGEM'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Sunnen Do Br Ind E Com De Maq E Ferr De Brun Med E Acess Ltd'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Sunnen Do Br Ind E Com De Maq E Ferr De Brun Med E Acess Ltd', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Sunnen Do Br Ind E Com De Maq E Ferr De Brun Med E Acess Ltd'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUPER TORK'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUPER TORK', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUPER TORK'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUPRIMAS IND.COM.TUBOS FLEXÍVEIS LTDA.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUPRIMAS IND.COM.TUBOS FLEXÍVEIS LTDA.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUPRIMAS IND.COM.TUBOS FLEXÍVEIS LTDA.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('SUPRASONIC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'SUPRASONIC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('SUPRASONIC'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Taglio Tecnologia Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Taglio Tecnologia Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Taglio Tecnologia Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TAREFA REFORMAS E MANUTENÇÕES EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TAREFA REFORMAS E MANUTENÇÕES EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TAREFA REFORMAS E MANUTENÇÕES EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TAVI MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TAVI MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TAVI MAQUINAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TBR Adesivos e Selantes Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TBR Adesivos e Selantes Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TBR Adesivos e Selantes Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tecnología CS Instruments, S.L.'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tecnología CS Instruments, S.L.', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tecnología CS Instruments, S.L.'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TECPROPRO MANUTENÇÃO'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TECPROPRO MANUTENÇÃO', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TECPROPRO MANUTENÇÃO'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('The Chinese Mechanical Engineering Society'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'The Chinese Mechanical Engineering Society', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('The Chinese Mechanical Engineering Society'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Thiago Cardoso da Silva Consultoria Empresarial'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Thiago Cardoso da Silva Consultoria Empresarial', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Thiago Cardoso da Silva Consultoria Empresarial'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TM MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TM MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TM MAQUINAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TOPFUSION - TOPFIBER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TOPFUSION - TOPFIBER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TOPFUSION - TOPFIBER'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Tmta Brasil Representacoes Comerciais Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Tmta Brasil Representacoes Comerciais Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Tmta Brasil Representacoes Comerciais Ltda'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TORNOS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TORNOS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TORNOS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TRANSOR FILTER'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TRANSOR FILTER', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TRANSOR FILTER'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Triaxis Industria E Comercio Ltda  Epp'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Triaxis Industria E Comercio Ltda  Epp', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Triaxis Industria E Comercio Ltda  Epp'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TRIMOS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TRIMOS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TRIMOS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('TRS COMERCIAL E IMPORTADORA EIRELI'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'TRS COMERCIAL E IMPORTADORA EIRELI', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('TRS COMERCIAL E IMPORTADORA EIRELI'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('UNICOM DO BRASIL MÁQUINAS E EQUIPAMENTOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'UNICOM DO BRASIL MÁQUINAS E EQUIPAMENTOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('UNICOM DO BRASIL MÁQUINAS E EQUIPAMENTOS LTDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VÁLVULAS E MICROFUSÃO G4 LTDA - ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VÁLVULAS E MICROFUSÃO G4 LTDA - ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VÁLVULAS E MICROFUSÃO G4 LTDA - ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Vas Tecnologia Industrial EirelI - EPP'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Vas Tecnologia Industrial EirelI - EPP', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Vas Tecnologia Industrial EirelI - EPP'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('UNIARC'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'UNIARC', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('UNIARC'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('UP3D'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'UP3D', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('UP3D'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VALENTIN'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VALENTIN', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VALENTIN'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VCI BRASIL INDUSTRIA E COMERCIO DE EMBALAGENS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VCI BRASIL INDUSTRIA E COMERCIO DE EMBALAGENS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VCI BRASIL INDUSTRIA E COMERCIO DE EMBALAGENS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Ventes Serviços Industriais Ltda – ME'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Ventes Serviços Industriais Ltda – ME', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Ventes Serviços Industriais Ltda – ME'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Viso Quadros Técnicos e Escolares Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Viso Quadros Técnicos e Escolares Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Viso Quadros Técnicos e Escolares Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VITERBO MAQUINAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VITERBO MAQUINAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VITERBO MAQUINAS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Vollmer do Brasil Indústria de Máquinas LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Vollmer do Brasil Indústria de Máquinas LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Vollmer do Brasil Indústria de Máquinas LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('VMECA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'VMECA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('VMECA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Weld Vision Importação e Exportação LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Weld Vision Importação e Exportação LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Weld Vision Importação e Exportação LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WENDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WENDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WENDA'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WISERS FABRICACAO DE EQUIPAMENTOS ELETRONICOS LTDA'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WISERS FABRICACAO DE EQUIPAMENTOS ELETRONICOS LTDA', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WISERS FABRICACAO DE EQUIPAMENTOS ELETRONICOS LTDA'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('Wittenstein do Brasil Engenharia Mecânica Ltda'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'Wittenstein do Brasil Engenharia Mecânica Ltda', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('Wittenstein do Brasil Engenharia Mecânica Ltda'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WORKSTATIONS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WORKSTATIONS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WORKSTATIONS'));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('WS SERRAS'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'WS SERRAS', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('WS SERRAS'));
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

  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('ZAGONEL'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), 'ZAGONEL', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('ZAGONEL'));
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

  RAISE NOTICE 'Importação EXPOMAFE concluída. pub_id: %', pub_id;
END;
$$;
