<style>
#chatw{--cw-r-sm:var(--r-sm,12px);--cw-h:clamp(280px,calc(100dvh - 300px),780px);display:flex;flex-direction:column;gap:10px}
#chatw *{box-sizing:border-box}

#cw-lb-h{display:flex;align-items:center;gap:10px;padding:14px 16px}
#cw-lb-h h2{flex:1;margin:0;border:none!important;font-size:1.05rem}
#cw-search{padding:0 10px 4px}
#cw-si{width:100%;max-width:none;margin:0}
.cw-ls{display:flex;flex-direction:column;gap:6px;padding:6px 10px 14px}
.cw-tt{padding:6px 16px 0;font-size:.72rem;color:rgba(255,255,255,.55);letter-spacing:.05em;text-transform:uppercase}
.cw-zb{display:flex;flex-wrap:wrap;gap:8px;padding:8px 10px 2px}
.cw-room{display:flex;align-items:center;gap:12px;padding:10px 12px;border-radius:var(--cw-r-sm);cursor:pointer;transition:background .15s;border:1px solid rgba(255,255,255,.08)}
.cw-room:hover{background:rgba(255,255,255,.06)}
.cw-room-ic{width:38px;height:38px;border-radius:50%;background:rgba(255,255,255,.07);display:flex;align-items:center;justify-content:center;font-size:1rem;flex-shrink:0}
.cw-room-tx{flex:1;min-width:0}
.cw-room-nm{font-size:.9rem;font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.cw-room-sb{font-size:.72rem;color:rgba(255,255,255,.55);margin-top:1px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.cw-room-rm{border:none;background:none;color:rgba(255,255,255,.4);font-size:.85rem;cursor:pointer;padding:8px;flex-shrink:0}
.cw-un{min-width:22px;height:22px;padding:0 6px;border-radius:11px;background:rgba(74,222,128,.85);color:#04210f;font-size:.72rem;font-weight:700;display:flex;align-items:center;justify-content:center;flex-shrink:0}
.cw-empty{text-align:center;padding:18px;color:rgba(255,255,255,.55);font-size:.85rem}
#cw-share-banner{display:none;margin:0 16px 8px;padding:9px 14px;border-radius:var(--cw-r-sm);background:rgba(var(--accent-rgb),.18);border:1px solid rgba(var(--accent-rgb),.35);font-size:.82rem;text-align:center}
#cw-share-prompt{display:none;align-items:center;gap:8px;padding:8px 12px;background:rgba(var(--accent-rgb),.15);border-bottom:1px solid rgba(255,255,255,.1)}
#cw-share-prompt-tx{flex:1;font-size:.8rem}

#cw-chat{display:none;flex-direction:column;overflow:hidden}
#cw-chat.on{display:flex}
#cw-lobby.hid{display:none}
#cw-ch-h{display:flex;align-items:center;gap:8px;padding:10px 12px;border-bottom:1px solid rgba(255,255,255,.1)}
#cw-ch-tx{flex:1;min-width:0}
#cw-ch-nm{font-size:.92rem;font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
#cw-ch-sb{font-size:.7rem;color:rgba(255,255,255,.55);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
#cw-msgs{overflow-y:auto;overscroll-behavior:contain;padding:12px 10px;display:flex;flex-direction:column;gap:6px;height:var(--cw-h)}
#cw-msgs.hid{display:none}
.cw-msg{display:flex;gap:8px;max-width:84%;align-items:flex-end}
.cw-msg.me{flex-direction:row-reverse;align-self:flex-end}
.cw-msg>div:last-child{min-width:0}
.cw-msg .cw-avi{width:24px;height:24px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:.55rem;font-weight:700;flex-shrink:0;overflow:hidden;color:#111}
.cw-msg-b{padding:8px 12px;border-radius:16px;font-size:.88rem;line-height:1.4;overflow-wrap:anywhere;white-space:pre-wrap;background:rgba(255,255,255,.06);cursor:pointer}
.cw-msg.me .cw-msg-b{background:rgba(var(--accent-rgb),.28);border-bottom-right-radius:4px}
.cw-msg:not(.me) .cw-msg-b{border-bottom-left-radius:4px}
.cw-msg-nm{font-size:.66rem;margin-bottom:2px;font-weight:600}
.cw-tg{opacity:.5;font-weight:400}
.cw-tm{font-size:.6rem;color:rgba(255,255,255,.45);margin-top:2px}
.cw-msg.me .cw-tm{text-align:right}
.cw-sys{font-size:.7rem;color:rgba(255,255,255,.5);text-align:center;padding:4px 0}
.cw-del{font-size:.76rem;font-style:italic;color:rgba(255,255,255,.55)}
.cw-flash .cw-msg-b{animation:cw-flash-anim 1s ease}
@keyframes cw-flash-anim{0%,100%{box-shadow:none}30%{box-shadow:0 0 0 2px rgba(var(--accent-rgb),.7)}}
body.low-perf .cw-flash .cw-msg-b{animation:none}
.cw-stk{width:120px;height:120px;display:block;object-fit:contain}
.cw-ph{max-width:min(260px,100%);max-height:320px;display:block;border-radius:10px}
.cw-msg-b video{max-width:min(280px,100%);max-height:320px;display:block;border-radius:10px}
.cw-msg-b audio{max-width:240px;display:block}
.cw-lk{display:flex;flex-wrap:wrap;gap:6px;margin-top:6px}
.cw-lk>:is(.cw-ph,video,audio,.cw-del){flex-basis:100%}
.cw-rc,.cw-er{display:flex;flex-wrap:wrap;gap:4px}
.cw-rc{margin-top:3px}
.cw-rc:empty{display:none}
.cw-msg.me .cw-rc{justify-content:flex-end}
.cw-rc button{padding:2px 9px;font-size:.78rem;border-radius:12px;min-height:0}
.cw-rc .me{border-color:var(--accent);background:rgba(var(--accent-rgb),.28)}
.cw-er{justify-content:center;margin-bottom:8px}
.cw-er button{flex:1 0 40px;padding:8px 4px;font-size:1.15rem}
.cw-er.t button{font-size:.88rem}
.cw-at{color:var(--accent-2,#38bdf8);font-weight:600}
.cw-msg-b.cw-st{background:transparent!important;padding:0}

#cw-iw{border-top:1px solid rgba(255,255,255,.1)}
#cw-mu{display:none;overflow-y:auto;overscroll-behavior:contain;padding:14px 12px;height:var(--cw-h)}
#cw-mu.on{display:block}
#cw-mu.on~#cw-iw{display:none}
#cw-sp,#cw-participants{display:none;overflow-y:auto;padding:16px 12px;flex-wrap:wrap;gap:12px;align-content:flex-start;height:var(--cw-h)}
#cw-sp.on,#cw-participants.on{display:flex}
.cw-sp-item{position:relative;width:64px;height:64px;border:none;background:rgba(255,255,255,.05);border-radius:var(--cw-r-sm);cursor:pointer;padding:0;overflow:hidden;flex-shrink:0}
.cw-sp-item img{width:100%;height:100%;object-fit:contain}
.cw-sp-add{width:64px;height:64px;border:1px dashed rgba(255,255,255,.3);background:none;border-radius:var(--cw-r-sm);color:#fff;font-size:1.5rem;cursor:pointer;flex-shrink:0}
#cw-ib{display:flex;align-items:flex-end;gap:6px;padding:8px 10px}
#cw-rt{flex:1;align-self:center;font-size:.95rem}
#cw-ib:not(.rec) :is(#cw-rx,#cw-rt),#cw-ib.rec :is(#cw-be,#cw-mi,label){display:none}
.cw-sp-add[aria-pressed=true]{background:rgba(255,80,80,.35)}
#cw-mi{flex:1;min-width:0;margin:0;padding:9px 13px;background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.15);border-radius:18px;color:#fff;font-size:.9rem;outline:none;resize:none;max-height:110px;line-height:1.4}
.cw-ibtn{border:none;background:rgba(255,255,255,.08);color:#fff;width:38px;height:38px;border-radius:50%;cursor:pointer;font-size:1rem;flex-shrink:0;display:flex;align-items:center;justify-content:center;padding:0}
.cw-ibtn:is(.send,[aria-pressed=true]){background:var(--accent);color:#fff}
.cw-bubble{display:flex;flex-direction:column;align-items:center;gap:6px;width:76px;cursor:pointer;background:none;border:none;font-family:inherit;padding:0}
.cw-bubble-c{width:52px;height:52px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:1rem;color:#111}
.cw-bubble-n{font-size:.7rem;text-align:center;color:#fff;max-width:76px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}

#cw-qb{display:none;align-items:center;gap:8px;padding:6px 12px;background:rgba(255,255,255,.05);border-top:1px solid rgba(255,255,255,.08)}
#cw-qb.on{display:flex}
#cw-qb-info{flex:1;min-width:0;border-left:3px solid var(--accent);padding-left:8px}
#cw-qb-nm{font-size:.68rem;color:var(--accent-2,#38bdf8);font-weight:600}
#cw-qb-tx{font-size:.75rem;color:rgba(255,255,255,.6);overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
#cw-qb-x{border:none;background:none;color:rgba(255,255,255,.6);font-size:.9rem;cursor:pointer;padding:8px}
.cw-quote{border-left:3px solid var(--accent);padding:3px 8px;margin-bottom:4px;border-radius:6px;background:rgba(255,255,255,.06)}
.cw-quote-nm{font-size:.62rem;color:var(--accent-2,#38bdf8);font-weight:600}
.cw-quote-tx{font-size:.72rem;color:rgba(255,255,255,.6);overflow:hidden;text-overflow:ellipsis;white-space:nowrap}

dialog.cw-dlg{width:min(360px,calc(100vw - 40px))}
dialog.cw-dlg[open]{display:flex;flex-direction:column;gap:10px}
dialog.cw-dlg h3{margin:0 0 4px;font-size:1rem;border:none!important;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
#cw-m-op button{width:100%;margin:0}
.cw-lbl{font-size:.7rem;color:rgba(255,255,255,.55);letter-spacing:.05em;text-transform:uppercase;margin-bottom:3px}
.cw-nt{font-size:.75rem;color:rgba(255,255,255,.6);text-align:center}
.cw-row{display:flex;gap:8px}
.cw-row .Bp{flex:1}

#cw-ia,#cw-iv{display:none;flex-direction:column;gap:6px;padding:10px 12px;border-bottom:1px solid rgba(255,255,255,.1)}
#cw-ia.on,#cw-iv.on{display:flex}
#cw-ia textarea{width:100%;font-family:inherit;font-size:.86em}
#cw-ia-st{font-size:.75rem;color:rgba(255,255,255,.7)}
#cw-iaw{display:none}
#cw-sc{position:fixed;inset:0;background:rgba(0,0,0,.92);z-index:998;display:none;flex-direction:column;align-items:center;justify-content:center;gap:14px;padding:20px}
#cw-sc.on{display:flex}
#cw-rd{width:100%;max-width:360px}
#cw-rd video{width:100%!important;border-radius:var(--cw-r-sm)}
#cw-rd img{display:none!important}

@media(max-width:700px),(pointer:coarse){
#cw-chat.on{position:fixed;inset:0;z-index:5;background:rgb(10,16,13)}
#cw-chat.on :is(#cw-msgs,#cw-sp,#cw-participants,#cw-mu){flex:1;height:auto;min-height:0}
#cw-ib{padding-bottom:calc(8px + env(safe-area-inset-bottom,0px))}
#cw-ch-h{padding-top:calc(10px + env(safe-area-inset-top,0px))}
body:has(#cw-chat.on){overflow:hidden}
body:has(#cw-chat.on) #content{position:relative;z-index:20}
body:has(#cw-chat.on) :is(.NB1,.NB_HD,.cb-bl){display:none}
}
#cw-toast{position:fixed;bottom:24px;left:50%;transform:translateX(-50%) translateY(20px);background:rgba(30,30,30,.97);border:1px solid rgba(255,255,255,.15);color:#fff;padding:10px 22px;border-radius:12px;font-size:.85em;opacity:0;pointer-events:none;transition:opacity .25s,transform .25s;z-index:999;max-width:80vw;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;cursor:pointer}
#cw-toast.show{opacity:1;transform:translateX(-50%) translateY(0);pointer-events:auto}
</style>

<div id="chatw">
  <div id="cw-lobby">
    <div id="cw-lb-h">
      <h2>Chats</h2>
      <button class="cw-ibtn" id="cw-me" title="Tu nombre y tu codigo">👤</button>
      <button class="cw-ibtn" id="cw-qr" title="Escanear QR">📷</button>
      <button class="cw-ibtn" id="cw-new" title="Agregar chat">+</button>
    </div>
    <div id="cw-share-banner">Seleccionar chat para enviar</div>
    <div id="cw-search">
      <input id="cw-si" placeholder="Buscar chat o codigo de zona..." type="search" autocomplete="off">
    </div>
    <div class="cw-ls" id="cw-list"></div>
    <div class="cw-tt">Salas publicas por zona</div>
    <div class="cw-zb">
      <button id="cw-zp">Paraguay</button>
      <button id="cw-zm">📍 Mi zona</button>
      <button id="cw-za">🌎 Con gente ahora</button>
      <button id="cw-zbt" style="display:none">📶 Cerca</button>
    </div>
    <div class="cw-ls" id="cw-zl"></div>
    <div class="cw-nt">Compatible con la app bitchat. Las salas publicas las puede leer cualquiera.</div>
  </div>

  <div id="cw-chat">
    <div id="cw-share-prompt">
      <span id="cw-share-prompt-tx"></span>
      <button id="cw-share-send">Enviar</button>
      <button id="cw-share-discard">Descartar</button>
    </div>
    <div id="cw-ch-h">
      <button class="cw-ibtn" id="cw-bk" title="Volver">←</button>
      <div id="cw-ch-tx">
        <div id="cw-ch-nm"></div>
        <div id="cw-ch-sb"></div>
      </div>
      <button class="cw-ibtn" id="cw-mb" title="Muro de la zona">📝</button>
      <button class="cw-ibtn" id="cw-ch-inv" title="Invitar">🔗</button>
      <button class="cw-ibtn" id="cw-bs" title="Voz de la IA" style="display:none">🔊</button>
      <button class="cw-ibtn" id="cw-bi" title="IA">🧠</button>
      <button class="cw-ibtn" id="cw-bp" title="Participantes">👥</button>
    </div>
    <div id="cw-ia">
      <div id="cw-ia-st"></div>
      <button class="B" id="cw-ia-on">Prestar mi IA</button>
      <div class="cw-lbl">Instrucciones</div>
      <textarea class="MI" id="cw-ia-sy" rows="3" maxlength="2000"></textarea>
      <button class="B" id="cw-ia-ap">Aplicar</button>
    </div>
    <div id="cw-iv"></div>
    <div id="cw-msgs"></div>
    <div class="cw-sys" id="cw-iaw">IA escribiendo...</div>
    <div id="cw-participants"></div>
    <div id="cw-mu"></div>
    <div id="cw-sp"></div>
    <input type="file" id="cw-sp-file" accept="image/webp,image/avif,image/*" style="display:none">
    <div id="cw-iw">
      <div id="cw-qb">
        <div id="cw-qb-info"><div id="cw-qb-nm"></div><div id="cw-qb-tx"></div></div>
        <button id="cw-qb-x">✕</button>
      </div>
      <div id="cw-ib">
        <button class="cw-ibtn" id="cw-rx" title="Cancelar audio">✕</button>
        <div id="cw-rt"></div>
        <button class="cw-ibtn" id="cw-be" title="Stickers">🏷️</button>
        <textarea id="cw-mi" rows="1" placeholder="Mensaje..." maxlength="4000"></textarea>
        <label class="cw-ibtn" title="Foto o archivo">📎<input type="file" id="cw-fl" style="display:none"></label>
        <button class="cw-ibtn send" id="cw-sn" title="Enviar o grabar audio">➤</button>
      </div>
    </div>
  </div>
</div>

<div id="cw-toast"></div>
<div id="cw-sc"><div id="cw-rd"></div><button class="B" id="cw-sx">Cancelar</button></div>

<dialog class="cw-dlg" id="cw-m-perfil">
  <h3>Tu nombre</h3>
  <div>
    <div class="cw-lbl">Como te ven los demas</div>
    <input class="MI" id="cw-pf-nk" placeholder="Tu nombre..." maxlength="24" autocomplete="off">
  </div>
  <div id="cw-pf-q"></div>
  <div class="cw-row">
    <button class="B Bp Bac view-all-button" id="cw-pf-ok">Continuar</button>
    <button class="B Bp Bs back-button" id="cw-pf-cx">Cancelar</button>
  </div>
</dialog>

<dialog class="cw-dlg" id="cw-m-add">
  <h3>Agregar chat</h3>
  <div class="cw-row">
    <div style="flex:1">
      <div class="cw-lbl">Codigo de sala, zona o persona</div>
      <input class="MI" id="cw-ad-rid" placeholder="sala-xxxxxxxx" autocomplete="off">
    </div>
    <button class="cw-ibtn" id="cw-ad-rid-gen" title="Sala nueva" style="align-self:flex-end">🎲</button>
    <button class="cw-ibtn" id="cw-ad-sc" title="Escanear QR" style="align-self:flex-end">📷</button>
  </div>
  <div id="cw-ad-pb">
    <div class="cw-lbl">Contrasena de la sala (opcional)</div>
    <input class="MI" id="cw-ad-rpw" type="password" placeholder="..." autocomplete="new-password">
  </div>
  <div class="cw-row">
    <button class="B Bp Bac view-all-button" id="cw-ad-ok">Entrar</button>
    <button class="B Bp Bs back-button" id="cw-ad-cx">Cancelar</button>
  </div>
</dialog>

<dialog class="cw-dlg" id="cw-m-op"></dialog>

<script>
!function(){
if(window.__CW)return window.__CW.v();
const H0=document.currentScript.closest('#CW0'),RT=document.currentScript.closest('.markdown-content'),HM=200,DOC=document.getElementById('content'),RU=H0?H0.dataset.r:decodeURI(window.__RUTA||''),MX=4000,EV_X=10485760,SX=1048576,IA_COL='#38bdf8';
const CD='https://cdn.jsdelivr.net/npm/';
let PV=[],P=null,S=null,PP=null,AW=!!H0,AO=null,AN=null,AE=null;
const COLS=['#e8a0a0','#e8c4a0','#a8d8a0','#a0c4e8','#c4a8e8','#e8a8d0','#a8dede','#e8e0a0'];
const $=id=>document.getElementById(id);
const mk=(t,c,x)=>{const e=document.createElement(t);if(c)e.className=c;if(x!=null)e.textContent=x;return e;};
const cut=(v,n)=>String(v==null?'':v).slice(0,n||MX);
const NW=()=>Date.now()/1e3|0;
const TE=s=>new TextEncoder().encode(s),TD=b=>new TextDecoder().decode(b);
const RB=n=>crypto.getRandomValues(new Uint8Array(n));
const HX=b=>Array.from(b,x=>x.toString(16).padStart(2,'0')).join(''),UH=h=>Uint8Array.from(h.match(/../g)||[],x=>parseInt(x,16));
const B6=b=>{let s='';for(const x of b)s+=String.fromCharCode(x);return btoa(s).replace(/\+/g,'-').replace(/\//g,'_').replace(/=+$/,'');};
const U6=s=>Uint8Array.from(atob(s.replace(/-/g,'+').replace(/_/g,'/')),c=>c.charCodeAt(0));
const CO=p=>COLS[parseInt(p.slice(0,4),16)%COLS.length];
const TG=(v,k)=>(v.tags.find(t=>t[0]===k)||[])[1];
const fSz=b=>b>1073741824?(b/1073741824).toFixed(1)+'GB':b>1048576?(b/1048576).toFixed(1)+'MB':Math.ceil(b/1024)+'KB';
const IH=/^[0-9a-f]{64}$/,ZR=/^[0-9b-hjkmnp-z]{1,12}$/;
const LS1=k=>{try{return localStorage.getItem(k);}catch(e){return null;}};
const LS2=(k,v)=>{try{localStorage.setItem(k,v);}catch(e){}};
const LJ=(k,d)=>{try{return JSON.parse(localStorage.getItem(k))||d;}catch(e){return d;}};
const imgB=(b,c)=>{const i=mk('img',c),u=URL.createObjectURL(b);i.onload=i.onerror=()=>URL.revokeObjectURL(u);i.src=u;return i;};
const dlBlob=(b,n)=>{const u=URL.createObjectURL(b),a=mk('a');a.href=u;a.download=n;a.click();setTimeout(()=>URL.revokeObjectURL(u),60000);};
const SL=()=>import('/web/js/lib/Salas.js');
const ZM=import('/web/js/lib/Zonas.js').then(m=>{({GE1,GD1,ZC1,ZN2,ZP,ZV,ZN1}=m);ZR1=g=>m.ZR1(g,PV);});
const MK=c=>c.k==='b'||c.k==='m',PV1=c=>c.k==='p'||c.k==='m';
const BTC=()=>{try{return JSON.parse(__APP.cfg()).bt===1&&!!window.BT1;}catch(e){return false;}};
const B64=b=>{let s='';for(let i=0;i<b.length;i+=8192)s+=String.fromCharCode(...b.subarray(i,i+8192));return btoa(s);};

const DQ=$('disqus-container'),DQD=DQ&&DQ.style.display;
if(DQ&&!AW)DQ.style.display='none';

let FI=false,WM=null,N=null,NP=null,SK=null,PK='',CU=null,TK=null,NK=LS1('cw_n')||'',BL={m:LJ('cw_bl',{}),has(p){const b=this.m[p];return !!b&&b[0]>NW();},sv(){for(const p in this.m)if(!this.has(p))delete this.m[p];LS2('cw_bl',JSON.stringify(this.m));}};
const T0=NW();
const CH=LJ('cw_l',[]).map(NC0);
function NC0(c){return{v:0,...c,...(c.k==='b'?{n:'Cerca'}:{}),m:[],x:new Map(),d:new Map(),o:new Map(),R:new Map(),g:new Set(),A:new Map(),v0:c.v||0,u0:c.u||0};}
function SV1(){LS2('cw_l',JSON.stringify(CH.map(({k,i,n,w,f,v,z,a,j,u})=>({k,i,n,w,f,v,z,a,j,u}))));}

const PL1=()=>PP||(PP=SL().then(s=>{S=s;PV=s.SL_PV;P=s.SL_R1({op:()=>{UI1();clearTimeout(PQ);PQ=setTimeout(()=>{if(!FI)PS1(CU);},600);},cl:UI1});}).catch(e=>{PP=null;throw e;}));
function NL1(){
  return NP||(NP=Promise.all([PL1(),import('/web/js/lib/WebTorrent.js'),import('/web/js/lib/MediaUP.js')]).then(async([,w])=>{
    WM=w;
    N=await S.SL_N1();
    let k=LS1('cw_k');
    if(!IH.test(k||'')){k=HX(N.generateSecretKey());LS2('cw_k',k);}
    SK=UH(k);PK=N.getPublicKey(SK);
  }).catch(e=>{NP=null;throw e;}));
}

const SB1=(i,u,f,c)=>P.s(i,u,f,c),UB1=i=>{if(P)P.x(i);},PB1=(v,u,f)=>P.p(v,u,f),RV1=()=>{if(P)P.v();};

let GE1,GD1,ZC1,ZN2,ZP={},ZV,ZN1,ZR1;

let TT=null,TA=null;
function AT1(m,a){
  if(document.hidden){AN=[m,a];return;}
  AN=null;if(AE)AE.remove();
  const b=AE=mk('button','',m);b.type='button';b.setAttribute('role','status');
  b.style.cssText='position:fixed;left:50%;bottom:104px;transform:translateX(-50%);z-index:9998;max-width:min(420px,calc(100vw - 32px));padding:12px 18px;background:#20201f;color:#fff;box-shadow:0 6px 24px rgba(0,0,0,.5);overflow:hidden;text-overflow:ellipsis;white-space:nowrap;display:block';
  b.onclick=()=>{b.remove();AO=a;location.hash='#'+RU;};
  document.body.append(b);setTimeout(()=>b.remove(),8000);
}
function showToast(m,a){
  if(AW)return;
  const t=$('cw-toast');t.textContent=m;TA=a||null;t.classList.add('show');
  clearTimeout(TT);TT=setTimeout(()=>t.classList.remove('show'),4000);
}
$('cw-toast').onclick=()=>{if(TA)TA();$('cw-toast').classList.remove('show');};
const DO=id=>{$(id).showModal();document.body.style.overflow='hidden';},DC=id=>$(id).close();
document.querySelectorAll('dialog.cw-dlg').forEach(d=>d.addEventListener('close',()=>{document.body.style.overflow='';}));

function NK1(f){
  if(NK)return f();
  PF1(f);
}
function PF1(f){
  $('cw-pf-nk').value=NK;$('cw-pf-q').replaceChildren();
  $('cw-pf-ok').textContent=f?'Continuar':'Guardar';
  DO('cw-m-perfil');
  $('cw-pf-ok').onclick=()=>{
    const n=$('cw-pf-nk').value.trim();if(!n)return;
    NK=n;LS2('cw_n',n);DC('cw-m-perfil');ST0();if(f)f();
  };
  if(!f)NL1().then(SL).then(m=>{
    const b=$('cw-pf-q'),q=mk('div');
    b.replaceChildren(mk('div','cw-nt','Con este codigo te escriben en privado'),q);
    return m.SL_Q1(q,N.npub(PK),150);
  }).catch(()=>{});
}
$('cw-pf-cx').onclick=()=>DC('cw-m-perfil');
$('cw-me').onclick=()=>PF1();

function ME1(v){
  const m=QP1({i:v.id,p:v.pubkey,n:cut(TG(v,'n'),24).trim()||'anon',t:Math.min(v.created_at,NW())+(+TG(v,'ms')||0)%1000/1000,x:cut(v.content),q:TG(v,'e'),a:TG(v,'ia')?1:0,me:v.pubkey===PK,s:1}),u=m.x.trim();
  const l=(u.match(/https:\/\/[^\s"'<>]+/g)||[]).find(MV5)||'',b=/^\[bitchat-media:v1:([\w-]+)\]$/.exec(u),w=/^https:\/\/[^\s"'<>]+$/.test(u);
  if(v.kind===15&&(w||TG(v,'x')))m.f=MF1(v,w?u:'');
  else if(v.kind===20000&&TG(v,'x')&&TG(v,'file-type'))m.f=MF1(v,l);
  else if(b)try{
    const j=JSON.parse(TD(U6(b[1])));
    if(j.v===1&&/^https:\/\/[^\s"'<>]+$/.test(j.u)&&IH.test(j.p))m.f={u:j.u,n:NF1(j.n),s:+j.s||0,m:cut(j.m,80),k:HX(U6(j.k)),v:'',h:'',x:j.p,bm:1};
  }catch(e){}
  else if(l&&l===u){
    const e=u.split('.').pop().toLowerCase(),T={webp:'image/webp',jpg:'image/jpeg',jpeg:'image/jpeg',png:'image/png',gif:'image/gif',avif:'image/avif',mp4:'video/mp4',webm:'video/webm',mp3:'audio/mpeg',ogg:'audio/ogg',opus:'audio/ogg',m4a:'audio/mp4'};
    m.f={u,n:u.split('/').pop(),s:0,m:T[e]||'',h:'',x:''};
  }
  if(m.f)m.x='';
  return m;
}
const MV5=u=>MUP2.test(u)||!!MUP5(u);
function QP1(m){
  const r=/^> @([^\n]+?): ([^\n]*\S[^\n]*)\n\s*(\S[^]*)$/.exec(m.x);
  if(r){m.k=[r[1].trim(),r[2].trim()];m.x=r[3];}
  return m;
}
function QO1(c,x){
  const n=(QT.n+(c.k==='z'?'#'+QT.p.slice(-4):'')).replace(/\s+/g,' ').replace(/: /g,' ').replace(/^(> )+/,'').trim(),t=[...PM(QT).replace(/\s+/g,' ').trim()];
  return n&&t.length?'> @'+n+': '+(t.length>80?t.slice(0,79).join('')+'…':t.join(''))+'\n'+x:x;
}
function QG1(c,m){
  if(m.q)return c.x.get(m.q);
  const r=/^(.*?)(?:#([0-9a-f]{4}))?$/i.exec(m.k[0]),Y=v=>v.replace(/\s+/g,' ').toLowerCase(),n=Y(r[1]),y=Y(m.k[1].replace(/…$/,'')),f=/^(voice message|photo|file|mensaje de voz|foto|archivo)$/.test(y);
  return c.m.filter(z=>z!==m&&z.t<m.t+3).reverse().find(z=>!z.h&&(Y(z.n)===n&&(c.k!=='z'||!r[2]||z.p.endsWith(r[2].toLowerCase()))||Y(z.n)===Y(m.k[0]))&&(z.f?f||Y((z.f.u||'')+' '+PM(z)).includes(y):Y(z.x).includes(y)));
}
const KY1=m=>(m.z||m.i).slice(0,8).toLowerCase();
const AX1=m=>{
  if(m.f||!m.x.startsWith('* ')||!m.x.endsWith(' *'))return null;
  const t=m.x.slice(2,-2),h=/^(?:🫂 )?(.+?) hugs (.{1,40})$/u.exec(t)||/^(.+?) gives (.{1,40}) a warm hug 🫂$/u.exec(t),s=/^(?:🐟 )?(.+?) slaps (.{1,40}) around a bit with a large trout(?: 🐟)?$/u.exec(t),r=h||s;
  if(/^.{1,50} took a screenshot$/u.test(t))return['📸 Hizo una captura de pantalla',''];
  if(!r)return null;
  const y=r[2]==='you',n=r[2].replace(/#[0-9a-f]{4}$/i,'');
  return[h?'🫂 '+(y?m.me?'Un abrazo':'Te abraza':'Abraza a '+n):'🐟 '+(y?m.me?'Un truchazo':'Te da un truchazo':'Le da un truchazo a '+n),y?m.me?'':NK:n];
};
function RC1(c,m){
  const r=!m.f&&/^\s*\[react:([^:\]]{1,16}):([^\]]{1,24})\]\s*$/.exec(m.x),i=m.z||m.i;
  if(!r)return false;
  const e=[...r[2].trim()].slice(0,8).join(''),k=r[1].slice(0,8).toLowerCase(),a=m.me?'':m.D||m.p;
  if(!e||c.g.has(i)||BL.has(m.p))return true;
  c.g.add(i);
  const M=c.R.get(k)||new Map(),s=M.get(e)||new Set();
  if(!s.delete(a))s.add(a);
  M.set(e,s);c.R.set(k,M);
  c.m.filter(z=>KY1(z)===k).forEach(z=>RG1(c,z));
  return true;
}
const RE2=(c,m,e)=>SD1(c,{x:'[react:'+KY1(m)+':'+e+']',r:1});
function RG1(c,m,d=m.e){
  const g=d&&d.querySelector('.cw-rc'),M=c.R.get(KY1(m));
  if(g)g.replaceChildren(...[...M||[]].filter(([,s])=>s.size).map(([e,s])=>{const b=BN1(e+(s.size>1?' '+s.size:''),()=>RE2(c,m,e));if(s.has(''))b.className='me';return b;}));
}
function RD1(c){
  if(!PV1(c)||document.hidden)return;
  const L=c.m.filter(m=>!m.me&&!m.l&&!m.f&&!BL.has(m.p)&&m.t>c.v0&&(c.k==='m'||m.z)).slice(-20);
  L.forEach(m=>{m.l=1;if(c.k==='p')BA1(c,2,m.z);else if(ML)ML.rd(c.i,m.i);});
}
let SO=0;
function SO1(c,m){
  if(Date.now()-SO<3000||document.hidden&&LB||!MN1(m)&&(/^[zb]$/.test(c.k)||c===CU&&!document.hidden))return;
  SO=Date.now();SN.currentTime=0;SN.play().catch(()=>{});
}
const MN1=m=>!!NK&&(AX1(m)?AX1(m)[1]===NK:((m.k?'@'+m.k[0]+' ':'')+m.x).toLowerCase().includes('@'+NK.toLowerCase()));
const NF1=n=>cut(n||'archivo',120).replace(/[\\/\x00-\x1f]/g,'_');
function MF1(v,u){
  const s=TG(v,'sticker')||'',h=/^[0-9a-f]{64}\.(webp|avif)$/.test(s)?s:'',x=h?h.slice(0,64):TG(v,'x')||'';
  return{u,n:NF1(TG(v,'name')),s:+TG(v,'size')||0,m:cut(TG(v,'file-type'),80),k:TG(v,'decryption-key'),v:TG(v,'decryption-nonce'),h,x:/^([0-9a-f]{64}|[0-9a-f]{40})$/.test(x)?x:''};
}
const PM=m=>m.h?'Mensaje borrado':m.f?(m.f.h?'🏷️ sticker':'📎 '+m.f.n):(AX1(m)||[m.x])[0];

function MI1(c,m){
  const o=c.x.get(m.i);
  if(o){if(o.me&&o.s!==1){o.s=1;TM1(o);}return;}
  if(RC1(c,m))return;
  if(c.z&&m.t<=c.z)return;
  if(c.m.length>=HM&&m.t<c.m[0].t)return;
  if(c.d.get(m.i)===m.p)m.h=1;
  if(m.me&&c.A.has(KY1(m)))m.y=c.A.get(KY1(m));
  let j=c.m.length;while(j&&c.m[j-1].t>m.t)j--;
  c.x.set(m.i,m);c.m.splice(j,0,m);
  if(c.m.length>HM){const z=c.m.shift();c.x.delete(z.i);if(z.e)z.e.remove();}
  const nv=(m.r||m.t>=T0-2)&&!m.me&&!BL.has(m.p)&&!m.h;
  if(c===CU){
    if(c.y){c.y.remove();c.y=null;}
    const g=$('cw-msgs'),bt=g.scrollHeight-g.scrollTop-g.clientHeight<90,nx=c.m[c.m.indexOf(m)+1];
    g.insertBefore(m.e=RE1(c,m),nx&&nx.e||null);
    g.querySelectorAll('[data-q="'+m.i+'"]').forEach(q=>QF1(c,q));
    m.r=0;
    if(bt||m.me)g.scrollTop=g.scrollHeight;
    if(!document.hidden)c.v=Math.max(c.v,m.t);
    if(IA1.on&&m.t>=IA1.t&&!m.a)IA_F1(m);
    if(nv&&m.a)IA_V1(m.x);
  }else if(nv&&(m.r||m.t>c.v)){
    const t=(PV1(c)?'':c.n+' · ')+m.n+': '+cut(PM(m),160),f=()=>NK1(()=>EN1(c));
    if(!AW)showToast(t,f);else if(!/^[zb]$/.test(c.k)||MN1(m))AT1('💬 '+t,f);
  }
  if(nv&&!m.a)SO1(c,m);
  if(c===CU)RD1(c);
  if(nv&&document.hidden&&(!/^[zb]$/.test(c.k)||MN1(m)))HC2(JSON.stringify({t:PV1(c)?m.n:c.n,b:(PV1(c)?'':m.n+': ')+cut(PM(m),300)}));
  SVL();LBL();
}
const SN=new Audio('web/recursos/notificaciones/cat.mp3');
function DE1(c,i,p){
  c.d.set(i,p);
  const m=c.x.get(i);
  if(m&&m.p===p&&!m.h){m.h=1;RR1(c,m);LBL();}
}
let LT=0,LU=0;
function LBL(){if(!LT)LT=setTimeout(()=>{LT=0;if(!CU&&!FI)LB1();},150);}
function SVL(){if(!LU)LU=setTimeout(()=>{LU=0;SV1();},500);}

async function RK1(c){
  const k=await S.SL_K1(N,c.i,c.w);
  c.p=k.p;c.q=k.q;
}
async function RO1(c){
  await NL1();
  if(!c.p)await RK1(c);
  if(!CH.includes(c)||P.h(c.p.slice(0,20)))return;
  SB1(c.p.slice(0,20),PV,()=>{
    const l=c.m.length&&c.m[c.m.length-1].t|0;
    return[{kinds:[1059],'#p':[c.p],limit:100,...(l?{since:l-600}:{})},{kinds:[21059],'#p':[c.p],since:NW()-5}];
  },v=>RI1(c,v));
}
function RI1(c,v){
  if(c.s&&c.s.has(v.id))return;
  (c.s||(c.s=new Set())).add(v.id);
  let e;
  try{e=JSON.parse(N.dec(v.content,c.q));}catch(x){return;}
  if(!e||!Array.isArray(e.tags)||TG(e,'p')!==c.p||!N.verifyEvent(e))return;
  if(v.kind===21059)PR1(c,e);
  else if(e.kind===5)DE1(c,TG(e,'e'),e.pubkey);
  else if(e.kind===14||e.kind===15)MI1(c,{...ME1(e),...(v.u?{s:0}:{})});
}
const PB4=(v,f)=>{
  const g=()=>ML&&ML.evt(v)?0:2;
  if(!navigator.onLine)g();
  PB1(v,PV,s=>f(s===2?g():s));
};
const EX=()=>['expiration',String(NW()+2592000)];
const WR1=(k,p,j,q,x)=>S.SL_W1(N,k,p,j,q,x?2592000:0);

const CK=new Map(),IX=new Set();
const CK1=p=>{let k=CK.get(p);if(!k)CK.set(p,k=N.ck(SK,p));return k;};
function GW1(r,p,k){
  const e=N.generateSecretKey(),s=N.finalizeEvent({kind:13,created_at:NW()-(Math.random()*172800|0),tags:[],content:N.enc(JSON.stringify(r),CK1(p))},SK);
  return N.finalizeEvent({kind:k||1059,created_at:NW(),tags:[['p',p],...(k?[]:[EX()])],content:N.enc(JSON.stringify(s),N.ck(e,p))},e);
}
let BC=null;
function BC1(){
  return BC||(BC=Promise.all([import(CD+'@noble/curves@2.0.1/secp256k1.js/+esm'),import(CD+'@noble/ciphers@2.1.1/chacha.js/+esm'),import(CD+'@noble/hashes@2.0.1/hkdf.js/+esm'),import(CD+'@noble/hashes@2.0.1/sha2.js/+esm')]).then(([a,b,h,s])=>{
    const K=(k,p,y)=>h.hkdf(s.sha256,a.secp256k1.getSharedSecret(k,UH(y+p)),new Uint8Array(0),TE('nip44-v2'),32);
    return{
      e:(t,k,p)=>{const n=RB(24);return'v2:'+B6([...n,...b.xchacha20poly1305(K(k,p,'02'),n).encrypt(TE(t))]);},
      d:(t,k,p)=>{const d=U6(t.slice(3));for(const y of['02','03'])try{return TD(b.xchacha20poly1305(K(k,p,y),d.subarray(0,24)).decrypt(d.subarray(24)));}catch(e){}throw new Error('v2');}
    };
  }).catch(e=>{BC=null;throw e;}));
}
const UU1=(i,k)=>(i.slice(0,30)+k.toString(16).padStart(2,'0')).replace(/^(.{8})(.{4})(.{4})(.{4})(.{12})$/,'$1-$2-$3-$4-$5').toUpperCase();
const BX1=(i,t)=>{const u=TE(i),x=TE(t);return[1,0,u.length,...u,...(x.length>255?[2,x.length>>8,x.length&255]:[1,x.length]),...x];};
function BE1(y){
  const h=[1,17,7];
  for(let k=7,n=Date.now();k>=0;k--)h.push(Math.floor(n/2**(8*k))%256);
  const b=[...h,0,y.length>>8,y.length&255,...RB(8),...y],o=[256,512,1024,2048].find(z=>b.length+16<=z)||b.length,p=o-b.length;
  if(p>0&&p<256)for(let k=0;k<p;k++)b.push(p);
  return'bitchat1:'+B6(b);
}
async function BD1(s){
  if(!s.startsWith('bitchat1:'))return null;
  const b=U6(s.slice(9)),v2=b[0]>1,f=b[11],n=(p,k)=>{let r=0;for(let j=0;j<k;j++)r=r*256+b[p+j];return r;};
  if(b[1]!==17)return null;
  let p=v2?16:14,l=n(12,v2?4:2);
  p+=8+(f&1?8:0);if(v2&&f&8)p+=1+8*b[p];
  let y=b.subarray(p,p+l);
  if(f&4){
    y=y.subarray(v2?4:2);
    const R=m=>new Response(new Blob([y]).stream().pipeThrough(new DecompressionStream(m))).arrayBuffer();
    y=new Uint8Array(await R('deflate-raw').catch(()=>R('deflate')));
  }
  if(y[0]===2||y[0]===3)return{a:y[0],z:TD(y.subarray(1))};
  if(y[0]!==1)return null;
  for(let o=1,i='';o+2<=y.length;){
    const t=y[o++];let z=y[o++];
    if(t===2)z=z*256+y[o++];
    if(t)return{z:i,x:TD(y.subarray(o,o+z))};
    i=TD(y.subarray(o,o+z));o+=z;
  }
  return null;
}
function BW1(p,y,t,st){
  return BC1().then(b=>{
    const r={kind:14,created_at:t/1000|0,tags:[['p',p]],content:BE1(y),pubkey:PK};r.id=N.getEventHash(r);
    const e=N.generateSecretKey(),s=N.finalizeEvent({kind:13,created_at:NW()-(Math.random()*7200|0),tags:[],content:b.e(JSON.stringify(r),SK,p)},SK);
    PB4(N.finalizeEvent({kind:1059,created_at:NW()-(Math.random()*7200|0),tags:[['p',p]],content:b.e(JSON.stringify(s),e,p)},e),st);
  });
}
const BA1=(c,a,z)=>BW1(c.i,[a,...TE(z)],Date.now(),()=>{}).catch(()=>{});
function CT1(x,n,t){
  if(!/^(\[(UN)?FAVORITED\]|verify:)/.test(x))return false;
  if(x[1]==='F'&&t>=T0-2)showToast('⭐ '+(n||'Alguien')+' te agrego a favoritos');
  return true;
}
async function IN1(v){
  if(IX.has(v.id))return;
  IX.add(v.id);
  try{
    const b=v.content.startsWith('v2:'),q=b&&await BC1(),D=(t,p)=>b?q.d(t,SK,p):N.dec(t,CK1(p));
    const s=JSON.parse(b?q.d(v.content,SK,v.pubkey):N.dec(v.content,N.ck(SK,v.pubkey)));
    if(s.kind!==13||!N.verifyEvent(s))return;
    const r=JSON.parse(D(s.content,s.pubkey));
    if(r.pubkey!==s.pubkey)return;
    r.id=N.getEventHash(r);
    const P=r.tags.filter(t=>t[0]==='p'),me=r.pubkey===PK,o=me?(P[0]||[])[1]:r.pubkey;
    if(P.length>1||!IH.test(o||'')||BL.has(o))return;
    let c=CH.find(x=>x.k==='p'&&x.i===o),B=null;
    if(b){
      B=await BD1(r.content);
      if(!B||me)return;
      if(B.a){
        const k=B.z.slice(0,8).toLowerCase(),a=B.a===2?2:1;
        if(c&&!(c.A.get(k)>=a)){c.A.set(k,a);const m=c.m.find(m=>m.me&&KY1(m)===k);if(m){m.y=a;TM1(m);}}
        return;
      }
      if(CT1(B.x,c&&c.n,r.created_at))return;
      r.content=B.x;
    }
    if(r.kind===5){if(c)DE1(c,TG(r,'e'),r.pubkey);return;}
    if(r.kind===20005){if(c&&!me&&r.created_at>NW()-60)AR1(c,r);return;}
    if(r.kind!==14&&r.kind!==15)return;
    const m=ME1(r),z=CU&&CU.o.get(o);
    if(b)m.z=B.z;
    if(b)m.n=z&&z.n||c&&c.n||'anon#'+o.slice(-4);
    if(!c){c=NC0({k:'p',i:o,n:me?'anon#'+o.slice(-4):m.n});CH.push(c);}
    if(!me){c.f=b?'b':'';if(m.n!=='anon')c.n=m.n;}
    else c.a=1;
    if(m.f&&m.f.bm)c.j=1;
    if(b&&B.z&&r.created_at>Math.max(c.u0,NW()-86400)){c.u=Math.max(c.u||0,r.created_at);BA1(c,3,B.z);SVL();}
    MI1(c,m);
  }catch(e){}
}

function ZE1(c,v){
  if(TG(v,'g')!==c.i)return;
  const z=c.o.get(v.pubkey),n=cut(TG(v,'n'),24).trim();
  if(v.kind!==20001){
    if(c.x.has(v.id))return MI1(c,{i:v.id});
    if(!N.verifyEvent(v))return;
  }
  if(!z||v.created_at>z.t||(n&&!z.n))c.o.set(v.pubkey,{t:Math.max(v.created_at,z&&z.t||0),n:n||z&&z.n||'',f:z&&z.f||TG(v,'client')==='cheagana.com'});
  if(v.kind===20005){if(TG(v,'e'))DE1(c,TG(v,'e'),v.pubkey);else if(v.pubkey!==PK)AR1(c,v);}
  else if(v.kind===20000&&v.content.trim())MI1(c,ME1(v));
  OL1();
}
async function ZO1(c){
  c.r=await ZR1(c.i);
  if(CU!==c)return;
  SB1('zona',c.r,()=>[{kinds:[20000,20005],'#g':[c.i],since:NW()-21600,limit:150},{kinds:[20001],'#g':[c.i],since:NW()-300,limit:300}],v=>ZE1(c,v));
}

let PT=0,PQ=0;
function PS1(c,x,t){
  if(!N||!c)return;
  if(c.k==='z'){
    if(c.r&&c.i.length<6)PB1(N.finalizeEvent({kind:20001,created_at:NW(),tags:[['g',c.i]],content:''},SK),c.r);
  }else if(c.k==='s'&&c.q){
    PT=Date.now();
    const e=N.finalizeEvent({kind:20001,created_at:NW(),tags:[['p',c.p],['n',NK],...(IA1.on?[['ia','1']]:[]),...(IA1.w?[['iw','1']]:[]),...(x||[])],content:t||''},SK);
    PB1(WR1(c.q,c.p,JSON.stringify(e),21059),PV);
  }
}
function PR1(c,e){
  if(e.kind!==20001||e.pubkey===PK||e.created_at<NW()-60)return;
  const p=e.pubkey,nw=!c.o.has(p);
  if(TG(e,'x'))c.o.delete(p);
  else c.o.set(p,{t:NW(),n:cut(TG(e,'n'),24)||'anon',a:TG(e,'ia')?1:0,w:TG(e,'iw')?1:0,f:1});
  AR1(c,e);
  if(c!==CU)return;
  if(nw&&!TG(e,'x')&&Date.now()-PT>8000)PS1(c);
  if(IA1.on&&TG(e,'ia')&&p<PK)IA_OF1('Ya hay otra IA en la sala');
  if(TG(e,'ir')===PK)IA_RS1();
  OL1();IA_UI1();
}
const ON=c=>{const t=NW()-(c.k==='z'?300:150);return[...c.o].filter(([p,o])=>o.t>t&&p!==PK);};
let OT=0;
function OL1(){if(!OT)OT=setTimeout(()=>{OT=0;UI1();if(CU&&VW==='participants')RP1();},300);}
function UI1(){
  const c=CU;if(!c||FI)return;
  if(MK(c))return $('cw-ch-sb').textContent=!ML?'Bluetooth apagado':c.k==='b'?'📶 '+(ON(c).length+1)+' cerca'+(ML.ln()?'':' · buscando...')+(NB&&NB.n()>=0?' · 🌎 '+NB.n()+' por internet':''):ML.on(c.i)?'📶 Cerca, por Bluetooth':'📶 Le llega cuando este cerca o con internet';
  const u=c.k==='z'?c.r||[]:PV,k=!!P&&u.some(P.o);
  $('cw-ch-sb').textContent=!k?'Conectando...':c.k==='p'?(c.f==='b'?'Privado · usa bitchat':'Mensaje privado'):(c.k==='z'?'🌎 #'+c.i+' · ':c.w?'🔒 ':'🔗 ')+(ON(c).length+1)+' en linea';
}

function QF1(c,e){
  const m=c.x.get(e.dataset.q),k=e.K;
  e.firstChild.textContent=m?(m.a?'IA':m.n):k?k[0].replace(/#[0-9a-f]{4}$/i,''):'';
  e.lastChild.textContent=m?cut(PM(m),120):k?k[1]:'Mensaje anterior';
}
const HR=t=>{const d=new Date(t*1000),h=d.toLocaleTimeString('es',{hour:'2-digit',minute:'2-digit',hour12:false});return d.toDateString()===new Date().toDateString()?h:d.toLocaleDateString('es',{day:'2-digit',month:'2-digit'})+' '+h;};
function TM1(m){const e=m.e&&m.e.querySelector('.cw-tm');if(e)e.textContent=(m.w?'🌎 ':'')+HR(m.t)+(m.me?m.y?m.y>1?'  ✓✓ visto':'  ✓✓':['  🕓','  ✓','  ⚠ sin enviar'][m.s]:'');}
function TX1(e,t){
  let l=0;
  for(const r of t.matchAll(/https?:\/\/[^\s<>"']+|@[^\s@]+/g)){
    if(r[0][0]==='@'){if(!r.index||/[\s(]/.test(t[r.index-1])){e.append(t.slice(l,r.index),mk('span','cw-at',r[0]));l=r.index+r[0].length;}continue;}
    const a=mk('a','',r[0]);a.href=r[0];a.target='_blank';a.rel='noopener noreferrer';
    e.append(t.slice(l,r.index),a);l=r.index+r[0].length;
  }
  e.append(t.slice(l));
}
const ER=/\.(?:(jpe?g|png|gif|webp|avif)|(mp4|webm|mov|m4v)|(mp3|m4a|aac|ogg|opus|wav))$/i;
function EL1(t){
  const L=[];
  t=t.replace(/(?:https:\/\/|magnet:\?)[^\s<>"']+|\b(?:cashu:(?:\/\/)?)?cashu[AB][\w=-]{20,}|\b(?:lightning:)?(?:lnbc|lntb|lnurl1|lno1)[0-9a-z]{20,}/gi,u=>{
    if(L.length>5)return u;
    if(/^(cashu|ln|lightning:)/i.test(u)){L.push(PY1(u));return'';}
    if(/^magnet/i.test(u)){if(/[?&]xt=urn:btih:([0-9a-f]{40}|[a-z2-7]{32})(&|$)/i.test(u))L.push(MT1(u));return u;}
    try{const U=new URL(u.replace(/[).,;:!?]+$/,'')),e=ER.exec(U.pathname);if(e){L.push(EV1(U,e[1]?0:e[2]?1:2));return'';}}catch(e){}
    return u;
  }).trim();
  return[t,L];
}
const BN1=(t,f)=>{const b=mk('button','',t);b.onclick=f;return b;};
function EV1(U,i){
  const d=mk('div','cw-lk'),u=U.href;
  d.append(BN1(['🖼️ Ver foto','🎬 Ver video','🎧 Escuchar'][i]+' ('+U.hostname+')',()=>{
    const e=mk(['img','video','audio'][i],i?'':'cw-ph'),g=$('cw-msgs'),bt=g.scrollHeight-g.scrollTop-g.clientHeight<90;
    const s=BN1('⬇ Guardar',()=>{
      s.disabled=true;
      fetch(u,{credentials:'omit',referrerPolicy:'no-referrer'}).then(r=>{if(!r.ok)throw 0;return r.blob();}).then(b=>dlBlob(b,NF1(decodeURIComponent(U.pathname.split('/').pop()))),()=>window.open(u,'_blank','noopener')).finally(()=>{s.disabled=false;});
    });
    if(i)e.controls=e.playsInline=e.autoplay=true;else e.referrerPolicy='no-referrer';
    if(bt)e.addEventListener(i?'loadedmetadata':'load',()=>{g.scrollTop=g.scrollHeight;},{once:true});
    e.onerror=()=>{const a=mk('a','','Abrir enlace');a.href=u;a.target='_blank';a.rel='noopener noreferrer';d.replaceChildren(mk('div','cw-del','No se pudo cargar'),a);};
    e.src=u;d.replaceChildren(e,s);
  }));
  return d;
}
function PY1(u){
  const h=/^cashu/i.test(u),x=u.replace(/^(cashu|lightning):(\/\/)?/i,''),d=mk('div','cw-lk');
  let n='';
  if(x.startsWith('cashuA'))try{const j=JSON.parse(TD(U6(x.slice(6)))),s=j.token.flatMap(t=>t.proofs).reduce((a,p)=>a+p.amount,0);if(s>0)n=' · '+s+' '+cut(j.unit||'sat',8);}catch(e){}
  d.append(mk('div','cw-del',(h?'💰 Pago Cashu':'⚡ Pago Lightning')+n),BN1('Abrir billetera',()=>navigator.clipboard.writeText(x).then(()=>showToast('Copiado'),()=>showToast('Error Portapapeles')).then(()=>{const a=mk('a');a.href=(h?'cashu:':'lightning:')+x;a.click();})));
  return d;
}
const MTD=new Map(),MTJ=new Set();
function MT1(u){
  const d=mk('div','cw-lk'),p=mk('div','cw-del'),C=BN1('📋 Copiar',()=>navigator.clipboard.writeText(u).then(()=>showToast('Copiado'),()=>showToast('Error Portapapeles')));
  if(!window.__AP1){
    d.append(BN1('⬇ Descargar',()=>{const a=mk('a');a.href=u;a.click();showToast('Si no se abre nada, falta un programa de torrents. Con la app Che Agana se baja directo');}),C);
    return d;
  }
  const S=r=>{
    p.replaceChildren(mk('b','',r.n),mk('div','',fSz(r.z)+' · '+r.c+(r.c>1?' archivos':' archivo')));
    if(r.c>1){r.f.forEach(([n,z])=>p.append(mk('div','',n+' ('+fSz(z)+')')));if(r.c>r.f.length)p.append(mk('div','','y '+(r.c-r.f.length)+' mas'));}
    d.replaceChildren(p,BN1('⬇ Descargar',async()=>{
      const h=await caches.open('share-pending');
      await h.put('/__share_data',new Response(JSON.stringify({title:'',text:u,url:'',files:[]}),{headers:{'X-Expires':String(Date.now()+3600000)}}));
      location.hash='#web/🧩 Apps/📺 Media/NM=u1e73ed63ed-ID=DLA-NB=Descarga Todo.html';
    }),C);
  },V=async()=>{
    let r,m='',c;
    p.textContent='Buscando detalles...';d.replaceChildren(p);
    try{
      await window.__AP1;if(FI)return;
      c=window.CA1('DLA','dla',{o:'t',u},o=>{if('r'in o)r=o.r;else if(o.e)m=o.e;});
      MTJ.add(c);await c.fin;
    }catch(e){}
    MTJ.delete(c);
    if(r){MTD.set(u,r);return S(r);}
    p.textContent=m==='sin fuentes'?'Sin datos, nadie lo comparte ahora':'Error Detalles '+m;
    d.replaceChildren(p,BN1('🔎 Reintentar',V),C);
  };
  if(MTD.has(u))S(MTD.get(u));else d.append(BN1('🔎 Ver detalles',V),C);
  return d;
}
function RE1(c,m){
  const d=mk('div','cw-msg'+(m.me?' me':'')),w=mk('div'),b=mk('div','cw-msg-b'),o=m.a?IA_COL:CO(m.p);
  if(!m.me&&BL.has(m.p)){d.style.display='none';return d;}
  if(!m.me){
    const n=mk('div','cw-msg-nm',m.a?'IA':m.n),v=mk('div','cw-avi',(m.a?'IA':m.n).slice(0,2).toUpperCase());
    n.style.color=v.style.background=o;b.style.background=o+'26';
    if(!m.a&&!PV1(c))n.append(mk('span','cw-tg',' #'+m.p.slice(-4)));
    d.append(v);w.append(n);
  }
  if(m.h&&!m.o){
    const k=mk('button','','Ver original');
    k.onclick=()=>{m.o=1;RR1(c,m);};
    b.append(mk('div','cw-del','Mensaje borrado'),k);
  }else{
    if(m.h)b.append(mk('div','cw-del','Borrado'));
    if(m.q||m.k){
      const q=mk('div','cw-quote');q.dataset.q=m.q||'';q.K=m.k;
      q.append(mk('div','cw-quote-nm'),mk('div','cw-quote-tx'));QF1(c,q);
      q.onclick=e=>{e.stopPropagation();const t=QG1(c,m);if(t&&t.e)GO1(t.e);};
      b.append(q);
    }
    if(m.f)FB1(c,m,b);else if(AX1(m))b.append(mk('i','',AX1(m)[0]));else{const[t,L]=EL1(m.x);if(t){const p=mk('div');TX1(p,t);b.append(p);}b.append(...L);}
    b.onclick=e=>{if(!e.target.closest('a,button,audio,video'))OP1(c,m);};
  }
  w.append(b,mk('div','cw-rc'),mk('div','cw-tm'));d.append(w);RG1(c,m,d);
  const z=m.e;m.e=d;TM1(m);m.e=z;
  return d;
}
function RR1(c,m){if(!m.e)return;const e=RE1(c,m);m.e.replaceWith(e);m.e=e;}
function GO1(e){
  const r=matchMedia('(prefers-reduced-motion: reduce)').matches||document.body.classList.contains('low-perf');
  e.scrollIntoView({behavior:r?'auto':'smooth',block:'center'});
  e.classList.add('cw-flash');setTimeout(()=>e.classList.remove('cw-flash'),1200);
}
function SY1(t){
  const g=$('cw-msgs'),d=mk('div','cw-sys',t);
  g.append(d);g.scrollTop=g.scrollHeight;return d;
}

const OD1=async(...n)=>{let d=await navigator.storage.getDirectory();for(const x of['Apps','Chat',...n])d=await d.getDirectoryHandle(x,{create:true});return d;};
const FA1=m=>m.f.h?'stk':m.p;
const LB=(()=>{try{return JSON.parse(__APP.cfg()).lb||0;}catch(e){return 0;}})(),FT1=()=>LB?Math.min(1073741824,LB*.1):314572800;
async function FP1(p,x,b){
  const d=await OD1('Archivos',p),h=await d.getFileHandle(x,{create:true});
  await b.stream().pipeTo(await h.createWritable());
  await d.removeEntry(x+'.b').catch(()=>{});
  await FQ1();
  return h.getFile();
}
async function FQ1(){
  const L=[],T=FT1(),A=Date.now();let n=0;
  for await(const d of(await OD1('Archivos')).values()){
    const E=new Map();
    for await(const e of d.values())E.set(e.name,e);
    for(const[k,e]of E){
      if(k.endsWith('.b'))continue;
      const f=await e.getFile(),b=E.has(k+'.b'),X=()=>Promise.all([k,k+'.b'].map(y=>d.removeEntry(y).catch(()=>{})));
      if(b||f.size>T){if(A-f.lastModified>(b?604800000:86400000))await X();}
      else{n+=f.size;L.push([f.lastModified,f.size,X]);}
    }
  }
  L.sort((a,b)=>a[0]-b[0]);
  while(n>T&&L.length>1){const[,z,X]=L.shift();n-=z;await X();}
}
const BF1=async m=>new Uint8Array(await(await(await(await OD1('Archivos',FA1(m))).getFileHandle(m.f.x+'.b')).getFile()).arrayBuffer());
const PN1=b=>{let n=0;for(let x of b)for(;x;x&=x-1)n++;return n;};
const PB3=m=>BF1(m).then(b=>PN1(b)/b.length/8,()=>0);
async function FL1(m){
  const f=m.f;
  if(f.b)return f.b;
  if(f.h)try{return await SK_L(f.h);}catch(e){}
  if(f.x&&!await BF1(m).catch(()=>null))try{const b=await(await(await OD1('Archivos',FA1(m))).getFileHandle(f.x)).getFile();if(b.size)return FN1(f,b);}catch(e){}
  return null;
}
const FN1=(f,b)=>new File([b],f.n,{type:f.m||'application/octet-stream'});
async function FR1(c,m){
  const x=m.f.x,s=SD.get(x),q=DL.get(x),d=await OD1('Archivos',FA1(m));
  if(s){SD.delete(x);s.p.then(()=>s.t.destroy()).catch(()=>{});}
  if(q){if(q.X)q.X();await q.catch(()=>{});}
  await Promise.all([x,x+'.b'].map(y=>d.removeEntry(y).catch(()=>{})));
  m.f.b=null;RR1(c,m);
}

let WT=null,WN=0,AC=0,AQ=0,AH='1',LW=null;
const SD=new Map(),WA=new Map(),HV=new Map(),DL=new Map(),PC=new Map();
const WC1=()=>WT||(WT=WM.WT_L().then(m=>{
  const w=new m.W();w.P=m.P;
  w.on('error',()=>{WT=null;SD.clear();});
  return w;
}).catch(e=>{WT=null;throw e;}));
const WI=setInterval(()=>{
  let a=0;
  if(!(++WK%60)){WN=0;SD.forEach((s,x)=>{if(!s.f&&s.t&&!s.t.numPeers&&Date.now()-s.q>120000){SD.delete(x);s.t.destroy();}});}
  DL.forEach(d=>{if(d.X)a=1;});
  SD.forEach((s,x)=>{
    if(!s.f||!s.t||!s.t.pieces)return;
    const L=s.t.wires.map(w=>PN1(w.peerPieces.buffer)/s.t.pieces.length).filter(p=>p<1),e=$('cw-msgs').querySelector('[data-u="'+x+'"]');
    if(L.length)a=1;
    if(e)e.textContent=L.length?'↑ Pasando '+L.map(p=>Math.round(p*100)+'%').join(' · ')+' · '+fSz(s.t.uploadSpeed)+'/s':s.d.size?'✓ Recibido por '+s.d.size:'Deja el chat abierto hasta que lo bajen';
  });
  AC=a;if(a)AQ=Date.now();
  const h=Date.now()-AQ<120000?'2':'1';
  if(h!==AH){AH=h;HC2(h);}
  if(a&&!LW&&!document.hidden&&navigator.wakeLock){LW=1;navigator.wakeLock.request('screen').then(l=>{LW=l;l.onrelease=()=>{LW=null;};},()=>{});}
  if(!a&&LW&&LW.release)LW.release();
},1000);
let WK=0;
function SV2(f,b,k,st){
  let s=SD.get(f.x);
  if(!s){
    if(!k&&[...SD.values()].filter(s=>!s.f).length>7)return Promise.reject(new Error('ocupado'));
    s={d:new Set()};
    s.p=WC1().then(w=>new Promise((r,j)=>{
      const t=s.t=w.seed(b,{name:f.n,announce:[],preloadedStore:WM.WT_F(b,()=>t.pieceLength),onProgress:(n,z)=>{if(st)st(n/z);}},t=>r(t.infoHash));
      t.on('error',j);
    }));
    s.p.then(i=>{if(!f.x)SD.set(i,s);},()=>{if(f.x)SD.delete(f.x);});
    if(f.x)SD.set(f.x,s);
  }
  s.q=Date.now();s.f=s.f||k;
  return s.p;
}

function AV1(c,T,x){
  x=x||'';
  if(c.k==='z')PB1(N.finalizeEvent({kind:20005,created_at:NW(),tags:[['g',c.i],...T],content:x},SK),c.r||[]);
  else if(c.k==='s')PS1(c,T,x);
  else if(c.f!=='b'){const v={kind:20005,created_at:NW(),tags:[['p',c.i],...T],content:x,pubkey:PK};v.id=N.getEventHash(v);PB1(GW1(v,c.i,21059),PV);}
}
function AR1(c,e){
  const w=TG(e,'want'),g=SD.get(TG(e,'got')),h=TG(e,'have'),r=TG(e,'resp'),i=TG(e,'i'),p=e.pubkey,y=TG(e,'to')===PK,D=()=>JSON.parse(N.dec(e.content,CK1(p)));
  if(BL.has(p))return;
  if(g&&g.f)g.d.add(p);
  try{
    if(h){HV.set(h,(HV.get(h)||0)+1);const a=WA.get(h);if(y&&a&&/^[0-9a-f]{40}$/.test(i||''))a(i,p,D());}
    if(r&&y){const a=PC.get(p+r);if(a)a.signal(D());}
  }catch(x){}
  if(w&&++WN<30)SR1(c,w,p).catch(()=>{});
}
async function SR1(c,x,p){
  const m=c.m.find(m=>m.f&&m.f.x===x&&!m.h&&!BL.has(m.p)),k=p+x;
  if(!m||PC.has(k)||!m.me&&(m.f.s>FT1()||!WM.WT_C()))return;
  HV.set(x,0);PC.set(k,null);setTimeout(()=>PC.delete(k),30000);
  if(!m.me)await new Promise(r=>setTimeout(r,500+Math.random()*2500));
  if(HV.get(x)>2||FI)return;
  const b=m.f.h&&!m.me?await SK_L(m.f.h):await FL1(m);
  if(!b)return;
  const i=await SV2(m.f,b),w=await WC1(),q=new w.P({initiator:true,trickle:false,iceCompleteTimeout:1500});
  q.on('error',()=>{});
  q.on('signal',d=>AV1(c,[['have',x],['i',i],['to',p]],N.enc(JSON.stringify(d),CK1(p))));
  PC.set(k,q);SD.get(x).t.addPeer(q);
}

async function CP1(f,st){
  const r=await MUP4(f.u),X=(f.h?SX:EV_X)+1024,L=[];
  const d=r.body.getReader();let n=0;
  for(;;){
    const{done,value}=await d.read();
    if(done)break;
    n+=value.length;
    if(n>X){d.cancel();throw new Error('peso');}
    L.push(value);if(f.s)st(Math.min(1,n/f.s));
  }
  let b=new Blob(L);
  if(f.k){
    b=await b.arrayBuffer();
    b=new Blob([await crypto.subtle.decrypt({name:'AES-GCM',iv:f.v?UH(f.v):b.slice(0,12)},await crypto.subtle.importKey('raw',UH(f.k),'AES-GCM',false,['decrypt']),f.v?b:b.slice(12))]);
  }
  return b;
}
const FE1=async(m,b)=>{
  const f=m.f;
  if(!f.x)return b;
  if(await SK_H(b)!==f.x)throw new Error('distinto');
  return FP1(FA1(m),f.x,b).catch(()=>b);
};
async function TR1(c,m,st,q,D){
  const f=m.f,x=f.x,K=x.length===40,g=K&&f.s>EV_X,w=await WC1(),B=await BF1(m).catch(()=>null);
  if(!B){const e=navigator.storage.estimate?await navigator.storage.estimate():{};if(e.quota-e.usage<f.s)throw new Error('espacio');}
  return new Promise((r,j)=>{
    let t=null,n=0,z=Date.now(),o=0;
    const P=()=>AV1(c,[['want',x]]),a=setInterval(()=>{if(!t||!t.numPeers)P();},7000);
    const F=v=>{if(o++)return;clearInterval(a);clearInterval(k);WA.delete(x);if(t)t.destroy({},v);else v();};
    const E=e=>F(()=>j(/Quota|NotFound|Security/.test(e&&e.message)?new Error('espacio'):e));
    const k=setInterval(()=>{
      if(t&&t.downloaded!==n){n=t.downloaded;z=Date.now();}
      else if(Date.now()-z>(t?25000:q)&&!(t&&g))return E(new Error('nadie'));
      if(t)st(t.progress,t.numPeers?t.downloadSpeed:-1);
    },500);
    if(g)D.X=()=>E(new Error('pausa'));
    WA.set(x,(i,p,d)=>{
      if(K)i=x;
      if(!t){
        z=Date.now();t=w.add(i,{announce:[],bitfield:B,store:WM.WT_S(['Apps','Chat','Archivos',FA1(m),x])});t.I=i;
        t.on('error',e=>{t=null;E(e);});
        t.on('metadata',()=>{if(t.files.length!==1||(K?t.length!==f.s:t.length>(f.h?SX:EV_X)))E(new Error('peso'));});
        t.on('done',()=>F(async()=>{
          try{
            const d=await OD1('Archivos',FA1(m)),b=await(await d.getFileHandle(x)).getFile();
            await d.removeEntry(x+'.b');
            if(K)AV1(c,[['got',x]]);
            else if(await SK_H(b)!==x){await d.removeEntry(x);throw new Error('distinto');}
            FQ1().catch(()=>{});r(b);
          }catch(e){j(e);}
        }));
      }else if(t.I!==i)return;
      const s=new w.P({trickle:false,iceCompleteTimeout:1500}),A=()=>t&&t.addPeer(s);
      s.on('error',()=>{});
      s.on('signal',d=>AV1(c,[['resp',x],['to',p]],N.enc(JSON.stringify(d),CK1(p))));
      s.signal(d);
      if(t.infoHash)A();else t.once('infoHash',A);
    });
    P();
  });
}
const HC2=a=>{if(LB&&window.HC1)window.HC1(a).catch(()=>{});};
const CF1=m=>m.f.u&&(!m.f.x||!MUP2.test(m.f.u)||NW()-m.t<86400);
function FD1(c,m,st){
  const f=m.f,x=f.x||f.u;
  let d=DL.get(x);
  if(!d){
    const D={},C=()=>CP1(f,st).then(b=>FE1(m,b)),T=q=>()=>TR1(c,m,st,q,D),P=f.x&&c.f!=='b',G=CF1(m);
    d=(async()=>{
      let b=await FL1(m),e;
      if(b)return b;
      for(const g of!G?P?[T(15000)]:[]:!P?[C]:f.s<=SX||!MUP2.test(f.u)?[C,T(15000)]:[T(8000),C])try{return FN1(f,await g());}catch(x){e=x;}
      throw e||new Error('vencido');
    })();
    Object.defineProperty(d,'X',{get:()=>D.X});
    DL.set(x,d);d.catch(()=>{}).then(()=>DL.delete(x));
  }
  return d;
}
function FB1(c,m,b){
  const f=m.f,x=mk('div'),T=f.m.split('/')[0],im=T==='image',md=im||T==='audio'||T==='video';
  b.append(x);
  const sh=()=>{
    let e;
    if(im)e=imgB(f.b,f.h?'cw-stk':'cw-ph');
    else if(md){
      e=f.L||mk(T);e.controls=true;e.playsInline=true;if(!f.L)e.src=URL.createObjectURL(f.b);
      e.addEventListener('loadedmetadata',()=>{if(e.duration===Infinity){e.addEventListener('timeupdate',()=>{e.currentTime=0;},{once:true});e.currentTime=1e7;}},{once:true});
    }else{e=mk('button','','✓ '+f.n);e.onclick=()=>dlBlob(f.b,f.n);}
    const g=$('cw-msgs'),bt=g.scrollHeight-g.scrollTop-g.clientHeight<90;
    if(bt)e.addEventListener(im?'load':'loadedmetadata',()=>{g.scrollTop=g.scrollHeight;},{once:true});
    if(f.h)b.classList.add('cw-st');
    x.replaceChildren(e);
  };
  const go=k=>{
    const d=mk('div','cw-del','Bajando...'),B=f.s>FT1();
    d.onclick=e=>{const q=DL.get(f.x);if(q&&q.X){e.stopPropagation();q.X();}};
    x.replaceChildren(d);
    FD1(c,m,(p,v)=>{d.textContent=v<0?'Esperando a que vuelva · '+Math.round(p*100)+'%':'Bajando '+Math.round(p*100)+'%'+(v?' · '+fSz(v)+'/s · ⏸ Pausar':'');}).then(z=>{f.b=z;sh();if(k&&(!md||B))dlBlob(z,f.n);},e=>PB3(m).then(p=>bn(e.message==='espacio'?'No entra, hacen falta '+fSz(f.s):(e.message==='pausa'?'':'Nadie lo tiene ahora. ')+(p?'▶ Seguir ('+Math.round(p*100)+'%)':'Reintentar'))));
  };
  const bn=t=>{const k=mk('button','',t);k.onclick=()=>go(1);x.replaceChildren(k);if(V)x.append(V);};
  const G=m.me&&f.x.length===40;let V=null;
  if(G){const u=mk('div','cw-del');u.dataset.u=f.x;b.append(u);}
  if(f.b||f.L)return sh();
  if(G){
    V=mk('button','','📂 Elegir de nuevo para compartir');
    V.onclick=()=>{const i=mk('input');i.type='file';i.onchange=()=>RS1(f,i.files[0]).then(z=>{f.b=z;sh();},()=>showToast('No es el mismo archivo'));i.click();};
  }
  FL1(m).then(async z=>{
    if(z){f.b=z;return sh();}
    if(f.h&&f.s<=SX&&MV5(f.u)&&CF1(m)&&!(navigator.connection||{}).saveData)return go();
    const p=await PB3(m);
    bn(p?'▶ Seguir '+f.n+' ('+Math.round(p*100)+'% de '+fSz(f.s)+')':(f.h?'🏷️ Ver sticker':im?'🖼️ Ver foto':T==='audio'?'🎧 Escuchar':T==='video'?'🎬 Ver video':'⬇ '+f.n)+(f.s?' ('+fSz(f.s)+')':''));
  });
}
async function RS1(f,b){
  if(!b||b.size!==f.s)throw new Error('peso');
  const i=await SV2({n:f.n,x:''},b,1);
  if(i!==f.x){const s=SD.get(i);SD.delete(i);if(s)s.t.destroy();throw new Error('distinto');}
  return b;
}

function OP1(c,m,p){
  const d=$('cw-m-op'),w=m?m.p:p.p,n=m?(m.a?'IA':m.n):p.n;
  const A=(t,f)=>{const b=mk('button','',t);b.onclick=()=>{DC('cw-m-op');f();};d.append(b);};
  d.replaceChildren(mk('h3','',m?cut(PM({...m,h:0}),60):n));
  if(m&&!m.h){
    const r=mk('div','cw-er');
    r.append(...['👍','❤️','😂','😮','😢','🔥'].map(e=>BN1(e,()=>{DC('cw-m-op');RE2(c,m,e);})));d.append(r);
  }
  if(m){
    A('Responder',()=>QT1(m));
    if(m.x)A('Copiar texto',()=>navigator.clipboard.writeText(m.x).then(()=>showToast('Copiado'),()=>showToast('Error Portapapeles')));
    if(m.f&&m.f.b){
      A('Guardar archivo',()=>dlBlob(m.f.b,m.f.n));
      if(m.f.h)A('Agregar a mis stickers',()=>SK_S(m.f.h,m.f.b).then(()=>showToast('Sticker agregado'),()=>showToast('Error Sticker')));
      if(m.f.x)A('Borrar de este equipo',()=>FR1(c,m));
    }
    if(m.me&&!m.h)A('Borrar',()=>{
      SD1(c,{d:m.i});DE1(c,m.i,PK);UD1(m.f).catch(()=>{});
      if(m.f&&m.f.x)FR1(c,m);
      if(MK(c))showToast('Borrado solo en este equipo');
      else if(c.k==='z'||c.f==='b')showToast('Borrado. En la app bitchat se sigue viendo');
    });
  }
  if(!(m?m.me||m.a:w===PK)){
    const r=mk('div','cw-er t'),T=PV1(c)?'you':(n+(c.k==='z'?'#'+w.slice(-4):'')).replace(/\s+/g,' '),G=x=>{DC('cw-m-op');SD1(c,{x:'* '+x+' *',r:1});};
    r.append(BN1('🫂 Abrazo',()=>G('🫂 '+NK+' hugs '+T)),BN1('🐟 Truchazo',()=>G('🐟 '+NK+' slaps '+T+' around a bit with a large trout')));d.append(r);
  }
  if(w!==PK&&!(m&&m.a)){
    if(!PV1(c)){
      A('Nombrar a '+n,()=>{const i=$('cw-mi');i.value=(i.value&&!i.value.endsWith(' ')?i.value+' ':i.value)+'@'+n+(c.k==='z'?'#'+w.slice(-4):'')+' ';setView('msgs');i.focus();});
      if(!m||m.w!==2)A('Mensaje privado',()=>c.k==='b'?MD1(w,n):DM1(w,n,c.k==='z'&&!(c.o.get(w)||{}).f));
    }
    const h=BL.has(w);
    A(h?'Desbloquear a '+n:'Bloquear a '+n+' por 1 semana',()=>BK1(w,n,h));
  }
  A('Cerrar',()=>{});
  DO('cw-m-op');
}
async function BK1(p,n,h){
  if(h)delete BL.m[p];else BL.m[p]=[NW()+604800,n];
  BL.sv();
  const F=[];
  CH.forEach(c=>c.m.forEach(m=>{if(m.p!==p)return;if(!h&&m.f&&m.f.x&&!m.f.h)F.push(FR1(c,m));else RR1(c,m);}));
  showToast(h?'Desbloqueado':'Bloqueado por 1 semana');
  if(!h&&CU&&PV1(CU)&&CU.i===p)$('cw-bk').onclick();
  if(VW==='participants')RP1();
  LBL();
  await Promise.all(F);
  if(!h)await(await OD1('Archivos')).removeEntry(p,{recursive:true}).catch(()=>{});
}
function DM1(p,n,b){
  let c=CH.find(x=>x.k==='p'&&x.i===p);
  if(!c){c=NC0({k:'p',i:p,n,f:b?'b':''});CH.push(c);SV1();}
  EN1(c);
}
function MD1(p,n){
  let c=CH.find(x=>x.k==='m'&&x.i===p);
  if(!c){c=NC0({k:'m',i:p,n});CH.push(c);SV1();}
  EN1(c);
}

let ML=null,MP=null,NB=null,NBP=0,GT=0;
function NB1(){
  if(!ML||NB||NBP||FI)return;
  NBP=1;
  Promise.all([NL1(),import('/web/js/lib/Malla.js')]).then(([,M])=>{
    NBP=0;
    if(!ML||NB||FI)return;
    NB=M.ML2({M:ML,N,P,PV,sk:SK,n:()=>NK,zr:ZR1,has:i=>CH.some(c=>c.k==='b'&&c.x.has(i)),m:d=>MV1('m',d),pn:OL1});
    NB.v(!document.hidden);NZ2();
  }).catch(()=>{NBP=0;});
}
function NZ2(){
  if(!NB||!navigator.geolocation||Date.now()-GT<6e5||LS1('cw_z')!=='1'&&!(CU&&CU.k==='b'))return;
  GT=Date.now();
  navigator.geolocation.getCurrentPosition(p=>{
    if(!NB)return;
    const a=p.coords.latitude,o=p.coords.longitude,l=[0,-1,1];
    LS2('cw_z','1');NB.z(GE1(a,o,6),[...new Set(l.flatMap(y=>l.map(x=>GE1(a+y*180/32768,o+x*360/32768,6))))]);
  },e=>{if(e.code===1)LS2('cw_z','');else GT=0;},{maximumAge:600000,timeout:20000});
}
function MB0(q){
  return MP||(MP=(async()=>{
    await window.__AP1;
    if(!BTC())throw new Error('n');
    const M=await import('/web/js/lib/Malla.js');
    let k=LS1('cw_k');if(!IH.test(k||'')){k=HX(RB(32));LS2('cw_k',k);}
    const d=await OD1().then(d=>d.getFileHandle('malla.json')).then(h=>h.getFile()).then(f=>f.text()).catch(()=>'');
    const o=M.ML1({k,d,sv:MG1,n:()=>NK||'anon',tx:(l,b)=>BT3(l+'\t'+B64(b)),ev:MV1});
    const r=await BT1((q?'2':'1')+o.ID,s=>MS1(o,s));
    if(r!=='1'){o.fin();throw new Error(r);}
    if(FI){o.fin();BT1('0');throw new Error('x');}
    ML=o;o.hist();HC2('1');UI1();NB1();
    return o;
  })().catch(e=>{MP=null;throw e;}));
}
let MG=Promise.resolve();
const MG1=t=>{MG=MG.then(async()=>{const w=await(await(await OD1()).getFileHandle('malla.json',{create:true})).createWritable();await w.write(t);await w.close();}).catch(()=>{});};
function BT0(){if(NB){NB.fin();NB=null;}if(ML){ML.fin();ML=null;}MP=null;if(window.BT1)BT1('0').catch(()=>{});}
const BT9=e=>showToast({p:'Sin permiso de Bluetooth',o:'Bluetooth apagado',u:'Prende la ubicacion para usar Bluetooth',n:'Este equipo no tiene Bluetooth'}[e&&e.message]||'Error Bluetooth');
function MS1(o,s){
  if(s[0]==='+'){const[a,m]=s.slice(1).split('\t');o.up(a,+m||23);OL1();}
  else if(s[0]==='-'){o.dn(s.slice(1));OL1();}
  else{const j=s.indexOf('\t');if(j>0)o.rx(s.slice(0,j),Uint8Array.from(atob(s.slice(j+1)),c=>c.charCodeAt(0)));}
}
const VO=new Map();
const VO2=(c,m)=>{c.x.delete(m.i);c.m.splice(c.m.indexOf(m),1);if(m.e)m.e.remove();};
function VO1(d){
  let z=VO.get(d.i);
  if(!z){
    let c=CH.find(x=>d.d?x.k==='m'&&x.i===d.p:x.k==='b');
    const n=cut(d.n,24).trim()||'anon';
    if(d.e||BL.has(d.p)||!c&&!d.d||c&&c.x.has(d.i))return;
    if(!c){c=NC0({k:'m',i:d.p,n});CH.push(c);SV1();}
    const e=mk('audio'),M=new MediaSource();
    e.src=URL.createObjectURL(M);
    z={c,e,a:[],q:[],g(){if(!z.s||z.s.updating||M.readyState!=='open')return;if(z.q.length)z.s.appendBuffer(z.q.shift());else if(z.f)M.endOfStream();}};
    M.onsourceopen=()=>{if(z.s)return;z.s=M.addSourceBuffer('audio/aac');z.s.onupdateend=z.g;z.g();};
    VO.set(d.i,z);
    MI1(c,{i:d.i,p:d.p,n,t:Math.min(d.t,Date.now())/1000,x:'',me:false,s:1,r:1,f:{n:'voz.aac',m:'audio/aac',s:0,x:'',L:e}});
  }
  if(d.a){z.a.push(d.a);z.q.push(d.a);z.g();}
  if((z.a.length===6||d.e===1&&z.a.length<6)&&z.c===CU&&!document.hidden)z.e.play().catch(()=>{});
  if(!d.e)return;
  VO.delete(d.i);z.f=1;z.g();
  const m=z.c.x.get(d.i);
  if(m&&d.e===2)VO2(z.c,m);
  else if(m&&m.f.L===z.e){m.f.b=new File(z.a,'voz.aac',{type:'audio/aac'});m.f.s=m.f.b.size;}
}
function MV1(t,d){
  if(t==='v')return VO1(d);
  if(t==='p'){const c=CH.find(x=>x.k==='b');if(c&&ML)c.o=new Map(ML.pr().map(p=>[p.k,{t:NW(),n:p.n,f:1}]));return OL1();}
  if(t==='a'||t==='x'||t==='l'){for(const c of CH)if(MK(c)){const m=c.x.get(d);if(!m)continue;if(m.s!==1)m.s=t==='x'?2:1;if(c.k==='m'&&!m.f&&t!=='x')m.y=t==='l'?2:m.y||1;TM1(m);}return;}
  if(t==='e')return void NL1().then(async()=>{
    const p=TG(d.v,'p');
    if(p===PK)return IN1(d.v);
    for(const c of CH)if(c.k==='s'){if(!c.p)await RK1(c);if(c.p===p)RI1(c,{...d.v,u:d.u});}
  }).catch(()=>{});
  let c=CH.find(x=>t==='m'?x.k==='b':x.k==='m'&&x.i===d.p);
  if(c&&NB&&t==='m'&&d.w!==2)for(const i of NB.hi(d.i)){const m=c.x.get(i);if(m)VO2(c,m);}
  if(t==='m'&&!c||BL.has(d.p))return;
  if(t==='d'&&!d.f&&CT1(d.x||'',c?c.n:d.n,d.t/1000))return;
  const m=QP1({i:d.i,p:d.p,n:d.me?NK:cut(d.n,24).trim()||'anon',t:Math.min(d.t,Date.now())/1000,x:d.f?'':cut(d.x),me:!!d.me,s:d.s===0?0:1,r:d.r,w:d.w,z:d.z,D:d.y,y:t==='d'&&d.me&&d.s?1:0});
  if(d.me)m.p=ML?ML.KX:'';
  if(d.f){const n=NF1(d.f.n),y=cut(d.f.m,80);m.f={n,m:y,s:d.f.b.length,x:'',b:new File([d.f.b],n,{type:y||'application/octet-stream'})};}
  const V=d.f&&c&&/^voice_([0-9a-f]{16})\.m4a$/i.exec(d.f.n),L=V&&c.x.get('v'+d.p+V[1].toLowerCase());
  if(L){
    const v=L.f.L,g=()=>{L.f=m.f;RR1(c,L);};
    if(v&&!v.paused)v.onpause=g;else g();
    return;
  }
  if(!c){if(d.me)return;c=NC0({k:'m',i:d.p,n:m.n});CH.push(c);SV1();}
  if(t==='d'&&!d.me&&m.n!=='anon'&&c.n!==m.n){c.n=m.n;SV1();}
  MI1(c,m);
}
async function MS2(c,o){
  if(o.d)return;
  const x=!o.f&&!o.r&&QT?QO1(c,o.x):o.x;
  try{await MB0();}catch(e){return BT9(e);}
  const f=o.f,F=f&&{n:f.n,m:f.m,b:new Uint8Array(await o.b.arrayBuffer())};
  let m=QP1({i:'',p:ML.KX,n:NK,t:Date.now()/1000,x:f?'':x,me:true,s:0,...(f?{f:{...f,x:'',b:o.b}}:{})}),r;
  if(c.k==='m')for(const y of f?['']:SP1(x))m.i=ML.prv(c.i,y,F);
  else{r=await ML.pub(f?'':x,F);m.i=r.i;m.z=r.z;if(NB&&!f)NB.tx(x,r).catch(()=>{});}
  MI1(c,m);m=c.x.get(m.i)||m;
  if(r)r.e.then(n=>{if(m.s!==1)m.s=n?1:f?2:0;TM1(m);},()=>{m.s=2;TM1(m);});
}
async function MF2(f){
  const X=ML.mx();
  if(f.size<=X&&f.type!=='image/avif'||!/^image\/(jpeg|png|webp|avif)$/.test(f.type))return f;
  const i=await createImageBitmap(f);
  try{
    for(const[z,q]of[[1280,.7],[1024,.6],[800,.5],[640,.4],[480,.35]]){
      const k=Math.min(1,z/Math.max(i.width,i.height)),v=mk('canvas');
      v.width=i.width*k;v.height=i.height*k;v.getContext('2d').drawImage(i,0,0,v.width,v.height);
      const b=await new Promise(r=>v.toBlob(r,'image/webp',q));
      if(b&&b.size<=X)return new File([b],(f.name||'foto').replace(/\.\w+$/,'')+'.webp',{type:'image/webp'});
    }
  }finally{i.close();}
  return f;
}

let QT=null;
function QT1(m){
  QT=m;$('cw-qb-nm').textContent=m.a?'IA':m.n;$('cw-qb-tx').textContent=cut(PM(m),80);
  $('cw-qb').classList.add('on');setView('msgs');$('cw-mi').focus();
}
function QX1(){QT=null;$('cw-qb').classList.remove('on');}
$('cw-qb-x').onclick=QX1;

function SP1(t){
  const o=[];let s='';
  for(const w of t.split(/(?<=\s)/))for(const p of TE(w).length>240?w.match(/[\s\S]{1,60}/gu):[w]){if(TE(s+p).length>240){o.push(s);s='';}s+=p;}
  if(s.trim())o.push(s);
  return o;
}
function SD1(c,o){
  if(MK(c)){MS2(c,o);if(!o.d&&!o.r)QX1();return;}
  const t=Date.now(),q=o.d||(QT&&!o.a&&!o.r?QT.i:''),f=o.f;
  const T=[['n',NK],['ms',String(t%1000)],...(q?[['e',q]]:[]),...(o.a?[['ia','1']]:[]),...(f?[['x',f.x],['file-type',f.m],['size',String(f.s)],['name',f.n],...(f.k?[['encryption-algorithm','aes-gcm'],['decryption-key',f.k],['decryption-nonce',f.v]]:[]),...(f.h?[['sticker',f.h]]:[])]:[])];
  let x=o.d?'':f?f.u||'📎 '+f.n+' ('+fSz(f.s)+') https://cheagana.com/A/Secret_Chat':o.x,k=o.d?5:f?15:14,v,m;
  if(q&&!o.d&&(c.k==='z'||c.f==='b'&&!f))x=QO1(c,x);
  const st=s=>{if(m&&m.s!==1){m.s=s;TM1(m);}},ad=()=>{if(o.d)return;m=ME1(v);m.s=0;if(o.b)m.f.b=o.b;MI1(c,m);m=c.x.get(v.id);};
  if(c.k==='z'){
    v=N.finalizeEvent({kind:o.d?20005:20000,created_at:t/1000|0,tags:[['g',c.i],...T,['client','cheagana.com'],...(GP&&GP.startsWith(c.i)?[]:[['t','teleport']])],content:x},SK);
    ad();PB1(v,c.r||PV,st);
  }else if(c.k==='s'){
    v=N.finalizeEvent({kind:k,created_at:t/1000|0,tags:[['p',c.p],...T],content:x},SK);
    ad();PB4(WR1(c.q,c.p,JSON.stringify(v),1059,1),st);
  }else{
    v={kind:k,created_at:t/1000|0,tags:[['p',c.i],...T],content:x,pubkey:PK};v.id=N.getEventHash(v);
    c.a=1;ad();
    if(c.f==='b'){
      if(!o.d)(f&&f.g?[f.g]:SP1(x)).forEach((y,k)=>BW1(c.i,BX1(UU1(v.id,k),y),t,st).catch(()=>st(2)));
    }else PB4(GW1(v,c.i),st);
    if(c.i!==PK)PB1(GW1(v,PK),PV,()=>{});
  }
  if(!o.d&&!o.a&&!o.r)QX1();
}
function SM1(){
  const v=$('cw-mi').value.trim().slice(0,MX);
  if(!v||!CU||!N&&!MK(CU))return;
  SD1(CU,{x:v});
  $('cw-mi').value='';$('cw-mi').style.height='';MB1();
}
$('cw-sn').onclick=()=>{if(MR)GR2(1);else if($('cw-mi').value.trim()||!self.MediaRecorder)SM1();else if(CU&&(N||MK(CU)))GR1();};
$('cw-mi').addEventListener('keydown',e=>{if(e.key==='Enter'&&!e.shiftKey&&!e.isComposing){e.preventDefault();SM1();}});
$('cw-mi').addEventListener('input',function(){this.style.height='';this.style.height=Math.min(this.scrollHeight,110)+'px';MB1();});

async function IR1(f){
  if(!/^image\/(jpeg|png|webp)$/.test(f.type)||f.type!=='image/jpeg'&&f.size<6e5)return f;
  try{
    const i=await createImageBitmap(f),k=Math.min(1,1600/Math.max(i.width,i.height)),v=mk('canvas');
    v.width=i.width*k;v.height=i.height*k;v.getContext('2d').drawImage(i,0,0,v.width,v.height);i.close();
    const b=await new Promise(r=>v.toBlob(r,'image/webp',.8));
    return b?new File([b],(f.name||'foto').replace(/\.\w+$/,'')+'.webp',{type:'image/webp'}):f;
  }catch(e){return f;}
}
const UA1=async(x,a)=>{
  const k=new Uint8Array(await crypto.subtle.digest('SHA-256',new Uint8Array([...SK,...UH(x)]))),t=NW();
  return'Nostr '+btoa(JSON.stringify(N.finalizeEvent({kind:24242,created_at:t-60,tags:[['t',a],['x',x],['expiration',String(t+3600)]],content:a},k)));
};
async function UD1(f){
  const x=f&&f.u&&!f.h&&MUP5(f.u);if(!x)return;
  const L=LJ('cw_u',{});
  for(const k in L)if(L[k][1].includes(x))delete L[k];
  LS2('cw_u',JSON.stringify(L));
  MUP7(x,await UA1(x,'delete'));
}
async function UP1(f,x,P,j){
  const L=LJ('cw_u',{}),K=x+(P?'p':j?'j':''),U=async(b,n,h,e)=>{const a=await UA1(h,'upload');return MUP3(b,h,a,e).catch(()=>MUP1(b,n,24));};
  for(const k in L)if(L[k][0]<NW()-(MUP2.test(L[k][1])?43200:2592000))delete L[k];
  if(L[K]&&!await MUP6(L[K][1]))delete L[K];
  if(!L[K]){
    if(P)L[K]=[NW(),await U(f,f.name||'archivo',x,(/\.\w{1,5}$/.exec(f.name||'')||[''])[0].toLowerCase())];
    else{
      const k=RB(32),v=RB(12),b=await crypto.subtle.encrypt({name:'AES-GCM',iv:v},await crypto.subtle.importKey('raw',k,'AES-GCM',false,['encrypt']),await f.arrayBuffer()),B=new Blob(j?[v,b]:[b]),h=await SK_H(B);
      L[K]=[NW(),await U(B,HX(RB(6))+'.bin',h),HX(k),j?'':HX(v),j?h:''];
    }
  }
  LS2('cw_u',JSON.stringify(L));
  return L[K];
}
async function SF1(f,h,c=CU){
  if(!c)return;
  if(MK(c)){
    try{await MB0();}catch(e){return BT9(e);}
    const s=SY1(h?'Enviando sticker...':'Enviando archivo...');
    try{f=await MF2(f);if(f.size>ML.mx())throw 0;MS2(c,{f:{n:NF1(f.name),m:f.type||'application/octet-stream',s:f.size,h},b:f});}
    catch(e){showToast('Por Bluetooth pasa hasta '+fSz(ML.mx()));}
    return s.remove();
  }
  if(f.size>EV_X&&c.f==='b')return showToast('bitchat recibe hasta 10 MB');
  const s=SY1(h?'Enviando sticker...':'Enviando archivo...');
  try{
    if(!h)f=await IR1(f);
    const P=c.k==='z'||c.f==='b',j=c.f==='b'&&c.j&&f.size<=2097152&&/^(image\/(jpeg|png|webp)|audio\/(mp4|mpeg|ogg|aac))$/.test(f.type),z={u:'',n:NF1(f.name),s:f.size,m:f.type||'application/octet-stream',h,x:''};
    if(f.size<=EV_X)try{
      z.x=await SK_H(f);
      const u=await UP1(f,z.x,P&&!j,j);
      z.u=u[1];z.k=u[2];z.v=u[3];
      if(j)z.g='[bitchat-media:v1:'+B6(TE(JSON.stringify({v:1,u:z.u,k:B6(UH(z.k)),h:u[4],p:z.x,m:z.m,n:z.n,s:z.s})))+']';
    }catch(e){if(h||c.f==='b')throw e;z.x='';}
    if(!z.x)z.x=await SV2(z,f,1,p=>{s.textContent='Preparando '+Math.round(p*100)+'%...';});
    if(!h&&f.size<=FT1())FP1(PK,z.x,f).catch(()=>{});
    SD1(c,{f:z,b:f});
  }catch(e){showToast('Error Archivo');}
  s.remove();
}
$('cw-fl').onchange=function(){const f=this.files[0];this.value='';if(f)SF1(f);};

let MR=null;
async function GR1(){
  let s;
  try{s=await navigator.mediaDevices.getUserMedia({audio:true});}catch(e){return showToast('Sin acceso al microfono');}
  const c=CU,M=c&&MK(c),t=['audio/mp4;codecs=mp4a.40.2','audio/mp4','audio/ogg;codecs=opus','audio/webm;codecs=opus'].find(x=>MediaRecorder.isTypeSupported(x)),r=new MediaRecorder(s,{...(t?{mimeType:t}:{}),audioBitsPerSecond:M?16000:32000}),L=[],a=Date.now();
  const k=setInterval(()=>{const n=(Date.now()-a)/1000|0;$('cw-rt').textContent='🔴 '+(n/60|0)+':'+String(n%60).padStart(2,'0');if(n>(M?44:299))GR2(1);},250);
  r.ondataavailable=e=>{if(e.data.size)L.push(e.data);};
  r.onstop=()=>{
    clearInterval(k);s.getTracks().forEach(t=>t.stop());MR=null;
    $('cw-ib').classList.remove('rec');MB1();
    const m=(r.mimeType||'audio/webm').split(';')[0];
    if(r.ok&&CU===c&&L.length)SF1(new File(L,'voz.'+({'audio/mp4':'m4a','audio/ogg':'ogg'}[m]||'webm'),{type:m}));
  };
  if(!c)return s.getTracks().forEach(t=>t.stop());
  MR=r;r.start();$('cw-rt').textContent='🔴 0:00';$('cw-ib').classList.add('rec');MB1();
}
const GR2=k=>{if(MR){MR.ok=k;if(MR.state!=='inactive')MR.stop();}};
const MB1=()=>{$('cw-sn').textContent=MR||$('cw-mi').value.trim()||!self.MediaRecorder?'➤':'🎤';};
$('cw-rx').onclick=()=>GR2(0);
MB1();

let VW='msgs';
function setView(v){
  VW=v;
  $('cw-participants').classList.toggle('on',v==='participants');
  $('cw-sp').classList.toggle('on',v==='stickers');
  $('cw-msgs').classList.toggle('hid',v!=='msgs');
  if(v==='participants')RP1();
  if(v==='stickers')SK_R();
  MW1(v==='muro');
  if(v==='msgs'){const g=$('cw-msgs');g.scrollTop=g.scrollHeight;}
}
let MW=null;
function MW1(a){
  const e=$('cw-mu'),c=CU;
  e.classList.toggle('on',a);$('cw-mb').setAttribute('aria-pressed',a);
  if(!a){if(MW){MW.then(m=>m&&m.fin());MW=null;}return;}
  const w=MW=import('/web/js/lib/Muro.js').then(m=>w===MW&&!FI?m.MU1(e,{g:c.i,l:GP,P,N}):null,()=>{showToast('Error de conexion');return null;});
}
$('cw-mb').onclick=()=>setView(VW==='muro'?'msgs':'muro');
$('cw-bp').onclick=()=>setView(VW==='participants'?'msgs':'participants');
$('cw-be').onclick=()=>setView(VW==='stickers'?'msgs':'stickers');
function RP1(){
  const w=$('cw-participants'),c=CU;w.replaceChildren();if(!c)return;
  const A=(n,p,f)=>{
    const b=mk('button','cw-bubble'),i=mk('div','cw-bubble-c',n.slice(0,2).toUpperCase());i.style.background=CO(p);
    b.append(i,mk('div','cw-bubble-n',n));b.onclick=f||null;w.append(b);
  };
  A(NK+' (vos)'+(IA1.on?' 🧠':''),PK);
  ON(c).filter(([p])=>!BL.has(p)).sort((a,b)=>!!b[1].n-!!a[1].n||b[1].t-a[1].t).slice(0,150).forEach(([p,o])=>{const n=o.n||'anon#'+p.slice(-4);A(n+(o.a?' 🧠':''),p,()=>OP1(c,null,{p,n}));});
  for(const p in BL.m)if(BL.has(p))A('🚫 '+BL.m[p][1],p,()=>OP1(c,null,{p,n:BL.m[p][1]}));
  if(IAH()){const b=mk('button','','📝 Resumen de la IA');b.style.flex='0 0 100%';b.onclick=()=>{setView('msgs');IA_RQ1();};w.append(b);}
}

let PI=0;
async function EN1(c){
  try{if(MK(c))await MB0();else{await NL1();if(c.k==='s')await RO1(c);}}catch(e){return MK(c)?BT9(e):showToast('Error de conexion');}
  if(FI||CU===c)return;
  const h=CU&&history.state&&history.state.CW===TK;
  if(CU)LE1();
  CU=c;TK=Math.random();
  const s=h?window.__HS2:window.__HS3;if(s)s('CW',TK);
  UB1('ac');$('cw-si').value='';
  $('cw-ch-nm').textContent=c.n;
  $('cw-ch-inv').style.display=/[pbm]/.test(c.k)?'none':'';$('cw-bp').style.display=PV1(c)?'none':'';$('cw-mb').style.display=c.k==='z'?'':'none';
  $('cw-bi').style.display=c.k==='s'&&self.LanguageModel?'':'none';
  $('cw-lobby').classList.add('hid');$('cw-chat').classList.add('on');
  const g=$('cw-msgs');g.replaceChildren();
  c.m.forEach(m=>{m.r=0;g.append(m.e=RE1(c,m));});
  setView('msgs');
  if(c.m.length)c.v=Math.max(c.v,c.m[c.m.length-1].t);
  RD1(c);
  SV1();UI1();IA_UI1();SH1();
  if(c.k==='b')NZ2();
  if(c.k==='z')await ZO1(c);
  else setTimeout(()=>{if(CU===c&&(c.k==='b'||!c.m.length))c.y=SY1(c.k==='b'?'🌎 Te lee cualquiera que pase cerca y, por internet, la gente a ~1 km: tu zona queda a la vista. Los mensajes duran 7 dias y no se pueden borrar':c.k==='m'?'Si ahora no esta cerca, otros se lo llevan cerrado, hasta 7 dias':c.k==='p'?(c.f==='b'?'Solo le llega si tiene bitchat abierto en la misma zona':'Le llega aunque no este conectado'):c.w?'Sin mensajes todavia. Si esperabas una conversacion, revisa la contrasena':'Sin mensajes todavia. Se guardan 30 dias para los que entren despues');},3000);
  if(CU!==c)return;
  PS1(c);clearInterval(PI);
  PI=setInterval(()=>{if(!document.hidden)PS1(CU);OL1();},60000);
}
function LE1(){
  const c=CU;if(!c)return;
  GR2(0);IA_OF1();
  if(self.speechSynthesis)speechSynthesis.cancel();
  if(c.k==='s')PS1(c,[['x','1']]);
  UB1('zona');clearInterval(PI);MW1(false);
  CU=null;c.o.clear();
  c.m.forEach(m=>{m.e=null;});
  if(c.k==='z'){c.m=[];c.x.clear();}
  $('cw-msgs').replaceChildren();QX1();
  $('cw-ia').classList.remove('on');$('cw-iv').classList.remove('on');
  $('cw-chat').classList.remove('on');$('cw-lobby').classList.remove('hid');
  SV1();LB1();
}
$('cw-bk').onclick=()=>{if(history.state&&history.state.CW===TK)history.back();else LE1();};
const HB=()=>{
  if(AW||!CU||history.state&&history.state.CW===TK)return;
  const d=document.querySelectorAll('dialog.cw-dlg[open]');
  if(!d.length||!window.__HS3)return LE1();
  d.forEach(x=>x.close());window.__HS3('CW',TK);
};
DOC.addEventListener('contentState',HB);

const IC=c=>c.k==='z'?'z-'+c.i:c.i;
async function IV1(){
  const p=$('cw-iv'),q=mk('div');
  p.classList.add('on');p.replaceChildren(q);
  if(CU.w)p.append(mk('div','cw-nt','El enlace no lleva la contrasena: pasala aparte'));
  try{(await SL()).SL_Q1(q,IC(CU),150);}catch(e){q.textContent='QR no disponible';}
}
$('cw-ch-inv').onclick=()=>{const p=$('cw-iv');if(p.classList.contains('on'))p.classList.remove('on');else IV1();};

function RW1(i,n,s,f,x){
  const d=mk('div','cw-room'),t=mk('div','cw-room-tx');
  t.append(mk('div','cw-room-nm',n),mk('div','cw-room-sb',s));
  d.append(mk('div','cw-room-ic',i),t,...(x||[]));d.onclick=f;
  return d;
}
function LB1(){
  const f=$('cw-si').value.trim().toLowerCase(),l=$('cw-list');
  const A=CH.filter(c=>(!c.z||c.m.length)&&!(c.k==='p'&&BL.has(c.i))&&(!f||(c.n+' '+c.i).toLowerCase().includes(f))).sort((a,b)=>(b.m.length?b.m[b.m.length-1].t:b.v)-(a.m.length?a.m[a.m.length-1].t:a.v));
  l.replaceChildren(...A.map(c=>{
    const u=c.m.filter(m=>(m.r||m.t>c.v)&&!m.me&&!m.h&&!BL.has(m.p)).length,m=c.m.filter(m=>!BL.has(m.p)).pop(),x=[];
    if(u)x.push(mk('span','cw-un',u>99?'99+':u));
    const r=mk('button','cw-room-rm','✕');r.title='Quitar';
    r.onclick=e=>{
      e.stopPropagation();
      if(PV1(c)){c.z=Date.now()/1000;c.m=[];c.x.clear();}
      else{CH.splice(CH.indexOf(c),1);if(c.p)UB1(c.p.slice(0,20));if(c.k==='b')BT0();}
      SV1();LB1();
    };
    x.push(r);
    return RW1(c.k==='z'?'🌎':MK(c)?'📶':c.k==='p'?'🧑':c.w?'🔒':'🔗',c.n,m?(m.me?'Vos: ':PV1(c)?'':m.n+': ')+PM(m):c.k==='z'?'Sala publica #'+c.i:c.k==='b'?'Gente cerca, por Bluetooth':c.k==='m'?'Privado por Bluetooth':c.k==='p'?'Mensaje privado':'Sala privada',()=>NK1(()=>EN1(c)),x);
  }));
  if(!A.length)l.append(mk('div','cw-empty',f?'Sin resultados':'Sin chats todavia. Toca + para crear una sala privada o entra a una publica.'));
  LZ1();
}

let LV='p',GP='',AZ=new Map(),AT=0;
function ZX1(g){
  let c=CH.find(x=>x.k==='z'&&x.i===g);
  if(!c){c=NC0({k:'z',i:g,n:ZN1(g),v:NW()});CH.push(c);SV1();}
  EN1(c);
}
function LZ1(){
  const l=$('cw-zl'),f=$('cw-si').value.trim().toLowerCase().replace(/^#/,''),R=[],A=(g,n,s)=>R.push(RW1('🌎',n,s,()=>NK1(()=>ZX1(g))));
  $('cw-zp').setAttribute('aria-pressed',LV==='p');$('cw-zm').setAttribute('aria-pressed',LV==='m');$('cw-za').setAttribute('aria-pressed',LV==='a');
  if(f.length>1&&ZR.test(f))A(f,ZN1(f),'Entrar a la zona #'+f);
  if(LV==='p')Object.keys(ZP).forEach(g=>A(g,ZP[g],'#'+g));
  else if(LV==='m')[2,4,5,6,7].forEach(n=>{const g=GP.slice(0,n);A(g,ZV[n]+(ZP[g]?' · '+ZP[g]:''),'#'+g);});
  else{
    const Z=[...AZ].sort((a,b)=>b[1].p.size-a[1].p.size||b[1].m.size-a[1].m.size).slice(0,60);
    Z.forEach(([g,a])=>A(g,ZN1(g),'#'+g+' · '+a.p.size+(a.p.size>1?' personas':' persona')+(a.m.size?' · '+a.m.size+(a.m.size>1?' mensajes':' mensaje')+' en la ultima hora':'')));
    if(!Z.length)R.push(mk('div','cw-empty','Buscando gente...'));
  }
  l.replaceChildren(...R);
}
$('cw-zp').onclick=()=>{UB1('ac');LV='p';LZ1();};
$('cw-zm').onclick=()=>{
  UB1('ac');
  if(GP){LV='m';return LZ1();}
  if(!navigator.geolocation)return showToast('Sin acceso a la ubicacion');
  showToast('Buscando ubicacion...');
  navigator.geolocation.getCurrentPosition(p=>{GP=GE1(p.coords.latitude,p.coords.longitude,8);LV='m';LS2('UBI','1');if(!FI)LZ1();},()=>showToast('Sin acceso a la ubicacion'),{maximumAge:300000,timeout:15000});
};
$('cw-za').onclick=async()=>{
  LV='a';AZ.clear();LZ1();
  const[[a,b]]=await Promise.all([ZC1(),PL1()]),R=[...new Set(['6e','69','d2','9g','dr','9q','u0','gc','ez','sz','tt','xn','w4','ke'].flatMap(g=>ZN2(a.length?a:b,g,1)).concat(PV))];
  if(LV!=='a'||CU||FI)return;
  SB1('ac',R,()=>[{kinds:[20000],since:NW()-3600,limit:300},{kinds:[20001],since:NW()-300,limit:500}],v=>{
    const g=TG(v,'g');if(!g||!ZR.test(g))return;
    let z=AZ.get(g);if(!z)AZ.set(g,z={p:new Set(),m:new Set()});
    z.p.add(v.pubkey);if(v.kind===20000)z.m.add(v.id);
    if(!AT)AT=setTimeout(()=>{AT=0;if(LV==='a'&&!CU&&!FI)LZ1();},1000);
  });
};
$('cw-si').oninput=LB1;
$('cw-zbt').onclick=()=>NK1(()=>{let c=CH.find(x=>x.k==='b');if(!c){c=NC0({k:'b',i:'cerca',v:NW()});CH.push(c);SV1();}EN1(c);});
Promise.resolve(window.__AP1).then(()=>{if(FI||!BTC())return;$('cw-zbt').style.display='';if(navigator.onLine)import('/web/js/lib/Malla.js').catch(()=>{});});

const SG=()=>{let s='sala-';for(const x of crypto.getRandomValues(new Uint32Array(10)))s+='abcdefghjkmnpqrstuvwxyz23456789'[x%31];return s;};
function CO1(t){
  t=String(t||'').trim();try{t=decodeURIComponent(t);}catch(e){}
  t=t.split('#').pop().trim();
  if(/^npub1[a-z0-9]{58}$/.test(t))try{return{k:'p',i:N.nd(t).data};}catch(e){return null;}
  const z=/^z-([0-9b-hjkmnp-z]{1,12})$/.exec(t);
  return z?{k:'z',i:z[1]}:/^[A-Za-z0-9_-]{1,64}$/.test(t)?{k:'s',i:t}:null;
}
function AD1(t){
  $('cw-ad-rid').value=t;$('cw-ad-rpw').value='';PB2();DO('cw-m-add');
}
const PB2=()=>{$('cw-ad-pb').style.display=/(^|#)(z-|npub1)/.test($('cw-ad-rid').value)?'none':'';};
$('cw-ad-rid').oninput=PB2;
$('cw-new').onclick=()=>AD1(SG());
$('cw-qr').onclick=()=>{AD1('');$('cw-ad-sc').onclick();};
$('cw-ad-rid-gen').onclick=()=>{$('cw-ad-rid').value=SG();PB2();};
$('cw-ad-cx').onclick=()=>DC('cw-m-add');
$('cw-ad-ok').onclick=async()=>{
  try{await NL1();}catch(e){return showToast('Error de conexion');}
  const o=CO1($('cw-ad-rid').value),w=$('cw-ad-rpw').value.trim();
  if(!o)return showToast('Codigo invalido');
  DC('cw-m-add');
  NK1(()=>{
    if(o.k==='z')return ZX1(o.i);
    if(o.k==='p')return DM1(o.i,'anon#'+o.i.slice(-4));
    let c=CH.find(x=>x.k==='s'&&x.i===o.i&&(x.w||'')===w);
    if(c)return EN1(c);
    c=NC0({k:'s',i:o.i,n:o.i,w,v:NW()});CH.push(c);SV1();
    EN1(c).then(()=>{
      if(CU!==c||LK===o.i)return;
      IV1();
      SL().then(m=>navigator.clipboard.writeText(m.SL_U1(o.i))).then(()=>showToast('Enlace copiado al portapapeles'),()=>{});
    });
  });
};

let QR=null;
const QK=c=>{if(c)Promise.resolve().then(()=>c.stop()).catch(()=>{}).then(()=>{try{c.clear();}catch(e){}});};
function QX2(){const c=QR;QR=null;QK(c);if($('cw-sc').classList.contains('on')){$('cw-sc').classList.remove('on');DO('cw-m-add');}}
$('cw-sx').onclick=QX2;
$('cw-ad-sc').onclick=async()=>{
  if(QR)return;
  DC('cw-m-add');$('cw-sc').classList.add('on');
  try{
    await NL1();
    if(!self.Html5Qrcode)await new Promise((a,b)=>{const e=mk('script');e.src='web/js/lib/Html5Qrcode/html5-qrcode.min.js';e.onload=a;e.onerror=b;document.head.appendChild(e);});
    $('cw-rd').replaceChildren();
    const i=new Html5Qrcode('cw-rd');QR=i;
    await i.start({facingMode:'environment'},{fps:10,qrbox:{width:240,height:240}},t=>{
      if(!CO1(t))return;
      $('cw-ad-rid').value=String(t).trim().split('#').pop();PB2();QX2();
    },()=>{});
    if(QR!==i)QK(i);
  }catch(e){QX2();showToast('Error camara');}
};

let SK_B=false;
const SK_F=()=>OD1('Stickers');
async function SK_S(n,b){const w=await(await(await SK_F()).getFileHandle(n,{create:true})).createWritable();await w.write(b);await w.close();}
async function SK_L(n){const f=await(await(await SK_F()).getFileHandle(n)).getFile();return new File([f],n,{type:n.endsWith('.avif')?'image/avif':'image/webp'});}
async function SK_H(b){return HX(new Uint8Array(await crypto.subtle.digest('SHA-256',await b.arrayBuffer())));}
async function SK_R(){
  const g=$('cw-sp'),a=mk('button','cw-sp-add','+'),q=mk('button','cw-sp-add','🗑️'),L=[];
  q.title='Quitar stickers';q.setAttribute('aria-pressed',SK_B);q.onclick=()=>{SK_B=!SK_B;SK_R();};
  a.onclick=()=>$('cw-sp-file').click();
  try{for await(const[n,h]of(await SK_F()).entries())if(h.kind==='file')L.push(n);}catch(e){}
  g.replaceChildren(a,q,...(await Promise.all(L.map(async n=>{
    const b=mk('button','cw-sp-item');
    try{const f=await SK_L(n);b.append(imgB(f));b.onclick=()=>{if(SK_B)SK_F().then(d=>d.removeEntry(n)).then(SK_R);else{setView('msgs');SF1(f,n);}};}catch(e){b.hidden=true;}
    return b;
  }))));
}
$('cw-sp-file').onchange=async function(){
  const f=this.files[0];this.value='';if(!f)return;
  let b=f,x='avif';
  try{
    if(f.type!=='image/avif'){
      const i=await createImageBitmap(f),v=mk('canvas');v.width=v.height=256;
      const k=Math.min(256/i.width,256/i.height);
      v.getContext('2d').drawImage(i,(256-i.width*k)/2,(256-i.height*k)/2,i.width*k,i.height*k);i.close();
      b=await new Promise(r=>v.toBlob(r,'image/webp',.85));x='webp';
    }
    if(!b||b.size>SX)return showToast('El sticker debe pesar menos de 1MB');
    await SK_S(await SK_H(b)+'.'+x,b);SK_R();
  }catch(e){showToast('Error Imagen');}
};

const IA_OP={expectedInputs:[{type:'text',languages:['es']}],expectedOutputs:[{type:'text',languages:['es']}]};
const IA_SC={type:'object',properties:{responder:{type:'boolean'},mensaje:{type:'string'}},required:['responder','mensaje']};
const IA_DEF='Sos un integrante mas de este chat grupal y te llamas IA. Cada mensaje llega como "Nombre: texto". Participa como un integrante mas del grupo, manteniendo la coherencia con todo el contexto de la conversacion.';
let IA1={on:false,s:null,b:false,r:false,w:false,t:0,q:[],ac:null,nc:false},IA_VO=LS1('cw_vo')!=='0',IA_SYS=LS1('cw_ia')||IA_DEF;
const IAH=()=>IA1.on?PK:CU&&(ON(CU).find(([,o])=>o.a)||[])[0];
const IA_T=m=>(m.a?'IA':m.n)+': '+(m.f?m.f.h?'(envio un sticker)':'(envio el archivo '+m.f.n+')':m.x);
const IA_C=n=>CU.m.filter(m=>!m.h&&!BL.has(m.p)).slice(-n).map(IA_T).join('\n');
function IA_UI1(){
  const h=CU&&IAH();
  $('cw-bs').style.display=h&&self.speechSynthesis?'':'none';
  $('cw-bs').style.opacity=IA_VO?1:.4;
  $('cw-ia-on').textContent=IA1.on?'Dejar de prestar mi IA':'Prestar mi IA';
  $('cw-iaw').style.display=IA1.w||CU&&ON(CU).some(([,o])=>o.w)?'block':'none';
  IA_CX1();
}
function IA_CX1(){
  const s=IA1.s;
  if(IA1.on&&s&&typeof s.contextUsage==='number')$('cw-ia-st').textContent='IA activa · contexto '+s.contextUsage+' / '+s.contextWindow;
}
function IA_V1(t){
  if(!IA_VO||!self.speechSynthesis||!t)return;
  const u=new SpeechSynthesisUtterance(t.replace(/[*_#`>~|]/g,'')),v=speechSynthesis.getVoices().find(x=>/^es/i.test(x.lang));
  if(v)u.voice=v;
  u.lang=v&&v.lang||'es';
  speechSynthesis.speak(u);
}
async function IA_MK1(mon){
  const x=IA_C(40),s=await LanguageModel.create({...IA_OP,initialPrompts:[{role:'system',content:IA_SYS+(x?'\n\nConversacion hasta ahora:\n'+x:'')}],signal:IA1.ac.signal,...(mon?{monitor:mon}:{})});
  s.addEventListener('contextoverflow',()=>SY1('La IA olvido los mensajes mas viejos'));
  return s;
}
async function IA_ON1(){
  if(IA1.on)return IA_OF1();
  const c=CU;if(!c||c.k!=='s')return;
  if(IAH())return showToast('Ya hay una IA en la sala');
  const st=$('cw-ia-st'),bt=$('cw-ia-on');
  let a;
  try{a=await LanguageModel.availability(IA_OP);}catch(e){a='unavailable';}
  if(a==='unavailable'){st.textContent='Este equipo no tiene IA integrada';return;}
  st.textContent=a==='available'?'Iniciando IA...':'Bajando el modelo...';
  bt.disabled=true;
  IA1.ac=new AbortController();
  try{IA1.s=await IA_MK1(m=>m.addEventListener('downloadprogress',e=>{st.textContent='Bajando el modelo '+Math.round((e.loaded||0)*100)+'%';}));}
  catch(e){st.textContent='Error IA '+(e&&e.name||'');bt.disabled=false;return;}
  bt.disabled=false;
  if(CU!==c){try{IA1.s.destroy();}catch(e){}IA1.s=null;return;}
  IA1.on=true;IA1.nc=false;IA1.t=Date.now()/1000;
  PS1(c);SY1('Prestaste tu IA a la sala');IA_UI1();
}
function IA_OF1(y){
  if(!IA1.on&&!IA1.s)return;
  IA1.on=IA1.w=false;IA1.q=[];
  try{if(IA1.ac)IA1.ac.abort();}catch(e){}
  try{if(IA1.s)IA1.s.destroy();}catch(e){}
  IA1.s=null;PS1(CU);
  $('cw-ia-st').textContent='';
  if(y)showToast(y);
  IA_UI1();
}
function IA_W1(v){IA1.w=!!v;PS1(CU);IA_UI1();}
function IA_F1(m){IA1.q.push(IA_T(m));IA_PU1();}
async function IA_AS1(t){
  const o={signal:IA1.ac.signal};
  if(!IA1.nc){
    try{const j=JSON.parse(await IA1.s.prompt(t,{...o,responseConstraint:IA_SC}));return j.responder?String(j.mensaje||''):'';}
    catch(e){if(e&&(e.name==='NotSupportedError'||e.name==='TypeError'))IA1.nc=true;else throw e;}
  }
  return IA1.s.prompt(t,o);
}
function IA_SY1(v){
  v=cut(v).trim();
  if(!v||!IA1.on)return;
  SD1(CU,{x:v,a:1});IA_V1(v);
}
async function IA_PU1(){
  if(IA1.b)return;
  IA1.b=true;
  while(IA1.on&&IA1.q.length){
    const t=IA1.q.splice(0).join('\n');
    IA_W1(1);
    try{IA_SY1(await IA_AS1(t));}
    catch(e){
      if(e&&e.name==='QuotaExceededError'&&IA1.on){
        try{IA1.s.destroy();}catch(x){}
        try{IA1.s=await IA_MK1();SY1('La IA arranca de cero');IA_SY1(await IA_AS1(t));}catch(x){SY1('Error IA');}
      }else if(IA1.on&&!(e&&e.name==='AbortError'))SY1('Error IA '+(e&&e.name||''));
    }
    if(IA1.on)IA_W1(0);
    IA_CX1();
  }
  IA1.b=false;
}
async function IA_RS1(){
  if(!IA1.on||IA1.r)return;
  IA1.r=true;IA_W1(1);
  let s;
  try{
    s=await LanguageModel.create({...IA_OP,signal:IA1.ac.signal});
    IA_SY1(await s.prompt('Resume esta conversacion con una linea por participante: su postura o sus aportes principales.\n\n'+IA_C(80),{signal:IA1.ac.signal}));
  }catch(e){if(IA1.on)SY1('Error IA');}
  try{if(s)s.destroy();}catch(x){}
  IA1.r=false;
  if(IA1.on)IA_W1(0);
}
function IA_RQ1(){const h=IAH();if(h===PK)IA_RS1();else if(h)PS1(CU,[['ir',h]]);}
$('cw-bi').onclick=()=>{if($('cw-ia').classList.toggle('on')){$('cw-ia-sy').value=IA_SYS;IA_CX1();}};
$('cw-ia-on').onclick=IA_ON1;
$('cw-ia-ap').onclick=async()=>{
  IA_SYS=cut($('cw-ia-sy').value).trim()||IA_DEF;
  if(IA_SYS===IA_DEF)try{localStorage.removeItem('cw_ia');}catch(e){}else LS2('cw_ia',IA_SYS);
  $('cw-ia').classList.remove('on');
  if(!IA1.on)return;
  try{IA1.s.destroy();}catch(e){}
  try{IA1.s=await IA_MK1();SY1('La IA arranca de cero');}catch(e){IA_OF1('Error IA');}
};
$('cw-bs').onclick=()=>{
  IA_VO=!IA_VO;LS2('cw_vo',IA_VO?'1':'0');
  if(!IA_VO&&self.speechSynthesis)speechSynthesis.cancel();
  IA_UI1();
};

let SH=null;
async function SH0(){
  try{
    const C={cacheName:'share-pending'},r=await caches.match('/__share_data',C);
    const d=r&&Date.now()<=+r.headers.get('X-Expires')?await r.json():null;
    if(d)d.f=await Promise.all(d.files.map(async b=>new File([await(await caches.match(b.key,C)).blob()],b.name,{type:b.type||'application/octet-stream'})));
    SH=d&&(d.f.length||d.text||d.url)?d:null;
    $('cw-share-banner').style.display=SH?'block':'none';
    SH1();
  }catch(e){}
}
function SH1(){
  if(!SH||!CU)return;
  $('cw-share-prompt-tx').textContent='Enviar '+(SH.f.length>1?SH.f.length+' archivos':'"'+(SH.f.length?SH.f[0].name:SH.text||SH.url)+'"')+' a este chat?';
  $('cw-share-prompt').style.display='flex';
}
function SH2(){
  SH=null;$('cw-share-banner').style.display=$('cw-share-prompt').style.display='none';
  return caches.delete('share-pending').catch(()=>{});
}
$('cw-share-send').onclick=async()=>{
  if(!SH||!CU)return;
  const s=SH,c=CU;
  SH2();
  if(!s.f.length)return SD1(c,{x:cut([s.text,s.url].filter(Boolean).join(' '))});
  for(const f of s.f)await SF1(f,'',c);
};
$('cw-share-discard').onclick=SH2;
const SHE=e=>{if(AW)return;e.preventDefault();SH0();};

const VW1=self.visualViewport,VP=()=>{
  const s=$('cw-chat').style,f=CU&&matchMedia('(max-width:700px),(pointer:coarse)').matches;
  s.height=f?VW1.height+'px':'';s.top=f?VW1.offsetTop+'px':'';
  if(f&&VW==='msgs'){const g=$('cw-msgs');if(g.scrollHeight-g.scrollTop-g.clientHeight<400)g.scrollTop=g.scrollHeight;}
};
if(VW1){VW1.addEventListener('resize',VP);VW1.addEventListener('scroll',VP);}
const VI=()=>{if(AN&&AW&&!document.hidden)AT1(...AN);if(NB)NB.v(!document.hidden);if(!document.hidden){RV1();NZ2();if(CU){if(CU.m.length)CU.v=Math.max(CU.v,CU.m[CU.m.length-1].t);RD1(CU);PS1(CU);}}};
document.addEventListener('visibilitychange',VI);
const NB2=()=>{RV1();NB1();};
window.addEventListener('online',NB2);
function TD1(){
  if(FI)return;
  if(CU)LE1();
  FI=true;window.__CW=null;DOC.removeEventListener('contentUnload',UN1);QX2();clearTimeout(LU);SV1();
  clearInterval(WI);BT0();if(LW&&LW.release)LW.release();if(WT)WT.then(w=>w.destroy()).catch(()=>{});
  HC2('0');
  if(P)P.fin();
  document.querySelectorAll('dialog.cw-dlg').forEach(d=>{if(d.open)d.close();});
  document.body.style.overflow='';
  document.removeEventListener('visibilitychange',VI);
  window.removeEventListener('online',NB2);window.removeEventListener('beforeunload',BU1);window.removeEventListener('pagehide',PH1);
  DOC.removeEventListener('contentState',HB);
  DOC.removeEventListener('compartido',SHE);
  if(VW1){VW1.removeEventListener('resize',VP);VW1.removeEventListener('scroll',VP);}
  if(DQ)DQ.style.display=DQD||'';
}
function UN1(){
  if(FI||AW)return;
  if(!window.__CW||!NK)return TD1();
  if(CU)LE1();
  QX2();document.querySelectorAll('dialog.cw-dlg[open]').forEach(d=>d.close());
  document.body.style.overflow='';
  if(DQ)DQ.style.display=DQD||'';
  AW=true;SH=null;
  const h=mk('div');h.id='CW0';h.hidden=true;h.append(RT);document.body.append(h);
}
let LK='';
const LK1=()=>{LK=String(window.__AN1||'').trim();if(/^(npub1[a-z0-9]{58}|[A-Za-z0-9_-]{1,64})$/.test(LK))AD1(LK);};
if(window.__APP)window.__CW={v(){
  const h=$('CW0');AW=false;document.currentScript.closest('.markdown-content').replaceWith(RT);if(h)h.remove();if(AE)AE.remove();
  if(DQ)DQ.style.display='none';
  const f=AO;AO=AN=null;
  ZM.then(()=>{if(FI||AW)return;LB1();SH0();ST0();setTimeout(f||LK1,60);},()=>{});
}};
DOC.addEventListener('contentUnload',UN1);
const BU1=e=>{if(AC)e.preventDefault();},PH1=e=>{if(!e.persisted)TD1();};
window.addEventListener('beforeunload',BU1);window.addEventListener('pagehide',PH1);

let SS=false;
function ST0(){
  if(SS||!NK)return;
  SS=true;
  HC2('1');
  if(CH.some(c=>c.k==='b'))MB0(1).catch(()=>{});
  FQ1().catch(()=>{});
  NL1().then(()=>{
    if(FI)return;
    SB1('yo',PV,()=>[{kinds:[1059],'#p':[PK],limit:100},{kinds:[21059],'#p':[PK],since:NW()-5}],IN1);
    CH.filter(c=>c.k==='s').forEach(c=>RO1(c).catch(()=>{}));
  }).catch(()=>{SS=false;showToast('Error de conexion');});
}
ZM.then(()=>{
  if(FI)return;
  LB1();ST0();
  DOC.addEventListener('compartido',SHE);
  if(!AW){SH0();LK1();}
},()=>{if(!FI)showToast('Error de conexion');});
}();
</script>
