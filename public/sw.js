this.addEventListener('install', function(event) {
    event.waitUntil(
        caches.open('v6').then(function(cache) {
        return cache.addAll([
            '/'
        ]);
    }));
});

this.addEventListener('fetch', function (event) {
    if (event.request.clone().method === 'GET') {
        event.respondWith(
                caches.match(event.request.clone())
                .then(function (response) {
                    if (response) {
                        return response;
                    }
                    return fetch(event.request.clone());
                }));
    } else if (event.request.clone().method === 'POST') {
        event.respondWith(fetch(event.request.clone()).catch(function(error) {
            savePostRequests(event.request.clone().url, form_data)
        }));
    }
});
caches.delete('v5');
this.addEventListener('activate', function(event) {
    event.waitUntil(
        caches.keys().then(function(cacheNames) {
          return Promise.all(
            cacheNames.filter(function(cacheName) {
            }).map(function(cacheName) {
                return caches.delete(cacheName);
            }));
        })
    );
});