const CACHE = 'bible-alias-v1';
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

    // Зовнішні ресурси (наприклад, Google Fonts): кеш + тихий fallback офлайн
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