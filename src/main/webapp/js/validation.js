/* =====================================================
   ABC Protection Plan - validation.js  v4
   ===================================================== */

/* ---- Theme: floating FAB icon (sun / moon) ---- */
(function () {
  const KEY = 'abc_theme';

  function applyTheme(t) {
    document.documentElement.setAttribute('data-theme', t);
    localStorage.setItem(KEY, t);
    const fab = document.getElementById('themeFab');
    if (fab) fab.textContent = t === 'dark' ? '\u2600' : '\uD83C\uDF19';   // sun : moon
  }

  /* Apply saved theme immediately (before paint) */
  applyTheme(localStorage.getItem(KEY) || 'light');

  window.toggleTheme = function () {
    const cur = document.documentElement.getAttribute('data-theme') || 'light';
    applyTheme(cur === 'dark' ? 'light' : 'dark');
  };

  /* Update icon after DOM is ready */
  document.addEventListener('DOMContentLoaded', function () {
    const cur = document.documentElement.getAttribute('data-theme') || 'light';
    const fab = document.getElementById('themeFab');
    if (fab) fab.textContent = cur === 'dark' ? '\u2600' : '\uD83C\uDF19';
  });
})();

/* ---- Field-level error helpers ---- */
function showError(id, msg) {
  const f = document.getElementById(id);
  if (!f) return;
  let e = document.getElementById(id + '_err');
  if (!e) {
    e = document.createElement('span');
    e.id = id + '_err';
    e.style.cssText = 'color:#dc3545;font-size:0.78rem;margin-top:3px;display:block;';
    f.parentNode.appendChild(e);
  }
  e.textContent = msg;
  f.style.borderColor = '#dc3545';
}
function clearError(id) {
  const f = document.getElementById(id);
  const e = document.getElementById(id + '_err');
  if (e) e.textContent = '';
  if (f) f.style.borderColor = '';
}

/* ---- Validators ---- */
function validateRegister() {
  let ok = true;
  ['username','password','fullName','email','cellphone'].forEach(clearError);
  const u  = document.getElementById('username').value.trim();
  const p  = document.getElementById('password').value.trim();
  const n  = document.getElementById('fullName').value.trim();
  const em = document.getElementById('email').value.trim();
  const c  = document.getElementById('cellphone').value.trim();
  if (u.length < 3)  { showError('username', 'Minimum 3 characters.');   ok = false; }
  if (p.length < 6)  { showError('password', 'Minimum 6 characters.');   ok = false; }
  if (!n)            { showError('fullName',  'Full name is required.');  ok = false; }
  if (!/^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$/.test(em))
                     { showError('email',     'Enter a valid email.');    ok = false; }
  if (!/^\d{10,15}$/.test(c))
                     { showError('cellphone', '10-15 digit number.');     ok = false; }
  return ok;
}

function validateLogin() {
  let ok = true;
  ['username','password'].forEach(clearError);
  if (!document.getElementById('username').value.trim()) { showError('username','Required.'); ok=false; }
  if (!document.getElementById('password').value.trim()) { showError('password','Required.'); ok=false; }
  return ok;
}

function validateRegisterProduct() {
  let ok = true;
  ['catalogId','serialNo','purchaseDate'].forEach(clearError);
  if (!document.getElementById('catalogId').value)       { showError('catalogId',    'Select a product.');         ok=false; }
  if (!document.getElementById('serialNo').value.trim()) { showError('serialNo',     'Serial number required.');   ok=false; }
  if (!document.getElementById('purchaseDate').value)    { showError('purchaseDate', 'Purchase date required.');   ok=false; }
  return ok;
}

function validateClaim() {
  let ok = true;
  ['dateOfClaim','description'].forEach(clearError);
  if (!document.getElementById('dateOfClaim').value) { showError('dateOfClaim','Date required.'); ok=false; }
  if (document.getElementById('description').value.trim().length < 10)
    { showError('description','Minimum 10 characters.'); ok=false; }
  return ok;
}

function validateAddProduct() {
  clearError('productName');
  if (!document.getElementById('productName').value.trim()) {
    showError('productName','Product name required.'); return false;
  }
  return true;
}

/* ---- Client-side table sort ---- */
function sortTable(tableId, colIndex) {
  const tbl  = document.getElementById(tableId);
  if (!tbl) return;
  const tbody = tbl.tBodies[0];
  const rows  = Array.from(tbody.rows);
  const asc   = tbl.dataset.sortCol == colIndex && tbl.dataset.sortDir === 'asc';
  rows.sort(function(a, b) {
    const av = a.cells[colIndex] ? a.cells[colIndex].innerText.trim().toLowerCase() : '';
    const bv = b.cells[colIndex] ? b.cells[colIndex].innerText.trim().toLowerCase() : '';
    return asc ? bv.localeCompare(av) : av.localeCompare(bv);
  });
  rows.forEach(function(r) { tbody.appendChild(r); });
  tbl.dataset.sortCol = colIndex;
  tbl.dataset.sortDir = asc ? 'desc' : 'asc';
  Array.from(tbl.tHead.rows[0].cells).forEach(function(th, i) {
    th.innerText = th.innerText.replace(/ [\u25b2\u25bc]$/, '');
    if (i === colIndex) th.innerText += asc ? ' \u25b2' : ' \u25bc';
  });
}
