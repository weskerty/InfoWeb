## Reproductor

<style>
#ctw{--ct-r:var(--r-md,16px);display:flex;flex-direction:column;gap:12px;position:relative}
#ctw *{box-sizing:border-box}
#ctw button{cursor:pointer;font-family:inherit}
.ct-card{border:1px solid rgba(255,255,255,.1);border-radius:var(--ct-r);padding:14px}
.ct-h{display:flex;align-items:center;gap:10px;margin-bottom:10px}
.ct-h h3{margin:0;border:none!important;font-size:1rem;flex:1}
.ct-b{border:none;border-radius:var(--ct-r);padding:10px 16px;font-size:.85rem;background:rgba(255,255,255,.08);color:#fff}
.ct-b.on{background:var(--accent,#4ade80);color:#000;font-weight:600}
.ct-b:disabled{opacity:.4;cursor:not-allowed}
.ct-b.rec{background:rgba(248,113,113,.4);color:#fff;font-weight:600}
.ct-row{display:flex;gap:8px;flex-wrap:wrap;align-items:center}
#ct-qr{text-align:center}
#ct-code{text-align:center;font-size:1.6rem;font-weight:700;letter-spacing:.09em;margin:10px 0 2px}
#ct-hint{text-align:center;font-size:.76rem;color:rgba(255,255,255,.55);margin-bottom:12px}
#ct-join{flex:1;min-width:150px;padding:10px;border-radius:var(--ct-r);border:1px solid rgba(255,255,255,.15);background:rgba(0,0,0,.25);color:#fff;font-size:.9rem}
.ct-mod{display:none;position:fixed;inset:0;z-index:200;background:rgba(0,0,0,.92);flex-direction:column;align-items:center;justify-content:center;gap:14px;padding:20px}
.ct-mod.on{display:flex}
#ct-reader{width:100%;max-width:360px}
#ct-reader video{width:100%!important;border-radius:var(--ct-r)}
#ct-reader img{display:none!important}
#ct-wait{display:none;text-align:center;padding:20px 10px;font-size:.95rem;color:rgba(255,255,255,.72)}
#ct-wait.on{display:block}
#ct-send.off{display:none}
#ct-main{display:none}
#ct-main.on{display:block}
#ct-main.loc.on{display:flex;flex-direction:column;gap:0}
#ct-main.loc .ct-h{order:0}
#ct-main.loc #ct-video{order:1}
#ct-main.loc #ct-bar{order:2}
#ct-main.loc #ct-stop-w{order:3}
#ct-main.loc #ct-ch{order:4}
#ct-main.loc #ct-ch-g{max-height:34vh}
#ct-main.loc #ct-video.on{margin-bottom:8px}
#ct-pair.off{display:none}
#ct-dv{margin-top:8px}
#ct-link{width:100%;padding:10px;border-radius:var(--ct-r);border:1px solid rgba(255,255,255,.15);background:rgba(0,0,0,.25);color:#fff;font-size:.85rem;margin-bottom:8px}
#ct-video{width:100%;max-height:64vh;background:#000;border-radius:var(--ct-r);display:none}
#ct-video.on{display:block}
#ct-msg{font-size:.82rem;padding:9px 12px;border-radius:var(--ct-r);background:rgba(255,255,255,.06);margin-top:8px;display:none}
#ct-msg.on{display:block}
#ct-msg.err{background:rgba(248,113,113,.18);color:#fca5a5}
#ct-bar{height:5px;border-radius:99px;background:rgba(255,255,255,.1);overflow:hidden;margin-top:8px;display:none}
#ct-bar.on{display:block}
#ct-bar i{display:block;height:100%;width:0;background:var(--accent,#4ade80);transition:width .3s}
#ct-stop-w{display:none;margin-top:8px}
#ct-stop-w.on{display:flex}
#ct-rc{display:none;margin-top:10px;padding-top:10px;border-top:1px solid rgba(255,255,255,.1)}
#ct-rc.on{display:block}
#ct-rc-t{font-size:.75rem;color:rgba(255,255,255,.6);white-space:nowrap;margin-left:auto}
#ct-rc-s{width:100%;margin-top:8px;accent-color:var(--accent,#4ade80)}
#ct-rc-d{font-size:.68rem;color:rgba(255,255,255,.45);text-align:center;margin-top:6px;min-height:1em}
#ct-wt{display:none;position:absolute;inset:-8px;z-index:60;background:rgba(12,12,14,.72);flex-direction:column;align-items:center;justify-content:center;gap:12px;border-radius:var(--ct-r);text-align:center;padding:16px}
#ct-wt.on{display:flex}
#ct-wt img{width:56px;height:56px;object-fit:contain}
#ct-wt-t{font-size:.85rem;color:rgba(255,255,255,.85);max-width:80%}
#ct-ch{display:none;margin-top:10px;padding-top:10px;border-top:1px solid rgba(255,255,255,.1)}
#ct-ch.on{display:block}
#ct-ch-h{display:flex;gap:8px;align-items:center;margin-bottom:8px}
#ct-ch-f{flex:1;min-width:0;padding:8px 12px;border-radius:var(--ct-r);border:1px solid rgba(255,255,255,.15);background:rgba(0,0,0,.25);color:#fff;font-size:.85rem}
#ct-ch-n{font-size:.72rem;color:rgba(255,255,255,.55);white-space:nowrap}
#ct-ch-g{display:flex;flex-wrap:wrap;gap:8px;justify-content:center;max-height:48vh;overflow-y:auto;padding:2px}
.ct-hid{display:none}
</style>

<div id="ctw">
<div class="ct-card" id="ct-pair">
<div class="ct-h"><h3>Conectar TV y telefono</h3></div>
<div id="ct-qr"></div>
<div id="ct-code">...</div>
<div id="ct-hint">Escanea este codigo desde el otro dispositivo, o pega un enlace para verlo aca</div>
<div class="ct-row">
<input id="ct-join" placeholder="Codigo, enlace, magnet o lista" autocomplete="off">
<button class="ct-b" id="ct-go">Unirse</button>
<button class="ct-b" id="ct-scan" title="Escanear con la camara">📷</button>
<button class="ct-b ct-hid" id="ct-dv-b" title="TV de la casa (DLNA, Chromecast)">📡</button>
</div>
<div class="ct-row" id="ct-dv"></div>
</div>
<div class="ct-card" id="ct-main">
<div class="ct-h"><h3 id="ct-tt">Conectado</h3></div>
<div id="ct-wait">Esperando contenido del otro dispositivo</div>
<div id="ct-send">
<input id="ct-link" placeholder="Pega un enlace https de video" autocomplete="off">
<div class="ct-row">
<button class="ct-b on" id="ct-send-link">Enviar enlace</button>
<button class="ct-b" id="ct-send-file">Enviar archivo</button>
<button class="ct-b ct-hid" id="ct-send-scr">Espejar pantalla</button>
</div>
<div id="ct-rc">
<div class="ct-row">
<button class="ct-b" id="ct-rc-b" title="Pausa">⏸</button>
<button class="ct-b" id="ct-rc-m" title="Atras 10s">⏪</button>
<button class="ct-b" id="ct-rc-p" title="Adelante 10s">⏩</button>
<span id="ct-rc-t">0:00 / 0:00</span>
</div>
<input type="range" id="ct-rc-s" min="0" max="1000" value="0">
<div id="ct-rc-d"></div>
</div>
</div>
<div class="ct-row" id="ct-stop-w"><button class="ct-b" id="ct-stop">Detener</button><button class="ct-b ct-hid" id="ct-fs">Pantalla Completa</button><button class="ct-b ct-hid" id="ct-rec">⏺ Grabar</button></div>
<div id="ct-ch">
<div id="ct-ch-h">
<input id="ct-ch-f" placeholder="Buscar canal..." autocomplete="off">
<span id="ct-ch-n"></span>
<button class="ct-b" id="ct-ch-x">✕</button>
</div>
<div id="ct-ch-g"></div>
</div>
<input type="file" id="ct-fi" accept="video/*,audio/*" class="ct-hid">
<div id="ct-bar"><i id="ct-bar-i"></i></div>
<video id="ct-video" controls playsinline></video>
</div>
<div id="ct-wt"><img alt=""><div id="ct-wt-t"></div></div>
<div id="ct-msg"></div>
<div class="ct-mod" id="ct-cmod">
<div id="ct-reader"></div>
<button class="ct-b" id="ct-ccl">Cerrar</button>
</div>
</div>

<script>
(function(){
const CTE=document.getElementById('ctw');
if(!CTE)return;
const $=i=>document.getElementById(i);
const CT_RT=20000,CT_MB=209715200;
const M_SL='/web/js/lib/Salas.js';
const M_WT='https://cdn.jsdelivr.net/npm/webtorrent@3.0.21/dist/webtorrent.min.js';
const M_HCS='https://cdn.jsdelivr.net/npm/hybrid-chunk-store@1.2.6/+esm';
const M_H5Q='https://cdn.jsdelivr.net/npm/html5-qrcode@2.3.8/html5-qrcode.min.js';
const M_HLS='https://cdn.jsdelivr.net/npm/hls.js@1.7.1/dist/hls.min.mjs';
const M_DASH='https://cdn.jsdelivr.net/npm/dashjs@5.2.1/dist/modern/esm/dash.all.min.js';
let SM=null,room=null,R=null,conns={},wl=null;
let wt=null,HCS=null,curTorrent=null,qrCam=null,scrStream=null,curCall=null;
let dead=false,isHost=true,myCode='',hbIv=null,miss={},seedT=null,linked=false,joinTo=null;
let cSince={},curURL=null,lastProg=-1,hls=null,wasLinked=false,localOn=false;
let stIv=null,rst={p:true,ct:0,d:0},rcDrag=false,dsh=null;
let rec=null,recCh=[],recIv=null,recT0=0;
const AP=!!window.__APP||/CheAgana\//.test(navigator.userAgent),BX=AP&&(()=>{try{return JSON.parse(window.__APP.cfg()).cx;}catch(e){}})(),VOK=/^(h264|hevc|vp8|vp9|av1)$/,AOK=/^(aac|mp3|opus|vorbis|flac|)$/;
let CX=null,CXK=0,CXW=new Map(),CXB='',CD=null,TQ=null,CO=0,CU=0,AU=null,YY=0;
const PRE=String(window.__AN1||'').trim().toUpperCase();

function msg(t,err){
  const e=$('ct-msg');
  e.textContent=t;
  e.classList.toggle('err',!!err);
  e.classList.toggle('on',!!t);
  const w=$('ct-wt-t');
  if(w)w.textContent=t||'';
}
function wtOn(){
  const w=$('ct-wt'),i=w.querySelector('img');
  if(!i.src)i.src=(window.__CFG&&window.__CFG.waitAnim)||'';
  w.classList.add('on');
}
function wtOff(){$('ct-wt').classList.remove('on');}
const M3U_MAX=8388608,CH_MAX=120;
let chAll=[],shareURL=null;
async function shareGet(){
  if(shareURL)return;
  try{
    const r=await caches.match('/__share_data',{cacheName:'share-pending'});
    if(!r||Date.now()>+r.headers.get('X-Expires'))return;
    const d=await r.json();
    const v=String(d.url||d.text||'').trim();
    if(!v||(!okURL(v)&&!isMag(v)))return;
    shareURL=v;
    if(!$('ct-link').value)$('ct-link').value=v;
    if(!linked)msg('Se enviara al conectar con la TV');
  }catch(e){}
}
async function shareClear(){
  try{await caches.delete('share-pending');}catch(e){}
}
async function shareSend(){
  if(!shareURL||!linked||isHost)return;
  const v=shareURL;
  shareURL=null;
  shareClear();
  if(isMag(v)){
    send({t:'file',magnet:v,name:magName(v)||'torrent',mime:''});
    $('ct-link').value='';
    msg('Torrent compartido enviado');
    return;
  }
  wtOn();
  let lista=false;
  try{lista=await chTry(v);}catch(e){}
  wtOff();
  if(lista){$('ct-link').value='';return;}
  $('ct-link').value='';
  await sendLink(v);
}
function chParse(txt){
  const out=[];
  let cur=null,skip=false,h=null;
  for(const raw of txt.split(/\r?\n/)){
    const l=raw.trim();
    if(!l)continue;
    if(l.slice(0,7)==='#EXTINF'){
      const q=l.replace(/\s[\w-]+="[^"]*"/g,''),i=q.indexOf(',');
      cur={
        name:(i>=0?q.slice(i+1):'').trim()||'Canal',
        logo:(l.match(/tvg-logo="([^"]*)"/)||[])[1]||'',
        group:(l.match(/group-title="([^"]*)"/)||[])[1]||''
      };
      skip=false;h=null;continue;
    }
    if(l[0]==='#'){
      if(l.startsWith('#KODIPROP')||!AP&&(l.startsWith('#EXTHTTP')||l.startsWith('#EXTVLCOPT')))skip=true;
      else if(l.startsWith('#EXTHTTP:')||l.startsWith('#EXTVLCOPT:')){
        h=h||{};
        const a=/http-user-agent=(.{1,300})/i.exec(l),b=/http-referr?er=(.{1,300})/i.exec(l);
        if(a)h.ua=a[1].trim();
        if(b)h.rf=b[1].trim();
        if(l[4]==='H')try{const j=JSON.parse(l.slice(9));h.ua=String(j['User-Agent']||j['user-agent']||h.ua||'').slice(0,300);h.rf=String(j.Referer||j.referer||h.rf||'').slice(0,300);}catch(e){}
      }
      continue;
    }
    if(cur&&!skip&&/^https?:\/\//i.test(l)&&/\.(m3u8|mpd|mp4|webm)($|[?#])/i.test(l))out.push({...cur,url:l,...(h&&(h.ua||h.rf)?{h}:{})});
    cur=null;skip=false;h=null;
  }
  return out;
}
function chNode(c){
  const a=mkEl('div','gallery-item');
  a.tabIndex=0;
  if(c.logo&&/^https?:\/\//i.test(c.logo)){
    const im=mkEl('img');
    im.loading='lazy';im.alt='';
    im.onerror=()=>{im.remove();a.insertBefore(chIco(),a.firstChild);};
    im.src=c.logo;
    a.appendChild(im);
  }else a.appendChild(chIco());
  const m=mkEl('div','mc'),p=mkEl('p','gi-txt');
  p.textContent=c.name;m.appendChild(p);a.appendChild(m);
  a.onclick=()=>{
    if(localOn){playLink(c.url,{h:c.h});return;}
    if(!linked&&!CD){msg('Conecta la TV primero',true);return;}
    sendLink(c.url,c.h).then(()=>msg('Enviado: '+c.name));
  };
  return a;
}
function chIco(){const d=mkEl('div','gi-navtile-ico');d.textContent='📺';return d;}
function mkEl(t,c){const e=document.createElement(t);if(c)e.className=c;return e;}
function chDraw(list){
  const g=$('ct-ch-g');
  g.innerHTML='';
  list.slice(0,CH_MAX).forEach(c=>g.appendChild(chNode(c)));
  $('ct-ch-n').textContent=list.length+(list.length>CH_MAX?' (+'+CH_MAX+')':'');
}
function chHide(){$('ct-ch').classList.remove('on');$('ct-ch-g').innerHTML='';chAll=[];}
async function chTry(u){
  if(!/\.m3u8?($|[?#])/i.test(u))return false;
  const ac=new AbortController();
  const to=setTimeout(()=>ac.abort(),20000);
  try{
    const r=await fetch(u,{signal:ac.signal});
    if(!r.ok)return false;
    if(Number(r.headers.get('content-length')||0)>M3U_MAX)return false;
    const t=await r.text();
    if(!/^\s*#EXTM3U/.test(t))return false;
    if(/#EXT-X-/.test(t))return false;
    const ch=chParse(t);
    if(!ch.length)return false;
    chAll=ch;
    $('ct-ch-f').value='';
    chDraw(ch);
    $('ct-ch').classList.add('on');
    msg('Lista con '+ch.length+' canales compatibles');
    return true;
  }catch(e){return false;}
  finally{clearTimeout(to);}
}
async function pasteIn(){
  try{
    const el=$('ct-link');
    if(el.value.trim())return;
    if(!navigator.clipboard||!navigator.clipboard.readText)return;
    const t=(await navigator.clipboard.readText()||'').trim();
    if(t&&t.length<2048&&okURL(t))el.value=t;
  }catch(e){}
}
function bar(v){
  const b=$('ct-bar');
  if(v==null){b.classList.remove('on');return;}
  b.classList.add('on');
  $('ct-bar-i').style.width=Math.max(0,Math.min(100,v))+'%';
}
const PIN_A='ABCDEFGHJKMNPQRSTUVWXYZ23456789';
const PIN_RE=/^KD[ABCDEFGHJKMNPQRSTUVWXYZ23456789]{6}$/;
function genCode(){
  const r=crypto.getRandomValues(new Uint32Array(6));
  let s='KD';
  for(let i=0;i<6;i++)s+=PIN_A[r[i]%PIN_A.length];
  return s;
}
function isPin(v){return PIN_RE.test(String(v||'').trim().toUpperCase());}
function okURL(u){
  try{const x=new URL(u,location.href);return x.protocol==='https:'||x.protocol==='http:';}
  catch(e){return false;}
}
const WT_TR=['wss://tracker.webtorrent.dev','wss://tracker.openwebtorrent.com','wss://tracker.btorrent.xyz'];
function isMag(u){return /^magnet:\?/i.test(String(u||'').trim());}
function magName(u){
  try{
    const q=new URLSearchParams(String(u).slice(String(u).indexOf('?')+1));
    return (q.get('dn')||'').trim();
  }catch(e){return '';}
}
const VID_RE=/\.(mp4|webm|m4v|mov|mkv|avi)$/i;
const SUB_RE=/\.(srt|vtt)$/i;
const IMG_RE=/\.(jpg|jpeg|png|webp|avif|gif)$/i;
let srvWT=null,srvNo=false,posterURL=null;
function langScore(l){
  const L=String(l||'').toLowerCase().replace('_','-');
  if(L==='es'||L==='spa'||L==='spanish'||L==='espanol'||L==='español')return 2;
  if(L==='es-es'||L==='spa-es')return 1;
  if(L.indexOf('es-')===0||L.indexOf('spa-')===0)return 3;
  if(/(^|[^a-z])(espanol|español|spanish|latino)([^a-z]|$)/.test(L))return 2;
  return -1;
}
function subLang(n){
  const m=String(n).match(/[.\-_]([a-z]{2,3}(?:-[a-z0-9]{2,4})?)\.(srt|vtt)$/i);
  return m?m[1]:'';
}
function pickVid(files){
  return (files||[]).filter(f=>VID_RE.test(f.name)).sort((a,b)=>b.length-a.length);
}
function pickSub(files){
  const c=(files||[]).filter(f=>SUB_RE.test(f.name)).map(f=>({f,s:langScore(subLang(f.name))})).filter(x=>x.s>=0);
  if(!c.length)return null;
  c.sort((a,b)=>b.s-a.s);
  return c[0].f;
}
function srt2vtt(t){
  return 'WEBVTT\n\n'+String(t).replace(/\r/g,'').replace(/(\d\d:\d\d:\d\d),(\d{1,3})/g,'$1.$2');
}
function clrSubs(){
  const v=$('ct-video');
  v.querySelectorAll('track').forEach(t=>{if(t.src&&t.src.slice(0,5)==='blob:')URL.revokeObjectURL(t.src);t.remove();});
}
function clrPoster(){
  const v=$('ct-video');
  v.removeAttribute('poster');
  if(posterURL){URL.revokeObjectURL(posterURL);posterURL=null;}
}
async function addSub(f){
  try{
    const raw=await f.text?await f.text():await(await f.blob()).text();
    const vtt=/^\s*WEBVTT/.test(raw)?raw:srt2vtt(raw);
    const url=URL.createObjectURL(new Blob([vtt],{type:'text/vtt'}));
    const tr=document.createElement('track');
    tr.kind='subtitles';
    tr.srclang='es';
    tr.label='Espanol';
    tr.default=true;
    tr.src=url;
    $('ct-video').appendChild(tr);
    return true;
  }catch(e){return false;}
}
function subEs(){
  const v=$('ct-video');
  try{
    const tt=v.textTracks;
    let bi=-1,bs=-1;
    for(let i=0;i<tt.length;i++){
      const sc=langScore(tt[i].language||tt[i].label||'');
      if(sc>bs){bs=sc;bi=i;}
    }
    for(let i=0;i<tt.length;i++)tt[i].mode=(i===bi&&bs>=0)?'showing':'disabled';
  }catch(e){}
  try{
    if(hls&&hls.subtitleTracks&&hls.subtitleTracks.length){
      let bi=-1,bs=-1;
      hls.subtitleTracks.forEach((t,i)=>{const sc=langScore(t.lang||t.name);if(sc>bs){bs=sc;bi=i;}});
      hls.subtitleTrack=bs>=0?bi:-1;
    }
  }catch(e){}
  try{
    if(dsh&&dsh.getTracksFor){
      const ts=dsh.getTracksFor('text')||[];
      let best=null,bs=-1;
      ts.forEach(t=>{const sc=langScore(t.lang||t.id);if(sc>bs){bs=sc;best=t;}});
      if(best&&bs>=0){dsh.setCurrentTrack(best);if(dsh.enableText)dsh.enableText(true);}
      else if(dsh.enableText)dsh.enableText(false);
    }
  }catch(e){}
}
async function ensureSrv(){
  if(srvWT)return srvWT;
  if(srvNo)return null;
  try{
    if(!('serviceWorker' in navigator)){srvNo=true;return null;}
    const reg=await navigator.serviceWorker.ready;
    if(!reg||!reg.active){srvNo=true;return null;}
    const c=await getWT();
    if(!c){srvNo=true;return null;}
    srvWT=c.createServer({controller:reg});
    return srvWT;
  }catch(e){srvNo=true;return null;}
}
function isHLS(u){return /\.m3u8($|[?#])/i.test(u);}
function isDASH(u){return /\.mpd($|[?#])/i.test(u);}
function killHLS(){if(hls){try{hls.destroy();}catch(e){}hls=null;}}
function torKill(t){
  return new Promise(r=>{
    if(!t)return r();
    let done=false;
    const fin=()=>{if(!done){done=true;r();}};
    setTimeout(fin,8000);
    try{t.destroy({destroyStore:true},fin);}catch(e){fin();}
  });
}
function killDASH(){if(dsh){try{dsh.destroy();}catch(e){}dsh=null;}}
function dlBlob(blob,name){
  const u=URL.createObjectURL(blob);
  const a=document.createElement('a');
  a.href=u;a.download=name;a.click();
  setTimeout(()=>URL.revokeObjectURL(u),15000);
}
function recMime(){
  if(!window.MediaRecorder)return '';
  const c=['video/webm;codecs=vp9,opus','video/webm;codecs=vp8,opus','video/webm'];
  for(const m of c){try{if(MediaRecorder.isTypeSupported(m))return m;}catch(e){}}
  return '';
}
function recEnd(){
  rec=null;
  if(recIv){clearInterval(recIv);recIv=null;}
  const b=$('ct-rec');
  b.classList.remove('rec');
  b.textContent='⏺ Grabar';
}
function recTick(){
  if(!rec)return;
  $('ct-rec').textContent='⏹ '+fmtT((Date.now()-recT0)/1000);
}
function recStop(){if(rec){try{rec.stop();}catch(e){recEnd();}}}
function recGo(){
  if(rec){recStop();return;}
  const v=$('ct-video');
  if(!v.classList.contains('on')){msg('No hay nada reproduciendose',true);return;}
  const mime=recMime();
  if(!mime){msg('Este navegador no puede grabar',true);return;}
  let st=null,secErr=false;
  try{st=v.captureStream?v.captureStream():(v.mozCaptureStream?v.mozCaptureStream():null);}
  catch(e){secErr=(e&&e.name==='SecurityError');}
  if(!st||!st.getTracks().length){
    msg(secErr?'Esta fuente no permite grabar (protegida por el servidor)':'No se puede grabar esta fuente',true);
    return;
  }
  try{rec=new MediaRecorder(st,{mimeType:mime});}catch(e){rec=null;msg('No se pudo iniciar la grabacion',true);return;}
  recCh=[];
  recT0=Date.now();
  rec.ondataavailable=e=>{if(e.data&&e.data.size)recCh.push(e.data);};
  rec.onerror=()=>{msg('Error al grabar',true);recEnd();};
  rec.onstop=()=>{
    const b=new Blob(recCh,{type:mime});
    recCh=[];
    recEnd();
    if(b.size){dlBlob(b,'grabacion-'+Date.now()+'.webm');msg('Grabacion lista');}
    else msg('No se grabo nada',true);
  };
  try{rec.start(2000);}catch(e){rec=null;msg('No se pudo iniciar la grabacion',true);return;}
  $('ct-rec').classList.add('rec');
  recIv=setInterval(recTick,1000);
  recTick();
}
const fmtT=s=>{s=Math.max(0,Math.floor(s||0));return Math.floor(s/60)+':'+String(s%60).padStart(2,'0');};
function vDiag(v){
  let buf=0;
  try{
    const b=v.buffered,t=v.currentTime||0;
    for(let i=0;i<b.length;i++){if(t>=b.start(i)&&t<=b.end(i)){buf=b.end(i)-t;break;}}
  }catch(e){}
  let dr=0;
  try{
    const q=v.getVideoPlaybackQuality?v.getVideoPlaybackQuality():null;
    dr=q?(q.droppedVideoFrames||0):(v.webkitDroppedFrameCount||0);
  }catch(e){}
  return{w:v.videoWidth||0,h:v.videoHeight||0,bf:Math.round(buf*10)/10,df:dr};
}
function stSend(){
  const v=$('ct-video');
  if(!v.classList.contains('on'))return;
  send({t:'st',p:v.paused,ct:(v.currentTime||0)+CO,d:CU?TQ.dr||0:isFinite(v.duration)?v.duration:0,...vDiag(v)});
}
function stStart(){if(!stIv)stIv=setInterval(stSend,1000);}
function stStop(){if(stIv){clearInterval(stIv);stIv=null;}}
function rcShow(d){
  rst=d;
  $('ct-rc').classList.add('on');
  $('ct-rc-b').textContent=d.p?'▶':'⏸';
  $('ct-rc-t').textContent=fmtT(d.ct)+' / '+(d.d?fmtT(d.d):'--:--');
  const sl=$('ct-rc-s');
  sl.disabled=!d.d;
  if(!rcDrag&&d.d>0)sl.value=Math.round(d.ct/d.d*1000);
  const p=[];
  if(d.w)p.push(d.w+'x'+d.h);
  if(d.bf!=null)p.push('buffer '+d.bf+'s');
  if(d.df)p.push(d.df+' frames perdidos');
  $('ct-rc-d').textContent=p.join('  ·  ');
}
function rcHide(){
  $('ct-rc').classList.remove('on');
  $('ct-rc-d').textContent='';
  rst={p:true,ct:0,d:0};rcDrag=false;
}
function vLive(){
  const v=$('ct-video');
  return v.classList.contains('on')&&!v.ended&&!!(v.currentSrc||v.srcObject);
}

async function wlGet(){
  if(!('wakeLock' in navigator)||wl||dead)return;
  try{wl=await navigator.wakeLock.request('screen');wl.addEventListener('release',()=>{wl=null;});}catch(e){}
}
async function wlDrop(){
  if(wl){await wl.release().catch(()=>{});wl=null;}
}
function onVis(){
  if(document.visibilityState!=='visible'||dead)return;
  wlGet();
  chkConn();
  shareGet().then(shareSend);
}
function chkConn(){
  if(dead)return;
  if(R)R.v();
  Object.keys(conns).forEach(p=>{
    const c=conns[p];
    if(c&&c.open)return;
    if(c){try{c.close();}catch(e){}}
    delete conns[p];delete miss[p];
  });
  if(Object.keys(conns).length||!wasLinked)return;
  if(linked)loseLink('Se desconecto el otro dispositivo');
  rejoin();
}
async function rejoin(){
  if(dead||!room||linked)return;
  msg('Reconectando...');
  cSince={};
  await joinRoom(room);
}

async function initPeer(){
  if(R)return;
  SM=await import(M_SL);
  await SM.SL_N1();
  R=SM.SL1({on:connectMissing,m:onSig});
}
function onSig(from,d){
  if(dead||!d||!d.type)return;
  let c=conns[from];
  if(d.type==='offer'){
    if(c&&c.open)return;
    if(c)dropPeer(from);
    c=SM.SL_P1(0,s=>R.tx(from,s),from);
    hookConn(c);
  }
  if(c)c.signal(d);
}

function hookConn(c){
  conns[c.peer]=c;
  miss[c.peer]=0;
  const op=()=>{
    linked=true;wasLinked=true;
    delete cSince[c.peer];
    clearTimeout(joinTo);
    msg('');
    $('ct-pair').classList.add('off');
    $('ct-main').classList.add('on');
    $('ct-tt').textContent=isHost?'Modo TV':'Enviar a la TV';
    $('ct-wait').classList.toggle('on',isHost);
    $('ct-send').classList.toggle('off',isHost);
    $('ct-stop-w').classList.add('on');
    wtOff();
    if(!isHost){shareSend();pasteIn();}
    startHB();
  };
  if(c.open)op();else c.on('open',op);
  c.on('data',d=>onData(d,c.peer));
  c.on('stream',s=>playStream(s));
  c.on('close',()=>dropPeer(c.peer));
  c.on('error',()=>dropPeer(c.peer));
}
function dropPeer(p){
  const c=conns[p];
  if(c){try{c.close();}catch(e){}}
  delete conns[p];delete miss[p];
  if(Object.keys(conns).length||!linked)return;
  loseLink('Se desconecto el otro dispositivo');
}
function loseLink(txt){
  linked=false;
  stopHB();
  rcHide();
  msg(txt,true);
  if(vLive())return;
  $('ct-main').classList.remove('on');
  $('ct-pair').classList.remove('off');
  $('ct-stop-w').classList.remove('on');
}
function send(d){
  if(CD){cdSend(d);return;}
  Object.values(conns).forEach(c=>{if(c.open)try{c.send(d);}catch(e){}});
}
function startHB(){
  if(hbIv)return;
  hbIv=setInterval(()=>{
    Object.keys(conns).forEach(p=>{
      const c=conns[p];
      if(!c||!c.open){dropPeer(p);return;}
      miss[p]=(miss[p]||0)+1;
      if(miss[p]>3){dropPeer(p);return;}
      try{c.send({t:'ping'});}catch(e){dropPeer(p);}
    });
  },5000);
}
function stopHB(){if(hbIv){clearInterval(hbIv);hbIv=null;}}
async function resetPair(txt){
  linked=false;wasLinked=false;
  clearTimeout(joinTo);
  stopHB();
  stopAll(false);
  cSince={};
  $('ct-stop-w').classList.remove('on');
  chHide();
  $('ct-main').classList.remove('on');
  $('ct-pair').classList.remove('off');
  msg(txt||'',!!txt);
  if(dead)return;
  leaveRoom();
  isHost=true;
  const c0=myCode;
  if(c0)showQR(c0);
  await newRoom();
  if(myCode!==c0)showQR(myCode);
}

async function joinRoom(rid,noConn){
  await initPeer();
  let d;
  try{d=await R.join(rid);}
  catch(e){msg('Error al unirse',true);return false;}
  if(!d)return false;
  room=rid;
  if(!noConn)connectMissing(d.peers);
  return d;
}
async function newRoom(){
  for(let i=0;i<4;i++){
    if(!myCode||i>0)myCode=genCode();
    const d=await joinRoom('cast-'+myCode,true);
    if(!d)return false;
    if(!d.peers||!d.peers.length)return d;
    leaveRoom();
  }
  return false;
}
function connectMissing(peers){
  if(!R||dead)return;
  (peers||[]).forEach(p=>{
    if(!(R.me<p.pid))return;
    const c=conns[p.pid];
    if(c&&c.open)return;
    if(cSince[p.pid]&&Date.now()-cSince[p.pid]<CT_RT)return;
    if(c){try{c.close();}catch(e){}delete conns[p.pid];delete miss[p.pid];}
    cSince[p.pid]=Date.now();
    hookConn(SM.SL_P1(1,s=>R.tx(p.pid,s),p.pid));
  });
}
function leaveRoom(){
  if(R)R.leave();
  room=null;
}

async function showQR(code){
  $('ct-code').textContent=code;
  try{await (await import(M_SL)).SL_Q1($('ct-qr'),code,174);}
  catch(e){$('ct-qr').textContent='QR no disponible';}
}

function loadJS(u){
  return new Promise((res,rej)=>{
    const s=document.createElement('script');
    s.src=u;s.onload=res;s.onerror=rej;
    document.head.appendChild(s);
  });
}
async function scan(){
  if(qrCam)return;
  $('ct-cmod').classList.add('on');
  msg('Iniciando camara...');
  try{
    if(!window.Html5Qrcode)await loadJS(M_H5Q);
    $('ct-reader').innerHTML='';
    const inst=new Html5Qrcode('ct-reader');
    qrCam=inst;
    await inst.start({facingMode:'environment'},{fps:10,qrbox:{width:240,height:240}},raw=>{
      const s=String(raw||'').trim();
      const code=(s.includes('#')?s.split('#').pop():s).trim().toUpperCase();
      if(!code)return;
      stopScan();
      $('ct-join').value=code;
      doJoin();
    },()=>{});
    if(qrCam!==inst){killScan(inst);return;}
    msg('Apunta al codigo QR');
  }catch(e){
    stopScan();
    msg('Error camara',true);
  }
}
function killScan(c){
  if(!c)return;
  Promise.resolve().then(()=>c.stop()).catch(()=>{}).then(()=>{try{c.clear();}catch(e){}});
}
function stopScan(){
  const c=qrCam;
  qrCam=null;
  killScan(c);
  $('ct-cmod').classList.remove('on');
}

function localMode(on){
  localOn=on;
  $('ct-pair').classList.toggle('off',on);
  $('ct-main').classList.toggle('on',on);
  $('ct-main').classList.toggle('loc',on);
  if(on){
    $('ct-send').classList.add('off');
    $('ct-wait').classList.remove('on');
    $('ct-tt').textContent='Viendo aca';
    $('ct-stop-w').classList.add('on');
  }
}
async function localGo(v){
  localMode(true);
  msg('');
  if(isMag(v)){await recvFile({magnet:v,name:magName(v)||'torrent'});return;}
  wtOn();
  let lista=false;
  try{lista=await chTry(v);}catch(e){}
  wtOff();
  if(lista)return;
  await playLink(v);
}
async function doJoin(){
  let raw=($('ct-join').value||'').trim();
  if(!raw)return;
  if(isPin(raw.split('#').pop()))raw=raw.split('#').pop();
  if(!isPin(raw)){
    if(!okURL(raw)&&!isMag(raw)){msg('No parece un codigo ni un enlace',true);return;}
    $('ct-join').value='';
    return localGo(raw);
  }
  const code=raw.toUpperCase();
  if(code===myCode){msg('Ese es tu propio codigo',true);return;}
  wtOn();
  msg('Conectando...');
  leaveRoom();
  isHost=false;
  const d=await joinRoom('cast-'+code);
  if(!d){wtOff();return;}
  clearTimeout(joinTo);
  joinTo=setTimeout(()=>{
    wtOff();
    if(!linked)resetPair(d.peers&&d.peers.length?'No se pudo conectar':'No se encontro ese codigo');
  },15000);
}

function fsReq(){
  const v=$('ct-video');
  if(v.requestFullscreen)return v.requestFullscreen();
  if(v.webkitRequestFullscreen)return Promise.resolve(v.webkitRequestFullscreen());
  if(v.webkitEnterFullscreen)return Promise.resolve(v.webkitEnterFullscreen());
  return Promise.reject();
}
function exitFS(){
  if(document.fullscreenElement)document.exitFullscreen().catch(()=>{});
  else if(document.webkitFullscreenElement&&document.webkitExitFullscreen)document.webkitExitFullscreen();
}
function vShow(){
  if(AP&&window.__CS)window.__CS.postMessage('S:1');
  $('ct-video').classList.add('on');
  $('ct-stop-w').classList.add('on');
  $('ct-fs').classList.remove('ct-hid');
  if(recMime())$('ct-rec').classList.remove('ct-hid');
  stStart();
}
function playStream(s){
  const v=$('ct-video');
  vShow();
  v.srcObject=s;
  v.play().catch(()=>{});
}
function playSrc(u){
  const v=$('ct-video');
  auOff();CO=0;CU=0;
  killHLS();killDASH();
  clrSubs();
  vShow();
  v.srcObject=null;
  v.src=u;
  if(curURL&&curURL!==u)URL.revokeObjectURL(curURL);
  curURL=u.slice(0,5)==='blob:'?u:null;
  v.play().catch(()=>{});
}

function vWait(ms){
  const v=$('ct-video');
  return new Promise(res=>{
    const done=r=>{clearTimeout(t);v.removeEventListener('error',onE);v.removeEventListener('loadeddata',onL);res(r);};
    const onE=()=>done(false),onL=()=>done(true);
    const t=setTimeout(()=>done(false),ms);
    v.addEventListener('error',onE);
    v.addEventListener('loadeddata',onL);
  });
}
async function tryNat(u,ms){
  const p=vWait(ms||12000);
  playSrc(u);
  return p;
}
async function tryDL(u){
  try{
    const r=await fetch(u);
    if(!r.ok)return false;
    if(Number(r.headers.get('content-length')||0)>CT_MB)return 'big';
    const b=await r.blob();
    const p=vWait(12000);
    playSrc(URL.createObjectURL(b));
    return p;
  }catch(e){return false;}
}
async function cx(o){
  if(!CX){
    await window.__AP1;
    let ok;
    const p=new Promise(r=>{ok=r;}),c=CX=window.CA1('Television_Online','cast',{},j=>{
      if(j.pt){CXB='http://127.0.0.1:'+j.pt;ok();}
      else if(j.k&&CXW.has(j.k)){CXW.get(j.k)(j);CXW.delete(j.k);}
      else if(j.tq)tqOn(j.tq);
      else if(j.cs&&CD)rcShow(j.cs);
    });
    c.fin.catch(()=>{}).finally(()=>{if(CX===c)CX=null;ok();CXW.forEach(f=>f({e:'App'}));CXW.clear();});
    await p;
    if(CX!==c)return{e:'App'};
  }
  const k=++CXK;
  return new Promise(r=>{CXW.set(k,r);CX.parar({...o,k});});
}
const isMed=u=>/\.(m3u8?|mpd|mp4|m4v|webm|mkv|mov|mp3|m4a|ogg|ts)($|[?#])/i.test(u);
const ytI=(u,v)=>window.__AP1.then(()=>new Promise(ok=>{let r=null;window.CA1('DLA','dla',{o:'i',u,...(v?{v}:{})},o=>{if(o&&'r' in o)r=o.r;}).fin.then(()=>ok(r),()=>ok(null));}));
function auOff(){if(AU){AU.pause();AU.removeAttribute('src');AU.load();}}
function auOn(a){
  const v=$('ct-video');
  if(!AU){
    AU=new Audio();
    const S=()=>{if(AU.src&&Math.abs(AU.currentTime-v.currentTime)>.3)AU.currentTime=v.currentTime;};
    v.addEventListener('playing',()=>{if(AU.src){S();AU.play().catch(()=>{});}});
    v.addEventListener('pause',()=>{if(AU.src&&!AU.W)AU.pause();});
    v.addEventListener('waiting',()=>{if(AU.src)AU.pause();});
    v.addEventListener('seeked',S);
    v.addEventListener('timeupdate',S);
    v.addEventListener('ratechange',()=>{AU.playbackRate=v.playbackRate;});
    v.addEventListener('volumechange',()=>{AU.volume=v.volume;AU.muted=v.muted;});
    AU.addEventListener('waiting',()=>{if(!v.paused){AU.W=1;v.pause();}});
    AU.addEventListener('canplay',()=>{if(AU.W){AU.W=0;v.play().catch(()=>{});}});
  }
  AU.src=a;
}
async function dual(s,a){
  const p=vWait(15000);
  playSrc(s);auOn(a);
  return p;
}
async function tryYT(u,y){
  msg('Buscando el video, tarda unos segundos...');
  const d=await ytI(u,Math.min(1080,Math.round(screen.height*(devicePixelRatio||1))));
  if(!d||y!==YY)return false;
  msg('Cargando video...');
  if(d.s&&d.m&&await dual(d.s,d.m))return true;
  return !!d.p&&await tryNat(d.p,15000);
}
async function sendLink(u,h){
  if(AP&&!h&&!isMed(u)){
    wtOn();msg('Buscando el video, tarda unos segundos...');
    const d=await ytI(u,1080);
    wtOff();
    if(d&&(d.p||d.s)){
      const q=d.s&&d.m;
      send({t:'link',v:q?d.s:d.p,a:q?d.m:void 0,o:u,dr:d.d,n:d.t});
      msg('Enviado'+(q?' en '+d.sh+'p':''));
      return;
    }
  }
  send({t:'link',v:u,...(h?{h}:{})});
  msg('Enlace enviado');
}
async function cdSend(d){
  let r=null;
  if(d.t==='link')r=await cx({o:'p',i:CD.i,u:d.v,a:d.a,h:d.h,t:d.n,dr:d.dr});
  else if(d.t==='file'){wtOn();r=await cx({o:'t',u:d.magnet});}
  else if(d.t==='ctl')r=await cx({o:'c',a:d.a,v:d.v});
  else if(d.t==='stop')r=await cx({o:'x'});
  if(!r)return;
  if(r.e){wtOff();msg('Error TV '+r.e,true);}
  if(r.cs)rcShow(r.cs);
}
async function cdFind(){
  wtOn();msg('Buscando TV en la red...');
  const r=await cx({o:'d'}),g=$('ct-dv');
  wtOff();
  g.textContent='';
  if(!r.d||!r.d.length){msg('No se encontro ninguna TV. Tiene que estar prendida y en el mismo wifi',true);return;}
  msg('');
  r.d.forEach(x=>{
    const b=mkEl('button','ct-b');
    b.textContent=(x.t==='c'?'Chromecast: ':'TV: ')+x.n;
    b.onclick=()=>{
      CD=x;g.textContent='';
      $('ct-pair').classList.add('off');
      $('ct-main').classList.add('on');
      $('ct-send').classList.remove('off');
      $('ct-wait').classList.remove('on');
      $('ct-send-file').classList.add('ct-hid');
      $('ct-send-scr').classList.add('ct-hid');
      $('ct-stop-w').classList.add('on');
      $('ct-tt').textContent='Transmitiendo a '+x.n;
    };
    g.appendChild(b);
  });
}
function tqOn(q){
  if(q.e){wtOff();bar(null);msg('Error Torrent '+q.e,true);return;}
  if(q.p!=null){
    bar(q.p*100);
    if(q.m)msg('Buscando fuentes, '+q.c+' conexiones');
    if(linked&&!CD&&q.p*100-lastProg>=1){lastProg=q.p*100;send({t:'prog',v:lastProg});}
    return;
  }
  if(q.u){
    TQ=q;
    if(CD){
      msg('Abriendo en la TV...');
      cx({o:'p',i:CD.i,f:1,c:CD.t==='c'&&!(/mp4/.test(q.ff)&&q.fv==='h264'&&/^(aac|mp3)$/.test(q.fa))?1:0,dr:q.dr,t:q.n}).then(r=>{wtOff();msg(r.e?'Error TV '+r.e:'',!!r.e);});
      return;
    }
    wtOff();msg('');
    if(VOK.test(q.fv)&&AOK.test(q.fa)&&(/mp4/.test(q.ff)||/\.webm$/i.test(q.n)))playSrc(CXB+q.u);else tqC(0);
    if(linked)send({t:'fileok'});
  }
  if(q.su&&!CD)fetch(CXB+q.su).then(r=>addSub(r)).then(subEs).catch(()=>{});
}
function tqC(t){
  t=Math.max(0,Math.floor(t));
  playSrc(CXB+TQ.u.replace(/\/f\/(\w+)\/v$/,'/c/$1')+'?t='+t);
  CO=t;CU=1;
}
async function tryDASH(u){
  const v=$('ct-video');
  let MP;
  try{
    const m=await import(M_DASH);
    MP=m.MediaPlayer||(m.default&&m.default.MediaPlayer);
  }catch(e){return false;}
  if(!MP)return false;
  killHLS();killDASH();
  vShow();
  v.srcObject=null;
  v.removeAttribute('src');
  if(curURL){URL.revokeObjectURL(curURL);curURL=null;}
  let fin;
  const bad=new Promise(r=>{fin=r;});
  try{
    dsh=MP().create();
    dsh.on('error',()=>fin(false));
    dsh.initialize(v,u,true);
  }catch(e){killDASH();return false;}
  const ok=await Promise.race([vWait(15000),bad]);
  if(!ok)killDASH();
  return ok;
}
async function tryHLS(u){
  const v=$('ct-video');
  let H;
  try{H=(await import(M_HLS)).default;}catch(e){return false;}
  if(!H||!H.isSupported())return false;
  killHLS();killDASH();
  vShow();
  v.srcObject=null;
  v.removeAttribute('src');
  if(curURL){URL.revokeObjectURL(curURL);curURL=null;}
  hls=new H();
  let fin;
  const bad=new Promise(r=>{fin=r;});
  hls.on(H.Events.ERROR,(_,d)=>{if(d&&d.fatal)fin(false);});
  hls.on(H.Events.MANIFEST_PARSED,()=>v.play().catch(()=>{}));
  hls.loadSource(u);
  hls.attachMedia(v);
  const ok=await Promise.race([vWait(15000),bad]);
  if(!ok)killHLS();
  else subEs();
  return ok;
}
async function playLink(u,o){
  o=o||{};
  if(!okURL(u)){msg('Enlace no valido',true);return;}
  const y=++YY;
  wtOn();
  try{
    if(o.a){
      msg('Cargando video...');
      if(await dual(u,o.a)||AP&&o.o&&await tryYT(o.o,y))msg('');else ctNo();
      return;
    }
    if(BX&&o.h){
      msg('Cargando canal...');
      const r=await cx({o:'h',u,h:o.h});
      if(r.u&&(await tryHLS(CXB+r.u)||await tryNat(CXB+r.u,8000))){msg('');return;}
    }
    if(AP&&!isMed(u)&&await tryYT(u,y)){msg('');return;}
    msg('Cargando enlace...');
    if(await tryNat(u)){msg('');return;}
    if(isDASH(u)){
      msg('Probando modo stream...');
      if(await tryDASH(u)){msg('');return;}
    }else{
      if(!isHLS(u)){
        msg('No se pudo reproducir directo, descargando...');
        const r=await tryDL(u);
        if(r===true){msg('');return;}
        if(r==='big'){msg('Enlace muy pesado, usa Enviar archivo',true);return;}
      }
      msg('Probando modo stream...');
      if(await tryHLS(u)){msg('');return;}
    }
    if(AP&&o.o&&await tryYT(o.o,y)){msg('');return;}
    ctNo();
  }finally{wtOff();}
}
function ctNo(){
  const v=$('ct-video');
  auOff();
  v.removeAttribute('src');v.load();v.classList.remove('on');
  msg('Enlace no compatible'+(AP?'':'. Con la app Che😻Agana se ven YouTube y mas'),true);
}

async function opfsDir(){
  const root=await navigator.storage.getDirectory();
  const apps=await root.getDirectoryHandle('Apps',{create:true});
  return await apps.getDirectoryHandle('Cast',{create:true});
}
async function opfsGet(name){
  const dir=await opfsDir();
  return await(await dir.getFileHandle(name)).getFile();
}
async function opfsSave(f,name){
  const dir=await opfsDir();
  const fh=await dir.getFileHandle(name,{create:true});
  await f.stream().pipeTo(await fh.createWritable());
  return await fh.getFile();
}
async function opfsClear(){
  try{
    const root=await navigator.storage.getDirectory();
    const apps=await root.getDirectoryHandle('Apps');
    await apps.removeEntry('Cast',{recursive:true});
  }catch(e){}
}

async function getWT(){
  if(wt)return wt;
  const[a,b]=await Promise.all([import(M_WT),import(M_HCS)]);
  HCS=b.default||b;
  wt=new(a.default||a)();
  wt.on('error',e=>msg('Error Archivo '+(e&&e.message?e.message:''),true));
  return wt;
}
async function sendFile(f){
  msg('Preparando archivo...');
  wtOn();
  let c=null;
  try{c=await getWT();}
  catch(e){wtOff();msg('No se pudo preparar el envio',true);return;}
  if(seedT){try{seedT.destroy({destroyStore:true});}catch(e){}seedT=null;}
  try{
  c.seed(f,{name:f.name,store:HCS,destroyStoreOnDestroy:true,announce:WT_TR},t=>{
    seedT=t;
    send({t:'file',magnet:t.magnetURI,name:f.name,mime:f.type||''});
    msg('Esperando que la TV empiece a descargar');
    wtOff();
    bar(0);
  });
  }catch(e){wtOff();msg('No se pudo preparar el envio',true);}
}

async function torStream(f,sub){
  const srv=await ensureSrv();
  if(!srv)return false;
  const v=$('ct-video');
  killHLS();killDASH();
  vShow();
  v.srcObject=null;
  v.removeAttribute('src');
  if(curURL){URL.revokeObjectURL(curURL);curURL=null;}
  clrSubs();
  msg('Preparando reproduccion...');
  const p=vWait(75000);
  try{f.streamTo(v);}catch(e){return false;}
  const ok=await p;
  if(!ok)return false;
  if(sub)await addSub(sub);
  subEs();
  v.play().catch(()=>{});
  return true;
}
async function recvFile(d){
  if(BX){
    msg('Buscando el torrent...');wtOn();bar(0);lastProg=-1;
    const r=await cx({o:'t',u:d.magnet});
    if(r.e){wtOff();bar(null);msg('Error Torrent '+r.e,true);}
    return;
  }
  msg('Descargando, se vera cuando termine');
  wtOn();
  bar(0);
  lastProg=-1;
  let c;
  try{c=await getWT();}catch(e){msg('No se pudo recibir el archivo',true);bar(null);return;}
  if(curTorrent){const old=curTorrent;curTorrent=null;await torKill(old);}
  try{
    const prev=await c.get(d.magnet);
    if(prev)await torKill(prev);
  }catch(e){}
  await opfsClear();
  c.add(d.magnet,{store:HCS,destroyStoreOnDestroy:true,announce:WT_TR},async t=>{
    curTorrent=t;
    const vids=pickVid(t.files);
    const f=vids[0]||t.files[0];
    if(!f){msg('Error Archivo, torrent vacio',true);return;}
    const sub=pickSub(t.files);
    const img=(t.files||[]).find(x=>IMG_RE.test(x.name));
    t.on('download',()=>{
      const p=t.progress*100;
      bar(p);
      if(p-lastProg>=1){lastProg=p;send({t:'prog',v:p});}
    });
    if(img){
      try{img.select(1);}catch(e){}
      img.blob().then(b=>{
        clrPoster();
        posterURL=URL.createObjectURL(b);
        $('ct-video').poster=posterURL;
      }).catch(()=>{});
    }
    const strOk=await torStream(f,sub);
    if(strOk){
      try{t.deselect(0,t.pieces.length-1);}catch(e){}
      try{f.select(1);}catch(e){}
      if(sub)try{sub.select(1);}catch(e){}
      if(img)try{img.select(1);}catch(e){}
      wtOff();
      msg('');
      send({t:'fileok'});
      return;
    }
    msg('Descargando, se vera cuando termine');
    t.once('done',async()=>{
      bar(null);
      send({t:'fileok'});
      try{
        wtOff();
        msg('Guardando...');
        const ext=String(d.name||'').match(/\.[a-zA-Z0-9]{1,8}$/);
        const nm='recibido'+(ext?ext[0]:'');
        await opfsSave(f,nm);
        const sb=sub?await(await sub.blob()).text().catch(()=>null):null;
        curTorrent=null;
        await torKill(t);
        playSrc(URL.createObjectURL(await opfsGet(nm)));
        if(sb){
          const vtt=/^\s*WEBVTT/.test(sb)?sb:srt2vtt(sb);
          const tr=document.createElement('track');
          tr.kind='subtitles';tr.srclang='es';tr.label='Espanol';tr.default=true;
          tr.src=URL.createObjectURL(new Blob([vtt],{type:'text/vtt'}));
          $('ct-video').appendChild(tr);
          subEs();
        }
        msg('');
      }catch(e){msg('Error Archivo, no se pudo abrir',true);}
    });
  });
}

async function shareScreen(){
  if(!navigator.mediaDevices||!navigator.mediaDevices.getDisplayMedia){msg('Este dispositivo no puede compartir pantalla',true);return;}
  try{scrStream=await navigator.mediaDevices.getDisplayMedia({video:{frameRate:30},audio:true});}
  catch(e){return;}
  const to=Object.keys(conns).find(p=>conns[p]&&conns[p].open);
  if(!to){scrStream.getTracks().forEach(t=>t.stop());scrStream=null;msg('Sin conexion',true);return;}
  curCall=conns[to];
  curCall.add(scrStream);
  msg('Compartiendo pantalla');
  scrStream.getVideoTracks()[0].addEventListener('ended',()=>stopAll(true));
}

function stopAll(local){
  YY++;auOff();CO=0;CU=0;TQ=null;
  if(CX)cx({o:'tx'});
  if(AP&&window.__CS)window.__CS.postMessage('S:0');
  if(scrStream){scrStream.getTracks().forEach(t=>t.stop());scrStream=null;}
  if(curCall){try{curCall.rm();}catch(e){}curCall=null;}
  if(curTorrent){try{curTorrent.destroy({destroyStore:true});}catch(e){}curTorrent=null;}
  recStop();
  $('ct-rec').classList.add('ct-hid');
  killHLS();killDASH();
  clrSubs();
  clrPoster();
  stStop();
  rcHide();
  wtOff();
  exitFS();
  opfsClear();
  const v=$('ct-video');
  v.pause();v.removeAttribute('src');v.srcObject=null;v.classList.remove('on');v.load();
  $('ct-fs').classList.add('ct-hid');
  if(curURL){URL.revokeObjectURL(curURL);curURL=null;}
  bar(null);msg('');
  if(local)send({t:'stop'});
}

function onData(d,from){
  if(!d||!d.t)return;
  if(from)miss[from]=0;
  if(d.t==='ping'){const c=conns[from];if(c&&c.open)try{c.send({t:'pong'});}catch(e){}return;}
  if(d.t==='pong')return;
  if(d.t==='fileok'){bar(null);msg('Enviado');return;}
  if(d.t==='prog'){bar(d.v);msg('Enviando archivo');return;}
  if(d.t==='st'){rcShow(d);return;}
  if(d.t==='ctl'){
    const v=$('ct-video');
    if(!v.classList.contains('on'))return;
    if(d.a==='play')v.play().catch(()=>{});
    else if(d.a==='pause')v.pause();
    else if(d.a==='seek'&&isFinite(d.v)){if(CU)tqC(d.v);else v.currentTime=Math.max(0,d.v);}
    stSend();
    return;
  }
  if(d.t==='link')playLink(d.v,d);
  else if(d.t==='file')recvFile(d);
  else if(d.t==='stop')stopAll(false);
}

$('ct-fs').onclick=()=>{fsReq().catch(()=>{});};
$('ct-rec').onclick=recGo;
$('ct-video').addEventListener('play',stSend);
$('ct-video').addEventListener('pause',stSend);
$('ct-video').addEventListener('seeked',stSend);
$('ct-rc-b').onclick=()=>send({t:'ctl',a:rst.p?'play':'pause'});
$('ct-rc-m').onclick=()=>send({t:'ctl',a:'seek',v:Math.max(0,rst.ct-10)});
$('ct-rc-p').onclick=()=>send({t:'ctl',a:'seek',v:rst.ct+10});
$('ct-rc-s').addEventListener('pointerdown',()=>{rcDrag=true;});
$('ct-rc-s').addEventListener('input',()=>{
  if(!rst.d)return;
  $('ct-rc-t').textContent=fmtT($('ct-rc-s').value/1000*rst.d)+' / '+fmtT(rst.d);
});
$('ct-rc-s').addEventListener('change',()=>{
  rcDrag=false;
  if(rst.d)send({t:'ctl',a:'seek',v:$('ct-rc-s').value/1000*rst.d});
});
$('ct-go').onclick=doJoin;
$('ct-scan').onclick=scan;
$('ct-ccl').onclick=stopScan;
$('ct-join').addEventListener('keydown',e=>{if(e.key==='Enter')doJoin();});
$('ct-send-link').onclick=async()=>{
  const u=($('ct-link').value||'').trim();
  if(!u)return;
  if(isMag(u)){
    send({t:'file',magnet:u,name:magName(u)||'torrent',mime:''});
    $('ct-link').value='';
    msg('Torrent enviado');
    wtOn();
    setTimeout(wtOff,6000);
    return;
  }
  if(!okURL(u)){msg('Enlace no valido',true);return;}
  wtOn();
  let esLista=false;
  try{esLista=await chTry(u);}catch(e){}
  wtOff();
  if(esLista){$('ct-link').value='';return;}
  $('ct-link').value='';
  await sendLink(u);
};
$('ct-ch-x').onclick=chHide;
$('ct-ch-f').addEventListener('input',()=>{
  const q=$('ct-ch-f').value.trim().toLowerCase();
  chDraw(q?chAll.filter(c=>(c.name+' '+c.group).toLowerCase().includes(q)):chAll);
});
$('ct-link').addEventListener('focus',pasteIn);
$('ct-send-file').onclick=()=>$('ct-fi').click();
$('ct-fi').onchange=e=>{const f=e.target.files[0];e.target.value='';if(f)sendFile(f);};
$('ct-send-scr').onclick=shareScreen;
$('ct-dv-b').onclick=cdFind;
if(BX)$('ct-dv-b').classList.remove('ct-hid');
$('ct-stop').onclick=()=>{
  stopAll(true);
  if(CD){
    CD=null;
    $('ct-main').classList.remove('on');
    $('ct-pair').classList.remove('off');
    $('ct-stop-w').classList.remove('on');
    $('ct-send-file').classList.remove('ct-hid');
    if(navigator.mediaDevices&&navigator.mediaDevices.getDisplayMedia)$('ct-send-scr').classList.remove('ct-hid');
    chHide();rcHide();msg('');
    return;
  }
  if(localOn){localMode(false);chHide();msg('');return;}
  if(!linked&&!dead)resetPair();
};

if(navigator.mediaDevices&&navigator.mediaDevices.getDisplayMedia)$('ct-send-scr').classList.remove('ct-hid');

function teardown(){
  dead=true;
  stopScan();
  stopHB();
  stopAll(false);
  leaveRoom();
  Object.values(conns).forEach(c=>{try{c.close();}catch(e){}});
  conns={};
  if(seedT){try{seedT.destroy({destroyStore:true});}catch(e){}seedT=null;}
  if(wt){try{wt.destroy();}catch(e){}wt=null;}
  opfsClear();
  if(R){R.fin();R=null;}
  CD=null;
  if(CX){CX.parar();CX=null;}
  if(curURL){URL.revokeObjectURL(curURL);curURL=null;}
  wlDrop();
  document.removeEventListener('visibilitychange',onVis);
  window.removeEventListener('online',chkConn);
  window.removeEventListener('beforeunload',teardown);
}
document.addEventListener('visibilitychange',onVis);
window.addEventListener('online',chkConn);
window.addEventListener('beforeunload',teardown);
const cEl=document.getElementById('content');
if(cEl)cEl.addEventListener('contentUnload',teardown,{once:true});

(async function(){
  wlGet();
  shareGet();
  try{
    await initPeer();
  }catch(e){msg('Error Conexion, no se pudo iniciar',true);return;}
  if(PRE){
    $('ct-join').value=PRE;
    showQR(PRE);
    doJoin();
    return;
  }
  isHost=true;
  myCode=genCode();
  showQR(myCode);
  const c0=myCode;
  await newRoom();
  if(myCode!==c0)showQR(myCode);
})();
})();
</script>

<script type="text/node" id="cast">
import {createRequire} from 'module';const require=createRequire(import.meta.url);
const http=require('http'),dgram=require('dgram'),tls=require('tls'),fs=require('fs'),fp=require('fs/promises'),cp=require('child_process'),cr=require('crypto'),dns=require('dns/promises'),net=require('net'),{Readable}=require('stream');
const B=process.env.CA_BIN,H=process.env.HOME,K=cr.randomBytes(16).toString('hex'),D=new Map(),R=new Map();
const W=t=>new Promise(r=>setTimeout(r,t)),O=o=>process.stdout.write(JSON.stringify(o)+'\n');
const X=s=>String(s).replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';'),XD=s=>s.replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&quot;/g,'"').replace(/&apos;/g,"'").replace(/&amp;/g,'&');
const TG=(x,t)=>{const m=new RegExp('<(?:\\w+:)?'+t+'(?:\\s[^>]*)?>([^<]*)</','i').exec(x);return m?XD(m[1].trim()):'';};
const TS=s=>{const p=String(s||'').split(':').map(Number);return p.length===3&&p.every(isFinite)?p[0]*3600+p[1]*60+p[2]:0;};
const HM=v=>{v=Math.max(0,Math.floor(v||0));return Math.floor(v/3600)+':'+String(Math.floor(v/60)%60).padStart(2,'0')+':'+String(v%60).padStart(2,'0');};
const MT=f=>({mp4:'video/mp4',m4v:'video/mp4',mkv:'video/x-matroska',webm:'video/webm',avi:'video/x-msvideo',mov:'video/quicktime'})[String(f).split('.').pop().toLowerCase()]||'application/octet-stream';
const GV=u=>{try{return /(^|\.)googlevideo\.com$/.test(new URL(u).hostname);}catch(e){return false;}};
const DF=o=>'DLNA.ORG_OP='+o+';DLNA.ORG_CI=0;DLNA.ORG_FLAGS=01700000000000000000000000000000';
const HD={'Access-Control-Allow-Origin':'*','transferMode.dlna.org':'Streaming'};
let P=0,C=null,T=null;

const HH=h=>{const o={};if(h&&h.ua)o['user-agent']=String(h.ua);if(h&&h.rf)o.referer=String(h.rf);return o;};
const PV=a=>{if(net.isIPv6(a)){a=a.toLowerCase();return a.startsWith('::ffff:')?PV(a.slice(7)):a==='::1'||a==='::'||/^(f[cd]|fe[89ab])/.test(a);}const[b,c]=a.split('.').map(Number);return b===10||b===127||b===0||b===169&&c===254||b===172&&c>=16&&c<32||b===192&&c===168||b===100&&c>=64&&c<128||b>=224;};
async function OK1(u){const x=new URL(u),h=x.hostname.replace(/^\[|\]$/g,'');if(!/^https?:$/.test(x.protocol))throw new Error('url');const l=net.isIP(h)?[{address:h}]:await dns.lookup(h,{all:true});if(!l.length||l.some(a=>PV(a.address)))throw new Error('url');}
async function FT(u,o,n=0){await OK1(u);const r=await fetch(u,{...o,redirect:'manual'});const l=r.headers.get('location');if(r.status>299&&r.status<400&&l&&n<5)return FT(new URL(l,u).href,o,n+1);r.U=u;return r;}
const PIPE=(r,s)=>{if(!r.body)return s.end();const b=Readable.fromWeb(r.body);b.on('error',()=>s.destroy());s.on('close',()=>b.destroy());b.pipe(s);};
const RG=(q,n)=>{const m=/^bytes=(\d*)-(\d*)$/.exec(q.headers.range||'');if(!m||!m[1]&&!m[2])return null;const a=m[1]?+m[1]:Math.max(0,n-m[2]),b=m[1]&&m[2]?Math.min(+m[2],n-1):n-1;return a<n&&a<=b?[a,b]:false;};

const SS=q=>Math.max(0,+new URL(q.url,'http://x').searchParams.get('t')||0),SK=z=>z>0?['-ss',String(z)]:[];
const SV=http.createServer((q,s)=>{
  const p=q.url.split('?')[0].split('/'),f={f:FS1,c:CF1,r:RM1,p:PX1,h:HX1}[p[1]];
  if(p[2]!==K||!f)return s.writeHead(404).end();
  Promise.resolve().then(()=>f(q,s,p.slice(3))).catch(()=>{if(!s.headersSent)s.writeHead(502);s.end();});
});

function FS1(q,s,[k]){
  const t=T,f=k==='s'?t&&t.sb:t&&t.f;
  if(!f)return s.writeHead(404).end();
  if(k==='s'){s.writeHead(200,{...HD,'Content-Type':'text/plain; charset=utf-8'});return f.createReadStream().on('error',()=>s.end()).pipe(s);}
  const n=f.length,g=RG(q,n);
  if(g===false)return s.writeHead(416,{'Content-Range':'bytes */'+n}).end();
  const[a,b]=g||[0,n-1];
  s.writeHead(g?206:200,{...HD,'contentFeatures.dlna.org':DF('01'),'Content-Type':MT(f.name),'Accept-Ranges':'bytes','Content-Length':b-a+1,...(g?{'Content-Range':`bytes ${a}-${b}/${n}`}:{})});
  if(q.method==='HEAD')return s.end();
  const r=f.createReadStream({start:a,end:b});
  r.on('error',()=>s.destroy());
  s.on('close',()=>r.destroy());
  r.pipe(s);
}
function CF1(q,s){
  const t=T;
  if(!t||!t.f)return s.writeHead(404).end();
  s.writeHead(200,{...HD,'contentFeatures.dlna.org':DF('00'),'Content-Type':'video/mp4'});
  if(q.method==='HEAD')return s.end();
  const f=cp.spawn(B+'/ffmpeg',['-hide_banner','-loglevel','error',...SK(SS(q)),'-i','http://127.0.0.1:'+P+'/f/'+K+'/v','-map','0:v:0','-map','0:a:0?','-c:v','copy','-c:a','aac','-ac','2','-b:a','192k','-f','mp4','-movflags','frag_keyframe+empty_moov+default_base_moof','pipe:1'],{stdio:['ignore','pipe','ignore']});
  f.stdout.pipe(s);
  f.on('exit',()=>s.end());
  s.on('close',()=>f.kill('SIGKILL'));
}
function RM1(q,s,[i]){
  const e=R.get(i);
  if(!e||!e.a)return s.writeHead(404).end();
  const m=e.m==='mp4',U=e.ua?['-user_agent',e.ua]:[],Z=SK(SS(q));
  s.writeHead(200,{...HD,'contentFeatures.dlna.org':DF('00'),'Content-Type':m?'video/mp4':'video/mp2t'});
  if(q.method==='HEAD')return s.end();
  const f=cp.spawn(B+'/ffmpeg',['-hide_banner','-loglevel','error',...U,...Z,'-i',e.v,...U,...Z,'-i',e.a,'-map','0:v:0','-map','1:a:0','-c','copy',...(m?['-f','mp4','-movflags','frag_keyframe+empty_moov+default_base_moof']:['-f','mpegts']),'pipe:1'],{stdio:['ignore','pipe','ignore']});
  f.stdout.pipe(s);
  f.on('exit',()=>s.end());
  s.on('close',()=>f.kill('SIGKILL'));
}
async function PX1(q,s,[i]){
  const e=R.get(i),h={};
  if(!e||e.a)return s.writeHead(404).end();
  if(q.headers.range)h.range=q.headers.range;
  if(e.ua)h['user-agent']=e.ua;
  const r=await FT(e.v,{headers:h,method:q.method==='HEAD'?'HEAD':'GET'}),o={...HD,'contentFeatures.dlna.org':DF('01'),'Accept-Ranges':'bytes'};
  for(const k of['content-type','content-length','content-range'])if(r.headers.get(k))o[k]=r.headers.get(k);
  s.writeHead(r.status,o);
  PIPE(r,s);
}
const LU=(l,b)=>Buffer.from(new URL(l.trim(),b).href).toString('base64url');
async function HX1(q,s,[i,z]){
  const e=R.get(i);
  if(!e||!e.h||!z)return s.writeHead(404).end();
  const u=Buffer.from(z,'base64url').toString(),h={...e.h};
  if(q.headers.range)h.range=q.headers.range;
  const r=await FT(u,{headers:h}),t=r.headers.get('content-type')||'',o={...HD};
  if(/mpegurl/i.test(t)||/\.m3u8?$/i.test(new URL(r.U).pathname)){
    const x=(await r.text()).split(/\r?\n/).map(l=>l&&l[0]!=='#'?LU(l,r.U):l.replace(/URI="([^"]+)"/g,(_,v)=>'URI="'+LU(v,r.U)+'"')).join('\n');
    s.writeHead(r.status,{...o,'Content-Type':'application/vnd.apple.mpegurl'});
    return s.end(x);
  }
  for(const k of['content-type','content-length','content-range','accept-ranges'])if(r.headers.get(k))o[k]=r.headers.get(k);
  s.writeHead(r.status,o);
  PIPE(r,s);
}

const MQ=Buffer.concat([Buffer.from([0,0,0,0,0,1,0,0,0,0,0,0]),...['_googlecast','_tcp','local'].map(x=>Buffer.concat([Buffer.from([x.length]),Buffer.from(x)])),Buffer.from([0,0,12,0,1])]);
const AD=(k,o)=>{if(!D.has(k))D.set(k,{i:k,...o});};
async function UP1(l,a){
  const x=await(await fetch(l,{signal:AbortSignal.timeout(3000)})).text(),n=TG(x,'friendlyName')||a;
  if(/google/i.test(TG(x,'manufacturer'))||/chromecast|eureka/i.test(TG(x,'modelName')))return AD('c'+a,{n,t:'c',a,p:8009});
  const v=x.split(/<service>/i).find(s=>/AVTransport/i.test(s));
  if(v)AD('u'+a+TG(v,'controlURL'),{n,t:'u',a,c:new URL(TG(v,'controlURL'),l).href});
}
async function DS1(){
  const s=dgram.createSocket('udp4'),L=new Set(),Q=[];
  s.on('message',(m,r)=>{
    if(r.port===5353){const i=m.indexOf('fn=');return AD('c'+r.address,{n:i>0?m.slice(i+3,i+m[i-1]).toString():'Chromecast',t:'c',a:r.address,p:8009});}
    const l=(/^location:\s*(\S+)/im.exec(m.toString('latin1'))||[])[1];
    if(l&&!L.has(l)){L.add(l);Q.push(UP1(l,r.address).catch(()=>{}));}
  });
  s.on('error',()=>{});
  await new Promise(r=>s.bind(0,r));
  const M=t=>Buffer.from(`M-SEARCH * HTTP/1.1\r\nHOST: 239.255.255.250:1900\r\nMAN: "ssdp:discover"\r\nMX: 2\r\nST: ${t}\r\n\r\n`);
  for(let i=0;i<3;i++){
    for(const t of['urn:schemas-upnp-org:service:AVTransport:1','urn:dial-multiscreen-org:service:dial:1'])s.send(M(t),1900,'239.255.255.250');
    s.send(MQ,5353,'224.0.0.251');
    await W(700);
  }
  await W(1500);
  s.close();
  await Promise.all(Q);
  return{d:[...D.values()].map(({i,n,t})=>({i,n,t}))};
}
const IP1=a=>new Promise(r=>{const s=dgram.createSocket('udp4');s.on('error',()=>{s.close();r('');});s.connect(9,a,()=>{const x=s.address().address;s.close();r(x);});});

async function SO1(d,a,b){
  const r=await fetch(d.c,{method:'POST',signal:AbortSignal.timeout(8000),headers:{'Content-Type':'text/xml; charset="utf-8"',SOAPACTION:'"urn:schemas-upnp-org:service:AVTransport:1#'+a+'"'},body:'<?xml version="1.0" encoding="utf-8"?><s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/" s:encodingStyle="http://schemas.xmlsoap.org/soap/encoding/"><s:Body><u:'+a+' xmlns:u="urn:schemas-upnp-org:service:AVTransport:1"><InstanceID>0</InstanceID>'+(b||'')+'</u:'+a+'></s:Body></s:Envelope>'});
  const t=await r.text();
  if(!r.ok)throw new Error('TV '+r.status);
  return t;
}
const NC='urn:x-cast:com.google.cast.tp.connection',NH='urn:x-cast:com.google.cast.tp.heartbeat',NR='urn:x-cast:com.google.cast.receiver',NM='urn:x-cast:com.google.cast.media';
const VI=n=>{const b=[];while(n>127){b.push(n&127|128);n>>>=7;}b.push(n);return Buffer.from(b);};
const FL=(t,s)=>{const b=Buffer.from(s);return Buffer.concat([Buffer.from([t]),VI(b.length),b]);};
function EN(a,b,n,o){const x=Buffer.concat([Buffer.from([8,0]),FL(18,a),FL(26,b),FL(34,n),Buffer.from([40,0]),FL(50,JSON.stringify(o))]),h=Buffer.alloc(4);h.writeUInt32BE(x.length);return Buffer.concat([h,x]);}
function DE(b){const o={};let i=0;const V=()=>{let r=0,s=0,x;do{x=b[i++];r+=(x&127)*2**s;s+=7;}while(x&128&&i<b.length);return r;};while(i<b.length){const k=V();if((k&7)===0)V();else if((k&7)===2){const n=V();o[k>>3]=b.slice(i,i+n).toString();i+=n;}else break;}return o;}
async function CC1(d){
  const s=tls.connect({host:d.a,port:d.p,rejectUnauthorized:false}),S={s,q:0,id:'sender-'+K.slice(0,8),L:new Map(),m:0};
  let u=Buffer.alloc(0);
  S.tx=(t,n,o)=>s.write(EN(S.id,t,n,o));
  S.rq=(t,n,o)=>new Promise((ok,no)=>{const r=++S.q;S.L.set(r,ok);S.tx(t,n,{...o,requestId:r});setTimeout(()=>{if(S.L.delete(r))no(new Error('Chromecast no responde'));},10000);});
  s.on('data',x=>{
    u=Buffer.concat([u,x]);
    while(u.length>=4&&u.length>=4+u.readUInt32BE(0)){
      const m=DE(u.slice(4,4+u.readUInt32BE(0)));
      u=u.slice(4+u.readUInt32BE(0));
      let j;try{j=JSON.parse(m[6]);}catch(e){continue;}
      if(j.type==='PING')S.tx(m[2],NH,{type:'PONG'});
      if(j.type==='MEDIA_STATUS'&&j.status&&j.status[0])S.m=j.status[0].mediaSessionId;
      const f=S.L.get(j.requestId);
      if(f){S.L.delete(j.requestId);f(j);}
    }
  });
  await new Promise((ok,no)=>{s.once('secureConnect',ok);s.once('error',no);setTimeout(()=>no(new Error('Chromecast no responde')),6000);});
  s.on('error',()=>{});
  s.on('close',()=>clearInterval(S.h));
  S.tx('receiver-0',NC,{type:'CONNECT'});
  S.h=setInterval(()=>S.tx('receiver-0',NH,{type:'PING'}),5000);
  let a=null;
  for(let i=0;i<12&&!a;i++){
    const j=await S.rq('receiver-0',NR,i?{type:'GET_STATUS'}:{type:'LAUNCH',appId:'CC1AD845'});
    a=((j.status||{}).applications||[]).find(x=>x.appId==='CC1AD845'&&x.transportId);
    if(!a)await W(700);
  }
  if(!a)throw new Error('Chromecast no abre el reproductor');
  S.t=a.transportId;
  S.tx(S.t,NC,{type:'CONNECT'});
  return S;
}

async function XC1(){
  const c=C;C=null;
  if(!c)return{};
  try{if(c.d.t==='u')await SO1(c.d,'Stop');else{if(c.s.m)c.s.tx(c.s.t,NM,{type:'STOP',mediaSessionId:c.s.m,requestId:0});await W(200);c.s.s.destroy();}}catch(e){}
  return{};
}
async function PL1(o){
  const d=D.get(o.i);
  if(!d)throw new Error('TV no encontrada');
  await XC1();
  const ip=await IP1(d.a),b='http://'+ip+':'+P+'/',id=cr.randomBytes(6).toString('hex');
  let u=o.u,m='video/mp4',l=false;
  if(o.f){if(!T||!T.f)throw new Error('torrent');u=b+(o.c?'c/'+K:'f/'+K+'/v');m=o.c?'video/mp4':MT(T.f.name);l=!!o.c;}
  else if(o.h){R.set(id,{h:HH(o.h)});u=b+'h/'+K+'/'+id+'/'+Buffer.from(o.u).toString('base64url');m='application/x-mpegURL';l=true;}
  else if(o.a){if(!GV(o.u)||!GV(o.a))throw new Error('url');R.set(id,{v:o.u,a:o.a,ua:o.ua,m:d.t==='c'?'mp4':'ts'});u=b+'r/'+K+'/'+id;m=d.t==='c'?'video/mp4':'video/mp2t';l=true;}
  else if(GV(o.u)){R.set(id,{v:o.u,ua:o.ua});u=b+'p/'+K+'/'+id;}
  else if(/\.m3u8($|\?)/i.test(o.u)){m='application/x-mpegURL';l=true;}
  else if(/\.mpd($|\?)/i.test(o.u))m='application/dash+xml';
  if(l&&(o.a||o.c))u+='?t='+(o.ss||0);
  const c={d,o,L:!!(o.a||o.f&&o.c)};
  if(d.t==='u'){
    const t=X(o.t||'Che Agana'),M=X('<DIDL-Lite xmlns="urn:schemas-upnp-org:metadata-1-0/DIDL-Lite/" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:upnp="urn:schemas-upnp-org:metadata-1-0/upnp/"><item id="0" parentID="-1" restricted="1"><dc:title>'+t+'</dc:title><upnp:class>object.item.videoItem</upnp:class><res protocolInfo="http-get:*:'+m+':'+DF(l?'00':'01')+'">'+X(u)+'</res></item></DIDL-Lite>');
    await SO1(d,'SetAVTransportURI','<CurrentURI>'+X(u)+'</CurrentURI><CurrentURIMetaData>'+M+'</CurrentURIMetaData>');
    await SO1(d,'Play','<Speed>1</Speed>');
  }else{
    c.s=await CC1(d);
    const j=await c.s.rq(c.s.t,NM,{type:'LOAD',autoplay:true,currentTime:0,media:{contentId:u,contentType:m,streamType:l?'LIVE':'BUFFERED',metadata:{metadataType:0,title:o.t||'Che Agana'}}});
    if(j.type!=='MEDIA_STATUS'){c.s.s.destroy();throw new Error('Chromecast no pudo abrir el video');}
  }
  C=c;
  (async()=>{while(C===c){await W(2000);if(C!==c)break;try{O({cs:await ST1(c)});}catch(e){O({cs:{e:1}});}}})();
  return{n:d.n};
}
async function ST1(c){
  let r;
  if(c.d.t==='u'){
    const[a,b]=await Promise.all([SO1(c.d,'GetPositionInfo'),SO1(c.d,'GetTransportInfo')]),s=TG(b,'CurrentTransportState');
    r={p:!/PLAYING|TRANSITIONING/.test(s),ct:TS(TG(a,'RelTime')),d:TS(TG(a,'TrackDuration')),x:/STOPPED|NO_MEDIA/.test(s)?1:0};
  }else{
    const z=((await c.s.rq(c.s.t,NM,{type:'GET_STATUS'})).status||[])[0];
    r=z?{p:!/PLAYING|BUFFERING/.test(z.playerState),ct:z.currentTime||0,d:z.media&&z.media.duration||0,x:z.playerState==='IDLE'?1:0}:{x:1};
  }
  if(c.L){r.ct+=c.o.ss||0;r.d=c.o.dr||0;}
  return r;
}
async function CT1(o){
  const c=C;
  if(!c)throw new Error('Sin TV');
  if(o.a==='stop')return XC1();
  if(o.a==='seek'&&c.L){await PL1({...c.o,ss:Math.max(0,+o.v||0)});return{cs:await ST1(C).catch(()=>({}))};}
  if(c.d.t==='u')await(o.a==='seek'?SO1(c.d,'Seek','<Unit>REL_TIME</Unit><Target>'+HM(o.v)+'</Target>'):SO1(c.d,o.a==='play'?'Play':'Pause',o.a==='play'?'<Speed>1</Speed>':''));
  else await c.s.rq(c.s.t,NM,o.a==='seek'?{type:'SEEK',mediaSessionId:c.s.m,currentTime:o.v}:{type:o.a==='play'?'PLAY':'PAUSE',mediaSessionId:c.s.m});
  return{cs:await ST1(c).catch(()=>({}))};
}

const WH='48ae89a6fbb84010f8f10c73cdd72195902458a25dfafc4c1e20d5dfa7913099';
async function WL(){
  const p=H+'/wtn.js';
  try{if(cr.createHash('sha256').update(fs.readFileSync(p)).digest('hex')===WH)return require(p).default;}catch(e){}
  const b=Buffer.from(await(await fetch('https://cheagana.com/web/js/lib/WTNode/wtn.js',{signal:AbortSignal.timeout(60000)})).arrayBuffer());
  if(cr.createHash('sha256').update(b).digest('hex')!==WH)throw new Error('WebTorrent');
  fs.writeFileSync(p,b);
  return require(p).default;
}
const VX=/\.(mp4|m4v|webm|mkv|mov|avi|ts)$/i,SX=/\.(srt|vtt)$/i,LX=/(^|[.\-_ \[(])(es|spa|esp|spanish|espanol|castellano|latino|lat)([.\-_ \])]|$)/i;
function TX1(){
  const t=T;T=null;
  if(t&&t.c)try{t.c.destroy();}catch(e){}
  if(t)setTimeout(()=>fs.rmSync(t.d,{recursive:true,force:true}),1500);
  return{};
}
function PB1(){
  return new Promise(r=>cp.execFile(B+'/ffmpeg',['-hide_banner','-i','http://127.0.0.1:'+P+'/f/'+K+'/v'],{timeout:90000},(e,o,x)=>{
    const g=q=>(q.exec(x)||[])[1]||'',d=/Duration: (\d+):(\d+):([\d.]+)/.exec(x);
    r({fv:g(/Stream #0:\d+\S*: Video: (\w+)/),fa:g(/Stream #0:\d+\S*: Audio: (\w+)/),ff:g(/Input #0, (\S+), from/),dr:d?d[1]*3600+d[2]*60+ +d[3]:0});
  }));
}
async function TT1(u){
  TX1();
  const t=T={d:process.cwd()+'/t'+Date.now()};
  const WT=await WL();
  let x=u;
  if(!/^magnet:/i.test(u)){const r=await FT(u,{});if(!r.ok)throw new Error('torrent');x=Buffer.from(await r.arrayBuffer());}
  if(T!==t)return;
  const c=t.c=new WT({utp:false,natUpnp:false,natPmp:false,lsd:false});
  c.on('error',e=>{if(T===t)O({tq:{e:String(e.message||e).slice(0,100)}});});
  const o=c.add(x,{path:t.d,deselect:true});
  const iv=setInterval(()=>{if(T!==t)return clearInterval(iv);O({tq:{p:o.progress,v:o.downloadSpeed,c:o.numPeers,m:o.files&&o.files.length?0:1}});},1000);
  await new Promise((ok,no)=>{o.once('ready',ok);o.once('error',no);});
  if(T!==t)return;
  const Z=(a,b)=>b.length-a.length,V=o.files.filter(f=>VX.test(f.name)).sort(Z)[0]||o.files.slice().sort(Z)[0],S=o.files.find(f=>SX.test(f.name)&&LX.test(f.name));
  V.select();
  if(S)S.select(1);
  t.f=V;t.sb=S||null;
  O({tq:{n:V.name,s:V.length,u:'/f/'+K+'/v',...await PB1()}});
  const su=()=>{if(T===t)O({tq:{su:'/f/'+K+'/s'}});};
  if(t.sb)t.sb.done?su():t.sb.once('done',su);
}

let FI=0;
function FIN(){if(FI++)return;Promise.race([XC1(),W(2000)]).finally(()=>{TX1();setTimeout(()=>process.exit(0),600);});}
const OP={d:DS1,p:PL1,c:CT1,x:XC1,tx:TX1,t:o=>{TT1(o.u).catch(e=>O({tq:{e:String(e.message||e).slice(0,100)}}));return{};},h:o=>{const i=cr.randomBytes(6).toString('hex');R.set(i,{h:HH(o.h)});return{u:'/h/'+K+'/'+i+'/'+Buffer.from(o.u).toString('base64url')};}};
SV.listen(0,()=>{
  P=SV.address().port;
  O({pt:P});
  require('readline').createInterface({input:process.stdin}).on('line',async l=>{
    if(l.trim()==='q')return FIN();
    let o;try{o=JSON.parse(l);}catch(e){return;}
    if(!o.k)return;
    try{O({k:o.k,...(await(OP[o.o]||(()=>{throw new Error('op');}))(o)||{})});}
    catch(e){O({k:o.k,e:String(e.message||e).slice(0,120)});}
  }).on('close',FIN);
});
</script>

<div class="contenedor-imagenes-animado" data-title="📺 Lista Canales" data-gallery-key="Television_Online" data-json-path="web/adjuntos/Television_Online/data.json"></div>
