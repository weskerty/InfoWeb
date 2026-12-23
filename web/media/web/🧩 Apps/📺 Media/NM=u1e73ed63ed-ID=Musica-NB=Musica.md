<div class="MU1">
<style>
.MU1{text-align:center;max-width:760px;margin:0 auto}
.MU1 [hidden]{display:none!important}
#MU_P{display:flex;gap:14px;align-items:center;text-align:left;margin:0 0 12px;padding:12px;border-radius:var(--r-md);background:rgba(var(--W1),.05);border:1px solid rgba(var(--W1),.09)}
#MU_C{width:96px;height:96px;flex:none;border-radius:12px;background:rgba(var(--W1),.08);display:flex;align-items:center;justify-content:center;font-size:2.6rem;overflow:hidden}
#MU_C img,.MU_Q img{width:100%;height:100%;object-fit:cover;margin:0;border-radius:0}
#MU_I{flex:1;min-width:0}
#MU_T,#MU_A{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
#MU_T{font-weight:600}
#MU_A,.MU_Z,.MU1 .MU_X,.MU_N span{color:var(--RD_MF)}
#MU_A{font-size:.85rem}
#MU_R{width:100%;margin:6px 0 0}
.MU_Z{display:flex;justify-content:space-between;font-size:.75rem}
.MU_B{display:flex;gap:6px;justify-content:center;flex-wrap:wrap;margin:4px 0 0}
.MU_B button{min-width:44px;min-height:40px;padding:0 8px}
.MU_T{display:flex;gap:8px;margin:0 0 10px;flex-wrap:wrap;justify-content:center;align-items:center}
.MU_T input{flex:1;min-width:0;margin:0}
#MU_VW{scroll-margin-top:76px}
.MU1 ul{list-style:none;padding:0;margin:0;text-align:left}
.MU1 li::before{content:none}
#MU_L li{display:flex;gap:10px;align-items:center;padding:6px 4px;border-bottom:1px solid rgba(var(--W1),.08);cursor:pointer}
#MU_L li.on{background:rgba(var(--W1),.1)}
.MU_Q{width:44px;height:44px;flex:none;border-radius:8px;background:rgba(var(--W1),.08);display:flex;align-items:center;justify-content:center;overflow:hidden}
.MU_N{flex:1;min-width:0}
.MU_N b,.MU_N span{display:block;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.MU_N b{font-weight:600;font-size:.9rem}
.MU_N span{font-size:.78rem}
.MU_D{flex:none;min-width:36px;min-height:36px;padding:0}
@media(hover:hover){#MU_L li:not(:hover,:focus-within) .MU_D{opacity:0}}
@media(hover:none){.MU_D{display:none}}
.MU1 .MU_X{font-size:.85rem;margin:8px 0}
.MU1 dialog{width:min(520px,calc(100vw - 24px))}
#MU_K li{display:flex;justify-content:space-between;align-items:center;gap:8px;padding:4px 0;overflow-wrap:anywhere}
@media(orientation:landscape) and (min-width:760px){
.MU1{max-width:1100px}
.MU_G{display:grid;grid-template-columns:300px minmax(0,1fr);gap:16px;align-items:start}
#MU_P{position:sticky;top:76px;flex-direction:column;align-items:stretch;text-align:center;margin:0}
#MU_C{width:100%;height:auto;aspect-ratio:1;font-size:6rem}
}
</style>
<h2 class="NB_TT">🎧 Musica</h2>
<div class="MU_G">
<div id="MU_P">
<div id="MU_C">🎧</div>
<div id="MU_I"><div id="MU_T">Elegi una cancion</div><div id="MU_A"></div>
<input type="range" id="MU_R" min="0" max="1" step="1" value="0" aria-label="Posicion">
<div class="MU_Z"><span id="MU_Z1">0:00</span><span id="MU_Z2">0:00</span></div>
<div class="MU_B"><button id="MU_BB" aria-label="Anterior">⏮️</button><button id="MU_BP" aria-label="Reproducir o pausar">▶️</button><button id="MU_BN" aria-label="Siguiente">⏭️</button></div>
<div class="MU_B"><button id="MU_BS" aria-label="Aleatorio" aria-pressed="false">🔀</button><button id="MU_BR" aria-label="Repetir" aria-pressed="false">🔁</button><button id="MU_BT" aria-label="Apagar en" aria-pressed="false">⏲️</button><button id="MU_BD" aria-label="Borrar esta cancion" hidden>🗑️</button></div>
</div>
</div>
<div>
<div class="MU_T"><input type="search" id="MU_Q" placeholder="Buscar" aria-label="Buscar" autocomplete="off"><button id="MU_O" hidden>📂 Elegir carpeta</button><button id="MU_W" hidden></button></div>
<div class="MU_T" id="MU_VW"><button data-v="c">🎵 Canciones</button><button data-v="a">🎤 Artistas</button><button data-v="b">💿 Albumes</button><select id="MU_S" aria-label="Ordenar"><option value="r">Recientes</option><option value="t">Titulo</option><option value="a">Artista</option><option value="b">Album</option></select></div>
<div class="MU_T" id="MU_FL" hidden><button id="MU_FX"></button></div>
<p class="MU_X" id="MU_E" role="status"></p>
<p class="MU_X" id="MU_V" hidden>No hay musica todavia. Baja canciones con <a href="#web/🧩 Apps/📺 Media/NM=u1e73ed63ed-ID=DLA-NB=Descarga Todo.html">⬇️ Descarga Todo</a>.</p>
<ul id="MU_L"></ul>
</div>
</div>
<input type="file" id="MU_F" accept="audio/*,.mp3,.m4a,.opus,.ogg,.flac,.wav" multiple hidden>
<dialog class="DX1" id="MU_K"><button data-x="1" aria-label="Cerrar">✕</button>
<h3>📁 Carpetas</h3>
<ul id="MU_KL"></ul>
<div class="MU_T" id="MU_KS"></div>
<div class="MU_T"><input type="text" id="MU_KI" placeholder="Ruta de otra carpeta" autocomplete="off" aria-label="Ruta de otra carpeta"><button id="MU_KA" aria-label="Agregar">➕</button></div>
<p class="MU_X" id="MU_KE" role="status"></p>
</dialog>
<dialog class="DX1" id="MU_H"><button data-x="1" aria-label="Cerrar">✕</button>
<h3>⏲️ Apagar en</h3>
<div class="MU_T" id="MU_HL"></div>
</dialog>
</div>

<script>
(()=>{
const $=i=>document.getElementById(i),AP=JSON.parse(window.__APP?.cfg()||'{}');
const el=(t,o,...c)=>{const e=document.createElement(t);for(const k in o)k==='class'?e.className=o[k]:e[k]=o[k];e.append(...c);return e};
const tm=s=>{s=Math.max(0,Math.round(s||0));return Math.floor(s/60)+':'+String(s%60).padStart(2,'0')};
const NA=!!(AP.mu&&AP.rt),PCM=!NA&&!!(AP.pc&&AP.rt),WEB=!NA&&!PCM,DEL=!WEB&&!!AP.cf,MSG=m=>{$('MU_E').textContent=m};
const G=window.MU1??={a:new Audio(),q:[],i:-1,g:0,u:'',vw:'c',te:0},A=G.a;
let L=G.L||[],V=[],GONE=0,PT=0,NS={},CQ=[],CT=0,AZ;
import('/web/js/lib/Atras.js').then(m=>{AZ=m.CZ1},()=>{});
const DO=d=>{d.showModal();const q=AZ?.(()=>d.close());d.onclose=()=>q?.()};
const RPV=()=>+localStorage.MU4||0;
const CO=new Intl.Collator('es',{sensitivity:'base',numeric:true}),SK={t:x=>x.t,a:x=>x.a+'\n'+x.b+'\n'+x.t,b:x=>x.b+'\n'+x.t};
const run=async(q,l)=>{await window.__AP1;let r,m='';const c=window.CA1('Musica','mu',q,o=>{if('r' in o)r=o.r;else if(o.e)m=o.e;else l?.(o)});const x=await c.fin;if(r===undefined)throw new Error(m||'codigo '+x);return r};
const OP=o=>window.OP1('u',JSON.stringify(o)).then(r=>{try{NS=JSON.parse(r)}catch{}MK()}).catch(e=>MSG('⚠️ Error Musica: '+e.message));
const SB=x=>[x.a,x.d?tm(x.d):''].filter(Boolean).join(' · ');
const CI=(x,u)=>{if(!u)return;x.i=u;if(x._q?.isConnected)x._q.replaceChildren(el('img',{src:u,alt:''}));if(x.p===G.cp)$('MU_C').replaceChildren(el('img',{src:u,alt:''}))};
const CB=async()=>{
  const q=CQ.splice(0,24);if(!q.length)return;
  try{await run({o:'c',p:q.map(x=>x.p)},o=>{if('i' in o)CI(q[o.i],o.b&&'data:image/jpeg;base64,'+o.b)})}catch{}
  if(CQ.length&&!GONE)CB();
};
const IO=new IntersectionObserver(es=>{for(const e of es)if(e.isIntersecting){IO.unobserve(e.target);CQ.push(e.target._x)}clearTimeout(CT);CT=setTimeout(CB,150)});
const NL=()=>NA&&window.OP1('u',JSON.stringify({l:L.slice(0,3000).map(({p,t,a,b})=>({p,t,a,b}))})).catch(()=>{});
const RO=(x,f,t,s,d)=>{
  x._q=el('div',{class:'MU_Q',textContent:'🎵'});
  const li=el('li',{onclick:f},x._q,el('div',{class:'MU_N'},el('b',{textContent:t}),el('span',{textContent:s})),d||'');
  li._x=x;
  if(x.i)CI(x,x.i);else if(x.c&&!WEB)IO.observe(li);
  return li;
};
const RW=()=>{
  const f=$('MU_Q').value.trim().toLowerCase(),U=$('MU_L'),F=document.createDocumentFragment(),s=localStorage.MU3||'r',fl=G.fl,k=fl?'c':G.vw;
  V=L.filter(x=>(!fl||x[fl.k]===fl.v)&&(!f||(x.t+' '+x.a+' '+x.b).toLowerCase().includes(f)));
  if(SK[s])V.sort((a,b)=>CO.compare(SK[s](a),SK[s](b)));
  IO.disconnect();U.replaceChildren();
  $('MU_S').value=s;
  for(const b of $('MU_VW').querySelectorAll('button'))b.setAttribute('aria-pressed',b.dataset.v===G.vw);
  $('MU_FL').hidden=!fl;
  if(fl)$('MU_FX').textContent=(fl.k==='a'?'🎤 ':'💿 ')+(fl.v||(fl.k==='a'?'Sin artista':'Sin album'))+'  ✕';
  let n;
  if(k==='c'){
    n=V.length;
    V.slice(0,500).forEach((x,i)=>F.append(x._li=RO(x,()=>PL(V,i),x.t,SB(x),DEL&&el('button',{class:'RD_B1 MU_D',textContent:'🗑️',ariaLabel:'Borrar',onclick:e=>{e.stopPropagation();RM(x)}}))));
  }else{
    const M=new Map();
    for(const x of V){const v=x[k]||'';M.has(v)?M.get(v).push(x):M.set(v,[x])}
    n=M.size;
    [...M].sort((a,b)=>CO.compare(a[0],b[0])).slice(0,500).forEach(([v,l])=>{
      const li=RO(l.find(y=>y.i||y.c)||l[0],()=>{G.fl={k,v};RW();$('MU_VW').scrollIntoView({block:'nearest'})},v||(k==='a'?'Sin artista':'Sin album'),l.length+(l.length>1?' canciones':' cancion')+(k==='b'&&l[0].a?' · '+l[0].a:''));
      li._g=1;F.append(li);
    });
  }
  U.append(F);
  $('MU_V').hidden=!!L.length||!G.ld;
  MSG(L.length?n+(k==='c'?' cancion':k==='a'?' artista':' album')+(n===1?'':k==='a'?'s':'es')+(n>500?' (se ven 500, usa Buscar)':''):'');
  G.cp=null;MK();
};
const UP=x=>{if(!x._li?.isConnected)return;x._li.querySelector('b').textContent=x.t;x._li.querySelector('span').textContent=SB(x);if(x.i)CI(x,x.i)};
const MX=()=>{const s=G.q[G.i]||{};return NA?NS:{p:s.p,t:s.t,a:s.a,r:!A.paused&&!!A.src,c:A.currentTime,d:A.duration,rp:RPV(),tm:G.te>0?(G.te-Date.now())/1e3:G.te}};
const BC=async p=>{
  const x=L.find(y=>y.p===p),S=u=>{if(G.cp!==p)return;$('MU_C').replaceChildren(el('img',{src:u,alt:''}));if(!NA&&navigator.mediaSession?.metadata)navigator.mediaSession.metadata.artwork=[{src:u}]};
  $('MU_C').replaceChildren(x?.i?el('img',{src:x.i,alt:''}):'🎧');
  if(!p||x&&!x.c&&!x.f)return;
  if(WEB){const g=x?.f&&await TG(x.f);if(g?.c){const u=await TH(g.c,320);if(u)S(u)}return}
  try{await run({o:'c',p:[p],g:1},o=>{if(o.b)S('data:image/jpeg;base64,'+o.b)})}catch{}
};
const MK=()=>{
  if(GONE)return;
  const s=MX(),R=$('MU_R'),r=RPV(),t=s.tm||0;
  $('MU_T').textContent=s.t||(s.p?s.p.split(/[\\/]/).pop():'Elegi una cancion');
  $('MU_A').textContent=s.a||'';
  $('MU_BP').textContent=s.r?'⏸️':'▶️';
  R.max=Math.max(1,Math.round(s.d||0));if(!R._d)R.value=Math.round(s.c||0);
  $('MU_Z1').textContent=tm(R._d?R.value:s.c);$('MU_Z2').textContent=tm(s.d);
  $('MU_BS').setAttribute('aria-pressed',localStorage.MU2==='1');
  $('MU_BR').textContent=r===2?'🔂':'🔁';$('MU_BR').setAttribute('aria-pressed',r>0);
  $('MU_BT').textContent=t>0?'⏲️ '+Math.ceil(t/60)+' min':t<0?'⏲️ 🎵':'⏲️';$('MU_BT').setAttribute('aria-pressed',t!==0);
  $('MU_BR').hidden=$('MU_BT').hidden=NA&&!('rp' in NS);
  $('MU_BD').hidden=!DEL||!s.p;
  if(s.p!==G.cp){G.cp=s.p;for(const l of $('MU_L').children)l.classList.toggle('on',!l._g&&l._x.p===s.p);BC(s.p)}
};
const NXI=()=>RPV()===1&&G.i+1>=G.q.length?0:G.i+1;
const MS=x=>{
  if(!('mediaSession' in navigator))return;
  navigator.mediaSession.metadata=new MediaMetadata({title:x.t,artist:x.a||'',album:x.b||'',artwork:x.i?[{src:x.i}]:[]});
  for(const[a,f]of[['play',()=>A.play()],['pause',()=>A.pause()],['previoustrack',PV],['nexttrack',()=>PI(NXI())],['seekto',e=>{A.currentTime=e.seekTime}]])try{navigator.mediaSession.setActionHandler(a,f)}catch{}
};
const PI=async(k,n=0)=>{
  const x=G.q[k];
  if(!x){A.pause();return MK()}
  G.i=k;const g=++G.g;
  MS(x);MK();
  try{
    let u;
    if(x.f)u=URL.createObjectURL(x.f);
    else{const P=[],m=await run({o:'b',p:x.p},o=>{if(o.c)P.push(Uint8Array.from(atob(o.c),c=>c.charCodeAt(0)))});if(g!==G.g)return;u=URL.createObjectURL(new Blob(P,{type:m.m}))}
    if(G.u)URL.revokeObjectURL(G.u);
    G.u=u;A.src=u;await A.play();
  }catch(e){if(g===G.g){if(n<5&&k+1<G.q.length)return PI(k+1,n+1);MSG('⚠️ Error Musica: '+e.message)}}
  MK();
};
const PV=()=>{if(A.currentTime>3||G.i<1)A.currentTime=0;else PI(G.i-1)};
const PL=(q,i)=>{
  const s=localStorage.MU2==='1';
  if(NA)return OP({q:q.map(({p,t,a,b})=>({p,t,a,b})),i,s:s?1:0,rp:RPV()});
  const o=q.slice();let k=i;
  if(s){const f=o.splice(i,1);for(let j=o.length-1;j>0;j--){const r=Math.random()*(j+1)|0;[o[j],o[r]]=[o[r],o[j]]}o.unshift(...f);k=0}
  G.q=o;PI(k);
};
const TZ=s=>{
  if(NA)return OP({tm:s});
  clearTimeout(G.th);G.te=s>0?Date.now()+s*1e3:s;
  if(s>0)G.th=setTimeout(()=>{G.te=0;A.pause();MK()},s*1e3);
  MK();
};
const RM=async x=>{
  if(!x?.p)return;
  try{await run({o:'x',p:x.p})}catch(e){if(e.message!=='cancelado')MSG('⚠️ Error Musica: '+e.message);return}
  L=G.L=L.filter(y=>y.p!==x.p);
  if(NA){NL();if(NS.p===x.p)OP(NS.r?{c:'n'}:{c:'x'})}
  else{
    const k=G.q.findIndex(y=>y.p===x.p);
    if(k>-1){G.q.splice(k,1);if(k<G.i)G.i--;else if(k===G.i){if(A.paused){A.removeAttribute('src');A.load();URL.revokeObjectURL(G.u);G.u='';G.i=-1}else PI(k)}}
  }
  RW();
};
A.onended=()=>{if(G.te<0){G.te=0;return MK()}if(RPV()===2){A.currentTime=0;A.play()}else PI(NXI())};
A.ontimeupdate=A.onplay=A.onpause=A.ondurationchange=MK;
const NP=async()=>{
  if(GONE)return;
  if(!document.hidden)try{NS=JSON.parse(await window.OP1('u','{}'))}catch{}
  MK();PT=setTimeout(NP,1000);
};
const LA=async()=>{
  MSG('Buscando canciones');
  if(NA&&AP.os!=='ios'&&!G.pm){G.pm=1;await window.__AP1;await window.OP1('u','{"pm":1}').catch(()=>{})}
  try{
    L=await run({o:'l'},o=>{if(o.p)MSG('Leyendo '+o.p[0]+' de '+o.p[1])});
    G.L=L;G.ld=1;RW();NL();
  }catch(e){MSG('⚠️ Error Musica: '+e.message)}
};

const TL=new TextDecoder('latin1'),T8=new TextDecoder(),T16=new TextDecoder('utf-16le'),T16B=new TextDecoder('utf-16be');
const RD=async(f,a,b)=>new Uint8Array(await f.slice(a,b).arrayBuffer());
const TS=(u,e)=>(e===0?TL:e===3?T8:e===2||u[0]===0xfe?T16B:T16).decode(e===1&&u[0]===0xfe?u.subarray(2):u).replace(/\0+$/,'');
const U32=(u,i)=>(u[i]<<24>>>0)+(u[i+1]<<16|u[i+2]<<8|u[i+3]);
const ID3=async f=>{
  const h=await RD(f,0,10),v=h[3],u=await RD(f,10,Math.min((h[6]<<21|h[7]<<14|h[8]<<7|h[9])+10,8<<20)),o={},n=v===2?3:4,hd=v===2?6:10;
  let i=h[5]&64?(v===4?(u[0]<<21|u[1]<<14|u[2]<<7|u[3]):U32(u,0)+4):0;
  while(i+hd<u.length){
    const id=TL.decode(u.subarray(i,i+n));if(!/^[A-Z0-9]+$/.test(id))break;
    const s=v===2?(u[i+3]<<16|u[i+4]<<8|u[i+5]):v===4?(u[i+4]<<21|u[i+5]<<14|u[i+6]<<7|u[i+7]):U32(u,i+4),d=u.subarray(i+hd,i+hd+s),k={TIT2:'t',TT2:'t',TPE1:'a',TP1:'a',TALB:'b',TAL:'b'}[id];
    i+=hd+s;
    if(k&&d.length&&!o[k])o[k]=TS(d.subarray(1),d[0]);
    else if((id==='APIC'||id==='PIC')&&!o.c&&d.length>4){
      let j,m;
      if(id==='PIC'){m='image/'+TL.decode(d.subarray(1,4)).toLowerCase().replace('jpg','jpeg');j=5}
      else{j=d.indexOf(0,1);m=TL.decode(d.subarray(1,j));j+=2}
      if(d[0]===1||d[0]===2){while(j+1<d.length&&(d[j]||d[j+1]))j+=2;j+=2}else{while(j<d.length&&d[j])j++;j++}
      o.c=new Blob([d.subarray(j)],{type:/\//.test(m)?m:'image/jpeg'});
    }
  }
  return o;
};
const AT=(u,a,b,f)=>{for(let i=a;i+8<=b;){const s=U32(u,i);if(s<8||i+s>b)break;f(TL.decode(u.subarray(i+4,i+8)),i+8,i+s);i+=s}};
const MP4=async f=>{
  const o={};
  for(let p=0;p+8<=f.size;){
    const h=await RD(f,p,p+16),t=TL.decode(h.subarray(4,8));let s=U32(h,0),hd=8;
    if(s===1){s=U32(h,8)*4294967296+U32(h,12);hd=16}else if(s===0)s=f.size-p;
    if(s<8)break;
    if(t==='moov'){
      const u=await RD(f,p+hd,p+Math.min(s,24<<20));
      AT(u,0,u.length,(t,a,b)=>t==='udta'&&AT(u,a,b,(t,a,b)=>t==='meta'&&AT(u,a+4,b,(t,a,b)=>t==='ilst'&&AT(u,a,b,(t,a,b)=>{const k={'©nam':'t','©ART':'a','©alb':'b',covr:'c'}[t];k&&AT(u,a,b,(d,x,y)=>{if(d!=='data'||o[k])return;const w=u.subarray(x+8,y);o[k]=k==='c'?new Blob([w],{type:u[x+3]===14?'image/png':'image/jpeg'}):T8.decode(w)})}))));
      break;
    }
    p+=s;
  }
  return o;
};
const FP=u=>{const d=new DataView(u.buffer,u.byteOffset,u.byteLength),ml=d.getUint32(4),m=TL.decode(u.subarray(8,8+ml));let i=8+ml;i+=4+d.getUint32(i)+16;return new Blob([u.subarray(i+4,i+4+d.getUint32(i))],{type:m||'image/jpeg'})};
const VC=(u,o)=>{
  const d=new DataView(u.buffer,u.byteOffset,u.byteLength);let i=4+d.getUint32(0,true);const n=d.getUint32(i,true);i+=4;
  for(let k=0;k<n&&i+4<=u.length;k++){
    const l=d.getUint32(i,true),s=T8.decode(u.subarray(i+4,i+4+l)),e=s.indexOf('='),K=s.slice(0,e).toUpperCase(),w=s.slice(e+1),m={TITLE:'t',ARTIST:'a',ALBUM:'b'}[K];
    i+=4+l;
    if(m&&!o[m])o[m]=w;else if(K==='METADATA_BLOCK_PICTURE'&&!o.c)try{o.c=FP(Uint8Array.from(atob(w),c=>c.charCodeAt(0)))}catch{}
  }
};
const FLC=async f=>{
  const o={};
  for(let p=4,k=0;k<64;k++){
    const h=await RD(f,p,p+4);if(h.length<4)break;
    const t=h[0]&127,l=h[1]<<16|h[2]<<8|h[3];
    if(t===4)VC(await RD(f,p+4,p+4+l),o);else if(t===6&&!o.c)o.c=FP(await RD(f,p+4,p+4+l));
    p+=4+l;if(h[0]&128)break;
  }
  return o;
};
const OGG=async f=>{
  const u=await RD(f,0,Math.min(f.size,2<<20)),P=[],o={};let i=0,pk=[];
  while(i+27<=u.length&&P.length<2&&TL.decode(u.subarray(i,i+4))==='OggS'){
    const n=u[i+26];let j=i+27+n;
    for(const s of u.subarray(i+27,i+27+n)){pk.push(u.subarray(j,j+s));j+=s;if(s<255){const t=new Uint8Array(pk.reduce((a,x)=>a+x.length,0));let q=0;for(const x of pk){t.set(x,q);q+=x.length}P.push(t);pk=[]}}
    i=j;
  }
  const c=P[1];
  if(c&&TL.decode(c.subarray(0,8))==='OpusTags')VC(c.subarray(8),o);else if(c&&TL.decode(c.subarray(1,7))==='vorbis')VC(c.subarray(7),o);
  return o;
};
const TG=async f=>{try{const h=TL.decode(await RD(f,0,12));return h.startsWith('ID3')?await ID3(f):h.startsWith('fLaC')?await FLC(f):h.startsWith('OggS')?await OGG(f):h.slice(4,8)==='ftyp'?await MP4(f):{}}catch{return{}}};
const TH=async(b,z=160)=>{try{const i=await createImageBitmap(b),k=z/Math.min(i.width,i.height),c=document.createElement('canvas');c.width=c.height=z;c.getContext('2d').drawImage(i,(z-i.width*k)/2,(z-i.height*k)/2,i.width*k,i.height*k);i.close();return c.toDataURL('image/jpeg',.8)}catch{return''}};
const WX=/\.(mp3|m4a|opus|ogg|oga|flac|wav|aac)$/i;
const WD=async(h,o=[])=>{for await(const e of h.values()){if(e.kind==='file'){if(WX.test(e.name))o.push(await e.getFile())}else if(!e.name.startsWith('.'))await WD(e,o)}return o};
const WL=async fs=>{
  L=G.L=fs.filter(f=>WX.test(f.name)).sort((a,b)=>b.lastModified-a.lastModified).map(f=>({f,p:f.name+'|'+f.size+'|'+f.lastModified,t:f.name.replace(/\.[^.]+$/,''),a:'',b:'',d:0}));
  G.ld=1;RW();
  let k=0;
  const W=async()=>{while(k<L.length&&!GONE){const x=L[k++],g=await TG(x.f);if(g.t)x.t=g.t;x.a=g.a||'';x.b=g.b||'';if(g.c)x.i=await TH(g.c);UP(x);if(x.p===G.cp)BC(x.p)}};
  await Promise.all([W(),W()]);
};
const DB=()=>new Promise((ok,no)=>{const r=indexedDB.open('MU1',1);r.onupgradeneeded=()=>r.result.createObjectStore('h');r.onsuccess=()=>ok(r.result);r.onerror=()=>no(r.error)});
const HG=async()=>{const d=await DB();return new Promise(ok=>{const r=d.transaction('h').objectStore('h').get('d');r.onsuccess=()=>ok(r.result);r.onerror=()=>ok()})};
const HS=async h=>{const d=await DB();d.transaction('h','readwrite').objectStore('h').put(h,'d')};
const WO=async h=>{G.h=h;$('MU_W').hidden=true;MSG('Buscando canciones');try{await WL(await WD(h))}catch(e){MSG('⚠️ Error Musica: '+e.message)}};

const KL=r=>{
  $('MU_KL').replaceChildren(el('li',{},el('span',{textContent:'📥 '+r.dl})),...r.d.map(d=>el('li',{},el('span',{textContent:'📁 '+d}),el('button',{textContent:'🗑️',ariaLabel:'Quitar',onclick:()=>KC({a:'-',d})}))));
  $('MU_KS').replaceChildren(...r.s.map(d=>el('button',{textContent:'➕ '+d.split(/[\\/]/).pop(),title:d,onclick:()=>KC({a:'+',d})})));
};
const KC=async(o={})=>{
  $('MU_KE').textContent='...';
  try{KL(await run({o:'k',...o}));$('MU_KE').textContent='';if(o.a){$('MU_KI').value='';LA()}}catch(e){$('MU_KE').textContent='⚠️ '+e.message}
};

$('MU_BP').onclick=()=>NA?(NS.n?OP({c:'t'}):PL(V,0)):!A.src?V.length&&PL(V,0):A.paused?A.play():A.pause();
$('MU_BN').onclick=()=>NA?OP({c:'n'}):PI(NXI());
$('MU_BB').onclick=()=>NA?OP({c:'b'}):PV();
$('MU_BS').onclick=()=>{localStorage.MU2=localStorage.MU2==='1'?'0':'1';MK()};
$('MU_BR').onclick=()=>{const r=(RPV()+1)%3;localStorage.MU4=r;if(NA)OP({rp:r});MK()};
$('MU_BT').onclick=()=>DO($('MU_H'));
$('MU_BD').onclick=()=>RM({p:MX().p});
$('MU_HL').append(...[[15,'15 min'],[30,'30 min'],[45,'45 min'],[60,'1 hora'],[90,'1 h 30 min'],[-1,'Al terminar la cancion'],[0,'Sin temporizador']].map(([m,t])=>el('button',{textContent:t,onclick:()=>{TZ(m>0?m*60:m);$('MU_H').close()}})));
for(const d of[$('MU_K'),$('MU_H')])d.querySelector('[data-x]').onclick=()=>d.close();
$('MU_VW').onclick=e=>{const v=e.target.closest('button')?.dataset.v;if(v){G.vw=v;G.fl=null;RW()}};
$('MU_S').onchange=()=>{localStorage.MU3=$('MU_S').value;RW()};
$('MU_FX').onclick=()=>{G.fl=null;RW()};
$('MU_R').oninput=()=>{$('MU_R')._d=1;MK()};
$('MU_R').onchange=()=>{const v=+$('MU_R').value;$('MU_R')._d=0;NA?OP({k:v}):A.currentTime=v};
{let t=0;$('MU_Q').oninput=()=>{clearTimeout(t);t=setTimeout(RW,150)}}
document.addEventListener('contentUnload',()=>{GONE=1;clearTimeout(PT);IO.disconnect()},{once:true});

if(WEB){
  $('MU_O').hidden=false;
  $('MU_F').onchange=()=>WL([...$('MU_F').files]);
  if(!window.showDirectoryPicker){$('MU_O').textContent='🎵 Elegir canciones';$('MU_O').onclick=()=>$('MU_F').click()}
  else{
    $('MU_O').onclick=async()=>{const h=await showDirectoryPicker({id:'mu',mode:'read'}).catch(()=>0);if(h){HS(h).catch(()=>{});WO(h)}};
    if(!G.L)HG().then(async h=>{
      if(!h||GONE)return;
      if(await h.queryPermission({mode:'read'})==='granted')return WO(h);
      $('MU_W').textContent='▶️ Abrir '+h.name;$('MU_W').hidden=false;
      $('MU_W').onclick=async()=>{if(await h.requestPermission({mode:'read'})==='granted')WO(h)};
    }).catch(()=>{});
  }
  if(G.L)RW();else MSG('Elegi la carpeta con tu musica');
}else{
  if(G.L)RW();
  LA();
  if(NA)window.__AP1.then(()=>OP({rp:RPV()})).then(NP);
  if(AP.os!=='ios'){
    const D=$('MU_K');
    $('MU_KA').onclick=()=>{const d=$('MU_KI').value.trim();if(d)KC({a:'+',d})};
    $('content').prepend(el('button',{class:'_nb r',textContent:'⚙️',ariaLabel:'Carpetas',onclick:()=>{DO(D);KC()}}));
  }
}
MK();
})();
</script>

<script type="text/python" id="mu">
import sys, os, json, base64, hashlib, subprocess as sp
from concurrent.futures import ThreadPoolExecutor

H = os.environ.get('HOME', '.')
X = ('.mp3', '.m4a', '.opus', '.ogg', '.oga', '.flac', '.wav', '.aac')
MT = {'.mp3': 'audio/mpeg', '.m4a': 'audio/mp4', '.aac': 'audio/aac', '.opus': 'audio/ogg', '.ogg': 'audio/ogg', '.oga': 'audio/ogg', '.flac': 'audio/flac', '.wav': 'audio/wav'}
B = os.environ.get('CA_BIN', '')
FF, FQ = (os.path.join(B, x) if B else x for x in ('ffmpeg', 'ffprobe'))
AN = bool(os.environ.get('ANDROID_ROOT'))
IO = sys.platform == 'ios'
PC = not AN and not IO
DL = os.environ.get('CA_DL') or ('/storage/emulated/0/Download/CheAgana' if AN else os.path.join(os.environ.get('USERPROFILE') or os.path.expanduser('~'), 'Downloads', 'CheAgana'))
MD = os.path.join(H, 'mu')
os.makedirs(MD + '/c', exist_ok=True)


def TX(**k):
    sys.stdout.write(json.dumps(k, ensure_ascii=False) + '\n')
    sys.stdout.flush()


def RJ(f, d):
    try:
        with open(f, encoding='utf-8') as x:
            return json.load(x)
    except (OSError, ValueError):
        return d


def WJ(f, v):
    with open(f + '.t', 'w', encoding='utf-8') as x:
        json.dump(v, x, ensure_ascii=False)
    os.replace(f + '.t', f)


def NC(p):
    return os.path.normcase(os.path.realpath(p))


def DS():
    return [DL] + [x for x in RJ(MD + '/d.json', []) if isinstance(x, str)]


def OK(p):
    n = NC(p)
    return n.endswith(X) and os.path.isfile(p) and any(n.startswith(NC(d) + os.sep) for d in DS())


def CF(t):
    k = os.urandom(16).hex()
    TX(cf=[t, k])
    for l in sys.stdin:
        l = l.strip()
        if l.startswith(k):
            return l[len(k):] == '1'
    return False


def PR(p):
    try:
        j = json.loads(sp.run([FQ, '-v', 'error', '-show_entries', 'format=duration:format_tags=title,artist,album:stream=codec_type:stream_tags=title,artist,album', '-of', 'json', p], stdout=sp.PIPE, stderr=sp.DEVNULL, timeout=40).stdout or b'{}')
    except Exception:
        return None
    f = j.get('format') or {}
    s = j.get('streams') or []
    t = {}
    for x in [f] + [y for y in s if y.get('codec_type') == 'audio']:
        for k, v in (x.get('tags') or {}).items():
            t.setdefault(k.lower(), v)
    try:
        d = float(f.get('duration') or 0)
    except ValueError:
        d = 0
    return [t.get('title', ''), t.get('artist', ''), t.get('album', ''), round(d), int(any(y.get('codec_type') == 'video' for y in s))]


def LS(q):
    C = RJ(MD + '/i.json', {})
    F = {}
    for d in DS():
        for r, ds, fs in os.walk(d):
            ds[:] = [x for x in ds if not x.startswith('.')]
            for n in fs:
                if n.lower().endswith(X) and not n.startswith('.'):
                    p = os.path.join(r, n)
                    try:
                        st = os.stat(p)
                    except OSError:
                        continue
                    if st.st_size > 0:
                        F[p] = (f'{st.st_size}:{int(st.st_mtime)}', st.st_mtime)
    P = [p for p, v in F.items() if (C.get(p) or [None])[0] != v[0]]
    N = {}

    def W(p):
        r = PR(p)
        N[p] = [F[p][0] if r else ''] + (r or ['', '', '', 0, 0])

    with ThreadPoolExecutor(1 if IO else 3) as e:
        for k, _ in enumerate(e.map(W, P), 1):
            if k % 5 == 0:
                TX(p=[k, len(P)])
    C = {p: N.get(p) or C[p] for p in F}
    WJ(MD + '/i.json', C)
    L = []
    for p in sorted(F, key=lambda x: -F[x][1]):
        _, t, a, b, d, c = C[p]
        if 0 < d < 30:
            continue
        L.append({'p': p, 't': t or os.path.splitext(os.path.basename(p))[0], 'a': a, 'b': b, 'd': d, 'c': c})
    return L


def CP(p, st, z):
    return f"{MD}/c/{hashlib.sha1(f'{p}|{st.st_size}|{st.st_mtime}|{z}'.encode()).hexdigest()[:24]}.jpg"


def CV(p, z):
    if not OK(p):
        return ''
    f = CP(p, os.stat(p), z)
    if not os.path.exists(f):
        t = f[:-4] + '.t.jpg'
        try:
            r = sp.run([FF, '-v', 'error', '-nostdin', '-y', '-i', p, '-an', '-map', '0:v:0', '-frames:v', '1', '-vf', f'scale={z}:{z}:force_original_aspect_ratio=increase,crop={z}:{z}', '-q:v', '4', '-update', '1', t], stdout=sp.DEVNULL, stderr=sp.DEVNULL, timeout=40).returncode
        except Exception:
            r = 1
        if r or not os.path.exists(t):
            open(f, 'wb').close()
        else:
            os.replace(t, f)
    with open(f, 'rb') as x:
        return base64.b64encode(x.read()).decode()


def BY(p):
    if not PC or not OK(p):
        raise Exception('archivo')
    with open(p, 'rb') as f:
        while True:
            c = f.read(393216)
            if not c:
                break
            TX(c=base64.b64encode(c).decode())
    return {'m': MT.get(os.path.splitext(p)[1].lower(), 'audio/mpeg')}


def RM(p):
    if not OK(p):
        raise Exception('archivo')
    if not CF(f'Borrar esta cancion?\n\n{os.path.basename(p)}'):
        raise Exception('cancelado')
    st = os.stat(p)
    try:
        os.remove(p)
    except OSError:
        raise Exception('no se pudo borrar, borrala desde Archivos')
    for z in (112, 320):
        try:
            os.remove(CP(p, st, z))
        except OSError:
            pass
    return 1


def SG():
    u = os.path.dirname(os.path.dirname(DL))
    L = [os.path.dirname(DL)] + [os.path.join(u, x) for x in ('Music', 'Música', 'Musica')] + ['/storage/emulated/0/Music']
    return [] if IO else list(dict.fromkeys(x for x in L if os.path.isdir(x)))


def KD(q):
    L = [x for x in RJ(MD + '/d.json', []) if isinstance(x, str)]
    a, d = q.get('a'), os.path.abspath(q.get('d') or '.')
    if a == '-':
        L = [x for x in L if x != d]
    elif a == '+' and d not in L:
        if IO or not os.path.isdir(d):
            raise Exception('No existe esa carpeta')
        if PC and not CF(f'Usar esta carpeta en Musica?\n\n{d}'):
            raise Exception('cancelado')
        L.append(d)
    WJ(MD + '/d.json', L[:20])
    return {'d': L, 'dl': DL, 's': [x for x in SG() if x not in L and x != DL]}


def main():
    q = json.loads(sys.stdin.readline())
    o = q.get('o')
    try:
        if o == 'l':
            r = LS(q)
        elif o == 'c':
            P = (q.get('p') or [])[:40]
            with ThreadPoolExecutor(1 if IO else 3) as e:
                for i, b in enumerate(e.map(lambda p: CV(p, 320 if q.get('g') else 112), P)):
                    TX(i=i, b=b)
            r = 1
        elif o == 'b':
            r = BY(q.get('p') or '')
        elif o == 'x':
            r = RM(q.get('p') or '')
        elif o == 'k':
            r = KD(q)
        else:
            raise Exception('op')
        TX(r=r)
    except Exception as e:
        TX(e=str(e)[:200])


main()
</script>
