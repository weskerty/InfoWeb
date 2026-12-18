Usa el telefono como parlante de la PC, manda el microfono o la camara, comparte la pantalla, pasa archivos y controla la PC desde el telefono. Directo entre los dos equipos, sin servidores en el medio.

<style>
#cpw{--cp-r:var(--r-md,16px);display:flex;flex-direction:column;gap:12px}
#cpw *{box-sizing:border-box}
#cpw button{cursor:pointer;font-family:inherit}
.cp-c{border:1px solid rgba(255,255,255,.1);border-radius:var(--cp-r);padding:14px}
.cp-c h3{margin:0 0 10px;border:none!important;font-size:1rem}
.cp-b{border:none;border-radius:var(--cp-r);padding:10px 14px;font-size:.85rem;background:rgba(255,255,255,.08);color:#fff}
.cp-b.on{background:var(--accent,#4ade80);color:#000;font-weight:600}
.cp-r{display:flex;gap:8px;flex-wrap:wrap;align-items:center}
.cp-h{font-size:.76rem;color:rgba(255,255,255,.55);margin:8px 0}
#cp-qr{text-align:center}
#cp-cd{text-align:center;font-size:1.6rem;font-weight:700;letter-spacing:.09em;margin:10px 0 2px}
#cp-in{flex:1;min-width:150px;padding:10px;border-radius:var(--cp-r);border:1px solid rgba(255,255,255,.15);background:rgba(0,0,0,.25);color:#fff;font-size:.9rem}
#cp-rx{font-size:.85rem;margin:10px 0 0}
#cp-rx:empty{display:none}
#cp-vw{position:relative;margin-top:10px;border-radius:var(--cp-r);overflow:hidden;background:#000;touch-action:none;user-select:none}
#cp-vw.cp-ct{min-height:45vh;outline:2px solid var(--accent,#4ade80)}
#cp-v{display:block;width:100%;max-height:70vh}
#cp-pad{margin-top:8px}
#cp-tx{flex:1;min-width:120px;padding:9px;border-radius:var(--cp-r);border:1px solid rgba(255,255,255,.15);background:rgba(0,0,0,.25);color:#fff}
#cp-cf{margin-top:10px;font-size:.85rem}
#cp-cf select{background:rgba(0,0,0,.3);color:#fff;border:1px solid rgba(255,255,255,.15);border-radius:8px;padding:4px}
#cp-bar{height:5px;border-radius:99px;background:rgba(255,255,255,.1);overflow:hidden;margin-top:8px}
#cp-bar i{display:block;height:100%;width:0;background:var(--accent,#4ade80)}
#cp-msg{font-size:.82rem;padding:9px 12px;border-radius:var(--cp-r);background:rgba(255,255,255,.06)}
#cp-msg:empty{display:none}
#cp-msg.err{background:rgba(248,113,113,.18);color:#fca5a5}
#cp-ask{position:fixed;inset:0;z-index:950;background:rgba(0,0,0,.85);display:flex;align-items:center;justify-content:center;padding:20px}
#cp-ask>div{background:#1b1b1d;border-radius:var(--cp-r);padding:20px;max-width:380px;text-align:center}
#cpw [hidden]{display:none!important}
</style>

<div id="cpw">
<div class="cp-c" id="cp-par" hidden>
<h3>Vincular equipos</h3>
<div id="cp-qr"></div>
<div id="cp-cd">...</div>
<p class="cp-h" style="text-align:center">Abre Control PC en el otro equipo y escanea este codigo, o escribe el suyo aca</p>
<div class="cp-r">
<input id="cp-in" placeholder="Codigo del otro equipo" autocomplete="off">
<button class="cp-b" id="cp-go">Unirse</button>
<button class="cp-b" id="cp-sc" title="Escanear con la camara">📷</button>
</div>
<div class="cp-r" style="margin-top:8px"><button class="cp-b" id="cp-rc" hidden></button></div>
</div>
<div class="cp-c" id="cp-rm" hidden>
<h3 id="cp-rm-t"></h3>
<p class="cp-h">Abre Control PC en ese equipo y se conectan solos</p>
<div class="cp-r"><button class="cp-b" id="cp-ot">Vincular otro equipo</button><button class="cp-b" id="cp-ol">Olvidar</button></div>
</div>
<div class="cp-c" id="cp-on" hidden>
<h3 id="cp-tt"></h3>
<div class="cp-r">
<button class="cp-b" id="cp-au" hidden></button>
<button class="cp-b" id="cp-mi">🎤 Microfono</button>
<button class="cp-b" id="cp-ca">📷 Camara</button>
<button class="cp-b" id="cp-pa" hidden>🖥️ Pantalla</button>
<button class="cp-b" id="cp-fi">📁 Archivo</button>
<button class="cp-b" id="cp-ct" hidden>🖱️ Controlar PC</button>
</div>
<div id="cp-rx"></div>
<div class="cp-r" id="cp-ar" hidden style="margin-top:8px">
<span>🔊</span><input type="range" id="cp-vo" min="0" max="1" step="0.05" value="1" style="flex:1">
</div>
<button class="cp-b on" id="cp-pl" hidden style="margin-top:8px">🔊 Tocar para escuchar</button>
<div id="cp-vb" hidden style="margin-top:8px">
<button class="cp-b" id="cp-vb-b">🎙️ Usar como microfono de esta PC</button>
<p class="cp-h" id="cp-vb-t"></p>
</div>
<div id="cp-vw" hidden><video id="cp-v" playsinline autoplay muted></video></div>
<div id="cp-pad" hidden>
<p class="cp-h" id="cp-ph"></p>
<div class="cp-r">
<input id="cp-tx" placeholder="Escribir en la PC" autocomplete="off" autocapitalize="off" spellcheck="false">
<button class="cp-b" data-k="Enter">⏎</button>
<button class="cp-b" data-k="Backspace">⌫</button>
<button class="cp-b" data-k="Escape">Esc</button>
<button class="cp-b" data-k="Tab">Tab</button>
<button class="cp-b" data-k="MetaLeft">⊞</button>
<button class="cp-b" id="cp-rk">Clic der.</button>
</div>
</div>
<details id="cp-cf">
<summary>Ajustes de audio</summary>
<div class="cp-r" style="margin-top:8px">
<label>Demora <select id="cp-sd"><option value="0">Minima</option><option value="150">Media</option><option value="400">Alta, sin cortes</option></select></label>
<label>Calidad <select id="cp-sq"><option value="256000">Alta</option><option value="128000">Media</option><option value="48000">Baja, gasta menos</option></select></label>
</div>
</details>
<div id="cp-bar" hidden><i></i></div>
<div class="cp-r" style="margin-top:10px"><button class="cp-b" id="cp-x">Desconectar</button></div>
</div>
<div id="cp-msg"></div>
<input type="file" id="cp-fl" multiple hidden>
<div id="cp-ask" hidden><div>
<p id="cp-ask-t"></p>
<p class="cp-h">Vas a ver una barra arriba de la pantalla con el boton Cortar. Las ventanas de administrador necesitan tu permiso aparte.</p>
<div class="cp-r" style="justify-content:center"><button class="cp-b on" id="cp-ask-y">Permitir</button><button class="cp-b" id="cp-ask-n">No</button></div>
</div></div>

<script>
(function(){
const W=document.getElementById('cpw');
if(!W)return;
const $=i=>document.getElementById(i);
const AG=(()=>{try{return JSON.parse(window.__APP.cfg());}catch(e){return {};}})();
const NA=!!AG.cp&&!!window.OP1,PC=NA&&!!AG.pc,UA=navigator.userAgent,MOB=/Android|iPhone|iPad/.test(UA);
const ME=PC?'PC Windows':/Android/.test(UA)?'Android':/iPhone|iPad/.test(UA)?'iPhone':/Mac/.test(UA)?'Mac':/Windows/.test(UA)?'PC Windows':'PC Linux';
const DM=!MOB&&!!(navigator.mediaDevices&&navigator.mediaDevices.getDisplayMedia);
const PRE=String(window.__AN1||'').trim().toUpperCase();
const CF=Object.assign({d:'0',q:'256000'},(()=>{try{return JSON.parse(localStorage.CP_A1);}catch(e){return {};}})());
const WK="registerProcessor('pcm',class extends AudioWorkletProcessor{constructor(){super();this.q=[];this.o=0;this.port.onmessage=e=>{this.q.push(e.data);let n=0;for(const b of this.q)n+=b.length;while(this.q.length>1&&n>19200){n-=this.q[0].length;this.q.shift();this.o=0;}};}process(i,o){const L=o[0][0],R=o[0][1]||L;let k=0;while(k<L.length&&this.q.length){const b=this.q[0],m=Math.min(L.length-k,(b.length>>1)-this.o);for(let j=0;j<m;j++){const x=(this.o+j)*2;L[k+j]=b[x]/32768;R[k+j]=b[x+1]/32768;}k+=m;this.o+=m;if(this.o*2>=b.length){this.q.shift();this.o=0;}}return true;}});";
const KN={sys:'🔊 Audio',mic:'🎤 Microfono',cam:'📷 Camara',scr:'🖥️ Pantalla'};
let V=null,dead=false,PN='',RC=0,RMS='',LS={},RS={},AE={},CT=0,VK=0,FQ=[],FB=0,FR=null,MX=0,MY=0,MF=0;

function msg(t,e){const m=$('cp-msg');m.textContent=t||'';m.classList.toggle('err',!!e);}
function ui(k){for(const x of ['par','rm','on'])$('cp-'+x).hidden=x!==k;}
function rem(){try{return JSON.parse(localStorage.CP_R1);}catch(e){return null;}}
function op(o,v){return NA?window.OP1(o,v):Promise.reject(new Error('app'));}
function bar(v){const b=$('cp-bar');b.hidden=v==null;if(v!=null)b.firstChild.style.width=Math.min(100,v)+'%';}
function one(){return V&&V.one();}

function auBtn(){
  const b=$('cp-au');
  b.hidden=!(NA||DM);
  b.textContent=(LS.sys?'⏹ ':'🔊 ')+(NA&&!PC?'Audio del telefono':'Audio de esta PC');
  b.classList.toggle('on',!!LS.sys);
  for(const[k,i]of [['mic','cp-mi'],['cam','cp-ca'],['scr','cp-pa']])$(i).classList.toggle('on',!!LS[k]);
  $('cp-pa').hidden=!DM;
}
function rxUI(){
  const k=Object.keys(AE).map(i=>RS[i]||'sys');
  const v=$('cp-v').srcObject;
  const l=[...new Set([...k,...(v?[RS[v.id]||'scr']:[])])].map(x=>KN[x]);
  $('cp-rx').textContent=l.length?'Recibiendo de '+PN+': '+l.join(', '):'';
  $('cp-ar').hidden=!k.length;
  $('cp-vb').hidden=!(k.includes('mic')&&!MOB&&'setSinkId' in HTMLMediaElement.prototype);
  $('cp-vw').hidden=!v&&!VK;
}

function JB(){
  const c=one();if(!c)return;
  const v=+CF.d||null;
  c.pc.getReceivers().forEach(r=>{if(r.track&&r.track.kind==='audio'&&'jitterBufferTarget' in r)try{r.jitterBufferTarget=v;}catch(e){}});
}
function QB(){
  const c=one();if(!c)return;
  c.pc.getSenders().forEach(s=>{
    if(!s.track||s.track.kind!=='audio')return;
    const p=s.getParameters();
    if(!p.encodings||!p.encodings.length)return;
    p.encodings[0].maxBitrate=+CF.q;
    s.setParameters(p).catch(()=>{});
  });
}

async function NA1(){
  const ac=new AudioContext({sampleRate:48000,latencyHint:'interactive'});
  const u=URL.createObjectURL(new Blob([WK],{type:'text/javascript'}));
  try{await ac.audioWorklet.addModule(u);}finally{URL.revokeObjectURL(u);}
  const n=new AudioWorkletNode(ac,'pcm',{numberOfInputs:0,outputChannelCount:[2]}),d=ac.createMediaStreamDestination();
  n.connect(d);
  const L=e=>{
    const t=e.data;
    if(typeof t!=='string'||t[0]!=='P'||t[1]!==':')return;
    const s=atob(t.slice(2)),b=new Int16Array(s.length>>1);
    for(let i=0,j=0;i<b.length;i++,j+=2)b[i]=s.charCodeAt(j)|s.charCodeAt(j+1)<<8;
    n.port.postMessage(b,[b.buffer]);
  };
  window.__CS.addEventListener('message',L);
  const x=()=>{window.__CS.removeEventListener('message',L);ac.close().catch(()=>{});};
  try{await op('p','1');}catch(e){x();throw e;}
  if(ac.state!=='running')ac.resume().catch(()=>{});
  d.stream.x=()=>{x();op('p','0').catch(()=>{});};
  return d.stream;
}
async function WA1(){
  const s=await navigator.mediaDevices.getDisplayMedia({video:true,audio:{echoCancellation:false,noiseSuppression:false,autoGainControl:false,restrictOwnAudio:true},systemAudio:'include',selfBrowserSurface:'exclude',surfaceSwitching:'exclude',monitorTypeSurfaces:'include'});
  const a=s.getAudioTracks(),v=s.getVideoTracks();
  if(!a.length){s.getTracks().forEach(t=>t.stop());throw new Error('sin');}
  v.forEach(t=>t.stop());
  return new MediaStream(a);
}
async function getS(k){
  if(k==='sys')return NA?NA1():WA1();
  if(k==='mic')return navigator.mediaDevices.getUserMedia({audio:{echoCancellation:true,noiseSuppression:true,autoGainControl:true}});
  if(k==='cam')return navigator.mediaDevices.getUserMedia({video:{facingMode:'user',width:{ideal:1280},height:{ideal:720}}});
  return navigator.mediaDevices.getDisplayMedia({video:{frameRate:30},audio:false,selfBrowserSurface:'exclude'});
}
function addL(k,s){
  LS[k]=s;
  const c=one();
  if(c){c.send({t:'tr',i:s.id,k});c.add(s);setTimeout(QB,1500);}
  s.getTracks().forEach(t=>t.addEventListener('ended',()=>{if(LS[k]===s)delL(k);}));
  auBtn();
}
function delL(k){
  const s=LS[k];
  if(!s)return;
  delete LS[k];
  const tr=s.getTracks();
  tr.forEach(t=>t.stop());
  if(s.x)s.x();
  const c=one();
  if(c){
    c.send({t:'tx',i:s.id});
    c.pc.getSenders().forEach(x=>{if(x.track&&tr.includes(x.track))try{c.pc.removeTrack(x);}catch(e){}});
  }
  auBtn();
}
async function tog(k){
  if(LS[k]){delL(k);return;}
  if(!one()){msg('Sin conexion',true);return;}
  try{
    const s=await getS(k);
    if(!one()||LS[k]){s.getTracks().forEach(t=>t.stop());if(s.x)s.x();return;}
    addL(k,s);msg('');
  }catch(e){
    if(k==='sys')msg(e.message==='sin'?'Marca "Compartir audio del sistema" al elegir la pantalla':NA?'Error Audio '+(e.message||''):'No se pudo compartir el audio',true);
    else if(e.name!=='NotAllowedError'||k!=='scr')msg('Error '+KN[k].slice(3)+' '+(e.name||''),true);
  }
}

function onStream(s){
  const k=RS[s.id]||(s.getVideoTracks().length?'scr':'sys');
  if(s.getVideoTracks().length){
    const v=$('cp-v');v.srcObject=s;v.play().catch(()=>{});
  }else{
    let a=AE[s.id];
    if(!a){a=AE[s.id]=new Audio();a.autoplay=true;}
    a.srcObject=s;a.volume=+$('cp-vo').value;
    if(k==='mic'&&AE.sk)a.setSinkId(AE.sk).catch(()=>{});
    a.play().catch(()=>{$('cp-pl').hidden=false;});
    JB();
  }
  s.addEventListener('removetrack',()=>{if(!s.getTracks().some(t=>t.readyState==='live'))rmS(s.id);});
  rxUI();
}
function rmS(i){
  const a=AE[i];
  if(a){a.pause();a.srcObject=null;delete AE[i];}
  const v=$('cp-v');
  if(v.srcObject&&v.srcObject.id===i)v.srcObject=null;
  delete RS[i];
  rxUI();
}
function rmAll(){Object.keys(AE).forEach(rmS);$('cp-v').srcObject=null;RS={};$('cp-pl').hidden=true;rxUI();}

function onOpen(){
  msg('');ui('on');
  PN=PN||'el otro equipo';
  $('cp-tt').textContent='Conectado';
  V.send({t:'hi',n:ME,c:PC?1:0});
  if(V.host){
    RMS=btoa(String.fromCharCode(...crypto.getRandomValues(new Uint8Array(16)))).replace(/[+/=]/g,'');
    V.send({t:'rm',s:RMS});
  }
  if(NA)op('o','1').catch(()=>{});
  for(const k of Object.keys(LS))delL(k);
  auBtn();rxUI();
}
function saveR(){if(RMS&&PN)localStorage.CP_R1=JSON.stringify({s:RMS,n:PN});}
function onData(d){
  if(d.t==='hi'){
    PN=String(d.n||'').slice(0,40)||'el otro equipo';RC=d.c?1:0;
    $('cp-tt').textContent='Conectado con '+PN;
    $('cp-ct').hidden=!RC;
    saveR();
    if(PC&&!RC&&!LS.sys)tog('sys');
  }
  else if(d.t==='rm'&&typeof d.s==='string'&&/^\w{8,40}$/.test(d.s)){RMS=d.s;saveR();}
  else if(d.t==='tr'){RS[d.i]=KN[d.k]?d.k:'sys';rxUI();}
  else if(d.t==='tx')rmS(d.i);
  else if(d.t==='cq')ask();
  else if(d.t==='ca'){
    if(d.ok){VK=1;padUI();msg(PN+' te dejo controlar');}
    else{msg(String(d.e||'No se pudo').slice(0,80),true);}
  }
  else if(d.t==='ce'){
    if(CT){CT=0;op('u','0').catch(()=>{});msg('');}
    if(VK){VK=0;padUI();msg('Control terminado');}
  }
  else if(d.t==='in'&&CT&&PC&&window.__CS)window.__CS.postMessage('I:'+JSON.stringify(d));
}
function lost(t){
  for(const k of Object.keys(LS))delL(k);
  rmAll();
  if(CT){CT=0;op('u','0').catch(()=>{});}
  VK=0;padUI();
  if(NA)op('o','0').catch(()=>{});
  msg(t,true);
  const r=rem();
  if(r)wr(r);else{ui('par');V.reset();}
}
function wr(r){
  RMS=r.s;
  ui('rm');
  $('cp-rm-t').textContent='Esperando a '+r.n;
  V.room('pcm-'+r.s);
}

function ask(){
  if(!PC){V.send({t:'ca',ok:0,e:'Solo se puede controlar una PC con la app de Windows'});return;}
  op('u','v').catch(()=>{});
  $('cp-ask-t').textContent=PN+' quiere controlar esta PC';
  $('cp-ask').hidden=false;
}
$('cp-ask-n').onclick=()=>{$('cp-ask').hidden=true;V.send({t:'ca',ok:0,e:'La PC no lo permitio'});};
$('cp-ask-y').onclick=async()=>{
  $('cp-ask').hidden=true;
  if(!LS.scr)try{const s=await getS('scr');if(one())addL('scr',s);}catch(e){}
  try{await op('u','1\t'+PN);}catch(e){V.send({t:'ca',ok:0,e:'Error PC'});return;}
  CT=1;V.send({t:'ca',ok:1});
  msg(PN+' controla esta PC');
};

function IN(o){V.send(Object.assign({t:'in'},o));}
function mv(x,y){
  MX+=x;MY+=y;
  if(MF)return;
  MF=requestAnimationFrame(()=>{MF=0;const a=Math.trunc(MX),b=Math.trunc(MY);MX-=a;MY-=b;if(a||b)IN({k:'m',x:a,y:b});});
}
function padUI(){
  $('cp-pad').hidden=!VK;
  $('cp-vw').classList.toggle('cp-ct',!!VK);
  $('cp-ct').textContent=VK?'⏹ Dejar de controlar':'🖱️ Controlar PC';
  $('cp-ct').classList.toggle('on',!!VK);
  $('cp-ph').textContent=MOB?'Desliza sobre la imagen para mover, toca para clic, mantene para arrastrar, dos dedos para clic derecho o desplazar':'Clic en la imagen para controlar con tu mouse y teclado, Esc para soltar';
  if(!VK&&document.pointerLockElement)document.exitPointerLock();
  rxUI();
}
const TP=new Map(),PV=$('cp-vw');
let T0=0,TM=0,TN=0,TS=0,TD=0,TL=0;
PV.addEventListener('pointerdown',e=>{
  if(!VK)return;
  if(e.pointerType==='mouse'){if(document.pointerLockElement!==PV)PV.requestPointerLock();return;}
  e.preventDefault();
  try{PV.setPointerCapture(e.pointerId);}catch(x){}
  TP.set(e.pointerId,{x:e.clientX,y:e.clientY});
  if(TP.size===1){T0=Date.now();TM=0;TN=1;TS=0;clearTimeout(TL);TL=setTimeout(()=>{if(TM<12&&TP.size===1&&!TD){TD=1;IN({k:'b',b:0,d:1});}},500);}
  else{TN=Math.max(TN,TP.size);clearTimeout(TL);}
});
PV.addEventListener('pointermove',e=>{
  if(!VK||e.pointerType==='mouse')return;
  const p=TP.get(e.pointerId);
  if(!p)return;
  const dx=e.clientX-p.x,dy=e.clientY-p.y,f=2*(window.devicePixelRatio>1?1.2:1);
  p.x=e.clientX;p.y=e.clientY;
  TM+=Math.abs(dx)+Math.abs(dy);
  if(TP.size===1)mv(dx*f,dy*f);
  else if(e.pointerId===TP.keys().next().value){TS+=dy;while(Math.abs(TS)>=24){IN({k:'w',y:TS>0?120:-120});TS-=Math.sign(TS)*24;}}
});
function pUp(e){
  if(!TP.has(e.pointerId))return;
  TP.delete(e.pointerId);
  if(TP.size)return;
  clearTimeout(TL);
  const q=Date.now()-T0<350;
  if(TD){TD=0;IN({k:'b',b:0,d:0});}
  else if(q&&TN===1&&TM<12)IN({k:'c',b:0});
  else if(q&&TN===2&&TM<30)IN({k:'c',b:2});
}
PV.addEventListener('pointerup',pUp);
PV.addEventListener('pointercancel',pUp);
PV.addEventListener('contextmenu',e=>{if(VK)e.preventDefault();});
const LK=()=>VK&&document.pointerLockElement===PV;
const DL={
  mousemove:e=>{if(LK())mv(e.movementX,e.movementY);},
  mousedown:e=>{if(LK()){e.preventDefault();IN({k:'b',b:e.button,d:1});}},
  mouseup:e=>{if(LK()){e.preventDefault();IN({k:'b',b:e.button,d:0});}},
  wheel:e=>{if(LK()){e.preventDefault();IN({k:'w',y:e.deltaY>0?-120:120});}},
  keydown:e=>{if(LK()&&e.code!=='Escape'){e.preventDefault();IN({k:'k',c:e.code,d:1});}},
  keyup:e=>{if(LK()&&e.code!=='Escape'){e.preventDefault();IN({k:'k',c:e.code,d:0});}}
};
for(const k in DL)document.addEventListener(k,DL[k],{passive:false});
document.querySelectorAll('#cp-pad [data-k]').forEach(b=>b.onclick=()=>IN({k:'p',c:b.dataset.k}));
$('cp-rk').onclick=()=>IN({k:'c',b:2});
const TX=$('cp-tx');
TX.addEventListener('input',e=>{
  if(e.isComposing)return;
  if(TX.value){IN({k:'t',s:TX.value});TX.value='';}
  else if(e.inputType==='deleteContentBackward')IN({k:'p',c:'Backspace'});
});
TX.addEventListener('compositionend',()=>{if(TX.value){IN({k:'t',s:TX.value});TX.value='';}});
TX.addEventListener('keydown',e=>{if(e.key==='Enter'){e.preventDefault();IN({k:'p',c:'Enter'});}else if(e.key==='Backspace'&&!TX.value)IN({k:'p',c:'Backspace'});});

async function fsend(){
  if(FB)return;
  FB=1;
  while(FQ.length){
    const f=FQ.shift(),c=one();
    if(!c||!c.db||c.db.readyState!=='open'){msg('Sin conexion',true);FQ=[];break;}
    c.db.bufferedAmountLowThreshold=1<<20;
    c.db.send(JSON.stringify({n:f.name,s:f.size,m:f.type}));
    msg('Enviando '+f.name);
    for(let o=0;o<f.size;){
      if(c.db.readyState!=='open')break;
      while(c.db.bufferedAmount>8<<20)await new Promise(r=>{c.db.onbufferedamountlow=r;setTimeout(r,250);});
      const b=await f.slice(o,o+65536).arrayBuffer();
      c.db.send(b);o+=b.byteLength;bar(o/f.size*100);
    }
    msg('Enviado '+f.name);
  }
  bar(null);FB=0;
}
function frecv(x){
  if(typeof x==='string'){
    let h;try{h=JSON.parse(x);}catch(e){return;}
    FR={n:String(h.n||'archivo').slice(0,120),s:+h.s||0,m:String(h.m||''),p:[],k:[],r:0};
    msg('Recibiendo '+FR.n);
    if(!FR.s)fdone();
    return;
  }
  if(!FR)return;
  FR.p.push(x);FR.r+=x.byteLength;
  if(FR.p.length>=256){FR.k.push(new Blob(FR.p));FR.p=[];}
  bar(FR.r/FR.s*100);
  if(FR.r>=FR.s)fdone();
}
function fdone(){
  const f=FR;FR=null;bar(null);
  const u=URL.createObjectURL(new Blob([...f.k,...f.p],{type:f.m})),a=document.createElement('a');
  a.href=u;a.download=f.n;a.click();
  setTimeout(()=>URL.revokeObjectURL(u),60000);
  msg('Recibido '+f.n);
}

async function vbOn(){
  const t=$('cp-vb-t');
  try{
    let l=await navigator.mediaDevices.enumerateDevices();
    if(!l.some(d=>d.kind==='audiooutput'&&d.label)){const s=await navigator.mediaDevices.getUserMedia({audio:true});s.getTracks().forEach(x=>x.stop());l=await navigator.mediaDevices.enumerateDevices();}
    const d=l.find(d=>d.kind==='audiooutput'&&/CABLE Input|BlackHole/i.test(d.label));
    if(!d){
      t.textContent='Falta el cable de audio virtual. Instala ';
      const a=document.createElement('a');
      a.href=/Mac/.test(UA)?'https://existential.audio/blackhole/':'https://vb-audio.com/Cable/';a.target='_blank';a.rel='noopener';a.textContent=/Mac/.test(UA)?'BlackHole':'VB-CABLE';
      t.append(a,', reinicia la PC y vuelve a tocar el boton.');
      return;
    }
    AE.sk=d.deviceId;
    for(const i in AE)if(i!=='sk'&&RS[i]==='mic')await AE[i].setSinkId(d.deviceId);
    t.textContent='Listo. En Zoom, Discord u otro programa elige '+(/BlackHole/i.test(d.label)?'BlackHole':'CABLE Output')+' como microfono.';
    $('cp-vb-b').classList.add('on');
  }catch(e){t.textContent='Error Microfono '+(e.name||'');}
}

async function join(){
  let r=($('cp-in').value||'').trim();
  if(r.includes('#'))r=r.split('#').pop();
  r=r.toUpperCase();
  if(!V.pin(r)){msg('Ese codigo no es de Control PC',true);return;}
  msg('Conectando...');
  const x=await V.join(r);
  if(x!==true&&!dead){msg(x,true);V.reset();}
}
function teardown(){
  if(dead)return;
  dead=true;
  for(const k of Object.keys(LS))delL(k);
  rmAll();
  if(CT)op('u','0').catch(()=>{});
  if(NA)op('o','0').catch(()=>{});
  if(document.pointerLockElement)document.exitPointerLock();
  for(const k in DL)document.removeEventListener(k,DL[k]);
  if(V){V.fin();V=null;}
  window.removeEventListener('beforeunload',teardown);
}

$('cp-go').onclick=join;
$('cp-in').addEventListener('keydown',e=>{if(e.key==='Enter')join();});
$('cp-sc').onclick=()=>V.scan(t=>{$('cp-in').value=t;join();});
$('cp-ot').onclick=()=>{ui('par');V.reset();};
$('cp-ol').onclick=()=>{localStorage.removeItem('CP_R1');RMS='';ui('par');V.reset();};
$('cp-rc').onclick=()=>{const r=rem();if(r)wr(r);};
$('cp-au').onclick=()=>tog('sys');
$('cp-mi').onclick=()=>tog('mic');
$('cp-ca').onclick=()=>tog('cam');
$('cp-pa').onclick=()=>tog('scr');
$('cp-fi').onclick=()=>$('cp-fl').click();
$('cp-fl').onchange=e=>{FQ.push(...e.target.files);e.target.value='';fsend();};
$('cp-ct').onclick=()=>{if(VK){VK=0;padUI();V.send({t:'ce'});}else{V.send({t:'cq'});msg('Esperando permiso en la PC...');}};
$('cp-pl').onclick=()=>{$('cp-pl').hidden=true;for(const i in AE)if(i!=='sk')AE[i].play().catch(()=>{});};
$('cp-vo').oninput=e=>{for(const i in AE)if(i!=='sk')AE[i].volume=+e.target.value;};
$('cp-vb-b').onclick=vbOn;
$('cp-sd').value=CF.d;$('cp-sq').value=CF.q;
$('cp-sd').onchange=$('cp-sq').onchange=()=>{CF.d=$('cp-sd').value;CF.q=$('cp-sq').value;localStorage.CP_A1=JSON.stringify(CF);JB();QB();};
$('cp-x').onclick=()=>{
  for(const k of Object.keys(LS))delL(k);
  rmAll();
  ui('par');
  const r=rem();
  $('cp-rc').hidden=!r;
  if(r)$('cp-rc').textContent='Conectar con '+r.n;
  V.reset();
};
if(window.__CS)window.__CS.addEventListener('message',e=>{if(e.data==='U:0'&&CT){CT=0;V.send({t:'ce'});msg('Cortaste el control');}});
window.addEventListener('beforeunload',teardown);
const cEl=document.getElementById('content');
if(cEl)cEl.addEventListener('contentUnload',teardown,{once:true});

(async()=>{
  auBtn();
  try{
    const m=await import('/web/js/lib/Vincular.js');
    if(dead)return;
    V=m.VN1({px:'pc-',pin:'PC',qr:$('cp-qr'),cd:$('cp-cd'),bc:'cp-b',po:{a:1,b:1},msg,open:onOpen,data:onData,stream:onStream,bin:frecv,lost});
    await V.init();
  }catch(e){msg('Error Conexion',true);return;}
  const r=rem();
  if(PRE&&V.pin(PRE)){ui('par');$('cp-in').value=PRE;V.reset();join();return;}
  if(r){wr(r);return;}
  ui('par');
  V.reset();
})();
})();
</script>

</div>
