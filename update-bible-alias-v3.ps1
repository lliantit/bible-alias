ps1_content = r'''$ErrorActionPreference = "Stop"

# 1. styles.css
$styles = @'
:root {
    --navy: #12213f;
    --navy2: #1c3057;
    --cream: #f6f0e0;
    --gold: #d4a84b;
    --ink: #1a1a24;
    --ok: #3f8f5f;
    --bad: #b4533f;
    color-scheme: dark;
    box-sizing: border-box;
}

*, *::before, *::after {
    box-sizing: inherit;
}

html, body {
    min-height: 100%;
    margin: 0;
    padding: 0;
    background: var(--navy);
    overflow-x: hidden;
    -webkit-tap-highlight-color: transparent;
    user-select: none;
    -webkit-user-select: none;
    touch-action: manipulation;
}

body {
    background: var(--navy);
    color: var(--cream);
    font: 16px/1.4 system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
}

h1, h2, .serif {
    font-family: Alegreya, Georgia, serif;
}

#app {
    width: 100%;
    max-width: 540px;
    min-height: 100dvh;
    margin: 0 auto;
    padding: calc(12px + env(safe-area-inset-top, 0px)) 16px calc(16px + env(safe-area-inset-bottom, 0px));
    display: flex;
    flex-direction: column;
}

#app.is-play {
    height: 100dvh;
    overflow: hidden;
}

/* Уніфікована мобільна компоновка екранів */
.scr-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    margin-bottom: 12px;
    flex-shrink: 0;
}

.scr-head h2 {
    margin: 0;
}

.scr-body {
    flex: 1;
    display: flex;
    flex-direction: column;
}

.scr-body.center {
    justify-content: center;
    padding: 8px 0 16px;
}

.scr-foot {
    margin-top: auto;
    padding-top: 12px;
    flex-shrink: 0;
}

.scr-foot.sticky {
    position: sticky;
    bottom: 0;
    background: linear-gradient(180deg, rgba(18, 33, 63, 0) 0%, rgba(18, 33, 63, 0.94) 18%, #12213f 100%);
    padding: 18px 0 calc(4px + env(safe-area-inset-bottom, 0px));
    z-index: 5;
}

.menu-main {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.loading {
    margin: auto;
    font-size: 24px;
    color: var(--gold);
    text-align: center;
}

h1 {
    font-size: clamp(48px, 14vw, 68px);
    margin: 0 0 28px;
    color: var(--gold);
    text-align: center;
    line-height: 1.05;
    letter-spacing: .01em;
}

h2 {
    font-size: clamp(26px, 7.5vw, 34px);
    margin: .1em 0 .4em;
    color: var(--gold);
    line-height: 1.15;
}

button, .btn {
    font: inherit;
    font-weight: 700;
    border: 2px solid var(--gold);
    background: transparent;
    color: var(--cream);
    padding: 12px 18px;
    border-radius: 14px;
    cursor: pointer;
    min-height: 52px;
    transition: transform .12s, background .2s;
    touch-action: manipulation;
}

button:hover {
    background: var(--navy2);
}

button:active {
    transform: scale(.97);
}

button:disabled {
    opacity: .42;
    cursor: not-allowed;
    pointer-events: none;
}

button:focus-visible, input:focus-visible, select:focus-visible {
    outline: 3px solid #fff;
    outline-offset: 2px;
}

.pri {
    background: var(--gold);
    color: var(--ink);
}

.pri:hover {
    background: #e3bb63;
}

.stack {
    display: flex;
    flex-direction: column;
    gap: 10px;
}

.row {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.row > * {
    flex: 1;
}

.grid-2 {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 10px;
}

.panel {
    background: var(--navy2);
    border-radius: 16px;
    padding: 16px;
    margin-bottom: 14px;
    overflow: visible;
    border: 1px solid #2a4373;
}

.ready-hero {
    text-align: center;
    padding: 18px 14px;
    background: #12213f88;
    border-radius: 14px;
    margin-bottom: 14px;
    border: 1px solid #d4a84b44;
}

.ready-badge {
    display: inline-block;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: .08em;
    color: var(--gold);
    background: #d4a84b1f;
    padding: 4px 10px;
    border-radius: 20px;
    margin-bottom: 8px;
}

.ready-team {
    font-family: Alegreya, Georgia, serif;
    font-size: clamp(30px, 8.5vw, 40px);
    font-weight: 800;
    color: var(--cream);
    line-height: 1.1;
    overflow-wrap: anywhere;
}

.ready-hint {
    margin: 10px auto 0;
    font-size: 14px;
    opacity: .8;
    max-width: 300px;
}

label {
    display: block;
    font-weight: 700;
    margin: 12px 0 6px;
    font-size: 15px;
}

.lbl-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 8px;
    margin: 14px 0 8px;
}

.lbl-row label {
    margin: 0;
}

.mini-link {
    min-height: 32px;
    padding: 4px 10px;
    font-size: 12px;
    border-radius: 10px;
    border-width: 1px;
    color: var(--gold);
}

input, select, textarea {
    width: 100%;
    font: inherit;
    padding: 12px;
    border-radius: 10px;
    border: 2px solid #3b4f7a;
    background: var(--navy);
    color: var(--cream);
    user-select: text;
    -webkit-user-select: text;
}

.chips {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    padding-bottom: 2px;
}

.chips.eq {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(64px, 1fr));
}

.chip {
    min-height: 42px;
    padding: 6px 14px;
    font-weight: 500;
    border-radius: 22px;
    border-width: 1px;
    white-space: normal;
}

.chip.on {
    background: var(--gold);
    color: var(--ink);
    border-color: var(--gold);
    font-weight: 700;
}

/* Екран гри */
.play-wrap {
    display: flex;
    flex-direction: column;
    flex: 1;
    min-height: 0;
    justify-content: space-between;
}

.play-top {
    display: flex;
    flex-direction: column;
    gap: 4px;
    flex-shrink: 0;
}

.card-zone {
    flex: 1;
    min-height: 0;
    display: flex;
    flex-direction: column;
    margin: 12px 0 16px;
}

.card {
    background: var(--cream);
    color: var(--ink);
    border-radius: 24px;
    padding: 24px 16px;
    text-align: center;
    box-shadow: 0 8px 0 #b8923a, 0 16px 30px #0007;
    animation: pop .22s;
    touch-action: pan-y;
    will-change: transform;
    flex: 1;
    min-height: 0;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    position: relative;
    border: 4px solid transparent;
    transition: transform .18s ease-out, border-color .15s, background .15s;
}

.card.dragging {
    transition: none;
    animation: none;
}

.card.swipe-ok {
    border-color: var(--ok);
    background: #eaf7ef;
}

.card.swipe-sk {
    border-color: var(--bad);
    background: #fbece8;
}

.card.paused {
    opacity: .9;
}

.card .w {
    font-family: Alegreya, Georgia, serif;
    font-weight: 800;
    font-size: clamp(32px, 10vw, 52px);
    line-height: 1.15;
    overflow-wrap: anywhere;
    color: var(--ink);
}

.card.paused .w {
    opacity: .45;
}

.card ul {
    list-style: none;
    padding: 0;
    margin: 20px 0 0;
    display: flex;
    flex-direction: column;
    gap: 8px;
    width: 100%;
    max-width: 320px;
}

.card li {
    background: #e9dfc4;
    border-radius: 10px;
    padding: 8px 12px;
    font-weight: 700;
    font-size: 16px;
    color: #7a2f22;
    text-decoration: line-through;
    text-decoration-color: #7a2f2288;
}

.card .card-hint {
    margin-top: 16px;
    font-size: 15px;
    color: #6d5b43;
    font-style: italic;
    max-width: 320px;
    line-height: 1.35;
}

.hud {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    padding: 0 2px;
}

.team {
    font-weight: 700;
    color: var(--gold);
    font-size: 17px;
}

.timer {
    font-family: Alegreya, Georgia, serif;
    font-size: 54px;
    font-weight: 800;
    line-height: 1;
}

.warn .timer {
    color: #ff8a70;
    animation: pulse .6s infinite alternate;
}

.bar {
    height: 6px;
    background: #0004;
    border-radius: 3px;
    overflow: hidden;
    margin: 4px 0;
}

.bar i {
    display: block;
    height: 100%;
    background: var(--gold);
    transition: width .2s linear;
}

.warn .bar i {
    background: #ff8a70;
}

.big {
    min-height: 60px;
    font-size: 19px;
}

.go {
    background: var(--ok);
    border-color: var(--ok);
}

.sk {
    border-color: var(--bad);
}

.flash {
    animation: flash .35s;
}

table {
    width: 100%;
    border-collapse: collapse;
}

td, th {
    padding: 11px 6px;
    text-align: left;
    border-bottom: 1px solid #3b4f7a;
}

tr:last-child td {
    border-bottom: none;
}

td:last-child, th:last-child {
    text-align: right;
    font-weight: 700;
    color: var(--gold);
}

tr.active-team td:first-child {
    color: var(--gold);
    font-weight: 700;
}

.tag {
    font-size: 13px;
    opacity: .75;
}

.ex {
    font-size: 15px;
    opacity: .9;
    margin-top: 6px;
}

.good {
    color: #7fd6a0;
}

.badt {
    color: #ff9f8a;
}

.muted {
    color: #9fb0cc;
    text-decoration: line-through;
}

.win {
    font-family: Alegreya, Georgia, serif;
    font-size: clamp(32px, 9vw, 44px);
    color: var(--gold);
    text-align: center;
    animation: pop .5s;
    margin: 4px 0 16px;
}

/* Редагування результатів раунду */
.res-list {
    display: flex;
    flex-direction: column;
    gap: 8px;
    margin-top: 12px;
}

.res-item {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 10px;
    width: 100%;
    text-align: left;
    min-height: auto;
    padding: 10px 12px;
    border-width: 1px;
    border-color: #3b4f7a;
    background: #12213f88;
    font-weight: 400;
}

.res-item:hover {
    background: #12213fcc;
}

.res-badge {
    font-size: 13px;
    font-weight: 700;
    padding: 4px 8px;
    border-radius: 8px;
    white-space: nowrap;
    flex-shrink: 0;
}

.res-badge.ok {
    background: #3f8f5f33;
    color: #7fd6a0;
}

.res-badge.sk {
    background: #b4533f33;
    color: #ff9f8a;
}

.res-badge.ign {
    background: #ffffff14;
    color: #9fb0cc;
}

.play-actions {
    display: flex;
    flex-direction: column;
    gap: 10px;
    flex-shrink: 0;
}

.play-actions .main-row {
    display: grid;
    grid-template-columns: 1fr 1.35fr;
    gap: 10px;
}

.play-actions .sub-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 10px;
}

.play-actions .sub-row.single {
    grid-template-columns: 1fr;
}

.play-actions .sub-row button {
    min-height: 44px;
    padding: 8px 12px;
    font-size: 14px;
    opacity: .88;
}

.install-btn {
    border-style: dashed;
    opacity: .92;
}

.credit {
    margin-top: auto;
    padding-top: 16px;
    text-align: center;
    font-size: 13px;
    opacity: .72;
}

.credit a {
    color: var(--gold);
    text-decoration: none;
    font-weight: 700;
}

details.panel summary {
    cursor: pointer;
    list-style: none;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

details.panel summary::-webkit-details-marker {
    display: none;
}

details.panel summary::after {
    content: '▾';
    color: var(--gold);
    font-size: 18px;
    transition: transform .2s;
}

details.panel[open] summary::after {
    transform: rotate(180deg);
}

@keyframes pop {
    from { transform: scale(.95); opacity: .4; }
    to { transform: none; opacity: 1; }
}

@keyframes pulse {
    to { transform: scale(1.08); }
}

@keyframes flash {
    0% { box-shadow: 0 0 0 6px var(--ok); }
    100% { box-shadow: 0 8px 0 #b8923a; }
}

@media (prefers-reduced-motion: reduce) {
    * { animation: none !important; transition: none !important; }
}
'@

# 2. app.js
$app = @'
let C = [];
let L = [];
let RAW = [];

const AUTHOR = {
    label: 'created by ILLIA Mykhaliyk',
    link: 'https://www.instagram.com/qwerty_illia'
};

const ld = (k, d) => { try { const v = localStorage.getItem(k); return v ? JSON.parse(v) : d; } catch { return d; } };
const sv = (k, v) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch {} };
const esc = s => String(s).replace(/[&<>"']/g, m => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[m]));

const DEF = { n: 2, names: [], dur: 60, target: 30, cats: [], lv: [1, 2, 3, 4], lim: 0, pen: true, taboo: true, sound: true };
let st = { ...DEF, ...ld('ba_set', {}) };
let custom = ld('ba_custom', []);
let g = ld('ba_game', null);
let trainQ = [];
let R = null;
let scr = 'menu';
let tm = null;
let openCats = new Set();
let deferredInstall = null;

if (g && !(Array.isArray(g.teams) && g.teams.length >= 2)) {
    g = null;
    sv('ba_game', null);
}

// М'які акустичні звуки (Web Audio API)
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
const tname = i => (st.names[i] || '').trim() || 'Команда ' + (i + 1);
const shuf = a => {
    a = [...a];
    for (let i = a.length - 1; i > 0; i--) {
        const j = Math.random() * (i + 1) | 0;
        [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
};
const $ = id => document.getElementById(id);

function go(s, fromPop = false) {
    if (s !== 'play') clearInterval(tm);
    if (!CapApp && !fromPop && scr === 'menu' && s !== 'menu') {
        history.pushState({ scr: s }, '');
    }
    scr = s;
    draw();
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
        <button onclick="go('settings')">Налаштування</button>
        ${deferredInstall ? `<button class="install-btn" onclick="installApp()">Встановити додаток</button>` : ''}
    </div>
</div>
<footer class="credit">
    <a href="${AUTHOR.link}" target="_blank" rel="noopener">${AUTHOR.label}</a>
</footer>`,

    rules: () => `
<div class="scr-head"><h2>Правила</h2></div>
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
<div class="scr-head">
    <h2>Налаштування</h2>
    <span class="tag">Карток: ${pool().length}</span>
</div>
<div class="scr-body">
    <div class="panel">
        <label style="margin-top:0">Кількість команд</label>
        <div class="chips eq">${[2, 3, 4, 5, 6].map(n => `<button class="chip ${st.n == n ? 'on' : ''}" onclick="st.n=${n};save();draw()">${n}</button>`).join('')}</div>
        ${Array.from({ length: st.n }, (_, i) => `<label>Команда ${i + 1}</label><input value="${esc(st.names[i] || '')}" placeholder="Команда ${i + 1}" oninput="st.names[${i}]=this.value;save()">`).join('')}
        <label>Тривалість раунду</label>
        <div class="chips eq">${[30, 60, 90, 120].map(n => `<button class="chip ${st.dur == n ? 'on' : ''}" onclick="st.dur=${n};save();draw()">${n} с</button>`).join('')}</div>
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
    </div>

    <div class="panel">
        <label style="margin-top:0">Рівень складності</label>
        <div class="grid-2">${L.map((n, i) => `<button class="chip ${st.lv.includes(i + 1) ? 'on' : ''}" onclick="tog(st.lv,${i + 1});save();draw()">${n}</button>`).join('')}</div>
        <div class="lbl-row">
            <label>Категорії (${st.cats.length}/${C.length})</label>
            <button class="mini-link" onclick="togAllCats()">${st.cats.length === C.length ? 'Зняти всі' : 'Обрати всі'}</button>
        </div>
        <div class="chips">${C.map((n, i) => `<button class="chip ${st.cats.includes(i) ? 'on' : ''}" onclick="tog(st.cats,${i});save();draw()">${n}</button>`).join('')}</div>
    </div>
</div>
<div class="scr-foot sticky">
    <div class="row">
        <button onclick="go('menu')">Назад</button>
        <button class="pri" onclick="newGame()">Почати гру</button>
    </div>
</div>`,

    catalog: () => `
<div class="scr-head">
    <h2>Каталог слів</h2>
    <span class="tag">${all().length} слів</span>
</div>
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
<div class="scr-head">
    <h2>Підготуйтеся</h2>
    <span class="tag">Раунд ${g.rounds + 1}</span>
</div>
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
<div class="scr-head">
    <h2>Результати раунду</h2>
    <span class="tag">${esc(r.teamName)}</span>
</div>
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
<div class="scr-head"><h2>Фінал</h2></div>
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
        go('settings');
        return;
    }
    const card = draw1(true);
    if (!card) { go('settings'); return; }
    R = { train: 1, ok: [], sk: [], card, left: 0, dur: st.dur, paused: false, fl: false };
    go('play');
}

function startRound() {
    if (!pool().length) {
        alert('Немає карток за вибраними категоріями й рівнями. Змініть налаштування.');
        go('settings');
        return;
    }
    const card = draw1(false);
    if (!card) { go('settings'); return; }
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

// Живі свайпи картки (із захистом крайніх 24px під системний змах)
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

// Системна навігація змахами та автопауза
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

// Подія встановлення PWA
window.addEventListener('beforeinstallprompt', e => {
    e.preventDefault();
    deferredInstall = e;
    if (scr === 'menu') draw();
});

window.addEventListener('appinstalled', () => {
    deferredInstall = null;
    if (scr === 'menu') draw();
});

// Ініціалізація словника та Service Worker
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
    if (!st.cats.length) {
        st.cats = C.map((_, i) => i);
    } else if (C.length > knownCount) {
        for (let i = knownCount; i < C.length; i++) {
            if (!st.cats.includes(i)) st.cats.push(i);
        }
    }
    sv('ba_cat_count', C.length);
    save();
    draw();
}

init();
'@

# 3. sw.js
$sw = @'
const CACHE = 'bible-alias-v7';
const ASSETS = [
    './',
    './index.html',
    './styles.css',
    './app.js',
    './words.json',
    './manifest.json',
    './icon.png'
];

self.addEventListener('install', event => {
    event.waitUntil(
        caches.open(CACHE)
            .then(cache => cache.addAll(ASSETS))
            .then(() => self.skipWaiting())
    );
});

self.addEventListener('activate', event => {
    event.waitUntil(
        caches.keys()
            .then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k))))
            .then(() => self.clients.claim())
    );
});

self.addEventListener('fetch', event => {
    const req = event.request;
    if (req.method !== 'GET') return;

    const url = new URL(req.url);

    if (url.origin === self.location.origin) {
        event.respondWith(
            caches.open(CACHE).then(async cache => {
                const cached = await cache.match(req, { ignoreSearch: true });
                const fetched = fetch(req).then(res => {
                    if (res && res.ok) cache.put(req, res.clone());
                    return res;
                }).catch(() => null);

                if (cached) {
                    event.waitUntil(fetched);
                    return cached;
                }
                const netRes = await fetched;
                if (netRes) return netRes;
                if (req.mode === 'navigate') return cache.match('./index.html');
                return new Response('Offline', { status: 503 });
            })
        );
        return;
    }

    event.respondWith(
        caches.open(CACHE).then(async cache => {
            const cached = await cache.match(req);
            if (cached) return cached;
            try {
                const res = await fetch(req);
                if (res && res.ok) cache.put(req, res.clone());
                return res;
            } catch {
                return new Response('', { status: 504 });
            }
        })
    );
});
'@

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path (Get-Location) "styles.css"), $styles.Replace("`r`n", "`n"), $utf8NoBom)
[System.IO.File]::WriteAllText((Join-Path (Get-Location) "app.js"), $app.Replace("`r`n", "`n"), $utf8NoBom)
[System.IO.File]::WriteAllText((Join-Path (Get-Location) "sw.js"), $sw.Replace("`r`n", "`n"), $utf8NoBom)

Write-Host "OK: mobile adaptive layout applied to all screens!" -ForegroundColor Green
'''

with open("update-bible-alias-v3.ps1", "w", encoding="utf-8-sig") as f:
    f.write(ps1_content)