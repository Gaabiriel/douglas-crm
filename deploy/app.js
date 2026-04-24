
// ═══════════════════════════════════════════
//  SUPABASE
// ═══════════════════════════════════════════
const SUPA_URL = 'https://zowjhfmdcdzysitknelb.supabase.co';
const SUPA_KEY = 'sb_publishable_-1hltRQLPYck-SGPGm4Fuw_c0LPnmj2';
const supa = window.supabase.createClient(SUPA_URL, SUPA_KEY);
// Instância separada para criar usuários sem sobrescrever a sessão do admin
const supaAdmin = window.supabase.createClient(SUPA_URL, SUPA_KEY, {
  auth: { storageKey: 'supa-admin-tmp', persistSession: false }
});

// Fire-and-forget helpers (UI não espera, Supabase salva em background)
function dbWrite(table, row, isUpdate = false) {
  const op = isUpdate
    ? supa.from(table).update(row).eq('id', row.id)
    : supa.from(table).insert(row);
  op.then(({ error }) => { if (error) { console.error('[db]', table, error.message); toast('Erro ao sincronizar: ' + error.message, 'err'); } });
}
function dbDel(table, id) {
  supa.from(table).delete().eq('id', id)
    .then(({ error }) => { if (error) console.error('[db]', table, 'delete', error.message); });
}
function dbBatch(table, rows) {
  supa.from(table).upsert(rows, { onConflict: 'id', ignoreDuplicates: true })
    .then(({ error }) => {
      if (error) {
        console.error('[db]', table, 'batch', error.message);
        toast(`Erro ao salvar no banco: ${error.message}`, 'err');
      }
    });
}

// ═══════════════════════════════════════════
//  STORAGE
// ═══════════════════════════════════════════
const S = { get: k => JSON.parse(localStorage.getItem('adcrm_' + k) || 'null'), set: (k, v) => localStorage.setItem('adcrm_' + k, JSON.stringify(v)) };
function getUsers() { return S.get('users') || [] }
function saveUsers(u) { S.set('users', u) }
function getCompanies() { return S.get('companies') || [] }
function saveCompanies(d) { S.set('companies', d); companies = d }
function getContacts() { return S.get('contacts') || [] }
function saveContacts(d) { S.set('contacts', d); contacts = d }
function getInteractions() { return S.get('interactions') || [] }
function saveInteractions(d) { S.set('interactions', d); interactions = d }
function getPubs() { return S.get('publications') || defaultPubs() }
function savePubs(d) { S.set('publications', d); publications = d }
function getContracts() { return S.get('contracts') || [] }
function saveContracts(d) { S.set('contracts', d); contracts = d }

function defaultPubs() {
  return [
    { id: uid(), name: 'Anuário Agro Negócio', short: 'Agro', type: 'anuario', edition: '2025', deadline: null },
    { id: uid(), name: 'Anuário Mineração', short: 'Mineração', type: 'anuario', edition: '2025', deadline: null },
    { id: uid(), name: 'Anuário ABIMAQ', short: 'ABIMAQ', type: 'anuario', edition: '2025', deadline: null },
    { id: uid(), name: 'Revista Máquinas e Equipamentos', short: 'M&E', type: 'revista', edition: '2025', deadline: null },
    { id: uid(), name: 'Edição FEIMEC', short: 'FEIMEC', type: 'revista', edition: '2025', deadline: null },
    { id: uid(), name: 'Edição Mineração', short: 'Ed.Min.', type: 'revista', edition: '2025', deadline: null },
  ];
}

let currentUser = null, currentDetailId = null, dragCompanyId = null, dragTargetStatus = null;
let companies = getCompanies(), contacts = getContacts(), interactions = getInteractions(), publications = getPubs(), contracts = [];
let activePubId = localStorage.getItem('crm-active-pub') || '';
let cwSearch = '', cwSort = 'prioridade', cwGroupFilter = 'todos';

function setActivePub(id) {
  activePubId = id;
  cwSearch = ''; cwSort = 'prioridade'; cwGroupFilter = 'todos';
  localStorage.setItem('crm-active-pub', id);
  _syncActivePubUI();
  renderAll();
}
function _syncActivePubUI() {
  const sel = document.getElementById('active-pub-sel');
  if (sel) sel.value = activePubId;
  const badge = document.getElementById('pub-mode-badge');
  const pub = activePubId ? publications.find(p => p.id === activePubId) : null;
  if (badge) badge.textContent = pub ? (pub.short || pub.name) : '';
  if (badge) badge.style.display = pub ? 'inline-flex' : 'none';
}

// ═══════════════════════════════════════════
//  UTILS
// ═══════════════════════════════════════════
function uid() { return crypto.randomUUID() }
function toast(msg, type = 'ok', action = null) {
  const t = document.createElement('div');
  t.className = `t-item ${type}`;
  const actionHtml = action ? `<button class="t-action" onclick="(${action.fn})();this.closest('.t-item').remove()">${action.label}</button>` : '';
  t.innerHTML = `<span>${type === 'ok' ? '✓' : '✗'}</span>${msg}${actionHtml}`;
  document.getElementById('toast').appendChild(t);
  setTimeout(() => t.remove(), action ? 6000 : 3000);
}
function fmtDate(d) { if (!d) return '—'; return new Date(d + 'T00:00:00').toLocaleDateString('pt-BR') }
function fmtMoney(v) { if (!v && v !== 0) return '—'; return new Intl.NumberFormat('pt-BR', { style: 'currency', currency: 'BRL' }).format(v) }
function ini(n) { if (!n) return '?'; return n.split(' ').slice(0, 2).map(w => w[0]).join('').toUpperCase() }
function getCompany(id) { return companies.find(c => c.id === id) }
function getPub(id) { return publications.find(p => p.id === id) }
function getContract(id) { return contracts.find(ct => ct.id === id) }
function calcContractValue(ct) {
  if (!ct) return 0;
  if (ct.editions?.length) return ct.editions.reduce((s, e) => s + (parseFloat(e.price_net || e.price_gross) || 0), 0);
  return parseFloat(ct.price_net || ct.price_gross) || 0;
}
function calcCompanyValue(companyId) {
  return contracts.filter(ct => ct.company_id === companyId).reduce((s, ct) => s + calcContractValue(ct), 0);
}

const STATUS = {
  prospect: { label: 'Prospect', cls: 's-prospect', color: 'var(--blue)', order: 0 },
  em_negociacao: { label: 'Em Negociação', cls: 's-em_negociacao', color: 'var(--amber)', order: 1 },
  fechado: { label: 'Fechado', cls: 's-fechado', color: 'var(--green)', order: 2 },
  negativado: { label: 'Negativado', cls: 's-negativado', color: 'var(--red)', order: 3 },
};
const INT_ICON = { ligacao: '📞', email: '📧', reuniao: '🤝', nota: '📝', status_change: '🔄' };
const INT_LABEL = { ligacao: 'Ligação', email: 'E-mail', reuniao: 'Reunião', nota: 'Nota', status_change: 'Mudança de Status' };

const AD_FORMATS = [
  { key: 'quarta_capa',    label: '4ª Capa'       },
  { key: 'terceira_capa',  label: '3ª Capa'       },
  { key: 'segunda_capa',   label: '2ª Capa'       },
  { key: 'pagina_dupla',   label: 'Página Dupla'  },
  { key: 'pagina',         label: 'Página'        },
  { key: 'meia_pagina',    label: '½ Página'      },
  { key: 'ficha_tecnica',  label: 'Ficha Técnica' },
];

// ═══════════════════════════════════════════
//  AUTH
// ═══════════════════════════════════════════
async function doLogin() {
  const email = document.getElementById('a-user').value.trim();
  const password = document.getElementById('a-pass').value;
  const err = document.getElementById('auth-err');
  const btn = document.querySelector('.btn-login');
  err.classList.remove('show');
  if (btn) { btn.disabled = true; btn.innerHTML = '<span class="spinner-sm"></span>Entrando…'; }
  const { data, error } = await supa.auth.signInWithPassword({ email, password });
  if (btn) { btn.disabled = false; btn.textContent = 'Entrar'; }
  if (error) { err.textContent = 'Email ou senha incorretos.'; err.classList.add('show'); return; }
  currentUser = await loadCurrentProfile(data.user);
  await initApp();
}
async function doLogout() {
  await supa.auth.signOut();
  currentUser = null;
  document.getElementById('auth-screen').style.display = 'flex';
  document.getElementById('app').style.display = 'none';
  document.getElementById('a-user').value = '';
  document.getElementById('a-pass').value = '';
}
async function loadCurrentProfile(user) {
  const { data } = await supa.from('profiles').select('*').eq('id', user.id).maybeSingle();
  if (data) return data;
  // Perfil não existe ainda — cria automaticamente (primeiro login após nova instalação)
  const profile = { id: user.id, name: user.email.split('@')[0], role: 'admin', email: user.email };
  await supa.from('profiles').upsert(profile);
  return profile;
}
async function loadAllData() {
  // Cada query é independente — erro numa não bloqueia as outras
  const results = await Promise.allSettled([
    supa.from('companies').select('*').order('created_at', { ascending: false }),
    supa.from('contacts').select('*'),
    supa.from('interactions').select('*').order('created_at', { ascending: false }),
    supa.from('publications').select('*'),
    supa.from('profiles').select('*'),
    supa.from('config').select('*').eq('id', 1).maybeSingle(),
    supa.from('contracts').select('*').order('created_at', { ascending: false }),
  ]);
  const [co, ct, it, pu, pr, cfg, cntr] = results.map(r => r.status === 'fulfilled' ? r.value : { data: null });
  companies    = co.data   || [];
  contacts     = ct.data   || [];
  interactions = it.data   || [];
  contracts    = cntr.data || [];
  if (pu.data?.length) {
    publications = pu.data;
  } else {
    // Primeiro uso — seed das publicações padrão no banco
    publications = defaultPubs();
    dbBatch('publications', publications);
  }
  if (pr.data?.length) S.set('users', pr.data);
  if (cfg.data) S.set('config', cfg.data);
}
async function initApp() {
  document.getElementById('auth-screen').style.display = 'none';
  document.getElementById('app').style.display = 'block';
  setupUser();
  await loadAllData();
  renderAll();
}
function setupUser() {
  document.getElementById('u-name').textContent = currentUser.name || currentUser.email || 'Usuário';
  document.getElementById('u-role').textContent = currentUser.role === 'admin' ? 'Administrador' : 'Representante';
  document.getElementById('u-av').textContent = ini(currentUser.name || currentUser.email || 'U');
  document.getElementById('nav-admin').style.display = currentUser.role === 'admin' ? '' : 'none';
}
// ═══════════════════════════════════════════
//  THEME
// ═══════════════════════════════════════════
// ═══════════════════════════════════════════
//  CUSTOM SELECT
// ═══════════════════════════════════════════
function enhanceSel(id) {
  const orig = document.getElementById(id);
  if (!orig || orig.tagName !== 'SELECT') return;
  if (document.getElementById('csel-' + id)) return; // já foi enhançado

  orig.style.display = 'none';

  const getLabel = () => orig.options[orig.selectedIndex]?.textContent?.trim() || '';
  const buildOpts = () => [...orig.options].map((o, i) =>
    `<div class="csel-opt${orig.selectedIndex === i ? ' active' : ''}" onclick="cselPick('${id}',${i})">${o.textContent.trim()}</div>`
  ).join('');

  const wrap = document.createElement('div');
  wrap.className = 'csel';
  wrap.id = 'csel-' + id;
  wrap.innerHTML = `
    <div class="csel-trigger" onclick="cselToggle('${id}')">
      <span id="csel-val-${id}">${getLabel()}</span>
      <svg class="csel-arrow" width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
    </div>
    <div class="csel-panel" id="csel-panel-${id}">${buildOpts()}</div>`;

  orig.parentNode.insertBefore(wrap, orig);
  wrap.appendChild(orig);

  // Atualiza painel quando as options mudarem (ex: populateFilters)
  new MutationObserver(() => {
    const panel = document.getElementById('csel-panel-' + id);
    const val = document.getElementById('csel-val-' + id);
    if (panel) panel.innerHTML = buildOpts();
    if (val) val.textContent = getLabel();
  }).observe(orig, { childList: true, subtree: true });
}

function cselToggle(id) {
  const wrap = document.getElementById('csel-' + id);
  if (!wrap) return;
  const isOpen = wrap.classList.contains('open');
  document.querySelectorAll('.csel.open').forEach(c => c.classList.remove('open'));
  if (!isOpen) {
    wrap.classList.add('open');
    const active = wrap.querySelector('.csel-opt.active');
    if (active) setTimeout(() => active.scrollIntoView({ block: 'nearest' }), 0);
  }
}

function cselPick(id, idx) {
  const orig = document.getElementById(id);
  const wrap = document.getElementById('csel-' + id);
  if (!orig || !wrap) return;
  orig.selectedIndex = idx;
  orig.dispatchEvent(new Event('change', { bubbles: true }));
  const val = document.getElementById('csel-val-' + id);
  if (val) val.textContent = orig.options[idx]?.textContent?.trim() || '';
  wrap.querySelectorAll('.csel-opt').forEach((o, i) => o.classList.toggle('active', i === idx));
  wrap.classList.remove('open');
}

// Fecha ao clicar fora
document.addEventListener('click', (e) => {
  if (!e.target.closest('.csel'))
    document.querySelectorAll('.csel.open').forEach(c => c.classList.remove('open'));
});

// ── Custom confirm dialog ────────────────────────────────
function confirmDialog(msg, onConfirm, { title = 'Confirmar exclusão', confirmLabel = 'Excluir', danger = true } = {}) {
  const ov = document.getElementById('confirm-ov');
  document.getElementById('confirm-title').textContent = title;
  document.getElementById('confirm-msg').textContent = msg;
  document.getElementById('confirm-foot').innerHTML = `
    <button class="btn btn-ghost" onclick="closeConfirm()">Cancelar</button>
    <button class="btn ${danger ? 'btn-danger' : 'btn-gold'}" id="confirm-ok">${confirmLabel}</button>`;
  document.getElementById('confirm-ok').onclick = () => { closeConfirm(); onConfirm(); };
  ov.style.display = 'flex';
}
function closeConfirm() { document.getElementById('confirm-ov').style.display = 'none'; }

// ═══════════════════════════════════════════
//  HELP MODAL
// ═══════════════════════════════════════════
const HELP_SECTIONS = {
  carteira: {
    title: 'Carteira do Dia',
    sub: 'Sua tela principal — mostra exatamente o que fazer em cada dia de trabalho.',
    blocks: [
      { title: 'Seleção de publicação', items: [
        { ico: '📋', label: 'Escolher publicação', desc: 'Na tela inicial, clique na publicação em que vai trabalhar hoje (Anuário Mineração, Agro, etc.). O número grande mostra quantas empresas ativas estão naquela carteira.' },
        { ico: '🔄', label: 'Trocar publicação', desc: 'Clique em "← trocar" no subtítulo da Carteira para voltar à tela de seleção. Os filtros são resetados automaticamente.' },
      ]},
      { title: 'Fila de ação priorizada', items: [
        { ico: '🔴', label: 'Follow-up Atrasado', desc: 'Empresas com data de follow-up já passada. Prioridade máxima — aparecem primeiro e em vermelho.' },
        { ico: '🟡', label: 'Sem Contato +14 dias', desc: 'Prospects e negociações sem nenhuma interação registrada há mais de 14 dias. Ordenadas pela maior ausência.' },
        { ico: '🟢', label: 'Em Negociação', desc: 'Empresas com negociação ativa e contato recente — acompanhe o andamento.' },
        { ico: '⚪', label: 'Prospects', desc: 'Empresas ainda não abordadas na carteira desta publicação.' },
      ]},
      { title: 'Filtros e ordenação', items: [
        { ico: '🔍', label: 'Buscar por nome', desc: 'Digite parte do nome da empresa na caixa de busca — a lista filtra em tempo real sem precisar confirmar.' },
        { ico: '🏷', label: 'Filtrar por grupo', desc: 'Clique nos pills (Todos / 🔴 Atrasados / 🟡 +14d / 🟢 Negociação / ⚪ Prospects) para ver apenas aquele grupo de empresas.' },
        { ico: '↕', label: 'Ordenar', desc: 'Três opções de ordenação: Prioridade (padrão — urgência do grupo), A–Z Nome (alfabético dentro de cada grupo), Sem contato (maior ausência de interação primeiro).' },
      ]},
      { title: 'Ações rápidas por empresa', items: [
        { ico: '📞', label: 'Ligar', desc: 'Abre o discador do dispositivo com o telefone do contato principal. Aparece apenas se houver telefone cadastrado.' },
        { ico: '💬', label: 'WhatsApp', desc: 'Abre o WhatsApp Web já com o número do contato. Aparece apenas se houver WhatsApp cadastrado.' },
        { ico: '✓', label: 'Registrar interação', desc: 'Abre um painel rápido na base da tela: escolha o tipo (Ligação/E-mail/Reunião/Nota), escreva uma observação, defina o próximo follow-up e atualize o status — tudo sem sair da Carteira.' },
        { ico: '↗', label: 'Abrir ficha', desc: 'Clique no nome ou em qualquer parte do card para abrir a ficha completa da empresa com histórico, contatos e contratos.' },
      ]},
    ],
    tip: '💡 Trabalhe de cima pra baixo: comece pelos vermelhos, depois amarelos, depois verdes. Use o filtro de grupo para focar em apenas um segmento por vez.',
  },
  dashboard: {
    title: 'Relatórios',
    sub: 'Visão analítica do desempenho comercial — acesse pelo menu lateral.',
    blocks: [
      { title: 'Indicadores principais', items: [
        { ico: '📈', label: 'Cards de estatísticas', desc: 'Total de empresas, contratos fechados, valor em negociação e follow-ups pendentes.' },
        { ico: '📊', label: 'Gráfico de fechamentos', desc: 'Contratos assinados por mês nos últimos 6 meses, com comparativo ao mês anterior.' },
        { ico: '🎯', label: 'Meta mensal', desc: 'Progresso em relação à meta definida em Configurações, com barra visual.' },
      ]},
      { title: 'Painéis de acompanhamento', items: [
        { ico: '⏳', label: 'Negociações paradas', desc: 'Empresas em negociação sem interação há mais de 30 dias — risco de esfriamento.' },
        { ico: '📅', label: 'Follow-ups próximos', desc: 'Empresas com follow-up nos próximos 7 dias.' },
        { ico: '🏆', label: 'Top Anunciantes', desc: 'Ranking por valor total em contratos fechados.' },
      ]},
    ],
    tip: '💡 Use Relatórios para revisões de desempenho. Para o dia a dia, use a Carteira.',
  },
  empresas: {
    title: 'Empresas',
    sub: 'Cadastro completo de prospects e anunciantes.',
    blocks: [
      { title: 'Cadastro', items: [
        { ico: '➕', label: 'Nova empresa', desc: 'Clique em "+ Nova Empresa" no topo. Preencha razão social, CNPJ (com validação automática) e endereço. O CEP preenche o endereço automaticamente.' },
        { ico: '🔍', label: 'Busca e filtros', desc: 'Filtre por status (Prospect, Em Negociação, Fechado, Negativado), publicação ou busque por nome, CNPJ ou cidade.' },
        { ico: '✎', label: 'Editar empresa', desc: 'Clique no ícone de lápis na linha da empresa para editar os dados.' },
      ]},
      { title: 'Ficha da empresa', items: [
        { ico: '👁', label: 'Abrir ficha', desc: 'Clique em qualquer linha da tabela ou card do funil para abrir a ficha completa com abas: Visão Geral, Contatos, Interações e Contratos.' },
        { ico: '📞', label: 'Contatos', desc: 'Cadastre múltiplos contatos por empresa com nome, cargo, telefone, WhatsApp e e-mail.' },
        { ico: '🏷', label: 'Tipo de contato', desc: 'Cada contato deve ter um tipo definido: Autorizante (quem aprova o contrato), Principal Executivo (ponto de contato do dia a dia) ou Influenciador (facilita a negociação). O tipo aparece como badge colorido na ficha.' },
        { ico: '🌡', label: 'Temperatura', desc: 'Defina se o lead está Quente 🟢, Morno 🟡 ou Frio 🔵 para priorizar abordagens.' },
      ]},
    ],
    tip: '💡 Ao salvar uma nova empresa, o sistema pergunta se deseja criar um contrato imediatamente. Identifique sempre o Autorizante — é quem assina.',
  },
  funil: {
    title: 'Funil de Vendas',
    sub: 'Visão kanban do pipeline comercial por estágio.',
    blocks: [
      { title: 'Uso do funil', items: [
        { ico: '🔀', label: 'Arrastar cards', desc: 'Arraste os cards entre as colunas (Prospect → Em Negociação → Fechado → Negativado) para atualizar o status da empresa.' },
        { ico: '🔍', label: 'Filtros', desc: 'Filtre por publicação, temperatura (Quente/Morno/Frio) e ordene por data, nome ou valor.' },
        { ico: '⚡', label: 'Ações rápidas', desc: 'Cada card tem botões para registrar interação rápida, editar empresa ou alterar status diretamente.' },
      ]},
    ],
    tip: '💡 O número no topo de cada coluna mostra quantas empresas estão naquele estágio.',
  },
  contratos: {
    title: 'Contratos',
    sub: 'Gestão de autorizações de publicidade.',
    blocks: [
      { title: 'Criar contrato', items: [
        { ico: '📄', label: 'Novo contrato', desc: 'Crie pela página Contratos ou dentro da ficha da empresa, na aba Contratos. Selecione a publicação para o formulário se adaptar (Anuário ou Revista).' },
        { ico: '📚', label: 'Anuário', desc: 'Escolha o espaço/formato, defina valores (Tabela, Bruto, Líquido), parcelas e informações de produção do anúncio.' },
        { ico: '📰', label: 'Revista', desc: 'Adicione múltiplas edições com espaço e valores individuais. O total é calculado automaticamente.' },
      ]},
      { title: 'Documento', items: [
        { ico: '🖨', label: 'Gerar PDF', desc: 'Clique em "PDF" para abrir a autorização de publicidade formatada pronta para impressão ou envio.' },
        { ico: '📝', label: 'Especificação técnica', desc: 'Use o builder de blocos para adicionar tópicos e observações que aparecem no documento gerado.' },
      ]},
    ],
    tip: '💡 Os valores são formatados automaticamente em R$ enquanto você digita.',
  },
  comissoes: {
    title: 'Comissões',
    sub: 'Acompanhe quanto cada representante vai receber por mês.',
    blocks: [
      { title: 'Como funciona', items: [
        { ico: '📄', label: 'Comissão no contrato', desc: 'Ao criar ou editar um contrato, preencha "% Comissão". O sistema calcula automaticamente o Valor Comissão com base no Valor Líquido. Você pode ajustar manualmente.' },
        { ico: '📅', label: 'Agrupamento mensal', desc: 'A página Comissões agrupa os contratos por mês (com base na Data de Assinatura). Cada grupo mostra total a pagar e quanto já foi pago.' },
        { ico: '💰', label: 'Totais no topo', desc: 'Cards resumem: total de comissões, valor já pago, valor pendente e o que vence este mês.' },
      ]},
      { title: 'Marcar como pago', items: [
        { ico: '✓', label: 'Botão Pago', desc: 'Clique em "✓ Pago" na linha do contrato para registrar que a comissão foi paga. A data de pagamento é registrada automaticamente.' },
        { ico: '↩', label: 'Desfazer', desc: 'Use o botão "↩ Desfazer" para reverter um pagamento marcado incorretamente.' },
        { ico: '🔍', label: 'Filtros', desc: 'Filtre por mês, publicação ou representante (disponível para admins) para ver apenas o que interessa.' },
      ]},
    ],
    tip: '💡 A comissão só aparece na lista se o contrato tiver valor de comissão preenchido e data de assinatura.',
  },
  interacoes: {
    title: 'Interações',
    sub: 'Histórico de todos os pontos de contato com empresas.',
    blocks: [
      { title: 'Registrar interação', items: [
        { ico: '📞', label: 'Tipos disponíveis', desc: 'Ligação, E-mail, Reunião, Nota interna ou Mudança de status. Cada tipo fica com ícone diferente no histórico.' },
        { ico: '➕', label: 'Como registrar', desc: 'Via menu Interações, dentro da ficha da empresa, ou pelo botão "+ Interação" no funil de vendas.' },
        { ico: '🔍', label: 'Filtros', desc: 'Filtre o histórico global por tipo de interação ou por empresa específica.' },
      ]},
    ],
    tip: '💡 Interações recentes são exibidas no Dashboard em "Atividade Recente".',
  },
  publicacoes: {
    title: 'Publicações',
    sub: 'Cadastro dos anuários e revistas — base do fluxo de trabalho.',
    blocks: [
      { title: 'Tipos de publicação', items: [
        { ico: '📚', label: 'Anuário', desc: 'Publicação anual com edição, prazo e vagas. Contratos usam formatos fixos de espaço (quarta capa, página dupla, meia página etc.).' },
        { ico: '📰', label: 'Revista', desc: 'Publicação periódica com múltiplas edições. Contratos permitem selecionar quais edições o anunciante participa, com valores individuais por edição.' },
      ]},
      { title: 'Publicação como workspace', items: [
        { ico: '🗂', label: 'Vincular empresas', desc: 'Ao cadastrar ou editar uma empresa, marque quais publicações ela faz parte. Isso define a carteira de cada publicação.' },
        { ico: '🔀', label: 'Seletor de publicação', desc: 'Na barra lateral, selecione "Trabalhando em" para filtrar toda a interface — Carteira, Empresas, Funil e Contratos — para aquela publicação.' },
        { ico: '✎', label: 'Editar / Excluir', desc: 'Mantenha os dados atualizados a cada ciclo. A exclusão só é permitida se não houver contratos vinculados.' },
      ]},
    ],
    tip: '💡 Crie a publicação primeiro, depois importe ou vincule as empresas a ela. Assim a Carteira do Dia funciona corretamente.',
  },
  email: {
    title: 'E-mail em Massa',
    sub: 'Envie mensagens para múltiplos contatos de uma vez.',
    blocks: [
      { title: 'Como usar', items: [
        { ico: '🎯', label: 'Selecionar destinatários', desc: 'Filtre por publicação e status. Marque as empresas desejadas ou use "Selecionar todas".' },
        { ico: '✍️', label: 'Redigir mensagem', desc: 'Escreva o assunto e corpo do e-mail. Use {nome} para personalizar com o nome da empresa.' },
        { ico: '📤', label: 'Enviar', desc: 'O sistema abre seu cliente de e-mail com os destinatários em BCC para preservar a privacidade.' },
      ]},
    ],
    tip: '💡 O e-mail é aberto no seu cliente padrão (Outlook, Gmail, etc.) — o envio é feito por você.',
  },
  config: {
    title: 'Configurações',
    sub: 'Personalize o sistema de acordo com suas preferências.',
    blocks: [
      { title: 'Opções disponíveis', items: [
        { ico: '🎯', label: 'Metas de vendas', desc: 'Defina sua meta mensal e anual em R$. Aparece no gráfico de progresso do Dashboard.' },
        { ico: '📧', label: 'Assinatura de e-mail', desc: 'Texto padrão inserido automaticamente nos e-mails em massa.' },
        { ico: '🎨', label: 'Aparência', desc: 'Escolha entre os temas Escuro, Suave e Claro.' },
      ]},
    ],
    tip: '💡 As configurações são salvas no banco de dados e sincronizadas entre dispositivos.',
  },
};

function openHelp() {
  document.getElementById('help-ov').style.display = 'flex';
  showHelpSection('carteira', document.querySelector('.help-nav-item'));
}
function closeHelp(e) {
  if (!e || e.target === document.getElementById('help-ov')) {
    document.getElementById('help-ov').style.display = 'none';
  }
}
function showHelpSection(key, btn) {
  document.querySelectorAll('.help-nav-item').forEach(b => b.classList.remove('active'));
  if (btn) btn.classList.add('active');
  const s = HELP_SECTIONS[key];
  if (!s) return;
  document.getElementById('help-body').innerHTML = `
    <div class="help-section-title">${s.title}</div>
    <div class="help-section-sub">${s.sub}</div>
    ${s.blocks.map(b => `
      <div class="help-block">
        <div class="help-block-title">${b.title}</div>
        ${b.items.map(i => `
          <div class="help-item">
            <div class="help-item-ico">${i.ico}</div>
            <div class="help-item-body">
              <div class="help-item-label">${i.label}</div>
              <div class="help-item-desc">${i.desc}</div>
            </div>
          </div>`).join('')}
      </div>`).join('')}
    ${s.tip ? `<div class="help-tip">${s.tip}</div>` : ''}`;
}

function initFilterSelects() {
  ['co-status','co-pub','co-adv','int-type','int-company','bulk-status','bulk-pub',
   'k-pub','k-temp','k-sort','ct-pub-filter','active-pub-sel'].forEach(id => enhanceSel(id));
}

// ═══════════════════════════════════════════
//  SIDEBAR COLLAPSE
// ═══════════════════════════════════════════
function initSidebar() {
  if (localStorage.getItem('crm-sidebar') === 'collapsed') {
    document.getElementById('app').classList.add('sidebar-collapsed');
    const btn = document.getElementById('sidebar-toggle-btn');
    if (btn) btn.querySelector('svg').style.transform = 'rotate(180deg)';
  }
}

function toggleSidebar() {
  const app = document.getElementById('app');
  const collapsed = app.classList.toggle('sidebar-collapsed');
  localStorage.setItem('crm-sidebar', collapsed ? 'collapsed' : 'expanded');
  const btn = document.getElementById('sidebar-toggle-btn');
  if (btn) btn.querySelector('svg').style.transform = collapsed ? 'rotate(180deg)' : '';
}

function initTheme() {
  const saved = localStorage.getItem('crm-theme') || 'dark';
  document.documentElement.dataset.theme = saved;
  document.querySelectorAll('[data-t]').forEach(b => b.classList.toggle('active', b.dataset.t === saved));
}

function setTheme(t) {
  const root = document.documentElement;
  root.classList.add('theme-switching');
  root.dataset.theme = t;
  localStorage.setItem('crm-theme', t);
  document.querySelectorAll('[data-t]').forEach(b => b.classList.toggle('active', b.dataset.t === t));
  setTimeout(() => root.classList.remove('theme-switching'), 380);
}

initTheme();
initSidebar();
initFilterSelects();

(async function bootApp() {
  const { data: { session } } = await supa.auth.getSession();
  if (session) {
    currentUser = await loadCurrentProfile(session.user);
    await initApp();
  } else {
    document.getElementById('auth-screen').style.display = 'flex';
  }
  // Remove boot loader com fade
  const loader = document.getElementById('boot-loader');
  if (loader) {
    loader.classList.add('fade-out');
    setTimeout(() => loader.remove(), 280);
  }
})();
document.getElementById('a-pass').addEventListener('keydown', e => { if (e.key === 'Enter') doLogin() });
document.getElementById('a-user').addEventListener('keydown', e => { if (e.key === 'Enter') document.getElementById('a-pass').focus() });

// ═══════════════════════════════════════════
//  NAV
// ═══════════════════════════════════════════
function navTo(pg) {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.nav-item').forEach(i => i.classList.remove('active'));
  document.getElementById('page-' + pg)?.classList.add('active');
  document.querySelector(`[data-page="${pg}"]`)?.classList.add('active');
  if (pg === 'carteira') renderCarteira();
  if (pg === 'dashboard') renderDashboard();
  if (pg === 'kanban') renderKanban();
  if (pg === 'companies') renderCompanies();
  if (pg === 'interactions') renderInteractions();
  if (pg === 'publications') renderPubs();
  if (pg === 'admin') renderAdmin();
  updateNavBadges();
}
function renderAll() { populateFilters(); renderCarteira(); renderDashboard(); renderKanban(); renderCompanies(); renderInteractions(); renderPubs(); renderContratos(); renderComissoes(); if (currentUser?.role === 'admin') renderAdmin(); updateNavBadges(); }

function updateNavBadges() {
  const today = new Date(); today.setHours(0,0,0,0);
  // Follow-ups atrasados (não fechados/negativados)
  const fuAtrasados = companies.filter(c =>
    c.followup_date && !['fechado','negativado'].includes(c.status) &&
    new Date(c.followup_date + 'T00:00:00') < today
  ).length;
  // Negociações paradas há +30 dias (em_negociacao sem interação recente)
  const paradas = companies.filter(c => {
    if (c.status !== 'em_negociacao') return false;
    const ints = interactions.filter(i => i.company_id === c.id);
    if (!ints.length) return true;
    const last = new Date(Math.max(...ints.map(i => new Date(i.created_at || i.date + 'T00:00:00'))));
    return (today - last) / 86400000 > 30;
  }).length;

  const nb = document.getElementById('nb-kanban');
  const totalAlerts = fuAtrasados + paradas;
  if (nb) { nb.textContent = totalAlerts; nb.style.display = totalAlerts > 0 ? 'inline-block' : 'none'; }

  // Badge carteira — só conta da pub ativa
  const nbCw = document.getElementById('nb-carteira');
  if (nbCw) {
    const cwCos = activePubId ? companies.filter(c => (c.publication_ids||[]).includes(activePubId)) : [];
    const cwUrgent = cwCos.filter(c =>
      c.followup_date && !['fechado','negativado'].includes(c.status) &&
      new Date(c.followup_date + 'T00:00:00') < today
    ).length;
    nbCw.textContent = cwUrgent;
    nbCw.style.display = cwUrgent > 0 ? 'inline-block' : 'none';
  }
}

// ═══════════════════════════════════════════
//  DASHBOARD
// ═══════════════════════════════════════════
function renderDashboard() {
  document.getElementById('dash-date').textContent = new Date().toLocaleDateString('pt-BR', { weekday: 'long', day: '2-digit', month: 'long', year: 'numeric' });

  const today = new Date(); today.setHours(0, 0, 0, 0);
  const dashCos = activePubId ? companies.filter(c => (c.publication_ids||[]).includes(activePubId)) : companies;
  const dashCts = activePubId ? contracts.filter(ct => ct.publication_id === activePubId) : contracts;
  const total = dashCos.length;
  const neg   = dashCos.filter(c => c.status === 'em_negociacao').length;
  const closed = dashCos.filter(c => c.status === 'fechado').length;
  const totalVal = dashCts.reduce((s, ct) => s + calcContractValue(ct), 0);

  // ── Row 1: Stats principais ─────────────────────────────
  document.getElementById('stat-grid').innerHTML = `
    <div class="stat-card" data-accent="blue"><div class="stat-icon">⬡</div><div class="stat-label">Total de Empresas</div><div class="stat-value">${total}</div><div class="stat-sub">cadastradas</div></div>
    <div class="stat-card" data-accent="amber"><div class="stat-icon">◐</div><div class="stat-label">Em Negociação</div><div class="stat-value" style="color:var(--amber)">${neg}</div><div class="stat-sub">em andamento</div></div>
    <div class="stat-card" data-accent="green"><div class="stat-icon">◉</div><div class="stat-label">Contratos Fechados</div><div class="stat-value" style="color:var(--green)">${closed}</div><div class="stat-sub">confirmados</div></div>
    <div class="stat-card" data-accent="gold"><div class="stat-icon">💰</div><div class="stat-label">Receita Fechada</div><div class="stat-value" style="color:var(--gold);font-size:20px;font-weight:400">${fmtMoney(totalVal)}</div><div class="stat-sub">contratos assinados</div></div>`;

  // ── Row 2: Stats secundários ────────────────────────────
  const in60 = new Date(today); in60.setDate(today.getDate() + 60);
  const taxaConv   = total > 0 ? ((closed / total) * 100).toFixed(1) : '0';
  const ticketMedio = closed > 0 ? totalVal / closed : 0;
  const fuAtrasados = dashCos.filter(c => c.followup_date && !['fechado','negativado'].includes(c.status) && new Date(c.followup_date + 'T00:00:00') < today).length;
  const renovacoes  = dashCos.filter(c => { if (!c.renewal_date) return false; const d = new Date(c.renewal_date + 'T00:00:00'); return d >= today && d <= in60; }).length;

  document.getElementById('stat-grid-2').innerHTML = `
    <div class="mini-stat" data-accent="teal"><div class="mini-stat-label">Taxa de Conversão</div><div class="mini-stat-value" style="color:var(--teal)">${taxaConv}%</div><div class="mini-stat-sub">prospects → fechados</div></div>
    <div class="mini-stat" data-accent="gold"><div class="mini-stat-label">Ticket Médio</div><div class="mini-stat-value" style="color:var(--gold);font-size:17px;font-weight:400">${fmtMoney(ticketMedio)}</div><div class="mini-stat-sub">por contrato fechado</div></div>
    <div class="mini-stat" style="${fuAtrasados > 0 ? 'border-color:#f8717130' : ''}" data-accent="${fuAtrasados > 0 ? 'red' : ''}"><div class="mini-stat-label">Follow-ups Atrasados</div><div class="mini-stat-value" style="color:${fuAtrasados > 0 ? 'var(--red)' : 'var(--text)'}">${fuAtrasados}</div><div class="mini-stat-sub">${fuAtrasados > 0 ? 'precisam de atenção' : 'tudo em dia ✓'}</div></div>
    <div class="mini-stat" style="${renovacoes > 0 ? 'border-color:#fbbf2430' : ''}" data-accent="${renovacoes > 0 ? 'amber' : ''}"><div class="mini-stat-label">Renovações (60 dias)</div><div class="mini-stat-value" style="color:${renovacoes > 0 ? 'var(--amber)' : 'var(--text)'}">${renovacoes}</div><div class="mini-stat-sub">${renovacoes > 0 ? 'próximas de renovar' : 'nenhuma no período'}</div></div>`;

  // ── Fechamentos por mês (últimos 6) ─────────────────────
  const months = [];
  for (let i = 5; i >= 0; i--) {
    const d = new Date(); d.setDate(1); d.setMonth(d.getMonth() - i);
    months.push({ label: d.toLocaleString('pt-BR', { month: 'short' }), year: d.getFullYear(), month: d.getMonth(), count: 0, value: 0 });
  }
  dashCts.filter(ct => ct.signed_at).forEach(ct => {
    const d = new Date(ct.signed_at + 'T00:00:00');
    const m = months.find(m => m.month === d.getMonth() && m.year === d.getFullYear());
    if (m) { m.count++; m.value += calcContractValue(ct) || 0; }
  });
  const maxVal = Math.max(...months.map(m => m.value), 1);
  document.getElementById('chart-fechamentos').innerHTML = `
    <div style="display:flex;align-items:flex-end;gap:8px;height:100px;padding:0 4px">
      ${months.map((m, i) => {
        const h = Math.max((m.value / maxVal * 100), m.value > 0 ? 6 : 0).toFixed(0);
        const isCurrent = i === months.length - 1;
        return `<div style="flex:1;display:flex;flex-direction:column;align-items:center;gap:3px">
          <div style="font-size:9px;color:var(--text3);min-height:14px">${m.count > 0 ? m.count : ''}</div>
          <div style="width:100%;height:${h}%;background:${isCurrent ? 'var(--gold)' : 'var(--bg5)'};border:1px solid ${isCurrent ? 'var(--gold-border)' : 'var(--border)'};border-radius:4px 4px 0 0;min-height:${m.value > 0 ? 3 : 0}px"></div>
          <div style="font-size:10px;color:var(--text3)">${m.label}</div>
        </div>`;
      }).join('')}
    </div>
    <div style="display:flex;justify-content:space-between;margin-top:10px;padding:0 4px;font-size:11px;color:var(--text2)">
      <span>${months.reduce((s, m) => s + m.count, 0)} contratos em 6 meses</span>
      <span style="color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(months.reduce((s, m) => s + m.value, 0))}</span>
    </div>`;

  // Comparativo mês atual vs anterior
  const cur = months[5], prev = months[4];
  const cmpEl = document.getElementById('chart-compare');
  if (cmpEl) {
    if (prev.count === 0 && cur.count === 0) { cmpEl.textContent = ''; }
    else if (prev.count === 0) { cmpEl.innerHTML = `<span style="color:var(--green)">▲ primeiro mês com venda</span>`; }
    else {
      const diff = cur.count - prev.count;
      const pct = Math.abs(((diff / prev.count) * 100)).toFixed(0);
      cmpEl.innerHTML = diff >= 0
        ? `<span style="color:var(--green)">▲ +${diff} (${pct}%) vs mês anterior</span>`
        : `<span style="color:var(--red)">▼ ${diff} (${pct}%) vs mês anterior</span>`;
    }
  }

  // ── Meta mensal ─────────────────────────────────────────
  const cfg = getConfig();
  const metaVal = parseFloat(cfg.meta_mensal) || 0;
  const mesAtual = cur.value;
  const metaEl = document.getElementById('meta-mensal');
  if (metaVal > 0) {
    const pct = Math.min((mesAtual / metaVal * 100), 100).toFixed(0);
    const color = pct >= 100 ? 'var(--green)' : pct >= 60 ? 'var(--amber)' : 'var(--red)';
    metaEl.innerHTML = `
      <div style="display:flex;justify-content:space-between;font-size:11px;margin-bottom:6px">
        <span style="color:var(--text2)">Realizado este mês</span>
        <span style="color:${color};font-weight:600">${pct}%</span>
      </div>
      <div class="prog-wrap" style="margin-bottom:8px"><div class="prog-bar" style="width:${pct}%;background:${color}"></div></div>
      <div style="display:flex;justify-content:space-between;font-size:11px">
        <span style="color:var(--text2);font-family:'Geist Mono',monospace">${fmtMoney(mesAtual)}</span>
        <span style="color:var(--text3)">meta: ${fmtMoney(metaVal)}</span>
      </div>`;
  } else {
    metaEl.innerHTML = `<div style="font-size:11px;color:var(--text3)">Defina sua meta em <span style="color:var(--gold2);cursor:pointer" onclick="navTo('config')">Configurações →</span></div>`;
  }

  // ── Receita por publicação ───────────────────────────────
  const pubRevMap = {};
  dashCts.forEach(ct => {
    const pid = ct.publication_id;
    if (pid) pubRevMap[pid] = (pubRevMap[pid] || 0) + calcContractValue(ct);
  });
  const pubRevEntries = Object.entries(pubRevMap).sort((a, b) => b[1] - a[1]);
  const maxPubVal = Math.max(...pubRevEntries.map(e => e[1]), 1);
  document.getElementById('receita-pub').innerHTML = pubRevEntries.length
    ? pubRevEntries.map(([pid, val]) => {
        const p = getPub(pid); if (!p) return '';
        const pct = (val / maxPubVal * 100).toFixed(0);
        const soldSlots = contracts.filter(ct => ct.publication_id === pid).length;
        const totalSlots = p.slots_total || 0;
        const slotPct = totalSlots > 0 ? Math.min((soldSlots / totalSlots) * 100, 100).toFixed(0) : null;
        const slotColor = slotPct >= 100 ? 'var(--red)' : slotPct >= 70 ? 'var(--amber)' : 'var(--teal)';
        return `<div style="margin-bottom:12px">
          <div style="display:flex;justify-content:space-between;font-size:11px;margin-bottom:4px">
            <span style="color:var(--text2)">${p.short || p.name}</span>
            <span style="color:var(--green);font-family:'Geist Mono',monospace;font-size:10px">${fmtMoney(val)}</span>
          </div>
          <div class="prog-wrap"><div class="prog-bar" style="width:${pct}%;background:var(--green);opacity:.7"></div></div>
          ${slotPct !== null ? `<div style="display:flex;justify-content:space-between;font-size:9.5px;color:var(--text3);margin-top:4px"><span>Slots: ${soldSlots}/${totalSlots}</span><span style="color:${slotColor};font-weight:500">${slotPct}% ocupado</span></div>` : ''}
        </div>`;
      }).join('')
    : `<div style="color:var(--text3);font-size:11px">Nenhuma receita registrada</div>`;

  // ── Pipeline Aging ───────────────────────────────────────
  const agingList = dashCos
    .filter(c => c.status === 'em_negociacao')
    .map(c => {
      const ints = interactions.filter(i => i.company_id === c.id);
      const lastDate = ints.length
        ? new Date(Math.max(...ints.map(i => new Date(i.created_at || i.date + 'T00:00:00'))))
        : new Date(c.created_at || 0);
      return { ...c, days: Math.floor((new Date() - lastDate) / 86400000) };
    })
    .filter(c => c.days >= 7)
    .sort((a, b) => b.days - a.days)
    .slice(0, 6);

  document.getElementById('pipeline-aging').innerHTML = !agingList.length
    ? `<div style="color:var(--text3);font-size:12px;padding:16px 0;text-align:center">Nenhuma negociação parada ✓</div>`
    : agingList.map(c => {
        const isCritical = c.days >= 30;
        const color = isCritical ? 'var(--red)' : 'var(--amber)';
        const bg = isCritical ? 'var(--red-bg)' : 'var(--amber-bg)';
        const temp = getLeadTemperature(c.id);
        return `<div style="display:flex;align-items:center;gap:10px;padding:9px 0;border-bottom:1px solid var(--border)">
          <div style="width:42px;height:42px;border-radius:10px;background:${bg};display:flex;flex-direction:column;align-items:center;justify-content:center;flex-shrink:0">
            <span style="font-size:14px;font-weight:600;line-height:1;color:${color}">${c.days}</span>
            <span style="font-size:8px;color:${color};text-transform:uppercase">dias</span>
          </div>
          <div style="flex:1;min-width:0">
            <div style="font-size:12.5px;font-weight:500;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${c.fantasy_name || c.company_name}</div>
            <div style="font-size:10px;color:var(--text3);margin-top:2px">sem interação &nbsp;<span class="${temp.cls}">${temp.icon} ${temp.label}</span></div>
          </div>
          <button class="btn btn-xs btn-ghost" onclick="openInteractionModal('${c.id}')">+ Nota</button>
        </div>`;
      }).join('');

  // ── Follow-ups ───────────────────────────────────────────
  const in7 = new Date(today); in7.setDate(today.getDate() + 7);
  const fu = dashCos
    .filter(c => c.followup_date && !['fechado','negativado'].includes(c.status))
    .map(c => ({ ...c, fd: new Date(c.followup_date + 'T00:00:00') }))
    .filter(c => c.fd <= in7)
    .sort((a, b) => a.fd - b.fd);
  document.getElementById('followups').innerHTML = !fu.length
    ? `<div style="color:var(--text3);font-size:12px;padding:20px 0">Nenhum follow-up nos próximos 7 dias</div>`
    : fu.slice(0, 6).map(c => {
        const isT = c.fd.toDateString() === today.toDateString(), isPast = c.fd < today;
        const bg = isPast ? 'var(--red-bg)' : isT ? 'var(--amber-bg)' : 'var(--bg3)';
        const col = isPast ? 'var(--red)' : isT ? 'var(--amber)' : 'var(--text2)';
        return `<div class="fu-item">
          <div class="fu-date-box" style="background:${bg}"><div class="fu-d" style="color:${col}">${c.fd.getDate()}</div><div class="fu-m" style="color:${col}">${c.fd.toLocaleString('pt-BR', { month: 'short' })}</div></div>
          <div style="flex:1;min-width:0">
            <div style="font-size:13px;font-weight:500;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${c.fantasy_name || c.company_name}</div>
            <div style="font-size:11px;color:var(--text3);margin-top:2px">${isPast ? '⚠ Atrasado · ' : isT ? '📌 Hoje · ' : ''}<span class="badge ${STATUS[c.status].cls}" style="padding:1px 7px;font-size:10px"><span class="dot"></span>${STATUS[c.status].label}</span></div>
          </div>
          <button class="btn btn-xs btn-ghost" onclick="openDetail('${c.id}')">Ver</button>
        </div>`;
      }).join('');

  // ── Atividade recente ────────────────────────────────────
  const recent = [...interactions].reverse().slice(0, 8);
  document.getElementById('activity').innerHTML = !recent.length
    ? `<div style="color:var(--text3);font-size:12px;padding:20px 0">Nenhuma interação registrada</div>`
    : recent.map(i => {
        const co = getCompany(i.company_id);
        return `<div class="act-item">
          <div class="hist-icon ${i.type}">${INT_ICON[i.type] || '📝'}</div>
          <div style="flex:1"><div style="font-size:13px"><span style="font-weight:500">${INT_LABEL[i.type] || i.type}</span> <span style="color:var(--gold2);cursor:pointer" onclick="openDetail('${co?.id}')">${co?.fantasy_name || co?.company_name || '?'}</span></div>
          ${i.notes ? `<div class="hist-text">${i.notes.slice(0, 100)}${i.notes.length > 100 ? '…' : ''}</div>` : ''}
          <div class="hist-date">${fmtDate(i.date)}</div></div>
        </div>`;
      }).join('');

  // ── Top Anunciantes ──────────────────────────────────────
  const topList = dashCos
    .map(c => ({ ...c, val: activePubId ? (dashCts.filter(ct => ct.company_id === c.id).reduce((s,ct) => s+calcContractValue(ct),0)) : calcCompanyValue(c.id) }))
    .filter(c => c.val > 0)
    .sort((a, b) => b.val - a.val)
    .slice(0, 5);
  const medals = ['🥇', '🥈', '🥉', '4º', '5º'];
  document.getElementById('top-anunciantes').innerHTML = !topList.length
    ? `<div style="color:var(--text3);font-size:11px">Nenhum anunciante com valor cadastrado</div>`
    : topList.map((c, i) => `
        <div style="display:flex;align-items:center;gap:10px;padding:8px 0;border-bottom:1px solid var(--border);cursor:pointer" onclick="openDetail('${c.id}')">
          <div style="width:24px;text-align:center;font-size:${i < 3 ? 15 : 11}px;flex-shrink:0">${medals[i]}</div>
          <div style="flex:1;min-width:0">
            <div style="font-size:12.5px;font-weight:500;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${c.fantasy_name || c.company_name}</div>
            <div style="font-size:10px;color:var(--text3);margin-top:1px">${[...new Set(contracts.filter(ct => ct.company_id === c.id).map(ct => getPub(ct.publication_id)?.short).filter(Boolean))].join(', ') || '—'}</div>
          </div>
          <div style="color:var(--green);font-family:'Geist Mono',monospace;font-size:11px;flex-shrink:0">${fmtMoney(c.val)}</div>
        </div>`).join('');
}

// ═══════════════════════════════════════════
//  KANBAN — DRAG & DROP
// ═══════════════════════════════════════════
function renderKanban() {
  // ── read filter state ────────────────────────────────────
  const q    = (document.getElementById('k-search')?.value || '').toLowerCase();
  const pub  = document.getElementById('k-pub')?.value || '';
  const temp = document.getElementById('k-temp')?.value || '';
  const sort = document.getElementById('k-sort')?.value || 'recent';

  // ── filter & sort ────────────────────────────────────────
  const sortFn = (a, b) => {
    if (sort === 'name_asc')   return (a.fantasy_name || a.company_name).localeCompare(b.fantasy_name || b.company_name);
    if (sort === 'name_desc')  return (b.fantasy_name || b.company_name).localeCompare(a.fantasy_name || a.company_name);
    if (sort === 'value_desc') return (calcTotalValue(b) || 0) - (calcTotalValue(a) || 0);
    // recent: by created_at desc (default from Supabase order)
    return new Date(b.created_at || 0) - new Date(a.created_at || 0);
  };

  const filtered = companies.filter(c => {
    if (activePubId && !(c.publication_ids||[]).includes(activePubId)) return false;
    if (q && !(c.company_name + ' ' + (c.fantasy_name || '')).toLowerCase().includes(q)) return false;
    if (pub && !contracts.some(ct => ct.company_id === c.id && ct.publication_id === pub)) return false;
    if (temp && getLeadTemperature(c.id).cls.replace('temp-', '') !== temp) return false;
    return true;
  });

  // update total count label
  const kCount = document.getElementById('k-count');
  const isFiltered = q || pub || temp;
  if (kCount) kCount.textContent = isFiltered ? `${filtered.length} de ${companies.length} empresa${companies.length !== 1 ? 's' : ''}` : '';

  const cols = ['prospect', 'em_negociacao', 'fechado', 'negativado'];
  document.getElementById('kanban').innerHTML = cols.map(st => {
    const s = STATUS[st];
    const cards = filtered.filter(c => c.status === st).sort(sortFn);
    const totalVal = cards.reduce((sum, c) => sum + (c.deal_value || 0), 0);
    return `<div class="k-col" data-status="${st}" ondragover="onDragOver(event,this)" ondragleave="onDragLeave(this)" ondrop="onDrop(event,this,'${st}')">
      <div class="k-header">
        <div class="k-dot" style="background:${s.color}"></div>
        <div class="k-title">${s.label}</div>
        <div class="k-count">${cards.length}</div>
        ${totalVal > 0 ? `<div class="k-total">${fmtMoney(totalVal)}</div>` : ''}
      </div>
      <div class="k-cards">
        ${!cards.length ? '<div class="k-empty">Solte aqui</div>' : ''}
        ${cards.map(c => {
      const cos = contacts.filter(ct => ct.company_id === c.id);
      const pubs = [...new Set(contracts.filter(ct => ct.company_id === c.id).map(ct => getPub(ct.publication_id)).filter(Boolean))];
      const totalAd = calcCompanyValue(c.id);
      const kTemp = getLeadTemperature(c.id);
      return `<div class="k-card" draggable="true" data-id="${c.id}" data-temp="${kTemp.cls.replace('temp-','')}"
            ondragstart="onDragStart(event,'${c.id}')"
            ondragend="onDragEnd(event)"
            onclick="openDetail('${c.id}')">
            <div class="k-card-actions">
              <button class="btn btn-xs btn-ghost" onclick="event.stopPropagation();openDetail('${c.id}')" title="Ver detalhes">👁 Ver</button>
              <button class="btn btn-xs btn-ghost" onclick="event.stopPropagation();openInteractionModal('${c.id}')" title="+ Interação">💬 Interação</button>
              <button class="btn btn-xs btn-outline" onclick="event.stopPropagation();openStatusModal('${c.id}')" title="Mudar status">⇄ Status</button>
            </div>
            <div style="display:flex;align-items:flex-start;justify-content:space-between;gap:6px;margin-bottom:7px">
              <div class="k-card-name" style="margin-bottom:0">${c.fantasy_name || c.company_name}</div>
              ${(()=>{const t=getLeadTemperature(c.id);const tip=t.days!=null?`Temperatura: ${t.label} — última interação há ${t.days} dia${t.days===1?'':'s'}`:`Temperatura: ${t.label} — sem interações registradas`;return`<span class="${t.cls}" style="flex-shrink:0;font-size:9.5px;cursor:default" title="${tip}">${t.icon} ${t.label}</span>`})()}
            </div>
            <div class="k-meta">
              ${cos[0] ? `<div class="k-row"><span>👤</span>${cos[0].name}</div>` : ''}
              ${pubs.length ? `<div class="k-row"><span>📖</span>${pubs.map(p => p.short || p.name).join(', ')}</div>` : ''}
              ${c.followup_date ? `<div class="k-row"><span>📅</span>${fmtDate(c.followup_date)}</div>` : ''}
            </div>
            ${totalAd ? `<div class="k-value">${fmtMoney(totalAd)}</div>` : ''}
          </div>`;
    }).join('')}
      </div>
    </div>`;
  }).join('');
}

function onDragStart(_e, id) { dragCompanyId = id; setTimeout(() => { const el = document.querySelector(`[data-id="${id}"]`); if (el) el.classList.add('dragging') }, 0) }
function onDragEnd() { dragCompanyId = null; document.querySelectorAll('.k-card.dragging').forEach(el => el.classList.remove('dragging')); document.querySelectorAll('.k-col.drag-over').forEach(el => el.classList.remove('drag-over')) }
function onDragOver(e, col) { e.preventDefault(); col.classList.add('drag-over') }
function onDragLeave(col) { col.classList.remove('drag-over') }
function onDrop(e, col, newStatus) {
  e.preventDefault(); col.classList.remove('drag-over');
  if (!dragCompanyId) return;
  const c = getCompany(dragCompanyId);
  if (!c || c.status === newStatus) return;
  openStatusModal(dragCompanyId, newStatus);
}

// ═══════════════════════════════════════════
//  QUICK NOTE (KANBAN)
// ═══════════════════════════════════════════
let quickNoteCompanyId = null;

function openQuickNote(companyId) {
  const c = getCompany(companyId); if (!c) return;
  quickNoteCompanyId = companyId;
  document.getElementById('qn-title').textContent = 'Nota — ' + (c.fantasy_name || c.company_name);
  document.getElementById('qn-text').value = '';
  const ov = document.getElementById('qnov');
  ov.style.display = 'flex';
  setTimeout(() => document.getElementById('qn-text').focus(), 50);
}

function closeQuickNote(e) {
  if (e && e.target !== document.getElementById('qnov')) return;
  document.getElementById('qnov').style.display = 'none';
  quickNoteCompanyId = null;
}

function saveQuickNote() {
  const text = document.getElementById('qn-text').value.trim();
  if (!text) { toast('Escreva algo antes de salvar', 'err'); return; }
  const qnRow = {
    id: uid(), company_id: quickNoteCompanyId,
    type: 'nota', notes: text,
    date: new Date().toISOString().split('T')[0],
    created_at: new Date().toISOString(),
    user_id: currentUser.id
  };
  saveInteractions([...interactions, qnRow]);
  dbWrite('interactions', qnRow, false);
  document.getElementById('qnov').style.display = 'none';
  quickNoteCompanyId = null;
  toast('Nota salva!');
  renderKanban(); updateNavBadges();
  if (currentDetailId) renderDetailTab(currentDetailId, 'history');
}

// ═══════════════════════════════════════════
//  STATUS CHANGE MODAL
// ═══════════════════════════════════════════
let pendingStatusCompanyId = null, pendingNewStatus = null;

function openStatusModal(companyId, targetStatus) {
  const c = getCompany(companyId);
  if (!c) return;
  pendingStatusCompanyId = companyId;
  pendingNewStatus = targetStatus || null;
  const today = new Date().toISOString().split('T')[0];
  document.getElementById('st-title').textContent = 'Alterar Status — ' + (c.fantasy_name || c.company_name);
  document.getElementById('st-body').innerHTML = `
    <div style="font-size:11px;color:var(--text3);margin-bottom:10px;text-transform:uppercase;letter-spacing:0.5px">Novo status</div>
    <div class="st-options" id="st-opts">
      ${Object.entries(STATUS).map(([k, v]) => `
        <div class="st-opt ${(pendingNewStatus || c.status) === k ? 'active' : ''}" onclick="selectStatusOpt('${k}')" data-st="${k}">
          <div class="st-opt-dot" style="background:${v.color}"></div>
          <div class="st-opt-label">${v.label}</div>
        </div>`).join('')}
    </div>
    <div class="section-divider" style="margin-top:14px">Registro da alteração</div>
    <div class="form-row" style="margin-bottom:12px">
      <div class="ff span2"><label>Motivo / Observação</label><textarea id="st-notes" rows="3" placeholder="Ex: Cliente solicitou proposta, reunião agendada para…"></textarea></div>
      <div class="ff"><label>Data da mudança</label><input id="st-date" type="date" value="${today}"></div>
    </div>`;
  document.getElementById('st-foot').innerHTML = `
    <button class="btn btn-ghost" onclick="closeStatusModal()">Cancelar</button>
    <button class="btn btn-gold" onclick="confirmStatusChange()">✓ Confirmar alteração</button>`;
  document.getElementById('stov').style.display = 'flex';
}

function selectStatusOpt(k) {
  pendingNewStatus = k;
  document.querySelectorAll('.st-opt').forEach(el => { el.classList.toggle('active', el.dataset.st === k) });
}

function confirmStatusChange() {
  if (!pendingStatusCompanyId || !pendingNewStatus) return;
  const c = getCompany(pendingStatusCompanyId);
  if (!c) return;
  const oldStatus = c.status;
  const notes = document.getElementById('st-notes').value.trim();
  const date = document.getElementById('st-date').value || new Date().toISOString().split('T')[0];
  // Update company status directly in-memory then persist
  c.status = pendingNewStatus;
  saveCompanies(companies);
  dbWrite('companies', c, true);
  // Log interaction
  const int = {
    id: uid(), company_id: pendingStatusCompanyId, type: 'status_change', date,
    notes: `${STATUS[oldStatus]?.label} → ${STATUS[pendingNewStatus]?.label}${notes ? '\n' + notes : ''}`,
    user_id: currentUser.id, created_at: new Date().toISOString()
  };
  saveInteractions([...interactions, int]);
  dbWrite('interactions', int, false);
  toast('Status atualizado!');
  closeStatusModal();
  renderAll();
  if (currentDetailId === pendingStatusCompanyId) {
    const updated = getCompany(currentDetailId);
    if (updated) {
      document.getElementById('d-sub').innerHTML = `<span class="badge ${STATUS[updated.status]?.cls}"><span class="dot"></span>${STATUS[updated.status]?.label}</span>`;
      renderDetailTab(currentDetailId, 'history');
    }
  }
  pendingStatusCompanyId = null; pendingNewStatus = null;
}

function closeStatusModal() { document.getElementById('stov').style.display = 'none'; pendingStatusCompanyId = null; pendingNewStatus = null }

// ═══════════════════════════════════════════
//  AD FORMAT HELPERS
// ═══════════════════════════════════════════
// ═══════════════════════════════════════════
//  TEMPERATURA DO LEAD
// ═══════════════════════════════════════════
function getLeadTemperature(companyId) {
  const ints = interactions.filter(i => i.company_id === companyId);
  if (!ints.length) return { label: 'Frio', icon: '🔵', cls: 'temp-cold' };
  const lastDate = new Date(Math.max(...ints.map(i => new Date(i.created_at || i.date + 'T00:00:00'))));
  const days = Math.floor((new Date() - lastDate) / 86400000);
  if (days <= 7)  return { label: 'Quente', icon: '🟢', cls: 'temp-hot',  days };
  if (days <= 30) return { label: 'Morno',  icon: '🟡', cls: 'temp-warm', days };
  return              { label: 'Frio',   icon: '🔵', cls: 'temp-cold', days };
}

// Delegated to per-contract values (kept for backwards compat in dashboard/kanban callers)
function calcTotalValue(c) { return c ? calcCompanyValue(c.id) : 0 }

// helper: returns { label, cls } for the overall advertiser profile of a company (derived from contracts)
function getAdvertiserSummary(c) {
  const hasContracts = contracts.some(ct => ct.company_id === c.id);
  if (!hasContracts) return null;
  if (c.status === 'fechado') return { label: 'Anunciante Ativo', cls: 'badge-ativo' };
  return { label: 'Ex-Anunciante', cls: 'badge-ex' };
}
function renderCompanies() {
  const q = (document.getElementById('co-search')?.value || '').toLowerCase();
  const sf = document.getElementById('co-status')?.value || '';
  const pf = document.getElementById('co-pub')?.value || '';
  const af = document.getElementById('co-adv')?.value || '';
  let data = companies.filter(c => {
    if (activePubId && !(c.publication_ids||[]).includes(activePubId)) return false;
    const txt = (c.company_name + ' ' + (c.fantasy_name || '') + ' ' + (c.cnpj || '') + ' ' + (c.city || '')).toLowerCase();
    const matchQ = !q || txt.includes(q);
    const matchS = !sf || c.status === sf;
    const matchP = !pf || contracts.some(ct => ct.company_id === c.id && ct.publication_id === pf);
    let matchA = true;
    if (af) {
      const adv = getAdvertiserSummary(c);
      if (af === 'ativo') matchA = adv && adv.label.includes('Ativo');
      else if (af === 'ex') matchA = adv && adv.label.includes('Ex');
      else if (af === 'none') matchA = !adv;
    }
    return matchQ && matchS && matchP && matchA;
  });
  document.getElementById('co-count').textContent = data.length + ' empresa' + (data.length !== 1 ? 's' : '');
  const wrap = document.getElementById('co-table');
  if (!data.length) { wrap.innerHTML = '<div class="empty"><div class="empty-ico">⬡</div><div class="empty-txt">Nenhuma empresa encontrada</div></div>'; return }
  wrap.innerHTML = `<table><thead><tr><th>Empresa</th><th>Status</th><th>Temp.</th><th>Anunciante</th><th>Follow-up</th><th>Valor</th><th></th></tr></thead><tbody>${data.map(c => {
    const val = calcTotalValue(c);
    const adv = getAdvertiserSummary(c);
    const temp = getLeadTemperature(c.id);
    return `<tr class="tr-click" onclick="openDetail('${c.id}')">
      <td><div class="td-name">${c.fantasy_name || c.company_name}</div><div class="td-sub">${c.cnpj || c.city || ''}</div></td>
      <td><span class="badge ${STATUS[c.status]?.cls}"><span class="dot"></span>${STATUS[c.status]?.label}</span></td>
      <td><span class="${temp.cls}">${temp.icon} ${temp.label}</span></td>
      <td>${adv ? `<span class="${adv.cls}">${adv.label}</span>` : '<span style="color:var(--text3);font-size:11px">—</span>'}</td>
      <td style="font-size:12px">${fmtDate(c.followup_date)}</td>
      <td style="font-size:12px;color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(val)}</td>
      <td><div class="td-actions" onclick="event.stopPropagation()">
        <button class="btn btn-xs btn-ghost" onclick="openCompanyModal('${c.id}')">✎</button>
        <button class="btn btn-xs btn-danger" onclick="delCompany('${c.id}')">✕</button>
      </div></td></tr>`;
  }).join('')}</tbody></table>`;
}

// ═══════════════════════════════════════════
//  COMPANY MODAL
// ═══════════════════════════════════════════
function openCompanyModal(id) {
  const c = id ? getCompany(id) : null;
  document.getElementById('m-title').textContent = c ? 'Editar Empresa' : 'Nova Empresa';
  document.getElementById('modal').className = 'modal modal-lg';
  document.getElementById('m-body').innerHTML = `
    <div class="form-row">
      <div class="ff"><label>Razão Social *</label><input id="f-cn" value="${c?.company_name || ''}" placeholder="Nome jurídico"></div>
      <div class="ff"><label>Nome Fantasia</label><input id="f-fn" value="${c?.fantasy_name || ''}" placeholder="Nome comercial"></div>
      <div class="ff"><label>CNPJ <button type="button" class="btn-cnpj-lookup" onclick="lookupCNPJ()" title="Buscar dados pela Receita Federal">🔍 Buscar dados</button></label><input id="f-cnpj" value="${c?.cnpj || ''}" placeholder="00.000.000/0000-00" onkeydown="if(event.key==='Enter'){event.preventDefault();lookupCNPJ()}"></div>
      <div class="ff"><label>Insc. Estadual</label><input id="f-ie" value="${c?.state_reg || ''}" placeholder=""></div>
      <div class="ff"><label>CEP <button type="button" class="btn-cep-lookup" onclick="lookupCEP()" title="Buscar endereço pelo CEP">🔍</button></label><input id="f-cep" value="${c?.cep || ''}" placeholder="00000-000" onkeydown="if(event.key==='Enter'){event.preventDefault();lookupCEP()}"></div>
      <div class="ff span2"><label>Endereço</label><input id="f-addr" value="${c?.address || ''}" placeholder="Rua e número"></div>
      <div class="ff"><label>Bairro</label><input id="f-bairro" value="${c?.bairro || ''}" placeholder="Bairro"></div>
      <div class="ff"><label>Cidade</label><input id="f-city" value="${c?.city || ''}" placeholder=""></div>
      <div class="ff"><label>Estado</label><input id="f-state" value="${c?.state || ''}" placeholder="PR"></div>
      <div class="ff"><label>Segmento <span id="f-seg-hint" style="font-size:10px;color:var(--text3)"></span></label><input id="f-seg" value="${c?.segment || ''}" placeholder="Ex: Construção Civil"></div>
      <div class="ff"><label>Website</label><input id="f-web" value="${c?.website || ''}" placeholder="https://"></div>
    </div>
    <div class="section-divider">Publicações</div>
    <div class="form-row">
      <div class="ff span6">
        <div style="display:flex;flex-wrap:wrap;gap:10px 24px">
          ${publications.map(p => `
            <label class="chk-label">
              <input type="checkbox" class="f-pub-chk" value="${p.id}" ${(c?.publication_ids||[]).includes(p.id) ? 'checked' : ''}>
              ${p.name}
            </label>`).join('')}
        </div>
        <div style="font-size:11px;color:var(--text3);margin-top:8px">Selecione as publicações da carteira desta empresa</div>
      </div>
    </div>
    <div class="section-divider">Negociação</div>
    <div class="form-row">
      <div class="ff"><label>Status *</label><select id="f-st">${Object.entries(STATUS).map(([k, v]) => `<option value="${k}"${c?.status === k ? ' selected' : ''}>${v.label}</option>`).join('')}</select></div>
      <div class="ff"><label>Data de Follow-up</label><input id="f-fu" type="date" value="${c?.followup_date || ''}"></div>
      <div class="ff"><label>Renovação</label><input id="f-rn" type="date" value="${c?.renewal_date || ''}"></div>
    </div>
    <div class="section-divider">Observações</div>
    <div class="ff"><textarea id="f-notes" placeholder="Informações adicionais…">${c?.notes || ''}</textarea></div>`;
  setTimeout(() => {
    applyMask('f-cnpj', maskCNPJ);
    applyMask('f-cep',  maskCEP);
  }, 50);
  document.getElementById('m-foot').innerHTML = `
    <button class="btn btn-ghost" onclick="closeModal()">Cancelar</button>
    <button class="btn btn-gold" onclick="saveCompany('${id || ''}')">💾 Salvar empresa</button>`;
  document.getElementById('ov').style.display = 'flex';
  setTimeout(() => enhanceSel('f-st'), 0);
}

// ═══════════════════════════════════════════
//  MÁSCARAS & VALIDAÇÃO
// ═══════════════════════════════════════════
function maskCNPJ(v) {
  return v.replace(/\D/g,'').slice(0,14)
    .replace(/^(\d{2})(\d)/,'$1.$2')
    .replace(/^(\d{2})\.(\d{3})(\d)/,'$1.$2.$3')
    .replace(/\.(\d{3})(\d)/,'.$1/$2')
    .replace(/(\d{4})(\d)/,'$1-$2');
}
function maskPhone(v) {
  const d = v.replace(/\D/g,'').slice(0,11);
  if (d.length <= 10) return d.replace(/^(\d{2})(\d{4})(\d{0,4})$/,'($1) $2-$3').replace(/-$/,'');
  return d.replace(/^(\d{2})(\d{5})(\d{0,4})$/,'($1) $2-$3').replace(/-$/,'');
}
function maskCEP(v) {
  return v.replace(/\D/g,'').slice(0,8).replace(/^(\d{5})(\d)/,'$1-$2');
}
function maskMoney(v) {
  const digits = v.replace(/\D/g,'');
  if (!digits) return '';
  return (parseInt(digits, 10) / 100).toLocaleString('pt-BR', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}
function fmtMoneyInput(v) {
  if (!v && v !== 0) return '';
  return parseFloat(v).toLocaleString('pt-BR', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}
function parseMoney(v) {
  if (!v) return null;
  const n = parseFloat(String(v).replace(/\./g,'').replace(',','.'));
  return isNaN(n) ? null : n;
}
function validateCNPJ(cnpj) {
  const c = cnpj.replace(/\D/g,'');
  if (c.length !== 14 || /^(\d)\1+$/.test(c)) return false;
  const calc = (digits, weights) => {
    const r = digits.reduce((s,n,i) => s + n * weights[i], 0) % 11;
    return r < 2 ? 0 : 11 - r;
  };
  const n = c.split('').map(Number);
  return n[12] === calc(n.slice(0,12),[5,4,3,2,9,8,7,6,5,4,3,2])
      && n[13] === calc(n.slice(0,13),[6,5,4,3,2,9,8,7,6,5,4,3,2]);
}
function applyMask(id, maskFn) {
  const el = document.getElementById(id);
  if (!el) return;
  if (el.value) el.value = maskFn(el.value);
  el.addEventListener('input', function() {
    const start = this.selectionStart, prev = this.value;
    this.value = maskFn(this.value);
    const diff = this.value.length - prev.length;
    this.setSelectionRange(start + diff, start + diff);
  });
}

async function lookupCEP() {
  const raw = document.getElementById('f-cep')?.value || '';
  const cep = raw.replace(/\D/g,'');
  if (cep.length !== 8) { toast('Digite um CEP válido (8 dígitos).', 'err'); return; }
  const btn = document.querySelector('.btn-cep-lookup');
  if (btn) { btn.disabled = true; btn.textContent = '⏳'; }
  try {
    const res = await fetch(`https://viacep.com.br/ws/${cep}/json/`);
    const d = await res.json();
    if (d.erro) throw new Error('CEP não encontrado.');
    const set = (id, val) => { const el = document.getElementById(id); if (el && val) el.value = val; };
    set('f-addr',   d.logradouro);
    set('f-bairro', d.bairro);
    set('f-city',   d.localidade);
    set('f-state',  d.uf);
    toast('Endereço preenchido pelo CEP!');
  } catch(e) {
    toast(e.message || 'Erro ao buscar CEP.', 'err');
  } finally {
    if (btn) { btn.disabled = false; btn.textContent = '🔍'; }
  }
}

async function lookupCNPJ() {
  const raw = document.getElementById('f-cnpj')?.value || '';
  const cnpj = raw.replace(/\D/g, '');
  if (cnpj.length !== 14) { toast('Digite um CNPJ válido (14 dígitos) antes de buscar.', 'err'); return; }

  const btn = document.querySelector('.btn-cnpj-lookup');
  if (btn) { btn.disabled = true; btn.textContent = '⏳ Buscando…'; }

  try {
    const res = await fetch(`https://brasilapi.com.br/api/cnpj/v1/${cnpj}`);
    if (!res.ok) throw new Error(res.status === 404 ? 'CNPJ não encontrado na Receita Federal.' : 'Erro na consulta.');
    const d = await res.json();

    // Preenche campos do formulário
    const set = (id, val) => { const el = document.getElementById(id); if (el && val) el.value = val; };
    set('f-cn',     d.razao_social);
    set('f-fn',     d.nome_fantasia);
    set('f-cnpj',   d.cnpj);
    // Endereço
    const addr = [d.logradouro, d.numero, d.complemento].filter(Boolean).join(', ');
    set('f-addr',   addr);
    set('f-bairro', d.bairro);
    set('f-city',   d.municipio);
    set('f-state',  d.uf);
    // Segmento: usa descrição do CNAE principal
    if (d.cnae_fiscal_descricao) {
      set('f-seg', d.cnae_fiscal_descricao);
      const hint = document.getElementById('f-seg-hint');
      if (hint) hint.textContent = `(CNAE ${d.cnae_fiscal})`;
    }
    toast('Dados preenchidos pela Receita Federal!');
  } catch (e) {
    toast(e.message || 'Não foi possível consultar o CNPJ.', 'err');
  } finally {
    if (btn) { btn.disabled = false; btn.textContent = '🔍 Buscar dados'; }
  }
}

function saveCompany(id) {
  const cnpjRaw = document.getElementById('f-cnpj').value.trim();
  const data = {
    company_name: document.getElementById('f-cn').value.trim(),
    fantasy_name: document.getElementById('f-fn').value.trim() || null,
    cnpj: cnpjRaw || null,
    state_reg: document.getElementById('f-ie').value.trim() || null,
    cep: document.getElementById('f-cep').value.trim() || null,
    address: document.getElementById('f-addr').value.trim() || null,
    bairro: document.getElementById('f-bairro').value.trim() || null,
    city: document.getElementById('f-city').value.trim() || null,
    state: document.getElementById('f-state').value.trim() || null,
    segment: document.getElementById('f-seg').value.trim() || null,
    website: document.getElementById('f-web').value.trim() || null,
    status: document.getElementById('f-st').value,
    followup_date: document.getElementById('f-fu').value || null,
    renewal_date: document.getElementById('f-rn').value || null,
    notes: document.getElementById('f-notes').value.trim() || null,
    publication_ids: [...document.querySelectorAll('.f-pub-chk:checked')].map(el => el.value),
    created_by: currentUser.id,
  };
  if (!data.company_name) { toast('Razão social é obrigatória!', 'err'); return }
  if (cnpjRaw && !validateCNPJ(cnpjRaw)) { toast('CNPJ inválido — verifique os dígitos.', 'err'); return }
  if (id) {
    const c = getCompany(id);
    if (c) { Object.assign(c, data); dbWrite('companies', c, true); }
    closeModal(); renderAll();
    toast('Empresa atualizada!');
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), ...data };
    companies.push(row);
    dbWrite('companies', row, false);
    saveCompanies(companies); closeModal(); renderAll();
    toast('Empresa cadastrada!');
    const newId = row.id;
    setTimeout(() => confirmDialog(
      `Deseja cadastrar um contrato para "${data.fantasy_name || data.company_name}" agora?`,
      () => openContractModal(null, newId),
      { title: 'Criar contrato?', confirmLabel: 'Sim, criar contrato', danger: false }
    ), 200);
    return;
  }
  saveCompanies(companies);
}

function delCompany(id) {
  const c = getCompany(id);
  confirmDialog(
    `Excluir "${c?.fantasy_name || c?.company_name}"? Contatos, interações e contratos também serão removidos.`,
    () => {
      saveCompanies(companies.filter(c => c.id !== id));
      saveContacts(contacts.filter(c => c.company_id !== id));
      saveInteractions(interactions.filter(i => i.company_id !== id));
      saveContracts(contracts.filter(ct => ct.company_id !== id));
      dbDel('companies', id);
      toast('Empresa excluída!'); renderAll();
    }
  );
}

// ═══════════════════════════════════════════
//  DETAIL VIEW
// ═══════════════════════════════════════════
function openDetail(id) {
  if (!id) return;
  currentDetailId = id;
  const c = getCompany(id); if (!c) return;
  document.getElementById('d-title').textContent = c.fantasy_name || c.company_name;
  document.getElementById('d-sub').innerHTML = `<span class="badge ${STATUS[c.status]?.cls}"><span class="dot"></span>${STATUS[c.status]?.label}</span>${c.segment ? `<span style="font-size:11px;color:var(--text3);margin-left:8px">${c.segment}</span>` : ''}`;
  renderDetailTab(id, 'info');
  document.getElementById('dov').style.display = 'flex';
}

function renderDetailTab(id, tab) {
  const c = getCompany(id); if (!c) return;
  const cos = contacts.filter(ct => ct.company_id === id);
  const ints = [...interactions].filter(i => i.company_id === id).reverse();
  const ctrs = contracts.filter(ct => ct.company_id === id);
  document.getElementById('d-body').innerHTML = `
    <div class="dtabs">
      <div class="dtab ${tab === 'info' ? 'active' : ''}" onclick="renderDetailTab('${id}','info')">📋 Dados</div>
      <div class="dtab ${tab === 'contacts' ? 'active' : ''}" onclick="renderDetailTab('${id}','contacts')">👥 Contatos <span style="color:var(--text3)">${cos.length}</span></div>
      <div class="dtab ${tab === 'history' ? 'active' : ''}" onclick="renderDetailTab('${id}','history')">📜 Histórico <span style="color:var(--text3)">${ints.length}</span></div>
      <div class="dtab ${tab === 'contratos' ? 'active' : ''}" onclick="renderDetailTab('${id}','contratos')">📋 Contratos <span style="color:var(--text3)">${ctrs.length}</span></div>
    </div>
    <div class="dcontent">${tab === 'info' ? dInfo(c) : tab === 'contacts' ? dContacts(id, cos) : tab === 'history' ? dHistory(id, ints) : dContratos(id)}</div>`;
}

function dInfo(c) {
  const totalVal = calcCompanyValue(c.id);
  const cos = contracts.filter(ct => ct.company_id === c.id);
  return `<div class="info-grid">
    <div><div class="info-label">Razão Social</div><div class="info-value">${c.company_name || '—'}</div></div>
    <div><div class="info-label">Nome Fantasia</div><div class="info-value">${c.fantasy_name || '—'}</div></div>
    <div><div class="info-label">CNPJ</div><div class="info-value" style="font-family:'Geist Mono',monospace;font-size:12px">${c.cnpj || '—'}</div></div>
    <div><div class="info-label">Insc. Estadual</div><div class="info-value">${c.state_reg || '—'}</div></div>
    <div><div class="info-label">CEP</div><div class="info-value">${c.cep || '—'}</div></div>
    <div><div class="info-label">Endereço</div><div class="info-value">${[c.address, c.bairro].filter(Boolean).join(', ') || '—'}</div></div>
    <div><div class="info-label">Cidade / UF</div><div class="info-value">${[c.city, c.state].filter(Boolean).join(' / ') || '—'}</div></div>
    <div><div class="info-label">Segmento</div><div class="info-value">${c.segment || '—'}</div></div>
    <div><div class="info-label">Website</div><div class="info-value">${c.website ? `<a href="${c.website}" target="_blank" style="color:var(--gold2)">${c.website}</a>` : '—'}</div></div>
  </div>
  <div style="margin:18px 0 12px;font-size:10px;color:var(--text3);letter-spacing:0.8px;text-transform:uppercase;border-bottom:1px solid var(--border);padding-bottom:8px">Negociação</div>
  <div class="info-grid">
    <div><div class="info-label">Follow-up</div><div class="info-value">${fmtDate(c.followup_date)}</div></div>
    <div><div class="info-label">Renovação</div><div class="info-value">${fmtDate(c.renewal_date)}</div></div>
    <div><div class="info-label">Contratos</div><div class="info-value">${cos.length} contrato${cos.length !== 1 ? 's' : ''}</div></div>
    <div><div class="info-label">Valor Total</div><div class="info-value" style="color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(totalVal)}</div></div>
  </div>
  ${c.notes ? `<div style="margin-top:16px;padding:14px;background:var(--bg3);border-radius:var(--r);border:1px solid var(--border);font-size:12.5px;color:var(--text2);line-height:1.6">${c.notes}</div>` : ''}
  <div style="margin-top:18px;display:flex;gap:8px">
    <button class="btn btn-sm btn-ghost" onclick="gerarPropostaEmail('${c.id}')">✉ Proposta por E-mail</button>
    <button class="btn btn-sm btn-gold" onclick="renderDetailTab('${c.id}','contratos')">📋 Ver Contratos</button>
  </div>`;
}

function dContacts(id, cos) {
  return `<div style="display:flex;justify-content:flex-end;margin-bottom:12px"><button class="btn btn-sm btn-gold" onclick="openContactModalOnTop(null,'${id}')">+ Contato</button></div>
  ${!cos.length ? '<div class="empty"><div class="empty-ico">👥</div><div class="empty-txt">Nenhum contato cadastrado</div></div>' :
      cos.map(ct => {
        const waNum = (ct.whatsapp || ct.phone || '').replace(/\D/g,'');
        const waLink = waNum ? `<a href="https://wa.me/55${waNum}" target="_blank" class="btn btn-xs btn-ghost" style="text-decoration:none">💬 WhatsApp</a>` : '';
        return `<div class="contact-card">
          <div style="display:flex;align-items:flex-start;justify-content:space-between">
            <div>
              <div style="display:flex;align-items:center;gap:7px">
                <div class="contact-name">${ct.name}</div>
                ${ct.contact_type ? `<span class="ct-type-badge ct-type-${ct.contact_type}">${ct.contact_type === 'autorizante' ? 'Autorizante' : ct.contact_type === 'executivo' ? 'Principal Executivo' : 'Influenciador'}</span>` : ''}
              </div>
              <div class="contact-role">${ct.role || ''}</div>
            </div>
            <div style="display:flex;gap:5px">
              ${waLink}
              <button class="btn btn-xs btn-ghost" onclick="openContactModalOnTop('${ct.id}','${id}')">✎</button>
              <button class="btn btn-xs btn-danger" onclick="delContact('${ct.id}','${id}')">✕</button>
            </div>
          </div>
          ${ct.department ? `<div class="contact-row">🏢 ${ct.department}</div>` : ''}
          ${ct.phone ? `<div class="contact-row">📞 ${ct.phone}</div>` : ''}
          ${ct.whatsapp ? `<div class="contact-row">💬 ${ct.whatsapp}</div>` : ''}
          ${ct.email ? `<div class="contact-row">📧 ${ct.email}</div>` : ''}
        </div>`;
      }).join('')}`;
}

function dHistory(id, ints) {
  return `<div style="display:flex;justify-content:flex-end;margin-bottom:12px"><button class="btn btn-sm btn-gold" onclick="openInteractionModalOnTop('${id}')">+ Interação</button></div>
  ${!ints.length ? '<div class="empty"><div class="empty-ico">📜</div><div class="empty-txt">Nenhuma interação registrada</div></div>' :
      ints.map(i => `<div class="hist-item"><div class="hist-icon ${i.type}">${INT_ICON[i.type] || '📝'}</div><div style="flex:1"><div style="font-weight:500;font-size:13px">${INT_LABEL[i.type] || i.type}</div>${i.notes ? `<div class="hist-text" style="white-space:pre-line">${i.notes}</div>` : ''}<div class="hist-date">${fmtDate(i.date)}</div></div><button class="btn btn-xs btn-danger" onclick="delInteraction('${i.id}')">✕</button></div>`).join('')}`;
}

function dContratos(companyId) {
  const cos = contracts.filter(ct => ct.company_id === companyId);
  return `
    <div style="display:flex;justify-content:flex-end;margin-bottom:12px">
      <button class="btn btn-sm btn-gold" onclick="openContractModal(null,'${companyId}')">+ Novo Contrato</button>
    </div>
    ${!cos.length ? '<div class="empty"><div class="empty-ico">📋</div><div class="empty-txt">Nenhum contrato cadastrado</div></div>' :
      cos.map(ct => {
        const pub = getPub(ct.publication_id);
        const val = calcContractValue(ct);
        const fmtLabel = ct.ad_format ? (AD_FORMATS.find(f => f.key === ct.ad_format)?.label || ct.ad_format) : null;
        const edCount = ct.editions?.length;
        return `<div class="pub-hist-card" style="cursor:default">
          <div class="pub-hist-header">
            <div class="pub-hist-name">${pub?.type === 'anuario' ? '📚' : '📰'} ${pub?.name || 'Publicação removida'}</div>
            <span style="font-size:12px;color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(val)}</span>
          </div>
          ${fmtLabel ? `<div style="font-size:11px;color:var(--text2);margin-top:4px">📐 ${fmtLabel}</div>` : ''}
          ${edCount ? `<div style="font-size:11px;color:var(--text2);margin-top:4px">📅 ${edCount} edição${edCount !== 1 ? 'ões' : ''}</div>` : ''}
          ${ct.signed_at ? `<div style="font-size:11px;color:var(--text3);margin-top:2px">Assinado: ${fmtDate(ct.signed_at)}</div>` : ''}
          <div style="display:flex;gap:6px;margin-top:8px">
            <button class="btn btn-xs btn-gold" onclick="gerarContrato('${ct.id}','pdf')">📄 PDF</button>
            <button class="btn btn-xs btn-ghost" onclick="openContractModal('${ct.id}','${companyId}')">✎ Editar</button>
            <button class="btn btn-xs btn-danger" onclick="delContract('${ct.id}','${companyId}')">✕</button>
          </div>
        </div>`;
      }).join('')}`;
}

// ═══════════════════════════════════════════
//  CONTRACT MODAL
// ═══════════════════════════════════════════
let _contractBeingEdited = null;

function openContractModal(id, companyId) {
  _contractBeingEdited = id ? getContract(id) : null;
  const ct = _contractBeingEdited;
  const resolvedCompanyId = companyId || ct?.company_id || '';
  document.getElementById('m-title').textContent = ct ? 'Editar Contrato' : 'Novo Contrato';
  document.getElementById('modal').className = 'modal modal-lg';

  const pubOptions = publications.map(p =>
    `<option value="${p.id}" ${ct?.publication_id === p.id ? 'selected' : ''}>${p.type === 'anuario' ? '📚' : '📰'} ${p.name}</option>`
  ).join('');

  const sortedCompanies = [...companies].sort((a, b) => (a.fantasy_name || a.company_name).localeCompare(b.fantasy_name || b.company_name));
  const companyOptions = sortedCompanies.map(c =>
    `<option value="${c.id}" ${c.id === resolvedCompanyId ? 'selected' : ''}>${c.fantasy_name || c.company_name}</option>`
  ).join('');

  // Show company selector only when not opened from a company detail page
  const companyRow = !companyId ? `
    <div class="form-row">
      <div class="ff span2">
        <label>Empresa *</label>
        <select id="ct-company">
          <option value="">Selecione a empresa…</option>${companyOptions}
        </select>
      </div>
    </div>` : `<input type="hidden" id="ct-company" value="${resolvedCompanyId}">`;

  document.getElementById('m-body').innerHTML = `
    ${companyRow}
    <div class="form-row">
      <div class="ff span2">
        <label>Publicação *</label>
        <select id="ct-pub" onchange="updateContractForm()">
          <option value="">Selecione a publicação…</option>${pubOptions}
        </select>
      </div>
    </div>
    <div id="ct-form-body"></div>
    <div style="margin-top:16px">
      <div class="section-divider">Especificações & Observações <span style="font-weight:400;text-transform:none;letter-spacing:0;font-size:10px;color:var(--text3)">(aparece no documento)</span></div>
      <div id="ct-spec-builder" class="spec-builder"></div>
      <div class="spec-builder-btns">
        <button type="button" class="btn btn-sm btn-ghost" onclick="addSpecBlock('bullets')" style="font-size:11.5px">+ Adicionar Tópicos</button>
        <button type="button" class="btn btn-sm btn-ghost" onclick="addSpecBlock('text')" style="font-size:11.5px">+ Adicionar Observação</button>
      </div>
    </div>
    <div style="margin-top:12px">
      <div class="section-divider">Observações <span style="font-weight:400;text-transform:none;letter-spacing:0;font-size:10px;color:var(--text3)">(aparece abaixo das tabelas)</span></div>
      <div class="rich-toolbar">
        <button type="button" class="rich-btn" onmousedown="event.preventDefault();document.execCommand('bold')" title="Negrito"><b>N</b></button>
        <button type="button" class="rich-btn" onmousedown="event.preventDefault();document.execCommand('italic')" title="Itálico"><i>I</i></button>
        <button type="button" class="rich-btn" onmousedown="event.preventDefault();document.execCommand('insertUnorderedList')" title="Lista">• Lista</button>
      </div>
      <div id="ct-notes" class="rich-editor" contenteditable="true">${ct?.notes || ''}</div>
    </div>`;

  document.getElementById('m-foot').innerHTML = `
    <button class="btn btn-ghost" onclick="closeModal()">Cancelar</button>
    <button class="btn btn-gold" onclick="saveContract('${id || ''}','${companyId || ''}')">💾 Salvar Contrato</button>`;

  document.getElementById('ov').style.display = 'flex';
  if (!companyId) enhanceSel('ct-company');
  enhanceSel('ct-pub');
  renderSpecBuilder(ct?.spec_text || null);

  setTimeout(() => {
    const targetPubId = ct?.publication_id || activePubId;
    if (targetPubId) {
      const idx = publications.findIndex(p => p.id === targetPubId);
      if (idx >= 0) cselPick('ct-pub', idx + 1);
    }
  }, 80);
}

function updateContractForm() {
  const pubId = document.getElementById('ct-pub')?.value;
  const body = document.getElementById('ct-form-body');
  if (!body) return;
  if (!pubId) { body.innerHTML = ''; return; }
  const pub = getPub(pubId);
  const ct = _contractBeingEdited?.publication_id === pubId ? _contractBeingEdited : null;
  body.innerHTML = pub?.type === 'revista' ? buildRevistaContractForm(ct) : buildAnuarioContractForm(ct);
}

function commissionFormHtml(ct) {
  return `
    <div class="section-divider">Comissão</div>
    <div class="form-row">
      <div class="ff"><label>% Comissão</label><input id="ct-comm-pct" type="number" step="0.1" min="0" max="100" value="${ct?.commission_pct || ''}" placeholder="Ex: 5.0" oninput="calcCommission()"></div>
      <div class="ff"><label>Valor Comissão (R$)</label><input id="ct-comm-val" type="text" inputmode="decimal" value="${fmtMoneyInput(ct?.commission_value)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></div>
    </div>`;
}

function calcCommission() {
  const pct = parseFloat(document.getElementById('ct-comm-pct')?.value) || 0;
  const net = parseMoney(document.getElementById('ct-liquido')?.value) || 0;
  if (pct > 0 && net > 0) {
    const el = document.getElementById('ct-comm-val');
    if (el) el.value = fmtMoneyInput(net * pct / 100);
  }
}

function buildAnuarioContractForm(ct) {
  return `
    <div class="section-divider">Espaço / Formato</div>
    <div class="form-row">
      <div class="ff span6">
        <div style="display:flex;flex-wrap:wrap;gap:12px 24px">
          ${AD_FORMATS.map(f => `
            <label class="chk-label">
              <input type="radio" name="ct-format" value="${f.key}" ${ct?.ad_format === f.key ? 'checked' : ''}>
              ${f.label}
            </label>`).join('')}
        </div>
      </div>
    </div>
    <div class="section-divider">Valor / Pagamento</div>
    <div class="form-row">
      <div class="ff"><label>Tabela (R$)</label><input id="ct-tabela" type="text" inputmode="decimal" value="${fmtMoneyInput(ct?.price_table)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></div>
      <div class="ff"><label>Bruto (R$)</label><input id="ct-bruto" type="text" inputmode="decimal" value="${fmtMoneyInput(ct?.price_gross)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></div>
      <div class="ff"><label>Líquido (R$)</label><input id="ct-liquido" type="text" inputmode="decimal" value="${fmtMoneyInput(ct?.price_net)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></div>
      <div class="ff"><label>Parcelas</label><input id="ct-parcelas" type="number" min="1" value="${ct?.installments || ''}" placeholder="Ex: 3"></div>
      <div class="ff span2"><label>Vencimento</label><input id="ct-vencimento" value="${ct?.due_date || ''}" placeholder="Ex: 15/07/2026"></div>
    </div>
    <div class="section-divider">Anúncio</div>
    <div class="form-row">
      <div class="ff span3">
        <label style="font-size:11px;color:var(--text3);margin-bottom:6px;display:block">Produção</label>
        <div style="display:flex;gap:16px;flex-wrap:wrap">
          <label class="chk-label"><input type="checkbox" id="ct-prod-public" ${ct?.ad_produced_by === 'public' ? 'checked' : ''}> Produzido pela Public Brasil</label>
          <label class="chk-label"><input type="checkbox" id="ct-prod-cliente" ${ct?.ad_produced_by === 'cliente' ? 'checked' : ''}> Produzido pelo cliente</label>
        </div>
      </div>
      <div class="ff span3">
        <label style="font-size:11px;color:var(--text3);margin-bottom:6px;display:block">Agência / Custo</label>
        <div style="display:flex;gap:16px;flex-wrap:wrap">
          <label class="chk-label"><input type="checkbox" id="ct-com-agencia" ${ct?.ad_has_agency === true ? 'checked' : ''}> Com agência</label>
          <label class="chk-label"><input type="checkbox" id="ct-sem-agencia" ${ct?.ad_has_agency === false ? 'checked' : ''}> Sem agência</label>
          <label class="chk-label"><input type="checkbox" id="ct-com-custo" ${ct?.ad_agency_cost === true ? 'checked' : ''}> Com custo p/ Public Brasil</label>
          <label class="chk-label"><input type="checkbox" id="ct-sem-custo" ${ct?.ad_agency_cost === false ? 'checked' : ''}> Sem custo p/ Public Brasil</label>
        </div>
      </div>
    </div>
    <div class="form-row" style="margin-top:20px">
      <div class="ff"><label>Data de Assinatura</label><input id="ct-signed" type="date" value="${ct?.signed_at || ''}"></div>
    </div>
    ${commissionFormHtml(ct)}`;
}

function buildRevistaContractForm(ct) {
  const editions = ct?.editions?.length ? ct.editions
    : [{ edition_num: '', space: '', price_gross: '', price_net: '' }];
  return `
    <div class="section-divider">Edições</div>
    <div class="table-wrap" style="overflow-x:auto">
      <table class="editions-table">
        <thead><tr>
          <th>Edição Nº</th><th>Espaço / Formato</th>
          <th>Valor Bruto (R$)</th><th>Valor Negociado (R$)</th><th></th>
        </tr></thead>
        <tbody id="ct-editions-body">
          ${editions.map((e, i) => editionRowHtml(e, i)).join('')}
        </tbody>
      </table>
    </div>
    <button type="button" class="btn btn-sm btn-ghost" style="margin-top:8px" onclick="addEditionRow()">+ Adicionar edição</button>
    <div class="section-divider">Pagamento</div>
    <div class="form-row">
      <div class="ff">
        <label>Agência</label>
        <select id="ct-agencia-sel">
          <option value="sem" ${!ct?.ad_has_agency ? 'selected' : ''}>Sem Agência</option>
          <option value="com" ${ct?.ad_has_agency ? 'selected' : ''}>Com Agência</option>
        </select>
      </div>
      <div class="ff"><label>Valor Líquido Total (R$)</label><input id="ct-liquido" type="text" inputmode="decimal" value="${fmtMoneyInput(ct?.price_net)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></div>
      <div class="ff span2"><label>Vencimento / Condições</label><input id="ct-vencimento" value="${ct?.due_date || ''}" placeholder="Ex: 15/07/2026"></div>
    </div>
    <div class="section-divider">Anúncio</div>
    <div class="form-row">
      <div class="ff span3">
        <div style="display:flex;gap:16px;flex-wrap:wrap">
          <label class="chk-label"><input type="checkbox" id="ct-prod-public" ${ct?.ad_produced_by === 'public' ? 'checked' : ''}> Produzido pela Public Brasil</label>
          <label class="chk-label"><input type="checkbox" id="ct-prod-cliente" ${ct?.ad_produced_by === 'cliente' ? 'checked' : ''}> Produzido pelo cliente</label>
          <label class="chk-label"><input type="checkbox" id="ct-com-custo" ${ct?.ad_agency_cost === true ? 'checked' : ''}> Com custo p/ Public Brasil</label>
          <label class="chk-label"><input type="checkbox" id="ct-sem-custo" ${ct?.ad_agency_cost === false ? 'checked' : ''}> Sem custo p/ Public Brasil</label>
        </div>
      </div>
    </div>
    <div class="form-row" style="margin-top:20px">
      <div class="ff"><label>Data de Assinatura</label><input id="ct-signed" type="date" value="${ct?.signed_at || ''}"></div>
    </div>
    ${commissionFormHtml(ct)}`;
}

function editionRowHtml(e, i) {
  return `<tr id="erow-${i}">
    <td><input type="text" class="ed-num" value="${e.edition_num || ''}" placeholder="Ex: 123"></td>
    <td><input type="text" class="ed-space" value="${e.space || ''}" placeholder="Ex: Página Dupla"></td>
    <td><input type="text" inputmode="decimal" class="ed-gross" value="${fmtMoneyInput(e.price_gross)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></td>
    <td><input type="text" inputmode="decimal" class="ed-net" value="${fmtMoneyInput(e.price_net)}" placeholder="0,00" oninput="this.value=maskMoney(this.value)"></td>
    <td><button type="button" class="btn btn-xs btn-danger" onclick="this.closest('tr').remove()">✕</button></td>
  </tr>`;
}

function addEditionRow() {
  const tbody = document.getElementById('ct-editions-body');
  if (!tbody) return;
  const i = tbody.querySelectorAll('tr').length;
  tbody.insertAdjacentHTML('beforeend', editionRowHtml({}, i));
}


// ── SPEC BLOCK BUILDER ────────────────────────────────────────────────────────
function specBlockHtml(b, i) {
  const isB = b.type === 'bullets';
  const itemsHtml = isB ? (b.items || ['']).map((item, j) => specBulletRowHtml(i, j, item)).join('') : '';
  const titleSafe = (b.title || '').replace(/"/g, '&quot;');
  const contentSafe = (b.content || '').replace(/</g, '&lt;').replace(/>/g, '&gt;');
  return `<div class="spec-block" id="sb-${i}">
  <div class="spec-block-hdr">
    <input class="spec-block-title" placeholder="Título da seção…" value="${titleSafe}">
    <span class="spec-block-badge ${isB ? 'bullets' : 'text-obs'}">${isB ? '• Tópicos' : '≡ Texto'}</span>
    <button type="button" class="spec-rm-btn" onclick="removeSpecBlock(${i})" title="Remover seção">×</button>
  </div>
  <div class="spec-block-body">
    ${isB
      ? `<div class="spec-bullets" id="sb-${i}-bullets">${itemsHtml}</div>
      <button type="button" class="spec-add-item-btn" onclick="addSpecBullet(${i})">+ tópico</button>`
      : `<textarea class="spec-text-area" rows="3" placeholder="Texto livre…">${contentSafe}</textarea>`
    }
  </div>
</div>`;
}
function specBulletRowHtml(bi, ji, value) {
  const v = (value || '').replace(/"/g, '&quot;');
  return `<div class="spec-bullet-row" id="sbr-${bi}-${ji}">
  <input class="spec-bullet-input" placeholder="Tópico ${ji + 1}…" value="${v}">
  <button type="button" class="spec-rm-btn" onclick="removeSpecBullet(${bi},${ji})">×</button>
</div>`;
}
function renderSpecBuilder(specText) {
  const c = document.getElementById('ct-spec-builder'); if (!c) return;
  let blocks = []; try { if (specText) blocks = JSON.parse(specText); } catch { blocks = []; }
  c.innerHTML = blocks.map((b, i) => specBlockHtml(b, i)).join('');
}
function addSpecBlock(type) {
  const c = document.getElementById('ct-spec-builder'); if (!c) return;
  const i = c.querySelectorAll('.spec-block').length;
  const b = type === 'bullets' ? { type: 'bullets', title: '', items: [''] } : { type: 'text', title: '', content: '' };
  const div = document.createElement('div'); div.innerHTML = specBlockHtml(b, i); c.appendChild(div.firstChild);
}
function removeSpecBlock(i) {
  document.getElementById('sb-' + i)?.remove(); _renumSpecBlocks();
}
function addSpecBullet(bi) {
  const bl = document.getElementById('sb-' + bi + '-bullets'); if (!bl) return;
  const j = bl.querySelectorAll('.spec-bullet-row').length;
  const div = document.createElement('div'); div.innerHTML = specBulletRowHtml(bi, j, ''); bl.appendChild(div.firstChild);
}
function removeSpecBullet(bi, ji) {
  document.getElementById('sbr-' + bi + '-' + ji)?.remove(); _renumBullets(bi);
}
function _renumSpecBlocks() {
  const c = document.getElementById('ct-spec-builder'); if (!c) return;
  [...c.querySelectorAll('.spec-block')].forEach((el, i) => {
    el.id = 'sb-' + i;
    el.querySelector('.spec-rm-btn').setAttribute('onclick', `removeSpecBlock(${i})`);
    const bl = el.querySelector('[id$="-bullets"]');
    if (bl) { bl.id = 'sb-' + i + '-bullets'; el.querySelector('.spec-add-item-btn').setAttribute('onclick', `addSpecBullet(${i})`); _renumBullets(i); }
  });
}
function _renumBullets(bi) {
  const bl = document.getElementById('sb-' + bi + '-bullets'); if (!bl) return;
  [...bl.querySelectorAll('.spec-bullet-row')].forEach((el, j) => {
    el.id = 'sbr-' + bi + '-' + j;
    el.querySelector('.spec-rm-btn').setAttribute('onclick', `removeSpecBullet(${bi},${j})`);
    el.querySelector('.spec-bullet-input').placeholder = `Tópico ${j + 1}…`;
  });
}
function getSpecBlocks() {
  const c = document.getElementById('ct-spec-builder'); if (!c) return [];
  return [...c.querySelectorAll('.spec-block')].map(el => {
    const title = el.querySelector('.spec-block-title')?.value.trim() || '';
    const isB = !!el.querySelector('.spec-bullets');
    if (isB) { const items = [...el.querySelectorAll('.spec-bullet-input')].map(x => x.value.trim()).filter(Boolean); return { type: 'bullets', title, items }; }
    return { type: 'text', title, content: el.querySelector('.spec-text-area')?.value.trim() || '' };
  }).filter(b => b.title || (b.type === 'bullets' ? b.items.length : b.content));
}
// ─────────────────────────────────────────────────────────────────────────────

function saveContract(id, companyId) {
  const pubId = document.getElementById('ct-pub')?.value;
  if (!pubId) { toast('Selecione uma publicação!', 'err'); return; }
  const pub = getPub(pubId);

  const resolvedCompanyId = companyId || document.getElementById('ct-company')?.value || '';
  if (!resolvedCompanyId) { toast('Selecione uma empresa!', 'err'); return; }

  const _rh = id => { const v = document.getElementById(id)?.innerHTML?.trim() || ''; return (v === '' || v === '<br>') ? null : v; };
  const _specBlocks = getSpecBlocks();

  const data = {
    company_id: resolvedCompanyId,
    publication_id: pubId,
    notes:     _rh('ct-notes'),
    spec_text: _specBlocks.length ? JSON.stringify(_specBlocks) : null,
    signed_at: document.getElementById('ct-signed')?.value || null,
  };

  if (pub?.type === 'revista') {
    const rows = document.querySelectorAll('#ct-editions-body tr');
    const editions = [...rows].map(row => ({
      edition_num: row.querySelector('.ed-num')?.value.trim() || '',
      space:       row.querySelector('.ed-space')?.value.trim() || '',
      price_gross: parseMoney(row.querySelector('.ed-gross')?.value),
      price_net:   parseMoney(row.querySelector('.ed-net')?.value),
    })).filter(e => e.edition_num || e.space);
    data.editions     = editions.length ? editions : null;
    data.price_net    = parseMoney(document.getElementById('ct-liquido')?.value);
    data.due_date     = document.getElementById('ct-vencimento')?.value || null;
    data.ad_has_agency = document.getElementById('ct-agencia-sel')?.value === 'com';
    data.ad_format    = null;
    data.price_table  = null;
    data.price_gross  = null;
    data.installments = null;
  } else {
    data.ad_format    = document.querySelector('input[name="ct-format"]:checked')?.value || null;
    data.price_table  = parseMoney(document.getElementById('ct-tabela')?.value);
    data.price_gross  = parseMoney(document.getElementById('ct-bruto')?.value);
    data.price_net    = parseMoney(document.getElementById('ct-liquido')?.value);
    data.installments = parseInt(document.getElementById('ct-parcelas')?.value) || null;
    data.due_date     = document.getElementById('ct-vencimento')?.value || null;
    data.ad_has_agency = document.getElementById('ct-com-agencia')?.checked ? true
                       : document.getElementById('ct-sem-agencia')?.checked ? false : null;
    data.editions     = null;
  }
  data.ad_produced_by = document.getElementById('ct-prod-public')?.checked ? 'public'
                      : document.getElementById('ct-prod-cliente')?.checked ? 'cliente' : null;
  data.ad_agency_cost = document.getElementById('ct-com-custo')?.checked ? true
                      : document.getElementById('ct-sem-custo')?.checked ? false : null;
  data.commission_pct   = parseFloat(document.getElementById('ct-comm-pct')?.value) || null;
  data.commission_value = parseMoney(document.getElementById('ct-comm-val')?.value);

  if (id) {
    const ct = getContract(id);
    if (ct) { Object.assign(ct, data); dbWrite('contracts', ct, true); }
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), created_by: currentUser.id, ...data };
    contracts.push(row);
    dbWrite('contracts', row, false);
  }
  saveContracts(contracts);
  _contractBeingEdited = null;
  toast(id ? 'Contrato atualizado!' : 'Contrato cadastrado!');
  closeModal();
  renderAll();
  if (currentDetailId && currentDetailId === resolvedCompanyId) renderDetailTab(resolvedCompanyId, 'contratos');
}

function delContract(id, companyId) {
  confirmDialog('Excluir este contrato?', () => {
    saveContracts(contracts.filter(ct => ct.id !== id));
    dbDel('contracts', id);
    toast('Contrato excluído!'); renderAll();
    if (currentDetailId === companyId) renderDetailTab(companyId, 'contratos');
  }, { title: 'Excluir contrato', confirmLabel: 'Excluir' });
}

function editDetailCompany() { const id = currentDetailId; closeAll(); openCompanyModal(id) }
function closeDovKeep() { document.getElementById('dov').style.display = 'none' } // close detail but keep ov open
function closeDov(e) { if (e.target === document.getElementById('dov')) closeAll() }

// ═══════════════════════════════════════════
//  CONTACT MODAL — opens ON TOP of detail (uses #ov at z:400)
// ═══════════════════════════════════════════
function openContactModalOnTop(cid, compId) {
  const ct = cid ? contacts.find(c => c.id === cid) : null;
  document.getElementById('m-title').textContent = ct ? 'Editar Contato' : 'Novo Contato';
  document.getElementById('modal').className = 'modal';
  const ctType = ct?.contact_type || 'executivo';
  document.getElementById('m-body').innerHTML = `
    <div class="form-row">
      <div class="ff span2"><label>Nome completo *</label><input id="ct-n" value="${ct?.name || ''}" placeholder="Nome do contato"></div>
      <div class="ff span2">
        <label>Tipo de Contato</label>
        <div class="ct-type-group">
          <label class="ct-type-opt ${ctType === 'autorizante'  ? 'active' : ''}"><input type="radio" name="ct-type" value="autorizante"  ${ctType === 'autorizante'  ? 'checked' : ''} onchange="this.closest('.ct-type-group').querySelectorAll('.ct-type-opt').forEach(l=>l.classList.toggle('active',l.querySelector('input').value===this.value))"> Autorizante</label>
          <label class="ct-type-opt ${ctType === 'executivo'    ? 'active' : ''}"><input type="radio" name="ct-type" value="executivo"    ${ctType === 'executivo'    ? 'checked' : ''} onchange="this.closest('.ct-type-group').querySelectorAll('.ct-type-opt').forEach(l=>l.classList.toggle('active',l.querySelector('input').value===this.value))"> Principal Executivo</label>
          <label class="ct-type-opt ${ctType === 'influenciador' ? 'active' : ''}"><input type="radio" name="ct-type" value="influenciador" ${ctType === 'influenciador' ? 'checked' : ''} onchange="this.closest('.ct-type-group').querySelectorAll('.ct-type-opt').forEach(l=>l.classList.toggle('active',l.querySelector('input').value===this.value))"> Influenciador</label>
        </div>
      </div>
      <div class="ff"><label>Cargo / Função</label><input id="ct-r" value="${ct?.role || ''}" placeholder="Ex: Gerente de Marketing"></div>
      <div class="ff"><label>Departamento</label><input id="ct-d" value="${ct?.department || ''}" placeholder="Ex: Marketing"></div>
      <div class="ff"><label>Telefone</label><input id="ct-p" value="${ct?.phone || ''}" placeholder="(41) 9 9999-9999"></div>
      <div class="ff"><label>WhatsApp</label><input id="ct-w" value="${ct?.whatsapp || ''}" placeholder="(41) 9 9999-9999"></div>
      <div class="ff span2"><label>E-mail</label><input id="ct-e" value="${ct?.email || ''}" placeholder="email@empresa.com.br"></div>
    </div>`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Cancelar</button><button class="btn btn-gold" onclick="saveContact('${cid || ''}','${compId}')">💾 Salvar</button>`;
  document.getElementById('ov').style.display = 'flex';
  setTimeout(() => {
    applyMask('ct-p', maskPhone);
    applyMask('ct-w', maskPhone);
  }, 0);
}

// Keep original for direct use (not from detail)
function openContactModal(cid, compId) { openContactModalOnTop(cid, compId) }

function saveContact(id, companyId) {
  const ctTypeEl = document.querySelector('input[name="ct-type"]:checked');
  const data = { company_id: companyId, name: document.getElementById('ct-n').value.trim(), contact_type: ctTypeEl?.value || 'executivo', role: document.getElementById('ct-r').value.trim() || null, department: document.getElementById('ct-d').value.trim() || null, phone: document.getElementById('ct-p').value.trim() || null, whatsapp: document.getElementById('ct-w').value.trim() || null, email: document.getElementById('ct-e').value.trim() || null };
  if (!data.name) { toast('Nome é obrigatório!', 'err'); return }
  if (id) {
    const ct = contacts.find(c => c.id === id);
    if (ct) { Object.assign(ct, data); dbWrite('contacts', ct, true); }
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), ...data };
    contacts.push(row);
    dbWrite('contacts', row, false);
  }
  saveContacts(contacts);
  toast(id ? 'Contato atualizado!' : 'Contato adicionado!');
  closeModal();
  renderAll();
  // Refresh detail if open
  if (currentDetailId === companyId) { renderDetailTab(companyId, 'contacts') }
}

function delContact(id, companyId) {
  const ct = contacts.find(c => c.id === id);
  confirmDialog(`Excluir o contato "${ct?.name}"?`, () => {
    saveContacts(contacts.filter(c => c.id !== id));
    dbDel('contacts', id);
    toast('Contato excluído!'); renderAll();
    if (currentDetailId === companyId) renderDetailTab(companyId, 'contacts');
  });
}

// ═══════════════════════════════════════════
//  INTERACTION MODAL
// ═══════════════════════════════════════════
function openInteractionModal(preCompId) {
  document.getElementById('m-title').textContent = 'Registrar Interação';
  document.getElementById('modal').className = 'modal';
  const today = new Date().toISOString().split('T')[0];
  document.getElementById('m-body').innerHTML = `
    <div class="form-row">
      <div class="ff span2"><label>Empresa *</label><select id="int-co"><option value="">Selecione…</option>${companies.map(c => `<option value="${c.id}"${c.id === preCompId ? ' selected' : ''}>${c.fantasy_name || c.company_name}</option>`).join('')}</select></div>
      <div class="ff"><label>Tipo *</label><select id="int-tp"><option value="ligacao">📞 Ligação</option><option value="email">📧 E-mail</option><option value="reuniao">🤝 Reunião</option><option value="nota">📝 Nota</option></select></div>
      <div class="ff"><label>Data</label><input id="int-dt" type="date" value="${today}"></div>
    </div>
    <div class="ff" style="margin-top:12px"><label>Descrição / Observações</label><textarea id="int-nt" rows="4" placeholder="O que foi discutido, próximos passos…"></textarea></div>`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Cancelar</button><button class="btn btn-gold" onclick="saveInteraction()">💾 Registrar</button>`;
  document.getElementById('ov').style.display = 'flex';
  enhanceSel('int-co'); enhanceSel('int-tp');
}

// Opens interaction modal while keeping detail behind (at z:200)
function openInteractionModalOnTop(preCompId) { openInteractionModal(preCompId) }

function saveInteraction() {
  const companyId = document.getElementById('int-co').value;
  if (!companyId) { toast('Selecione uma empresa!', 'err'); return }
  const data = { id: uid(), company_id: companyId, type: document.getElementById('int-tp').value, date: document.getElementById('int-dt').value || new Date().toISOString().split('T')[0], notes: document.getElementById('int-nt').value.trim() || null, user_id: currentUser.id, created_at: new Date().toISOString() };
  saveInteractions([...interactions, data]);
  dbWrite('interactions', data, false);
  toast('Interação registrada!'); closeModal(); renderAll();
  if (currentDetailId === companyId) renderDetailTab(companyId, 'history');
}

function delInteraction(id) {
  confirmDialog('Excluir esta interação?', () => {
    saveInteractions(interactions.filter(i => i.id !== id));
    dbDel('interactions', id);
    toast('Interação excluída!'); renderAll();
    if (currentDetailId) renderDetailTab(currentDetailId, 'history');
  });
}

// ═══════════════════════════════════════════
//  INTERACTIONS LIST
// ═══════════════════════════════════════════
function renderInteractions() {
  const q = (document.getElementById('int-search')?.value || '').toLowerCase();
  const tf = document.getElementById('int-type')?.value || '';
  const cf = document.getElementById('int-company')?.value || '';
  let data = [...interactions].reverse().filter(i => { const co = getCompany(i.company_id); const txt = (i.notes || '') + ' ' + (co?.fantasy_name || co?.company_name || ''); return (!q || txt.toLowerCase().includes(q)) && (!tf || i.type === tf) && (!cf || i.company_id === cf) });
  const el = document.getElementById('int-list');
  if (!data.length) { el.innerHTML = '<div class="empty"><div class="empty-ico">◎</div><div class="empty-txt">Nenhuma interação encontrada</div></div>'; return }
  el.innerHTML = data.map(i => { const co = getCompany(i.company_id); return `<div class="hist-item"><div class="hist-icon ${i.type}">${INT_ICON[i.type] || '📝'}</div><div style="flex:1"><div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap"><span style="font-size:13px;font-weight:500">${INT_LABEL[i.type] || i.type}</span>${co ? `<span style="font-size:12px;color:var(--gold2);cursor:pointer" onclick="openDetail('${co.id}')">${co.fantasy_name || co.company_name}</span>` : ''}</div>${i.notes ? `<div class="hist-text" style="white-space:pre-line">${i.notes}</div>` : ''}<div class="hist-date">${fmtDate(i.date)}</div></div><button class="btn btn-xs btn-danger" onclick="delInteraction('${i.id}')">✕</button></div>` }).join('');
}

// ═══════════════════════════════════════════
//  PUBLICATIONS
// ═══════════════════════════════════════════
function renderPubs() {
  const el = document.getElementById('pub-table');
  if (!publications.length) { el.innerHTML = '<div class="empty"><div class="empty-ico">📖</div><div class="empty-txt">Nenhuma publicação</div></div>'; return }
  el.innerHTML = `<table><thead><tr><th>Nome</th><th>Tipo</th><th>Abrev.</th><th>Edição</th><th>Prazo</th><th>Slots</th><th></th></tr></thead><tbody>${[...publications.filter(p => p.type === 'anuario'), ...publications.filter(p => p.type === 'revista')].map(p => {
    const soldSlots = companies.filter(c => c.status === 'fechado' && (c.publication_ids || []).includes(p.id)).length;
    const total = p.slots_total || 0;
    const pct = total > 0 ? Math.min((soldSlots / total) * 100, 100).toFixed(0) : null;
    const slotsHtml = total > 0
      ? `<div style="min-width:100px"><div style="display:flex;justify-content:space-between;font-size:10px;color:var(--text3);margin-bottom:3px"><span>${soldSlots}/${total}</span><span>${pct}%</span></div><div class="prog-wrap"><div class="prog-bar" style="width:${pct}%;background:${pct>=100?'var(--red)':pct>=70?'var(--amber)':'var(--green)'}"></div></div></div>`
      : `<span style="font-size:11px;color:var(--text3)">—</span>`;
    return `<tr><td><div class="td-name">${p.name}</div></td><td style="font-size:12px;color:var(--text2)">${p.type === 'anuario' ? '📚 Anuário' : '📰 Revista'}</td><td style="font-size:12px;color:var(--gold2);font-family:'Geist Mono',monospace">${p.short || '—'}</td><td style="font-size:12px;color:var(--text2)">${p.edition || '—'}</td><td style="font-size:12px">${fmtDate(p.deadline)}</td><td>${slotsHtml}</td><td><div class="td-actions"><button class="btn btn-xs btn-ghost" onclick="openPubModal('${p.id}')">✎</button><button class="btn btn-xs btn-danger" onclick="delPub('${p.id}')">✕</button></div></td></tr>`;
  }).join('')}</tbody></table>`;
}

function openPubModal(id) {
  const p = id ? getPub(id) : null;
  document.getElementById('m-title').textContent = p ? 'Editar Publicação' : 'Nova Publicação';
  document.getElementById('modal').className = 'modal';
  document.getElementById('m-body').innerHTML = `<div class="form-row"><div class="ff span2"><label>Nome completo *</label><input id="pub-n" value="${p?.name || ''}" placeholder="Ex: Anuário da Construção Civil 2025"></div><div class="ff"><label>Abreviação</label><input id="pub-s" value="${p?.short || ''}" placeholder="Ex: ACC"></div><div class="ff"><label>Tipo *</label><select id="pub-t"><option value="anuario"${p?.type === 'anuario' ? ' selected' : ''}>📚 Anuário</option><option value="revista"${p?.type === 'revista' ? ' selected' : ''}>📰 Revista / Edição</option></select></div><div class="ff"><label>Edição / Ano</label><input id="pub-e" value="${p?.edition || ''}" placeholder="Ex: 2025"></div><div class="ff"><label>Prazo de fechamento</label><input id="pub-d" type="date" value="${p?.deadline || ''}"></div><div class="ff"><label>Total de slots (vagas)</label><input id="pub-slots" type="number" min="0" value="${p?.slots_total || ''}" placeholder="Ex: 50"></div></div>`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Cancelar</button><button class="btn btn-gold" onclick="savePub('${id || ''}')">💾 Salvar</button>`;
  document.getElementById('ov').style.display = 'flex';
  enhanceSel('pub-t');
}

function savePub(id) {
  const slotsVal = parseInt(document.getElementById('pub-slots').value) || 0;
  const data = { name: document.getElementById('pub-n').value.trim(), short: document.getElementById('pub-s').value.trim() || null, type: document.getElementById('pub-t').value, edition: document.getElementById('pub-e').value.trim() || null, deadline: document.getElementById('pub-d').value || null, slots_total: slotsVal > 0 ? slotsVal : null };
  if (!data.name) { toast('Nome é obrigatório!', 'err'); return }
  if (id) {
    const p = getPub(id);
    if (p) { Object.assign(p, data); dbWrite('publications', p, true); }
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), ...data };
    publications.push(row);
    dbWrite('publications', row, false);
  }
  savePubs(publications); toast(id ? 'Publicação atualizada!' : 'Publicação cadastrada!'); closeModal(); renderAll();
}

function delPub(id) {
  const p = getPub(id);
  confirmDialog(`Excluir a publicação "${p?.name}"?`, () => {
    savePubs(publications.filter(p => p.id !== id)); dbDel('publications', id); toast('Publicação excluída!'); renderAll();
  });
}

// ═══════════════════════════════════════════
//  ADMIN
// ═══════════════════════════════════════════
function renderAdmin() {
  const users = getUsers();
  document.getElementById('admin-table').innerHTML = `<table><thead><tr><th>Nome</th><th>Email</th><th>Perfil</th><th>Empresas</th><th></th></tr></thead><tbody>${users.map(u => `<tr><td><div class="td-name">${u.name || u.email || '—'}</div></td><td style="font-size:12px;color:var(--text2);font-family:'Geist Mono',monospace">${u.email || '—'}</td><td><span class="badge ${u.role === 'admin' ? 's-fechado' : 's-prospect'}">${u.role === 'admin' ? 'Admin' : 'Representante'}</span></td><td style="font-size:12px;color:var(--text2)">${companies.filter(c => c.created_by === u.id).length}</td><td><div class="td-actions">${u.id !== currentUser.id ? `<button class="btn btn-xs btn-ghost" onclick="openUserModal('${u.id}')">✎</button><button class="btn btn-xs btn-danger" onclick="delUser('${u.id}')">✕</button>` : '<span style="font-size:10px;color:var(--text3)">você</span>'}</div></td></tr>`).join('')}</tbody></table>`;
}

function openUserModal(id) {
  const users = getUsers(); const u = id ? users.find(x => x.id === id) : null;
  const isEdit = !!u;
  document.getElementById('m-title').textContent = isEdit ? 'Editar Usuário' : 'Novo Usuário';
  document.getElementById('modal').className = 'modal';
  document.getElementById('m-body').innerHTML = `<div class="form-row">
    <div class="ff"><label>Nome completo</label><input id="usr-n" value="${u?.name || ''}" placeholder="Nome do representante"></div>
    <div class="ff"><label>Email ${isEdit ? '' : '*'}</label><input id="usr-u" type="email" value="${u?.email || ''}" placeholder="email@empresa.com" ${isEdit ? 'disabled style="opacity:.5"' : ''}></div>
    ${!isEdit ? `<div class="ff"><label>Senha *</label><input id="usr-p" type="password" placeholder="Mínimo 6 caracteres"></div>` : ''}
    <div class="ff"><label>Perfil</label><select id="usr-r"><option value="vendedor"${(u?.role||'vendedor') === 'vendedor' ? ' selected' : ''}>Representante</option><option value="admin"${u?.role === 'admin' ? ' selected' : ''}>Administrador</option></select></div>
  </div>${isEdit ? '<div style="font-size:11px;color:var(--text3);margin-top:8px">Para alterar senha ou email, o usuário deve fazê-lo nas configurações do próprio perfil.</div>' : ''}`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Cancelar</button><button class="btn btn-gold" id="usr-save-btn" onclick="saveUser('${id || ''}')">💾 Salvar</button>`;
  document.getElementById('ov').style.display = 'flex';
  enhanceSel('usr-r');
}

async function saveUser(id) {
  const email = document.getElementById('usr-u')?.value.trim() || '';
  const password = document.getElementById('usr-p')?.value || '';
  const name = document.getElementById('usr-n').value.trim();
  const role = document.getElementById('usr-r').value;
  const btn = document.getElementById('usr-save-btn');
  if (btn) { btn.disabled = true; btn.innerHTML = '<span class="spinner-sm"></span>Salvando…'; }

  if (id) {
    // Editar: atualiza apenas nome e perfil no profiles
    const { error } = await supa.from('profiles').update({ name, role }).eq('id', id);
    if (btn) { btn.disabled = false; btn.textContent = '💾 Salvar'; }
    if (error) { toast('Erro: ' + error.message, 'err'); return; }
    const list = getUsers(); const i = list.findIndex(u => u.id === id);
    if (i >= 0) { list[i] = { ...list[i], name, role }; saveUsers(list); }
    toast('Usuário atualizado!'); closeModal(); renderAdmin();
  } else {
    // Criar: usa instância separada para não sobrescrever sessão do admin
    if (!email) { toast('Email é obrigatório!', 'err'); if (btn) { btn.disabled = false; btn.textContent = '💾 Salvar'; } return; }
    if (!password || password.length < 6) { toast('Senha precisa ter no mínimo 6 caracteres!', 'err'); if (btn) { btn.disabled = false; btn.textContent = '💾 Salvar'; } return; }
    const { data, error } = await supaAdmin.auth.signUp({
      email, password,
      options: { data: { name, role } }
    });
    await supaAdmin.auth.signOut(); // limpa sessão temporária, não afeta admin
    if (btn) { btn.disabled = false; btn.textContent = '💾 Salvar'; }
    if (error) { toast('Erro ao criar: ' + error.message, 'err'); return; }
    const newProfile = { id: data.user.id, name, email, role };
    const list = getUsers(); list.push(newProfile); saveUsers(list);
    toast('Usuário criado! Pode logar imediatamente.'); closeModal(); renderAdmin();
  }
}

async function delUser(id) {
  confirmDialog(
    'Remover este usuário? Para revogar o acesso completamente, delete também no Supabase → Authentication → Users.',
    async () => {
      await supa.from('profiles').delete().eq('id', id);
      saveUsers(getUsers().filter(u => u.id !== id));
      toast('Usuário removido!'); renderAdmin();
    },
    { title: 'Remover usuário', confirmLabel: 'Remover' }
  );
}

// ═══════════════════════════════════════════
//  IMPORT MODAL
// ═══════════════════════════════════════════
function openImportModal() {
  document.getElementById('m-title').textContent = 'Importar Empresas via Planilha';
  document.getElementById('modal').className = 'modal';
  const pubOpts = publications.map(p => `<option value="${p.id}">${p.name}</option>`).join('');
  document.getElementById('m-body').innerHTML = `
    <div style="font-size:12px;color:var(--text2);margin-bottom:12px">Colunas esperadas na planilha (CSV):</div>
    <div class="import-preview">
      <div style="font-family:'Geist Mono',monospace;font-size:11px;color:var(--text3)">
        razao_social | nome_fantasia | cnpj | cidade | estado | segmento | status | followup_data | observacoes
      </div>
    </div>
    <div class="form-row" style="margin-top:16px">
      <div class="ff span2">
        <label>Vincular à publicação (opcional)</label>
        <select id="import-pub-sel">
          <option value="">Não vincular a nenhuma publicação</option>
          ${pubOpts}
        </select>
      </div>
      <div class="ff span2">
        <label>Segmento padrão (opcional)</label>
        <input id="import-segment" placeholder="Ex: Mineração — aplicado quando vazio na planilha">
      </div>
    </div>
    <div style="margin-top:16px">
      <label class="import-zone" id="import-zone" onclick="document.getElementById('import-file').click()">
        <div class="import-zone-icon">📥</div>
        <div class="import-zone-txt">Clique para selecionar o arquivo CSV</div>
        <div class="import-zone-sub">Formato CSV UTF-8 — máx. 1000 linhas</div>
      </label>
      <input type="file" id="import-file" accept=".csv" style="display:none" onchange="handleImportFile(this)">
    </div>
    <div id="import-preview-result"></div>`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Fechar</button><button class="btn btn-gold" id="btn-import-confirm" style="display:none" onclick="confirmImport()">✓ Importar dados</button>`;
  document.getElementById('ov').style.display = 'flex';
  setTimeout(() => enhanceSel('import-pub-sel'), 0);
}

let importData = [];
function handleImportFile(input) {
  const file = input.files[0]; if (!file) return;
  const reader = new FileReader();
  reader.onload = e => {
    const text = e.target.result;
    const lines = text.split('\n').filter(l => l.trim());
    if (lines.length < 2) { document.getElementById('import-preview-result').innerHTML = '<div style="color:var(--red);font-size:12px;margin-top:8px">Arquivo inválido ou vazio.</div>'; return }
    const headers = lines[0].split(',').map(h => h.trim().toLowerCase().replace(/"/g, ''));
    importData = lines.slice(1).map(line => {
      const vals = line.split(',').map(v => v.trim().replace(/"/g, ''));
      const obj = {}; headers.forEach((h, i) => obj[h] = vals[i] || '');
      return obj;
    }).filter(r => r.razao_social || r['razão social'] || r.company_name);
    document.getElementById('import-preview-result').innerHTML = `<div style="margin-top:12px;background:var(--green-bg);border:1px solid #34d39930;border-radius:var(--r);padding:10px 14px;font-size:12px;color:var(--green)">✓ ${importData.length} registros detectados. Clique em "Importar dados" para confirmar.</div>`;
    document.getElementById('btn-import-confirm').style.display = '';
  };
  reader.readAsText(file, 'utf-8');
}

function confirmImport() {
  if (!importData.length) { toast('Nenhum dado para importar', 'err'); return }
  const pubId = document.getElementById('import-pub-sel')?.value || '';
  const defSegment = document.getElementById('import-segment')?.value.trim() || '';
  const statusMap = { 'prospect': 'prospect', 'em negociação': 'em_negociacao', 'negociação': 'em_negociacao', 'fechado': 'fechado', 'negativado': 'negativado' };
  let added = 0, skipped = 0;
  const list = [...companies];
  const existingNames = new Set(companies.map(c => (c.company_name || '').trim().toLowerCase()));
  const existingCnpjs = new Set(companies.map(c => c.cnpj).filter(Boolean));
  const newRows = [];
  importData.forEach(row => {
    const name = (row.razao_social || row['razão social'] || row.company_name || '').trim();
    if (!name) return;
    const cnpj = row.cnpj?.trim() || null;
    if (existingNames.has(name.toLowerCase()) || (cnpj && existingCnpjs.has(cnpj))) { skipped++; return; }
    const st = row.status?.toLowerCase();
    const item = {
      id: uid(), created_at: new Date().toISOString(),
      company_name: name,
      fantasy_name: row.nome_fantasia?.trim() || null,
      cnpj,
      city: row.cidade?.trim() || null,
      state: row.estado?.trim() || null,
      segment: row.segmento?.trim() || defSegment || null,
      status: statusMap[st] || 'prospect',
      followup_date: row.followup_data?.trim() || null,
      notes: row.observacoes?.trim() || null,
      publication_ids: pubId ? [pubId] : [],
      created_by: currentUser.id,
    };
    list.push(item); newRows.push(item); added++;
  });
  saveCompanies(list);
  if (newRows.length) dbBatch('companies', newRows);
  const msg = skipped > 0 ? `${added} importadas, ${skipped} ignoradas (já existiam)!` : `${added} empresas importadas!`;
  toast(msg); closeModal(); renderAll(); importData = [];
}

// ═══════════════════════════════════════════
//  HELPERS
// ═══════════════════════════════════════════
function populateFilters() {
  const pubOpts = publications.map(p => `<option value="${p.id}">${p.name}</option>`).join('');

  const ps = document.getElementById('co-pub');
  if (ps) ps.innerHTML = '<option value="">Todas as publicações</option>' + pubOpts;

  const ic = document.getElementById('int-company');
  if (ic) ic.innerHTML = '<option value="">Todas as empresas</option>' + [...companies].sort((a,b) => (a.fantasy_name||a.company_name).localeCompare(b.fantasy_name||b.company_name)).map(c => `<option value="${c.id}">${c.fantasy_name||c.company_name}</option>`).join('');

  const kp = document.getElementById('k-pub');
  if (kp) { const cur = kp.value; kp.innerHTML = '<option value="">Todas as publicações</option>' + publications.map(p => `<option value="${p.id}"${p.id===cur?' selected':''}>${p.short||p.name}</option>`).join(''); }

  const cp = document.getElementById('ct-pub-filter');
  if (cp) { const cur = cp.value; cp.innerHTML = '<option value="">Todas as publicações</option>' + publications.map(p => `<option value="${p.id}"${p.id===cur?' selected':''}>${p.name}</option>`).join(''); }

  const ap = document.getElementById('active-pub-sel');
  if (ap) {
    ap.innerHTML = '<option value="">Todas as publicações</option>' + pubOpts;
    if (activePubId && !publications.find(p => p.id === activePubId)) { activePubId = ''; localStorage.removeItem('crm-active-pub'); }
    ap.value = activePubId;
  }
  const cmpPub = document.getElementById('cm-pub');
  if (cmpPub) { const cur = cmpPub.value; cmpPub.innerHTML = '<option value="">Todas as publicações</option>' + pubOpts; cmpPub.value = cur; }
  const cmpUser = document.getElementById('cm-user');
  if (cmpUser) {
    const cur = cmpUser.value;
    const users = getUsers();
    cmpUser.innerHTML = '<option value="">Todos os vendedores</option>' + users.map(u => `<option value="${u.id}">${u.name || u.email}</option>`).join('');
    cmpUser.value = cur;
  }
  _syncActivePubUI();
}

function closeModal() { document.getElementById('ov').style.display = 'none'; document.getElementById('modal').className = 'modal' }
function closeOv(e) { if (e.target === document.getElementById('ov')) closeModal() }
function closeAll() { document.getElementById('ov').style.display = 'none'; document.getElementById('dov').style.display = 'none'; document.getElementById('stov').style.display = 'none'; document.getElementById('modal').className = 'modal'; currentDetailId = null }

// ═══════════════════════════════════════════
//  NAV — extended for new pages
// ═══════════════════════════════════════════
const _origNavTo = navTo;
// Override navTo to handle new pages
function navTo(pg) {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.nav-item').forEach(i => i.classList.remove('active'));
  document.getElementById('page-' + pg)?.classList.add('active');
  document.querySelector(`[data-page="${pg}"]`)?.classList.add('active');
  if (pg === 'dashboard') renderDashboard();
  else if (pg === 'kanban') renderKanban();
  else if (pg === 'companies') renderCompanies();
  else if (pg === 'interactions') renderInteractions();
  else if (pg === 'publications') renderPubs();
  else if (pg === 'admin') renderAdmin();
  else if (pg === 'contratos') renderContratos();
  else if (pg === 'comissoes') renderComissoes();
  else if (pg === 'email_bulk') { renderBulkList(); populateBulkPubFilter(); }
  else if (pg === 'config') loadConfig();
}

// ═══════════════════════════════════════════
//  CONFIG
// ═══════════════════════════════════════════
function getConfig() {
  return S.get('config') || { email_sig: '', meta_mensal: '', meta_anual: '' };
}
function saveConfig() {
  const cfg = {
    email_sig: document.getElementById('cfg-email-sig').value.trim(),
    meta_mensal: document.getElementById('cfg-meta-mensal').value.trim(),
    meta_anual: document.getElementById('cfg-meta-anual').value.trim(),
  };
  S.set('config', cfg);
  supa.from('config').upsert({ id: 1, ...cfg })
    .then(({ error }) => { if (error) console.error('[db] config', error.message); });
  toast('Configurações salvas!');
}
function loadConfig() {
  const cfg = getConfig();
  document.getElementById('cfg-email-sig').value = cfg.email_sig || '';
  document.getElementById('cfg-meta-mensal').value = cfg.meta_mensal || '';
  document.getElementById('cfg-meta-anual').value = cfg.meta_anual || '';
}

// ═══════════════════════════════════════════
//  CONTRATOS
// ═══════════════════════════════════════════
function renderContratos() {
  const q  = (document.getElementById('ct-search')?.value || '').toLowerCase();
  const pf = document.getElementById('ct-pub-filter')?.value || '';

  let data = contracts.filter(ct => {
    const co  = getCompany(ct.company_id);
    const pub = getPub(ct.publication_id);
    if (!co) return false;
    const txt = ((co.company_name || '') + ' ' + (co.fantasy_name || '') + ' ' + (pub?.name || '')).toLowerCase();
    return (!q || txt.includes(q)) && (!pf || ct.publication_id === pf);
  });

  const el = document.getElementById('contratos-list');
  if (!data.length) {
    el.innerHTML = '<div class="empty"><div class="empty-ico">📋</div><div class="empty-txt">Nenhum contrato cadastrado. Abra uma empresa e adicione contratos na aba Contratos.</div></div>';
    return;
  }
  el.innerHTML = `<table><thead><tr>
    <th>Empresa</th><th>Publicação</th><th>Formato / Edições</th>
    <th>Valor</th><th>Assinatura</th><th></th>
  </tr></thead><tbody>${data.map(ct => {
    const co  = getCompany(ct.company_id);
    const pub = getPub(ct.publication_id);
    const val = calcContractValue(ct);
    const fmtLabel = ct.ad_format ? (AD_FORMATS.find(f => f.key === ct.ad_format)?.label || ct.ad_format) : null;
    const edCount  = ct.editions?.length;
    const fmtCell  = fmtLabel || (edCount ? `${edCount} edição${edCount > 1 ? 'ões' : ''}` : '—');
    return `<tr>
      <td>
        <div class="td-name" style="cursor:pointer" onclick="openDetail('${co?.id}')">${co?.fantasy_name || co?.company_name || '—'}</div>
        <div class="td-sub">${co?.cnpj || ''}</div>
      </td>
      <td style="font-size:12px;color:var(--text2)">${pub?.type === 'anuario' ? '📚' : '📰'} ${pub?.name || '—'}</td>
      <td style="font-size:12px;color:var(--text2)">${fmtCell}</td>
      <td style="font-size:12px;color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(val)}</td>
      <td style="font-size:12px">${fmtDate(ct.signed_at)}</td>
      <td><div class="td-actions">
        <button class="btn btn-sm btn-gold" onclick="gerarContrato('${ct.id}','pdf')">📄 PDF</button>
        <button class="btn btn-xs btn-ghost" onclick="openContractModal('${ct.id}','${ct.company_id}')">✎</button>
        <button class="btn btn-xs btn-danger" onclick="delContract('${ct.id}','${ct.company_id}')">✕</button>
      </div></td>
    </tr>`;
  }).join('')}</tbody></table>`;
}

function gerarContrato(contractId) {
  const ct = getContract(contractId);
  if (!ct) { toast('Contrato não encontrado', 'err'); return; }
  const c   = getCompany(ct.company_id);   if (!c) { toast('Empresa não encontrada', 'err'); return; }
  const pub = getPub(ct.publication_id);
  const cos = contacts.filter(x => x.company_id === c.id);
  const co  = cos[0] || {};
  const today = new Date().toLocaleDateString('pt-BR', { day: '2-digit', month: 'long', year: 'numeric' });
  const num = `${new Date().getFullYear()}${String(contracts.findIndex(x => x.id === contractId) + 1).padStart(3, '0')}`;

  // Shared CSS for both templates
  const CSS = `
  *{margin:0;padding:0;box-sizing:border-box}
  body{font-family:Arial,Helvetica,sans-serif;font-size:9pt;color:#000;background:#fff;padding:20px 30px;max-width:780px;margin:0 auto}
  .header{display:flex;align-items:flex-start;gap:14px;border-bottom:2px solid #000;padding-bottom:10px;margin-bottom:8px}
  .logo-wrap{display:flex;align-items:center;gap:8px;flex-shrink:0}
  .logo-text strong{font-size:15pt;color:#1a3a6b;letter-spacing:1px;display:block;line-height:1}
  .logo-text small{font-size:7pt;color:#555;display:block;margin-top:2px;letter-spacing:0.5px}
  .co-details{flex:1;font-size:7.5pt;line-height:1.65;color:#333;padding-top:2px}
  .doc-info{text-align:right;flex-shrink:0;padding-top:2px}
  .doc-info strong{display:block;font-size:10.5pt;font-weight:bold;text-transform:uppercase;letter-spacing:0.5px}
  .doc-info em{display:block;font-style:normal;font-size:8.5pt;color:#333;margin-top:3px}
  .section{border:1px solid #000;margin-bottom:5px}
  .sec-title{background:#000;color:#fff;font-size:7.5pt;font-weight:bold;padding:2px 8px;letter-spacing:0.5px;text-transform:uppercase}
  .sec-body{padding:6px 8px}
  .fr{display:flex;gap:10px;margin-bottom:5px}.fr:last-child{margin-bottom:0}
  .f{flex:1;min-width:0}.f.w2{flex:2}.f.w3{flex:3}
  .fl{font-size:7pt;color:#444;margin-bottom:2px;text-transform:uppercase;letter-spacing:0.3px}
  .fv{border-bottom:1px solid #000;min-height:15px;font-size:9pt;padding-bottom:1px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
  .fmt-row{display:flex;flex-wrap:wrap;gap:5px 16px;align-items:center;padding:6px 8px}
  .fi{display:flex;align-items:center;gap:4px;font-size:8.5pt;white-space:nowrap}
  .chk{width:12px;height:12px;border:1.5px solid #000;display:inline-flex;align-items:center;justify-content:center;font-size:9pt;flex-shrink:0;font-weight:bold;line-height:1}
  .vp{display:grid;grid-template-columns:1fr 1fr}
  .vpc{border-right:1px solid #000;padding:6px 8px}.vpc:last-child{border-right:none}
  .vpl{font-size:7.5pt;font-weight:bold;text-transform:uppercase;letter-spacing:0.3px}
  .vpv{border-bottom:1px solid #000;min-height:14px;font-size:9pt;padding-bottom:1px;margin:2px 0 6px}
  .al{display:flex;flex-wrap:wrap;gap:6px 14px;margin-bottom:5px}.al:last-child{margin-bottom:0}
  .sig-grid{display:grid;grid-template-columns:1fr 1fr;gap:48px;margin-top:14px}
  .sig{text-align:center}
  .sig-line{border-top:1px solid #000;margin-top:40px;padding-top:4px}
  .sig-lbl{font-size:7.5pt;font-weight:bold;text-transform:uppercase;letter-spacing:0.3px}
  .date-row{text-align:right;font-size:8.5pt;margin-top:8px}
  .pub-banner{display:flex;align-items:stretch;border:2px solid #000;margin-bottom:10px}
  .pub-banner-title{flex:1;padding:8px 14px;border-right:2px solid #000}
  .pub-banner-title h1{font-size:17pt;font-weight:900;letter-spacing:1px;line-height:1.1;text-transform:uppercase;color:#000}
  .pub-banner-title small{display:block;font-size:7pt;color:#555;letter-spacing:1.5px;text-transform:uppercase;margin-top:4px;border-top:1px solid #ccc;padding-top:4px}
  .pub-banner-right{display:flex;align-items:center;gap:10px;padding:8px 14px;flex-shrink:0}
  .pub-banner-co{font-size:7pt;line-height:1.7;color:#333}
  .ed-table{width:100%;border-collapse:collapse;font-size:8.5pt}
  .ed-table th{background:#000;color:#fff;padding:3px 6px;font-size:7.5pt;text-transform:uppercase;letter-spacing:0.3px;text-align:left}
  .ed-table td{border-bottom:1px solid #ccc;padding:4px 6px;vertical-align:middle}
  .ed-table tr:last-child td{border-bottom:1px solid #000;font-weight:bold}
  .print-btn{text-align:center;margin-top:16px}
  .sec-body ul,.sec-body ol{padding-left:16px;margin:4px 0}
  .sec-body li{margin-bottom:2px}
  @media print{body{padding:10px 20px}.print-btn{display:none}}`;

  // Shared PUBLIC logo SVG
  const LOGO_IMG = `<img src="data:image/jpeg;base64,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" style="height:42px;object-fit:contain">`;

  const PUBLIC_CO_BLOCK = `Eidicleide Antunes de Farias Editora Epp<br>
    CNPJ: 07.775.733/0001-47 &nbsp;&middot;&nbsp; Insc. Estadual: 117.236.086.118<br>
    Rua Lucerna, 354 - CEP 02348-000 - São Paulo/SP<br>
    Fone: 11 3294 0051 / 3294 0052<br>
    www.publicbrasil.com.br &nbsp;&middot;&nbsp; gilberto@publicbrasil.com.br`;

  // Header completo (com dados da Public) — usado pela revista e pelo anuário sem banner
  const headerBlock = `
<div class="header">
  <div class="logo-wrap">${LOGO_IMG}</div>
  <div class="co-details">${PUBLIC_CO_BLOCK}</div>
  <div class="doc-info" style="text-align:center">
    <strong style="font-size:11pt;text-transform:uppercase;letter-spacing:0.8px">Autorização de Publicidade</strong>
    <em style="font-style:normal;display:block;font-size:9pt;margin-top:3px"><strong>Nº ${num}</strong></em>
    <em style="font-style:normal;display:block;font-size:7.5pt;color:#555;margin-top:1px">${today}</em>
  </div>
</div>`;
  // Header slim: sem logo (já está no banner), título centralizado, nº + data à direita
  const headerSlimBlock = `
<div style="display:flex;align-items:center;border-bottom:2px solid #000;padding-bottom:10px;margin-bottom:10px">
  <div style="width:120px"></div>
  <div style="flex:1;text-align:center">
    <div style="font-size:13pt;font-weight:900;text-transform:uppercase;letter-spacing:1.5px;line-height:1.1">Autorização de Publicidade</div>
  </div>
  <div style="width:120px;text-align:right;font-size:8.5pt;color:#333;line-height:1.7">
    <div><strong style="font-size:10pt">Nº ${num}</strong></div>
    <div>${today}</div>
  </div>
</div>`;

  const infoComercialBlock = `
<div class="section">
  <div class="sec-title">Informações Comerciais</div>
  <div class="sec-body">
    <div class="fr">
      <div class="f w3"><div class="fl">Contato Comercial</div><div class="fv">${co.name || ''}</div></div>
      <div class="f w2"><div class="fl">Cargo</div><div class="fv">${co.role || ''}</div></div>
    </div>
    <div class="fr">
      <div class="f"><div class="fl">Fone</div><div class="fv">${co.phone || co.whatsapp || ''}</div></div>
      <div class="f w2"><div class="fl">E-Mail</div><div class="fv">${co.email || ''}</div></div>
    </div>
  </div>
</div>`;

  const dadosFaturBlock = `
<div class="section">
  <div class="sec-title">Dados para Faturamento</div>
  <div class="sec-body">
    <div class="fr">
      <div class="f w3"><div class="fl">Razão Social</div><div class="fv">${c.company_name || ''}</div></div>
      <div class="f w2"><div class="fl">Nome para Índice</div><div class="fv">${c.fantasy_name || ''}</div></div>
    </div>
    <div class="fr">
      <div class="f"><div class="fl">CNPJ</div><div class="fv">${c.cnpj || ''}</div></div>
      <div class="f"><div class="fl">Insc. Est.</div><div class="fv">${c.state_reg || ''}</div></div>
      <div class="f"><div class="fl">CEP</div><div class="fv">${c.cep || ''}</div></div>
    </div>
    <div class="fr">
      <div class="f w3"><div class="fl">Endereço</div><div class="fv">${c.address || ''}</div></div>
      <div class="f w2"><div class="fl">Bairro</div><div class="fv">${c.bairro || ''}</div></div>
    </div>
    <div class="fr">
      <div class="f w2"><div class="fl">Cidade / UF</div><div class="fv">${[c.city, c.state].filter(Boolean).join(' / ') || ''}</div></div>
      <div class="f w2"><div class="fl">Contato Financeiro</div><div class="fv">${co.name || ''}</div></div>
      <div class="f w2"><div class="fl">E-Mail Faturamento</div><div class="fv">${co.email || ''}</div></div>
    </div>
  </div>
</div>`;

  const chkVal = v => v ? '&#10003;' : '&nbsp;';

  const anuncioBlock = `
<div class="section">
  <div class="sec-title">Anúncio</div>
  <div class="sec-body" style="padding:5px 8px">
    <div class="al">
      <div class="fi"><div class="chk">${chkVal(ct.ad_produced_by === 'public')}</div> Produzido pela Public Brasil</div>
      <div class="fi"><div class="chk">${chkVal(ct.ad_produced_by === 'cliente')}</div> Produzido pelo cliente</div>
      <div class="fi"><div class="chk">${chkVal(ct.ad_has_agency === true)}</div> Com agência</div>
    </div>
    <div class="al">
      <div class="fi"><div class="chk">${chkVal(ct.ad_has_agency === false)}</div> Sem agência</div>
      <div class="fi"><div class="chk">${chkVal(ct.ad_agency_cost === false)}</div> Sem custo para a Public Brasil</div>
      <div class="fi"><div class="chk">${chkVal(ct.ad_agency_cost === true)}</div> Com custo para a Public Brasil</div>
    </div>
  </div>
</div>`;

  const obsBlock = ct.notes ? `
<div class="section">
  <div class="sec-title">Observações</div>
  <div class="sec-body" style="font-size:8.5pt;line-height:1.7;min-height:32px">${ct.notes}</div>
</div>` : '';

  const _renderSpecPdf = (spec) => {
    if (!spec) return '';
    let blocks; try { blocks = JSON.parse(spec); } catch { return `<div style="font-size:8.5pt;line-height:1.7">${spec}</div>`; }
    if (!blocks.length) return '';
    return blocks.map(b => {
      const ttl = b.title ? `<div style="font-weight:bold;font-size:8pt;margin-bottom:3px">${b.title}</div>` : '';
      if (b.type === 'bullets' && b.items?.length) return `<div style="margin-bottom:7px">${ttl}<ul style="padding-left:16px;margin:2px 0">${b.items.filter(Boolean).map(i=>`<li>${i}</li>`).join('')}</ul></div>`;
      return `<div style="margin-bottom:7px">${ttl}<div style="padding-left:4px">${b.content||''}</div></div>`;
    }).join('');
  };
  const _specPdfHtml = _renderSpecPdf(ct.spec_text);
  const especBlock = _specPdfHtml ? `
<div class="section">
  <div class="sec-title">Especificação Técnica do Anúncio</div>
  <div class="sec-body" style="font-size:8.5pt;line-height:1.7;min-height:48px">${_specPdfHtml}</div>
</div>` : '';

  const sigBlock = `
<div class="sig-grid">
  <div class="sig">
    <div class="sig-line"></div>
    <div class="sig-lbl">Assinatura do Gerente</div>
    <div style="margin-top:8px"><div class="fl">Nome</div><div class="fv" style="border-bottom:1px solid #000;min-height:14px">&nbsp;</div></div>
  </div>
  <div class="sig">
    <div class="sig-line"></div>
    <div class="sig-lbl">Assinatura do Responsável</div>
    <div style="margin-top:8px"><div class="fl">Nome</div><div class="fv" style="border-bottom:1px solid #000;min-height:14px">${c.company_name}</div></div>
    <div style="margin-top:5px"><div class="fl">Cargo</div><div class="fv" style="border-bottom:1px solid #000;min-height:14px">${co.role || ''}</div></div>
  </div>
</div>
<div class="date-row">Data: &nbsp;&nbsp;______ / ______ / __________</div>
<div class="print-btn">
  <button onclick="window.print()" style="background:#1a3a6b;color:#fff;border:none;padding:10px 28px;border-radius:6px;font-size:13px;font-weight:600;cursor:pointer">🖨 Imprimir / Salvar PDF</button>
</div>`;

  let html;

  // ── ANUÁRIO template ──────────────────────────────────────
  if (!pub || pub.type === 'anuario') {
    const parts = (pub?.name || '').split(' ');
    const yearIdx = parts.findIndex(w => /^\d{4}$/.test(w));
    let titleHtml = pub?.name || '';
    if (yearIdx >= 0) {
      const before = parts.slice(0, yearIdx).join(' ');
      const year   = parts[yearIdx];
      const after  = parts.slice(yearIdx + 1).join(' ');
      titleHtml = `${before}${after ? ` <span style="font-weight:400">${after}</span>` : ''} <span style="color:#1a3a6b">${year}</span>`;
    }
    const subtitle = 'Brazilian Mining Yearbook &nbsp;|&nbsp; Anuario Minero Brasileño';
    const bannerBlock = pub ? `
<div class="pub-banner">
  <div class="pub-banner-title">
    <h1>${titleHtml}</h1>
    <small>${subtitle}</small>
  </div>
  <div class="pub-banner-right">
    ${LOGO_IMG}
    <div class="pub-banner-co">
      Eidicleide Antunes de Farias Editora Epp<br>
      CNPJ: 07.775.733/0001-47 &nbsp;·&nbsp; Insc. Est.: 117.236.086.118<br>
      Rua Lucerna, 354 - CEP 02348-000 - São Paulo/SP<br>
      Fone: 11 3294 0051 / 3294 0052 &nbsp;·&nbsp; gilberto@publicbrasil.com.br
    </div>
  </div>
</div>` : '';

    const formatBlock = `
<div class="section">
  <div class="sec-title">Espaço / Formato</div>
  <div class="fmt-row">
    ${AD_FORMATS.map(f => `<div class="fi"><div class="chk">${chkVal(ct.ad_format === f.key)}</div> ${f.label}</div>`).join('')}
  </div>
</div>`;

    const valorBlock = `
<div class="section">
  <div class="sec-title">Valor / Pagamento</div>
  <div class="vp">
    <div class="vpc">
      <div class="vpl">Tabela</div><div class="vpv">${ct.price_table ? fmtMoney(ct.price_table) : '&nbsp;'}</div>
      <div class="vpl">Bruto</div><div class="vpv">${ct.price_gross ? fmtMoney(ct.price_gross) : '&nbsp;'}</div>
      <div class="vpl">Líquido</div><div class="vpv">${ct.price_net ? fmtMoney(ct.price_net) : '&nbsp;'}</div>
    </div>
    <div class="vpc">
      <div class="vpl">Quantidade de parcelas</div><div class="vpv">${ct.installments || '&nbsp;'}</div>
      <div class="vpl">Valor das parcelas: R$</div><div class="vpv">${ct.installments && ct.price_net ? fmtMoney(ct.price_net / ct.installments) : '&nbsp;'}</div>
      <div class="vpl">Data de vencimento</div><div class="vpv">${ct.due_date || '&nbsp;'}</div>
    </div>
  </div>
</div>`;

    html = `<!DOCTYPE html><html lang="pt-BR"><head><meta charset="UTF-8"><title>Autorização ${num}</title>
<style>${CSS}</style></head><body>
${bannerBlock}${headerSlimBlock}${infoComercialBlock}${dadosFaturBlock}${formatBlock}${valorBlock}${obsBlock}${anuncioBlock}${especBlock}${sigBlock}
</body></html>`;

  } else {
    // ── REVISTA template ──────────────────────────────────────
    const edRows = (ct.editions || []).map(e => `<tr>
      <td>${e.edition_num || ''}</td>
      <td>${e.space || ''}</td>
      <td style="text-align:right">${e.price_gross ? fmtMoney(e.price_gross) : ''}</td>
      <td style="text-align:right">${e.price_net ? fmtMoney(e.price_net) : ''}</td>
    </tr>`).join('');

    // Add empty rows to fill up to at least 6 rows
    const emptyCount = Math.max(0, 6 - (ct.editions?.length || 0));
    const emptyRows  = Array(emptyCount).fill('<tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>').join('');

    const totalEd = (ct.editions || []).reduce((s, e) => s + (parseFloat(e.price_net || e.price_gross) || 0), 0);

    const edicoesBlock = `
<div class="section">
  <div class="sec-title">Edições</div>
  <div class="sec-body" style="padding:0">
    <table class="ed-table">
      <thead><tr>
        <th style="width:20%">Edição Nº</th>
        <th style="width:30%">Espaço / Formato</th>
        <th style="width:25%;text-align:right">Valor Bruto</th>
        <th style="width:25%;text-align:right">Valor Negociado</th>
      </tr></thead>
      <tbody>
        ${edRows}${emptyRows}
        <tr>
          <td colspan="2" style="font-weight:bold;text-align:right;padding-right:8px">TOTAL</td>
          <td></td>
          <td style="text-align:right;font-weight:bold">${fmtMoney(totalEd)}</td>
        </tr>
      </tbody>
    </table>
  </div>
</div>`;

    const pagBlock = `
<div class="section">
  <div class="sec-title">Pagamento</div>
  <div class="vp">
    <div class="vpc">
      <div class="vpl">${ct.ad_has_agency ? 'Com Agência' : 'Sem Agência'}</div><div class="vpv">&nbsp;</div>
      <div class="vpl">Valor Líquido</div><div class="vpv">${ct.price_net ? fmtMoney(ct.price_net) : '&nbsp;'}</div>
    </div>
    <div class="vpc">
      <div class="vpl">Condições / Vencimento</div><div class="vpv">${ct.due_date || '&nbsp;'}</div>
    </div>
  </div>
</div>`;

    html = `<!DOCTYPE html><html lang="pt-BR"><head><meta charset="UTF-8"><title>Autorização ${num}</title>
<style>${CSS}</style></head><body>
${headerBlock}${infoComercialBlock}${dadosFaturBlock}${edicoesBlock}${obsBlock}${pagBlock}${anuncioBlock}${especBlock}${sigBlock}
</body></html>`;
  }

  const w = window.open('', '_blank', 'width=860,height=920');
  w.document.write(html); w.document.close();
}

// ── WORD DOCX via docx.js CDN ─────────────────────────────────────
function gerarContratoWord(c, cfg, cos, pubs, formats, totalVal, today, num) {
  // Load docx library dynamically then generate
  if (window.docx) { _buildDocx(c, cfg, cos, pubs, formats, totalVal, today, num); return; }
  toast('Carregando biblioteca Word…');
  const script = document.createElement('script');
  script.src = 'https://cdn.jsdelivr.net/npm/docx@8.5.0/build/index.js';
  script.onload = () => { _buildDocx(c, cfg, cos, pubs, formats, totalVal, today, num) };
  script.onerror = () => toast('Erro ao carregar biblioteca Word', 'err');
  document.head.appendChild(script);
}

function _buildDocx(c, cfg, cos, pubs, formats, totalVal, today, num) {
  const { Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell,
    AlignmentType, WidthType, BorderStyle, ShadingType,
    VerticalAlign } = window.docx;

  const GOLD = 'C9A84C';
  const brd = { style: BorderStyle.SINGLE, size: 1, color: 'D4B86A' };
  const borders = { top: brd, bottom: brd, left: brd, right: brd };
  const noBorder = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' };
  const noBorders = { top: noBorder, bottom: noBorder, left: noBorder, right: noBorder };
  const cellMarg = { top: 80, bottom: 80, left: 120, right: 120 };
  const W = 9026; // A4 content width (1 inch margins)

  function hdr(text) { return new Paragraph({ children: [new TextRun({ text, bold: true, size: 26, color: GOLD, font: 'Arial' })], spacing: { before: 280, after: 120 }, border: { bottom: { style: BorderStyle.SINGLE, size: 4, color: GOLD, space: 2 } } }) }
  function lbl(text) { return new TextRun({ text: text + '\n', size: 18, color: '888888', font: 'Arial' }) }
  function val(text) { return new TextRun({ text: (text || '—') + '\n', size: 22, font: 'Arial' }) }
  function infoRow(pairs) {
    return new Table({ width: { size: W, type: WidthType.DXA }, columnWidths: [W / 2, W / 2], borders: { insideH: noBorder, insideV: noBorder, top: noBorder, bottom: noBorder, left: noBorder, right: noBorder }, rows: [new TableRow({ children: pairs.map(([l, v2]) => new TableCell({ borders: noBorders, margins: cellMarg, width: { size: W / 2, type: WidthType.DXA }, children: [new Paragraph({ children: [lbl(l), val(v2)] })] })) })] })
  }
  function space(n = 1) { return new Paragraph({ children: [new TextRun('')], spacing: { after: n * 80 } }) }

  // Header table: company name left, doc number right
  const headerTable = new Table({
    width: { size: W, type: WidthType.DXA }, columnWidths: [W * 0.65, W * 0.35], borders: { insideH: noBorder, insideV: noBorder, top: noBorder, bottom: { style: BorderStyle.SINGLE, size: 8, color: GOLD }, left: noBorder, right: noBorder }, rows: [new TableRow({
      children: [
        new TableCell({
          borders: { ...noBorders, bottom: { style: BorderStyle.SINGLE, size: 8, color: GOLD } }, margins: cellMarg, width: { size: Math.round(W * 0.65), type: WidthType.DXA }, children: [
            new Paragraph({ children: [new TextRun({ text: cfg.name || 'DGS Representações', bold: true, size: 32, color: GOLD, font: 'Arial' })] }),
            new Paragraph({ children: [new TextRun({ text: cfg.addr || '', size: 18, color: '666666', font: 'Arial' })] }),
            new Paragraph({ children: [new TextRun({ text: [cfg.tel, cfg.email].filter(Boolean).join(' · '), size: 18, color: '666666', font: 'Arial' })] }),
            ...(cfg.cnpj ? [new Paragraph({ children: [new TextRun({ text: 'CNPJ: ' + cfg.cnpj, size: 18, color: '666666', font: 'Arial' })] })] : []),
          ]
        }),
        new TableCell({
          borders: { ...noBorders, bottom: { style: BorderStyle.SINGLE, size: 8, color: GOLD } }, margins: { ...cellMarg, left: 240 }, width: { size: Math.round(W * 0.35), type: WidthType.DXA }, verticalAlign: VerticalAlign.BOTTOM, children: [
            new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ text: 'Ordem de Publicidade', bold: true, size: 24, font: 'Arial' })] }),
            new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ text: 'Nº ' + num, size: 22, color: GOLD, font: 'Arial' })] }),
            new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ text: today, size: 20, color: '666666', font: 'Arial' })] }),
          ]
        }),
      ]
    })]
  });

  // Formats table
  const fmtRows = [
    new TableRow({
      children: [
        new TableCell({ shading: { fill: 'F8F4EA', type: ShadingType.CLEAR }, borders, margins: cellMarg, width: { size: Math.round(W * 0.3), type: WidthType.DXA }, children: [new Paragraph({ children: [new TextRun({ text: 'Formato', bold: true, size: 18, color: '666666', font: 'Arial' })] })] }),
        new TableCell({ shading: { fill: 'F8F4EA', type: ShadingType.CLEAR }, borders, margins: cellMarg, width: { size: Math.round(W * 0.5), type: WidthType.DXA }, children: [new Paragraph({ children: [new TextRun({ text: 'Publicação', bold: true, size: 18, color: '666666', font: 'Arial' })] })] }),
        new TableCell({ shading: { fill: 'F8F4EA', type: ShadingType.CLEAR }, borders, margins: cellMarg, width: { size: Math.round(W * 0.2), type: WidthType.DXA }, children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ text: 'Valor', bold: true, size: 18, color: '666666', font: 'Arial' })] })] }),
      ]
    }),
    ...(formats.length ? formats.map(f => new TableRow({
      children: [
        new TableCell({ borders, margins: cellMarg, width: { size: Math.round(W * 0.3), type: WidthType.DXA }, children: [new Paragraph({ children: [new TextRun({ text: f.label, size: 22, font: 'Arial' })] })] }),
        new TableCell({ borders, margins: cellMarg, width: { size: Math.round(W * 0.5), type: WidthType.DXA }, children: [new Paragraph({ children: [new TextRun({ text: pubs.map(p => p.name).join(', ') || '—', size: 22, font: 'Arial' })] })] }),
        new TableCell({ borders, margins: cellMarg, width: { size: Math.round(W * 0.2), type: WidthType.DXA }, children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ text: fmtMoney(c.ad_formats[f.key].price || 0), size: 22, font: 'Arial' })] })] }),
      ]
    })) : [new TableRow({ children: [new TableCell({ borders, margins: cellMarg, columnSpan: 3, width: { size: W, type: WidthType.DXA }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: 'Nenhum formato selecionado', size: 20, color: '999999', font: 'Arial' })] })] })] })]),
    new TableRow({
      children: [
        new TableCell({ shading: { fill: 'F8F4EA', type: ShadingType.CLEAR }, borders, margins: cellMarg, columnSpan: 2, width: { size: Math.round(W * 0.8), type: WidthType.DXA }, children: [new Paragraph({ children: [new TextRun({ text: 'TOTAL', bold: true, size: 22, font: 'Arial' })] })] }),
        new TableCell({ shading: { fill: 'F8F4EA', type: ShadingType.CLEAR }, borders, margins: cellMarg, width: { size: Math.round(W * 0.2), type: WidthType.DXA }, children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ text: fmtMoney(totalVal), bold: true, size: 22, font: 'Arial' })] })] }),
      ]
    }),
  ];

  // Signature table
  const sigTable = new Table({
    width: { size: W, type: WidthType.DXA }, columnWidths: [Math.round(W / 2 - 400), Math.round(W / 2 - 400)], borders: { insideH: noBorder, insideV: noBorder, top: noBorder, bottom: noBorder, left: noBorder, right: noBorder }, rows: [new TableRow({
      children: [
        new TableCell({
          borders: noBorders, margins: { ...cellMarg, top: 400 }, width: { size: Math.round(W / 2 - 400), type: WidthType.DXA }, children: [
            new Paragraph({ alignment: AlignmentType.CENTER, border: { top: { style: BorderStyle.SINGLE, size: 4, color: '333333', space: 6 } }, children: [new TextRun({ text: c.company_name, bold: true, size: 22, font: 'Arial' })] }),
            new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: 'Anunciante — ' + (cos[0]?.name || 'Responsável'), size: 18, color: '666666', font: 'Arial' })] }),
          ]
        }),
        new TableCell({
          borders: noBorders, margins: { ...cellMarg, top: 400 }, width: { size: Math.round(W / 2 - 400), type: WidthType.DXA }, children: [
            new Paragraph({ alignment: AlignmentType.CENTER, border: { top: { style: BorderStyle.SINGLE, size: 4, color: '333333', space: 6 } }, children: [new TextRun({ text: cfg.sign || cfg.rep || 'Douglas', bold: true, size: 22, font: 'Arial' })] }),
            new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: 'Representante Comercial — ' + (cfg.name || 'DGS Representações'), size: 18, color: '666666', font: 'Arial' })] }),
          ]
        }),
      ]
    })]
  });

  const children = [
    headerTable, space(2),
    hdr('Dados do Anunciante'), space(),
    infoRow([['Razão Social', c.company_name], ['Nome Fantasia', c.fantasy_name || '—']]), space(0.5),
    infoRow([['CNPJ', c.cnpj || '—'], ['Insc. Estadual', c.state_reg || '—']]), space(0.5),
    infoRow([['Endereço', c.address || '—'], ['Cidade / UF', [c.city, c.state].filter(Boolean).join(' / ') || '—']]), space(2),
  ];

  if (cos.length) {
    children.push(hdr('Contato Responsável'), space());
    children.push(infoRow([['Nome', cos[0].name], ['Cargo', cos[0].role || '—']]), space(0.5));
    children.push(infoRow([['Telefone', cos[0].phone || cos[0].whatsapp || '—'], ['E-mail', cos[0].email || '—']]), space(2));
  }

  children.push(hdr('Publicações e Formatos'), space());
  if (pubs.length) children.push(new Paragraph({ children: [new TextRun({ text: 'Publicações: ' + pubs.map(p => p.name).join(', '), size: 20, font: 'Arial' })], spacing: { after: 120 } }));
  children.push(new Table({ width: { size: W, type: WidthType.DXA }, columnWidths: [Math.round(W * 0.3), Math.round(W * 0.5), Math.round(W * 0.2)], rows: fmtRows }), space(2));

  children.push(hdr('Condições'), space());
  children.push(new Paragraph({ children: [new TextRun({ text: cfg.contract_text || 'O presente instrumento tem por objeto a veiculação de material publicitário nas publicações indicadas acima, nas condições estabelecidas neste documento.', size: 20, font: 'Arial' })], spacing: { after: 120 }, border: { left: { style: BorderStyle.SINGLE, size: 12, color: GOLD, space: 10 } }, indent: { left: 240 } }));
  if (c.notes) children.push(new Paragraph({ children: [new TextRun({ text: 'Observações: ' + c.notes, size: 20, italics: true, font: 'Arial' })], spacing: { after: 120 } }));
  children.push(space(4), sigTable, space(2));
  children.push(new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: [cfg.name || 'DGS Representações', cfg.addr, cfg.tel, cfg.email].filter(Boolean).join(' · '), size: 16, color: '999999', font: 'Arial' })], border: { top: { style: BorderStyle.SINGLE, size: 4, color: 'DDDDDD', space: 6 } } }));

  const doc = new Document({ sections: [{ properties: { page: { size: { width: 11906, height: 16838 }, margin: { top: 1080, right: 1080, bottom: 1080, left: 1080 } } }, children }] });
  Packer.toBlob(doc).then(blob => {
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url; a.download = `Contrato_${num}_${(c.fantasy_name || c.company_name).replace(/\s+/g, '_')}.docx`;
    a.click(); URL.revokeObjectURL(url);
    toast('Word gerado e baixado!');
  }).catch(e => { console.error(e); toast('Erro ao gerar Word: ' + e.message, 'err') });
}

// ═══════════════════════════════════════════
//  COMISSÕES
// ═══════════════════════════════════════════
function renderComissoes() {
  const mf = document.getElementById('cm-month')?.value || '';
  const uf = document.getElementById('cm-user')?.value || '';
  const pf = document.getElementById('cm-pub')?.value || '';

  let cts = contracts.filter(ct => ct.commission_value || ct.commission_pct);
  if (pf) cts = cts.filter(ct => ct.publication_id === pf);
  if (uf) cts = cts.filter(ct => ct.created_by === uf);
  if (mf) {
    const [year, month] = mf.split('-').map(Number);
    cts = cts.filter(ct => {
      if (!ct.signed_at) return false;
      const d = new Date(ct.signed_at + 'T00:00:00');
      return d.getFullYear() === year && d.getMonth() + 1 === month;
    });
  }

  const totalComm = cts.reduce((s, ct) => s + (parseFloat(ct.commission_value) || 0), 0);
  const paidComm  = cts.filter(ct => ct.commission_paid).reduce((s, ct) => s + (parseFloat(ct.commission_value) || 0), 0);
  const pendingComm = totalComm - paidComm;
  const now = new Date();
  const thisMonComm = contracts.filter(ct => {
    if (!ct.signed_at || !ct.commission_value) return false;
    const d = new Date(ct.signed_at + 'T00:00:00');
    return d.getFullYear() === now.getFullYear() && d.getMonth() === now.getMonth();
  }).reduce((s, ct) => s + (parseFloat(ct.commission_value) || 0), 0);

  const statsEl = document.getElementById('cm-stats');
  if (statsEl) statsEl.innerHTML = `
    <div class="stat-card" data-accent="gold"><div class="stat-icon">💰</div><div class="stat-label">Total no Período</div><div class="stat-value" style="color:var(--gold);font-size:20px;font-weight:400">${fmtMoney(totalComm)}</div><div class="stat-sub">${cts.length} contrato${cts.length !== 1 ? 's' : ''}</div></div>
    <div class="stat-card" data-accent="teal"><div class="stat-icon">📅</div><div class="stat-label">Comissão Este Mês</div><div class="stat-value" style="color:var(--teal);font-size:20px;font-weight:400">${fmtMoney(thisMonComm)}</div><div class="stat-sub">mês atual</div></div>
    <div class="stat-card" data-accent="green"><div class="stat-icon">✓</div><div class="stat-label">Recebido</div><div class="stat-value" style="color:var(--green);font-size:20px;font-weight:400">${fmtMoney(paidComm)}</div><div class="stat-sub">comissão paga</div></div>
    <div class="stat-card" data-accent="amber"><div class="stat-icon">⏳</div><div class="stat-label">Pendente</div><div class="stat-value" style="color:var(--amber);font-size:20px;font-weight:400">${fmtMoney(pendingComm)}</div><div class="stat-sub">aguardando pagamento</div></div>`;

  const el = document.getElementById('cm-list');
  if (!el) return;
  if (!cts.length) {
    el.innerHTML = '<div class="empty"><div class="empty-ico">💰</div><div class="empty-txt">Nenhuma comissão registrada. Abra um contrato e preencha o campo % Comissão.</div></div>';
    return;
  }

  const byMonth = {};
  [...cts].sort((a, b) => (b.signed_at || '').localeCompare(a.signed_at || '')).forEach(ct => {
    const key = ct.signed_at ? ct.signed_at.slice(0, 7) : 'sem-data';
    if (!byMonth[key]) byMonth[key] = [];
    byMonth[key].push(ct);
  });

  el.innerHTML = Object.entries(byMonth).map(([month, mCts]) => {
    const mTotal = mCts.reduce((s, ct) => s + (parseFloat(ct.commission_value) || 0), 0);
    const mPaid  = mCts.filter(ct => ct.commission_paid).reduce((s, ct) => s + (parseFloat(ct.commission_value) || 0), 0);
    const mPend  = mTotal - mPaid;
    const label  = month === 'sem-data' ? 'Sem data' :
      new Date(month + '-01T00:00:00').toLocaleDateString('pt-BR', { month: 'long', year: 'numeric' });
    return `
      <div class="cm-group">
        <div class="cm-group-hdr">
          <span class="cm-group-label">${label.charAt(0).toUpperCase() + label.slice(1)}</span>
          <div class="cm-group-totals">
            <span>${mCts.length} contrato${mCts.length !== 1 ? 's' : ''}</span>
            <span style="color:var(--gold2)">Total: ${fmtMoney(mTotal)}</span>
            ${mPaid > 0 ? `<span style="color:var(--green)">Pago: ${fmtMoney(mPaid)}</span>` : ''}
            ${mPend > 0 ? `<span style="color:var(--amber)">Pendente: ${fmtMoney(mPend)}</span>` : ''}
          </div>
        </div>
        <div class="table-wrap">
        <table><thead><tr>
          <th>Empresa</th><th>Publicação</th><th>Valor Líquido</th><th>%</th><th>Comissão</th><th>Assinatura</th><th>Status</th><th></th>
        </tr></thead><tbody>
          ${mCts.map(ct => {
            const co  = getCompany(ct.company_id);
            const pub = getPub(ct.publication_id);
            const net = calcContractValue(ct);
            const paid = ct.commission_paid;
            return `<tr>
              <td><div class="td-name" style="cursor:pointer" onclick="openDetail('${co?.id}')">${co?.fantasy_name || co?.company_name || '—'}</div></td>
              <td style="font-size:12px;color:var(--text2)">${pub?.short || pub?.name || '—'}</td>
              <td style="font-family:'Geist Mono',monospace;font-size:12px;color:var(--text2)">${fmtMoney(net)}</td>
              <td style="font-size:12px;color:var(--text2)">${ct.commission_pct ? ct.commission_pct + '%' : '—'}</td>
              <td style="font-family:'Geist Mono',monospace;font-size:12px;color:var(--gold2);font-weight:600">${fmtMoney(ct.commission_value)}</td>
              <td style="font-size:12px">${fmtDate(ct.signed_at)}</td>
              <td>${paid
                ? `<span class="badge badge-green" style="font-size:10px"><span class="dot"></span>Pago${ct.commission_paid_at ? ' · ' + fmtDate(ct.commission_paid_at) : ''}</span>`
                : `<span class="badge badge-amber" style="font-size:10px"><span class="dot"></span>Pendente</span>`}</td>
              <td><div class="td-actions">
                ${!paid ? `<button class="btn btn-xs btn-gold" onclick="markCommissionPaid('${ct.id}')">✓ Pago</button>` : `<button class="btn btn-xs btn-ghost" onclick="markCommissionUnpaid('${ct.id}')">↩ Desfazer</button>`}
                <button class="btn btn-xs btn-ghost" onclick="openContractModal('${ct.id}','${ct.company_id}')">✎</button>
              </div></td>
            </tr>`;
          }).join('')}
        </tbody></table>
        </div>
      </div>`;
  }).join('');
}

function markCommissionPaid(id) {
  const ct = getContract(id);
  if (!ct) return;
  Object.assign(ct, { commission_paid: true, commission_paid_at: new Date().toISOString().split('T')[0] });
  dbWrite('contracts', ct, true);
  saveContracts(contracts);
  toast('Comissão marcada como paga!');
  renderComissoes();
}

function markCommissionUnpaid(id) {
  const ct = getContract(id);
  if (!ct) return;
  Object.assign(ct, { commission_paid: false, commission_paid_at: null });
  dbWrite('contracts', ct, true);
  saveContracts(contracts);
  toast('Marcado como pendente.');
  renderComissoes();
}

// ═══════════════════════════════════════════
//  EMAIL EM MASSA — lista para copiar/colar
// ═══════════════════════════════════════════
function populateBulkPubFilter() {
  const el = document.getElementById('bulk-pub');
  if (el) el.innerHTML = '<option value="">Todas</option>' + publications.map(p => `<option value="${p.id}">${p.name}</option>`).join('');
}
function renderBulkList() {
  const sf = document.getElementById('bulk-status')?.value || '';
  const pf = document.getElementById('bulk-pub')?.value || '';
  const list = companies.filter(c => (!sf || c.status === sf) && (!pf || contracts.some(ct => ct.company_id === c.id && ct.publication_id === pf)));
  const el = document.getElementById('bulk-list');
  if (!list.length) { el.innerHTML = '<div style="color:var(--text3);font-size:12px;padding:8px 0">Nenhuma empresa encontrada</div>'; return }
  const withEmail = list.filter(c => contacts.some(ct => ct.company_id === c.id && ct.email));
  const noEmail = list.filter(c => !contacts.some(ct => ct.company_id === c.id && ct.email));
  el.innerHTML = `
    <div style="font-size:11px;margin-bottom:8px">
      <span style="color:var(--green)">✓ ${withEmail.length} com e-mail</span>
      ${noEmail.length ? `<span style="color:var(--red);margin-left:10px">✗ ${noEmail.length} sem e-mail</span>` : ''}
    </div>
    ${withEmail.map(c => { const ct = contacts.find(x => x.company_id === c.id && x.email); return `<div style="display:flex;align-items:center;gap:8px;padding:5px 0;border-bottom:1px solid var(--border)"><span style="font-size:12px;flex:1;font-weight:500">${c.fantasy_name || c.company_name}</span><span style="font-size:11px;color:var(--text3);font-family:'Geist Mono',monospace">${ct?.email || ''}</span></div>` }).join('')}
    ${noEmail.length ? `<div style="margin-top:10px;font-size:11px;color:var(--text3)">Sem e-mail: ${noEmail.map(c => c.fantasy_name || c.company_name).join(', ')}</div>` : ''}`;
}
function generateBulkEmails() {
  const sf = document.getElementById('bulk-status')?.value || '';
  const pf = document.getElementById('bulk-pub')?.value || '';
  const subject = document.getElementById('bulk-subject').value.trim();
  const body = document.getElementById('bulk-body').value.trim();
  const cfg = getConfig();
  const list = companies.filter(c => (!sf || c.status === sf) && (!pf || contracts.some(ct => ct.company_id === c.id && ct.publication_id === pf)));
  const withEmail = list.filter(c => contacts.some(ct => ct.company_id === c.id && ct.email));
  if (!withEmail.length) { toast('Nenhum destinatário com e-mail encontrado', 'err'); return }
  const sig = cfg.email_sig ? `\n\n--\n${cfg.email_sig}` : '';
  const emails = withEmail.map(c => {
    const ct = contacts.find(x => x.company_id === c.id && x.email);
    return {
      name: c.fantasy_name || c.company_name,
      email: ct.email,
      contact: ct?.name || '',
      city: c.city || '',
      body: body.replace(/{nome_empresa}/g, c.fantasy_name || c.company_name).replace(/{nome_contato}/g, ct?.name || '').replace(/{cidade}/g, c.city || '') + sig
    };
  });
  window._bulkEmails = emails;
  const allEmails = emails.map(e => e.email).join('; ');
  const outEl = document.getElementById('bulk-output');
  outEl.innerHTML = `
    <div style="background:var(--green-bg);border:1px solid #34d39930;border-radius:var(--r);padding:10px 14px;font-size:12px;color:var(--green);margin-bottom:12px">
      ✓ ${emails.length} destinatários prontos
    </div>
    <div style="margin-bottom:12px">
      <div style="font-size:11px;color:var(--text3);margin-bottom:6px;text-transform:uppercase;letter-spacing:0.5px">Lista de e-mails (copie para o campo "Para:" do Gmail)</div>
      <div style="background:var(--bg3);border:1px solid var(--border2);border-radius:var(--r);padding:10px 12px;font-size:11.5px;font-family:'Geist Mono',monospace;color:var(--text2);word-break:break-all;line-height:1.6;cursor:pointer" onclick="copyText(this.textContent)" title="Clique para copiar">${allEmails}</div>
      <div style="font-size:10px;color:var(--text3);margin-top:4px">👆 Clique na lista acima para copiar</div>
    </div>
    ${subject ? `<div style="margin-bottom:12px">
      <div style="font-size:11px;color:var(--text3);margin-bottom:6px;text-transform:uppercase;letter-spacing:0.5px">Assunto</div>
      <div style="background:var(--bg3);border:1px solid var(--border2);border-radius:var(--r);padding:10px 12px;font-size:12px;cursor:pointer" onclick="copyText(this.textContent)" title="Clique para copiar">${subject}</div>
    </div>`: ''}
    ${body ? `<div>
      <div style="font-size:11px;color:var(--text3);margin-bottom:6px;text-transform:uppercase;letter-spacing:0.5px">Corpo (com variáveis do 1º destinatário)</div>
      <div style="background:var(--bg3);border:1px solid var(--border2);border-radius:var(--r);padding:10px 12px;font-size:12px;white-space:pre-wrap;cursor:pointer;max-height:160px;overflow-y:auto" onclick="copyText(this.textContent)" title="Clique para copiar">${emails[0].body}</div>
      <div style="font-size:10px;color:var(--text3);margin-top:4px">👆 Clique para copiar — personalize por destinatário se precisar</div>
    </div>`: ''}`;
}

// ═══════════════════════════════════════════
//  EXPORTAR DADOS (backup JSON)
// ═══════════════════════════════════════════
// ═══════════════════════════════════════════
//  PROPOSTA RÁPIDA POR E-MAIL
// ═══════════════════════════════════════════
function gerarPropostaEmail(companyId) {
  const c = getCompany(companyId); if (!c) return;
  const cfg = getConfig();
  const cos = contacts.filter(ct => ct.company_id === companyId);
  const co = cos[0] || {};
  const nomeCont = co.name ? co.name.split(' ')[0] : (c.fantasy_name || c.company_name);
  const ctrList  = contracts.filter(ct => ct.company_id === companyId);
  const pubs     = [...new Set(ctrList.map(ct => getPub(ct.publication_id)).filter(Boolean))];
  const totalVal = calcCompanyValue(companyId);

  const pubList = pubs.length
    ? pubs.map(p => `• ${p.name}${p.edition ? ` — Edição ${p.edition}` : ''}`).join('\n')
    : '• (adicione publicações no cadastro de contratos)';
  const formatList = ctrList.length
    ? ctrList.map(ct => {
        const pub = getPub(ct.publication_id);
        const val = calcContractValue(ct);
        if (ct.ad_format) {
          const f = AD_FORMATS.find(f => f.key === ct.ad_format);
          return `• ${f?.label || ct.ad_format} — ${pub?.name || ''}: ${fmtMoney(val)}`;
        }
        return `• ${pub?.name || ''}: ${ct.editions?.length || 0} edição(ões) — ${fmtMoney(val)}`;
      }).join('\n')
    : '• (adicione contratos para listar formatos)';

  const corpo = `Olá, ${nomeCont}!

Tudo bem? Meu nome é ${cfg.rep || 'Douglas'}, da ${cfg.name || 'Public Brasil'}.

Estou entrando em contato para apresentar uma oportunidade de divulgação para a ${c.fantasy_name || c.company_name} nas seguintes publicações:

${pubList}

FORMATOS DISPONÍVEIS:
${formatList}
${totalVal ? `\nVALOR TOTAL: ${fmtMoney(totalVal)}` : ''}

Temos condições especiais de pagamento e posso enviar mais detalhes sobre o alcance e público de cada publicação.

Podemos agendar uma conversa rápida para eu apresentar melhor?

${cfg.email_sig || `Atenciosamente,\n${cfg.rep || 'Douglas'}\n${cfg.name || 'Public Brasil'}\n${cfg.tel || ''}`}`;

  document.getElementById('m-title').textContent = 'Proposta Rápida — ' + (c.fantasy_name || c.company_name);
  document.getElementById('modal').className = 'modal';
  document.getElementById('m-body').innerHTML = `
    ${co.email ? `<div style="background:var(--green-bg);border:1px solid #34d39930;border-radius:var(--r);padding:8px 12px;font-size:12px;color:var(--green);margin-bottom:12px">📧 Para: <strong>${co.email}</strong></div>` : '<div style="background:var(--amber-bg);border:1px solid #fbbf2430;border-radius:var(--r);padding:8px 12px;font-size:12px;color:var(--amber);margin-bottom:12px">⚠ Nenhum e-mail cadastrado para este contato</div>'}
    <div class="ff" style="margin-bottom:10px"><label>Assunto</label><input id="prop-assunto" value="Oportunidade de divulgação — ${pubs[0]?.name || 'Publicações PUBLIC Brasil'}"></div>
    <div class="ff"><label>Corpo do e-mail</label><textarea id="prop-corpo" rows="14" style="font-family:'Geist Mono',monospace;font-size:11.5px">${corpo}</textarea></div>`;
  document.getElementById('m-foot').innerHTML = `
    <button class="btn btn-ghost" onclick="closeModal()">Fechar</button>
    <button class="btn btn-ghost" onclick="copyText(document.getElementById('prop-corpo').value);toast('Corpo copiado!')">📋 Copiar corpo</button>
    ${co.email ? `<button class="btn btn-gold" onclick="const s=document.getElementById('prop-assunto');const b=document.getElementById('prop-corpo');window.location.href='mailto:${co.email}?subject='+encodeURIComponent(s.value)+'&body='+encodeURIComponent(b.value)">✉ Abrir no cliente de e-mail</button>` : ''}`;
  document.getElementById('ov').style.display = 'flex';
}

function copyText(text) {
  navigator.clipboard?.writeText(text).catch(() => {
    const ta = document.createElement('textarea');
    ta.value = text; document.body.appendChild(ta); ta.select();
    document.execCommand('copy'); document.body.removeChild(ta);
  });
}

function exportarDados() {
  const data = {
    exportado_em: new Date().toISOString(),
    versao: 'DGS CRM v2',
    companies: getCompanies(),
    contacts: getContacts(),
    interactions: getInteractions(),
    publications: getPubs(),
    users: getUsers().map(u => ({ ...u, password: undefined })), // não exporta senhas
    config: getConfig()
  };
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = `DGSCRM_backup_${new Date().toISOString().slice(0, 10)}.json`;
  a.click();
  URL.revokeObjectURL(url);
  toast('Backup exportado!');
}



// ═══════════════════════════════════════════
//  CARTEIRA DO DIA
// ═══════════════════════════════════════════
function renderCarteira() {
  const content = document.getElementById('cw-content');
  const subEl = document.getElementById('cw-sub');
  if (!content) return;

  const today = new Date(); today.setHours(0,0,0,0);
  const todayStr = today.toLocaleDateString('pt-BR', { weekday: 'long', day: '2-digit', month: 'long' });

  if (!activePubId) {
    if (subEl) subEl.textContent = todayStr + ' — Selecione uma publicação para começar';
    content.innerHTML = buildCwEmpty();
    return;
  }

  const pub = publications.find(p => p.id === activePubId);
  if (subEl) subEl.innerHTML = todayStr + (pub ? ` — <strong style="color:var(--text)">${pub.name}</strong>` : '') +
    ` <span class="cw-trocar" onclick="setActivePub('')" title="Trocar publicação">← trocar</span>`;

  // Filtro por nome
  const searchLow = cwSearch.trim().toLowerCase();
  const cos = companies.filter(co =>
    (co.publication_ids||[]).includes(activePubId) &&
    (!searchLow || (co.company_name||'').toLowerCase().includes(searchLow) || (co.fantasy_name||'').toLowerCase().includes(searchLow))
  );

  const getLastInt = id => {
    const ints = interactions.filter(i => i.company_id === id);
    if (!ints.length) return null;
    return ints.sort((a,b) => new Date(b.created_at||b.date+'T00:00:00') - new Date(a.created_at||a.date+'T00:00:00'))[0];
  };
  const daysSince = id => {
    const last = getLastInt(id);
    if (!last) return 999;
    return Math.floor((today - new Date(last.created_at||last.date+'T00:00:00')) / 86400000);
  };

  const applySort = (arr) => {
    if (cwSort === 'nome') return [...arr].sort((a,b) => (a.fantasy_name||a.company_name).localeCompare(b.fantasy_name||b.company_name, 'pt-BR'));
    if (cwSort === 'ultimo_contato') return [...arr].sort((a,b) => daysSince(b.id) - daysSince(a.id));
    return arr; // prioridade: mantém ordem do grupo
  };

  // Grupos de prioridade (usados por todos os modos de filtro)
  const cosAll = companies.filter(co => (co.publication_ids||[]).includes(activePubId));
  const atrasadosAll = cosAll.filter(c =>
    c.followup_date && !['fechado','negativado'].includes(c.status) &&
    new Date(c.followup_date + 'T00:00:00') < today
  );
  const idsAtrasadosAll = new Set(atrasadosAll.map(c => c.id));
  const semContatoAll = cosAll.filter(c =>
    !idsAtrasadosAll.has(c.id) && !['fechado','negativado'].includes(c.status) && daysSince(c.id) >= 14
  );

  // Grupos filtrados por nome
  const atrasados = applySort(cos.filter(c =>
    c.followup_date && !['fechado','negativado'].includes(c.status) &&
    new Date(c.followup_date + 'T00:00:00') < today
  ).sort((a,b) => cwSort === 'prioridade' ? new Date(a.followup_date) - new Date(b.followup_date) : 0));
  const idsAtrasados = new Set(atrasados.map(c => c.id));

  const semContato = applySort(cos.filter(c =>
    !idsAtrasados.has(c.id) && !['fechado','negativado'].includes(c.status) && daysSince(c.id) >= 14
  ).sort((a,b) => cwSort === 'prioridade' ? daysSince(b.id) - daysSince(a.id) : 0));
  const idsSemContato = new Set(semContato.map(c => c.id));

  const negociando = applySort(cos.filter(c =>
    !idsAtrasados.has(c.id) && !idsSemContato.has(c.id) && c.status === 'em_negociacao'
  ));
  const prospects = applySort(cos.filter(c =>
    !idsAtrasados.has(c.id) && !idsSemContato.has(c.id) && c.status === 'prospect'
  ));
  const fechados = cosAll.filter(c => c.status === 'fechado');
  const totalNeg = negociando.length +
    semContato.filter(c => c.status === 'em_negociacao').length +
    atrasados.filter(c => c.status === 'em_negociacao').length;

  const statsHtml = buildCwStats(cosAll.length, totalNeg, fechados.length, atrasadosAll.length, semContatoAll.length);

  const filterBar = `<div class="cw-filter-bar">
    <input class="cw-search" type="text" placeholder="🔍 Buscar empresa..." value="${cwSearch.replace(/"/g,'&quot;')}" oninput="cwSetSearch(this.value)">
    <div class="cw-fpills">
      <button class="cw-fpill${cwGroupFilter==='todos'?' active':''}" onclick="cwSetFilter('todos',this)">Todos</button>
      <button class="cw-fpill${cwGroupFilter==='atrasados'?' active':''}" onclick="cwSetFilter('atrasados',this)">🔴 Atrasados</button>
      <button class="cw-fpill${cwGroupFilter==='sem_contato'?' active':''}" onclick="cwSetFilter('sem_contato',this)">🟡 +14d</button>
      <button class="cw-fpill${cwGroupFilter==='negociacao'?' active':''}" onclick="cwSetFilter('negociacao',this)">🟢 Negociação</button>
      <button class="cw-fpill${cwGroupFilter==='prospects'?' active':''}" onclick="cwSetFilter('prospects',this)">⚪ Prospects</button>
    </div>
    <select class="cw-sort-sel" onchange="cwSetSort(this.value)">
      <option value="prioridade"${cwSort==='prioridade'?' selected':''}>↕ Prioridade</option>
      <option value="nome"${cwSort==='nome'?' selected':''}>A–Z Nome</option>
      <option value="ultimo_contato"${cwSort==='ultimo_contato'?' selected':''}>⏱ Sem contato</option>
    </select>
  </div>`;

  const renderGroup = (key, label, color, items) => {
    if (cwGroupFilter !== 'todos' && cwGroupFilter !== key) return '';
    if (!items.length) return '';
    return '<div class="cw-group">' +
      '<div class="cw-group-hdr">' +
        '<div class="cw-group-title" style="color:' + color + '">' + label + '</div>' +
        '<div class="cw-group-count">' + items.length + '</div>' +
      '</div>' +
      items.map(c => cwCard(c, getLastInt(c.id), daysSince(c.id))).join('') +
    '</div>';
  };

  const noResults = (atrasados.length + semContato.length + negociando.length + prospects.length) === 0
    ? '<div class="cw-empty" style="padding:32px 0"><div class="cw-empty-icon">🔍</div><div class="cw-empty-title">Nenhuma empresa encontrada</div></div>'
    : '';

  const prevSearch = document.activeElement;
  const wasSearchFocused = prevSearch && prevSearch.classList.contains('cw-search');
  const caretPos = wasSearchFocused ? prevSearch.selectionStart : 0;

  content.innerHTML = statsHtml + filterBar +
    renderGroup('atrasados', '🔴 Follow-up Atrasado', 'var(--red)', atrasados) +
    renderGroup('sem_contato', '🟡 Sem Contato há +14 dias', 'var(--amber)', semContato) +
    renderGroup('negociacao', '🟢 Em Negociação', 'var(--green)', negociando) +
    renderGroup('prospects', '⚪ Prospects', 'var(--text2)', prospects) +
    noResults;

  if (wasSearchFocused) {
    const inp = content.querySelector('.cw-search');
    if (inp) { inp.focus(); inp.setSelectionRange(caretPos, caretPos); }
  }
}

function cwSetSearch(val) { cwSearch = val; renderCarteira(); }
function cwSetFilter(val) { cwGroupFilter = val; renderCarteira(); }
function cwSetSort(val) { cwSort = val; renderCarteira(); }

function buildCwEmpty() {
  return '<div class="cw-empty">' +
    '<div class="cw-empty-icon">📋</div>' +
    '<div class="cw-empty-title">Selecione uma publicação</div>' +
    '<div class="cw-empty-sub">Escolha em qual anuário ou revista você vai trabalhar hoje</div>' +
    '<div class="cw-pub-grid">' +
    publications.map(p => {
      const ativos = companies.filter(c => (c.publication_ids||[]).includes(p.id) && !['fechado','negativado'].includes(c.status)).length;
      const total = companies.filter(c => (c.publication_ids||[]).includes(p.id)).length;
      return '<div class="cw-pub-card" onclick="setActivePub(\'' + p.id + '\')">' +
        '<div class="cw-pub-card-count">' + ativos + '</div>' +
        '<div class="cw-pub-card-name">' + p.name + '</div>' +
        '<div class="cw-pub-card-meta">' + total + ' total · ' + (p.type === 'anuario' ? 'Anuário' : 'Revista') + (p.edition ? ' ' + p.edition : '') + '</div>' +
      '</div>';
    }).join('') +
    '</div></div>';
}

function buildCwStats(total, neg, fechados, atrasados, semContato) {
  return '<div class="cw-stats">' +
    '<div class="cw-stat-pill"><strong>' + total + '</strong> empresas</div>' +
    '<div class="cw-stat-pill" style="color:var(--amber)"><strong>' + neg + '</strong> em negociação</div>' +
    '<div class="cw-stat-pill" style="color:var(--green)"><strong>' + fechados + '</strong> fechadas</div>' +
    (atrasados ? '<div class="cw-stat-pill" style="color:var(--red);border-color:#f8717130"><strong>' + atrasados + '</strong> atrasado</div>' : '') +
    (semContato ? '<div class="cw-stat-pill" style="color:var(--amber);border-color:#fbbf2430"><strong>' + semContato + '</strong> sem contato +14d</div>' : '') +
  '</div>';
}

function cwCard(c, lastInt, days) {
  const ct = contacts.find(x => x.company_id === c.id);
  const phone = ct ? (ct.phone || '') : '';
  const wa = ct ? (ct.whatsapp || ct.phone || '') : '';
  const today2 = new Date(); today2.setHours(0,0,0,0);

  const meta = [];
  if (ct) meta.push('👤 ' + ct.name + (phone ? ' · ' + phone : ''));
  if (lastInt) {
    const d = lastInt.date || (lastInt.created_at ? lastInt.created_at.split('T')[0] : '');
    meta.push('Última: ' + fmtDate(d) + ' · ' + (lastInt.type || 'nota'));
  } else {
    meta.push('Sem interações');
  }
  if (c.followup_date) {
    const fu = new Date(c.followup_date + 'T00:00:00');
    const diff = Math.ceil((fu - today2) / 86400000);
    const lbl = diff < 0 ? 'atrasado ' + Math.abs(diff) + 'd' : diff === 0 ? 'hoje' : 'em ' + diff + 'd';
    meta.push('📅 ' + lbl);
  }

  const id = c.id;
  return `<div class="cw-card">
    <div class="cw-card-body" onclick="openDetail('${id}')" style="cursor:pointer">
      <div class="cw-card-name">${c.fantasy_name || c.company_name}</div>
      <div class="cw-card-meta">${meta.map(m => `<span>${m}</span>`).join('')}</div>
    </div>
    <div class="cw-actions">
      ${phone ? `<button class="cw-btn" onclick="cwCall('${id}')" title="Ligar">📞 Ligar</button>` : ''}
      ${wa ? `<button class="cw-btn" onclick="cwWhatsApp('${id}')" title="WhatsApp">💬</button>` : ''}
      <button class="cw-btn cw-btn-reg" onclick="quickLogInteraction('${id}')">✓ Registrar</button>
    </div>
  </div>`;
}

function cwCall(companyId) {
  const ct = contacts.find(x => x.company_id === companyId);
  const phone = ct && (ct.phone || ct.whatsapp);
  if (phone) window.open('tel:' + phone.replace(/\D/g,''));
  else toast('Nenhum telefone cadastrado.', 'warn');
}

function cwWhatsApp(companyId) {
  const ct = contacts.find(x => x.company_id === companyId);
  const wa = ct && (ct.whatsapp || ct.phone);
  if (wa) window.open('https://wa.me/55' + wa.replace(/\D/g,''), '_blank');
  else toast('Nenhum WhatsApp cadastrado.', 'warn');
}

let _qlCompanyId = null;
function quickLogInteraction(companyId) {
  _qlCompanyId = companyId;
  const co = companies.find(c => c.id === companyId);
  const name = co ? (co.fantasy_name || co.company_name) : '';
  document.getElementById('ql-overlay')?.remove();

  const ov = document.createElement('div');
  ov.id = 'ql-overlay';
  ov.className = 'ql-overlay';
  ov.onclick = function(e) { if (e.target === ov) closeQuickLog(); };
  ov.innerHTML =
    '<div class="ql-panel">' +
      '<div class="ql-title">' + name + '</div>' +
      '<div class="ql-sub">Registrar interação rápida</div>' +
      '<div class="ql-types">' +
        '<button class="ql-type-btn active" data-v="ligacao" onclick="qlSetType(this)">📞 Ligação</button>' +
        '<button class="ql-type-btn" data-v="email" onclick="qlSetType(this)">📧 E-mail</button>' +
        '<button class="ql-type-btn" data-v="reuniao" onclick="qlSetType(this)">🤝 Reunião</button>' +
        '<button class="ql-type-btn" data-v="nota" onclick="qlSetType(this)">📝 Nota</button>' +
      '</div>' +
      '<div class="ql-fields">' +
        '<div class="ql-field full"><label>Observações</label>' +
          '<textarea id="ql-notes" rows="2" placeholder="O que aconteceu nessa interação?"></textarea></div>' +
        '<div class="ql-field"><label>Próximo Follow-up</label>' +
          '<input type="date" id="ql-followup"></div>' +
        '<div class="ql-field"><label>Atualizar Status</label>' +
          '<select id="ql-status">' +
            '<option value="">Manter atual</option>' +
            '<option value="prospect">Prospect</option>' +
            '<option value="em_negociacao">Em Negociação</option>' +
            '<option value="fechado">Fechado ✓</option>' +
            '<option value="negativado">Negativado</option>' +
          '</select></div>' +
      '</div>' +
      '<div class="ql-footer">' +
        '<button class="btn btn-ghost" onclick="closeQuickLog()">Cancelar</button>' +
        '<button class="btn btn-gold" onclick="saveQuickLog()">✓ Salvar Interação</button>' +
      '</div>' +
    '</div>';
  document.body.appendChild(ov);
  const notesEl = document.getElementById('ql-notes');
  if (notesEl) notesEl.focus();
}

function qlSetType(btn) {
  document.querySelectorAll('.ql-type-btn').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');
}

function closeQuickLog() {
  document.getElementById('ql-overlay')?.remove();
  _qlCompanyId = null;
}

function saveQuickLog() {
  if (!_qlCompanyId) return;
  const type = (document.querySelector('.ql-type-btn.active') || {}).dataset?.v || 'ligacao';
  const notes = (document.getElementById('ql-notes') || {}).value?.trim() || '';
  const followup = (document.getElementById('ql-followup') || {}).value || '';
  const newStatus = (document.getElementById('ql-status') || {}).value || '';
  const today = new Date().toISOString().split('T')[0];

  const interaction = { id: uid(), company_id: _qlCompanyId, type, date: today, notes, user_id: currentUser && currentUser.id };
  interactions.push(interaction);
  saveInteractions(interactions);
  dbWrite('interactions', interaction);

  const co = companies.find(c => c.id === _qlCompanyId);
  if (co && (newStatus || followup)) {
    if (newStatus) co.status = newStatus;
    if (followup) co.followup_date = followup;
    saveCompanies(companies);
    dbWrite('companies', co, true);
  }

  toast('Interação registrada!');
  closeQuickLog();
  renderAll();
}
