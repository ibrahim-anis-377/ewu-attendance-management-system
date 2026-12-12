var RC = (function () {
    'use strict';
    var MARKS = ['Present', 'Late', 'Absent'];
    var KEYS = { p: 'Present', l: 'Late', a: 'Absent' };
    var S = { sections: [], sectionId: null, sessions: [], session: null, policy: null,
              students: [], filter: '', roll: 0, busy: false };
    var esc = function (v) { return apex.util.escapeHTML(v == null ? '' : String(v)); };
    var root;

    /* Data comes from three hidden SQL report regions (views V_RC_SECTIONS, V_RC_SESSIONS, V_RC_ROSTER).
       Each row holds one JSON object in column J. No PL/SQL callbacks. */
    function rows(staticId) {
        var el = document.getElementById(staticId);
        if (!el) { return []; }
        return Array.prototype.map.call(el.querySelectorAll('td[headers="J"]'), function (td) {
            try { return JSON.parse(td.textContent); } catch (e) { return null; }
        }).filter(Boolean);
    }
    function refreshData(staticId, item, value) {
        apex.item(item).setValue(value);
        return new Promise(function (resolve) {
            apex.jQuery('#' + staticId).one('apexafterrefresh', function () { resolve(rows(staticId)); });
            apex.region(staticId).refresh();
        });
    }
    /* Writes go through a native Form DML process on view V_RC_COMMAND (INSTEAD OF trigger). */
    function command(cmd, values) {
        apex.item('P20_CMD').setValue(cmd);
        Object.keys(values).forEach(function (k) { apex.item(k).setValue(values[k]); });
        apex.page.submit({ request: cmd, showWait: true });
    }
    function initials(n) {
        var p = String(n).replace(/^(Md\.?|Dr\.?)\s+/i, '').trim().split(/\s+/);
        return ((p[0] || '?')[0] + (p.length > 1 ? p[p.length - 1][0] : '')).toUpperCase();
    }
    function changes() {
        return S.students.filter(function (s) { return s.status && (s.status !== s.saved || (s.status === 'Late' && (s.reason || '').trim() !== (s.savedReason || ''))); });
    }
    function lateMissing() {
        return S.students.filter(function (s) { return s.status === 'Late' && !(s.reason || '').trim(); }).length;
    }
    function unmarked() {
        return S.students.filter(function (s) { return !s.status; }).length;
    }
    /* attendance % = (Present + Late + Excused - one Late per "lates per absence") / classes held.
       before(s): without today's class.  projected(s): with today's mark (unmarked -> same as before). */
    function calc(s, withMark) {
        var c = { Present: s.p, Late: s.l, Absent: s.a, Excused: s.e };
        var held = s.held;
        if (S.session.status !== 'Cancelled' && s.db) { c[s.db] -= 1; held -= 1; }
        if (withMark && S.session.status !== 'Cancelled' && s.status) { c[s.status] += 1; held += 1; }
        if (held <= 0) { return 100; }
        var eff = c.Present + c.Excused + c.Late - Math.floor(c.Late / S.policy.lpa);
        return Math.round(eff / held * 10000) / 100;
    }
    function before(s) { return calc(s, false); }
    function projected(s) { return calc(s, true); }
    function band(p) {
        return p < S.policy.min ? 'bad' : (p < S.policy.warn ? 'warn' : 'good');
    }
    function locked() {
        return !S.session || S.session.today !== 'Y';
    }

    /* ---------------- render: sections ---------------- */
    function renderSections() {
        var h = S.sections.map(function (x) {
            return '<button type="button" class="rc-sec' + (x.id === S.sectionId ? ' is-on' : '') + '" data-sec="' + esc(x.id) + '">' +
                '<span class="rc-sec-code">' + esc(x.course) + '<small>Sec ' + esc(x.sec) + '</small></span>' +
                '<span class="rc-sec-name">' + esc(x.name) + '</span>' +
                '<span class="rc-sec-fac">' + esc(x.faculty) + '</span>' +
                '<span class="rc-sec-stats"><b>' + esc(x.enrolled) + '</b> students · <b>' + esc(x.avg) + '%</b> avg' +
                (x.risk ? ' · <em>' + esc(x.risk) + ' at risk</em>' : '') + '</span></button>';
        }).join('');
        root.querySelector('.rc-sections').innerHTML = h;
    }

    /* ---------------- render: class timeline ---------------- */
    function todayClass() {
        return S.sessions.find(function (x) { return x.today === 'Y' && x.status !== 'Cancelled'; });
    }
    function renderSessions() {
        var box = root.querySelector('.rc-timeline');
        if (!S.sectionId) { box.innerHTML = '<p class="rc-hint">Choose a section above to start today\'s class.</p>'; return; }
        var dateTxt = new Date().toLocaleDateString('en-GB', { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' });
        var t = todayClass();
        var html;
        if (t) {
            html = '<div class="rc-start rc-start--open"><span class="rc-start-title"><span class="fa fa-check-circle"></span> Today\'s class is open</span>' +
                '<span class="rc-start-date"><span class="fa fa-calendar"></span> ' + esc(dateTxt) + ' \u00b7 Class #' + esc(t.no) + ' \u00b7 ' + esc(t.type) + '</span>' +
                (S.session && S.session.id === t.id ? '' : '<button type="button" class="rc-btn rc-btn--gold" data-act="open-today">Continue marking</button>') + '</div>';
        } else {
            html = '<div class="rc-start"><span class="rc-start-title"><span class="fa fa-plus-circle"></span> Start today\'s class</span>' +
                '<span class="rc-start-date"><span class="fa fa-calendar"></span> ' + esc(dateTxt) + '</span>' +
                '<select class="rc-start-type" aria-label="Class type"><option>Lecture</option><option>Lab</option></select>' +
                '<input class="rc-start-topic" type="text" maxlength="200" placeholder="Topic (optional)" aria-label="Topic">' +
                '<button type="button" class="rc-btn rc-btn--gold" data-act="start">Start class</button></div>';
        }
        box.innerHTML = html + '<p class="rc-lockline"><span class="fa fa-lock"></span> Attendance can only be taken for today\'s class. Previous classes are locked and cannot be edited.</p>';
    }

    /* ---------------- render: board ---------------- */
    function tile(s) {
        var p = projected(s);
        var moved = !!s.status;
        var edited = s.status !== s.saved || (s.status === 'Late' && (s.reason || '').trim() !== (s.savedReason || ''));
        var b = band(p);
        var note = '';
        if (b === 'bad') { note = '<span class="rc-flag rc-flag--bad"><span class="fa fa-exclamation-triangle"></span> Not eligible</span>'; }
        else if (b === 'warn') { note = '<span class="rc-flag rc-flag--warn">Warning</span>'; }
        var pctTxt = moved ? esc(before(s).toFixed(1)) + '% <span class="fa fa-long-arrow-right"></span> <b>' + p.toFixed(1) + '%</b>'
                           : '<b>' + p.toFixed(1) + '%</b>';
        var btns = MARKS.map(function (k) {
            return '<button type="button" class="rc-mk rc-mk--' + k + (s.status === k ? ' is-on' : '') + '" data-row-mark="' + k + '"' +
                (locked() ? ' disabled' : '') + ' aria-pressed="' + (s.status === k) + '">' + k + '</button>';
        }).join('');
        var extra = s.status === 'Excused' ? '<span class="rc-exc">Excused (approved leave)</span>'
                  : (!s.status ? '<span class="rc-exc rc-exc--none">Not marked</span>' : '');
        var why = s.status === 'Late'
            ? '<span class="rc-reason"><span class="fa fa-pencil" aria-hidden="true"></span><input type="text" class="rc-reason-in" maxlength="200" ' +
              'placeholder="Reason for being late (required)" aria-label="Reason for being late" value="' + esc(s.reason) + '"' +
              (locked() ? ' disabled' : '') + (!(s.reason || '').trim() ? ' data-empty="Y"' : '') + '></span>'
            : '';
        return '<div class="rc-row" tabindex="0" data-sid="' + esc(s.sid) + '" data-st="' + esc(s.status || 'None') + '"' +
            (edited ? ' data-moved="Y"' : '') + '>' +
            '<span class="rc-av">' + esc(initials(s.name)) + '</span>' +
            '<span class="rc-who"><span class="rc-nm">' + esc(s.name) + '</span><span class="rc-id">' + esc(s.sid) + '</span>' + extra + '</span>' +
            '<span class="rc-rowpct"><span class="rc-meter rc-meter--' + b + '"><i style="width:' + Math.max(0, Math.min(100, p)) + '%"></i>' +
            '<em style="left:' + S.policy.min + '%"></em></span><span class="rc-pct">' + pctTxt + note + '</span></span>' +
            '<span class="rc-mks">' + btns + '</span>' + why + '</div>';
    }
    function renderBoard() {
        var box = root.querySelector('.rc-board');
        if (!S.session) {
            box.innerHTML = '<div class="rc-empty"><span class="fa fa-hand-pointer-o"></span>' +
                '<p>Start today\'s class to begin taking attendance.</p></div>';
            renderDock(); return;
        }
        var ses = S.session;
        var head = '<div class="rc-head"><div><div class="rc-kicker">' + esc(ses.label) + ' · Class #' + esc(ses.no) + ' · ' + esc(ses.type) + '</div>' +
            '<h2 class="rc-title">' + esc(ses.date) + '</h2>' +
            (ses.topic ? '<div class="rc-topic">' + esc(ses.topic) + '</div>' : '') + '</div>' +
            '<div class="rc-tools"><input type="search" class="rc-search" placeholder="Find a student" value="' + esc(S.filter) + '">' +
            '<button type="button" class="rc-btn" data-act="all"' + (locked() ? ' disabled' : '') + '><span class="fa fa-check-circle"></span> Mark all present</button>' +
            '<button type="button" class="rc-btn rc-btn--navy" data-act="roll"' + (locked() ? ' disabled' : '') + '><span class="fa fa-bullhorn"></span> Roll call mode</button></div></div>';
        var banner = '';
        if (ses.today !== 'Y') { banner = '<div class="rc-banner rc-banner--lock"><span class="fa fa-lock"></span> This is not today\'s class, so it is locked.</div>'; }
        else if (ses.status === 'Cancelled') { banner = '<div class="rc-banner">This class was cancelled, so it does not count towards attendance.</div>'; }
        var q = S.filter.toLowerCase();
        var list = S.students.filter(function (s) { return !q || s.name.toLowerCase().indexOf(q) > -1 || s.sid.indexOf(q) > -1; });
        var legend = '<div class="rc-legend">Choose <b>Present</b>, <b>Late</b> or <b>Absent</b> for every student. A <b>Late</b> mark needs a reason. <b>Save</b> unlocks once all students are marked. ' +
            'Keyboard: select a row and press <kbd>P</kbd> <kbd>L</kbd> <kbd>A</kbd>. ' +
            'The bar shows the student\'s attendance after this mark; the line marks the ' + esc(S.policy.min) + '% exam limit.</div>';
        box.innerHTML = head + banner + legend + '<div class="rc-list">' + (list.length ? list.map(tile).join('') : '<p class="rc-hint">No student matches the search.</p>') + '</div>';
        renderDock();
    }
    function refreshTile(sid) {
        var s = S.students.find(function (x) { return x.sid === sid; });
        var el = root.querySelector('.rc-row[data-sid="' + CSS.escape(sid) + '"]');
        if (s && el) { el.outerHTML = tile(s); }
        renderDock();
    }

    /* ---------------- render: dock ---------------- */
    function renderDock() {
        var dock = root.querySelector('.rc-dock');
        if (!S.session) { dock.hidden = true; return; }
        dock.hidden = false;
        var n = S.students.length || 1;
        var cnt = { Present: 0, Late: 0, Absent: 0, Excused: 0, None: 0 };
        var risk = 0;
        S.students.forEach(function (s) { cnt[s.status || 'None'] += 1; if (projected(s) < S.policy.min) { risk += 1; } });
        var seg = ['Present', 'Late', 'Absent', 'Excused', 'None'].map(function (k) {
            return cnt[k] ? '<i class="rc-seg rc-seg--' + k + '" style="flex:' + cnt[k] + '"></i>' : '';
        }).join('');
        var ch = changes().length;
        var left = unmarked();
        var miss = lateMissing();
        var canSave = !left && !miss && ch && !locked();
        var hint = left ? 'Mark ' + left + ' more student' + (left > 1 ? 's' : '') + ' to save'
                 : miss ? 'Write a reason for ' + miss + ' late student' + (miss > 1 ? 's' : '')
                 : (ch ? ch + ' unsaved change' + (ch > 1 ? 's' : '') : 'All changes saved');
        dock.innerHTML = '<div class="rc-dock-bar">' + seg + '</div>' +
            '<div class="rc-dock-row"><div class="rc-counts">' +
            '<span><i class="rc-dot rc-dot--Present"></i>' + cnt.Present + ' present</span>' +
            '<span><i class="rc-dot rc-dot--Late"></i>' + cnt.Late + ' late</span>' +
            '<span><i class="rc-dot rc-dot--Absent"></i>' + cnt.Absent + ' absent</span>' +
            '<span><i class="rc-dot rc-dot--Excused"></i>' + cnt.Excused + ' excused</span>' +
            (cnt.None ? '<span><i class="rc-dot rc-dot--None"></i>' + cnt.None + ' not marked</span>' : '') +
            '<span class="rc-risk">' + risk + ' of ' + S.students.length + ' below ' + esc(S.policy.min) + '%</span></div>' +
            '<div class="rc-save"><span class="rc-pending">' + hint + '</span>' +
            '<button type="button" class="rc-btn rc-btn--gold" data-act="save"' + (canSave ? '' : ' disabled') + '>' +
            '<span class="fa fa-save"></span> Save attendance</button></div></div>';
    }

    /* ---------------- roll call mode ---------------- */
    function renderRoll() {
        var ov = root.querySelector('.rc-roll');
        var s = S.students[S.roll];
        if (!s) {
            ov.innerHTML = '<div class="rc-roll-card rc-roll-done"><span class="fa fa-check-circle"></span>' +
                '<h3>Roll call complete</h3><p>' + (unmarked() ? unmarked() + ' student(s) still not marked.' : changes().length + ' mark(s) ready to save.') + '</p>' +
                '<div class="rc-roll-actions"><button type="button" class="rc-btn rc-btn--gold" data-act="roll-save">Save now</button>' +
                '<button type="button" class="rc-btn" data-act="roll-close">Back to board</button></div></div>';
            return;
        }
        var p = projected(s);
        ov.innerHTML = '<div class="rc-roll-top"><span>' + esc(S.session.label) + ' · Class #' + esc(S.session.no) + '</span>' +
            '<span>' + (S.roll + 1) + ' / ' + S.students.length + '</span>' +
            '<button type="button" class="rc-roll-x" data-act="roll-close" aria-label="Close">&times;</button></div>' +
            '<div class="rc-roll-progress"><i style="width:' + ((S.roll) / S.students.length * 100) + '%"></i></div>' +
            '<div class="rc-roll-card" data-st="' + esc(s.status || 'None') + '">' +
            '<span class="rc-roll-av">' + esc(initials(s.name)) + '</span>' +
            '<h3>' + esc(s.name) + '</h3><div class="rc-roll-id">' + esc(s.sid) + '</div>' +
            '<div class="rc-roll-pct rc-roll-pct--' + band(p) + '">Attendance after this mark: <b>' + p.toFixed(1) + '%</b>' +
            (band(p) === 'bad' ? ' — below the ' + esc(S.policy.min) + '% exam limit' : '') + '</div>' +
            '<div class="rc-roll-btns">' + MARKS.map(function (k) {
                return '<button type="button" class="rc-roll-btn rc-roll-btn--' + k + (s.status === k ? ' is-on' : '') +
                    '" data-mark="' + k + '"><kbd>' + k[0] + '</kbd>' + k + '</button>';
            }).join('') + '</div>' +
            (s.status === 'Late' ? '<div class="rc-roll-reason"><input type="text" class="rc-reason-in rc-roll-reason-in" maxlength="200" ' +
                'placeholder="Reason for being late (required), then press Enter" aria-label="Reason for being late" value="' + esc(s.reason) + '"></div>' : '') +
            '<div class="rc-roll-nav"><button type="button" class="rc-btn" data-act="roll-prev">&larr; Previous</button>' +
            '<span>Keys: P L A · arrows to move · Esc to close</span>' +
            '<button type="button" class="rc-btn" data-act="roll-next">Next &rarr;</button></div></div>';
    }
    function openRoll() {
        S.roll = 0;
        var ov = root.querySelector('.rc-roll');
        ov.hidden = false;
        document.body.classList.add('rc-noscroll');
        renderRoll();
    }
    function closeRoll() {
        root.querySelector('.rc-roll').hidden = true;
        document.body.classList.remove('rc-noscroll');
        renderBoard();
    }
    function rollMark(k) {
        var s = S.students[S.roll];
        if (!s) { return; }
        s.status = k;
        if (k === 'Late') {
            renderRoll();
            var ri = root.querySelector('.rc-roll-reason-in');
            if (ri) { ri.focus(); }
            return;
        }
        S.roll += 1;
        renderRoll();
    }

    /* ---------------- data loading ---------------- */
    function loadSections() {
        S.sections = rows('rc_data_sections');
        renderSections();
        var keep = apex.item('P20_SEL_SECTION').getValue();
        if (keep && S.sections.some(function (x) { return x.id === keep; })) {
            S.sectionId = keep;
            renderSections();
            return loadSessions();
        }
        return Promise.resolve();
    }
    function loadSessions() {
        return refreshData('rc_data_sessions', 'P20_SEL_SECTION', S.sectionId).then(function (d) {
            S.sessions = d || [];
            renderSessions();
            var t = todayClass();
            if (t && (!S.session || S.session.id !== t.id)) { return loadRoster(t.id); }
        });
    }
    function loadRoster(id) {
        return refreshData('rc_data_roster', 'P20_SEL_SESSION', id).then(function (d) {
            var head = d.filter(function (x) { return x.k === 'H'; })[0];
            if (!head) { apex.message.showErrors([{ type: 'error', location: 'page', message: 'Could not load class', unsafe: false }]); return; }
            S.session = head.session;
            S.policy = head.policy;
            S.students = d.filter(function (x) { return x.k === 'S'; }).map(function (s) {
                s.db = s.status;
                if (s.auto === 'Y') { s.status = null; }
                s.saved = s.status;
                s.reason = s.reason || '';
                s.savedReason = s.reason;
                return s;
            });
            renderSessions();
            renderBoard();
        });
    }
    function guard(next) {
        if (changes().length) {
            apex.message.confirm('You have unsaved attendance changes. Discard them?', function (ok) { if (ok) { next(); } });
        } else { next(); }
    }

    /* ---------------- actions ---------------- */
    function save() {
        var list = changes().map(function (s) { return { sid: s.sid, st: s.status, rs: s.status === 'Late' ? (s.reason || '').trim() : null }; });
        if (!list.length || S.busy || unmarked() || lateMissing()) { return; }
        S.busy = true;
        command('SAVE', { P20_SESSION_ID: S.session.id, P20_MARKS: JSON.stringify(list) });
    }
    function startClass() {
        var type = root.querySelector('.rc-start-type').value;
        var topic = root.querySelector('.rc-start-topic').value;
        command('START', { P20_SECTION_ID: S.sectionId, P20_SESSION_TYPE: type, P20_TOPIC: topic });
    }
    function setMark(sid, k) {
        var s = S.students.find(function (x) { return x.sid === sid; });
        if (!s || locked()) { return; }
        s.status = k;
        refreshTile(sid);
        var el = root.querySelector('.rc-row[data-sid="' + CSS.escape(sid) + '"]');
        if (el) { var fi = k === 'Late' ? el.querySelector('.rc-reason-in') : null; (fi || el).focus(); }
    }

    /* ---------------- events ---------------- */
    function bind() {
        root.addEventListener('click', function (e) {
            var t = e.target.closest('[data-sec],[data-ses],[data-act],[data-row-mark],[data-mark]');
            if (!t) { return; }
            if (t.dataset.sec) {
                guard(function () { S.sectionId = t.dataset.sec; S.session = null; S.students = []; renderSections(); renderBoard(); loadSessions(); });
            } else if (t.dataset.ses) {
                guard(function () { loadRoster(t.dataset.ses); });
            } else if (t.dataset.mark) {
                rollMark(t.dataset.mark);
            } else if (t.dataset.rowMark) {
                setMark(t.closest('.rc-row').dataset.sid, t.dataset.rowMark);
            } else {
                switch (t.dataset.act) {
                    case 'start': startClass(); break;
                    case 'open-today': if (todayClass()) { loadRoster(todayClass().id); } break;
                    case 'all': S.students.forEach(function (s) { s.status = 'Present'; }); renderBoard(); break;
                    case 'roll': openRoll(); break;
                    case 'roll-close': closeRoll(); break;
                    case 'roll-prev': S.roll = Math.max(0, S.roll - 1); renderRoll(); break;
                    case 'roll-next': S.roll = Math.min(S.students.length, S.roll + 1); renderRoll(); break;
                    case 'roll-save': closeRoll(); save(); break;
                    case 'save': save(); break;
                }
            }
        });
        root.addEventListener('input', function (e) {
            if (e.target.classList.contains('rc-reason-in')) {
                var row = e.target.closest('.rc-row');
                var cur = row ? S.students.find(function (x) { return x.sid === row.dataset.sid; }) : S.students[S.roll];
                if (cur) { cur.reason = e.target.value; }
                if (e.target.value.trim()) { e.target.removeAttribute('data-empty'); } else { e.target.setAttribute('data-empty', 'Y'); }
                if (row) { row.setAttribute('data-moved', 'Y'); }
                renderDock();
                return;
            }
            if (e.target.classList.contains('rc-search')) {
                S.filter = e.target.value;
                var pos = e.target.selectionStart;
                renderBoard();
                var inp = root.querySelector('.rc-search');
                inp.focus();
                inp.setSelectionRange(pos, pos);
            }
        });
        document.addEventListener('keydown', function (e) {
            var roll = root.querySelector('.rc-roll');
            if (e.target.classList && e.target.classList.contains('rc-reason-in')) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    if (!roll.hidden) { if (e.target.value.trim()) { S.roll += 1; renderRoll(); } }
                    else { var r0 = e.target.closest('.rc-row'); if (r0) { r0.focus(); } }
                } else if (e.key === 'Escape' && !roll.hidden) { closeRoll(); }
                return;
            }
            if (!roll.hidden) {
                var k = KEYS[e.key.toLowerCase()];
                if (k) { e.preventDefault(); rollMark(k); }
                else if (e.key === 'ArrowRight') { S.roll = Math.min(S.students.length, S.roll + 1); renderRoll(); }
                else if (e.key === 'ArrowLeft') { S.roll = Math.max(0, S.roll - 1); renderRoll(); }
                else if (e.key === 'Escape') { closeRoll(); }
                return;
            }
            var tile = document.activeElement && document.activeElement.closest && document.activeElement.closest('.rc-row');
            if (tile && KEYS[e.key.toLowerCase()]) { e.preventDefault(); setMark(tile.dataset.sid, KEYS[e.key.toLowerCase()]); }
        });
    }

    function init() {
        root = document.getElementById('rc-app');
        if (!root) { return; }
        root.innerHTML =
            '<div class="rc-step"><span class="rc-step-no">1</span> Choose a section</div>' +
            '<div class="rc-sections"></div>' +
            '<div class="rc-step"><span class="rc-step-no">2</span> Start today\'s class</div>' +
            '<div class="rc-timeline"></div>' +
            '<div class="rc-step"><span class="rc-step-no">3</span> Mark the class</div>' +
            '<div class="rc-board"></div>' +
            '<div class="rc-dock" hidden></div>' +
            '<div class="rc-roll" hidden></div>';
        bind();
        renderSessions();
        renderBoard();
        loadSections();
    }
    return { init: init };
})();
