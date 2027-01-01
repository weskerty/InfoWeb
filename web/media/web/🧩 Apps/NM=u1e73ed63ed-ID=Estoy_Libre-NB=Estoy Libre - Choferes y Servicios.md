<style>
#EL *{box-sizing:border-box}
.EL_R{display:flex;flex-wrap:wrap;gap:8px;justify-content:center;align-items:center;margin-bottom:10px}
.EL_R select{max-width:190px;padding:7px 10px;font-size:.9rem}
#EL_M{height:340px;border-radius:14px;overflow:hidden;border:1px solid rgba(var(--W1),.1)}
#EL_M.leaflet-container{background:#1a1f2e}
#EL_M .leaflet-control-attribution{background:rgba(10,12,20,.75)!important;color:rgba(255,255,255,.45)!important;font-size:.6em!important}
#EL_M .leaflet-control-attribution a{color:rgba(255,255,255,.55)!important}
.EL_I{position:relative;display:flex;align-items:center;justify-content:center;width:38px;height:38px;border-radius:50%;background:#fff;border:2px solid #16a34a;box-shadow:0 2px 6px rgba(0,0,0,.45);font:20px/1 var(--font)}
.EL_I.b{border-color:#ea580c}
.EL_I b{position:absolute;top:-7px;right:-9px;min-width:18px;padding:0 4px;border-radius:9px;background:#16a34a;color:#fff;font:700 11px/18px sans-serif;text-align:center}
.EL_I.b b{background:#ea580c}
#EL_M :is(.leaflet-marker-icon,.EL_I){max-width:none}
#EL_N{margin:10px 0;text-align:center;font-size:.85rem;color:var(--RD_MF)}
#EL_G{display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:10px}
.EL_C{padding:12px;border-radius:14px;background:var(--RD_C2);border:1px solid var(--RD_L)}
.EL_C.on{outline:2px solid var(--RD_BSB)}
.EL_H{display:flex;gap:10px;align-items:center}
.EL_H img{width:42px;height:42px;border-radius:50%;flex:none}
.EL_H b{overflow-wrap:anywhere}
.EL_H small{display:block;color:var(--RD_MF)}
.EL_T{margin:8px 0 0;font-size:.92rem;overflow-wrap:anywhere}
.EL_B{display:flex;gap:6px;margin-top:10px}
.EL_B button:first-child{flex:1}
#EL_Y{margin-bottom:12px;text-align:center}
#EL_Y button{max-width:100%;overflow-wrap:anywhere}
#EL_D{background:var(--RD_PP,rgb(22,22,30));width:min(420px,calc(100vw - 32px))}
#EL_D label{display:block;margin-bottom:12px;font-size:.9rem}
#EL_D :is(input,select){display:block;width:100%;max-width:none;margin-top:4px}
#EL_D small{display:block;margin-bottom:14px;color:var(--RD_MF)}
#EL [hidden]{display:none!important}
</style>

<div id="EL">
<h1>🙋 Estoy Libre</h1>
<p>Choferes, motos, mandados y servicios libres ahora, cerca tuyo. Gratis, sin cuenta y sin comision: el precio se arregla por chat.</p>
<div id="EL_Y" class="EL_C" role="status" hidden></div>
<div class="EL_R" id="EL_A"><button id="EL_L">🟢 Estoy libre</button><button id="EL_P">📣 Necesito algo</button></div>
<div class="EL_R"><button data-v="l" aria-pressed="true">🙋 Libres</button><button data-v="b" aria-pressed="false">📣 Pedidos</button><select id="EL_S" aria-label="Servicio"></select><button id="EL_U">📍 Mi zona</button></div>
<div id="EL_M"></div>
<div id="EL_N" role="status">Conectando...</div>
<div id="EL_G"></div>
<details id="EL_F" hidden><summary>⭐ Mis contactos</summary><div id="EL_FL"></div></details>
<dialog id="EL_D"><h3 id="EL_DT"></h3><label id="EL_DN">Tu nombre<input id="EL_NK" maxlength="24" autocomplete="off"></label><label>Servicio<select id="EL_DS"></select></label><label>Detalle (opcional)<input id="EL_DX" maxlength="80" autocomplete="off"></label><small id="EL_DI"></small><div class="EL_R"><button id="EL_OK">Publicar</button><button id="EL_CX">Cancelar</button></div></dialog>
</div>

<script>
!function(){
const ET='cheagana:libre',TL=600,IH=/^[0-9a-f]{64}$/,GH=/^[0-9b-hjkmnp-z]{5,6}$/;
const SV={auto:['🚗','Auto'],moto:['🏍️','Moto'],mandado:['📦','Mandados y delivery'],flete:['🚚','Flete y mudanza'],auxilio:['🛻','Auxilio y grua'],luz:['⚡','Electricista'],agua:['🔧','Plomero'],obra:['🧱','Construccion'],limpieza:['🧹','Limpieza'],jardin:['🌱','Jardineria'],pc:['💻','Tecnico'],otro:['🛠️','Otro']};
const $=i=>document.getElementById(i),mk=(t,c,x)=>{const e=document.createElement(t);if(c)e.className=c;if(x!=null)e.textContent=x;return e;};
const BN=(x,f)=>{const b=mk('button','',x);b.type='button';b.onclick=f;return b;};
const LJ=(k,d)=>{try{return JSON.parse(localStorage.getItem(k))||d;}catch(e){return d;}},LW=(k,v)=>{try{localStorage.setItem(k,JSON.stringify(v));}catch(e){}};
const TX=(x,n)=>String(x==null?'':x).replace(/[\s\u0000-\u001f\u061c\u200e\u200f\u202a-\u202e\u2066-\u2069]+/g,' ').trim().slice(0,n);
const UH=h=>Uint8Array.from(h.match(/../g),x=>parseInt(x,16)),TG=(v,k)=>(v.tags.find(t=>t[0]===k)||[])[1],PO=()=>new Promise(r=>navigator.geolocation?navigator.geolocation.getCurrentPosition(p=>r([p.coords.latitude,p.coords.longitude]),()=>r(null),{enableHighAccuracy:true,maximumAge:60000,timeout:15000}):r(null));

function EL0(){
  const E={AV:new Map(),MS:new Map(),my:null,st:0,f:null},SN=new Audio('/web/recursos/notificaciones/cat.mp3'),VI=new Set();
  let Q=null,KC=null,SK=null,ti=0,wi=null,WL=null,CH=null,TM=0,TP=0;
  E.go=()=>Q||(Q=Promise.all([import('/web/js/lib/Salas.js'),import('/web/js/lib/Zonas.js'),import('/web/js/lib/Chat.js'),import('/web/js/lib/MediaUP.js')]).then(async([S,Z,C])=>{
    await S.SL_T0;Object.assign(E,{S,Z,C,N:await S.SL_N1()});
    const k=localStorage.getItem('cw_k')||'';if(IH.test(k))E.me=E.N.getPublicKey(UH(k));
    E.P=S.SL_R1({op:()=>E.f?.(),cl:()=>E.f?.()});
    return E;
  }).catch(e=>{Q=null;throw e;}));
  const PU=m=>{
    const y=E.my;if(!y)return;
    const g=E.Z.GE1(y.a,y.o,y.m==='b'?5:6);
    TM=Math.max(E.S.SL_NW(),TM+1);TP=Date.now();y.g=g;
    const v=E.N.finalizeEvent({kind:30078,created_at:TM,tags:[['d',ET],['t',ET],...Array.from(g,(_,i)=>['g',g.slice(0,i+1)]),['n',y.n],['expiration',String(TM+TL)]],content:JSON.stringify({m:m||y.m,s:y.s,x:y.x})},SK);
    E.P.p(v,E.S.SL_PV,m?null:r=>{if(E.my===y){y.r=r;E.f?.();}});
  };
  const WK=async()=>{if(!E.my||document.hidden||!navigator.wakeLock)return;try{WL=await navigator.wakeLock.request('screen');if(!E.my)WL.release();}catch(e){}};
  const VS=()=>{if(document.hidden||!E.my)return;WK();E.P.v();if(Date.now()-TP>2e5)PU();},PH=e=>{if(!e.persisted&&E.my)PU('x');};
  const CP=()=>{
    if($('chatw'))E.MS.clear();
    if(!E.my||E.f||$('chatw')){CH?.remove();CH=null;return;}
    if(!CH){CH=mk('a','RD_B1');CH.style.cssText='position:fixed;right:0;top:42%;z-index:30;padding:10px 8px;border-radius:12px 0 0 12px;background:var(--RD_PP,rgba(18,18,28,.95))';document.body.append(CH);}
    const n=E.MS.size;CH.href='#'+E.ru;CH.textContent=n?'💬 '+n:E.my.m==='b'?'📣':'🟢';CH.title=E.my.m==='b'?'Tu pedido sigue publicado':'Estas libre';
  };
  E.chip=CP;
  async function IN(v){
    if(VI.has(v.id)||!E.my)return;VI.add(v.id);
    const z=await KC.IN1(v).catch(()=>null);
    if(!z||z.me||z.B||!E.my||z.r.kind!==14&&z.r.kind!==15||z.r.created_at<E.my.t||E.S.SL_BL().has(z.o))return;
    const m=E.C.ME1(z.r,KC.PK),o=E.MS.get(z.o);
    if(E.C.RX1.test(m.x)||$('chatw')||o&&o.t>m.t)return;
    E.MS.set(z.o,{n:TX(m.n,24)||'anon',x:TX(E.C.PM(m),80),t:m.t});
    SN.play().catch(()=>{});navigator.vibrate?.([200,100,200]);
    E.f?E.f():CP();
  }
  E.pr=()=>{SN.muted=true;SN.play().then(()=>{SN.pause();SN.currentTime=0;SN.muted=false;},()=>{SN.muted=false;});};
  E.on=(y,g)=>{
    SK=UH(E.S.SL_KE());KC=E.C.CI1(E.N,SK);E.me=KC.PK;
    E.my={...y,t:E.S.SL_NW(),f:Date.now()+(y.m==='b'?36e5:432e5)};E.MS.clear();E.ru=decodeURI(window.__RUTA||'');
    E.P.s('el-yo',E.S.SL_PV,()=>[{kinds:[1059],'#p':[KC.PK],since:E.S.SL_NW()-172800,limit:60}],IN);
    PU();WK();
    clearInterval(ti);ti=setInterval(()=>{if(Date.now()>E.my.f)return E.off();PU();},24e4);
    if(g&&y.m==='l')wi=navigator.geolocation.watchPosition(p=>{const k=E.my;if(!k)return;k.a=p.coords.latitude;k.o=p.coords.longitude;if(E.Z.GE1(k.a,k.o,6)!==k.g&&Date.now()-TP>6e4)PU();},()=>{},{maximumAge:30000});
    document.addEventListener('visibilitychange',VS);window.addEventListener('pagehide',PH);
  };
  E.off=()=>{
    if(!E.my)return;
    PU('x');clearInterval(ti);if(wi!==null)navigator.geolocation.clearWatch(wi);wi=null;WL?.release().catch(()=>{});WL=null;
    E.my=null;E.P.x('el-yo');document.removeEventListener('visibilitychange',VS);window.removeEventListener('pagehide',PH);
    E.f?E.f():(CP(),E.fin());
  };
  E.fin=()=>{if(E.my||E.f)return;window.__EL=null;document.removeEventListener('contentLoaded',CP);Q?.then(()=>E.P.fin(),()=>{});};
  document.addEventListener('contentLoaded',CP);
  return E;
}

const E=window.__EL||(window.__EL=EL0()),D=$('content');
let FI=0,VW='l',map=null,CG=null,GP=null,MM=null,TD=0,TV=0,CE='',SEL='',KP='',KG='',MD='l',CZ=null,QZ=null,UW=null,FV=LJ('el_f',{}),T0=Date.now();
const SS=[$('EL_S'),$('EL_DS')];
SS[0].append(new Option('Todos',''));SS.forEach(s=>Object.entries(SV).forEach(([k,v])=>s.append(new Option(v.join(' '),k))));
const SY=x=>{$('EL_N').textContent=x;};

function IV(v){
  const t=E.S.SL_NW(),o=E.AV.get(v.pubkey);
  if(v.kind!==30078||TG(v,'d')!==ET||!IH.test(v.pubkey)||v.content.length>600||v.created_at<t-TL||v.created_at>t+120||+TG(v,'expiration')<=t||o&&o.t>=v.created_at||v.pubkey===E.me||!E.N.verifyEvent(v))return;
  let c;try{c=JSON.parse(v.content);}catch(e){return;}
  const g=v.tags.filter(t=>t[0]==='g'&&GH.test(t[1]||'')).map(t=>t[1]).sort((a,b)=>b.length-a.length)[0];
  if(!c||!/^[lbx]$/.test(c.m)||!g||!Object.hasOwn(SV,c.s))return;
  const[a,b]=E.Z.GD1(g),h=i=>parseInt(v.pubkey.slice(i,i+4),16)/65535-.5,w=g.length>5?1:4;
  if(E.AV.size>800&&!o)return;
  E.AV.set(v.pubkey,{p:v.pubkey,t:v.created_at,m:c.m,s:c.s,x:TX(c.x,80),n:TX(TG(v,'n'),24)||'anon',a:a+h(0)*.003*w,o:b+h(4)*.006*w});
  DR();
}
const DI=n=>GP&&window.GeoUtils?GeoUtils.haversine(GP[0],GP[1],n.a,n.o):null,KM=k=>k==null?'':k<1.5?' · a 1 km o menos':' · a '+(k<20?Math.round(k):Math.round(k/5)*5)+' km';
const IC=(l,n)=>{const e=mk('div','EL_I'+(VW==='b'?' b':''),SV[l[0].s][0]);if(n)e.append(mk('b','',n));return L.divIcon({html:e,className:'',iconSize:[38,38],iconAnchor:[19,19]});};
async function CHT(p,n){
  try{
    const h=/data-r="([^"]+)"/.exec(await(await fetch('/A/Secret_Chat')).text());if(!h)throw 0;
    const l=LJ('cw_l',[]);if(!l.some(c=>c.k==='p'&&c.i===p)){l.push({k:'p',i:p,n});LW('cw_l',l);}
    E.MS.delete(p);const a=mk('a');a.href='#'+h[1]+'#~p-'+p;document.body.append(a);a.click();a.remove();
  }catch(e){SY('Error Secret Chat');}
}
const ES=(p,n)=>{if(FV[p])delete FV[p];else FV[p]=n;LW('el_f',FV);DR();};
const BQ=n=>{
  if(!confirm('Ocultar a '+n.n+'?'))return;
  E.S.SL_BA(n.p);if(E.S.SL_MK()&&confirm('Ocultar para todos?'))E.S.SL_MP(E.P,E.N,[n.p],r=>SY(r===1?'Oculto para todos':'Error al ocultar'));
  DR();
};
function CA(n){
  const c=mk('div','EL_C'+(SEL===n.p?' on':'')),h=mk('div','EL_H'),i=mk('img'),t=mk('div'),b=mk('div','EL_B'),f=BN('⭐',()=>ES(n.p,n.n)),q=BN('🚫',()=>BQ(n));
  c.dataset.p=n.p;i.alt='';i.loading='lazy';i.referrerPolicy='no-referrer';i.src=E.S.SL_AV(n.p);i.onerror=()=>{i.style.visibility='hidden';};
  t.append(mk('b','',n.n),' #'+n.p.slice(-4),mk('small','',SV[n.s].join(' ')+KM(DI(n))));h.append(i,t);
  f.setAttribute('aria-pressed',!!FV[n.p]);f.title='Mis contactos';q.title='Ocultar';
  b.append(BN('💬 '+(n.m==='b'?'Responder':'Escribir'),()=>CHT(n.p,n.n)),f,q);
  c.append(h,...n.x?[mk('p','EL_T',n.x)]:[],b);return c;
}
function DR(){if(!TD&&!FI)TD=setTimeout(()=>{TD=0;D1();},250);}
function D1(){
  if(FI||!E.S)return;
  const t=E.S.SL_NW(),bl=E.S.SL_BL(),B=map&&map.getBounds(),F=SS[0].value;
  E.AV.forEach((n,p)=>{if(n.t<t-TL)E.AV.delete(p);});
  const Y=[...E.AV.values()].filter(n=>n.m!=='x'&&!bl.has(n.p)&&n.p!==E.me),V=Y.filter(n=>(!F||n.s===F)&&(!B||B.contains([n.a,n.o]))),l=V.filter(n=>n.m===VW);
  l.sort((a,b)=>!!FV[b.p]-!!FV[a.p]||(DI(a)??0)-(DI(b)??0)||b.t-a.t);
  document.querySelectorAll('#EL [data-v]').forEach(b=>{const k=b.dataset.v;b.setAttribute('aria-pressed',k===VW);b.textContent=(k==='l'?'🙋 Libres ':'📣 Pedidos ')+V.filter(n=>n.m===k).length;});
  const on=E.S.SL_PV.some(E.P.o);
  SY(!on?'Conectando...':l.length?'En esta parte del mapa. Move o aleja el mapa para ver mas.':Date.now()-T0<4000?'Buscando...':VW==='l'?'Nadie libre en esta parte del mapa. Aleja el mapa o publica lo que necesitas.':'Sin pedidos en esta parte del mapa.');
  const W=l.slice(0,60),G=JSON.stringify([W.map(n=>[n,KM(DI(n))]),SEL,FV]);if(G!==KG){KG=G;$('EL_G').replaceChildren(...W.map(CA));}
  const K=VW+l.map(n=>n.p+n.s+n.a+n.o).sort().join();
  if(CG&&K!==KP){KP=K;CG.clearLayers();CG.addLayers(l.map(n=>L.marker([n.a,n.o],{icon:IC([n]),n,title:n.n}).on('click',()=>{SEL=n.p;D1();document.querySelector(`#EL_G [data-p="${n.p}"]`)?.scrollIntoView({behavior:'smooth',block:'center'});})));}
  const k=Object.entries(FV);$('EL_F').hidden=!k.length;
  $('EL_FL').replaceChildren(...k.map(([p,n])=>{const a=Y.find(y=>y.p===p&&y.m==='l'),r=mk('div','EL_B');r.append(BN((a?'🟢 ':'⚪ ')+TX(n,24)+(a?' · '+SV[a.s].join(' ')+KM(DI(a)):''),()=>CHT(p,TX(n,24))),BN('✕',()=>ES(p)));return r;}));
  const y=E.my,e=$('EL_Y');e.hidden=!y;$('EL_A').hidden=!!y;
  if(y)e.replaceChildren(mk('b','',y.m==='b'?'📣 Tu pedido esta publicado':'🟢 Estas libre'),mk('div','EL_T',SV[y.s].join(' ')+(y.x?' · '+y.x:'')+(y.r===1?'':y.r===2?' · ⚠️ sin conexion, reintentando':' · 🕓')),...[...E.MS].map(([p,m])=>{const d=mk('div','EL_B');d.append(BN('💬 '+m.n+': '+m.x,()=>CHT(p,m.n)));return d;}),(()=>{const d=mk('div','EL_B');d.append(BN('⏹️ Terminar',()=>E.off()));return d;})());
}
function CB(){
  const b=map.getBounds(),s=Math.max(-89,b.getSouth()),n=Math.min(89,b.getNorth()),w=b.getWest(),e=Math.min(b.getEast(),w+359.9);
  for(let p=5;p;p--){
    const x=360/2**Math.ceil(p*2.5),y=180/2**Math.floor(p*2.5),R=new Set();
    if((Math.ceil((e-w)/x)+1)*(Math.ceil((n-s)/y)+1)>30)continue;
    for(let i=s;;i=Math.min(n,i+y)){for(let j=w;;j=Math.min(e,j+x)){R.add(E.Z.GE1(i,(j%360+540)%360-180,p));if(j===e)break;}if(i===n)break;}
    return[...R].sort();
  }
  return null;
}
function VR(){
  if(FI||!map||!E.P)return;
  const c=CB(),k=String(c)+Object.keys(FV);
  if(k===CE)return DR();CE=k;
  const f={kinds:[30078],'#t':[ET]},a=Object.keys(FV).filter(p=>IH.test(p)).slice(0,100);
  E.P.s('el-v',E.S.SL_PV,()=>{const s=E.S.SL_NW()-TL;return[{...f,...c?{'#g':c}:{},since:s,limit:400},...a.length?[{...f,authors:a,since:s}]:[]];},IV,DR);
}
async function UB(q){
  const p=await PO();if(FI)return null;
  if(!p){if(q)SY('Sin acceso a la ubicacion');return null;}
  GP=p;try{localStorage.setItem('UBI','1');}catch(e){}
  if(map){if(!MM)MM=L.marker(p,{icon:L.divIcon({html:'<div style="font:26px/1 var(--font)">📍</div>',className:'',iconSize:[28,28],iconAnchor:[14,26]}),zIndexOffset:1000}).addTo(map).bindTooltip('Tu ubicacion');MM.setLatLng(p);if(q)map.setView(p,12);}
  DR();return p;
}
function AM(){
  map=L.map('EL_M',{scrollWheelZoom:false,minZoom:3,worldCopyJump:true});
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',{attribution:'© <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',maxZoom:17}).addTo(map);
  CG=L.markerClusterGroup({showCoverageOnHover:false,iconCreateFunction:c=>{const l=c.getAllChildMarkers().map(m=>m.options.n);return IC(l,l.length);}}).addTo(map);
  map.on('moveend',()=>{clearTimeout(TV);TV=setTimeout(VR,500);DR();});
  map.setView(E.my?[E.my.a,E.my.o]:[-25.3,-57.5],E.my?12:10);
}
const LD=()=>{
  const A='web/js/lib/Leaflet/',B='https://cdn.jsdelivr.net/npm/leaflet@1/dist/',C='https://cdn.jsdelivr.net/npm/leaflet.markercluster@1/dist/';
  const js=u=>new Promise((r,n)=>{const s=mk('script');s.src=u;s.onload=r;s.onerror=()=>{s.remove();n();};document.head.append(s);}),S=(f,c)=>js(A+f).catch(()=>js(c+f)),K=(f,c)=>{const l=mk('link');l.rel='stylesheet';l.href=A+f;l.onerror=()=>{l.href=c+f;};document.head.append(l);};
  return Promise.all([window.GeoUtils||js('web/js/lib/GeoUtils.js'),(async()=>{if(!window.L){K('leaflet.css',B);await S('leaflet.js',B);}if(!L.MarkerClusterGroup){K('MarkerCluster.css',C);await S('leaflet.markercluster.js',C);}})()]);
};
const DX=()=>{QZ?.();QZ=null;$('EL_D').close();};
function DA(m){
  MD=m;const l=m==='l',n=localStorage.getItem('cw_n')||'',u=LJ('el_u',{});
  $('EL_DT').textContent=l?'🟢 Estoy libre':'📣 Necesito algo';$('EL_DN').hidden=!!n;$('EL_NK').value=n;
  if(u.s&&l)SS[1].value=u.s;$('EL_DX').value=l&&u.x||'';$('EL_DX').placeholder=l?'Ej: hasta Luque y San Lorenzo':'Ej: viaje del centro a Luque';
  $('EL_DI').textContent=(l?'Todos ven tu nombre y tu zona, a 1 km. Mientras estes libre deja la pagina abierta y la pantalla prendida':'Todos ven tu nombre y tu zona, a 5 km, durante 1 hora. Deja la pagina abierta y la pantalla prendida')+': si la cerras se borra, y con la pantalla apagada desapareces a los 10 minutos. Te escriben por Secret Chat.';
  $('EL_D').showModal();QZ=CZ?.(DX);
}
$('EL_OK').onclick=async()=>{
  const n=TX($('EL_NK').value,24),b=$('EL_OK');if(!n)return $('EL_NK').focus();
  E.pr();b.disabled=true;b.textContent='Buscando ubicacion...';
  try{
    await E.go();const p=await UB();if(FI)return;
    if(!p&&!(map&&confirm('Sin acceso a la ubicacion. Publicar en el centro del mapa?')))return;
    const c=p||Object.values(map.getCenter().wrap()),y={m:MD,s:SS[1].value,x:TX($('EL_DX').value,80),n,a:c[0],o:c[1]};
    localStorage.setItem('cw_n',n);if(MD==='l')LW('el_u',{s:y.s,x:y.x});
    E.on(y,!!p);VW=MD==='l'?'b':'l';DX();map?.setView(c,12);D1();
  }catch(e){SY('Error de conexion');DX();}
  finally{b.disabled=false;b.textContent='Publicar';}
};
$('EL_CX').onclick=DX;$('EL_D').addEventListener('close',()=>{QZ?.();QZ=null;});
$('EL_L').onclick=()=>DA('l');$('EL_P').onclick=()=>DA('b');$('EL_U').onclick=()=>UB(1);SS[0].onchange=()=>DR();
document.querySelectorAll('#EL [data-v]').forEach(b=>b.onclick=()=>{VW=b.dataset.v;D1();});
E.f=DR;E.chip();
const TI=setInterval(DR,30000);setTimeout(DR,4500);
D.addEventListener('contentUnload',()=>{FI=1;clearInterval(TI);clearTimeout(TD);clearTimeout(TV);if($('EL_D').open)$('EL_D').close();UW?.();map?.remove();map=null;E.f=null;E.P?.x('el-v');E.AV.clear();E.fin();},{once:true});
import('/web/js/lib/Atras.js').then(m=>{CZ=m.CZ1;});
Promise.all([E.go(),LD()]).then(()=>{
  if(FI)return;
  UW=E.S.SL_MW(E.P,E.N,DR);AM();VR();D1();
  if(localStorage.getItem('UBI')==='1'&&!E.my)UB(1);
}).catch(()=>{if(!FI)SY('Error de conexion');});
}();
</script>

<h2>Como funciona</h2>

<p>🟢 El que ofrece toca <b>Estoy libre</b> y aparece en el mapa mientras tenga la pagina abierta. 💬 El que necesita le escribe por <b>Secret Chat</b> y ahi arreglan el precio. 📍 En ese chat, el boton de ubicacion manda el punto exacto solo a esa persona.</p>

<p>⭐ Guarda a tus choferes de confianza para ver cuando estan libres.</p>

<a href="web/paginas/apps.html" class="back-button">← Volver a Aplicaciones</a>
