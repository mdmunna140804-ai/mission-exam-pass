// Mission Exam Pass service worker (v88)
// Precache is tolerant: one missing asset must NOT fail the whole
// install (previously cache.addAll rejected atomically when the
// PNG icons 404'd, so offline/installable never worked).
const CACHE="mission-exam-pass-v88";
const ASSETS=["./study.html","./study-data-0.txt","./study-data-1.txt","./index.html","./404.html","./manifest.webmanifest","./icon.svg"];
self.addEventListener("install",e=>{
  e.waitUntil(
    caches.open(CACHE)
      .then(c=>Promise.allSettled(ASSETS.map(u=>c.add(u))))
      .then(()=>self.skipWaiting())
  );
});
self.addEventListener("activate",e=>{
  e.waitUntil(
    caches.keys()
      .then(ks=>Promise.all(ks.filter(k=>k!==CACHE).map(k=>caches.delete(k))))
      .then(()=>self.clients.claim())
  );
});
self.addEventListener("fetch",e=>{
  if(e.request.method!=="GET")return;
  const url=new URL(e.request.url);
  if(url.origin!==self.location.origin)return;
  e.respondWith(
    caches.match(e.request,{ignoreSearch:true}).then(hit=>{
      const net=fetch(e.request).then(res=>{
        if(res.ok){const cp=res.clone();caches.open(CACHE).then(c=>c.put(e.request,cp));}
        return res;
      }).catch(()=>{
        if(hit)return hit;
        // Offline reload / deep link: serve the cached app shell
        // instead of a blank page / browser error.
        if(e.request.mode==="navigate"){
          return caches.match("./study.html",{ignoreSearch:true})
            .then(shell=>shell||caches.match("./index.html",{ignoreSearch:true}));
        }
        return hit;
      });
      return hit||net;
    })
  );
});
self.addEventListener("message",e=>{if(e.data==="SKIP_WAITING")self.skipWaiting();});
