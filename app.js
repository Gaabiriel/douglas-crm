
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
    .then(({ error }) => { if (error) console.error('[db]', table, 'batch', error.message); });
}

// ═══════════════════════════════════════════
//  STORAGE
// ═══════════════════════════════════════════
const S = { get: k => JSON.parse(localStorage.getItem('adcrm_' + k) || 'null'), set: (k, v) => localStorage.setItem('adcrm_' + k, JSON.stringify(v)) };
function getUsers() { return S.get('users') || [{ id: '1', username: 'douglas_dgs', password: 'douglas2026', name: 'Douglas', role: 'admin' }] }
function saveUsers(u) { S.set('users', u) }
function getCompanies() { return S.get('companies') || [] }
function saveCompanies(d) { S.set('companies', d); companies = d }
function getContacts() { return S.get('contacts') || [] }
function saveContacts(d) { S.set('contacts', d); contacts = d }
function getInteractions() { return S.get('interactions') || [] }
function saveInteractions(d) { S.set('interactions', d); interactions = d }
function getPubs() { return S.get('publications') || defaultPubs() }
function savePubs(d) { S.set('publications', d); publications = d }

function defaultPubs() {
  return [
    { id: uid(), name: 'Anuário Agro Negócio', short: 'Agro', type: 'anuario', edition: '2025', deadline: '' },
    { id: uid(), name: 'Anuário Mineração', short: 'Mineração', type: 'anuario', edition: '2025', deadline: '' },
    { id: uid(), name: 'Anuário ABIMAQ', short: 'ABIMAQ', type: 'anuario', edition: '2025', deadline: '' },
    { id: uid(), name: 'Revista Máquinas e Equipamentos', short: 'M&E', type: 'revista', edition: '2025', deadline: '' },
    { id: uid(), name: 'Edição FEIMEC', short: 'FEIMEC', type: 'revista', edition: '2025', deadline: '' },
    { id: uid(), name: 'Edição Mineração', short: 'Ed.Min.', type: 'revista', edition: '2025', deadline: '' },
  ];
}

let currentUser = null, currentDetailId = null, dragCompanyId = null, dragTargetStatus = null;
let companies = getCompanies(), contacts = getContacts(), interactions = getInteractions(), publications = getPubs();

// ═══════════════════════════════════════════
//  UTILS
// ═══════════════════════════════════════════
function uid() { return Date.now().toString(36) + Math.random().toString(36).slice(2, 7) }
function toast(msg, type = 'ok') { const t = document.createElement('div'); t.className = `t-item ${type}`; t.innerHTML = `<span>${type === 'ok' ? '✓' : '✗'}</span>${msg}`; document.getElementById('toast').appendChild(t); setTimeout(() => t.remove(), 3000) }
function fmtDate(d) { if (!d) return '—'; return new Date(d + 'T00:00:00').toLocaleDateString('pt-BR') }
function fmtMoney(v) { if (!v && v !== 0) return '—'; return new Intl.NumberFormat('pt-BR', { style: 'currency', currency: 'BRL' }).format(v) }
function ini(n) { if (!n) return '?'; return n.split(' ').slice(0, 2).map(w => w[0]).join('').toUpperCase() }
function getCompany(id) { return companies.find(c => c.id === id) }
function getPub(id) { return publications.find(p => p.id === id) }

const STATUS = {
  prospect: { label: 'Prospect', cls: 's-prospect', color: 'var(--blue)', order: 0 },
  em_negociacao: { label: 'Em Negociação', cls: 's-em_negociacao', color: 'var(--amber)', order: 1 },
  fechado: { label: 'Fechado', cls: 's-fechado', color: 'var(--green)', order: 2 },
  negativado: { label: 'Negativado', cls: 's-negativado', color: 'var(--red)', order: 3 },
};
const INT_ICON = { ligacao: '📞', email: '📧', reuniao: '🤝', nota: '📝', status_change: '🔄' };
const INT_LABEL = { ligacao: 'Ligação', email: 'E-mail', reuniao: 'Reunião', nota: 'Nota', status_change: 'Mudança de Status' };

const AD_FORMATS = [
  { key: 'quarta_capa',    label: '4ª Capa',       icon: '◼' },
  { key: 'terceira_capa',  label: '3ª Capa',        icon: '◻' },
  { key: 'segunda_capa',   label: '2ª Capa',        icon: '◻' },
  { key: 'pagina_dupla',   label: 'Página Dupla',   icon: '▬' },
  { key: 'pagina',         label: 'Página',         icon: '▭' },
  { key: 'meia_pagina',    label: '½ Página',       icon: '▪' },
  { key: 'ficha_tecnica',  label: 'Ficha Técnica',  icon: '📋' },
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
  if (btn) { btn.disabled = true; btn.textContent = 'Entrando…'; }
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
  const { data } = await supa.from('profiles').select('*').eq('id', user.id).single();
  return data || { id: user.id, name: user.email.split('@')[0], role: 'admin', email: user.email };
}
async function loadAllData() {
  const [{ data: co }, { data: ct }, { data: it }, { data: pu }, { data: pr }] = await Promise.all([
    supa.from('companies').select('*').order('created_at', { ascending: false }),
    supa.from('contacts').select('*'),
    supa.from('interactions').select('*').order('created_at', { ascending: false }),
    supa.from('publications').select('*'),
    supa.from('profiles').select('*'),
  ]);
  companies = co || [];
  contacts = ct || [];
  interactions = it || [];
  publications = pu?.length ? pu : defaultPubs();
  if (pr?.length) S.set('users', pr); // profiles como cache local de usuários
  const { data: cfg } = await supa.from('config').select('*').eq('id', 1).single();
  if (cfg) S.set('config', cfg);
}
async function initApp() {
  await loadAllData();
  document.getElementById('auth-screen').style.display = 'none';
  document.getElementById('app').style.display = 'block';
  setupUser(); renderAll();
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
document.addEventListener('click', () => {
  document.querySelectorAll('.csel.open').forEach(c => c.classList.remove('open'));
});

function initFilterSelects() {
  ['co-status','co-pub','co-adv','int-type','int-company','bulk-status','bulk-pub'].forEach(id => enhanceSel(id));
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
  if (pg === 'dashboard') renderDashboard();
  if (pg === 'kanban') renderKanban();
  if (pg === 'companies') renderCompanies();
  if (pg === 'interactions') renderInteractions();
  if (pg === 'publications') renderPubs();
  if (pg === 'admin') renderAdmin();
  updateNavBadges();
}
function renderAll() { populateFilters(); renderDashboard(); renderKanban(); renderCompanies(); renderInteractions(); renderPubs(); if (currentUser?.role === 'admin') renderAdmin(); updateNavBadges(); }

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
}

// ═══════════════════════════════════════════
//  DASHBOARD
// ═══════════════════════════════════════════
function renderDashboard() {
  document.getElementById('dash-date').textContent = new Date().toLocaleDateString('pt-BR', { weekday: 'long', day: '2-digit', month: 'long', year: 'numeric' });

  const today = new Date(); today.setHours(0, 0, 0, 0);
  const total = companies.length;
  const neg   = companies.filter(c => c.status === 'em_negociacao').length;
  const closed = companies.filter(c => c.status === 'fechado').length;
  const totalVal = companies.filter(c => c.status === 'fechado').reduce((s, c) => s + (calcTotalValue(c) || 0), 0);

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
  const fuAtrasados = companies.filter(c => c.followup_date && !['fechado','negativado'].includes(c.status) && new Date(c.followup_date + 'T00:00:00') < today).length;
  const renovacoes  = companies.filter(c => { if (!c.renewal_date) return false; const d = new Date(c.renewal_date + 'T00:00:00'); return d >= today && d <= in60; }).length;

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
  companies.filter(c => c.status === 'fechado' && c.close_date).forEach(c => {
    const d = new Date(c.close_date + 'T00:00:00');
    const m = months.find(m => m.month === d.getMonth() && m.year === d.getFullYear());
    if (m) { m.count++; m.value += calcTotalValue(c) || 0; }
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
  companies.filter(c => c.status === 'fechado').forEach(c => {
    (c.publication_ids || []).forEach(pid => { pubRevMap[pid] = (pubRevMap[pid] || 0) + (calcTotalValue(c) || 0); });
  });
  const pubRevEntries = Object.entries(pubRevMap).sort((a, b) => b[1] - a[1]);
  const maxPubVal = Math.max(...pubRevEntries.map(e => e[1]), 1);
  document.getElementById('receita-pub').innerHTML = pubRevEntries.length
    ? pubRevEntries.map(([pid, val]) => {
        const p = getPub(pid); if (!p) return '';
        const pct = (val / maxPubVal * 100).toFixed(0);
        const soldSlots = companies.filter(c => c.status === 'fechado' && (c.publication_ids || []).includes(pid)).length;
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
  const agingList = companies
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
  const fu = companies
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
  const topList = companies
    .filter(c => calcTotalValue(c) > 0)
    .map(c => ({ ...c, val: calcTotalValue(c) }))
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
            <div style="font-size:10px;color:var(--text3);margin-top:1px">${(c.publication_ids || []).map(pid => getPub(pid)?.short).filter(Boolean).join(', ') || '—'}</div>
          </div>
          <div style="color:var(--green);font-family:'Geist Mono',monospace;font-size:11px;flex-shrink:0">${fmtMoney(c.val)}</div>
        </div>`).join('');
}

// ═══════════════════════════════════════════
//  KANBAN — DRAG & DROP
// ═══════════════════════════════════════════
function renderKanban() {
  const cols = ['prospect', 'em_negociacao', 'fechado', 'negativado'];
  document.getElementById('kanban').innerHTML = cols.map(st => {
    const s = STATUS[st];
    const cards = companies.filter(c => c.status === st);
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
      const pubs = (c.publication_ids || []).map(id => getPub(id)).filter(Boolean);
      const totalAd = calcTotalValue(c);
      const kTemp = getLeadTemperature(c.id);
      return `<div class="k-card" draggable="true" data-id="${c.id}" data-temp="${kTemp.cls.replace('temp-','')}"
            ondragstart="onDragStart(event,'${c.id}')"
            ondragend="onDragEnd(event)">
            <div class="k-card-actions">
              <button class="btn btn-xs btn-ghost" onclick="event.stopPropagation();openDetail('${c.id}')" title="Ver detalhes">👁 Ver</button>
              <button class="btn btn-xs btn-ghost" onclick="event.stopPropagation();openInteractionModal('${c.id}')" title="+ Interação">💬 Interação</button>
              <button class="btn btn-xs btn-outline" onclick="event.stopPropagation();openStatusModal('${c.id}')" title="Mudar status">⇄ Status</button>
            </div>
            <div style="display:flex;align-items:flex-start;justify-content:space-between;gap:6px;margin-bottom:7px">
              <div class="k-card-name" style="margin-bottom:0" onclick="openDetail('${c.id}')">${c.fantasy_name || c.company_name}</div>
              ${(()=>{const t=getLeadTemperature(c.id);return`<span class="${t.cls}" style="flex-shrink:0;font-size:9.5px">${t.icon} ${t.label}</span>`})()}
            </div>
            <div class="k-meta" onclick="openDetail('${c.id}')">
              ${cos[0] ? `<div class="k-row"><span>👤</span>${cos[0].name}</div>` : ''}
              ${pubs.length ? `<div class="k-row"><span>📖</span>${pubs.map(p => p.short || p.name).join(', ')}</div>` : ''}
              ${c.followup_date ? `<div class="k-row"><span>📅</span>${fmtDate(c.followup_date)}</div>` : ''}
            </div>
            ${totalAd ? `<div class="k-value" onclick="openDetail('${c.id}')">${fmtMoney(totalAd)}</div>` : ''}
          </div>`;
    }).join('')}
      </div>
    </div>`;
  }).join('');
}

function onDragStart(e, id) { dragCompanyId = id; setTimeout(() => { const el = document.querySelector(`[data-id="${id}"]`); if (el) el.classList.add('dragging') }, 0) }
function onDragEnd(e) { dragCompanyId = null; document.querySelectorAll('.k-card.dragging').forEach(el => el.classList.remove('dragging')); document.querySelectorAll('.k-col.drag-over').forEach(el => el.classList.remove('drag-over')) }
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
  const list = getInteractions();
  const qnRow = {
    id: uid(), company_id: quickNoteCompanyId,
    type: 'nota', notes: text,
    date: new Date().toISOString().split('T')[0],
    created_at: new Date().toISOString(),
    user_id: currentUser.id
  };
  list.push(qnRow);
  saveInteractions(list);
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
  const oldStatus = c.status;
  const notes = document.getElementById('st-notes').value.trim();
  const date = document.getElementById('st-date').value || new Date().toISOString().split('T')[0];
  // Update company status
  const list = getCompanies();
  const idx = list.findIndex(x => x.id === pendingStatusCompanyId);
  if (idx >= 0) { list[idx].status = pendingNewStatus; saveCompanies(list); dbWrite('companies', list[idx], true); }
  // Log interaction
  const int = {
    id: uid(), company_id: pendingStatusCompanyId, type: 'status_change', date,
    notes: `${STATUS[oldStatus]?.label} → ${STATUS[pendingNewStatus]?.label}${notes ? '\n' + notes : ''}`,
    user_id: currentUser.id, created_at: new Date().toISOString()
  };
  const ints = getInteractions(); ints.push(int); saveInteractions(ints);
  dbWrite('interactions', int, false);
  toast('Status atualizado!');
  closeStatusModal();
  renderAll();
  if (currentDetailId === pendingStatusCompanyId) {
    const updated = getCompany(currentDetailId);
    document.getElementById('d-sub').innerHTML = `<span class="badge ${STATUS[updated.status]?.cls}"><span class="dot"></span>${STATUS[updated.status]?.label}</span>`;
    renderDetailTab(currentDetailId, 'history');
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

function calcTotalValue(c) {
  if (!c.ad_formats) return c.deal_value || 0;
  const fromFormats = AD_FORMATS.reduce((s, f) => {
    const fmt = c.ad_formats[f.key];
    if (fmt && fmt.selected && fmt.price) return s + (parseFloat(fmt.price) || 0);
    return s;
  }, 0);
  return fromFormats || c.deal_value || 0;
}

function buildAdFormatsHtml(existing) {
  return `<div class="ad-formats-grid">${AD_FORMATS.map(f => {
    const ex = existing?.[f.key] || {};
    return `<div class="ad-format-card ${ex.selected ? 'selected' : ''}" id="afc-${f.key}" onclick="toggleAdFormat('${f.key}')">
      <input type="checkbox" id="afck-${f.key}" ${ex.selected ? 'checked' : ''} onclick="event.stopPropagation();toggleAdFormat('${f.key}')">
      <div class="ad-format-icon">${f.icon}</div>
      <div class="ad-format-name">${f.label}</div>
      <div class="ad-format-price">
        <div class="ad-format-label">Valor (R$)</div>
        <input type="number" id="afv-${f.key}" value="${ex.price || ''}" placeholder="0,00" step="0.01" onclick="event.stopPropagation()" oninput="updateAdTotal()">
      </div>
    </div>`;
  }).join('')}</div>
  <div style="margin-top:10px;display:flex;align-items:center;justify-content:space-between">
    <span style="font-size:11px;color:var(--text3)">Total calculado pelos formatos</span>
    <span id="ad-total" style="font-size:14px;font-weight:500;color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(0)}</span>
  </div>`;
}

function toggleAdFormat(key) {
  const card = document.getElementById('afc-' + key);
  const check = document.getElementById('afck-' + key);
  const isChecked = !check.checked;
  check.checked = isChecked;
  card.classList.toggle('selected', isChecked);
  updateAdTotal();
}

function updateAdTotal() {
  const total = AD_FORMATS.reduce((s, f) => {
    const chk = document.getElementById('afck-' + f.key);
    const val = document.getElementById('afv-' + f.key);
    if (chk?.checked && val?.value) return s + (parseFloat(val.value) || 0);
    return s;
  }, 0);
  const el = document.getElementById('ad-total');
  if (el) el.textContent = fmtMoney(total);
}

function readAdFormats() {
  const result = {};
  AD_FORMATS.forEach(f => {
    const chk = document.getElementById('afck-' + f.key);
    const val = document.getElementById('afv-' + f.key);
    result[f.key] = { selected: chk?.checked || false, price: parseFloat(val?.value) || 0 };
  });
  return result;
}

// helper: returns { label, cls } for the overall advertiser profile of a company
function getAdvertiserSummary(c) {
  const hist = c.pub_history || {};
  const keys = Object.keys(hist).filter(pid => hist[pid].interest);
  if (!keys.length) return null;
  const pub = publications;
  const hasAtivo = keys.some(pid => { const p = getPub(pid); const h = hist[pid]; if (!p) return false; return calcAdvertiserBadge(h, p).includes('Ativo'); });
  const hasEx = keys.some(pid => { const p = getPub(pid); const h = hist[pid]; if (!p) return false; return calcAdvertiserBadge(h, p).includes('Ex-Anunciante'); });
  if (hasAtivo && hasEx) return { label: 'Ativo + Ex', cls: 'badge-ativo' };
  if (hasAtivo) return { label: 'Anunciante Ativo', cls: 'badge-ativo' };
  if (hasEx) return { label: 'Ex-Anunciante', cls: 'badge-ex' };
  return null;
}
function renderCompanies() {
  const q = (document.getElementById('co-search')?.value || '').toLowerCase();
  const sf = document.getElementById('co-status')?.value || '';
  const pf = document.getElementById('co-pub')?.value || '';
  const af = document.getElementById('co-adv')?.value || '';
  let data = companies.filter(c => {
    const txt = (c.company_name + ' ' + (c.fantasy_name || '') + ' ' + (c.cnpj || '') + ' ' + (c.city || '')).toLowerCase();
    const matchQ = !q || txt.includes(q);
    const matchS = !sf || c.status === sf;
    const matchP = !pf || (c.publication_ids || []).includes(pf);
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
    return `<tr>
      <td><div class="td-name">${c.fantasy_name || c.company_name}</div><div class="td-sub">${c.cnpj || c.city || ''}</div></td>
      <td><span class="badge ${STATUS[c.status]?.cls}"><span class="dot"></span>${STATUS[c.status]?.label}</span></td>
      <td><span class="${temp.cls}">${temp.icon} ${temp.label}</span></td>
      <td>${adv ? `<span class="${adv.cls}">${adv.label}</span>` : '<span style="color:var(--text3);font-size:11px">—</span>'}</td>
      <td style="font-size:12px">${fmtDate(c.followup_date)}</td>
      <td style="font-size:12px;color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(val)}</td>
      <td><div class="td-actions">
        <button class="btn btn-xs btn-ghost" onclick="openDetail('${c.id}')">👁</button>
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
  const pubChecks = publications.map(p => `<label class="pub-check-label"><input type="checkbox" value="${p.id}" ${(c?.publication_ids || []).includes(p.id) ? 'checked' : ''}> ${p.type === 'anuario' ? '📚' : '📰'} ${p.name}</label>`).join('');
  document.getElementById('m-body').innerHTML = `
    <div class="form-row">
      <div class="ff"><label>Razão Social *</label><input id="f-cn" value="${c?.company_name || ''}" placeholder="Nome jurídico"></div>
      <div class="ff"><label>Nome Fantasia</label><input id="f-fn" value="${c?.fantasy_name || ''}" placeholder="Nome comercial"></div>
      <div class="ff"><label>CNPJ <button type="button" class="btn-cnpj-lookup" onclick="lookupCNPJ()" title="Buscar dados pela Receita Federal">🔍 Buscar dados</button></label><input id="f-cnpj" value="${c?.cnpj || ''}" placeholder="00.000.000/0000-00" onkeydown="if(event.key==='Enter'){event.preventDefault();lookupCNPJ()}"></div>
      <div class="ff"><label>Insc. Estadual</label><input id="f-ie" value="${c?.state_reg || ''}" placeholder=""></div>
      <div class="ff span2"><label>Endereço</label><input id="f-addr" value="${c?.address || ''}" placeholder="Rua e número"></div>
      <div class="ff"><label>Bairro</label><input id="f-bairro" value="${c?.bairro || ''}" placeholder="Bairro"></div>
      <div class="ff"><label>Cidade</label><input id="f-city" value="${c?.city || ''}" placeholder=""></div>
      <div class="ff"><label>Estado</label><input id="f-state" value="${c?.state || ''}" placeholder="PR"></div>
      <div class="ff"><label>Segmento <span id="f-seg-hint" style="font-size:10px;color:var(--text3)"></span></label><input id="f-seg" value="${c?.segment || ''}" placeholder="Ex: Construção Civil"></div>
      <div class="ff"><label>Website</label><input id="f-web" value="${c?.website || ''}" placeholder="https://"></div>
    </div>
    <div class="section-divider">Negociação</div>
    <div class="form-row">
      <div class="ff"><label>Status *</label><select id="f-st">${Object.entries(STATUS).map(([k, v]) => `<option value="${k}"${c?.status === k ? ' selected' : ''}>${v.label}</option>`).join('')}</select></div>
      <div class="ff"><label>Data de Follow-up</label><input id="f-fu" type="date" value="${c?.followup_date || ''}"></div>
      <div class="ff"><label>Data de Fechamento</label><input id="f-cl" type="date" value="${c?.close_date || ''}"></div>
      <div class="ff"><label>Renovação</label><input id="f-rn" type="date" value="${c?.renewal_date || ''}"></div>
    </div>
    <div class="section-divider">Formatos de Anúncio</div>
    ${buildAdFormatsHtml(c?.ad_formats)}
    <div class="section-divider">Histórico de Participação em Publicações</div>
    <div id="pub-hist-inputs">${buildPubHistHtml(c?.pub_history)}</div>
    <div class="section-divider">Observações</div>
    <div class="ff"><textarea id="f-notes" placeholder="Informações adicionais…">${c?.notes || ''}</textarea></div>`;
  // Set initial total
  setTimeout(updateAdTotal, 50);
  document.getElementById('m-foot').innerHTML = `
    <button class="btn btn-ghost" onclick="closeModal()">Cancelar</button>
    <button class="btn btn-gold" onclick="saveCompany('${id || ''}')">💾 Salvar empresa</button>`;
  document.getElementById('ov').style.display = 'flex';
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
  const adFormats = readAdFormats();
  const totalFromFormats = AD_FORMATS.reduce((s, f) => { const fmt = adFormats[f.key]; return s + (fmt.selected ? (fmt.price || 0) : 0) }, 0);
  const pubHistory = readPubHistory();
  // derive publication_ids from pub_history (interest = any history entry)
  const pubIds = Object.keys(pubHistory).filter(pid => pubHistory[pid].interest);
  const data = {
    company_name: document.getElementById('f-cn').value.trim(),
    fantasy_name: document.getElementById('f-fn').value.trim() || null,
    cnpj: document.getElementById('f-cnpj').value.trim() || null,
    state_reg: document.getElementById('f-ie').value.trim() || null,
    address: document.getElementById('f-addr').value.trim() || null,
    bairro: document.getElementById('f-bairro').value.trim() || null,
    city: document.getElementById('f-city').value.trim() || null,
    state: document.getElementById('f-state').value.trim() || null,
    segment: document.getElementById('f-seg').value.trim() || null,
    website: document.getElementById('f-web').value.trim() || null,
    status: document.getElementById('f-st').value,
    deal_value: totalFromFormats || null,
    followup_date: document.getElementById('f-fu').value || null,
    close_date: document.getElementById('f-cl').value || null,
    renewal_date: document.getElementById('f-rn').value || null,
    notes: document.getElementById('f-notes').value.trim() || null,
    publication_ids: pubIds,
    pub_history: pubHistory,
    ad_formats: adFormats,
    created_by: currentUser.id,
  };
  if (!data.company_name) { toast('Razão social é obrigatória!', 'err'); return }
  let list = getCompanies();
  if (id) {
    const i = list.findIndex(c => c.id === id);
    if (i >= 0) { list[i] = { ...list[i], ...data }; dbWrite('companies', list[i], true); }
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), ...data };
    list.push(row);
    dbWrite('companies', row, false);
  }
  saveCompanies(list); toast(id ? 'Empresa atualizada!' : 'Empresa cadastrada!'); closeModal(); renderAll();
}

function delCompany(id) {
  if (!confirm('Excluir esta empresa? Contatos e interações também serão removidos.')) return;
  saveCompanies(getCompanies().filter(c => c.id !== id));
  saveContacts(getContacts().filter(c => c.company_id !== id));
  saveInteractions(getInteractions().filter(i => i.company_id !== id));
  dbDel('companies', id); // cascade no Supabase cuida dos contacts/interactions
  toast('Empresa excluída!'); renderAll();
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
  const pubs = (c.publication_ids || []).map(x => getPub(x)).filter(Boolean);
  document.getElementById('d-body').innerHTML = `
    <div class="dtabs">
      <div class="dtab ${tab === 'info' ? 'active' : ''}" onclick="renderDetailTab('${id}','info')">📋 Dados</div>
      <div class="dtab ${tab === 'contacts' ? 'active' : ''}" onclick="renderDetailTab('${id}','contacts')">👥 Contatos <span style="color:var(--text3)">${cos.length}</span></div>
      <div class="dtab ${tab === 'history' ? 'active' : ''}" onclick="renderDetailTab('${id}','history')">📜 Histórico <span style="color:var(--text3)">${ints.length}</span></div>
      <div class="dtab ${tab === 'pubs' ? 'active' : ''}" onclick="renderDetailTab('${id}','pubs')">📖 Publicações</div>
    </div>
    <div class="dcontent">${tab === 'info' ? dInfo(c) : tab === 'contacts' ? dContacts(id, cos) : tab === 'history' ? dHistory(id, ints) : dPubs(c, pubs)}</div>`;
}

function dInfo(c) {
  const totalVal = calcTotalValue(c);
  const hasFormats = c.ad_formats && AD_FORMATS.some(f => c.ad_formats[f.key]?.selected);
  return `<div class="info-grid">
    <div><div class="info-label">Razão Social</div><div class="info-value">${c.company_name || '—'}</div></div>
    <div><div class="info-label">Nome Fantasia</div><div class="info-value">${c.fantasy_name || '—'}</div></div>
    <div><div class="info-label">CNPJ</div><div class="info-value" style="font-family:'Geist Mono',monospace;font-size:12px">${c.cnpj || '—'}</div></div>
    <div><div class="info-label">Insc. Estadual</div><div class="info-value">${c.state_reg || '—'}</div></div>
    <div><div class="info-label">Endereço</div><div class="info-value">${c.address || '—'}</div></div>
    <div><div class="info-label">Cidade / UF</div><div class="info-value">${[c.city, c.state].filter(Boolean).join(' / ') || '—'}</div></div>
    <div><div class="info-label">Segmento</div><div class="info-value">${c.segment || '—'}</div></div>
    <div><div class="info-label">Website</div><div class="info-value">${c.website ? `<a href="${c.website}" target="_blank" style="color:var(--gold2)">${c.website}</a>` : '—'}</div></div>
  </div>
  <div style="margin:18px 0 12px;font-size:10px;color:var(--text3);letter-spacing:0.8px;text-transform:uppercase;border-bottom:1px solid var(--border);padding-bottom:8px">Negociação</div>
  <div class="info-grid">
    <div><div class="info-label">Follow-up</div><div class="info-value">${fmtDate(c.followup_date)}</div></div>
    <div><div class="info-label">Fechamento</div><div class="info-value">${fmtDate(c.close_date)}</div></div>
    <div><div class="info-label">Renovação</div><div class="info-value">${fmtDate(c.renewal_date)}</div></div>
    <div><div class="info-label">Valor Total</div><div class="info-value" style="color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(totalVal)}</div></div>
  </div>
  ${hasFormats ? `<div style="margin:14px 0 8px;font-size:10px;color:var(--text3);letter-spacing:0.8px;text-transform:uppercase">Formatos contratados</div>
  <div>${AD_FORMATS.filter(f => c.ad_formats?.[f.key]?.selected).map(f => `<span class="ad-chip"><span class="ad-chip-icon">${f.icon}</span>${f.label}<span class="ad-chip-val">${fmtMoney(c.ad_formats[f.key].price || 0)}</span></span>`).join('')}</div>` : ''}
  ${(() => {
      const adv = getAdvertiserSummary(c);
      const hist = c.pub_history || {};
      const entries = Object.keys(hist).filter(pid => hist[pid].interest).map(pid => { const p = getPub(pid); const h = hist[pid]; if (!p) return ''; const badge = calcAdvertiserBadge(h, p); return `<div style="display:flex;align-items:center;gap:8px;padding:6px 0;border-bottom:1px solid var(--border)"><span style="font-size:12px;flex:1">${p.name}</span>${badge}${h.editions ? `<span style="font-size:11px;color:var(--text3)">${h.editions}</span>` : ''}</div>`; }).filter(Boolean);
      if (!entries.length) return '';
      return `<div style="margin-top:14px"><div style="font-size:10px;color:var(--text3);letter-spacing:0.8px;text-transform:uppercase;margin-bottom:8px">Histórico de Publicações</div>${entries.join('')}</div>`;
    })()}
  ${c.notes ? `<div style="margin-top:16px;padding:14px;background:var(--bg3);border-radius:var(--r);border:1px solid var(--border);font-size:12.5px;color:var(--text2);line-height:1.6">${c.notes}</div>` : ''}
  <div style="margin-top:18px;display:flex;gap:8px">
    <button class="btn btn-sm btn-ghost" onclick="gerarPropostaEmail('${c.id}')">✉ Proposta por E-mail</button>
    ${c.status === 'fechado' ? `<button class="btn btn-sm btn-gold" onclick="gerarContrato('${c.id}','pdf')">📄 Autorização PDF</button><button class="btn btn-sm btn-ghost" onclick="gerarContrato('${c.id}','word')">📝 Word</button>` : ''}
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
            <div><div class="contact-name">${ct.name}</div><div class="contact-role">${ct.role || ''}</div></div>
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

function dPubs(c, pubs) {
  const hist = c.pub_history || {};
  if (!publications.length) return '<div class="empty"><div class="empty-ico">📖</div><div class="empty-txt">Nenhuma publicação cadastrada</div></div>';
  return publications.map(p => {
    const h = hist[p.id] || { interest: false, editions: '', is_active: null };
    const badge = calcAdvertiserBadge(h, p);
    return `<div class="pub-hist-card">
      <div class="pub-hist-header">
        <div class="pub-hist-name">${p.type === 'anuario' ? '📚' : '📰'} ${p.name}</div>
        ${badge}
      </div>
      ${h.editions ? `<div style="margin-top:2px">${h.editions.split(',').map(e => e.trim()).filter(Boolean).map(e => `<span class="edition-tag">${e}</span>`).join('')}</div>` : '<div style="font-size:11px;color:var(--text3)">Nenhuma edição registrada</div>'}
    </div>`;
  }).join('') + `<button class="btn btn-sm btn-ghost" style="margin-top:4px" onclick="openCompanyModal('${c.id}');closeDovKeep()">✎ Editar histórico</button>`;
}

function calcAdvertiserBadge(h, p) {
  if (!h.interest) return `<span class="badge-nunca">— Sem interesse</span>`;
  if (h.is_active === true) return `<span class="badge-ativo">✓ Anunciante Ativo</span>`;
  if (h.is_active === false) return `<span class="badge-ex">↩ Ex-Anunciante</span>`;
  return `<span class="badge-nunca">— Sem classificação</span>`;
}

function buildPubHistHtml(existing) {
  if (!publications.length) return '<div style="color:var(--text3);font-size:12px">Nenhuma publicação cadastrada em Publicações.</div>';
  return publications.map(p => {
    const h = (existing || {})[p.id] || { interest: false, editions: '', is_active: null };
    return `<div class="pub-hist-card" id="phc-${p.id}">
      <div class="pub-hist-header" style="margin-bottom:8px">
        <label style="display:flex;align-items:center;gap:8px;cursor:pointer;font-size:13px;font-weight:500">
          <input type="checkbox" id="phi-${p.id}" ${h.interest ? 'checked' : ''} style="width:15px;height:15px;accent-color:var(--gold);cursor:pointer" onchange="togglePubHist('${p.id}')">
          ${p.type === 'anuario' ? '📚' : '📰'} ${p.name}
        </label>
        <div id="phbadge-${p.id}">${calcAdvertiserBadge(h, p)}</div>
      </div>
      <div id="phdetail-${p.id}" style="${h.interest ? '' : 'display:none'}">
        <div style="display:grid;grid-template-columns:1fr auto;gap:10px;align-items:end">
          <div class="ff">
            <label>Edições em que participou <span style="color:var(--text3);font-weight:400">(separe por vírgula)</span></label>
            <input id="phe-${p.id}" value="${h.editions || ''}" placeholder="Ex: 2022, 2023, 2024" oninput="updatePubBadge('${p.id}')">
          </div>
          <div class="ff">
            <label>Classificação</label>
            <select id="phs-${p.id}" onchange="updatePubBadge('${p.id}')">
              <option value="" ${h.is_active === null ? 'selected' : ''}>— Sem classificação</option>
              <option value="true" ${h.is_active === true ? 'selected' : ''}>✓ Anunciante Ativo</option>
              <option value="false" ${h.is_active === false ? 'selected' : ''}>↩ Ex-Anunciante</option>
            </select>
          </div>
        </div>
        <div style="font-size:10px;color:var(--text3);margin-top:6px">
          💡 Digite as edições separadas por vírgula. Ex: 2022, 2023, 2024
        </div>
      </div>
    </div>`;
  }).join('');
}

function togglePubHist(pid) {
  const checked = document.getElementById('phi-' + pid).checked;
  const detail = document.getElementById('phdetail-' + pid);
  if (detail) detail.style.display = checked ? '' : 'none';
  updatePubBadge(pid);
}

function updatePubBadge(pid) {
  const p = getPub(pid); if (!p) return;
  const chk = document.getElementById('phi-' + pid);
  const eds = document.getElementById('phe-' + pid);
  const sel = document.getElementById('phs-' + pid);
  const badgeEl = document.getElementById('phbadge-' + pid);
  if (!chk || !badgeEl) return;
  const h = {
    interest: chk.checked,
    editions: eds?.value || '',
    is_active: sel?.value === '' ? null : sel?.value === 'true'
  };
  badgeEl.innerHTML = calcAdvertiserBadge(h, p);
}

function readPubHistory() {
  const result = {};
  publications.forEach(p => {
    const chk = document.getElementById('phi-' + p.id);
    const eds = document.getElementById('phe-' + p.id);
    const sel = document.getElementById('phs-' + p.id);
    result[p.id] = {
      interest: chk?.checked || false,
      editions: eds?.value?.trim() || '',
      is_active: !sel || sel.value === '' ? null : sel.value === 'true'
    };
  });
  return result;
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
  document.getElementById('m-body').innerHTML = `
    <div class="form-row">
      <div class="ff span2"><label>Nome completo *</label><input id="ct-n" value="${ct?.name || ''}" placeholder="Nome do contato"></div>
      <div class="ff"><label>Cargo / Função</label><input id="ct-r" value="${ct?.role || ''}" placeholder="Ex: Gerente de Marketing"></div>
      <div class="ff"><label>Departamento</label><input id="ct-d" value="${ct?.department || ''}" placeholder="Ex: Marketing"></div>
      <div class="ff"><label>Telefone</label><input id="ct-p" value="${ct?.phone || ''}" placeholder="(41) 9 9999-9999"></div>
      <div class="ff"><label>WhatsApp</label><input id="ct-w" value="${ct?.whatsapp || ''}" placeholder="(41) 9 9999-9999"></div>
      <div class="ff span2"><label>E-mail</label><input id="ct-e" value="${ct?.email || ''}" placeholder="email@empresa.com.br"></div>
    </div>`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Cancelar</button><button class="btn btn-gold" onclick="saveContact('${cid || ''}','${compId}')">💾 Salvar</button>`;
  document.getElementById('ov').style.display = 'flex';
}

// Keep original for direct use (not from detail)
function openContactModal(cid, compId) { openContactModalOnTop(cid, compId) }

function saveContact(id, companyId) {
  const data = { company_id: companyId, name: document.getElementById('ct-n').value.trim(), role: document.getElementById('ct-r').value.trim() || null, department: document.getElementById('ct-d').value.trim() || null, phone: document.getElementById('ct-p').value.trim() || null, whatsapp: document.getElementById('ct-w').value.trim() || null, email: document.getElementById('ct-e').value.trim() || null };
  if (!data.name) { toast('Nome é obrigatório!', 'err'); return }
  let list = getContacts();
  if (id) {
    const i = list.findIndex(c => c.id === id);
    if (i >= 0) { list[i] = { ...list[i], ...data }; dbWrite('contacts', list[i], true); }
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), ...data };
    list.push(row);
    dbWrite('contacts', row, false);
  }
  saveContacts(list); contacts = list;
  toast(id ? 'Contato atualizado!' : 'Contato adicionado!');
  closeModal();
  renderAll();
  // Refresh detail if open
  if (currentDetailId === companyId) { renderDetailTab(companyId, 'contacts') }
}

function delContact(id, companyId) {
  if (!confirm('Excluir este contato?')) return;
  saveContacts(getContacts().filter(c => c.id !== id));
  contacts = getContacts();
  dbDel('contacts', id);
  toast('Contato excluído!'); renderAll();
  if (currentDetailId === companyId) renderDetailTab(companyId, 'contacts');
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
  const list = getInteractions(); list.push(data); saveInteractions(list);
  dbWrite('interactions', data, false);
  toast('Interação registrada!'); closeModal(); renderAll();
  if (currentDetailId === companyId) renderDetailTab(companyId, 'history');
}

function delInteraction(id) {
  if (!confirm('Excluir esta interação?')) return;
  saveInteractions(getInteractions().filter(i => i.id !== id));
  dbDel('interactions', id);
  toast('Interação excluída!'); renderAll();
  if (currentDetailId) renderDetailTab(currentDetailId, 'history');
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
  let list = getPubs();
  if (id) {
    const i = list.findIndex(p => p.id === id);
    if (i >= 0) { list[i] = { ...list[i], ...data }; dbWrite('publications', list[i], true); }
  } else {
    const row = { id: uid(), created_at: new Date().toISOString(), ...data };
    list.push(row);
    dbWrite('publications', row, false);
  }
  savePubs(list); toast(id ? 'Publicação atualizada!' : 'Publicação cadastrada!'); closeModal(); renderAll();
}

function delPub(id) { if (!confirm('Excluir esta publicação?')) return; savePubs(getPubs().filter(p => p.id !== id)); dbDel('publications', id); toast('Publicação excluída!'); renderAll() }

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
  if (btn) { btn.disabled = true; btn.textContent = 'Salvando…'; }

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
  if (!confirm('Remover este usuário do sistema?\n\nNota: para revogar o acesso completamente, delete também no painel do Supabase → Authentication → Users.')) return;
  await supa.from('profiles').delete().eq('id', id);
  saveUsers(getUsers().filter(u => u.id !== id));
  toast('Usuário removido!'); renderAdmin();
}

// ═══════════════════════════════════════════
//  IMPORT MODAL
// ═══════════════════════════════════════════
function openImportModal() {
  document.getElementById('m-title').textContent = 'Importar Clientes via Planilha';
  document.getElementById('modal').className = 'modal';
  document.getElementById('m-body').innerHTML = `
    <div style="background:var(--gold-bg);border:1px solid var(--gold-border);border-radius:var(--r);padding:12px 14px;margin-bottom:16px;font-size:12px;color:var(--gold2)">
      ⚠ Aguardando planilha modelo do Douglas. Quando receber, envie para criar o importador exato.
    </div>
    <div style="font-size:12px;color:var(--text2);margin-bottom:12px">Colunas esperadas na planilha (CSV ou Excel):</div>
    <div class="import-preview">
      <div style="font-family:'Geist Mono',monospace;font-size:11px;color:var(--text3)">
        razao_social | nome_fantasia | cnpj | cidade | estado | segmento | status | contato_nome | contato_cargo | contato_telefone | contato_email | publicacoes | valor | followup_data | observacoes
      </div>
    </div>
    <div style="margin-top:16px">
      <label class="import-zone" id="import-zone" onclick="document.getElementById('import-file').click()">
        <div class="import-zone-icon">📥</div>
        <div class="import-zone-txt">Clique para selecionar o arquivo</div>
        <div class="import-zone-sub">CSV ou Excel (.xlsx) — máx. 1000 linhas</div>
      </label>
      <input type="file" id="import-file" accept=".csv,.xlsx,.xls" style="display:none" onchange="handleImportFile(this)">
    </div>
    <div id="import-preview-result"></div>`;
  document.getElementById('m-foot').innerHTML = `<button class="btn btn-ghost" onclick="closeModal()">Fechar</button><button class="btn btn-gold" id="btn-import-confirm" style="display:none" onclick="confirmImport()">✓ Importar dados</button>`;
  document.getElementById('ov').style.display = 'flex';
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
  let added = 0;
  const list = getCompanies();
  const newRows = [];
  importData.forEach(row => {
    const name = row.razao_social || row['razão social'] || row.company_name || '';
    if (!name) return;
    const st = row.status?.toLowerCase();
    const statusMap = { 'prospect': 'prospect', 'em negociação': 'em_negociacao', 'negociação': 'em_negociacao', 'fechado': 'fechado', 'negativado': 'negativado' };
    const item = { id: uid(), created_at: new Date().toISOString(), company_name: name, fantasy_name: row.nome_fantasia || null, cnpj: row.cnpj || null, city: row.cidade || null, state: row.estado || null, segment: row.segmento || null, status: statusMap[st] || 'prospect', deal_value: parseFloat(row.valor) || null, followup_date: row.followup_data || null, notes: row.observacoes || null, publication_ids: [], ad_formats: {}, created_by: currentUser.id };
    list.push(item); newRows.push(item); added++;
  });
  saveCompanies(list);
  if (newRows.length) dbBatch('companies', newRows);
  toast(`${added} empresas importadas!`); closeModal(); renderAll(); importData = [];
}

// ═══════════════════════════════════════════
//  HELPERS
// ═══════════════════════════════════════════
function populateFilters() {
  const ps = document.getElementById('co-pub');
  if (ps) ps.innerHTML = '<option value="">Todas as publicações</option>' + publications.map(p => `<option value="${p.id}">${p.name}</option>`).join('');
  const ic = document.getElementById('int-company');
  if (ic) ic.innerHTML = '<option value="">Todas as empresas</option>' + [...companies].sort((a, b) => (a.fantasy_name || a.company_name).localeCompare(b.fantasy_name || b.company_name)).map(c => `<option value="${c.id}">${c.fantasy_name || c.company_name}</option>`).join('');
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
  else if (pg === 'email_bulk') { renderBulkList(); populateBulkPubFilter(); }
  else if (pg === 'config') loadConfig();
}

// ═══════════════════════════════════════════
//  CONFIG
// ═══════════════════════════════════════════
function getConfig() {
  return S.get('config') || {
    name: '', cnpj: '', addr: '', tel: '', email: '', rep: '', sign: '',
    contract_text: 'O presente instrumento tem por objeto a veiculação de material publicitário nas publicações indicadas, nas condições estabelecidas neste documento. O anunciante autoriza a publicação do material fornecido e se responsabiliza pelo conteúdo veiculado.',
    email_sig: '', meta_mensal: '', meta_anual: ''
  };
}
function saveConfig() {
  const cfg = {
    name: document.getElementById('cfg-name').value.trim(),
    cnpj: document.getElementById('cfg-cnpj').value.trim(),
    addr: document.getElementById('cfg-addr').value.trim(),
    tel: document.getElementById('cfg-tel').value.trim(),
    email: document.getElementById('cfg-email').value.trim(),
    rep: document.getElementById('cfg-rep').value.trim(),
    sign: document.getElementById('cfg-sign').value.trim(),
    contract_text: document.getElementById('cfg-contract-text').value.trim(),
    email_sig: document.getElementById('cfg-email-sig').value.trim(),
    meta_mensal: document.getElementById('cfg-meta-mensal').value.trim(),
    meta_anual: document.getElementById('cfg-meta-anual').value.trim(),
  };
  S.set('config', cfg);
  supa.from('config').update(cfg).eq('id', 1)
    .then(({ error }) => { if (error) console.error('[db] config', error.message); });
  toast('Configurações salvas!');
}
function loadConfig() {
  const cfg = getConfig();
  document.getElementById('cfg-name').value = cfg.name || '';
  document.getElementById('cfg-cnpj').value = cfg.cnpj || '';
  document.getElementById('cfg-addr').value = cfg.addr || '';
  document.getElementById('cfg-tel').value = cfg.tel || '';
  document.getElementById('cfg-email').value = cfg.email || '';
  document.getElementById('cfg-rep').value = cfg.rep || '';
  document.getElementById('cfg-sign').value = cfg.sign || '';
  document.getElementById('cfg-contract-text').value = cfg.contract_text || '';
  document.getElementById('cfg-email-sig').value = cfg.email_sig || '';
  document.getElementById('cfg-meta-mensal').value = cfg.meta_mensal || '';
  document.getElementById('cfg-meta-anual').value = cfg.meta_anual || '';
}

// ═══════════════════════════════════════════
//  CONTRATOS
// ═══════════════════════════════════════════
function renderContratos() {
  const q = (document.getElementById('ct-search')?.value || '').toLowerCase();
  const closed = companies.filter(c => c.status === 'fechado' && (!q || (c.company_name + ' ' + (c.fantasy_name || '')).toLowerCase().includes(q)));
  const el = document.getElementById('contratos-list');
  if (!closed.length) { el.innerHTML = '<div class="empty"><div class="empty-ico">📋</div><div class="empty-txt">Nenhuma empresa com status "Fechado" encontrada</div></div>'; return }
  el.innerHTML = `<table><thead><tr><th>Empresa</th><th>Formatos</th><th>Valor</th><th>Fechamento</th><th></th></tr></thead><tbody>${closed.map(c => {
    const hasFormats = c.ad_formats && AD_FORMATS.some(f => c.ad_formats[f.key]?.selected);
    const val = calcTotalValue(c);
    return `<tr>
      <td><div class="td-name">${c.fantasy_name || c.company_name}</div><div class="td-sub">${c.cnpj || ''}</div></td>
      <td style="font-size:12px;color:var(--text2)">${hasFormats ? AD_FORMATS.filter(f => c.ad_formats?.[f.key]?.selected).map(f => f.label).join(', ') : '—'}</td>
      <td style="font-size:12px;color:var(--green);font-family:'Geist Mono',monospace">${fmtMoney(val)}</td>
      <td style="font-size:12px">${fmtDate(c.close_date)}</td>
      <td><div class="td-actions">
        <button class="btn btn-sm btn-gold" onclick="gerarContrato('${c.id}','pdf')">📄 PDF</button>
        <button class="btn btn-sm btn-ghost" onclick="gerarContrato('${c.id}','word')">📝 Word</button>
        <button class="btn btn-sm btn-ghost" onclick="gerarPropostaEmail('${c.id}')">✉ Proposta</button>
      </div></td>
    </tr>`;
  }).join('')}</tbody></table>`;
}

function gerarContrato(companyId, format = 'pdf') {
  const c = getCompany(companyId);
  if (!c) return;
  const cfg = getConfig();
  const cos = contacts.filter(ct => ct.company_id === companyId);
  const pubs = (c.publication_ids || []).map(id => getPub(id)).filter(Boolean);
  const formats = AD_FORMATS.filter(f => c.ad_formats?.[f.key]?.selected);
  const totalVal = calcTotalValue(c);
  const today = new Date().toLocaleDateString('pt-BR', { day: '2-digit', month: 'long', year: 'numeric' });
  const num = `${new Date().getFullYear()}${String(companies.filter(x => x.status === 'fechado').findIndex(x => x.id === companyId) + 1).padStart(3, '0')}`;

  if (format === 'word') {
    gerarContratoWord(c, cfg, cos, pubs, formats, totalVal, today, num);
    return;
  }

  // ── PDF — Autorização de Publicidade ──────────────────────
  const co = cos[0] || {};
  const html = `<!DOCTYPE html>
<html lang="pt-BR"><head><meta charset="UTF-8"><title>Autorização ${num}</title>
<style>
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
  .fr{display:flex;gap:10px;margin-bottom:5px}
  .fr:last-child{margin-bottom:0}
  .f{flex:1;min-width:0}
  .f.w2{flex:2}.f.w3{flex:3}
  .fl{font-size:7pt;color:#444;margin-bottom:2px;text-transform:uppercase;letter-spacing:0.3px}
  .fv{border-bottom:1px solid #000;min-height:15px;font-size:9pt;padding-bottom:1px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
  .fmt-row{display:flex;flex-wrap:wrap;gap:5px 16px;align-items:center;padding:6px 8px}
  .fi{display:flex;align-items:center;gap:4px;font-size:8.5pt;white-space:nowrap}
  .chk{width:12px;height:12px;border:1.5px solid #000;display:inline-flex;align-items:center;justify-content:center;font-size:9pt;flex-shrink:0;font-weight:bold;line-height:1}
  .vp{display:grid;grid-template-columns:1fr 1fr}
  .vpc{border-right:1px solid #000;padding:6px 8px}
  .vpc:last-child{border-right:none}
  .vpl{font-size:7.5pt;font-weight:bold;text-transform:uppercase;letter-spacing:0.3px}
  .vpv{border-bottom:1px solid #000;min-height:14px;font-size:9pt;padding-bottom:1px;margin:2px 0 6px}
  .al{display:flex;flex-wrap:wrap;gap:6px 14px;margin-bottom:5px}
  .al:last-child{margin-bottom:0}
  .sig-grid{display:grid;grid-template-columns:1fr 1fr;gap:48px;margin-top:14px}
  .sig{text-align:center}
  .sig-line{border-top:1px solid #000;margin-top:40px;padding-top:4px}
  .sig-lbl{font-size:7.5pt;font-weight:bold;text-transform:uppercase;letter-spacing:0.3px}
  .sig-sub{font-size:7.5pt;color:#444;margin-top:3px}
  .date-row{text-align:right;font-size:8.5pt;margin-top:8px}
  .print-btn{text-align:center;margin-top:16px}
  @media print{body{padding:10px 20px}.print-btn{display:none}}
</style></head><body>

<div class="header">
  <div class="logo-wrap">
    <svg width="44" height="44" viewBox="0 0 44 44" xmlns="http://www.w3.org/2000/svg">
      <rect width="44" height="44" rx="4" fill="#1a3a6b"/>
      <path d="M8 12 Q22 8 36 12 L36 34 Q22 30 8 34 Z" fill="#fff" opacity="0.15"/>
      <path d="M8 12 Q22 8 22 8 L22 34 Q22 30 8 34 Z" fill="#fff" opacity="0.25"/>
      <path d="M36 12 Q22 8 22 8 L22 34 Q22 30 36 34 Z" fill="#fff" opacity="0.1"/>
      <line x1="22" y1="8" x2="22" y2="34" stroke="#fff" stroke-width="1.5" opacity="0.8"/>
      <text x="22" y="29" font-size="10" text-anchor="middle" fill="#fff" font-family="Arial" font-weight="bold" letter-spacing="1">PUBL</text>
    </svg>
    <div class="logo-text">
      <strong>PUBLIC</strong>
      <small>Projetos Editoriais</small>
    </div>
  </div>
  <div class="co-details">
    Eidicleide Antunes de Farias Editora Epp<br>
    CNPJ: 07.775.733/0001-47 &nbsp;&middot;&nbsp; Insc. Estadual: 117.236.086.118<br>
    Rua Lucerna, 354 - CEP 02348-000 - São Paulo/SP<br>
    Fone: 11 3294 0051 / 3294 0052<br>
    www.publicbrasil.com.br &nbsp;&middot;&nbsp; gilberto@publicbrasil.com.br
  </div>
  <div class="doc-info">
    <strong>Autorização de Publicidade</strong>
    <em>Nº ${num}</em>
    <em style="font-size:7.5pt;color:#555;margin-top:2px">${today}</em>
    ${pubs.length ? `<em style="font-size:7.5pt;color:#555;margin-top:2px">${pubs.map(p => p.name).join(', ')}</em>` : ''}
  </div>
</div>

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
</div>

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
    </div>
    <div class="fr">
      <div class="f w3"><div class="fl">Endereço</div><div class="fv">${c.address || ''}</div></div>
      <div class="f w2"><div class="fl">Bairro</div><div class="fv">${c.bairro || ''}</div></div>
    </div>
    <div class="fr">
      <div class="f w2"><div class="fl">Cidade</div><div class="fv">${[c.city, c.state].filter(Boolean).join(' / ') || ''}</div></div>
      <div class="f w2"><div class="fl">Contato Financeiro</div><div class="fv">${co.name || ''}</div></div>
      <div class="f w2"><div class="fl">E-Mail Faturamento</div><div class="fv">${co.email || ''}</div></div>
    </div>
  </div>
</div>

<div class="section">
  <div class="sec-title">Espaço / Formato</div>
  <div class="fmt-row">
    ${AD_FORMATS.map(f => {
      const sel = c.ad_formats?.[f.key]?.selected;
      const price = c.ad_formats?.[f.key]?.price;
      return `<div class="fi"><div class="chk">${sel ? '&#10003;' : '&nbsp;'}</div> ${f.label}${sel && price ? ` <span style="font-size:7.5pt;color:#555">(${fmtMoney(price)})</span>` : ''}</div>`;
    }).join('')}
  </div>
</div>

<div class="section">
  <div class="sec-title">Valor / Pagamento</div>
  <div class="vp">
    <div class="vpc">
      <div class="vpl">Tabela</div><div class="vpv">&nbsp;</div>
      <div class="vpl">Bruto</div><div class="vpv">${totalVal ? fmtMoney(totalVal) : '&nbsp;'}</div>
      <div class="vpl">Líquido</div><div class="vpv">&nbsp;</div>
    </div>
    <div class="vpc">
      <div class="vpl">Quantidade de parcelas</div><div class="vpv">&nbsp;</div>
      <div class="vpl">Valor das parcelas: R$</div><div class="vpv">&nbsp;</div>
      <div class="vpl">Data de vencimento</div><div class="vpv">&nbsp;</div>
    </div>
  </div>
</div>

<div class="section">
  <div class="sec-title">Anúncio</div>
  <div class="sec-body" style="padding:5px 8px">
    <div class="al">
      <div class="fi"><div class="chk">&nbsp;</div> Produzido pela Public Brasil</div>
      <div class="fi"><div class="chk">&nbsp;</div> Produzido pelo cliente</div>
      <div class="fi"><div class="chk">&nbsp;</div> Com agência</div>
    </div>
    <div class="al">
      <div class="fi"><div class="chk">&nbsp;</div> Sem agência</div>
      <div class="fi"><div class="chk">&nbsp;</div> Sem custo para a Public Brasil</div>
      <div class="fi"><div class="chk">&nbsp;</div> Com custo para a Public Brasil</div>
    </div>
  </div>
</div>

<div class="section">
  <div class="sec-title">Especificação Técnica do Anúncio</div>
  <div class="sec-body">
    <div class="fr"><div class="f w2"><div class="fl">Prazo para entrega até</div><div class="fv">&nbsp;</div></div><div class="f w3"></div></div>
    <div style="font-size:7.5pt;color:#444;margin-top:5px">Os arquivos devem ser enviados em alta resolução com marcas de corte nos formatos: PDF, JPG ou TIF.</div>
  </div>
</div>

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

${c.notes ? `<div style="margin-top:10px;font-size:8pt;color:#444;border-top:1px solid #ddd;padding-top:6px"><strong>Observações:</strong> ${c.notes}</div>` : ''}

<div class="print-btn">
  <button onclick="window.print()" style="background:#1a3a6b;color:#fff;border:none;padding:10px 28px;border-radius:6px;font-size:13px;font-weight:600;cursor:pointer">🖨 Imprimir / Salvar PDF</button>
</div>
</body></html>`;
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
    AlignmentType, WidthType, BorderStyle, ShadingType, HeadingLevel,
    VerticalAlign, UnderlineType } = window.docx;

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
//  EMAIL EM MASSA — lista para copiar/colar
// ═══════════════════════════════════════════
function populateBulkPubFilter() {
  const el = document.getElementById('bulk-pub');
  if (el) el.innerHTML = '<option value="">Todas</option>' + publications.map(p => `<option value="${p.id}">${p.name}</option>`).join('');
}
function renderBulkList() {
  const sf = document.getElementById('bulk-status')?.value || '';
  const pf = document.getElementById('bulk-pub')?.value || '';
  const list = companies.filter(c => (!sf || c.status === sf) && (!pf || (c.publication_ids || []).includes(pf)));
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
  const list = companies.filter(c => (!sf || c.status === sf) && (!pf || (c.publication_ids || []).includes(pf)));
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
//  IMPORTAÇÃO LISTA MINERAÇÃO (377 empresas)
// ═══════════════════════════════════════════
const LISTA_MINERACAO = ["3M", "A4 SOLUTIONS SOLUCOES EM TECNOLOGIA EIRELI", "ABCDUST TECHNOLOGIES CORP.", "ABRACAL - ASSOCIACAO BRASILEIRA DOS PRODUTORES DE CALCARIO AGRICOLA", "AÇOS ECOPLAN", "AÇOVISA INDÚSTRIA E COMERCIO DE AÇOS ESPECIAIS", "AERZEN DO BRASIL LTDA", "AG TRADE", "AIZ INDUSTRIA DE MAQUINAS E IMPLEMENTOS LTDA", "AJCE BRASIL", "ALCOA ALUMINIO S/A", "ALCOA WORLD ALUMINA BRASIL LTDA", "ALEF", "Alehsi & Partners", "ALPHENZ", "ALTA PERFORMANCE - O SHOPPING A MINERAÇÃO", "ALTAVE INDUSTRIA COM. E EXP DE AERONAVES S/A", "ALVAREZ & MARSAL CONSULTORIA EM INFRAESTRUTURA LTDA.", "AMARILLO MINERACAO DO BRASIL LTDA", "AMG BRASIL S/A", "ANDRITZ SEPARATION INDÚSTRIA E COMÉRCIO DE EQUIPAMENTOS DE FILTRAÇÃO LTDA", "ANHANGUERA FERRAMENTAS", "ANTARES ACOPLAMENTOS LTDA", "ANTEA GROUP", "Aquamec Brasil", "ARCELORMITTAL BRASIL S/A", "ARMAC LOCACAO LOGISTICA E SERVICOS LTDA", "ASSOCIACAO NACIONAL DA INDUSTRIA CERAMICA - ANICER", "ATHOX CONSULTORIA", "Atlanta", "AUMA AUTOMAÇÃO", "AURA BRASIL", "AURABRASIL - TRANSPORTES MÁQUINAS E EQUIPAMENTOS LTDA", "AVALIPER", "AVANCO FFALEGAL", "AVG EMPREENDIMENTOS MINERARIOS S/A", "AXIS SHIPPING AGENCIAMENTO DE CARGAS LTDA", "AZEVEDO SETTE ADVOGADOS", "AZUL PACK FILMES E EMBALAGENS LTDA", "BASF", "BEIJING JINFAIRS", "Betomaq Industrial Ltda", "BHP BILLITON BRASIL LTDA", "BKT EUROPE SRL", "BR Matozinhos Fundições Ltda / IGNA", "Brasil84 Publicidade e Propaganda LTDA - AGÊNCIA DO INVEST", "Brazauro Recursos Minerais", "BRIGHTLED ILUMINACAO LTDA", "Briskcom Ltda", "CARBONIFERA DO CAMBUI EIRELI", "CASA DAS VÁLVULAS COMÉRCIO DE EQUIPAMENTOS HIDRÁULICOS INDUSTRIAIS LTDA", "CASA DOS VENTOS", "Caterpillar Brasil Ltda - Divisão Industrial de Sistemas de Energia", "CCPS - CENTER FOR CHEMICAL PROCESS SAFETY", "CCQM", "CEQ Rental", "CERTIMINE", "CIMFLEX", "CITIC HIC BRASIL LTDA", "CLIMATEMPO", "CN SINALIZAÇÃO", "COLSON DO BRASIL", "Companhia Baiana de Produção Mineral - CBPM", "COMPANHIA BRASILEIRA DE METALURGIA E MINERACAO - CBMM", "COMPANHIA DE DESENVOLVIMENTO DE MINAS GERAIS - CODEMGE", "Conductix-Wampfler Equipamentos Industriais Ltda", "CONFAB INDUSTRIAL SOCIEDADE ANONIMA", "Consulado EUA", "CONTINENTAL FERRAMENTAS", "Coutec Comércio e Serviços Ltda", "CPE COMERCIO DE EQUIPAMENTOS TOPOGRAFICOS LTDA", "CPRM", "CRENLO / QUICKE", "CSN Mineração", "CTQ COMERCIO - IMPORTACAO E EXPORTACAO LTDA / CALLTORQUE", "CZM INDÚSTRIA DE EQUIPAMENTOS S.A.", "DATA ENGENHARIA LTDA", "DEL REY FILTROS", "DELOITTE", "DF+ Engenharia Geotécnica e Recursos Hidricos", "Dgrande Tecnologia em Movimentação", "DIALOG", "Direxa Engineering do Brasil", "dpunion", "DRÄGER SAFETY DO BRASIL EQUIPAMENTOS DE SEGURANÇA LTDA", "DVP BRASIL", "DYNAMOX S.A", "EBP BRASIL CONSULTORIA E ENGENHARIA AMBIENTAL LTDA.", "ECOLAB - NALCO WATER", "EDEM AGRO MINERAIS", "edem mineração/bautech/terra goyana", "EDRAL", "Eletro Induzidos Ltda", "ELETRO IZIDORO", "ELETRON HYTERA", "Envimat", "EQUACIONAL ELETRICA E MECANICA LTDA", "ERIEZ FLOTATION", "ERO COPPER CORP.", "EVONIK BRASIL", "EXE MINERAL", "EXTRA MAQUINAS", "EY", "FAGUNDES CONSTRUÇÃO E MINERAÇÃO", "FALCONI", "FAMAC INDÚSTRIA DE MÁQUINAS LTDA", "FARO TECHNOLOGIES DO BRASIL LTDA", "FB Equipamentos", "FENIX COMÉRCIO IMPORTAÇÃO E EXPORTAÇÃO LTDA", "FERRAMENTAS GEDORE DO BRASIL S.A", "FERRAMENTAS GERAIS", "FIDES MINING MINERADORA S/A", "FIORI", "Firefly", "FLAPA", "Flexbimec", "Fluke do Brasil", "Flutrol Solução em Alta Pressão", "Foraco Servitec", "FRASER ALEXANDER", "FRIATEC", "Fundição Mademil", "FUNDSOLO", "FURUKAWA", "G5 INSTRUMENTOS", "Gamape", "GBR Comunicação", "GEBR PFEIFFER", "GEOBRUGG", "GEOCONTROLE BR SONDAGENS S.A.", "GEOFOCUS", "gepef", "GET TRACTOR", "Girotti", "GLP Laboratório", "GOODYEAR", "GRIPMASTER INDÚSTRIA, COMÉRCIO E SOLUÇÕES EM BORRACHA LTDA", "Grupo AIZ", "Grupo Apia", "GRUPO ENEL", "GRUPO ENERGIA - ENERGIA CONSULT - ENGENHARIA, CONSULTORIA E GERENCIAMENTO DE PROJETOS LTDA", "GRUPO HOBI", "GRUPO MS", "GRUPO MINAS LASER", "GRUPO RECH", "GRUPO SM METAIS", "GRUPO TIMBER", "Grupo Toniolo", "GRUPO UNITÁ", "GRUPO VIA MAQUINAS", "GSM MINERACAO LTDA", "GUAPORE CONTAINERS EIRELI / FRIGOBOX", "HANDELMAQ", "HATCH CONSULTORIA E GERENCIAMENTO DE EMPREENDIMENTOS LTDA.", "HAZEMAG DO BRASIL LTDA", "HEAD5 ENGENHARIA LTDA", "HELUKABEL DO BRASIL LTDA", "HENGLI BRASIL LTDA", "HERCAL METALÚRGICA", "HERCULANO MINERAÇÃO", "Hércules Motores Elétrico Ltda", "HILTI DO BRASIL", "Hollbras Industrial Filtration", "HTB ENGRNHARIA", "HUESKER LTDA", "Hytec Automação Industrial Ltda", "Hytera Eletron", "HYVA DO BRASIL HIDRÁULICA LTDA", "ICZ - INSTITUTO DE METAIS NAO FERROSOS", "IEC-INSTALAÇÕES E ENGENHARIA DE CORROSÃO LTDA", "IFM ELECTRONIC", "IMDEX DO BRASIL INDUSTRIA E COMERCIO LTDA", "IMEPEL INDÚSTRIA MECÂNICA LTDA", "IMIC", "IN NOVA METALMECANICA DO BRASIL EIRELI", "INBRAPE", "INDUSTRIA MECANICA PANEGOSSI LTDA", "INDUSTRIA MECANICA PANEGOSSI LTDA", "INDÚSTRIA PANEGOSSI", "INFRABRASIL OBRAS PESADAS E MINERAÇÃO LTDA", "injecia", "Instituto de Pesquisa, Educação e Tecnologia Ltda", "INSTITUTO DE TECNOLOGIA E DESENVOLVIMENTO DE MINAS GERAIS LTDA – H&P Solutions", "INTERFUSÃO", "INVEST MINAS INSTITUTO DE DESENVOLVIMENTO INTEGRADO DE MINAS GERAIS", "IPETEC", "IQR", "ITAL HANNAY", "ITALPRATES", "ITR S.A", "ituran", "Jaguar Mining", "Jemp Máquinas & Equipamentos", "JINGJIN DO BRASIL REPRESENTAÇÕES COMERCIAIS LTDA", "JOHNIS TONIOLO LTDA", "Kao do Brasil Representação Comercial Ltda", "karcher", "KAWASAKI", "KEPLER WEBER S/A.", "KLUBER LUBRICATION LUBRIFICANTES ESPECIAIS LTDA.", "KONNX ELÉTRICA", "KOT ENGENHARIA", "KS EQUIPAMENTOS INDUSTRIAIS LTDA", "KTR Do Brasil", "Lafaete Locação", "Lanfranco Amsud Comércio e Importação de Fixadores Ltda", "LATINA PROJETOS CIVIS E ASSOCIADOS LTDA", "Leão Energia", "lider rolamentos", "Lincoln Electric do Brasil", "LLK", "M&K LOGISTIC", "M.A.D. Moura Roletes", "Magotteaux Brasil LTDA", "MAMUTH TRANSPORTE DE MÁQUINAS LTDA", "MANEJEBEM", "MANUCHAR BRASIL", "maquimp", "Marrari Automação", "Maxi Trust Power Ltda", "MECAN", "Meinhardt Goup", "METALÚRGICA FUNDIBRONZE FUNDIÇÃO DE BRONZE E USINAGEM EIRELI", "Mettal Forma", "MIB MINERAÇÃO", "MILWAUKEE BRASIL", "MINAX - TRANSPORTES E CONSTRUÇÕES LTDA", "MINERACAO AURIZONA S/A", "MINERACAO CARAIBA S/A", "MINERACAO MORRO DO IPE S/A", "MINERACAO MORRO VERDE LTDA", "MINERACAO PARAGOMINAS S.A.", "MINERACAO TABOCA S/A", "Mineral Technologies Comercio de Equipamentos Para Processamento de Minerais Ltda", "MIRACEMA - NUODEX", "MITSUBISCH ELECTRIC", "MORAIS DE CASTRO", "Movisight", "multimotores", "MULTOTEC", "NALCO WATER", "NALCO WATER", "Netzsch Do Brasil", "NETZSCH DO BRASIL INDÚSTRIA E COMÉRCIO LTDA.", "NMC PROJETOS E CONSULTORIA LTDA", "NORSK HYDRO BRASIL LTDA / PARAGOMINAS / INPRESS", "Nova Motores e Fios Ltda", "NOVAK & GOUVEIA", "NOVO AR PNEUMÁTICA E HIDRÁULICA LTDA", "OBR EQUIPAMENTOS INDUSTRIAIS", "Odebraz - Equipamentos para Mineração & Britagem", "OEC ENGENHARIA", "OVD Importação e Distribuição Ltda", "PAEM", "PEMILL FUNDIÇÃO E USINAGEM LTDA", "PESA S.A", "PH INFRALOGISTICA", "PHOENIX CONTACT INDÚSTRIA E COMÉRCIO LIMITADA", "pistelli engenharia", "POCHTECA COREMAL", "POENTE ENGENHARIA E CONSULTORIA LTDA", "PRAMAC", "PROGEN S.A.", "PROJEL ENGENHARIA", "ProMinent Brasil Ltda.", "PROMON", "PUTZMEISTER BRASIL LTDA", "R&D MINERAÇÃO", "RADTONICS", "RAMPI SOLUÇÕES COMERCIAIS E REPRESENTAÇÃO", "REAL ESTRUTURAS", "REALMINE", "Rech Peças - Agro Competence", "relm tecnologia", "Resgatecnica", "RG MAQ", "RHK IMPLEMENTOS E INSTALAÇÕES HIDRAULICAS LTDA", "Ricambi Tratorpeças", "RIGHTSHIP AMERICAS LCC", "RJC DEFESA AEROESPACIAL", "Rochling Plásticos de Engenharia do Brasil Ltda", "ROCK BRIT", "RODOTREM", "ROMANELLI", "ROXTEC LATIN AMÉRICA LTDA.", "RUHRPUMPEN DO BRASIL", "SAFM MINERACAO LTDA", "SALITRE FERTILIZANTES LTDA.", "SAMSON CONTROL", "Sanvimax", "Sapphire Office Serviços Administrativos LTDA", "Schaeffler Brasil Ltda", "SEMEP", "SENTNEL MONITORAMENTO LTDA", "SERVITEC FORACO SONDAGEM S/A", "SETE SOLUCOES E TECNOLOGIA AMBIENTAL LTDA", "SETELOC", "SHANGHAI ALEN EXHIBITION CO.,LTD", "SHELL", "SHIMIN ENGENHARIA", "SILLION", "SINDICATO DA IND DA EXTR DE CARVAO DO ESTADO DE SANTA CATARINA - SIECESC", "SINDICATO NACIONA DA INDUSTRIA DE MATERIAS PRIMAS PARA FERTILIZANTE - SINPRIFERT", "SINDIMIBA - MINERACAO NA BAHIA.", "SK ENGENHARIA", "SK SIGDO KOPPERS", "SKF DO BRASIL LTDA.", "SOMAR - SOCIEDADE MINERADORA LTDA", "SOMMA COMERCIO DE EQUIPAMENTOS IND. LTDA", "SOTREQ S.A.", "spectra minerais", "ST EQUIPAMENTOS", "STANLEY BLACK DECKER", "STATUM GEOTÉCNICA LTDA", "STAUFF BRASIL LTDA", "STEUTE", "SUPPRESS", "SUPRASTEEL WORLDWIDE SL", "suprema redutores", "SYX GLOBAL", "TAQUARIL MINERACAO S/A", "TECHNOBLAST", "TECNNIC", "TEG MONITOR - RENTRACT IO", "tek bond/ saint gobain", "TEKNIKAO INDÚSTRIA E COMÉRCIO LTDA. EPP", "TELEOP", "TENDASA", "TENOVA TAKRAF", "TESSLER ENGENHARIA", "THOR MÁQUINAS", "Tokyo Tratores", "TORCISÃO COMERCIAL E INDUSTRIAL DE AÇOS LTDA", "TRACTEBEL ENGINEERING LTDA", "TRACTIAN TECNOLOGIA LTDA", "Tractorbel Tratores e Peças", "tractorgyn", "Trade Lab Ambiental", "TRAMONTINA - W3 HAUS", "TRAMONTINA ESCRITÓRIO CENTRAL - MARKETING", "TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA", "TRAMONTINA GARIBALDI S.A. INDÚSTRIA METALÚRGICA", "TRATERRA", "TRIMBLE BRASIL SOLUCOES LTDA", "TRIMBO", "TRIONIC – Produtos e Equipamentos para Perfurações Ltda", "TUBOS TIGRE-ADS DO BRASIL LIMITADA", "TUPY", "TVH Brasil Peças Ltda", "UBERTECH", "ufcat - LaMPPMin", "UNIDAS LOCAÇÃO E SERVIÇOS", "USW MOINHOS", "Valmec Equipamentros Hidráulicos Ltda", "Valmet Celulose, Papel e Energia Ltda", "Valmet Flow Control Ltda", "Vedacil Componentes Hidráulicos", "VEGA Brasil Ind. e Com. Ltda.", "verdetec", "VETORIAL MINERAÇÃO", "Via Comércio de Máquinas & Equipamentos Ltda - VIA MAQUINAS", "Vipal", "VMC VALVULAS MAQUINAS E CAMARAS DE AR LTDA", "Vogelsang Brasil Ltda", "Volga", "Vollert do Brasil Ltda", "VOLT", "VOLVO EQUIP. DE CONSTRUÇÃO LATIN AMERICA LTDA", "VOTORANTIM CIMENTOS S/A", "W3HAUS COMUNICAÇÃO INTERATIVA LTDA", "Watson-Marlow Bredel Ind e Com de Bombas Ltda", "WILLIAM EDUARDO FREIRE ADVOGADOS ASSOCIADOS", "WOLKAN", "WONDER/ OVD", "XGMA", "YARA BRASIL FERTILIZANTES S/A", "ZOOMLION"];

function importarMineracao() {
  const existing = getCompanies();
  const existingNames = new Set(existing.map(c => (c.company_name || '').toUpperCase().trim()));
  const toAdd = LISTA_MINERACAO.filter(n => !existingNames.has(n.toUpperCase().trim()));
  if (!toAdd.length) { toast('Todas as empresas já estão cadastradas!'); return; }
  if (!confirm(`Importar ${toAdd.length} novas empresas da lista Mineração?\n\n(${existing.length} já cadastradas serão mantidas)`)) return;
  const now = new Date().toISOString();
  const newCompanies = toAdd.map(name => ({
    id: uid(), created_at: now,
    company_name: name, fantasy_name: null, cnpj: null, state_reg: null,
    address: null, city: null, state: null, segment: 'Mineração', website: null,
    status: 'prospect', deal_value: null, followup_date: null,
    close_date: null, renewal_date: null, notes: null,
    publication_ids: [], pub_history: {}, ad_formats: {},
    created_by: currentUser?.id || '1'
  }));
  saveCompanies([...existing, ...newCompanies]);
  if (newCompanies.length) dbBatch('companies', newCompanies);
  toast(`✓ ${newCompanies.length} empresas importadas!`);
  renderAll();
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
  const pubs = (c.publication_ids || []).map(id => getPub(id)).filter(Boolean);
  const co = cos[0] || {};
  const nomeCont = co.name ? co.name.split(' ')[0] : (c.fantasy_name || c.company_name);
  const selectedFormats = AD_FORMATS.filter(f => c.ad_formats?.[f.key]?.selected);
  const totalVal = calcTotalValue(c);

  const pubList = pubs.length ? pubs.map(p => `• ${p.name} — Edição ${p.edition || '2025'}`).join('\n') : '• (selecione uma publicação no cadastro)';
  const formatList = selectedFormats.length
    ? selectedFormats.map(f => `• ${f.label}: ${fmtMoney(c.ad_formats[f.key].price || 0)}`).join('\n')
    : '• (selecione os formatos no cadastro)';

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
    <div class="ff" style="margin-bottom:10px"><label>Assunto</label><input id="prop-assunto" value="Oportunidade de divulgação — ${pubs[0]?.name || 'Publicação'}"></div>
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

