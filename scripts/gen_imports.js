// Gera os 3 scripts SQL de importação
const XLSX = require('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/node_modules/xlsx');
const fs   = require('fs');

const esc = v => (v ? String(v).trim().replace(/'/g, "''") : '');

// ─── 1. MINERAÇÃO ──────────────────────────────────────────
const wbMin = XLSX.readFile('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/docs/Edição Mineração.xlsx');
const rowsMin = XLSX.utils.sheet_to_json(wbMin.Sheets[wbMin.SheetNames[0]], {header:1})
  .slice(1).filter(r => r[0] && String(r[0]).trim());

let sqlMin = `-- ═══════════════════════════════════════════════════════
--  INSERT — Edição Mineração (${rowsMin.length} empresas + contatos)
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

`;

for (const r of rowsMin) {
  const empresa  = esc(r[0]);
  const contato  = esc(r[1]);
  const addr     = esc(r[2]);
  const cidade   = esc(r[3]);
  const estado   = esc(r[4]);
  const cep      = esc(r[5]);

  sqlMin += `
  -- ${empresa}
  SELECT id INTO co_id FROM companies
    WHERE lower(trim(company_name)) = lower(trim('${empresa}')) LIMIT 1;
  IF co_id IS NOT NULL THEN
    UPDATE companies SET
      address = COALESCE(NULLIF(address,''), '${addr}'),
      city    = COALESCE(NULLIF(city,''),    '${cidade}'),
      state   = COALESCE(NULLIF(state,''),   '${estado}'),
      cep     = COALESCE(NULLIF(cep,''),     '${cep}'),
      segment = COALESCE(NULLIF(segment,''), 'Mineração'),
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE id = co_id;
${contato ? `    IF NOT EXISTS (SELECT 1 FROM contacts WHERE company_id = co_id AND lower(trim(name)) = lower(trim('${contato}'))) THEN
      INSERT INTO contacts (id, company_id, name, contact_type, created_at)
      VALUES (gen_random_uuid(), co_id, '${contato}', 'executivo', now());
    END IF;` : ''}
  END IF;
`;
}

sqlMin += `
  RAISE NOTICE 'Importação Mineração concluída. pub_id: %', pub_id;
END;
$$;
`;

fs.writeFileSync('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/scripts/mineracao_edicao_import.sql', sqlMin);
console.log('mineracao_edicao_import.sql gerado —', rowsMin.length, 'empresas');

// ─── 2. EXPOMAFE ───────────────────────────────────────────
const wbExp = XLSX.readFile('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/docs/Edição EXPOMAFE.xlsx');
const rowsExp = XLSX.utils.sheet_to_json(wbExp.Sheets[wbExp.SheetNames[0]], {header:1})
  .slice(1).filter(r => r[0] && String(r[0]).trim());

let sqlExp = `-- ═══════════════════════════════════════════════════════
--  INSERT — Edição EXPOMAFE (${rowsExp.length} empresas)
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

`;

for (const r of rowsExp) {
  const empresa = esc(r[0]);
  sqlExp += `
  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('${empresa}'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), '${empresa}', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('${empresa}'));
  END IF;
`;
}

sqlExp += `
  RAISE NOTICE 'Importação EXPOMAFE concluída. pub_id: %', pub_id;
END;
$$;
`;

fs.writeFileSync('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/scripts/expomafe_import.sql', sqlExp);
console.log('expomafe_import.sql gerado —', rowsExp.length, 'empresas');

// ─── 3. FEIMEC ─────────────────────────────────────────────
const wbFei = XLSX.readFile('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/docs/Edição 42 - FEIMEC.xlsx');
const rowsFei = XLSX.utils.sheet_to_json(wbFei.Sheets[wbFei.SheetNames[0]], {header:1})
  .slice(1).filter(r => r[0] && String(r[0]).trim());

let sqlFei = `-- ═══════════════════════════════════════════════════════
--  INSERT — Edição FEIMEC (${rowsFei.length} empresas)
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

`;

for (const r of rowsFei) {
  const empresa = esc(r[0]);
  sqlFei += `
  IF NOT EXISTS (SELECT 1 FROM companies WHERE lower(trim(company_name)) = lower(trim('${empresa}'))) THEN
    INSERT INTO companies (id, company_name, segment, status, publication_ids, created_by, created_at)
    VALUES (gen_random_uuid(), '${empresa}', 'Máquinas e Equipamentos', 'prospect',
            jsonb_build_array(pub_id::text), uid, now());
  ELSE
    UPDATE companies SET
      publication_ids = CASE WHEN publication_ids @> jsonb_build_array(pub_id::text) THEN publication_ids
                             ELSE publication_ids || jsonb_build_array(pub_id::text) END
    WHERE lower(trim(company_name)) = lower(trim('${empresa}'));
  END IF;
`;
}

sqlFei += `
  RAISE NOTICE 'Importação FEIMEC concluída. pub_id: %', pub_id;
END;
$$;
`;

fs.writeFileSync('C:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/scripts/feimec_import.sql', sqlFei);
console.log('feimec_import.sql gerado —', rowsFei.length, 'empresas');
