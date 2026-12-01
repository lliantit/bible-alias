let C = [];
let L = [];
let RAW = [];

const AUTHOR = {
    label: 'created by ILLIA Mykhaliuk',
    link: 'https://www.instagram.com/qwerty_illia'
};

const EXCLUDED_DEF_CATS = new Set([
    'Грецькі слова НЗ',
    'Єврейські слова СЗ',
    'Біблійні образи та притчі'
]);

const TEAM_POOL = [
    'Сіль землі', 'Світло світу', 'Леви Юди', 'Рибалки людей',
    'Ковчег Ноя', 'Сурми Єрихону', 'Сини Грому', 'Добрі самаряни',
    'Стовп вогняний', 'Гірчичне зерно', 'Оливкова гілка', 'Мудрі будівничі',
    'Праща Давида', 'Вифлеємська зірка', 'Кедри Лівану', 'Жива вода',
    'Сівачі слова', 'Вірні вартові', 'Дім на скелі', 'Манна небесна',
    'Шлях істини', 'Голуби миру', 'Вогняна колісниця', 'Дерево життя'
];

function getDaySeed() {
    const d = new Date();
    return d.getFullYear() * 10000 + (d.getMonth() + 1) * 100 + d.getDate();
}

function seededShuf(arr, seed) {
    const a = [...arr];
    let s = (seed >>> 0) || 1;
    for (let i = a.length - 1; i > 0; i--) {
        s = (Math.imul(1664525, s) + 1013904223) >>> 0;
        const j = s % (i + 1);
        [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
}

const ld = (k, d) => { try { const v = localStorage.getItem(k); return v ? JSON.parse(v) : d; } catch { return d; } };
const sv = (k, v) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch {} };
const esc = s => String(s).replace(/[&<>"']/g, m => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[m]));

const DEF = {
    v: 2,
    n: 2,
    names: [],
    dur: 60,
    target: 30,
    cats: [],
    lv: [1, 2],
    lim: 0,
    pen: false,
    taboo: false,
    sound: true
};

const savedSet = ld('ba_set', null);
const needDefCats = !(savedSet && savedSet.v === DEF.v);
let st = !needDefCats ? { ...DEF, ...savedSet } : { ...DEF };
let custom = ld('ba_custom', []);
let g = ld('ba_game', null);
let trainQ = [];
let R = null;
let scr = 'menu';
let setTab = 'game';
let tm = null;
let openCats = new Set();
let deferredInstall = null;
let rollOffset = 0;
let dailyTeams = seededShuf(TEAM_POOL, getDaySeed());

if (g && !(Array.isArray(g.teams) && g.teams.length >= 2)) {
    g = null;
    sv('ba_game', null);
}

const sfx = (() => {
    let ctx = null;
    let master = null;

    const getCtx = () => {
        if (st.sound === false) return null;
        const AC = window.AudioContext || window.webkitAudioContext;
        if (!AC) return null;
        if (!ctx) {
            ctx = new AC();
            const filter = ctx.createBiquadFilter();
            filter.type = 'lowpass';
            filter.frequency.value = 2800;
            filter.Q.value = 0.6;

            const gain = ctx.createGain();
            gain.gain.value = 0.85;

            filter.connect(gain);
            gain.connect(ctx.destination);
            master = filter;
        }
        if (ctx.state === 'suspended') ctx.resume().catch(() => {});
        return ctx;
    };

    const pluck = (freq, delay = 0, dur = 0.28, vol = 0.14) => {
        const c = getCtx();
        if (!c) return;
        const t = c.currentTime + delay;

        const osc1 = c.createOscillator();
        const osc2 = c.createOscillator();
        const g1 = c.createGain();
        const g2 = c.createGain();

        osc1.type = 'sine';
        osc1.frequency.setValueAtTime(freq, t);

        osc2.type = 'triangle';
        osc2.frequency.setValueAtTime(freq * 2, t);

        g1.gain.setValueAtTime(0.0001, t);
        g1.gain.linearRampToValueAtTime(vol, t + 0.008);
        g1.gain.exponentialRampToValueAtTime(0.0001, t + dur);

        g2.gain.setValueAtTime(0.0001, t);
        g2.gain.linearRampToValueAtTime(vol * 0.22, t + 0.005);
        g2.gain.exponentialRampToValueAtTime(0.0001, t + dur * 0.45);

        osc1.connect(g1); g1.connect(master);
        osc2.connect(g2); g2.connect(master);

        osc1.start(t); osc1.stop(t + dur + 0.02);
        osc2.start(t); osc2.stop(t + dur * 0.5 + 0.02);
    };

    const chime = (freq, delay = 0, dur = 0.65, vol = 0.12) => {
        const c = getCtx();
        if (!c) return;
        const t = c.currentTime + delay;

        [1, 2, 3].forEach((mult, idx) => {
            const osc = c.createOscillator();
            const g = c.createGain();
            const amp = vol * (idx === 0 ? 1 : idx === 1 ? 0.28 : 0.09);
            const decay = dur * (idx === 0 ? 1 : idx === 1 ? 0.65 : 0.35);

            osc.type = 'sine';
            osc.frequency.setValueAtTime(freq * mult, t);

            g.gain.setValueAtTime(0.0001, t);
            g.gain.linearRampToValueAtTime(amp, t + 0.012);
            g.gain.exponentialRampToValueAtTime(0.0001, t + decay);

            osc.connect(g); g.connect(master);
            osc.start(t); osc.stop(t + decay + 0.02);
        });
    };

    const wood = (fStart, fEnd, delay = 0, dur = 0.09, vol = 0.11) => {
        const c = getCtx();
        if (!c) return;
        const t = c.currentTime + delay;

        const osc = c.createOscillator();
        const g = c.createGain();

        osc.type = 'sine';
        osc.frequency.setValueAtTime(fStart, t);
        osc.frequency.exponentialRampToValueAtTime(fEnd, t + dur * 0.6);

        g.gain.setValueAtTime(0.0001, t);
        g.gain.linearRampToValueAtTime(vol, t + 0.004);
        g.gain.exponentialRampToValueAtTime(0.0001, t + dur);

        osc.connect(g); g.connect(master);
        osc.start(t); osc.stop(t + dur + 0.02);
    };

    const vib = ms => {
        if (st.sound !== false && navigator.vibrate) {
            try { navigator.vibrate(ms); } catch {}
        }
    };

    return {
        ok: () => {
            pluck(523.25, 0, 0.22, 0.13);
            pluck(659.25, 0.055, 0.26, 0.14);
            pluck(783.99, 0.11, 0.34, 0.13);
            vib(18);
        },
        skip: () => {
            wood(349.23, 311.13, 0, 0.11, 0.11);
            wood(277.18, 246.94, 0.055, 0.15, 0.10);
            vib([12, 25, 12]);
        },
        tick: (sec = 5) => {
            if (sec <= 3) wood(1080, 740, 0, 0.06, 0.10);
            else wood(840, 560, 0, 0.055, 0.08);
        },
        start: () => {
            pluck(392.00, 0, 0.20, 0.11);
            pluck(523.25, 0.075, 0.32, 0.14);
        },
        end: () => {
            chime(783.99, 0, 0.45, 0.11);
            chime(659.25, 0.12, 0.48, 0.11);
            chime(523.25, 0.24, 0.85, 0.14);
            vib([90, 50, 140]);
        },
        win: () => {
            chime(523.25, 0, 0.45, 0.11);
            chime(659.25, 0.09, 0.50, 0.11);
            chime(783.99, 0.18, 0.60, 0.12);
            chime(1046.50, 0.28, 1.05, 0.15);
            vib([60, 40, 60, 40, 160]);
        }
    };
})();

const CapApp = window.Capacitor && window.Capacitor.Plugins && window.Capacitor.Plugins.App;
const CapStatusBar = window.Capacitor && window.Capacitor.Plugins && window.Capacitor.Plugins.StatusBar;

if (CapStatusBar) {
    CapStatusBar.setOverlaysWebView({ overlay: false }).catch(() => {});
    CapStatusBar.setBackgroundColor({ color: '#12213f' }).catch(() => {});
    CapStatusBar.setStyle({ style: 'DARK' }).catch(() => {});
}

const hasGame = () => !!(g && !g.finished && Array.isArray(g.teams) && g.teams.length >= 2);
const all = () => [...RAW, ...custom];
const pool = () => all().filter(c => st.cats.includes(c.c) && st.lv.includes(c.l));
const dailyName = i => dailyTeams[i % dailyTeams.length] || ('Команда ' + (i + 1));
const tname = i => (st.names[i] || '').trim() || dailyName(i);
const shuf = a => {
    a = [...a];
    for (let i = a.length - 1; i > 0; i--) {
        const j = Math.random() * (i + 1) | 0;
        [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
};
const $ = id => document.getElementById(id);

const header = (title, badge = '', back = true) => `
<div class="scr-head">
    <div class="head-left">${back ? `<button class="head-back" aria-label="Назад" onclick="go('menu')">‹</button>` : ''}</div>
    <h2>${title}</h2>
    <div class="head-right">${badge ? `<span class="head-pill">${badge}</span>` : ''}</div>
</div>`;

function rerollTeams() {
    rollOffset++;
    dailyTeams = seededShuf(TEAM_POOL, getDaySeed() + rollOffset * 7919);
    st.names = [];
    save();
    draw();
}

function go(s, fromPop = false) {
    if (s !== 'play') clearInterval(tm);
    if (!CapApp && !fromPop && scr === 'menu' && s !== 'menu') {
        history.pushState({ scr: s }, '');
    }
    scr = s;
    draw();
    window.scrollTo(0, 0);
}

function save() {
    sv('ba_set', st);
    sv('ba_game', g);
}

function draw() {
    const a = $('app');
    a.classList.toggle('is-play', scr === 'play');
    a.innerHTML = V[scr]();
    if (scr === 'play') tick();
}

function tog(arr, v) {
    const i = arr.indexOf(v);
    i >= 0 ? arr.splice(i, 1) : arr.push(v);
}

function togAllCats() {
    st.cats = st.cats.length === C.length ? [] : C.map((_, i) => i);
    save();
    draw();
}

function calcPts(items) {
    let ok = 0, sk = 0;
    for (const it of items) {
        if (it.s === 'ok') ok++;
        else if (it.s === 'sk') sk++;
    }
    return { ok, sk, pts: ok - (st.pen ? sk : 0) };
}

function winners() {
    const m = Math.max(...g.scores);
    return g.scores.map((s, i) => s === m ? i : -1).filter(i => i >= 0);
}

function syncRoundState() {
    const { pts } = calcPts(R.items);
    g.scores[R.teamIdx] = R.baseScore + pts;
    const fin = g.rounds % g.teams.length === 0 && winners().length === 1 && Math.max(...g.scores) >= st.target;
    R.fin = fin;
    R.teams = [...g.teams];
    R.scores = [...g.scores];
    g.finished = fin;
    save();
}

const V = {
    menu: () => `
<div class="menu-main">
    <h1>Bible Alias</h1>
    <div class="stack">
        ${hasGame() ? `<button class="pri big" onclick="go('ready')">Продовжити гру</button>` : ''}
        <button class="${hasGame() ? '' : 'pri '}big" onclick="newGame()">Нова гра</button>
        <button onclick="startTrain()">Тренування без таймера</button>
        <button onclick="go('rules')">Правила</button>
        <button onclick="go('catalog')">Каталог слів (${all().length})</button>
        <button onclick="setTab='game';go('settings')">Налаштування</button>
        ${deferredInstall ? `<button class="install-btn" onclick="installApp()">Встановити додаток</button>` : ''}
    </div>
</div>
<footer class="credit">
    <a href="${AUTHOR.link}" target="_blank" rel="noopener">${AUTHOR.label}</a>
</footer>`,

    rules: () => `
${header('Правила')}
<div class="scr-body">
    <div class="panel">
        <p>Команди грають по черзі. Один гравець пояснює слова з картки, решта команди вгадує.</p>
        <p>Не можна називати саме слово, його частини та однокореневі слова, а також показувати його буквами чи жестами-написанням.</p>
        <p>Якщо увімкнено режим <b>табу-слів</b>, під основним словом указано заборонені підказки — їх також не можна вживати під час пояснення.</p>
        <p><b>Вгадано</b> (свайп праворуч) — +1 очко. <b>Пропустити</b> (свайп ліворуч) — −1 очко, якщо штраф увімкнено.</p>
        <p>На екрані результатів можна натиснути на будь-яке слово, щоб виправити помилкове натискання (Вгадано / Пропуск / Скасовано).</p>
        <p>Гра триває, доки одна з команд не набере потрібну кількість очок наприкінці повного кола раундів. Якщо в лідерів нічия — граємо далі.</p>
    </div>
</div>
<div class="scr-foot sticky">
    <button style="width:100%" onclick="go('menu')">Назад</button>
</div>`,

    settings: () => `
${header('Налаштування', `${pool().length} слів`)}
<div class="scr-body">
    <div class="seg-tabs">
        <button class="seg-tab ${setTab === 'game' ? 'on' : ''}" onclick="setTab='game';draw()">Гра</button>
        <button class="seg-tab ${setTab === 'dict' ? 'on' : ''}" onclick="setTab='dict';draw()">Словник (${st.cats.length}/${C.length})</button>
    </div>

    ${setTab === 'game' ? `
    <div class="panel">
        <label style="margin-top:0">Кількість команд</label>
        <div class="chips eq-5">${[2, 3, 4, 5, 6].map(n => `<button class="chip ${st.n == n ? 'on' : ''}" onclick="st.n=${n};save();draw()">${n}</button>`).join('')}</div>

        <div class="lbl-row">
            <label>Назви команд</label>
            <button class="mini-link" onclick="rerollTeams()">🎲 Інші назви</button>
        </div>
        <div class="grid-2">
            ${Array.from({ length: st.n }, (_, i) => `<input class="team-input" aria-label="Команда ${i + 1}" value="${esc(st.names[i] || '')}" placeholder="${esc(dailyName(i))}" oninput="st.names[${i}]=this.value;save()">`).join('')}
        </div>

        <label>Тривалість раунду</label>
        <div class="chips eq-4">${[30, 60, 90, 120].map(n => `<button class="chip ${st.dur == n ? 'on' : ''}" onclick="st.dur=${n};save();draw()">${n} с</button>`).join('')}</div>

        <div class="grid-2">
            <div>
                <label>Очки перемоги</label>
                <input type="number" min="5" max="200" value="${st.target}" oninput="st.target=Math.max(1,+this.value||30);save()">
            </div>
            <div>
                <label>Ліміт карток (0 — ∞)</label>
                <input type="number" min="0" max="100" value="${st.lim}" oninput="st.lim=Math.max(0,+this.value||0);save()">
            </div>
        </div>

        <label>Заборонені слова (табу)</label>
        <div class="grid-2">
            <button class="chip ${st.taboo !== false ? 'on' : ''}" onclick="st.taboo=true;save();draw()">З табу</button>
            <button class="chip ${st.taboo === false ? 'on' : ''}" onclick="st.taboo=false;save();draw()">Без табу</button>
        </div>

        <label>Штраф за пропуск</label>
        <div class="grid-2">
            <button class="chip ${st.pen ? 'on' : ''}" onclick="st.pen=true;save();draw()">−1 очко</button>
            <button class="chip ${!st.pen ? 'on' : ''}" onclick="st.pen=false;save();draw()">Без штрафу</button>
        </div>

        <label>Звук і вібрація</label>
        <div class="grid-2">
            <button class="chip ${st.sound !== false ? 'on' : ''}" onclick="st.sound=true;save();sfx.ok();draw()">Увімкнено</button>
            <button class="chip ${st.sound === false ? 'on' : ''}" onclick="st.sound=false;save();draw()">Вимкнено</button>
        </div>
    </div>` : `
    <div class="panel">
        <label style="margin-top:0">Рівень складності</label>
        <div class="grid-2">${L.map((n, i) => `<button class="chip ${st.lv.includes(i + 1) ? 'on' : ''}" onclick="tog(st.lv,${i + 1});save();draw()">${n}</button>`).join('')}</div>
        <div class="lbl-row">
            <label>Категорії (${st.cats.length}/${C.length})</label>
            <button class="mini-link" onclick="togAllCats()">${st.cats.length === C.length ? 'Зняти всі' : 'Обрати всі'}</button>
        </div>
        <div class="chips">${C.map((n, i) => `<button class="chip ${st.cats.includes(i) ? 'on' : ''}" onclick="tog(st.cats,${i});save();draw()">${n}</button>`).join('')}</div>
    </div>`}
</div>
<div class="scr-foot sticky">
    <div class="row">
        <button onclick="save();go('menu')">Зберегти</button>
        <button class="pri" onclick="newGame()">Почати гру</button>
    </div>
</div>`,

    catalog: () => `
${header('Каталог слів', `${all().length}`)}
<div class="scr-body">
    <div class="panel">
        <b>Додати власну картку</b>
        <label>Слово</label><input id="cw">
        <div class="grid-2">
            <div>
                <label>Категорія</label>
                <select id="cc">${C.map((n, i) => `<option value="${i}">${n}</option>`).join('')}</select>
            </div>
            <div>
                <label>Рівень</label>
                <select id="cl">${L.map((n, i) => `<option value="${i + 1}">${n}</option>`).join('')}</select>
            </div>
        </div>
        <label>Заборонені слова (через кому, необов'язково)</label><input id="cf" placeholder="слово1, слово2, слово3">
        <label>Пояснення</label><input id="ce">
        <p class="badt" id="cmsg"></p>
        <button class="pri" style="width:100%" onclick="addCard()">Додати картку</button>
    </div>
    <p class="tag">Власних карток: ${custom.length}.</p>
    ${C.map((n, i) => {
        const l = all().filter(c => c.c == i);
        return l.length ? `<details class="panel" ${openCats.has(i) ? 'open' : ''} ontoggle="this.open?openCats.add(${i}):openCats.delete(${i})"><summary><span><b>${n}</b> <span class="tag">(${l.length})</span></span></summary>${l.map(c => `<p><b>${esc(c.w)}</b> <span class="tag">${L[c.l - 1]}</span>${c.f && c.f.length ? `<br><span class="tag">Табу: ${esc(c.f.join(', '))}</span>` : ''}<br><span class="ex">${esc(c.e)}</span>${c.id[0] === 'u' ? ` <button class="chip" onclick="delCard('${c.id}')">Видалити</button>` : ''}</p>`).join('')}</details>` : '';
    }).join('')}
</div>
<div class="scr-foot sticky">
    <button style="width:100%" onclick="go('menu')">Назад</button>
</div>`,

    ready: () => {
        const sc = g.teams.map((t, i) => `<tr class="${i === g.cur ? 'active-team' : ''}"><td>${esc(t)}</td><td>${g.scores[i]} / ${st.target}</td></tr>`).join('');
        return `
${header('Підготуйтеся', `Раунд ${g.rounds + 1}`)}
<div class="scr-body center">
    <div class="panel">
        <div class="ready-hero">
            <span class="ready-badge">Черга команди</span>
            <div class="ready-team">${esc(g.teams[g.cur])}</div>
            <p class="ready-hint">Пояснювач бере телефон, команда відвертається від екрана</p>
        </div>
        <table>${sc}</table>
    </div>
</div>
<div class="scr-foot">
    <div class="stack">
        <button class="pri big" onclick="startRound()">Старт</button>
        <button onclick="go('menu')">У головне меню</button>
    </div>
</div>`;
    },

    play: () => {
        const c = R.card, tr = R.train, paused = !!R.paused, fl = !!R.fl;
        R.fl = false;
        const pct = tr ? 100 : Math.max(0, Math.min(100, (R.left / (R.dur * 1000)) * 100));
        return `
<div class="play-wrap">
    <div class="play-top ${R.left <= 10000 && !tr ? 'warn' : ''}" id="box">
        <div class="hud">
            <span class="team">${tr ? 'Тренування' : esc(g.teams[g.cur])}</span>
            <span class="tag">${paused ? 'Пауза' : `${C[c.c]} · ${L[c.l - 1]}`}</span>
        </div>
        ${tr ? '' : `<div class="hud"><span class="timer" id="tm">${Math.ceil(R.left / 1000)}</span><span>✔ <b class="good" id="no">${R.ok.length}</b> &nbsp; ⏭ <b class="badt">${R.sk.length}</b></span></div><div class="bar"><i id="pb" style="width:${pct}%"></i></div>`}
    </div>

    <div class="card-zone">
        <div class="card ${fl ? 'flash' : ''} ${paused ? 'paused' : ''}" id="cd">
            ${paused
                ? `<div class="w">Пауза</div><div class="card-hint">Натисніть «Продовжити», щоб повернутися до картки</div>`
                : `<div class="w">${esc(c.w)}</div>
                   ${(st.taboo !== false && c.f && c.f.length) ? `<ul>${c.f.map(t => `<li>${esc(t)}</li>`).join('')}</ul>` : ''}
                   ${tr ? `<div class="card-hint">${esc(c.e)}</div>` : ''}`}
        </div>
    </div>

    <div class="play-actions">
        <div class="main-row">
            <button class="big sk" ${paused ? 'disabled' : ''} onclick="ans(false)">${tr ? 'Далі' : 'Пропуск'}</button>
            <button class="big go" ${paused ? 'disabled' : ''} onclick="ans(true)">Вгадано</button>
        </div>
        <div class="sub-row ${tr ? 'single' : ''}">
            ${tr ? '' : `<button onclick="pause()">${paused ? 'Продовжити' : 'Пауза'}</button>`}
            <button onclick="endRound()">${tr ? 'Вийти' : 'Завершити'}</button>
        </div>
    </div>
</div>`;
    },

    result: () => {
        const r = R;
        const { ok, sk, pts } = calcPts(r.items);
        const badge = s => s === 'ok' ? '<span class="res-badge ok">✔ +1</span>' : s === 'sk' ? `<span class="res-badge sk">⏭ ${st.pen ? '−1' : '0'}</span>` : '<span class="res-badge ign">✕ 0</span>';
        const cls = s => s === 'ok' ? 'good' : s === 'sk' ? 'badt' : 'muted';
        return `
${header('Результати', `${pts > 0 ? '+' : ''}${pts}`, false)}
<div class="scr-body">
    <div class="panel">
        <p class="serif" style="font-size:24px;margin:0">${esc(r.teamName)}: <b style="color:var(--gold)">${pts > 0 ? '+' : ''}${pts}</b></p>
        <p style="margin:6px 0 4px">Вгадано: ${ok} · Пропущено: ${sk}${st.pen ? ' (штраф −1)' : ''}</p>
        ${r.items.length ? `<p class="tag" style="margin:0">Натисніть на слово, щоб змінити статус</p><div class="res-list">${r.items.map((it, i) => `<button class="res-item" onclick="toggleRes(${i})"><div><b class="${cls(it.s)}">${esc(it.c.w)}</b><div class="ex">${esc(it.c.e)}</div></div>${badge(it.s)}</button>`).join('')}</div>` : '<p class="tag">У цьому раунді не було зіграних карток.</p>'}
    </div>
    <div class="panel">
        <b>Рахунок</b>
        <table>${r.teams.map((t, i) => `<tr><td>${esc(t)}</td><td>${r.scores[i]} / ${st.target}</td></tr>`).join('')}</table>
    </div>
</div>
<div class="scr-foot sticky">
    <button class="pri big" style="width:100%" onclick="${r.fin ? 'finish()' : 'nextRound()'}">${r.fin ? 'Підсумки гри' : 'Наступний раунд'}</button>
</div>`;
    },

    final: () => {
        const o = R.teams.map((t, i) => ({ t, s: R.scores[i] })).sort((a, b) => b.s - a.s);
        return `
${header('Фінал', '', false)}
<div class="scr-body center">
    <div class="panel">
        <div class="win">🏆 ${esc(o[0].t)}</div>
        <table>${o.map((x, i) => `<tr><td>${i + 1}. ${esc(x.t)}</td><td>${x.s}</td></tr>`).join('')}</table>
    </div>
</div>
<div class="scr-foot">
    <div class="stack">
        <button class="pri big" onclick="newGame()">Зіграти ще раз</button>
        <button onclick="R=null;go('menu')">У головне меню</button>
    </div>
</div>`;
    }
};

function newGame() {
    if (!pool().length) {
        alert('Немає карток за вибраними категоріями й рівнями. Змініть налаштування.');
        setTab = 'dict';
        go('settings');
        return;
    }
    R = null;
    g = {
        teams: Array.from({ length: st.n }, (_, i) => tname(i)),
        scores: Array(st.n).fill(0),
        cur: 0,
        rounds: 0,
        q: [],
        finished: false
    };
    save();
    go('ready');
}

function draw1(isTrain, avoidId) {
    const p = pool();
    if (!p.length) return null;
    const byId = new Map(p.map(c => [c.id, c]));
    let q = (isTrain ? trainQ : g.q).filter(id => byId.has(id));
    if (!q.length) {
        q = shuf([...byId.keys()]);
        if (avoidId && q.length > 1 && q[q.length - 1] === avoidId) {
            [q[0], q[q.length - 1]] = [q[q.length - 1], q[0]];
        }
    }
    const id = q.pop();
    if (isTrain) trainQ = q;
    else g.q = q;
    return byId.get(id) || null;
}

function startTrain() {
    if (!pool().length) {
        alert('Немає карток за вибраними категоріями й рівнями.');
        setTab = 'dict';
        go('settings');
        return;
    }
    const card = draw1(true);
    if (!card) { setTab = 'dict'; go('settings'); return; }
    R = { train: 1, ok: [], sk: [], card, left: 0, dur: st.dur, paused: false, fl: false };
    go('play');
}

function startRound() {
    if (!pool().length) {
        alert('Немає карток за вибраними категоріями й рівнями. Змініть налаштування.');
        setTab = 'dict';
        go('settings');
        return;
    }
    const card = draw1(false);
    if (!card) { setTab = 'dict'; go('settings'); return; }
    R = { ok: [], sk: [], card, dur: st.dur, left: st.dur * 1000, end: Date.now() + st.dur * 1000, paused: false, fl: false, lastSec: st.dur };
    clearInterval(tm);
    sfx.start();
    go('play');
}

function tick() {
    if (!R || R.train) return;
    clearInterval(tm);
    tm = setInterval(() => {
        if (!R || R.paused || scr !== 'play') return;
        R.left = R.end - Date.now();
        if (R.left <= 0) {
            R.left = 0;
            sfx.end();
            endRound();
            return;
        }
        const sec = Math.ceil(R.left / 1000);
        if (sec !== R.lastSec) {
            R.lastSec = sec;
            if (sec <= 5 && sec > 0) sfx.tick(sec);
        }
        const t = $('tm'), p = $('pb'), b = $('box');
        if (t) t.textContent = sec;
        if (p) p.style.width = Math.max(0, Math.min(100, (R.left / (R.dur * 1000)) * 100)) + '%';
        if (b) b.classList.toggle('warn', R.left <= 10000);
    }, 150);
}

function ans(good) {
    if (!R || R.paused || R.done) return;
    const prevId = R.card ? R.card.id : null;
    if (good) sfx.ok();
    else sfx.skip();

    if (R.train) {
        const next = draw1(true, prevId);
        if (!next) { endRound(); return; }
        R.card = next;
        R.fl = good;
        draw();
        return;
    }

    (good ? R.ok : R.sk).push(R.card);
    R.card = null;
    R.fl = good;
    R.left = Math.max(0, R.end - Date.now());
    if (st.lim && R.ok.length + R.sk.length >= st.lim) {
        sfx.end();
        endRound();
        return;
    }
    const next = draw1(false, prevId);
    if (!next) { endRound(); return; }
    R.card = next;
    draw();
}

function pause() {
    if (!R || R.train || R.done) return;
    R.fl = false;
    if (R.paused) {
        R.end = Date.now() + R.left;
        R.paused = false;
    } else {
        R.left = Math.max(0, R.end - Date.now());
        R.paused = true;
    }
    draw();
}

function endRound() {
    clearInterval(tm);
    if (!R || R.done) return;
    R.done = 1;
    if (R.train) {
        R = null;
        go('menu');
        return;
    }
    if (R.card) {
        g.q.unshift(R.card.id);
        R.card = null;
    }
    const idx = g.cur;
    R.teamIdx = idx;
    R.teamName = g.teams[idx];
    R.baseScore = g.scores[idx];
    R.items = [
        ...R.ok.map(c => ({ c, s: 'ok' })),
        ...R.sk.map(c => ({ c, s: 'sk' }))
    ];
    g.rounds++;
    g.cur = (idx + 1) % g.teams.length;
    syncRoundState();
    go('result');
}

function toggleRes(i) {
    if (!R || !R.items || !R.items[i]) return;
    const order = ['ok', 'sk', 'ign'];
    const cur = order.indexOf(R.items[i].s);
    R.items[i].s = order[(cur + 1) % order.length];
    syncRoundState();
    draw();
}

function nextRound() {
    R = null;
    go('ready');
}

function finish() {
    g = null;
    save();
    sfx.win();
    go('final');
}

function addCard() {
    const w = $('cw').value.trim();
    const e = $('ce').value.trim();
    const f = $('cf').value.split(',').map(s => s.trim()).filter(Boolean);
    const err = $('cmsg');
    if (!w) { err.textContent = 'Вкажіть слово.'; return; }
    if (all().some(c => c.w.toLowerCase() === w.toLowerCase())) {
        err.textContent = 'Така картка вже існує.';
        return;
    }
    const cat = +$('cc').value;
    custom.push({ id: 'u' + Date.now(), w, c: cat, l: +$('cl').value, f, e: e || 'Власна картка.' });
    sv('ba_custom', custom);
    openCats.add(cat);
    draw();
}

function delCard(id) {
    custom = custom.filter(c => c.id != id);
    sv('ba_custom', custom);
    draw();
}

async function installApp() {
    if (!deferredInstall) return;
    deferredInstall.prompt();
    await deferredInstall.userChoice;
    deferredInstall = null;
    draw();
}

let sx = 0, sy = 0, tracking = false, dragged = false;

document.addEventListener('touchstart', e => {
    const c = $('cd');
    const x = e.touches[0].clientX;
    const nearEdge = x < 24 || x > window.innerWidth - 24;
    if (scr === 'play' && R && !R.paused && !nearEdge && c && c.contains(e.target)) {
        tracking = true;
        dragged = false;
        sx = x;
        sy = e.touches[0].clientY;
    } else {
        tracking = false;
    }
}, { passive: true });

document.addEventListener('touchmove', e => {
    if (!tracking || scr !== 'play' || !R || R.paused) return;
    const c = $('cd');
    if (!c) return;
    const dx = e.touches[0].clientX - sx;
    const dy = e.touches[0].clientY - sy;
    if (!dragged && Math.abs(dx) > 12 && Math.abs(dx) > Math.abs(dy)) {
        dragged = true;
        c.classList.add('dragging');
    }
    if (dragged) {
        c.style.transform = `translateX(${dx}px) rotate(${dx / 22}deg)`;
        c.classList.toggle('swipe-ok', dx > 28);
        c.classList.toggle('swipe-sk', dx < -28);
    }
}, { passive: true });

function resetCardDrag() {
    const c = $('cd');
    if (!c) return;
    c.classList.remove('dragging', 'swipe-ok', 'swipe-sk');
    c.style.transform = '';
}

document.addEventListener('touchcancel', () => {
    tracking = false;
    dragged = false;
    resetCardDrag();
}, { passive: true });

document.addEventListener('touchend', e => {
    if (!tracking) return;
    tracking = false;
    const wasDragged = dragged;
    dragged = false;
    if (scr !== 'play' || !R || R.paused) { resetCardDrag(); return; }
    const dx = e.changedTouches[0].clientX - sx;
    const dy = e.changedTouches[0].clientY - sy;
    if (Math.abs(dx) > 65 && Math.abs(dx) > Math.abs(dy)) {
        ans(dx > 0);
    } else if (wasDragged) {
        resetCardDrag();
    }
}, { passive: true });

function autoPause() {
    if (scr === 'play' && R && !R.train && !R.paused && !R.done) {
        pause();
    }
}

function handleBack(isNative) {
    if (scr === 'play' && R) {
        if (R.train) {
            endRound();
            return;
        }
        if (!R.paused) {
            pause();
            if (!isNative) history.pushState({ scr: 'play' }, '');
            return;
        }
        R = null;
        go('menu', true);
        return;
    }

    if (scr === 'rules' || scr === 'settings' || scr === 'catalog' || scr === 'ready' || scr === 'final') {
        if (scr === 'final') R = null;
        go('menu', true);
        return;
    }

    if (scr === 'result') {
        if (R && R.fin) finish();
        else { R = null; go('menu', true); }
        return;
    }

    if (scr === 'menu' && isNative && CapApp) {
        CapApp.exitApp();
    }
}

document.addEventListener('visibilitychange', () => {
    if (document.hidden) autoPause();
});

if (CapApp) {
    CapApp.addListener('appStateChange', ({ isActive }) => {
        if (!isActive) autoPause();
    });
    CapApp.addListener('backButton', () => {
        handleBack(true);
    });
} else {
    window.addEventListener('popstate', () => {
        if (scr !== 'menu') handleBack(false);
    });
}

window.addEventListener('beforeinstallprompt', e => {
    e.preventDefault();
    deferredInstall = e;
    if (scr === 'menu') draw();
});

window.addEventListener('appinstalled', () => {
    deferredInstall = null;
    if (scr === 'menu') draw();
});

async function init() {
    if ('serviceWorker' in navigator && location.protocol !== 'file:') {
        navigator.serviceWorker.register('./sw.js').catch(() => {});
    }

    let data = null;
    try {
        const res = await fetch('./words.json');
        if (!res.ok) throw new Error('HTTP ' + res.status);
        data = await res.json();
        sv('ba_dict_cache', data);
    } catch {
        data = ld('ba_dict_cache', null);
    }

    if (!data || !Array.isArray(data.cards)) {
        $('app').innerHTML = `
            <h1>Bible Alias</h1>
            <div class="panel">
                <p class="badt"><b>Не вдалося завантажити words.json</b></p>
                <p>Запустіть проєкт через локальний сервер (<code>python -m http.server</code>) або GitHub Pages.</p>
            </div>`;
        return;
    }

    C = data.categories;
    L = data.levels;
    RAW = data.cards;

    const knownCount = ld('ba_cat_count', 0);
    if (needDefCats) {
        st.cats = C.map((name, i) => EXCLUDED_DEF_CATS.has(name) ? -1 : i).filter(i => i >= 0);
    } else if (C.length > knownCount) {
        for (let i = knownCount; i < C.length; i++) {
            if (!EXCLUDED_DEF_CATS.has(C[i]) && !st.cats.includes(i)) st.cats.push(i);
        }
    }
    sv('ba_cat_count', C.length);
    save();
    draw();
}

init();
