"! SAP QM Lieferanten-Cockpit: die Seite der Webanwendung.
"! Erzeugt aus web/index.html mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS zcl_qm_lief_ui DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
    CLASS-METHODS p1.
    CLASS-METHODS p2.
    CLASS-METHODS p3.
ENDCLASS.


CLASS zcl_qm_lief_ui IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
    p1( ).
    p2( ).
    p3( ).
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.

  METHOD p1.
    n( `<!DOCTYPE html>` ).
    n( `<html lang="de">` ).
    n( `<head>` ).
    n( `<meta charset="utf-8">` ).
    n( `<meta name="viewport" content="width=device-width, initial-scale=1">` ).
    n( `<title>SAP QM Lieferanten-Cockpit</title>` ).
    n( `<link rel="icon" href="data:,">` ).
    n( `<style>` ).
    n( `:root{` ).
    a( `  --bg:#f3f6fc; --surface:#fff; --fg:#0b1530; --muted:#5a6478; --border:#dbe3f2; --line:#edf1f8; --soft:#f6f8f` ).
    n( `d;` ).
    a( `  --primary:#0851fd; --primary-hover:#0646db; --deep:#0a2a8c; --on-primary:#fff; --primary-soft:#e6eeff; --rin` ).
    n( `g:#0851fd;` ).
    a( `  --series:#0851fd; --series-2:#7aa2ff; --good:#0aac23; --warning:#fbb315; --critical:#dc3c3d; --err-soft:#fde` ).
    n( `cec; --err-ink:#8f1f20;` ).
    n( `  --shadow:0 10px 30px rgba(11,21,48,.07); --r:20px;` ).
    n( `  --font:"Poppins","Segoe UI Variable Text","Segoe UI",system-ui,-apple-system,Roboto,Arial,sans-serif;` ).
    n( `}` ).
    n( `*{box-sizing:border-box}` ).
    n( `html{background:var(--bg)}` ).
    a( `body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.55 var(--font);display:grid;grid-template-colum` ).
    n( `ns:264px minmax(0,1fr);min-height:100vh}` ).
    n( `button,input,select{font:inherit;color:inherit}` ).
    n( `:focus-visible{outline:2px solid var(--ring);outline-offset:2px}` ).
    n( `.side{position:sticky;top:0;height:100vh;padding:14px 0 14px 14px}` ).
    a( `.side-in{height:100%;border-radius:24px;background:linear-gradient(180deg,#0851fd 0%,#0a44d6 50%,#0a2a8c 100%)` ).
    a( `;color:#fff;display:flex;flex-direction:column;padding:26px 0 22px;box-shadow:0 18px 40px rgba(8,81,253,.28);o` ).
    n( `verflow:auto}` ).
    n( `.side :focus-visible{outline-color:#fff}` ).
    n( `.brand{font-weight:600;font-size:18px;display:flex;align-items:center;gap:12px;padding:0 26px 28px}` ).
    a( `.brand b{background:#fff;color:var(--primary);border-radius:10px;padding:5px 9px;font-size:14px;font-weight:70` ).
    n( `0;letter-spacing:.02em}` ).
    n( `.nav{display:flex;flex-direction:column;gap:4px}` ).
    a( `.nav button{border:0;border-left:4px solid transparent;background:none;padding:12px 22px;min-height:46px;curso` ).
    a( `r:pointer;color:rgba(255,255,255,.9);font-weight:500;text-align:left;border-radius:0 12px 12px 0;margin-right:` ).
    n( `14px}` ).
    n( `.nav button:hover{background:rgba(255,255,255,.1)}` ).
    a( `.nav button[aria-current=page]{background:rgba(255,255,255,.16);border-left-color:#fff;color:#fff;font-weight:` ).
    n( `600}` ).
    n( `.side-note{padding:0 26px;font-size:13.5px;line-height:1.5;color:rgba(255,255,255,.9)}` ).
    a( `.sys{margin-top:auto;padding:18px 26px 0;color:rgba(255,255,255,.9);font-size:13px;line-height:1.5;overflow-wr` ).
    n( `ap:anywhere}` ).
    a( `.demo-flag{margin:14px 14px 0;padding:10px 12px;border-radius:12px;background:rgba(255,255,255,.14);font-size:` ).
    n( `13px;line-height:1.45}` ).
    n( `.demo-flag a{color:#fff;font-weight:600}` ).
    n( `main{padding:30px 30px 44px;max-width:1500px;width:100%;min-width:0}` ).
    a( `h1{font-size:30px;line-height:1.2;font-weight:700;letter-spacing:-.01em;margin:0 0 6px} h2{font-size:16px;font` ).
    n( `-weight:600;margin:0} .sub{color:var(--muted);margin:0 0 20px;max-width:80ch}` ).
    n( `.bar{display:flex;flex-wrap:wrap;gap:12px;align-items:end;margin-bottom:20px}` ).
    n( `label.f{display:flex;flex-direction:column;gap:4px;font-size:13.5px;color:var(--muted)}` ).
    a( `input,select{background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:8px 12px;min-` ).
    n( `height:44px}` ).
    n( `input:hover,select:hover{border-color:#b7c5e3}` ).
    a( `.btn{border:1px solid var(--border);background:var(--surface);border-radius:12px;padding:8px 16px;min-height:4` ).
    n( `4px;cursor:pointer;font-weight:600;transition:background .15s,border-color .15s,box-shadow .15s}` ).
    n( `.btn:hover{background:var(--soft);border-color:#b7c5e3} .btn[disabled]{opacity:.5;cursor:default}` ).
    a( `.btn.p{background:var(--primary);border-color:var(--primary);color:var(--on-primary);box-shadow:0 8px 18px rgb` ).
    n( `a(8,81,253,.26)} .btn.p:hover{background:var(--primary-hover);border-color:var(--primary-hover)}` ).
    n( `.btn.s{min-height:36px;padding:4px 12px;font-size:13.5px;border-radius:10px}` ).
    a( `.link{border:0;background:none;color:var(--primary);cursor:pointer;padding:6px 4px;min-height:36px;font-size:1` ).
    n( `3.5px;font-weight:500;text-decoration:none}` ).
    n( `.link:hover{text-decoration:underline}` ).
    n( `.grid{display:grid;gap:20px;grid-template-columns:repeat(12,minmax(0,1fr))}` ).
    a( `.card{background:var(--surface);border:0;border-radius:var(--r);box-shadow:var(--shadow);padding:22px;min-widt` ).
    n( `h:0;grid-column:span 6}` ).
    n( `.card.tile{grid-column:span 3;display:flex;flex-direction:column;gap:2px} .card.wide{grid-column:span 12}` ).
    a( `@media(max-width:1100px){.card,.card.tile{grid-column:span 12}} @media(min-width:600px) and (max-width:1100px)` ).
    n( `{.card.tile{grid-column:span 6}}` ).
    a( `.card-h{display:flex;flex-wrap:wrap;align-items:start;justify-content:space-between;gap:4px 8px;margin-bottom:` ).
    n( `14px}` ).
    n( `.card-h .tools{display:flex;flex-wrap:wrap;gap:2px}` ).
    a( `.tile .num{font-size:30px;font-weight:700;line-height:1.15;letter-spacing:-.01em;font-variant-numeric:tabular-` ).
    n( `nums} .tile .lbl{order:-1;color:var(--fg);font-size:14px;font-weight:500}` ).
    n( `.muted{color:var(--muted)} .small{font-size:13.5px}` ).
    a( `.msg{border-radius:12px;padding:10px 14px;font-size:14px;background:var(--line)} .msg.err{background:var(--err` ).
    n( `-soft);color:var(--err-ink)}` ).
    a( `.rows{display:grid;grid-template-columns:minmax(80px,34%) 1fr auto;gap:10px 12px;align-items:center;font-size:` ).
    n( `14px}` ).
    a( `.rows .l{overflow:hidden;text-overflow:ellipsis;white-space:nowrap} .rows .v{text-align:right;font-variant-num` ).
    n( `eric:tabular-nums;font-weight:600}` ).
    a( `.track{height:10px;position:relative;background:var(--line);border-radius:999px} .track i{position:absolute;le` ).
    a( `ft:0;top:0;bottom:0;background:linear-gradient(90deg,var(--series-2),var(--series));border-radius:999px;min-wi` ).
    n( `dth:6px}` ).
    n( `.rowhit{display:contents;cursor:default} .rowhit:hover .track i{filter:brightness(.9)}` ).
    n( `.stat{display:inline-flex;align-items:center;gap:6px} .stat svg{flex-shrink:0}` ).
    a( `.cols{display:flex;align-items:flex-end;gap:3px;height:180px;padding-top:6px;border-bottom:1px solid var(--lin` ).
    n( `e)}` ).
    a( `.cols .c{flex:1;min-width:3px;height:100%;display:flex;align-items:flex-end;justify-content:center} .cols .c i` ).
    a( `{display:block;width:100%;max-width:16px;background:linear-gradient(180deg,var(--series) 0%,rgba(8,81,253,.28)` ).
    n( ` 100%);border-radius:999px 999px 0 0;min-height:2px}` ).
    n( `.cols .c:hover i{filter:brightness(.9)}` ).
    n( `.xax{display:flex;justify-content:space-between;color:var(--muted);font-size:12px;margin-top:6px}` ).
    n( `.scroll{overflow:auto;max-height:520px;border:1px solid var(--line);border-radius:14px}` ).
    a( `table{border-collapse:collapse;width:100%;font-size:13.5px} th,td{padding:9px 12px;text-align:left;border-bott` ).
    n( `om:1px solid var(--line);white-space:nowrap}` ).
    a( `th{position:sticky;top:0;background:var(--soft);font-weight:600;z-index:1} th button{border:0;background:none;` ).
    n( `font:inherit;font-weight:600;cursor:pointer;padding:0}` ).
    n( `tbody tr:hover td{background:var(--soft)}` ).
    a( `td.n,th.n{text-align:right;font-variant-numeric:tabular-nums} th small{display:block;color:var(--muted);font-w` ).
    n( `eight:400}` ).
    a( `#tip{position:fixed;z-index:20;pointer-events:none;background:var(--fg);color:#fff;border-radius:10px;padding:` ).
    n( `7px 10px;font-size:13px;max-width:320px;display:none;box-shadow:0 8px 20px rgba(11,21,48,.25)}` ).
    a( `.qb{display:grid;gap:20px;grid-template-columns:minmax(260px,1fr) minmax(280px,1.2fr) minmax(300px,1.3fr)} @me` ).
    n( `dia(max-width:1250px){.qb{grid-template-columns:1fr}}` ).
    a( `.step{display:inline-grid;place-items:center;width:26px;height:26px;border-radius:50%;background:var(--primary` ).
    n( `);color:#fff;font-size:13px;font-weight:600;margin-right:8px}` ).
    n( `.list{max-height:330px;overflow:auto;border:1px solid var(--line);border-radius:14px}` ).
    a( `.list button,.list label{display:flex;gap:8px;align-items:baseline;width:100%;text-align:left;border:0;border-` ).
    n( `bottom:1px solid var(--line);background:none;padding:9px 12px;min-height:44px;cursor:pointer}` ).
    a( `.list button:hover,.list label:hover{background:var(--primary-soft)} .list code,.chip code{font:600 13px ui-mo` ).
    n( `nospace,Consolas,monospace}` ).
    n( `.list .d{color:var(--muted);font-size:13.5px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}` ).
    a( `.chip{border:1px solid var(--line);background:var(--soft);border-radius:14px;padding:12px;margin-bottom:8px} .` ).
    n( `chip .how{font-size:13.5px;color:var(--muted);margin:4px 0}` ).
    a( `.line{display:flex;flex-wrap:wrap;gap:6px;align-items:center;margin-bottom:6px} .line select,.line input{min-h` ).
    n( `eight:40px;padding:6px 10px;min-width:0} .line input{flex:1 1 90px}` ).
    n( `.key{font-size:11px;border:1px solid var(--border);border-radius:6px;padding:0 5px;color:var(--muted)}` ).
    a( `dialog{border:0;border-radius:var(--r);padding:24px;width:min(720px,94vw);max-height:88vh;box-shadow:0 30px 80` ).
    n( `px rgba(11,21,48,.3);color:var(--fg)} dialog::backdrop{background:rgba(11,21,48,.45)}` ).
    a( `.spin{display:inline-block;width:16px;height:16px;border:2px solid var(--border);border-top-color:var(--primar` ).
    n( `y);border-radius:50%;animation:sp .8s linear infinite;vertical-align:-3px}` ).
    a( `@keyframes sp{to{transform:rotate(360deg)}} @media(prefers-reduced-motion:reduce){.spin{animation:none}.btn{tr` ).
    n( `ansition:none}}` ).
    n( `@media(max-width:900px){` ).
    n( `  body{display:block}` ).
    n( `  .side{position:static;height:auto;padding:10px 10px 0}` ).
    n( `  .side-in{border-radius:18px;padding:16px 0 14px;overflow:visible}` ).
    n( `  .brand{padding:0 18px 12px}` ).
    n( `  .nav{flex-direction:row;flex-wrap:wrap;padding:0 12px;gap:6px}` ).
    n( `  .nav button{border-left:0;border-radius:10px;margin:0;padding:8px 12px;min-height:44px}` ).
    n( `  .side-note{display:none}` ).
    n( `  .sys{margin-top:8px;padding:6px 18px 0}` ).
    n( `  main{padding:20px 14px 36px}` ).
    n( `  h1{font-size:24px}` ).
    n( `}` ).
    n( `/* ---------- Gemeinsame Bausteine der Monitore ---------- */` ).
    a( `.sum{display:grid;gap:16px;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));margin-bottom:20px} .sum .` ).
    n( `card{grid-column:auto}` ).
    n( `.tile .hint{color:var(--muted);font-size:13px;line-height:1.4;margin-top:4px}` ).
    a( `.badge{display:inline-flex;align-items:center;gap:6px;font-weight:600;white-space:nowrap} .badge svg{flex-shri` ).
    n( `nk:0}` ).
    n( `td .link{padding:0;min-height:0;font-size:inherit;font-weight:600;text-align:left}` ).
    n( `.stack{display:grid;gap:20px}` ).
    a( `.kv{display:grid;grid-template-columns:max-content 1fr;gap:6px 18px;margin:0;font-size:14.5px} .kv dt{color:va` ).
    n( `r(--muted)} .kv dd{margin:0;overflow-wrap:anywhere}` ).
    n( `.back{margin:0 0 10px -4px}` ).
    n( `.note{color:var(--muted);font-size:13.5px;margin:10px 0 0;max-width:90ch}` ).
    a( `.mini{display:inline-block;width:70px;height:8px;border-radius:999px;background:var(--line);position:relative;` ).
    n( `vertical-align:middle;margin-right:8px}` ).
    n( `.mini i{position:absolute;left:0;top:0;bottom:0;border-radius:999px;background:var(--series);min-width:3px}` ).
    n( `@media(max-width:700px){.kv{grid-template-columns:1fr;gap:2px 0}.kv dd{margin-bottom:8px}}` ).
    n( `` ).
    n( `</style>` ).
    n( `</head>` ).
    n( `<body>` ).
    n( `<aside class="side"><div class="side-in">` ).
    n( `  <div class="brand"><b>QM</b>Lieferanten</div>` ).
    n( `  <nav class="nav" id="nav" aria-label="Ansichten"></nav>` ).
    n( `  <div class="sys" id="sys"></div>` ).
    n( `</div></aside>` ).
    n( `<main id="view" tabindex="-1"></main>` ).
    n( `<div id="tip" role="tooltip"></div>` ).
    n( `<script>` ).
    n( `'use strict';` ).
    n( `/* ---------- Grundlagen ---------- */` ).
    n( `const BASE = location.pathname.replace(/index\.html$/, '').replace(/\/?$/, '/');` ).
    n( `const KEEP = new URLSearchParams([...new URLSearchParams(location.search)].filter(([k]) => /^sap-/.test(k)));` ).
    n( `const $ = (s, r = document) => r.querySelector(s);` ).
    n( `function h(tag, attrs, ...kids) {` ).
    n( `  const e = document.createElement(tag);` ).
    n( `  for (const [k, v] of Object.entries(attrs || {})) {` ).
    n( `    if (v == null || v === false) continue;` ).
    n( `    if (k.startsWith('on')) e.addEventListener(k.slice(2), v);` ).
    n( `    else if (k === 'class') e.className = v;` ).
    n( `    else if (k === 'html') e.innerHTML = v;` ).
    n( `    else if (k in e && typeof v !== 'string') e[k] = v;` ).
    n( `    else e.setAttribute(k, v === true ? '' : v);` ).
    n( `  }` ).
    a( `  for (const c of kids.flat(9)) if (c != null && c !== false) e.append(c.nodeType ? c : document.createTextNod` ).
    n( `e(c));` ).
    n( `  return e;` ).
    n( `}` ).
    n( `async function api(path, params, body) {` ).
    n( `  const url = new URL(BASE + 'api/' + path, location.origin);` ).
    n( `  for (const [k, v] of KEEP) url.searchParams.set(k, v);` ).
    n( `  for (const [k, v] of Object.entries(params || {})) url.searchParams.set(k, v);` ).
    n( `  let res;` ).
    n( `  try {` ).
    a( `    res = await fetch(url, body ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSO` ).
    n( `N.stringify(body), credentials: 'same-origin' } : { credentials: 'same-origin' });` ).
    n( `  } catch (e) { throw new Error('SAP ist nicht erreichbar.'); }` ).
    n( `  let data = null;` ).
    n( `  try { data = await res.json(); } catch (e) { /* keine JSON-Antwort */ }` ).
    a( `  if (!res.ok || !data || data.error) throw new Error((data && data.error) || ``SAP antwortet mit Status ${res.` ).
    n( `status}.``);` ).
    n( `  return data;` ).
    n( `}` ).
    n( `const NUM = new Set(['INT1', 'INT2', 'INT4', 'INT8', 'DEC', 'CURR', 'QUAN', 'FLTP', 'D16D', 'D34D']);` ).
    n( `const isNum = (c) => NUM.has(c.dt);` ).
    a( `const nf = (dec) => new Intl.NumberFormat('de-DE', { minimumFractionDigits: dec, maximumFractionDigits: dec })` ).
  ENDMETHOD.

  METHOD p2.
    n( `;` ).
    n( `function fmt(c, v) {` ).
    n( `  if (v == null || v === '') return '';` ).
    a( `  if (c.dt === 'DATS') { const d = String(v).replace(/-/g, ''); return /^0*$/.test(d) ? '' : ``${d.slice(6, 8)}` ).
    n( `.${d.slice(4, 6)}.${d.slice(0, 4)}``; }` ).
    a( `  if (c.dt === 'TIMS') { const t = String(v).replace(/:/g, ''); return /^0*$/.test(t) ? '' : ``${t.slice(0, 2)}` ).
    n( `:${t.slice(2, 4)}``; }` ).
    a( `  if (isNum(c)) { const n = Number(v); return Number.isFinite(n) ? nf(c.dt === 'FLTP' ? 2 : Math.min(c.dec || ` ).
    n( `0, 3)).format(n) : String(v); }` ).
    n( `  const s = String(v);` ).
    a( `  return c.cv && /^0+\d/.test(s) && /^\d+$/.test(s) ? s.replace(/^0+/, '') : s;   // führende Nullen von Schlü` ).
    n( `sseln ausblenden` ).
    n( `}` ).
    n( `async function runQuery(q) {` ).
    n( `  const r = await api('query', null, q);` ).
    n( `  r.rows = (r.rows || []).map((o) => r.columns.map((c) => o[c.id] ?? o[c.id.toLowerCase()]));` ).
    n( `  return r;` ).
    n( `}` ).
    n( `const tip = $('#tip');` ).
    n( `function hover(el, text) {` ).
    a( `  el.addEventListener('mousemove', (e) => { tip.textContent = text; tip.style.display = 'block'; tip.style.lef` ).
    n( `t = Math.min(e.clientX + 12, innerWidth - 330) + 'px'; tip.style.top = e.clientY + 14 + 'px'; });` ).
    n( `  el.addEventListener('mouseleave', () => { tip.style.display = 'none'; });` ).
    n( `  el.setAttribute('title', text);` ).
    n( `  return el;` ).
    n( `}` ).
    a( `const today = () => { const d = new Date(); return ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '` ).
    n( `0')}${String(d.getDate()).padStart(2, '0')}``; };` ).
    n( `const C = (f, agg, a) => ({ a: a || 'T1', f, agg: agg || '' });` ).
    n( `const N = () => ({ a: 'T1', f: '', agg: 'COUNT' });` ).
    n( `const F = (f, op, v, a) => ({ a: a || 'T1', f, op, v: v == null ? '' : v });` ).
    n( `const BEW = { A: 'Annahme', R: 'Rückweisung', F: 'Fehlgeschlagen', '': 'ohne Bewertung' };` ).
    a( `// Nur Qualitätsmeldungen: QMEL enthält auch Instandhaltungs- und Servicemeldungen, die Meldungsart (TQ80) sag` ).
    n( `t, welcher Typ es ist` ).
    n( `const ZU_ART = (la, alias) => ({ tab: 'TQ80', alias, kind: 'I', cond: [{ la, lf: 'QMART', rf: 'QMART' }] });` ).
    n( `const ZU_MELDUNG = { tab: 'QMEL', alias: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'QMNUM', rf: 'QMNUM' }] };` ).
    n( `const qm = (base, cols, filt, extra) => (base === 'QMEL'` ).
    a( `  ? { base, joins: [ZU_ART('T1', 'T2')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T2')], ...extra` ).
    n( ` }` ).
    a( `  : { base, joins: [ZU_MELDUNG, ZU_ART('T2', 'T3')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T3'` ).
    n( `)], ...extra });` ).
    n( `const OFFEN = [F('ERLDAT', 'EMPTY'), F('KZLOESCH', 'EMPTY')];` ).
    n( `// Verwendungsentscheid zum ganzen Prüflos; QAVE enthält daneben Entscheide zu Teillosen (KZART = T)` ).
    n( `const VE_LOS = F('KZART', 'EQ', 'L');` ).
    a( `const ICON = { good: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7"` ).
    a( ` r="7" fill="#0aac23"/><path d="M3.8 7.2l2.2 2.2 4.2-4.6" fill="none" stroke="#fff" stroke-width="1.8"/></svg>` ).
    a( `', critical: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" f` ).
    n( `ill="#dc3c3d"/><path d="M4.4 4.4l5.2 5.2M9.6 4.4l-5.2 5.2" stroke="#fff" stroke-width="1.8"/></svg>' };` ).
    n( `function barChart(r, w) {` ).
    n( `  const vi = r.columns.length - 1, vc = r.columns[vi];` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const max = Math.max(...r.rows.map((x) => Number(x[vi]) || 0), 1);` ).
    n( `  const box = h('div', { class: 'rows' });` ).
    n( `  for (const row of r.rows.slice(0, 25)) {` ).
    n( `    const raw = row[0] == null ? '' : String(row[0]);` ).
    n( `    let label = row.slice(0, vi).map((v, i) => fmt(r.columns[i], v)).filter(Boolean).join(' · ') || '(leer)';` ).
    n( `    if (w.labels && raw in w.labels) label = w.labels[raw];` ).
    n( `    const st = w.status ? (raw === 'A' ? 'good' : raw === 'R' ? 'critical' : '') : '';` ).
    n( `    const val = Number(row[vi]) || 0, vt = fmt(vc, val) || '0';` ).
    n( `    box.append(hover(h('div', { class: 'rowhit' },` ).
    a( `      h('div', { class: 'l' }, st ? h('span', { class: 'stat', html: ICON[st] }) : null, st ? ' ' : '', label)` ).
    n( `,` ).
    a( `      h('div', { class: 'track' }, h('i', { style: ``width:${(val / max * 100).toFixed(1)}%;${st ? ``background:` ).
    n( `var(--${st})`` : ''}`` })),` ).
    n( `      h('div', { class: 'v' }, vt)), ``${label}: ${vt}``));` ).
    n( `  }` ).
    a( `  return h('div', {}, box, r.rows.length > 25 ? h('p', { class: 'muted small' }, ``Die ersten 25 von ${r.rows.l` ).
    n( `ength} Werten.``) : null);` ).
    n( `}` ).
    n( `function timeChart(r) {` ).
    n( `  const m = new Map();` ).
    a( `  for (const row of r.rows) { const d = String(row[0] || '').replace(/-/g, ''); if (/^0*$/.test(d)) continue; ` ).
    n( `const k = d.slice(0, 6); m.set(k, (m.get(k) || 0) + (Number(row[1]) || 0)); }` ).
    n( `  if (!m.size) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const keys = [...m.keys()].sort(), all = [];` ).
    n( `  let [y, mo] = [Number(keys[0].slice(0, 4)), Number(keys[0].slice(4))];` ).
    n( `  const last = keys[keys.length - 1];` ).
    a( `  for (let i = 0; i < 240; i++) { const k = ``${y}${String(mo).padStart(2, '0')}``; all.push(k); if (k >= last) ` ).
    n( `break; if (++mo > 12) { mo = 1; y++; } }` ).
    n( `  // Mehr als 36 Monate: nach Jahren zusammenfassen, damit alle Daten sichtbar bleiben` ).
    n( `  const byYear = all.length > 36, data = new Map();` ).
    a( `  for (const k of all) { const g = byYear ? k.slice(0, 4) : k; data.set(g, (data.get(g) || 0) + (m.get(k) || 0` ).
    n( `)); }` ).
    a( `  const shown = [...data.keys()], max = Math.max(...data.values(), 1), lbl = (k) => (byYear ? k : ``${k.slice(4` ).
    n( `)}/${k.slice(0, 4)}``);` ).
    a( `  return h('div', {}, h('div', { class: 'muted small' }, ``${byYear ? 'höchstes Jahr' : 'höchster Monat'}: ${nf` ).
    n( `(0).format(max)}``),` ).
    a( `    h('div', { class: 'cols' }, shown.map((k) => hover(h('div', { class: 'c' }, h('i', { style: ``height:${(dat` ).
    n( `a.get(k) / max * 100).toFixed(1)}%`` })), ``${lbl(k)}: ${nf(0).format(data.get(k))}``))),` ).
    a( `    h('div', { class: 'xax' }, h('span', {}, lbl(shown[0])), shown.length > 2 ? h('span', {}, lbl(shown[Math.f` ).
    n( `loor(shown.length / 2)])) : null, shown.length > 1 ? h('span', {}, lbl(shown[shown.length - 1])) : null),` ).
    a( `    byYear ? h('p', { class: 'muted small' }, 'Nach Jahren zusammengefasst, weil der Zeitraum länger als 36 Mo` ).
    n( `nate ist.') : null);` ).
    n( `}` ).
    a( `function colTitle(c) { const agg = { COUNT: 'Anzahl', COUNTD: 'Anzahl', SUM: 'Summe', MIN: 'Kleinster', MAX: '` ).
    n( `Größter', AVG: 'Mittelwert' }[c.agg]; return c.f ? (agg ? ``${agg} ${c.t || c.f}`` : c.t || c.f) : 'Anzahl'; }` ).
    n( `function resultTable(r, onSort) {` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  return h('div', {}, h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    n( `    h('thead', {}, h('tr', {}, r.columns.map((c, i) => h('th', { class: isNum(c) ? 'n' : '' },` ).
    a( `      onSort ? h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => onSort(i + 1) }, colTitle(c` ).
    n( `)) : colTitle(c), c.f ? h('small', {}, ``${c.tab}-${c.f}``) : null)))),` ).
    a( `    h('tbody', {}, r.rows.map((row) => h('tr', {}, row.map((v, i) => h('td', { class: isNum(r.columns[i]) ? 'n` ).
    n( `' : '' }, fmt(r.columns[i], v)))))))),` ).
    a( `    r.more ? h('p', { class: 'muted small' }, ``Es gibt mehr Zeilen. Gezeigt sind die ersten ${nf(0).format(r.r` ).
    n( `ows.length)}.``) : null);` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Gemeinsame Bausteine der Monitore ---------- */` ).
    a( `ICON.warning = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><path d="M7 .8l6.6 12H.4z" ` ).
    n( `fill="#fbb315"/><path d="M7 5v4M7 10.4v1.2" stroke="#3b2a00" stroke-width="1.6"/></svg>';` ).
    a( `ICON.info = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" fi` ).
    n( `ll="#5a6478"/><path d="M7 6v4.4M7 3.4v1.4" stroke="#fff" stroke-width="1.6"/></svg>';` ).
    n( `const state = { info: null, werk: '' };` ).
    n( `const D = {` ).
    n( `  iso: (v) => String(v == null ? '' : v).replace(/-/g, ''),` ).
    n( `  ok: (v) => !/^0*$/.test(D.iso(v)),` ).
    a( `  date: (v) => { const s = D.iso(v); return new Date(Number(s.slice(0, 4)), Number(s.slice(4, 6)) - 1, Number(` ).
    n( `s.slice(6, 8))); },` ).
    a( `  str: (d) => ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2,` ).
    n( ` '0')}``,` ).
    n( `  plus: (days) => { const d = new Date(); d.setDate(d.getDate() + days); return D.str(d); },` ).
    n( `  days: (v) => Math.round((D.date(v) - D.date(today())) / 864e5),   // Tage bis zum Datum, negativ = vorbei` ).
    n( `  fmt: (v) => fmt({ dt: 'DATS' }, v),` ).
    n( `};` ).
    a( `const strip = (v) => { const s = String(v == null ? '' : v); return /^0+\d/.test(s) && /^\d+$/.test(s) ? s.rep` ).
    n( `lace(/^0+/, '') : s; };` ).
    n( `const num = (v, dec = 0) => nf(dec).format(Number(v) || 0);` ).
    n( `const pct = (a, b) => (b ? ``${nf(1).format(a / b * 100)} %`` : '–');` ).
    n( `const werkFilt = (feld, a) => (state.werk ? [F(feld, 'EQ', state.werk, a)] : []);` ).
    n( `async function rows(q) { return (await runQuery({ maxrows: 5000, ...q })).rows; }` ).
    n( `// Namen und Kurztexte nachschlagen. Scheitert das, läuft die Seite ohne Texte weiter.` ).
    n( `async function names(tab, key, text, keys, extra) {` ).
    n( `  const out = new Map(), list = [...new Set(keys.filter((k) => k && !/^0*$/.test(k)))];` ).
    n( `  for (let i = 0; i < list.length; i += 150) {` ).
    a( `    try { for (const r of await rows({ base: tab, cols: [C(key), C(text)], filt: [F(key, 'IN', list.slice(i, i` ).
    n( ` + 150).join(',')), ...(extra || [])] })) out.set(r[0], r[1]); } catch (e) { break; }` ).
    n( `  }` ).
    n( `  return out;` ).
    n( `}` ).
    n( `const langu = () => (state.info && state.info.langu) || 'D';` ).
    n( `const matNames = (keys) => names('MAKT', 'MATNR', 'MAKTX', keys, [F('SPRAS', 'EQ', langu())]);` ).
    n( `const liefNames = (keys) => names('LFA1', 'LIFNR', 'NAME1', keys);` ).
    n( `const mit = (key, map) => { const t = map.get(key); return t ? ``${strip(key)} · ${t}`` : strip(key); };` ).
    a( `function tile(label, value, hint) { return h('div', { class: 'card tile' }, h('div', { class: 'num' }, value),` ).
    n( ` h('div', { class: 'lbl' }, label), hint ? h('div', { class: 'hint' }, hint) : null); }` ).
    a( `function card(title, body, cls, tools) { return h('section', { class: 'card ' + (cls || '') }, h('div', { clas` ).
    n( `s: 'card-h' }, h('h2', {}, title), tools ? h('div', { class: 'tools' }, tools) : null), body); }` ).
    n( `const busy = (text) => h('div', { class: 'muted' }, h('span', { class: 'spin' }), ' ', text || 'lädt …');` ).
    n( `const errBox = (e) => h('div', { class: 'msg err', role: 'alert' }, (e && e.message) || String(e));` ).
    n( `const badge = (tone, text) => h('span', { class: 'badge' }, h('span', { html: ICON[tone] || '' }), text);` ).
    n( `// Füllt einen Bereich, sobald die Daten da sind. Ein Fehler bleibt auf diesen Bereich begrenzt.` ).
    n( `function fill(el, fn) {` ).
    n( `  el.replaceChildren(busy());` ).
    a( `  Promise.resolve().then(fn).then((x) => el.replaceChildren(...[x].flat(9).filter(Boolean)), (e) => el.replace` ).
    n( `Children(errBox(e)));` ).
    n( `  return el;` ).
    n( `}` ).
    a( `// Tabelle aus eigenen Zeilen. cols = [{ t: Titel, v: (zeile) => Wert, n: Zahl?, f: (wert, zeile) => Anzeige, ` ).
    n( `s: SAP-Feld }]` ).
    n( `function grid(cols, data, opt = {}) {` ).
    n( `  if (!data.length) return h('div', { class: 'msg' }, opt.empty || 'Keine Daten.');` ).
    n( `  let sort = opt.sort || null;` ).
    n( `  const box = h('div', {}), max = opt.max || 200;` ).
    n( `  const draw = () => {` ).
    n( `    let list = data;` ).
    a( `    if (sort) { const c = cols[sort.i]; list = [...data].sort((a, b) => { const x = c.v(a), y = c.v(b); return` ).
    n( ` (x < y ? -1 : x > y ? 1 : 0) * (sort.desc ? -1 : 1); }); }` ).
    n( `    box.replaceChildren(h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    a( `      h('thead', {}, h('tr', {}, cols.map((c, i) => h('th', { class: c.n ? 'n' : '', 'aria-sort': sort && sort` ).
    n( `.i === i ? (sort.desc ? 'descending' : 'ascending') : null },` ).
    a( `        h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => { sort = { i, desc: sort && sort.i` ).
    n( ` === i ? !sort.desc : !!c.n }; draw(); } }, c.t), c.s ? h('small', {}, c.s) : null)))),` ).
    n( `      h('tbody', {}, list.slice(0, max).map((r) => h('tr', {}, cols.map((c, i) => {` ).
    n( `        const v = c.v(r), shown = c.f ? c.f(v, r) : v;` ).
    a( `        return h('td', { class: c.n ? 'n' : '' }, opt.onrow && i === 0 ? h('button', { class: 'link', onclick:` ).
    n( ` () => opt.onrow(r) }, shown) : shown);` ).
    n( `      })))))),` ).
    a( `      list.length > max ? h('p', { class: 'muted small' }, ``Gezeigt sind die ersten ${max} von ${num(list.leng` ).
    n( `th)} Zeilen.``) : '');` ).
    n( `  };` ).
    n( `  draw();` ).
    n( `  return box;` ).
    n( `}` ).
    n( `const head = (title, sub) => [h('h1', {}, title), h('p', { class: 'sub' }, sub)];` ).
    n( `function werkFeld(onApply) {` ).
    a( `  const inp = h('input', { id: 'f-werk', size: 6, maxlength: 4, placeholder: 'alle', value: state.werk, onkeyd` ).
    n( `own: (e) => { if (e.key === 'Enter') { state.werk = inp.value.trim().toUpperCase(); onApply(); } } });` ).
    a( `  return [h('label', { class: 'f', for: 'f-werk' }, 'Werk', inp), () => { state.werk = inp.value.trim().toUppe` ).
    n( `rCase(); }];` ).
    n( `}` ).
    n( `// Seitenrahmen: Navigation links, Ansicht rechts` ).
    n( `async function start(views) {` ).
    n( `  const nav = $('#nav'), main = $('#view');` ).
    n( `  state.show = (id, arg) => {` ).
    n( `    const v = views.find((x) => x.id === id);` ).
    a( `    for (const b of nav.children) b.dataset.id === (v.nav || id) ? b.setAttribute('aria-current', 'page') : b.` ).
    n( `removeAttribute('aria-current');` ).
    n( `    main.replaceChildren(); v.draw(main, arg); scrollTo(0, 0);` ).
    n( `  };` ).
  ENDMETHOD.

  METHOD p3.
    a( `  views.filter((v) => !v.nav).forEach((v) => nav.append(h('button', { 'data-id': v.id, onclick: () => state.sh` ).
    n( `ow(v.id) }, v.t)));` ).
    a( `  try { state.info = await api('info'); $('#sys').textContent = ``SAP ${state.info.system} · Mandant ${state.in` ).
    n( `fo.client} · ${state.info.user}``; } catch (e) { $('#sys').textContent = e.message; }` ).
    n( `  state.show(views[0].id);` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Lieferanten-Cockpit ---------- */` ).
    n( `const S = { ab: D.plus(-365), data: null };` ).
    n( `const BIS_FREIGABE = 60;   // Tage, ab denen eine ablaufende Freigabe gemeldet wird` ).
    n( `const zeit = () => [F('ENSTEHDAT', 'GE', S.ab)];` ).
    n( `async function laden() {` ).
    a( `  const mitVe = { base: 'QALS', joins: [{ tab: 'QAVE', alias: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'PRUEFLO` ).
    n( `S', rf: 'PRUEFLOS' }] }] };` ).
    n( `  const basis = [F('LIFNR', 'FILLED'), ...zeit(), ...werkFilt('WERK')];` ).
    n( `  const [lose, ve, meld, offen, qinf] = await Promise.all([` ).
    n( `    rows({ base: 'QALS', cols: [C('LIFNR'), N()], filt: basis }),` ).
    a( `    rows({ ...mitVe, cols: [C('LIFNR'), C('VBEWERTUNG', '', 'T2'), N()], filt: [...basis, F('KZART', 'EQ', 'L'` ).
    n( `, 'T2')] }),` ).
    a( `    rows(qm('QMEL', [C('LIFNUM'), N()], [F('LIFNUM', 'FILLED'), F('ERDAT', 'GE', S.ab), ...werkFilt('MAWERK')]` ).
    n( `)),` ).
    n( `    rows(qm('QMEL', [C('LIFNUM'), N()], [F('LIFNUM', 'FILLED'), F('QMDAB', 'EMPTY'), ...werkFilt('MAWERK')])),` ).
    a( `    rows({ base: 'QINF', cols: [C('LIEFERANT'), C('MATNR'), C('WERK'), C('FREI_DAT'), C('SPERRFKT')], filt: [F` ).
    n( `('LOEKZ', 'EMPTY'), ...werkFilt('WERK')] }),` ).
    n( `  ]);` ).
    n( `  // Qualitätskennzahl ist nicht in jedem System gepflegt: fehlt sie, bleibt die Spalte leer` ).
    a( `  let qkz = []; try { qkz = await rows({ ...mitVe, cols: [C('LIFNR'), C('QKENNZAHL', 'AVG', 'T2')], filt: [...` ).
    n( `basis, F('KZART', 'EQ', 'L', 'T2')] }); } catch (e) { /* ohne Kennzahl weiter */ }` ).
    a( `  const m = new Map(), von = (k) => m.get(k) || m.set(k, { lifnr: k, lose: 0, a: 0, r: 0, meld: 0, offen: 0, q` ).
    n( `kz: null, abgelaufen: 0, bald: 0, infos: 0 }).get(k);` ).
    n( `  lose.forEach(([k, n]) => { von(k).lose = n; });` ).
    n( `  ve.forEach(([k, b, n]) => { if (b === 'A') von(k).a += n; else if (b === 'R') von(k).r += n; });` ).
    n( `  meld.forEach(([k, n]) => { von(k).meld = n; }); offen.forEach(([k, n]) => { von(k).offen = n; });` ).
    n( `  qkz.forEach(([k, v]) => { if (m.has(k)) m.get(k).qkz = Number(v); });` ).
    a( `  const infos = qinf.map(([l, mat, werk, frei, sperr]) => ({ lifnr: l, matnr: mat, werk, frei: D.iso(frei), sp` ).
    n( `err, tage: D.ok(frei) ? D.days(frei) : null }));` ).
    a( `  infos.forEach((i) => { const x = von(i.lifnr); x.infos++; if (i.tage != null && i.tage < 0) x.abgelaufen++; ` ).
    n( `else if (i.tage != null && i.tage <= BIS_FREIGABE) x.bald++; });` ).
    n( `  const list = [...m.values()];` ).
    a( `  const [ln, mn] = await Promise.all([liefNames(list.map((x) => x.lifnr)), matNames(infos.map((i) => i.matnr))` ).
    n( `]);` ).
    n( `  S.data = { list, infos, ln, mn };` ).
    n( `  return S.data;` ).
    n( `}` ).
    n( `const quote = (x) => (x.a + x.r ? x.r / (x.a + x.r) : -1);` ).
    a( `const stand = (i) => (i.sperr ? badge('critical', 'gesperrt') : i.tage == null ? badge('info', 'ohne Datum') :` ).
    a( ` i.tage < 0 ? badge('critical', ``abgelaufen seit ${-i.tage} Tagen``) : i.tage <= BIS_FREIGABE ? badge('warning'` ).
    n( `, ``läuft ab in ${i.tage} Tagen``) : badge('good', 'gültig'));` ).
    n( `function leiste(neu) {` ).
    n( `  const [werk, lesen] = werkFeld(() => neu());` ).
    a( `  const ab = h('input', { id: 'f-ab', type: 'date', value: ``${S.ab.slice(0, 4)}-${S.ab.slice(4, 6)}-${S.ab.sli` ).
    n( `ce(6)}`` });` ).
    a( `  return h('div', { class: 'bar' }, werk, h('label', { class: 'f', for: 'f-ab' }, 'Prüflose und Meldungen ab',` ).
    n( ` ab),` ).
    a( `    h('button', { class: 'btn p', onclick: () => { lesen(); if (ab.value) S.ab = ab.value.replace(/-/g, ''); S` ).
    n( `.data = null; neu(); } }, 'Anwenden'));` ).
    n( `}` ).
    n( `function uebersicht(main) {` ).
    n( `  const body = h('div', {});` ).
    a( `  main.append(...head('Lieferanten-Cockpit', 'Qualität je Lieferant: Prüflose, Rückweisungen, Reklamationen un` ).
    a( `d der Stand der Qualitätsinfosätze. Gelesen wird direkt aus SAP, geändert wird nichts.'), leiste(() => state.s` ).
    n( `how('start')), body);` ).
    n( `  fill(body, async () => {` ).
    a( `    const d = S.data || await laden(), L = d.list, a = L.reduce((s, x) => s + x.a, 0), r = L.reduce((s, x) => ` ).
    n( `s + x.r, 0);` ).
    n( `    const max = Math.max(...L.map(quote), 0.0001);` ).
    n( `    return [h('div', { class: 'sum' },` ).
    n( `      tile('Lieferanten mit Prüflosen', num(L.filter((x) => x.lose).length)),` ).
    n( `      tile('Prüflose im Zeitraum', num(L.reduce((s, x) => s + x.lose, 0)), ``seit ${D.fmt(S.ab)}``),` ).
    n( `      tile('Rückweisequote', pct(r, a + r), ``${num(r)} von ${num(a + r)} Prüflosen mit Entscheid``),` ).
    a( `      tile('Offene Reklamationen', num(L.reduce((s, x) => s + x.offen, 0)), 'Qualitätsmeldungen mit Lieferant,` ).
    n( ` ohne Abschluss'),` ).
    a( `      tile('Freigaben abgelaufen', num(d.infos.filter((i) => i.tage != null && i.tage < 0).length), ``weitere $` ).
    a( `{num(d.infos.filter((i) => i.tage != null && i.tage >= 0 && i.tage <= BIS_FREIGABE).length)} laufen in ${BIS_F` ).
    n( `REIGABE} Tagen ab``)),` ).
    n( `    card('Lieferanten im Vergleich', grid([` ).
    n( `      { t: 'Lieferant', v: (x) => x.lifnr, f: (v) => mit(v, d.ln), s: 'QALS-LIFNR' },` ).
    n( `      { t: 'Prüflose', v: (x) => x.lose, n: 1, f: (v) => num(v) },` ).
    n( `      { t: 'Rückweisungen', v: (x) => x.r, n: 1, f: (v) => num(v) },` ).
    a( `      { t: 'Rückweisequote', v: quote, n: 1, f: (v, x) => (v < 0 ? '–' : [h('span', { class: 'mini' }, h('i', ` ).
    n( `{ style: ``width:${(v / max * 100).toFixed(0)}%`` })), pct(x.r, x.a + x.r)]) },` ).
    a( `      { t: 'Ø Kennzahl', v: (x) => (x.qkz == null ? -1 : x.qkz), n: 1, f: (v) => (v < 0 ? '–' : num(v, 1)), s:` ).
    n( ` 'QAVE-QKENNZAHL' },` ).
    n( `      { t: 'Reklamationen', v: (x) => x.meld, n: 1, f: (v) => num(v), s: 'im Zeitraum' },` ).
    n( `      { t: 'davon offen', v: (x) => x.offen, n: 1, f: (v) => num(v), s: 'alle offenen' },` ).
    a( `      { t: 'Q-Infosätze', v: (x) => x.abgelaufen * 1000 + x.bald, n: 1, f: (v, x) => (x.abgelaufen ? badge('cr` ).
    a( `itical', ``${x.abgelaufen} abgelaufen``) : x.bald ? badge('warning', ``${x.bald} laufen ab``) : x.infos ? badge('g` ).
    n( `ood', 'gültig') : '–') },` ).
    a( `    ], L, { sort: { i: 3, desc: true }, onrow: (x) => state.show('lieferant', x.lifnr), empty: 'Im Zeitraum gi` ).
    n( `bt es keine Prüflose mit Lieferant.' }), 'wide'),` ).
    a( `    h('p', { class: 'note' }, 'Rückweisequote: Prüflose mit Verwendungsentscheid „Rückweisung“ geteilt durch a` ).
    n( `lle Prüflose mit Entscheid zum ganzen Los. Ein Klick auf den Lieferanten zeigt die Einzelheiten.')];` ).
    n( `  });` ).
    n( `}` ).
    n( `function lieferant(main, lifnr) {` ).
    n( `  const d = S.data, x = d.list.find((y) => y.lifnr === lifnr), name = d.ln.get(lifnr) || '';` ).
    n( `  const eigen = [F('LIFNR', 'EQ', lifnr), ...zeit(), ...werkFilt('WERK')];` ).
    n( `  const k1 = h('div', {}), k2 = h('div', {}), k3 = h('div', {}), k4 = h('div', {});` ).
    a( `  main.append(h('button', { class: 'link back', onclick: () => state.show('start') }, '← Alle Lieferanten'), .` ).
    a( `..head(``${strip(lifnr)}${name ? ' · ' + name : ''}``, ``Prüflose und Reklamationen seit ${D.fmt(S.ab)}${state.we` ).
    n( `rk ? ', Werk ' + state.werk : ''}.``),` ).
    a( `    h('div', { class: 'sum' }, tile('Prüflose', num(x.lose)), tile('Rückweisequote', pct(x.r, x.a + x.r), ``${n` ).
    a( `um(x.r)} von ${num(x.a + x.r)}``), tile('Reklamationen', num(x.meld), ``${num(x.offen)} offen``), tile('Ø Qualitä` ).
    n( `tskennzahl', x.qkz == null ? '–' : num(x.qkz, 1))),` ).
    a( `    h('div', { class: 'grid' }, card('Prüflose je Monat', k1), card('Rückweisungen je Material', k2), card('Ne` ).
    n( `ueste Prüflose', k3, 'wide'), card('Offene Reklamationen', k4, 'wide'),` ).
    n( `      card('Qualitätsinfosätze', grid([` ).
    a( `        { t: 'Material', v: (i) => i.matnr, f: (v) => mit(v, d.mn), s: 'QINF-MATNR' }, { t: 'Werk', v: (i) => ` ).
    n( `i.werk },` ).
    a( `        { t: 'Freigabe bis', v: (i) => i.frei, f: (v) => D.fmt(v), s: 'QINF-FREI_DAT' }, { t: 'Stand', v: (i) ` ).
    n( `=> (i.tage == null ? 99999 : i.tage), f: (v, i) => stand(i) },` ).
    a( `      ], d.infos.filter((i) => i.lifnr === lifnr), { sort: { i: 3 }, empty: 'Zu diesem Lieferanten gibt es kei` ).
    n( `nen Qualitätsinfosatz.' }), 'wide')));` ).
    n( `  fill(k1, async () => timeChart(await runQuery({ base: 'QALS', cols: [C('ENSTEHDAT'), N()], filt: eigen })));` ).
    n( `  fill(k2, async () => {` ).
    a( `    const r = await runQuery({ base: 'QALS', joins: [{ tab: 'QAVE', alias: 'T2', kind: 'I', cond: [{ la: 'T1',` ).
    a( ` lf: 'PRUEFLOS', rf: 'PRUEFLOS' }] }], cols: [C('MATNR'), N()], filt: [...eigen, F('KZART', 'EQ', 'L', 'T2'), ` ).
    n( `F('VBEWERTUNG', 'EQ', 'R', 'T2')], sort: [{ col: 2, desc: true }] });` ).
    n( `    const mn = await matNames(r.rows.map((y) => y[0]));` ).
    a( `    return r.rows.length ? barChart(r, { labels: Object.fromEntries(r.rows.map((y) => [y[0], mit(y[0], mn)])) ` ).
    n( `}) : h('div', { class: 'msg' }, 'Keine Rückweisung im Zeitraum.');` ).
    n( `  });` ).
    n( `  fill(k3, async () => {` ).
    a( `    const r = await rows({ base: 'QALS', joins: [{ tab: 'QAVE', alias: 'T2', kind: 'L', cond: [{ la: 'T1', lf:` ).
    a( ` 'PRUEFLOS', rf: 'PRUEFLOS' }, { rf: 'KZART', c: true, v: 'L' }] }], cols: [C('PRUEFLOS'), C('MATNR'), C('CHAR` ).
    a( `G'), C('WERK'), C('ENSTEHDAT'), C('LOSMENGE'), C('MENGENEINH'), C('VBEWERTUNG', '', 'T2')], filt: eigen, sort:` ).
    n( ` [{ col: 5, desc: true }], maxrows: 50 });` ).
    n( `    const mn = await matNames(r.map((y) => y[1]));` ).
    a( `    return grid([{ t: 'Prüflos', v: (y) => y[0], f: strip, s: 'QALS-PRUEFLOS' }, { t: 'Material', v: (y) => y[` ).
    n( `1], f: (v) => mit(v, mn) }, { t: 'Charge', v: (y) => y[2] }, { t: 'Werk', v: (y) => y[3] },` ).
    a( `      { t: 'Erstellt am', v: (y) => D.iso(y[4]), f: (v) => D.fmt(v) }, { t: 'Menge', v: (y) => Number(y[5]), n` ).
    n( `: 1, f: (v, y) => ``${num(v)} ${y[6]}`` },` ).
    a( `      { t: 'Entscheid', v: (y) => y[7] || '', f: (v) => (v === 'A' ? badge('good', 'Annahme') : v === 'R' ? ba` ).
    n( `dge('critical', 'Rückweisung') : badge('info', 'offen')) }], r);` ).
    n( `  });` ).
    n( `  fill(k4, async () => {` ).
    a( `    const r = await rows(qm('QMEL', [C('QMNUM'), C('QMART'), C('QMTXT'), C('MATNR'), C('ERDAT'), C('PRIOK')], ` ).
    a( `[F('LIFNUM', 'EQ', lifnr), F('QMDAB', 'EMPTY'), ...werkFilt('MAWERK')], { sort: [{ col: 5 }], maxrows: 100 }))` ).
    n( `;` ).
    n( `    const mn = await matNames(r.map((y) => y[3]));` ).
    a( `    return grid([{ t: 'Meldung', v: (y) => y[0], f: strip, s: 'QMEL-QMNUM' }, { t: 'Art', v: (y) => y[1] }, { ` ).
    n( `t: 'Beschreibung', v: (y) => y[2] }, { t: 'Material', v: (y) => y[3], f: (v) => mit(v, mn) },` ).
    a( `      { t: 'Angelegt am', v: (y) => D.iso(y[4]), f: (v) => D.fmt(v) }, { t: 'Offen seit', v: (y) => -D.days(y[` ).
    a( `4]), n: 1, f: (v) => ``${num(v)} Tagen`` }, { t: 'Priorität', v: (y) => y[5] || '' }], r, { empty: 'Keine offene` ).
    n( ` Reklamation.' });` ).
    n( `  });` ).
    n( `}` ).
    n( `function infosaetze(main) {` ).
    n( `  const body = h('div', {});` ).
    a( `  main.append(...head('Qualitätsinfosätze', ``Freigaben je Material und Lieferant. Gemeldet wird, was abgelaufe` ).
    n( `n ist oder in den nächsten ${BIS_FREIGABE} Tagen abläuft.``), leiste(() => state.show('qinf')), body);` ).
    n( `  fill(body, async () => {` ).
    n( `    const d = S.data || await laden();` ).
    n( `    return card('Alle Qualitätsinfosätze', grid([` ).
    a( `      { t: 'Lieferant', v: (i) => i.lifnr, f: (v) => mit(v, d.ln), s: 'QINF-LIEFERANT' }, { t: 'Material', v: ` ).
    n( `(i) => i.matnr, f: (v) => mit(v, d.mn), s: 'QINF-MATNR' }, { t: 'Werk', v: (i) => i.werk },` ).
    a( `      { t: 'Freigabe bis', v: (i) => i.frei, f: (v) => D.fmt(v), s: 'QINF-FREI_DAT' }, { t: 'Stand', v: (i) =>` ).
    n( ` (i.sperr ? -99999 : i.tage == null ? 99999 : i.tage), f: (v, i) => stand(i) },` ).
    n( `    ], d.infos, { sort: { i: 4 }, onrow: (i) => state.show('lieferant', i.lifnr) }), 'wide');` ).
    n( `  });` ).
    n( `}` ).
    a( `start([{ id: 'start', t: 'Lieferanten', draw: uebersicht }, { id: 'qinf', t: 'Qualitätsinfosätze', draw: infos` ).
    n( `aetze }, { id: 'lieferant', nav: 'start', draw: lieferant }]);` ).
    n( `</script>` ).
    n( `</body>` ).
    n( `</html>` ).
    n( `` ).
  ENDMETHOD.

ENDCLASS.
