self.addEventListener('fetch',e=>{e.respondWith(fetch(e.request).then(r=>{const c=r.clone();caches.open('relance').then(x=>x.put(e.request,c));return r}).catch(()=>caches.match(e.request)))});
