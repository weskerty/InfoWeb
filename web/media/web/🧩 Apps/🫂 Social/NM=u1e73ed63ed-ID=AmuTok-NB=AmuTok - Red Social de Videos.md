<h2 class="NB_TT">🎬 AmuTok</h2>
<p>Videos de Divine, PeerTube y Loops, uno tras otro. En la app tambien YouTube. Gratis y sin cuenta.</p>
<div id="AT1" class="OS1">
<style>
#AT1{position:fixed;inset:0;z-index:1;background:#000;color:#fff}
#AT1 [hidden]{display:none!important}
#AT_F{height:100%;overflow-y:auto;scroll-snap-type:y mandatory;overscroll-behavior:contain;scrollbar-width:none;outline:0}
#AT_F::-webkit-scrollbar{display:none}
.AT_S{position:relative;height:100%;scroll-snap-align:start;scroll-snap-stop:always;overflow:hidden}
.AT_S video{position:absolute;inset:0;width:100%;height:100%;margin:0;border-radius:0;object-fit:contain;background:#000}
.AT_S::after{content:'';position:absolute;inset:auto 0 0;height:38%;background:linear-gradient(transparent,rgba(0,0,0,.75));pointer-events:none}
.AT_S.AT_P::before{content:'▶';position:absolute;inset:0;margin:auto;width:84px;height:84px;display:grid;place-items:center;font-size:40px;border-radius:50%;background:rgba(0,0,0,.45);z-index:1;pointer-events:none}
.AT_I{position:absolute;left:14px;right:84px;bottom:calc(40px + env(safe-area-inset-bottom,0px));z-index:1;text-align:left;pointer-events:none;text-shadow:0 1px 3px #000}
.AT_I>*{margin:0 0 6px;overflow:hidden;display:-webkit-box;-webkit-box-orient:vertical;-webkit-line-clamp:1;overflow-wrap:anywhere}
.AT_I .AT_T{-webkit-line-clamp:3;font-size:.95rem;line-height:1.35}
.AT_I .AT_N{display:inline-block;padding:2px 10px;border-radius:99px;background:rgba(255,255,255,.2);font-size:.75rem}
.AT_B{position:absolute;right:8px;bottom:calc(124px + env(safe-area-inset-bottom,0px));z-index:1;display:flex;flex-direction:column;gap:10px;align-items:center}
@media(orientation:landscape){.AT_B{bottom:40px;gap:2px}}
#AT1 .AT_B>*{width:52px;min-height:52px;padding:0;margin:0;display:grid;place-content:center;justify-items:center;gap:0;font-size:24px;line-height:1.15;border:0;border-radius:50%;background:rgba(0,0,0,.35);color:#fff;text-decoration:none;cursor:pointer}
.AT_B small{font-size:.7rem}
.AT_S>input[type=range]{position:absolute;left:0;right:0;bottom:calc(6px + env(safe-area-inset-bottom,0px));width:calc(100% - 84px);margin:0 12px;z-index:1}
@media(orientation:landscape){.AT_S>input[type=range]{width:calc(100% - 24px)}}
#AT_H{position:absolute;left:10px;top:calc(10px + env(safe-area-inset-top,0px));z-index:2;display:flex;gap:8px}
#AT_H button{width:46px;height:46px;padding:0;border:0;border-radius:50%;background:rgba(0,0,0,.4);font-size:21px;cursor:pointer}
#AT_W{position:absolute;inset:0;margin:auto;width:max-content;height:max-content;text-align:center}
#AT_W img{margin:0 auto 10px}
#AT1 dialog{width:min(560px,calc(100vw - 24px));max-height:70dvh;overflow-y:auto;text-align:left}
#AT_CL{margin:12px 0 0}
#AT_CL p{margin:0 0 12px;overflow-wrap:anywhere;white-space:pre-wrap}
#AT_CL b{display:block;font-size:.85rem;color:var(--RD_MF)}
#AT_FM{display:grid;gap:8px;margin:24px 0 0}
#AT_FM>*{width:100%;margin:0;box-sizing:border-box}
#AT_FM textarea{resize:vertical;min-height:64px}
#AT_FM small{color:var(--RD_MF)}
#AT_CL button{min-width:40px;min-height:36px;padding:0;float:right}
#AT_O label{display:flex;gap:10px;align-items:center;min-height:44px;cursor:pointer}
#AT_A form{display:grid;gap:8px;margin:12px 0 0}
#AT_A form>*{width:100%;margin:0;box-sizing:border-box}
</style>
<div id="AT_F" tabindex="0" aria-label="Videos"></div>
<div id="AT_H"><button id="AT_G" aria-label="Opciones">⚙️</button><button id="AT_M" aria-label="Sonido">🔊</button></div>
<div id="AT_W"><img class="wait-anim" alt=""><span>Buscando videos</span></div>
<dialog id="AT_C"><button data-x aria-label="Cerrar">✕</button><b>💬 Comentarios</b><form id="AT_FM"><input id="AT_NM" maxlength="40" placeholder="Tu nombre" aria-label="Tu nombre" autocomplete="nickname"><textarea id="AT_TX" maxlength="500" placeholder="Escribe un comentario" aria-label="Comentario" required></textarea><button>Enviar</button><small id="AT_FE" role="status">Se publica en Divine y lo ve cualquiera</small></form><div id="AT_CL"></div></dialog>
<dialog id="AT_O"><button data-x aria-label="Cerrar">✕</button><b>⚙️ Que ver</b><div id="AT_OL"></div><p id="AT_GS"></p><button id="AT_V">Volver a mostrar ocultos</button><p id="AT_GU"></p><button id="AT_GX">Olvidar mis gustos</button><p id="AT_GA"></p><button id="AT_GC">❤️ Cuenta de Mastodon</button></dialog>
<dialog id="AT_A"><button data-x aria-label="Cerrar">✕</button><b>❤️ Cuenta de Mastodon</b><p id="AT_AE" role="status"></p><form id="AT_AF"><input id="AT_AH" placeholder="Tu servidor, ej: mastodon.social" aria-label="Servidor de Mastodon" autocapitalize="off" spellcheck="false" required><button>Conectar</button></form><form id="AT_AC" hidden><a id="AT_AL" class="RD_B1" target="_blank" rel="noopener">1. Abrir y autorizar</a><input id="AT_AK" placeholder="2. Pega aca el codigo" aria-label="Codigo de autorizacion" autocomplete="off" spellcheck="false" required><button>Listo</button></form><form id="AT_AD" hidden><button>Desconectar</button></form></dialog>
</div>

<script>
(()=>{
  const $=i=>document.getElementById(i),F=$('AT_F'),C=$('AT_C'),O=$('AT_O'),AA=$('AT_A'),CT=$('content');
  const DV='https://relay.divine.video/api/videos',MS='https://mastodon.social/api/v1/',LG=navigator.language.slice(0,2);
  const BL=[];
  const L={o:{},h:[],v:[],m:{},n:'',p:'',w:{}},AB=new AbortController();
  try{Object.assign(L,JSON.parse(localStorage.AT));}catch{}
  const SV=()=>{try{localStorage.AT=JSON.stringify(L);}catch{}};
  const TM=async(ms,f)=>{
    const c=new AbortController(),q=()=>c.abort(),t=setTimeout(q,ms);
    AB.signal.addEventListener('abort',q);
    try{return await f(c.signal);}finally{clearTimeout(t);AB.signal.removeEventListener('abort',q);}
  };
  const J=u=>TM(20000,async signal=>{const r=await fetch(u,{signal});if(!r.ok)throw new Error(r.status);return await r.json();});
  const TX=h=>new DOMParser().parseFromString(String(h||'').replace(/<br\b[^>]*>|<\/p>/gi,'\n'),'text/html').body.textContent.trim();
  const UN=(l,k)=>[...new Map(l.map(x=>[k(x),x]).reverse()).values()].reverse();
  const MX=l=>l.map(x=>[Math.random(),x]).sort((a,b)=>a[0]-b[0]).map(x=>x[1]);
  const DT=()=>{const c=navigator.connection;return !!c&&(c.saveData||c.type==='cellular');};
  const LO=()=>DT()||document.body.classList.contains('low-perf');
  const TG=['loops','loopsvideo','fedivideo',...({es:['humor','gracioso','gatos','perros','musica'],pt:['humor','gatos','musica'],en:['funny','cats','dogs']}[LG]||[])].map(t=>({t,m:''}));
  const AP=JSON.parse(window.__APP?.cfg()||'{}').rt;
  const SW=new Set('para como esta este estos esas esos pero todo todos todas cuando porque sobre desde hasta donde entre tiene hacer solo muy mas aqui alla ahora hola gracias with this that have from your what when they will just like more about them then there their were been here mais muito voce isso esse essa essas esses pelo pela tudo quando porque sobre aqui agora video videos shorts short youtube tiktok loops vine divine https http follow seguir'.split(' ').concat('fedivideo loopsvideo reel reels viral foryou parati esto tambien siempre nunca cada otra otro mismo despues antes mejor nada algo'.split(' ')));
  const WD=t=>[...new Set(String(t||'').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').match(/[a-z]{4,20}/g)||[])].filter(w=>!SW.has(w));
  const TA=(x,n)=>{
    for(const w in L.w)L.w[w]*=.97;
    for(const w of WD(x.t))L.w[w]=(L.w[w]||0)+n;
    L.w=Object.fromEntries(Object.entries(L.w).filter(e=>e[1]>.5).sort((a,b)=>b[1]-a[1]).slice(0,200));
    SV();
  };
  const TP=()=>Object.entries(L.w).filter(e=>e[1]>=2).slice(0,10);
  const TQ=()=>{const l=TP();if(!l.length||Math.random()>.3)return null;let r=Math.random()*l.reduce((a,e)=>a+e[1],0);return l.find(e=>(r-=e[1])<0)?.[0]||l[0][0];};
  const YT={es:['humor latino','risas','videos de risa','datos curiosos','curiosidades','sabias que','historias','gatos','perros','bromas','recetas','manualidades','musica latina'],pt:['humor brasileiro','risadas','videos engracados','curiosidades','voce sabia','historias','gatos','cachorros','animais','pegadinhas','receitas','musica brasileira'],en:['funny','comedy','pranks','fun facts','life hacks','cats','dogs','animals','cooking','diy','satisfying','music']};
  const PY=async(q,f)=>{
    await window.__AP1;AB.signal.throwIfAborted();
    let r,m='';
    const c=window.CA1('DLA','dla',q,o=>{if('r' in o)r=o.r;else if(o.e)m=o.e;else f?.(o);});
    AB.signal.addEventListener('abort',c.cortar);
    try{await c.fin;}finally{AB.signal.removeEventListener('abort',c.cortar);}
    if(r===undefined)throw new Error(m||'cortado');
    return r;
  };
  let YQ=Promise.resolve();
  const YG=(n,k,y,w)=>({n,f:x=>({
    ...x,n:'YouTube',p:'https://i.ytimg.com/vi/'+x.i+'/'+w+'.jpg',l:'https://www.youtube.com/'+y+x.i,k:()=>PY({o:'y',c:x.i,l:YT[LG]?LG:''})
  }),async g(){
    const q=MX(YT[LG]||YT.en).slice(0,2),w=TQ();
    if(w)q[0]=w;
    await(YQ=YQ.catch(()=>{}).then(()=>PY({o:'y',k,q,l:YT[LG]?LG:'',n:k==='v'?4:8,v:[...L.v,...ID].filter(x=>x.length===11)},o=>{if(o.v){PU(this,[o.v]);NX();}})));
    return [];
  }});
  const R={
    D:{n:'Divine',p:0,async g(){
      const w=TQ(),y=x=>!x.content_labels.length&&!x.moderation_labels.length;
      if(w){const n=(this.x||={})[w]=(this.x[w]||0)+1;if(n<6){const d=await J(DV+'?sort=trending&limit=50&tag='+encodeURIComponent(w)+'&offset='+50*(n-1));if(d.length)return UN(d,x=>x.pubkey).filter(y);this.x[w]=9;}}
      const d=await J(DV+'?sort=trending&limit=50&offset='+50*this.p++);
      return d.length?UN(d,x=>x.pubkey).filter(y):null;
    },f:x=>({
      i:x.id,n:'Divine',t:x.title||x.content,a:x.author_name,u:'https://divine.video/profile/'+x.pubkey,v:x.video_url,p:x.thumbnail,m:x.reactions,c:x.comments,l:'https://divine.video/video/'+x.id,
      b:[x.id,x.kind+':'+x.pubkey+':'+x.d_tag,x.pubkey,String(x.kind)],
      k:async()=>(await J(DV+'/'+x.id+'/comments?limit=100')).comments.map(y=>[y.author_name,y.content,y.id,y.pubkey])
    }),async o(i){
      const {event:e,stats:s}=await J(DV+'/'+i),t=k=>e.tags.find(y=>y[0]===k),m=k=>t('imeta').find(y=>y.startsWith(k+' ')).slice(k.length+1);
      if(s.moderation_labels?.length||t('content-warning')||/nud|porn|sex|gore|violen|drug|harm/i.test(s.content_labels))return;
      return this.f({...s,id:e.id,kind:e.kind,pubkey:e.pubkey,content:e.content,d_tag:t('d')[1],title:t('title')?.[1],video_url:m('url'),thumbnail:m('image')});
    }},
    ...(AP&&{Y:YG('YouTube Shorts','s','shorts/','oardefault')}),
    P:{n:'PeerTube',p:0,d:'&startDate='+new Date(Date.now()-7776e6).toISOString(),async g(){
      const w=TQ();
      if(w){const n=(this.x||={})[w]=(this.x[w]||0)+1;if(n<4){const d=(await J('https://sepiasearch.org/api/v1/search/videos?count=50&sort=-views&nsfw=false&isLive=false&languageOneOf='+LG+'&search='+encodeURIComponent(w)+'&start='+50*(n-1))).data.filter(x=>x.language?.id===LG);if(d.length)return UN(MX(d),x=>x.channel.url);}}
      const d=await J('https://sepiasearch.org/api/v1/search/videos?count=100&sort=-views&nsfw=false&isLive=false&languageOneOf='+LG+this.d+'&start='+100*this.p++);
      if(!d.data.length){if(!this.d)return null;this.d='';this.p=0;return this.g();}
      return UN(MX(d.data),x=>x.channel.url).filter(x=>x.language?.id===LG);
    },async o(i){const d=await J('https://sepiasearch.org/api/v1/search/videos?nsfw=false&uuids='+i);return d.data[0]&&this.f(d.data[0]);},f:x=>{
        const u=new URL(x.url).origin+'/api/v1/videos/'+x.uuid;
        return {
          i:x.uuid,n:'PeerTube',t:x.name,a:x.channel.displayName,u:x.channel.url,p:x.thumbnailUrl,m:x.likes,c:x.comments,l:x.url,w:x.url,
          v:async()=>{const d=await J(u);return d.streamingPlaylists[0]?.playlistUrl||d.files.find(y=>y.hasVideo!==false).fileUrl;},
          k:async()=>(await J(u+'/comment-threads?count=100')).data.filter(y=>!y.isDeleted).map(y=>[y.account?.displayName,TX(y.text)])
        };
    }},
    M:{n:'Loops y Mastodon',async g(){
      const w=TQ(),g=TG.filter(t=>t.m!==0);
      if(w&&!g.some(t=>t.t===w)){const t=(this.x||={})[w]||={t:w,m:''};if(t.m!==0)g.push(t);}
      if(!g.length)return null;
      const r=await Promise.allSettled(g.map(async t=>{
        const d=await J(MS+'timelines/tag/'+t.t+'?only_media=true&limit=40'+(t.m&&'&max_id='+t.m));
        t.m=d.at(-1)?.id||0;return d;
      }));
      if(r.every(x=>x.reason))throw r[0].reason;
      const s=x=>(x.language===LG||this.l(x)?1e6:0)+x.favourites_count;
      return UN(UN(r.flatMap(x=>x.value||[]),x=>x.uri).filter(this.y).sort((a,b)=>s(b)-s(a)),x=>x.account.url);
    },l:x=>/(^|\.)loops\./.test(new URL(x.url).host),y:x=>!x.sensitive&&x.media_attachments[0]?.type==='video',
    async o(i){const x=await J(MS+'statuses/'+i);return this.y(x)&&this.f(x);},f(x){return {
        i:x.id,n:this.l(x)?'Loops':'Mastodon',t:TX(x.content),a:x.account.display_name||x.account.username,u:x.account.url,v:x.media_attachments[0].url,p:x.media_attachments[0].preview_url,m:x.favourites_count,c:x.replies_count,l:x.url,w:x.uri,
        k:async()=>(await J(MS+'statuses/'+x.id+'/context')).descendants.map(y=>[y.account.display_name||y.account.username,TX(y.content)])
    };}},
    ...(AP&&{V:YG('YouTube Videos','v','watch?v=','hq720')})
  };
  const NP=async(kind,content,tags)=>{
    const n=await import('https://cdn.jsdelivr.net/npm/nostr-tools@2.26.1/pure/+esm');
    const k=localStorage.AT_K||=Array.from(n.generateSecretKey(),b=>b.toString(16).padStart(2,'0')).join('');
    const e=n.finalizeEvent({kind,content,tags:[...tags,['client','AmuTok']],created_at:await import('/web/js/lib/Salas.js').then(s=>s.SL_T0.then(s.SL_NW))},Uint8Array.from(k.match(/../g),b=>parseInt(b,16)));
    await new Promise((ok,no)=>{
      const w=new WebSocket('wss://relay.divine.video'),f=m=>{clearTimeout(t);w.close();m?no(new Error(m)):ok();},t=setTimeout(f,12000,'sin respuesta');
      w.onopen=()=>w.send(JSON.stringify(['EVENT',e]));
      w.onerror=()=>f('sin conexion');
      w.onmessage=({data})=>{const m=JSON.parse(data);if(m[0]==='OK'&&m[1]===e.id)f(m[2]?'':m[3]||'rechazado');};
    });
    L.p=e.pubkey;SV();
    return e.id;
  };
  const BO=(i,k)=>NP(5,'',[['e',i],['k',k]]);
  const MT=()=>{try{const a=JSON.parse(localStorage.AT_T);return a.t?a:null;}catch{return null;}};
  const MR=async(h,p,b,t)=>TM(20000,async signal=>{
    const r=await fetch('https://'+h+p,{method:b?'POST':'GET',signal,headers:{...b&&{'Content-Type':'application/json'},...t&&{Authorization:'Bearer '+t}},body:b?JSON.stringify(b):null});
    if(r.status===401&&t){localStorage.removeItem('AT_T');throw new Error('cuenta desconectada');}
    if(!r.ok)throw new Error(r.status);
    return r.json();
  });
  const MF=async(u,on)=>{
    const a=MT();
    if(!on){const m=/^M:(\w+)@(.+)$/.exec(u);if(m&&a?.h===m[2])await MR(a.h,'/api/v1/statuses/'+m[1]+'/unfavourite',{},a.t);return;}
    const i=(await MR(a.h,'/api/v2/search?resolve=true&type=statuses&limit=1&q='+encodeURIComponent(u),0,a.t)).statuses?.[0]?.id;
    if(!/^\w+$/.test(i||''))throw new Error('no encontrado en '+a.h);
    await MR(a.h,'/api/v1/statuses/'+i+'/favourite',{},a.t);
    return 'M:'+i+'@'+a.h;
  };
  const MC=[],BC=new Set(),OOB='urn:ietf:wg:oauth:2.0:oob',SC='read:search write:favourites';
  let AQ=0;
  const B64=u=>btoa(String.fromCharCode(...u)).replace(/\+/g,'-').replace(/\//g,'_').replace(/=+$/,'');
  const AT=()=>{try{return JSON.parse(localStorage.AT_T)||{};}catch{return {};}};
  const AH=h=>(h=String(h).trim().toLowerCase().replace(/^https?:\/\//,'').replace(/^@?[^@\s\/]*@/,'').replace(/[\/?#].*$/,''),/^[a-z0-9-]+(\.[a-z0-9-]+)+(:\d{1,5})?$/.test(h)&&!/(^|\.)cheagana\.com(:|$)/.test(h)?h:'');
  const AU=()=>{
    const a=MT(),p=AT();
    $('AT_AF').hidden=!!a;$('AT_AC').hidden=!!a||!p.u;$('AT_AD').hidden=!a;
    if(p.u&&/^https:/.test(p.u))$('AT_AL').href=p.u;
    $('AT_AE').textContent=a?'Conectado a '+a.h+'. Tus ❤️ de PeerTube, Loops y Mastodon quedan en tu cuenta.':p.u?'Abre el enlace, autoriza a AmuTok y pega aca el codigo que te muestra '+p.h+'.':'Con una cuenta de Mastodon (o de un servidor compatible) tus ❤️ de PeerTube, Loops y Mastodon quedan en tu cuenta. Sin cuenta se guardan solo en este equipo.';
  };
  const K=Object.keys(R);
  const AN=/^([DPM])\.([\w-]{1,80})$/.exec(window.__AN1||'');
  let AE=!!AN,A=null,T=0,MU=false,TK=null;
  for(const k of K){R[k].q=[];R[k].r=k;L.o[k]??=1;}
  const VA=x=>!L.h.includes(x.n+x.a)&&!BL.includes(x.u);
  const ID=new Set(),GS='DYM',GN=60,GK=20;
  let G=[],GD=null,GW=0;
  const PU=(s,l)=>{for(const z of l){const x=s.f(z);if(VA(x)&&!ID.has(x.i)&&!L.v.includes(x.i.slice(0,18))){ID.add(x.i);x.r=s.r;x.z=z;s.q.push(x);}}};
  const GF=x=>x.r+'.'+x.i;
  const GV=f=>{
    for(const x of G)if(!f(x)&&!x.s)GD.removeEntry(GF(x)).catch(()=>{});
    G=G.filter(f);
    try{localStorage.AT_G=JSON.stringify(G.map(x=>[x.r,x.z]));}catch{}
  };
  const GL=async()=>{
    GD=await(await navigator.storage.getDirectory()).getDirectoryHandle('amutok',{create:true});
    const h=new Set();
    for await(const n of GD.keys())h.add(n);
    let l=[];
    try{l=JSON.parse(localStorage.AT_G);}catch{}
    for(const [r,z] of l){const x=R[r]?.f(z);if(x&&VA(x)&&!L.v.includes(x.i.slice(0,18))&&h.delete(r+'.'+x.i))G.push(GO(Object.assign(x,{r,z})));}
    for(const n of h)GD.removeEntry(n).catch(()=>{});
  };
  const GO=x=>{const u=x.v;ID.add(x.i);x.g=1;x.v=async()=>x.g?URL.createObjectURL(await(await GD.getFileHandle(GF(x))).getFile()):u;return x;};
  const GE=x=>{if(x.g){x.g=0;GV(y=>y!==x);GD.removeEntry(GF(x)).catch(()=>{});}};
  const GB=async()=>{
    if(GW>1||!GD)return;
    GW++;
    let e=0;
    for(;e<4&&G.length+GW<=GN&&navigator.onLine&&!DT()&&!AB.signal.aborted;){
      if(A&&!A.v.paused&&A.v.readyState<3){await new Promise(r=>setTimeout(r,1000));continue;}
      const c=k=>G.filter(x=>x.r===k).length,H=K.filter(k=>GS.includes(k)&&L.o[k]&&(!R[k].z||R[k].q.length)),k=H.filter(k=>R[k].q.length&&c(k)<GN/H.length).sort((a,b)=>c(a)-c(b))[0];
      if(!k)break;
      const x=R[k].q.shift();LL(k);
      let w;
      try{
        w=await(await GD.getFileHandle(GF(x),{create:true})).createWritable();
        if(k==='Y'){
          let p=Promise.resolve();
          await PY({o:'b',u:x.v},o=>{if(o.b)p=p.then(async()=>w.write(await(await fetch('data:;base64,'+o.b)).blob()));});
          await p;await w.close();
        }else{
          await TM(45000,async signal=>{
            const r=await fetch(x.v,{signal});
            if(!r.ok||+r.headers.get('content-length')>25e6)throw 0;
            await r.body.pipeTo(w);
          });
        }
        if(!L.o[k]||!VA(x))throw 0;
        G.push(GO(x));GV(()=>1);e=0;
      }catch{e++;w?.abort().catch(()=>{});GD.removeEntry(GF(x)).catch(()=>{});}
    }
    GW--;
    if(e>3)setTimeout(NX,60000);
  };
  const LL=k=>{
    const s=R[k];
    if(!L.o[k]||s.w||s.z||s.q.length>4||!navigator.onLine)return;
    s.w=s.g().then(l=>{s.z=!l;PU(s,l||[]);},()=>{s.e=(s.e||0)+1;s.z=s.e>3;return new Promise(r=>setTimeout(r,1500*s.e));}).then(()=>{s.w=0;NX();});
  };
  const NX=()=>{
    if(AB.signal.aborted)return;
    for(const k of K)LL(k);
    if(AE||!A&&!F.firstChild&&!G.length&&R.D.w&&!R.D.e)return;
    const H=[...F.children];
    const e=K.some(k=>R[k].w&&!R[k].q.length)?2:5;
    for(let n=H.length-Math.max(0,H.indexOf(A));n<e;n++){
      let x;
      for(let i=0;i<K.length&&!x;i++){const k=K[T++%K.length];if(L.o[k]){x=G.find(y=>y.r===k&&!y.s)||navigator.onLine&&R[k].q.shift();if(x)x.s=1;}}
      if(!x)break;
      AD(x);
    }
    const v=F.children.length,w=K.some(k=>R[k].w);
    $('AT_W').hidden=!!v;
    $('AT_W').firstChild.hidden=!w;$('AT_W').lastChild.textContent=w?'Buscando videos':'Sin videos. Revisa tu conexion';
    CG();GB();GB();
  };
  const MG=(s,y=!!L.m[s.x.i])=>{
    const b=s.querySelector('[data-a=m]');
    b.firstChild.textContent=y?'❤️':'🤍';b.lastChild.textContent=(s.x.m||0)+y||'';b.ariaPressed=String(y);
  };
  const AD=x=>{
    const s=document.createElement('section');
    s.className='AT_S';s.x=x;F.append(s);OB.observe(s);
  };
  const PO=[0,1,2,3].map(()=>{const v=document.createElement('video');v.loop=v.playsInline=true;v.preload='none';return v;}),PA=[...PO];
  const UL=()=>{for(const v of PA)if(v.paused){v.muted=!v.muted;v.muted=!v.muted;}};
  UL();
  const AR=s=>{
    const x=s.x;
    s.innerHTML='<div class="AT_I"><span class="AT_N"></span><b></b><p class="AT_T"></p></div><div class="AT_B"><button data-a="m" aria-label="Me gusta"><span></span><small></small></button><button data-a="c" aria-label="Comentarios">💬<small></small></button><button data-a="s" aria-label="Compartir">📤<small></small></button><button data-a="h" aria-label="No ver mas a este autor">🙈</button><a target="_blank" rel="noopener" aria-label="Ver original">🔗</a></div><input type="range" min="0" max="1000" value="0" aria-label="Avance">';
    const [n,b,t]=s.firstChild.children,[m,c,,,a]=s.children[1].children;
    n.textContent=x.n;MG(s);b.textContent=x.a||'';t.textContent=x.t||'';
    c.lastChild.textContent=x.c||'';
    if(/^https:/.test(x.l))a.href=x.l;
  };
  const VE=s=>{
    const v=s.v=PO.pop(),r=s.querySelector('[type=range]');
    if(s.x.p)v.poster=s.x.p;else v.removeAttribute('poster');
    r.value=0;
    v.onclick=()=>v.paused?PL(s):v.pause();
    v.onpause=()=>s.classList.toggle('AT_P',s===A&&!document.hidden);
    v.onplay=()=>s.classList.remove('AT_P');
    v.ontimeupdate=()=>{if(v.duration){r.value=v.currentTime/v.duration*1000;if(!s.t&&s===A&&v.duration>3&&v.currentTime>v.duration*.9){s.t=1;TA(s.x,1);}}};
    v.onerror=()=>{if(s.y)FA(s);};
    r.oninput=()=>{if(v.duration)v.currentTime=r.value/1000*v.duration;};
    s.prepend(v);
  };
  const SE=s=>{const v=s.v;SO(s);v.remove();PO.push(v);s.v=null;};
  const FA=s=>{
    if(s===A)s.nextElementSibling?.scrollIntoView();
    if(s===A)A=s.nextElementSibling;
    RM(s);NX();if(A)PL(A);
  };
  const RM=s=>{if(s.v)SE(s);s.remove();GE(s.x);};
  const CG=()=>{
    const H=[...F.children],i=Math.max(0,H.indexOf(A)),n=LO()?DT()?0:1:2;
    H.forEach((s,j)=>{
      const d=j-i;
      if(s.v&&(d<-1||d>2))SE(s);
      if(Math.abs(d)>GK){if(s.firstChild){s.replaceChildren();GE(s.x);}}
      else if(!s.firstChild)AR(s);
    });
    for(const s of H.slice(Math.max(0,i-1),i+3)){
      const d=H.indexOf(s)-i,y=d<=n;
      if(!s.v)VE(s);
      if(y===!!s.l)continue;
      if(!y){SO(s);continue;}
      const k=s.l={},v=s.v;
      v.preload=d<2?'auto':'metadata';
      Promise.resolve(typeof s.x.v==='function'?s.x.v():s.x.v).then(async u=>{
        const H=/\.m3u8/.test(u)&&(await import('https://cdn.jsdelivr.net/npm/hls.js@1.7.1/dist/hls.min.mjs')).default;
        if(s.l!==k||AB.signal.aborted)return;
        if(H){
          s.h=new H({maxBufferLength:d?8:20,maxMaxBufferLength:30,startLevel:-1,capLevelToPlayerSize:true});
          s.h.on(H.Events.ERROR,(_,e)=>{if(e.fatal)FA(s);});
          s.h.loadSource(u);s.h.attachMedia(v);
        }else v.src=u;
        s.y=1;if(s===A)PL(s);
      }).catch(()=>{if(s.l===k)FA(s);});
    }
    if(A)A.v.preload='auto';
  };
  const SO=s=>{if(s.v.src.startsWith('blob:'))URL.revokeObjectURL(s.v.src);s.l=null;s.y=0;s.h?.destroy();s.h=null;s.v.removeAttribute('src');s.v.preload='none';s.v.load();};
  const PL=async s=>{
    const v=s.v;
    if(!s.y)return;
    v.muted=MU;
    try{await v.play();}catch(e){
      if(e.name!=='NotAllowedError'||MU)return;
      MU=true;BM();v.muted=true;v.play().catch(()=>{});
    }
  };
  const BM=()=>{$('AT_M').textContent=MU?'🔇':'🔊';};
  const OB=new IntersectionObserver(l=>{
    for(const e of l)if(e.isIntersecting&&e.target!==A&&e.target.isConnected){
      const p=A;A=e.target;p?.v?.pause();p?.classList.remove('AT_P');
      L.v=[...L.v,A.x.i.slice(0,18)].slice(-1500);SV();
      if(A.x.g)GV(y=>y!==A.x);
      NX();PL(A);
    }
  },{root:F,threshold:.6});
  const DG=d=>{d.showModal();window.__HS3?.('AT',TK=d.k=Math.random());};
  for(const d of [C,O,AA]){
    d.onclick=e=>{if(e.target===d||e.target.closest('[data-x]'))d.close();};
    d.onclose=()=>{if(d.k&&history.state?.AT===d.k)history.back();d.k=0;};
  }
  F.onclick=async e=>{
    const a=e.target.closest('[data-a]')?.dataset.a,s=e.target.closest('.AT_S');
    if(a==='h'){
      const x=s.x,g=y=>y.n===x.n&&y.a===x.a;
      L.h.push(x.n+x.a);SV();
      R[x.r].q=R[x.r].q.filter(y=>!g(y));
      for(const y of [...F.children])if(y!==s&&g(y.x))RM(y);
      GV(y=>!g(y));
      FA(s);
    }
    if(a==='m'&&!s.g){
      const x=s.x,i=x.i,o=L.m[i],t=MT();
      s.g=1;MG(s,!o);
      try{
        if(x.b){const [e,d,p,k]=x.b;if(o){await BO(o,'7');delete L.m[i];}else L.m[i]=await NP(7,'+',[['e',e],['a',d],['p',p],['k',k]]);}
        else if(o){if(/^M:/.test(o))await MF(o,0);delete L.m[i];}
        else{L.m[i]=t&&x.w?await MF(x.w,1):1;if(!t&&x.w&&!AQ){AQ=1;AU();DG(AA);}}
        TA(x,o?-3:3);
      }catch(y){MG(s);alert('Error Me gusta '+y.message);}
      s.g=0;
    }
    if(a==='s'){
      const u=/[YV]/.test(s.x.r)?s.x.l:location.origin+'/A/AmuTok#'+s.x.r+'.'+s.x.i,c=()=>navigator.clipboard.writeText(u).then(()=>{const m=e.target.closest('button').lastChild;m.textContent='Copiado';setTimeout(()=>m.textContent='',2000);}).catch(()=>prompt('Copia el enlace',u));
      if(navigator.share)navigator.share({text:u}).catch(x=>x.name==='AbortError'||c());
      else if(window.IN1)window.IN1('intent:#Intent;action=android.intent.action.SEND;type=text/plain;S.android.intent.extra.TEXT='+encodeURIComponent(u)+';end').catch(c);
      else c();
    }
    if(a!=='c')return;
    const l=$('AT_CL');
    $('AT_FM').hidden=!s.x.b;$('AT_NM').value=L.n;$('AT_FE').textContent=FT;
    l.textContent='Cargando...';l.x=s;DG(C);
    let r;
    try{r=await s.x.k();}catch{r=null;}
    if(l.x!==s)return;
    const o=MC.filter(y=>y[4]===s.x.i&&!r?.some(z=>z[2]===y[2]));
    r=r||o.length?[...o,...r||[]].filter(y=>!BC.has(y[2])):null;
    l.textContent=r?r.length?'':'Sin comentarios':'Error Comentarios';
    for(const y of r||[])l.append(CO(y,s));
  };
  const FT=$('AT_FE').textContent;
  const CN=(s,n)=>{s.x.c=Math.max(0,(s.x.c||0)+n);s.querySelector('[data-a=c]').lastChild.textContent=s.x.c||'';};
  const CO=([n,t,i,k],s)=>{
    const p=document.createElement('p'),b=document.createElement('b');
    b.textContent=n||'Anonimo';p.append(b,t);
    if(k&&k===L.p){
      const d=document.createElement('button');
      d.textContent='🗑️';d.ariaLabel='Borrar mi comentario';p.prepend(d);
      d.onclick=async()=>{d.disabled=true;try{await BO(i,'1111');BC.add(i);p.remove();CN(s,-1);}catch(x){d.disabled=false;alert('Error Borrar '+x.message);}};
    }
    return p;
  };
  $('AT_FM').onsubmit=async e=>{
    e.preventDefault();
    const l=$('AT_CL'),s=l.x,t=$('AT_TX').value.trim(),n=$('AT_NM').value.trim(),b=e.submitter,m=$('AT_FE');
    if(!t||b.disabled)return;
    b.disabled=true;m.textContent='Enviando...';
    try{
      if(n!==L.n){await NP(0,JSON.stringify({name:n,display_name:n}),[]);L.n=n;SV();}
      const [i,d,p,k]=s.x.b,c=[n,t,await NP(1111,t,[['E',i,'',p],['A',d,''],['K',k],['P',p],['e',i,'',p],['a',d,''],['k',k],['p',p]]),L.p,s.x.i];
      MC.unshift(c);CN(s,1);
      if(l.x===s){if(!l.querySelector('p'))l.textContent='';l.prepend(CO(c,s));$('AT_TX').value='';}
      m.textContent='Enviado';
    }catch(x){m.textContent='Error Comentario '+x.message;}
    b.disabled=false;
  };
  F.onkeydown=e=>{if(e.key===' '&&e.target===F&&A){e.preventDefault();A.v.click();}};
  $('AT1').addEventListener('click',UL,true);
  $('AT_M').onclick=()=>{MU=!MU;BM();if(A?.v)A.v.muted=MU;};
  $('AT_G').onclick=()=>{
    const w=TP(),a=MT();
    $('AT_GS').textContent=GD?'Guardados para ver sin internet: '+G.length+' de '+GN:'';$('AT_V').hidden=!L.h.length;
    $('AT_GU').textContent=w.length?'Aprendi que te gusta: '+w.map(e=>e[0]).join(', '):'Todavia no se que te gusta: dale ❤️ o mira videos enteros';$('AT_GX').hidden=!w.length;
    $('AT_GA').textContent=a?'❤️ Conectado a '+a.h:'';
    DG(O);
  };
  $('AT_V').onclick=()=>{L.h=[];SV();O.close();};
  $('AT_GX').onclick=()=>{L.w={};SV();$('AT_GU').textContent='Listo, empiezo de cero';$('AT_GX').hidden=true;};
  $('AT_GC').onclick=()=>{AU();AA.showModal();};
  $('AT_AF').onsubmit=async e=>{
    e.preventDefault();
    const h=AH($('AT_AH').value),m=$('AT_AE'),b=e.submitter;
    if(!h){m.textContent='Servidor no valido';return;}
    b.disabled=true;m.textContent='Conectando...';
    try{
      const c=await MR(h,'/api/v1/apps',{client_name:'AmuTok',redirect_uris:OOB,scopes:SC,website:location.origin});
      if(!c.client_id)throw new Error('sin respuesta');
      const v=B64(crypto.getRandomValues(new Uint8Array(32))),q=B64(new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(v))));
      localStorage.AT_T=JSON.stringify({h,ci:c.client_id,cs:c.client_secret,v,u:'https://'+h+'/oauth/authorize?'+new URLSearchParams({client_id:c.client_id,redirect_uri:OOB,response_type:'code',scope:SC,code_challenge:q,code_challenge_method:'S256'})});
      AU();
    }catch(x){m.textContent='Error Mastodon '+x.message;}
    b.disabled=false;
  };
  $('AT_AC').onsubmit=async e=>{
    e.preventDefault();
    const p=AT(),m=$('AT_AE'),b=e.submitter;
    b.disabled=true;m.textContent='Conectando...';
    try{
      const r=await MR(p.h,'/oauth/token',{grant_type:'authorization_code',code:$('AT_AK').value.trim(),client_id:p.ci,client_secret:p.cs,redirect_uri:OOB,code_verifier:p.v,scope:SC});
      if(!r.access_token)throw new Error('sin permiso');
      localStorage.AT_T=JSON.stringify({h:p.h,t:r.access_token,ci:p.ci,cs:p.cs});$('AT_AK').value='';AU();
    }catch(x){m.textContent='Error Mastodon '+x.message;}
    b.disabled=false;
  };
  $('AT_AD').onsubmit=e=>{
    e.preventDefault();
    const a=MT();
    localStorage.removeItem('AT_T');AU();
    if(a)MR(a.h,'/oauth/revoke',{client_id:a.ci,client_secret:a.cs,token:a.t}).catch(()=>{});
  };
  for(const k of K){
    const l=document.createElement('label'),c=document.createElement('input');
    c.type='checkbox';c.checked=!!L.o[k];l.append(c,R[k].n);$('AT_OL').append(l);
    c.onchange=()=>{
      L.o[k]=+c.checked;SV();
      let s=A;while(s=s?.nextElementSibling)if(!L.o[s.x.r]){const p=s.previousElementSibling;RM(s);s=p;}
      GV(y=>L.o[y.r]);
      NX();
    };
  }
  const VI=()=>{if(!A?.v)return;if(document.hidden)A.v.pause();else if(!A.classList.contains('AT_P'))PL(A);};
  const CS=()=>{if(history.state?.AT!==TK){C.close();O.close();AA.close();}};
  const ON=()=>{for(const k of K)if(R[k].e)R[k].e=R[k].z=0;NX();};
  window.addEventListener('online',ON);
  document.addEventListener('visibilitychange',VI);
  CT.addEventListener('contentState',CS);
  CT.addEventListener('contentUnload',()=>{
    AB.abort();OB.disconnect();window.removeEventListener('online',ON);
    document.removeEventListener('visibilitychange',VI);CT.removeEventListener('contentState',CS);
    for(const s of F.children)if(s.v)SO(s);
  },{once:true});
  $('AT_W').firstChild.src=window.__CFG?.waitAnim||'';
  if(AP)GL().catch(()=>{GD=null;}).then(NX);else NX();
  F.focus({preventScroll:true});
  if(AE)R[AN[1]].o(AN[2]).then(x=>{if(x&&VA(x)&&!AB.signal.aborted){x.r=AN[1];AD(x);}}).catch(()=>{}).then(()=>{AE=false;NX();});
})();
</script>
