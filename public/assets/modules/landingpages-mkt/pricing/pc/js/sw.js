this.addEventListener('install', function(event) {
  event.waitUntil(
    caches.open('v2').then(function(cache) {
      return cache.addAll([
        '',
        '/',
        '/09_thank_you.php',
        '/08_account.php',
        '/07_result_none.php',
        '/06_wishlist.php',
        '/05_detail_duan.php',
        '/02_listing_grid.php',
        'assets/css/main.css',
        'assets/js/jquery.js',
      ]);
    })
  );
});

this.addEventListener('fetch', function(event) {
  event.respondWith(caches.match(event.request).then(function(response) {

    var req = event.request.clone();
    if (req.clone().method == "GET" || req.clone().method == "POST" ) {
        event.respondWith(  
          // Get the response from the network
          return fetch(req.clone()).then(function(response) {
          // And store it in the cache for later
          return cache.put(req.clone(), response);
          }); 
        );
    }
    // caches.match() always resolves
    // but in case of success response will have value
    if (response !== undefined) {
      return response;
    } else {
      return fetch(event.request).then(function (response) {
        // response may be used only once
        // we need to save clone to put one copy in cache
        // and serve second one
        let responseClone = response.clone();
        
        caches.open('v2').then(function (cache) {
          cache.put(event.request, responseClone);
        });
        return response;
      }).catch(function () {
        return caches.match('assets/img/failed_download.png');
      });
    }
  }));
});