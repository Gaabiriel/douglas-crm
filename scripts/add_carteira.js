const fs = require('fs');
let c = fs.readFileSync('c:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/deploy/app.js', 'utf8');

const code = `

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
  if (subEl) subEl.textContent = todayStr + (pub ? ' — ' + pub.name : '');

  const cos = companies.filter(co => (co.publication_ids||[]).includes(activePubId));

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

  // Grupos de prioridade
  const atrasados = cos.filter(c =>
    c.followup_date && !['fechado','negativado'].includes(c.status) &&
    new Date(c.followup_date + 'T00:00:00') < today
  ).sort((a,b) => new Date(a.followup_date) - new Date(b.followup_date));
  const idsAtrasados = new Set(atrasados.map(c => c.id));

  const semContato = cos.filter(c =>
    !idsAtrasados.has(c.id) && !['fechado','negativado'].includes(c.status) && daysSince(c.id) >= 14
  ).sort((a,b) => daysSince(b.id) - daysSince(a.id));
  const idsSemContato = new Set(semContato.map(c => c.id));

  const negociando = cos.filter(c =>
    !idsAtrasados.has(c.id) && !idsSemContato.has(c.id) && c.status === 'em_negociacao'
  );
  const prospects = cos.filter(c =>
    !idsAtrasados.has(c.id) && !idsSemContato.has(c.id) && c.status === 'prospect'
  );
  const fechados = cos.filter(c => c.status === 'fechado');
  const totalNeg = negociando.length +
    semContato.filter(c => c.status === 'em_negociacao').length +
    atrasados.filter(c => c.status === 'em_negociacao').length;

  const statsHtml = buildCwStats(cos.length, totalNeg, fechados.length, atrasados.length, semContato.length);

  const renderGroup = (label, color, items) => {
    if (!items.length) return '';
    return '<div class="cw-group">' +
      '<div class="cw-group-hdr">' +
        '<div class="cw-group-title" style="color:' + color + '">' + label + '</div>' +
        '<div class="cw-group-count">' + items.length + '</div>' +
      '</div>' +
      items.map(c => cwCard(c, getLastInt(c.id), daysSince(c.id))).join('') +
    '</div>';
  };

  content.innerHTML = statsHtml +
    renderGroup('🔴 Follow-up Atrasado', 'var(--red)', atrasados) +
    renderGroup('🟡 Sem Contato há +14 dias', 'var(--amber)', semContato) +
    renderGroup('🟢 Em Negociação', 'var(--green)', negociando) +
    renderGroup('⚪ Prospects', 'var(--text2)', prospects);
}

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

  return '<div class="cw-card">' +
    '<div class="cw-card-body">' +
      '<div class="cw-card-name">' + (c.fantasy_name || c.company_name) + '</div>' +
      '<div class="cw-card-meta">' + meta.map(m => '<span>' + m + '</span>').join('') + '</div>' +
    '</div>' +
    '<div class="cw-actions">' +
      (phone ? '<button class="cw-btn" onclick="cwCall(\'' + c.id + '\')" title="Ligar">📞 Ligar</button>' : '') +
      (wa ? '<button class="cw-btn" onclick="cwWhatsApp(\'' + c.id + '\')" title="WhatsApp">💬</button>' : '') +
      '<button class="cw-btn cw-btn-reg" onclick="quickLogInteraction(\'' + c.id + '\')">✓ Registrar</button>' +
      '<button class="cw-btn cw-btn-open" onclick="openDetail(\'' + c.id + '\')" title="Ver empresa">↗</button>' +
    '</div>' +
  '</div>';
}

function cwCall(companyId) {
  const ct = contacts.find(x => x.company_id === companyId);
  const phone = ct && (ct.phone || ct.whatsapp);
  if (phone) window.open('tel:' + phone.replace(/\\D/g,''));
  else toast('Nenhum telefone cadastrado.', 'warn');
}

function cwWhatsApp(companyId) {
  const ct = contacts.find(x => x.company_id === companyId);
  const wa = ct && (ct.whatsapp || ct.phone);
  if (wa) window.open('https://wa.me/55' + wa.replace(/\\D/g,''), '_blank');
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
`;

c += code;
fs.writeFileSync('c:/Users/Gabriel/Desktop/Jobs/GDEmpresa/DouglasCRM/deploy/app.js', c, 'utf8');
console.log('done, lines:', c.split('\n').length);
