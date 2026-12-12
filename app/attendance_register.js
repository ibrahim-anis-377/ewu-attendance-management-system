var AR = (function () {
    'use strict';
    /* Attendance Register: section heatmap built from three hidden SQL report regions
       (V_RC_SECTIONS, V_AR_SESSIONS, V_AR_STUDENTS). No PL/SQL. */
    var S = { sections: [], sectionId: null, sessions: [], students: [], filter: 'all', sort: 'risk', q: '', open: false };
    var NAMES = { P: 'Present', L: 'Late', A: 'Absent', E: 'Excused', '-': 'Not marked', C: 'Cancelled' };
    var root;
    var esc = function (v) { return apex.util.escapeHTML(v == null ? '' : String(v)); };

    function rows(id) {
        var el = document.getElementById(id);
        if (!el) { return []; }
        return Array.prototype.map.call(el.querySelectorAll('td[headers="J"]'), function (td) {
            try { return JSON.parse(td.textContent); } catch (e) { return null; }
        }).filter(Boolean);
    }
    function refresh(id) {
        return new Promise(function (resolve) {
            apex.jQuery('#' + id).one('apexafterrefresh', function () { resolve(rows(id)); });
            apex.region(id).refresh();
        });
    }
    function band(p, s) {
        if (p == null) { return 'none'; }
        return p < s.min ? 'bad' : (p < s.warn ? 'warn' : 'good');
    }
    function initials(n) {
        var p = String(n).replace(/^(Md\.?|Dr\.?)\s+/i, '').trim().split(/\s+/);
        return ((p[0] || '?')[0] + (p.length > 1 ? p[p.length - 1][0] : '')).toUpperCase();
    }
    function trend(s) {
        var held = s.cells.split('').filter(function (c) { return 'PLAE'.indexOf(c) > -1; });
        if (held.length < 6) { return { k: 'flat', t: 'Not enough classes yet' }; }
        var last = held.slice(-4), got = last.filter(function (c) { return c !== 'A'; }).length;
        var recent = got / last.length * 100;
        if (recent >= s.pct + 8) { return { k: 'up', t: 'Improving: ' + got + ' of the last 4 classes attended' }; }
        if (recent <= s.pct - 8) { return { k: 'down', t: 'Slipping: ' + got + ' of the last 4 classes attended' }; }
        return { k: 'flat', t: 'Steady: ' + got + ' of the last 4 classes attended' };
    }
    function ring(p, b) {
        var r = 17, c = 2 * Math.PI * r, v = Math.max(0, Math.min(100, p || 0));
        return '<svg class="ar-ring ar-ring--' + b + '" viewBox="0 0 44 44" aria-hidden="true">' +
            '<circle cx="22" cy="22" r="' + r + '" class="ar-ring-bg"></circle>' +
            '<circle cx="22" cy="22" r="' + r + '" class="ar-ring-val" stroke-dasharray="' + (c * v / 100).toFixed(1) + ' ' + c.toFixed(1) + '"></circle>' +
            '</svg><span class="ar-ring-txt">' + (p == null ? '–' : Math.round(p)) + '<small>%</small></span>';
    }

    /* ---------- section switcher ---------- */
    function current() { return S.sections.filter(function (x) { return x.id === S.sectionId; })[0]; }
    function renderSwitch() {
        var c = current();
        var box = root.querySelector('.ar-switch');
        var list = S.sections.filter(function (x) {
            var q = (S.switchQ || '').toLowerCase();
            return !q || (x.course + ' ' + x.name + ' ' + x.faculty).toLowerCase().indexOf(q) > -1;
        });
        box.innerHTML =
            '<button type="button" class="ar-switch-btn" data-act="switch" aria-expanded="' + S.open + '">' +
            (c ? '<span class="ar-switch-code">' + esc(c.course) + '<em>Sec ' + esc(c.sec) + '</em></span>' +
                 '<span class="ar-switch-name">' + esc(c.name) + ' · ' + esc(c.faculty) + '</span>'
               : '<span class="ar-switch-name">Choose a section to open its register</span>') +
            '<span class="fa fa-chevron-down" aria-hidden="true"></span></button>' +
            (S.open ? '<div class="ar-switch-panel"><input type="search" class="ar-switch-q" placeholder="Search course, name or faculty" value="' + esc(S.switchQ || '') + '">' +
                '<div class="ar-switch-list">' + list.map(function (x) {
                    var b = x.avg == null ? 'none' : (x.avg < 70 ? 'bad' : (x.avg < 80 ? 'warn' : 'good'));
                    return '<button type="button" class="ar-opt' + (x.id === S.sectionId ? ' is-on' : '') + '" data-sec="' + esc(x.id) + '">' +
                        '<span class="ar-opt-code">' + esc(x.course) + ' <em>' + esc(x.sec) + '</em></span>' +
                        '<span class="ar-opt-name">' + esc(x.name) + '<small>' + esc(x.faculty) + ' · ' + esc(x.enrolled) + ' students</small></span>' +
                        '<span class="ar-opt-avg ar-opt-avg--' + b + '">' + (x.avg == null ? '–' : esc(x.avg) + '%') + '</span>' +
                        (x.risk ? '<span class="ar-opt-risk" title="Not eligible">' + esc(x.risk) + '</span>' : '<span></span>') + '</button>';
                }).join('') + (list.length ? '' : '<p class="ar-muted">No section matches.</p>') + '</div></div>' : '');
        if (S.open) { var q = box.querySelector('.ar-switch-q'); q.focus(); q.setSelectionRange(q.value.length, q.value.length); }
    }

    /* ---------- register ---------- */
    function counts() {
        var c = { all: S.students.length, bad: 0, warn: 0, late: 0 };
        S.students.forEach(function (s) {
            var b = band(s.pct, s);
            if (b === 'bad') { c.bad += 1; } else if (b === 'warn') { c.warn += 1; }
            if (s.l >= 2) { c.late += 1; }
        });
        return c;
    }
    function visible() {
        var q = S.q.toLowerCase();
        var list = S.students.filter(function (s) {
            var b = band(s.pct, s);
            if (S.filter === 'bad' && b !== 'bad') { return false; }
            if (S.filter === 'warn' && b !== 'warn') { return false; }
            if (S.filter === 'late' && s.l < 2) { return false; }
            return !q || s.name.toLowerCase().indexOf(q) > -1 || s.sid.indexOf(q) > -1;
        });
        var by = {
            risk: function (a, b) { return (a.pct == null ? 999 : a.pct) - (b.pct == null ? 999 : b.pct) || a.name.localeCompare(b.name); },
            name: function (a, b) { return a.name.localeCompare(b.name); },
            absent: function (a, b) { return b.a - a.a || a.name.localeCompare(b.name); },
            late: function (a, b) { return b.l - a.l || a.name.localeCompare(b.name); }
        };
        return list.sort(by[S.sort]);
    }
    function snapshot() {
        var held = S.sessions.filter(function (x) { return x.status !== 'Cancelled' && x.turnout != null; });
        var avg = S.students.length ? S.students.reduce(function (t, s) { return t + (s.pct || 0); }, 0) / S.students.length : 0;
        var worst = held.slice().sort(function (a, b) { return a.turnout - b.turnout; })[0];
        var c = counts();
        var tiles = [
            ['fa-line-chart', avg.toFixed(1) + '%', 'Class average', band(avg, S.students[0] || { min: 70, warn: 80 })],
            ['fa-calendar-check-o', held.length, 'Classes held' + (S.sessions.length > held.length ? ' (' + (S.sessions.length - held.length) + ' cancelled)' : ''), 'navy'],
            ['fa-exclamation-triangle', c.bad, 'Not eligible · ' + c.warn + ' on warning', c.bad ? 'bad' : 'good'],
            ['fa-arrow-down', worst ? worst.turnout + '%' : '–', worst ? 'Lowest turnout: ' + worst.d + ' ' + worst.m + ' (#' + worst.no + ')' : 'Lowest turnout', 'warn']
        ];
        return '<div class="ar-snap">' + tiles.map(function (t) {
            return '<div class="ar-tile ar-tile--' + t[3] + '"><span class="fa ' + t[0] + '" aria-hidden="true"></span><div><b>' + esc(t[1]) + '</b><small>' + esc(t[2]) + '</small></div></div>';
        }).join('') + '</div>';
    }
    function toolbar() {
        var c = counts();
        var chips = [['all', 'Everyone', c.all], ['bad', 'Not eligible', c.bad], ['warn', 'Warning', c.warn], ['late', 'Late 2+ times', c.late]];
        return '<div class="ar-tools"><div class="ar-chips" role="tablist">' + chips.map(function (x) {
            return '<button type="button" role="tab" class="ar-chip ar-chip--' + x[0] + (S.filter === x[0] ? ' is-on' : '') + '" data-filter="' + x[0] + '" aria-selected="' + (S.filter === x[0]) + '">' +
                esc(x[1]) + '<span>' + x[2] + '</span></button>';
        }).join('') + '</div>' +
            '<div class="ar-tools-right"><input type="search" class="ar-q" placeholder="Find a student" value="' + esc(S.q) + '">' +
            '<label class="ar-sort">Sort <select class="ar-sort-sel">' +
            [['risk', 'Lowest attendance first'], ['name', 'Name'], ['absent', 'Most absences'], ['late', 'Most lates']].map(function (o) {
                return '<option value="' + o[0] + '"' + (S.sort === o[0] ? ' selected' : '') + '>' + o[1] + '</option>';
            }).join('') + '</select></label></div></div>';
    }
    function matrix() {
        var ses = S.sessions;
        var months = [];
        ses.forEach(function (x) { var l = months[months.length - 1]; if (l && l.m === x.m) { l.n += 1; } else { months.push({ m: x.m, n: 1 }); } });
        var cols = 'grid-template-columns: var(--ar-left) repeat(' + ses.length + ', var(--ar-cell)) var(--ar-right);';
        var head =
            '<div class="ar-row ar-row--months" style="' + cols + '"><div class="ar-left ar-head-left">Student</div>' +
            months.map(function (m) { return '<div class="ar-month" style="grid-column: span ' + m.n + '">' + esc(m.m) + '</div>'; }).join('') +
            '<div class="ar-right ar-head-right">Absent · Late</div></div>' +
            '<div class="ar-row ar-row--pulse" style="' + cols + '"><div class="ar-left ar-pulse-label">Class turnout</div>' +
            ses.map(function (x, i) {
                if (x.status === 'Cancelled') { return '<div class="ar-pulse ar-pulse--c" data-col="' + i + '" title="Class #' + x.no + ' cancelled"><i style="height:100%"></i></div>'; }
                var t = x.turnout == null ? 0 : x.turnout;
                var b = t < 70 ? 'bad' : (t < 85 ? 'warn' : 'good');
                return '<div class="ar-pulse ar-pulse--' + b + '" data-col="' + i + '" title="Class #' + x.no + ' · ' + esc(x.d + ' ' + x.m) + ': ' + t + '% attended"><i style="height:' + Math.max(6, t) + '%"></i></div>';
            }).join('') + '<div class="ar-right"></div></div>' +
            '<div class="ar-row ar-row--days" style="' + cols + '"><div class="ar-left"></div>' +
            ses.map(function (x, i) {
                return '<div class="ar-day' + (x.today === 'Y' ? ' is-today' : '') + (x.type === 'Lab' ? ' is-lab' : '') + '" data-col="' + i + '"><b>' + esc(x.d) + '</b><small>' + esc(x.dow.slice(0, 2)) + '</small></div>';
            }).join('') + '<div class="ar-right"></div></div>';
        var list = visible();
        var body = list.map(function (s) {
            var b = band(s.pct, s), tr = trend(s);
            var notes = {}; (s.notes || []).forEach(function (n) { notes[n.n] = n.r; });
            return '<div class="ar-row ar-row--student ar-row--' + b + '" style="' + cols + '">' +
                '<div class="ar-left ar-who">' +
                '<span class="ar-ring-wrap" title="' + (s.pct == null ? 'No classes yet' : s.pct + '% attendance') + '">' + ring(s.pct, b) + '</span>' +
                '<span class="ar-name"><b>' + esc(s.name) + '</b><small>' + esc(s.sid) + '</small></span>' +
                '<span class="ar-trend ar-trend--' + tr.k + '" title="' + esc(tr.t) + '"><span class="fa ' +
                (tr.k === 'up' ? 'fa-arrow-up' : (tr.k === 'down' ? 'fa-arrow-down' : 'fa-minus')) + '" aria-hidden="true"></span></span></div>' +
                s.cells.split('').map(function (c, i) {
                    var x = ses[i] || {};
                    var note = notes[x.no];
                    return '<button type="button" class="ar-cell ar-cell--' + (c === '-' ? 'N' : c) + (x.today === 'Y' ? ' is-today' : '') + (note ? ' has-note' : '') +
                        '" data-sid="' + esc(s.sid) + '" data-col="' + i + '" aria-label="' + esc(s.name + ', class ' + x.no + ', ' + NAMES[c]) + '">' +
                        (c === '-' || c === 'C' ? '' : c) + '</button>';
                }).join('') +
                '<div class="ar-right ar-tally"><span class="ar-tally-a">' + s.a + '</span><span class="ar-tally-l">' + s.l + '</span>' +
                (s.elig === 'Not Eligible' ? '<span class="ar-flag">Not eligible</span>' : '') + '</div></div>';
        }).join('');
        return '<div class="ar-matrix-wrap"><div class="ar-matrix">' + head +
            (body || '<p class="ar-muted ar-empty-row">No student matches this view.</p>') + '</div></div>';
    }
    function legend() {
        return '<div class="ar-legend">' + ['P', 'L', 'A', 'E', 'N', 'C'].map(function (k) {
            return '<span><i class="ar-cell ar-cell--' + k + ' ar-cell--mini">' + (k === 'N' || k === 'C' ? '' : k) + '</i>' + (k === 'N' ? 'Not marked' : NAMES[k]) + '</span>';
        }).join('') + '<span><i class="ar-cell ar-cell--L has-note ar-cell--mini">L</i>Has a reason</span>' +
            '<span class="ar-legend-sep">Bars on top: share of the class that attended · Arrow: last 4 classes vs. overall</span></div>';
    }
    function renderBoard() {
        var box = root.querySelector('.ar-board');
        if (!S.sectionId) {
            box.innerHTML = '<div class="ar-empty"><span class="fa fa-th" aria-hidden="true"></span><h3>Open a section\'s register</h3>' +
                '<p>Pick a section above to see every student\'s attendance class by class, who is at risk, and which classes were poorly attended.</p></div>';
            return;
        }
        if (!S.sessions.length) {
            box.innerHTML = '<div class="ar-empty"><span class="fa fa-calendar-o" aria-hidden="true"></span><h3>No classes yet</h3><p>This section has no class sessions.</p></div>';
            return;
        }
        box.innerHTML = snapshot() + toolbar() + matrix() + legend();
    }
    function popover(cell) {
        closePop();
        var s = S.students.filter(function (x) { return x.sid === cell.dataset.sid; })[0];
        var x = S.sessions[+cell.dataset.col];
        if (!s || !x) { return; }
        var c = s.cells.charAt(+cell.dataset.col);
        var note = (s.notes || []).filter(function (n) { return n.n === x.no; })[0];
        var pop = document.createElement('div');
        pop.className = 'ar-pop';
        pop.setAttribute('role', 'dialog');
        pop.innerHTML = '<div class="ar-pop-top"><span class="ar-cell ar-cell--' + (c === '-' ? 'N' : c) + ' ar-cell--mini">' + (c === '-' || c === 'C' ? '' : c) + '</span>' +
            '<b>' + esc(NAMES[c]) + '</b><button type="button" class="ar-pop-x" aria-label="Close">&times;</button></div>' +
            '<div class="ar-pop-name">' + esc(s.name) + ' <small>' + esc(s.sid) + '</small></div>' +
            '<div class="ar-pop-meta">Class #' + esc(x.no) + ' · ' + esc(x.type) + '<br>' + esc(x.full) + (x.topic ? '<br><i>' + esc(x.topic) + '</i>' : '') + '</div>' +
            (note ? '<div class="ar-pop-note"><span class="fa fa-comment-o" aria-hidden="true"></span> ' + esc(note.r) + '</div>' : '') +
            '<div class="ar-pop-foot">Class turnout ' + (x.turnout == null ? '–' : x.turnout + '%') + '</div>';
        document.body.appendChild(pop);
        var r = cell.getBoundingClientRect();
        var left = Math.min(window.innerWidth - pop.offsetWidth - 12, Math.max(12, r.left + r.width / 2 - pop.offsetWidth / 2));
        var top = r.bottom + 8 + pop.offsetHeight > window.innerHeight ? r.top - pop.offsetHeight - 8 : r.bottom + 8;
        pop.style.left = left + 'px';
        pop.style.top = (top + window.scrollY) + 'px';
        pop.querySelector('.ar-pop-x').focus();
    }
    function closePop() { var p = document.querySelector('.ar-pop'); if (p) { p.remove(); } }

    /* ---------- data ---------- */
    function load(id) {
        S.sectionId = id; S.open = false; S.filter = 'all'; S.q = '';
        apex.item('P14_SECTION').setValue(id);
        renderSwitch();
        root.querySelector('.ar-board').innerHTML = '<div class="ar-empty"><span class="fa fa-spinner fa-anim-spin" aria-hidden="true"></span><p>Loading register…</p></div>';
        return Promise.all([refresh('ar_data_sessions'), refresh('ar_data_students')]).then(function (d) {
            S.sessions = d[0];
            S.students = d[1];
            renderBoard();
        });
    }

    function bind() {
        root.addEventListener('click', function (e) {
            var t = e.target.closest('[data-act],[data-sec],[data-filter],.ar-cell[data-sid]');
            if (!t) { return; }
            if (t.dataset.act === 'switch') { S.open = !S.open; renderSwitch(); }
            else if (t.dataset.sec) { load(t.dataset.sec); }
            else if (t.dataset.filter) { S.filter = t.dataset.filter; renderBoard(); }
            else if (t.dataset.sid) { e.stopPropagation(); popover(t); }
        });
        root.addEventListener('input', function (e) {
            if (e.target.classList.contains('ar-switch-q')) { S.switchQ = e.target.value; renderSwitch(); }
            else if (e.target.classList.contains('ar-q')) {
                S.q = e.target.value; var pos = e.target.selectionStart;
                renderBoard(); var q = root.querySelector('.ar-q'); q.focus(); q.setSelectionRange(pos, pos);
            }
        });
        root.addEventListener('change', function (e) {
            if (e.target.classList.contains('ar-sort-sel')) { S.sort = e.target.value; renderBoard(); }
        });
        root.addEventListener('mouseover', function (e) {
            var c = e.target.closest('[data-col]');
            root.querySelectorAll('.is-col').forEach(function (x) { x.classList.remove('is-col'); });
            if (c) { root.querySelectorAll('[data-col="' + c.dataset.col + '"]').forEach(function (x) { x.classList.add('is-col'); }); }
        });
        document.addEventListener('click', function (e) {
            // composedPath() is fixed at dispatch, so it still works after a re-render detached the target
            var path = e.composedPath ? e.composedPath() : [];
            var inside = function (cls) { return path.some(function (n) { return n.classList && n.classList.contains(cls); }); };
            if (inside('ar-pop-x') || (!inside('ar-pop') && !inside('ar-cell'))) { closePop(); }
            if (S.open && !inside('ar-switch')) { S.open = false; renderSwitch(); }
        });
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') { closePop(); if (S.open) { S.open = false; renderSwitch(); } }
        });
        window.addEventListener('scroll', closePop, { passive: true });
    }

    function init() {
        root = document.getElementById('ar-app');
        if (!root) { return; }
        root.innerHTML = '<div class="ar-switch"></div><div class="ar-board"></div>';
        S.sections = rows('ar_data_sections');
        bind();
        var keep = apex.item('P14_SECTION').getValue();
        if (keep && S.sections.some(function (x) { return x.id === keep; })) { load(keep); }
        else { renderSwitch(); renderBoard(); }
    }
    return { init: init };
})();
