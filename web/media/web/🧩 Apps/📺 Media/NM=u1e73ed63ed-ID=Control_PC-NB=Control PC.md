<link rel="stylesheet" href="web/js/lib/Gestor.css">
<style>
#CP1 .cp-c{margin:0 0 12px;padding:14px;border:1px solid var(--RD_L);border-radius:14px;background:var(--RD_C2)}
#CP1 .cp-c h3,#CP1 .cp-t h3{margin:0 0 8px;font-size:.98rem}
#CP1 .cp-h{margin:6px 0;color:var(--RD_MF);font-size:.8rem;line-height:1.45}
#CP1 .cp-h:empty,#CP1 .GA_ST:empty{display:none}
#cp-qr{text-align:center}
#cp-cd{margin:8px 0 2px;text-align:center;font-size:1.6rem;font-weight:700;letter-spacing:.09em}
.cp-hd{display:flex;flex-wrap:wrap;align-items:center;gap:8px;margin:0 0 6px}
.cp-hd b{flex:1;min-width:0;font-size:1.05rem;overflow-wrap:anywhere}
.cp-hd span{color:var(--RD_MF);font-size:.85rem}
.cp-md{display:grid;gap:10px;grid-template-columns:repeat(auto-fill,minmax(230px,1fr));margin:8px 0 0}
#CP1 .cp-md .cp-c{margin:0}
#CP1 .cp-md .GA_TB{margin:0}
.cp-md .GA_TB button{flex:1 1 auto}
.cp-own{display:block;width:130px;margin:8px 0 0;border-radius:10px;background:#000;transform:scaleX(-1)}
.cp-vl{display:flex;align-items:center;gap:8px;margin:10px 0 0}
.cp-vl input{flex:1;min-width:0}
.cp-vg{display:grid;gap:10px;margin:12px 0 0}
.cp-vw{position:relative;overflow:hidden;border-radius:14px;background:#000;line-height:0}
.cp-vw video{display:block;width:100%;max-height:70vh;object-fit:contain}
.cp-vb{position:absolute;top:8px;right:8px;display:flex;gap:6px;line-height:1.4}
.cp-vb button{min-height:0;padding:4px 10px}
#cp-pv{min-height:120px;outline:1px solid var(--RD_BSB);touch-action:none;user-select:none}
.cp-fs{position:fixed!important;inset:0;z-index:10000;display:flex;flex-direction:column;margin:0!important;border-radius:0!important;background:#000}
.cp-fs video{flex:1;min-height:0;height:100%;max-height:none}
#cp-cv.cp-fs{gap:6px;padding:0 env(safe-area-inset-right) max(6px,env(safe-area-inset-bottom)) env(safe-area-inset-left)}
#cp-cv.cp-fs .cp-vw{flex:1;min-height:0;border-radius:0}
#cp-cv.cp-fs .cp-h{display:none}
#cp-cv.cp-fs .GA_TB{margin:0 6px;line-height:1.4}
#cp-tx{flex:1 1 140px}
.cp-tl{display:grid;gap:10px;grid-template-columns:repeat(auto-fill,minmax(240px,1fr))}
.cp-t{padding:12px;border:1px solid var(--RD_L);border-radius:14px;background:var(--RD_C2)}
.cp-t .GA_TB{margin:8px 0 0}
.cp-sr{display:grid;grid-template-columns:1fr auto;gap:2px 8px;margin:0 0 8px;font-size:.84rem}
.cp-sr span:last-child{color:var(--RD_F2)}
#CP1 .cp-sr .GA_PB{grid-column:1/-1;margin:0}
.cp-k3{display:grid;grid-template-columns:repeat(3,1fr);gap:8px}
.cp-k2{display:grid;grid-template-columns:1fr 1fr;gap:8px}
.cp-big{min-height:72px;font-size:1.6rem}
#CP1 #cp-hr{margin:0;font-size:2.6rem;font-weight:600;line-height:1.1}
#cp-fe{margin:4px 0 0;color:var(--RD_MF)}
.cp-pb{display:flex;justify-content:flex-end;gap:8px;margin:0 0 10px}
.cp-wg{position:fixed;inset:0;z-index:10000;overflow:auto;padding:max(12px,env(safe-area-inset-top)) max(12px,env(safe-area-inset-right)) max(12px,env(safe-area-inset-bottom)) max(12px,env(safe-area-inset-left));background:var(--RD_B,#000)}
.cp-wg .cp-tl{grid-template-columns:repeat(auto-fit,minmax(260px,1fr))}
.cp-wg .cp-t button{min-height:56px}
.cp-lg{display:grid;gap:6px;margin:12px 0}
.cp-li{display:flex;align-items:center;gap:8px;padding:8px 10px;border:1px solid var(--RD_L);border-radius:12px;background:var(--RD_C2);font-size:.85rem}
.cp-li>span{flex:1;min-width:0;overflow-wrap:anywhere;white-space:pre-wrap}
.cp-li small{display:block;color:var(--RD_MF)}
.cp-li :is(button,.RD_B1){min-height:0;padding:4px 10px}
#cp-te{flex:1 1 200px;min-height:44px;resize:vertical}
.cp-fl{max-height:60vh;overflow-y:auto;border:1px solid var(--RD_L);border-radius:14px}
.cp-fr{display:flex;align-items:center;gap:10px;min-height:46px;padding:6px 12px;border-bottom:1px solid var(--RD_L);cursor:pointer}
.cp-fr:last-child{border-bottom:0}
@media(hover:hover){.cp-fr:hover{background:var(--RD_M)}}
.cp-fi{flex:none;width:28px;text-align:center;font-size:1.2rem}
.cp-fn{flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.cp-fm{flex:none;color:var(--RD_MF);font-size:.76rem}
#CP1 .cp-cr{margin:8px 0;color:var(--RD_MF);font-size:.82rem;overflow-wrap:anywhere}
.cp-ck{display:flex;align-items:center;gap:8px;margin:10px 0;color:var(--RD_F2);font-size:.86rem}
.cp-de{display:grid;gap:6px;margin:0 0 8px;padding:10px;border:1px solid var(--RD_L);border-radius:12px;background:var(--RD_C2)}
.cp-de small{color:var(--RD_MF)}
.cp-de small:empty{display:none}
#CP1 .cp-de .GA_TB{margin:0}
#cp-bw p{margin:0 0 -6px;color:var(--RD_F2);font-size:.82rem}
@media(orientation:landscape) and (min-width:1000px){body:has(#CP1) .content{max-width:max(800px,min(1280px,calc(100vw - 48px)))}body:has(#CP1) .markdown-content{max-width:none}}
</style>
<div class="GA1" id="CP1">
<h2 class="NB_TT GA_H">🖥️ Control PC</h2>
<div class="GA_L">
<nav class="GA_NV" id="cp-nv" aria-label="Secciones">
<button type="button" data-v="ini" aria-pressed="true"><b>🏠</b>Inicio</button>
<button type="button" data-v="ctl" aria-pressed="false" disabled hidden><b>🖱️</b>Control</button>
<button type="button" data-v="pan" aria-pressed="false" disabled hidden><b>🎛️</b>Panel</button>
<button type="button" data-v="fil" aria-pressed="false" disabled hidden><b>📁</b>Archivos</button>
<button type="button" data-v="mas" aria-pressed="false"><b>⚙️</b>Mas</button>
</nav>
<div class="GA_M">
<p class="GA_ST" id="cp-msg" role="status"></p>
<div id="cp-bw" hidden><p id="cp-bt"></p><div class="PB1"><i></i></div></div>
<section id="cp-ini">
<div id="cp-off">
<p class="GA_TX">Usa el telefono como parlante de la PC, manda microfono o camara, comparte la pantalla, pasa archivos y maneja la PC desde el telefono: musica, volumen, presentaciones y mouse. Directo entre los dos equipos, sin servidores en el medio.</p>
<div class="cp-c" id="cp-wt" hidden>
<h3 id="cp-wt-t"></h3>
<p class="cp-h">Abre Control PC en ese equipo y se conectan solos</p>
<div class="GA_TB" id="cp-wl"></div>
<button type="button" class="RD_B1" id="cp-ot">➕ Vincular otro equipo</button>
</div>
<div class="cp-c" id="cp-par" hidden>
<h3>Vincular equipos</h3>
<div id="cp-qr"></div>
<div id="cp-cd">...</div>
<p class="cp-h" style="text-align:center">Abre Control PC en el otro equipo y escanea este codigo, o escribe el suyo aca</p>
<div class="GA_TB">
<input id="cp-in" placeholder="Codigo del otro equipo" autocomplete="off">
<button type="button" class="RD_B1" id="cp-go">Unirse</button>
<button type="button" class="RD_B1" id="cp-sc" title="Escanear con la camara">📷</button>
</div>
<div class="GA_TB" id="cp-pl2"></div>
</div>
</div>
<div id="cp-on" hidden>
<div class="cp-hd"><b id="cp-tt"></b><span id="cp-ob"></span><button type="button" class="RD_B1" id="cp-x">🔌 Desconectar</button></div>
<p class="cp-h">Escuchar aqui o Ver aqui trae a este equipo lo del otro. Mandar el mio hace al reves. Tocalo de nuevo para dejar.</p>
<div class="cp-md" id="cp-md">
<div class="cp-c" data-k="sys"><h3>🔊 Audio</h3><div class="GA_TB"><button type="button" class="RD_B1" data-a="sys"></button><button type="button" class="RD_B1" data-m="sys"></button></div><p class="cp-h" data-s="sys"></p>
<div class="cp-vl" id="cp-ar" hidden><span>🔊</span><input type="range" id="cp-vo" min="0" max="1" step="0.05" value="1" aria-label="Volumen"></div>
<button type="button" class="RD_B1" id="cp-pl" hidden>🔊 Tocar para escuchar</button>
</div>
<div class="cp-c" data-k="scr"><h3>🖥️ Pantalla</h3><div class="GA_TB"><button type="button" class="RD_B1" data-a="scr"></button><button type="button" class="RD_B1" data-m="scr"></button></div><p class="cp-h" data-s="scr"></p></div>
<div class="cp-c" data-k="cam"><h3>📷 Camara</h3><div class="GA_TB"><button type="button" class="RD_B1" data-a="cam"></button><button type="button" class="RD_B1" data-m="cam"></button></div><p class="cp-h" data-s="cam"></p><video id="cp-own" class="cp-own" playsinline autoplay muted hidden></video></div>
<div class="cp-c" data-k="mic"><h3>🎤 Microfono</h3><div class="GA_TB"><button type="button" class="RD_B1" data-a="mic"></button><button type="button" class="RD_B1" data-m="mic"></button></div><p class="cp-h" data-s="mic"></p>
<div id="cp-vb" hidden><button type="button" class="RD_B1" id="cp-vb-b">🎙️ Usar como microfono de esta PC</button><p class="cp-h" id="cp-vb-t"></p></div>
</div>
</div>
<div class="cp-vg">
<div class="cp-vw" id="cp-ws" hidden><video id="cp-vsv" playsinline autoplay muted></video><div class="cp-vb"><button type="button" data-f="cp-ws" title="Pantalla completa">⛶</button></div></div>
<div class="cp-vw" id="cp-wc" hidden><video id="cp-vcv" playsinline autoplay muted></video><div class="cp-vb"><button type="button" id="cp-cfb" title="Cambiar camara">🔄</button><button type="button" data-f="cp-wc" title="Pantalla completa">⛶</button></div></div>
</div>
</div>
</section>
<section id="cp-ctl" hidden>
<div id="cp-c0"><p class="GA_TX" id="cp-c0t"></p><button type="button" class="RD_B1" id="cp-ct"></button></div>
<div id="cp-c1" hidden><p class="GA_TX" id="cp-c1t"></p><button type="button" class="RD_B1" id="cp-cx">⏹ Cortar el control</button></div>
<div id="cp-cv" hidden>
<div class="cp-vw" id="cp-pv"><video id="cp-v" playsinline autoplay muted></video></div>
<p class="cp-h" id="cp-ph"></p>
<div class="GA_TB" id="cp-pad">
<input id="cp-tx" placeholder="Escribir en la PC" autocomplete="off" autocapitalize="off" spellcheck="false">
<button type="button" data-k="Enter">⏎</button>
<button type="button" data-k="Backspace">⌫</button>
<button type="button" data-k="Escape">Esc</button>
<button type="button" data-k="Tab">Tab</button>
<button type="button" data-k="MetaLeft">⊞</button>
<button type="button" id="cp-rk">Clic der.</button>
<button type="button" data-f="cp-cv" title="Pantalla completa">⛶</button>
<button type="button" id="cp-ce">⏹ Dejar</button>
</div>
</div>
</section>
<section id="cp-pan" hidden>
<div id="cp-p0"><p class="GA_TX" id="cp-p0t"></p><button type="button" class="RD_B1" id="cp-pq"></button></div>
<div id="cp-pw" hidden>
<div class="cp-pb"><button type="button" class="RD_B1" id="cp-wg">⛶ Modo panel</button><button type="button" class="RD_B1" id="cp-wx" hidden>✕ Salir</button></div>
<div class="cp-tl">
<div class="cp-t"><h3 id="cp-hr"></h3><p id="cp-fe"></p></div>
<div class="cp-t" data-c="st"><h3>📊 Estado</h3><div id="cp-st"></div></div>
<div class="cp-t" data-c="mk vol mic"><h3>🎵 Musica y volumen</h3>
<div class="cp-k3" data-c="mk"><button type="button" data-q="pv">⏮</button><button type="button" data-q="pp">⏯</button><button type="button" data-q="nx">⏭</button></div>
<div class="cp-vl" data-c="vol"><button type="button" id="cp-vm">🔊</button><input type="range" id="cp-vv" min="0" max="100" step="1" aria-label="Volumen de la PC"></div>
<div class="GA_TB" data-c="mic"><button type="button" id="cp-mc">🎙️ Microfono de la PC</button></div>
</div>
<div class="cp-t" data-c="kx"><h3>📽️ Presentacion</h3>
<div class="cp-k2"><button type="button" class="RD_B1 cp-big" data-q="lt">◀</button><button type="button" class="RD_B1 cp-big" data-q="rt">▶</button></div>
<div class="GA_TB"><button type="button" data-q="f5">▶️ Empezar</button><button type="button" data-q="bk">⬛ Negro</button><button type="button" data-q="esc">Salir</button></div>
</div>
<div class="cp-t" data-c="kx lk"><h3>⚡ Atajos</h3><div class="GA_TB"><button type="button" data-q="desk" data-c="kx">🖥️ Escritorio</button><button type="button" data-q="alt" data-c="kx">⇆ Cambiar ventana</button><button type="button" id="cp-lk" data-c="lk">🔒 Bloquear</button></div></div>
<div class="cp-t" data-c="cb ou"><h3>📋 Portapapeles y enlaces</h3>
<div class="GA_TB" data-c="cb"><button type="button" id="cp-cg">📥 Traer de la PC</button><button type="button" id="cp-cs">📤 Mandar el mio</button></div>
<div class="GA_TB"><input id="cp-cbi" placeholder="Texto o enlace" autocomplete="off"><button type="button" id="cp-cbs" data-c="cb">📋 Copiar en la PC</button><button type="button" id="cp-cbo" data-c="ou">🌐 Abrir en la PC</button></div>
<p class="cp-h" id="cp-cbt"></p>
</div>
</div>
</div>
</section>
<section id="cp-fil" hidden>
<h3>Mandar a <span class="cp-pn"></span></h3>
<div class="DZ1" id="cp-dz" tabindex="0" role="button"><b>📁</b>Suelta archivos aca o toca para elegir<small>Tambien con Ctrl+V</small></div>
<div class="GA_TB" style="margin-top:10px"><textarea id="cp-te" rows="2" placeholder="Texto o enlace"></textarea><button type="button" class="RD_B1" id="cp-ts">Enviar</button></div>
<div class="cp-lg" id="cp-lg"></div>
<div id="cp-fx" hidden>
<h3>📂 Archivos de <span class="cp-pn"></span></h3>
<div id="cp-f0"><p class="GA_TX" id="cp-f0t"></p><button type="button" class="RD_B1" id="cp-fq"></button></div>
<div id="cp-f1" hidden>
<div class="GA_TB" id="cp-fr"></div>
<div class="GA_TB"><button type="button" id="cp-fup" title="Subir de carpeta">⬆️</button><span class="cp-cr" id="cp-fc"></span></div>
<div class="cp-fl" id="cp-flst"></div>
<div class="GA_TB" style="margin-top:10px"><button type="button" class="RD_B1" id="cp-fu">📤 Subir aca</button><button type="button" class="RD_B1" id="cp-fh">🔄 Actualizar</button></div>
</div>
</div>
<input type="file" id="cp-fl" multiple hidden><input type="file" id="cp-fl2" multiple hidden>
</section>
<section id="cp-mas" hidden>
<div id="cp-mo" hidden>
<h3 id="cp-moh"></h3>
<p class="GA_TX" id="cp-ob2"></p>
<div class="GA_TB"><button type="button" class="RD_B1" id="cp-rg">🔔 Hacer sonar</button></div>
</div>
<h3>Este equipo</h3>
<div class="GA_TB"><input id="cp-me" maxlength="40" placeholder="Nombre de este equipo" aria-label="Nombre de este equipo"></div>
<label class="cp-ck" id="cp-pml" hidden><input type="checkbox" id="cp-pm"> Silenciar esta PC mientras su audio suena en el otro equipo</label>
<h3>Equipos recordados</h3>
<div id="cp-dl"></div>
<details id="cp-cf">
<summary>Ajustes de audio</summary>
<div class="GA_TB" style="margin-top:8px">
<label>Demora <select id="cp-sd"><option value="0">Minima</option><option value="150">Media</option><option value="400">Alta, sin cortes</option></select></label>
<label>Calidad <select id="cp-sq"><option value="256000">Alta</option><option value="128000">Media</option><option value="48000">Baja, gasta menos</option></select></label>
</div>
</details>
</section>
</div>
</div>
<dialog class="DX1" id="cp-ask"><button type="button" data-x="1">✕</button>
<p id="cp-ask-t"></p>
<p class="cp-h" id="cp-ask-h"></p>
<label class="cp-ck" id="cp-ask-rl"><input type="checkbox" id="cp-ask-r"> Recordar para este equipo</label>
<div class="GA_TB"><button type="button" class="RD_B1" id="cp-ask-y">Permitir</button><button type="button" class="RD_B1" id="cp-ask-n">No</button></div>
</dialog>
<dialog class="DX1" id="cp-ring"><button type="button" data-x="1">✕</button>
<p>🔔 <b id="cp-rgt"></b></p>
<button type="button" class="RD_B1" id="cp-rgx">Lo encontre</button>
</dialog>

<script>
(()=>{
const W=document.getElementById('CP1');
if(!W)return;
const $=i=>document.getElementById(i);
const ID='Control_PC',UA=navigator.userAgent,MOB=/Android|iPhone|iPad/.test(UA);
const PRE=String(window.__AN1||'').trim().toUpperCase();
const CF=Object.assign({d:'0',q:'256000',pm:1},(()=>{try{return JSON.parse(localStorage.CP_A1);}catch(e){return {};}})());
const WK="registerProcessor('pcm',class extends AudioWorkletProcessor{constructor(){super();this.q=[];this.o=0;this.port.onmessage=e=>{this.q.push(e.data);let n=0;for(const b of this.q)n+=b.length;while(this.q.length>1&&n>19200){n-=this.q[0].length;this.q.shift();this.o=0;}};}process(i,o){const L=o[0][0],R=o[0][1]||L;let k=0;while(k<L.length&&this.q.length){const b=this.q[0],m=Math.min(L.length-k,(b.length>>1)-this.o);for(let j=0;j<m;j++){const x=(this.o+j)*2;L[k+j]=b[x]/32768;R[k+j]=b[x+1]/32768;}k+=m;this.o+=m;if(this.o*2>=b.length){this.q.shift();this.o=0;}}return true;}});";
const MK={sys:['🔊 Escuchar aqui','📤 Mandar el mio','Audio'],scr:['🖥️ Ver aqui','📤 Mandar la mia','Pantalla'],cam:['📷 Ver aqui','📤 Mandar la mia','Camara'],mic:['🎤 Escuchar aqui','📤 Mandar el mio','Microfono']};
const AT={sys:['quiere escuchar el audio de este equipo',0,'Despues elegi la pantalla y marca Compartir audio'],scr:['quiere ver la pantalla de este equipo',0,'Despues elegi que pantalla compartir'],cam:['quiere ver la camara de este equipo',0,''],mic:['quiere escuchar el microfono de este equipo',0,''],ar:['quiere ver y pasar archivos de esta PC',1,'Solo tus carpetas personales y otros discos. Nada se borra desde el otro equipo.'],mm:['quiere usar el panel de esta PC: musica, volumen, presentaciones, atajos, bloquear y portapapeles',1,''],ct:['quiere controlar esta PC con mouse y teclado',0,'Despues elegi que pantalla compartir. Vas a ver una barra arriba con el boton Cortar. Las ventanas de administrador necesitan tu permiso aparte.']};
const MO=new Set(['cap','st','k','vs','vm','mic','lk','cg','cs','ou','rt','ls','get']),FSO=new Set(['rt','ls','get']);
const rid=n=>btoa(String.fromCharCode(...crypto.getRandomValues(new Uint8Array(n)))).replace(/[+/=]/g,'');
const MID=localStorage.CP_ID||(localStorage.CP_ID=rid(12));
const z=t=>new Promise(r=>setTimeout(r,t));
const ab64=u=>{let s='';for(let i=0;i<u.length;i+=32768)s+=String.fromCharCode(...u.subarray(i,i+32768));return btoa(s);};
const b64u=s=>{const b=atob(s),u=new Uint8Array(b.length);for(let i=0;i<b.length;i++)u[i]=b.charCodeAt(i);return u;};
const SZ=b=>b<1024?b+' B':b<1048576?(b/1024).toFixed(0)+' KB':b<1073741824?(b/1048576).toFixed(1).replace('.',',')+' MB':(b/1073741824).toFixed(1).replace('.',',')+' GB';
const UP=s=>{const d=s/86400|0,h=s%86400/3600|0,m=s%3600/60|0;return d?d+' d '+h+' h':h?h+' h '+m+' min':m+' min';};
const FI=n=>/\.(jpe?g|png|gif|webp|avif|heic|bmp|svg)$/i.test(n)?'🖼️':/\.(mp4|mkv|avi|mov|webm|wmv)$/i.test(n)?'🎬':/\.(mp3|m4a|ogg|opus|wav|flac|aac)$/i.test(n)?'🎵':/\.(zip|rar|7z|tar|gz|xz)$/i.test(n)?'🗜️':/\.(exe|msi|apk|bat|cmd|ps1|sh)$/i.test(n)?'⚙️':'📄';
const BT=(t,f,c)=>{const b=document.createElement('button');b.type='button';b.textContent=t;b.onclick=f;if(c)b.className=c;return b;};
const LJ=u=>new Promise((ok,no)=>{const s=document.createElement('script');s.src=u;s.onload=ok;s.onerror=no;document.head.appendChild(s);});
let AG={},NA=false,PC=false,PY=false,DM=false,CA={},ME='';
let V=null,CZ=null,dead=false,CN=0,XD=0,PN='',PID='',GP='',RA={},RB=null,RMS='',LS={},SM={},RS={},AE={},SK='',PQ={},PQT={},G={},OK={},CT=0,VK=0;
let FQ=[],FB=0,FR=null,MX=0,MY=0,MF=0,CY=0,GT=0,RG=null,RGS=0,VC='ini',PT=0,PTn=0,PK=0,PCAP=[],SHR=null,VD=0,VT=0,LKT=0,MI=0,BS=null,BI=0,PMO=0,HF=0;
const MW=new Map(),BW=new Map(),FQm=new Map(),LG=[],FL={p:'',u:null,r:null};

function msg(t,e){$('cp-msg').textContent=t?(e?'⚠️ ':'')+t:'';}
function bar(v,t){$('cp-bw').hidden=v==null;if(v==null)return;$('cp-bw').querySelector('i').style.width=Math.min(100,v)+'%';if(t)$('cp-bt').textContent=t;}
function op(o,v){return NA?window.OP1(o,v):Promise.reject(new Error('app'));}
function one(){return V&&V.one();}
const RL=()=>{try{const l=JSON.parse(localStorage.CP_R2);return Array.isArray(l)?l.filter(e=>e&&/^\w{8,40}$/.test(e.s)):[];}catch(e){return [];}};
const RW=l=>{localStorage.CP_R2=JSON.stringify(l);};
const dn=e=>String(e&&e.n||'Equipo').slice(0,40);
const CE=()=>RL().find(x=>x.s===RMS);
function PNm(){const e=CE();return e&&e.c?dn(e):PN||(e?dn(e):'el otro equipo');}
function hasP(k){const e=CE();return !!(e&&e.p&&e.p[k]);}
function setP(k){const l=RL(),e=l.find(x=>x.s===RMS);if(e){e.p=e.p||{};e.p[k]=1;RW(l);devUI();}}
function saveR(){
  if(!RMS||!PID)return;
  const l=RL();let e=l.find(x=>x.id===PID)||l.find(x=>x.s===RMS);
  if(!e){e={p:{}};l.push(e);}
  e.s=RMS;e.id=PID;if(!e.c)e.n=PN;e.t=Date.now();e.p=e.p||{};
  RW(l);devUI();
}

const NV=$('cp-nv');
function go(v){
  const b=NV.querySelector('[data-v="'+v+'"]');
  if(!b||b.disabled)v='ini';
  VC=v;
  for(const x of NV.querySelectorAll('button')){x.setAttribute('aria-pressed',String(x.dataset.v===v));$('cp-'+x.dataset.v).hidden=x.dataset.v!==v;}
  if(v==='pan'&&OK.mm)panOn();else panOff();
  if(v==='fil')fsUI();
}
NV.addEventListener('click',e=>{const b=e.target.closest('button');if(b&&!b.disabled)go(b.dataset.v);});
function navUI(){
  const s={ctl:CN&&(RA.ctl||CT),pan:CN&&RA.py,fil:CN};
  for(const b of NV.querySelectorAll('button'))if(b.dataset.v in s)b.hidden=b.disabled=!s[b.dataset.v];
  if(VC in s&&!s[VC])go('ini');
}
function hdUI(){
  const n=PNm();
  $('cp-tt').textContent='Conectado con '+n;
  W.querySelectorAll('.cp-pn').forEach(e=>e.textContent=n);
  const b=RB?(RB.c?'🔌 ':'🔋 ')+RB.l+'%':'';
  $('cp-moh').textContent=(RA.scr?'🖥️ ':'📱 ')+n;
  $('cp-ob').textContent=b;$('cp-ob2').textContent=b?'Bateria '+b:'';
  $('cp-rg').textContent=RGS?'🔕 Dejar de sonar':'🔔 Hacer sonar';$('cp-rg').classList.toggle('act',!!RGS);
}
function onUI(){
  $('cp-off').hidden=true;$('cp-on').hidden=false;$('cp-mo').hidden=false;
  hdUI();navUI();mdUI();ctUI();panUI();fsUI();devUI();
}
function offUI(){
  $('cp-on').hidden=true;$('cp-off').hidden=false;$('cp-mo').hidden=true;
  navUI();ctUI();devUI();
}
function wtUI(e,c){
  $('cp-par').hidden=true;$('cp-wt').hidden=false;
  $('cp-wt-t').textContent='Esperando a '+(c?RL().map(dn).join(', '):dn(e));
  wtList();
}
function parUI(){$('cp-wt').hidden=true;$('cp-par').hidden=false;wtList();}
function wtList(){
  const l=RL().sort((a,b)=>b.t-a.t),w=$('cp-wl'),p=$('cp-pl2');
  w.replaceChildren();p.replaceChildren();
  for(const d of l){
    if(!CY&&d.s!==RMS)w.append(BT('Conectar con '+dn(d),()=>conn(d),'RD_B1'));
    p.append(BT('Conectar con '+dn(d),()=>conn(d),'RD_B1'));
  }
}
function devUI(){
  const l=RL().sort((a,b)=>b.t-a.t),dl=$('cp-dl');
  dl.replaceChildren();
  if(!l.length){const p=document.createElement('p');p.className='cp-h';p.textContent='Todavia ninguno. Se recuerdan solos al vincular.';dl.append(p);}
  for(const e of l){
    const r=document.createElement('div');r.className='cp-de';
    const n=document.createElement('input');n.value=dn(e);n.maxLength=40;n.setAttribute('aria-label','Nombre del equipo');
    n.onchange=()=>{const L=RL(),x=L.find(y=>y.s===e.s);if(x){x.n=n.value.trim().slice(0,40)||x.n;x.c=1;RW(L);}if(CN)hdUI();wtList();};
    const cur=CN&&e.s===RMS,pk=Object.keys(e.p||{}).filter(k=>e.p[k]);
    const s=document.createElement('small');s.textContent=[cur?'Conectado':'',pk.length?'Puede usar sin preguntar: '+pk.map(k=>k==='ar'?'archivos':'panel').join(', '):''].filter(Boolean).join(' · ');
    const b=document.createElement('div');b.className='GA_TB';
    if(!cur)b.append(BT('Conectar',()=>conn(e)));
    if(pk.length)b.append(BT('Quitar permisos',()=>{const L=RL(),x=L.find(y=>y.s===e.s);if(x){x.p={};RW(L);}if(cur)G={};devUI();}));
    b.append(BT('Olvidar',()=>{RW(RL().filter(y=>y.s!==e.s));devUI();if(!CN&&RMS===e.s)home();}));
    r.append(n,s,b);dl.append(r);
  }
  wtList();
}

function rcvK(k){return Object.keys(SM).some(i=>kd(i)===k&&SM[i].getTracks().some(t=>t.readyState==='live'));}
function kd(i){return RS[i]||(SM[i]&&SM[i].getVideoTracks().length?'scr':'sys');}
function mdUI(){
  for(const k in MK){
    const a=W.querySelector('[data-a="'+k+'"]'),m=W.querySelector('[data-m="'+k+'"]'),r=rcvK(k);
    a.hidden=!RA[k];m.hidden=!CA[k];
    a.textContent=r?'⏹ Dejar':PQ[k]?'⏳ Esperando...':MK[k][0];a.classList.toggle('act',r);
    m.textContent=LS[k]?'⏹ Dejar de mandar':MK[k][1];m.classList.toggle('act',!!LS[k]);
    W.querySelector('[data-s="'+k+'"]').textContent=LS[k]?'Llega a '+PNm():r?'Llega desde '+PNm():'';
    W.querySelector('.cp-c[data-k="'+k+'"]').hidden=!RA[k]&&!CA[k];
  }
  $('cp-ar').hidden=!Object.keys(AE).length;
  $('cp-vb').hidden=!(rcvK('mic')&&!MOB&&'setSinkId' in HTMLMediaElement.prototype);
  const o=$('cp-own');o.hidden=!LS.cam;
  if(LS.cam&&o.srcObject!==LS.cam){o.srcObject=LS.cam;o.play().catch(()=>{});}else if(!LS.cam&&o.srcObject)o.srcObject=null;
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
let FM='user';
function getS(k){
  if(k==='sys')return NA?NA1():WA1();
  if(k==='mic')return navigator.mediaDevices.getUserMedia({audio:{echoCancellation:true,noiseSuppression:true,autoGainControl:true}});
  if(k==='cam')return navigator.mediaDevices.getUserMedia({video:{facingMode:FM,width:{ideal:1280},height:{ideal:720}}});
  return navigator.mediaDevices.getDisplayMedia({video:{frameRate:30},audio:false,selfBrowserSurface:'exclude'});
}
function addL(k,s){
  LS[k]=s;
  const c=one();
  if(c){c.send({t:'tr',i:s.id,k});c.add(s);setTimeout(QB,1500);}
  s.getTracks().forEach(t=>t.addEventListener('ended',()=>{if(LS[k]===s)delL(k);}));
  if(k==='sys'&&PC&&PY&&CF.pm){PMO=1;bq({o:'pm',v:1}).catch(()=>{PMO=0;});}
  mdUI();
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
  if(k==='sys'&&PMO){PMO=0;bq({o:'pm',v:0}).catch(()=>{});}
  if(k==='scr'&&CT)ctEnd('Control terminado: se dejo de compartir la pantalla');
  mdUI();
}
function eMsg(k,e){
  if(k==='sys')return e.message==='sin'?'Marca "Compartir audio del sistema" al elegir la pantalla':NA?'Error Audio '+(e.message||''):'No se pudo compartir el audio';
  return 'Error '+MK[k][2]+' '+(e.name||'');
}
async function tog(k){
  if(LS[k]){delL(k);return;}
  if(!one()){msg('Sin conexion',true);return;}
  if((k==='sys'||k==='scr')&&rcvK(k))V.send({t:'sp',k});
  try{
    const s=await getS(k);
    if(!one()||LS[k]){s.getTracks().forEach(t=>t.stop());if(s.x)s.x();return;}
    addL(k,s);msg('');
  }catch(e){if(e.name!=='NotAllowedError'||k==='sys')msg(eMsg(k,e),true);}
}
async function startK(k){
  try{
    const s=await getS(k);
    if(!one()||LS[k]){s.getTracks().forEach(t=>t.stop());if(s.x)s.x();return;}
    addL(k,s);V.send({t:'ra',k,ok:1});
  }catch(e){V.send({t:'ra',k,ok:0,e:e.name==='NotAllowedError'?'No se compartio':eMsg(k,e)});}
}
function aq(k){
  if(rcvK(k)){V.send({t:'sp',k});return;}
  if(PQ[k])return;
  if((k==='sys'||k==='scr')&&LS[k])delL(k);
  req(k);
}
function req(k){
  if(PQ[k]||!one())return;
  PQ[k]=1;V.send({t:'rq',k});
  clearTimeout(PQT[k]);
  PQT[k]=setTimeout(()=>{if(PQ[k]){delete PQ[k];msg('Sin respuesta de '+PNm(),true);allUI();}},90000);
  allUI();
}
function allUI(){mdUI();ctUI();panUI();fsUI();}
async function camFlip(){
  const s=LS.cam;if(!s)return;
  FM=FM==='user'?'environment':'user';
  try{
    const n=await navigator.mediaDevices.getUserMedia({video:{facingMode:{exact:FM},width:{ideal:1280},height:{ideal:720}}});
    const t=n.getVideoTracks()[0],o=s.getVideoTracks()[0],c=one();
    if(c)for(const x of c.pc.getSenders())if(x.track===o)await x.replaceTrack(t);
    s.removeTrack(o);o.stop();s.addTrack(t);
    t.addEventListener('ended',()=>{if(LS.cam===s)delL('cam');});
    $('cp-own').srcObject=null;mdUI();
  }catch(e){FM=FM==='user'?'environment':'user';msg('Este equipo tiene una sola camara',true);}
}

function att(){
  let vs=null,vc=null;
  for(const i in SM){const s=SM[i];if(!s.getVideoTracks().length)continue;if(kd(i)==='cam')vc=s;else vs=s;}
  for(const[e,s]of [[$('cp-vsv'),vs],[$('cp-v'),vs],[$('cp-vcv'),vc]])if(e.srcObject!==s){e.srcObject=s;if(s)e.play().catch(()=>{});}
  $('cp-ws').hidden=!vs;$('cp-wc').hidden=!vc;
  if(!vs)fsX($('cp-ws'));if(!vc)fsX($('cp-wc'));
  for(const i in SM){
    const s=SM[i];if(s.getVideoTracks().length)continue;
    let a=AE[i];
    if(!a){a=AE[i]=new Audio();a.autoplay=true;a.srcObject=s;a.volume=+$('cp-vo').value;a.play().catch(()=>{$('cp-pl').hidden=false;});JB();}
    if(kd(i)==='mic'&&SK&&a.sk!==SK){a.sk=SK;a.setSinkId(SK).catch(()=>{});}
  }
  mdUI();
}
function onStream(s){
  SM[s.id]=s;
  s.addEventListener('removetrack',()=>{if(!s.getTracks().some(t=>t.readyState==='live'))rmS(s.id);});
  att();
}
function rmS(i){
  const a=AE[i];
  if(a){a.pause();a.srcObject=null;delete AE[i];}
  delete SM[i];delete RS[i];
  att();
}
function rmAll(){for(const i of Object.keys(SM))rmS(i);RS={};$('cp-pl').hidden=true;att();}

function onOpen(){
  clearTimeout(GT);GT=0;clearInterval(CY);CY=0;
  CN=1;XD=0;HF=0;msg('');
  V.send({t:'hi',n:ME,id:MID,a:CA});
  if(V.host){RMS=rid(16);V.send({t:'rm',s:RMS});}
  if(NA)op('o','1').catch(()=>{});
  const c=one();
  for(const k of Object.keys(LS)){const s=LS[k];if(c){c.send({t:'tr',i:s.id,k});c.add(s);}}
  if(Object.keys(LS).length)setTimeout(QB,1500);
  btOn();
  onUI();
}
function onData(d){
  const t=d.t;
  if(t==='hi'){
    PN=String(d.n||'').slice(0,40)||'el otro equipo';PID=String(d.id||'').slice(0,40);
    RA=d.a&&typeof d.a==='object'?d.a:{};
    if(GP!==PID){G={};OK={};PCAP=[];FL.p='';FL.r=null;}
    GP=PID;
    saveR();onUI();
    if(!HF){HF=1;if(PC&&!RA.ctl&&!LS.sys&&!rcvK('sys'))tog('sys');shrGo();}
  }
  else if(t==='rm'&&typeof d.s==='string'&&/^\w{8,40}$/.test(d.s)){RMS=d.s;saveR();}
  else if(t==='tr'){RS[d.i]=MK[d.k]?d.k:'sys';att();}
  else if(t==='tx')rmS(d.i);
  else if(t==='rq')onRq(String(d.k));
  else if(t==='ra')onRa(d);
  else if(t==='sp'){if(LS[d.k])delL(d.k);}
  else if(t==='ce'){
    if(CT){CT=0;op('u','0').catch(()=>{});msg(PNm()+' dejo de controlar');}
    if(VK){VK=0;msg('Control terminado');}
    ctUI();
  }
  else if(t==='in'&&CT&&PC&&window.__CS)window.__CS.postMessage('I:'+JSON.stringify(d));
  else if(t==='mq')onMq(d);
  else if(t==='mr'){
    const w=MW.get(d.i);if(!w)return;MW.delete(d.i);
    if(d.e==null){w[0](d.r);return;}
    if(d.e==='Sin permiso'){OK[FSO.has(w[2])?'ar':'mm']=0;allUI();}
    w[1](new Error(String(d.e).slice(0,100)));
  }
  else if(t==='fw'){if(d.ok){msg('Subido '+String(d.n||''));if(FL.p)fsLs(FL.p);}else msg('No se pudo subir '+String(d.n||'')+': '+String(d.e||''),true);}
  else if(t==='tt'&&typeof d.s==='string')log(0,'t',d.s.slice(0,20000));
  else if(t==='rg'){if(d.v)ringOn();else{ringOff(0);RGS=0;hdUI();}}
  else if(t==='bt'){RB={l:Math.round(+d.l||0),c:d.c?1:0};hdUI();}
  else if(t==='cf')camFlip();
  else if(t==='by'){for(const k of Object.keys(LS))delL(k);G={};OK={};PCAP=[];}
}
function onRq(k){
  if(k==='ar'||k==='mm'){
    if(!PY){V.send({t:'ra',k,ok:0,e:'Este equipo no tiene la app'});return;}
    if(G[k]||hasP(k)){G[k]=1;V.send({t:'ra',k,ok:1});return;}
    ask(k);return;
  }
  if(k==='ct'){
    if(!PC){V.send({t:'ra',k,ok:0,e:'Solo se puede controlar una PC con la app de Windows'});return;}
    if(CT){V.send({t:'ra',k,ok:1});return;}
    ask(k);return;
  }
  if(!MK[k]||!CA[k]){V.send({t:'ra',k,ok:0,e:'Este equipo no puede'});return;}
  if(LS[k]){V.send({t:'ra',k,ok:1});return;}
  if(k==='sys'&&NA){startK(k);return;}
  ask(k);
}
function onRa(d){
  const k=String(d.k);
  delete PQ[k];clearTimeout(PQT[k]);
  if(!d.ok)msg(String(d.e||'No se pudo').slice(0,90),true);
  else if(k==='ar'||k==='mm'){OK[k]=1;capGet();if(k==='mm'&&VC==='pan')panOn();}
  else if(k==='ct'){VK=1;go('ctl');msg(PNm()+' te dejo controlar');}
  allUI();
}

const AQ=[],AD=$('cp-ask');
let AK=null,AQq=null;
function ask(k){
  if(AK===k||AQ.includes(k))return;
  AQ.push(k);nextAsk();
}
function nextAsk(){
  if(AK||!AQ.length||dead)return;
  AK=AQ.shift();
  if(PC)op('u','v').catch(()=>{});
  else if(document.hidden&&navigator.vibrate)navigator.vibrate([300,150,300]);
  $('cp-ask-t').textContent=PNm()+' '+AT[AK][0];
  $('cp-ask-h').textContent=AK==='sys'&&NA?'':AT[AK][2];
  $('cp-ask-rl').hidden=!AT[AK][1];$('cp-ask-r').checked=false;
  if(!AD.open)AD.showModal();
  AQq=CZ?CZ(()=>ansAsk(0,1)):null;
}
async function ansAsk(y,b){
  const k=AK;if(!k)return;
  AK=null;
  const q=AQq;AQq=null;if(!b&&q)q();
  const r=$('cp-ask-r').checked;
  if(AD.open)AD.close();
  if(!one()){nextAsk();return;}
  if(!y)V.send({t:'ra',k,ok:0,e:'No lo permitio'});
  else if(k==='ar'||k==='mm'){G[k]=1;if(r)setP(k);V.send({t:'ra',k,ok:1});}
  else if(k==='ct')await ctOn();
  else await startK(k);
  nextAsk();
}
$('cp-ask-y').onclick=()=>ansAsk(1);
$('cp-ask-n').onclick=()=>ansAsk(0);
AD.querySelector('[data-x]').onclick=()=>ansAsk(0);
AD.addEventListener('close',()=>{if(AK)ansAsk(0);});

async function ctOn(){
  if(!LS.scr){
    try{const s=await getS('scr');if(!one()){s.getTracks().forEach(t=>t.stop());return;}addL('scr',s);}
    catch(e){V.send({t:'ra',k:'ct',ok:0,e:'La PC no compartio la pantalla'});return;}
  }
  try{await op('u','1\t'+PNm());}catch(e){V.send({t:'ra',k:'ct',ok:0,e:'Error PC'});return;}
  CT=1;V.send({t:'ra',k:'ct',ok:1});
  msg(PNm()+' controla esta PC');ctUI();navUI();
}
function ctEnd(t){
  if(!CT)return;
  CT=0;op('u','0').catch(()=>{});
  if(one())V.send({t:'ce'});
  msg(t||'Control terminado');ctUI();
}
function ctUI(){
  const c=CN&&RA.ctl;
  $('cp-c0').hidden=!c||VK;
  $('cp-c0t').textContent='Maneja '+PNm()+' con el mouse y el teclado, o con el dedo. La PC tiene que permitirlo cada vez.';
  $('cp-ct').textContent=PQ.ct?'⏳ Esperando permiso...':'🖱️ Pedir el control';
  $('cp-c1').hidden=!CT;$('cp-c1t').textContent=PNm()+' controla esta PC.';
  $('cp-cv').hidden=!VK;
  $('cp-ph').textContent=MOB?'Desliza sobre la imagen para mover, toca para clic, mantene para arrastrar, dos dedos para clic derecho o desplazar':'Clic en la imagen para manejar con tu mouse y teclado, Esc para soltar';
  if(!VK){fsX($('cp-cv'));if(document.pointerLockElement)document.exitPointerLock();}
  navUI();
}
$('cp-ct').onclick=()=>req('ct');
$('cp-ce').onclick=()=>{if(VK){VK=0;V.send({t:'ce'});ctUI();}};
$('cp-cx').onclick=()=>ctEnd('Cortaste el control');

function IN(o){V.send(Object.assign({t:'in'},o));}
function mv(x,y){
  MX+=x;MY+=y;
  if(MF)return;
  MF=requestAnimationFrame(()=>{MF=0;const a=Math.trunc(MX),b=Math.trunc(MY);MX-=a;MY-=b;if(a||b)IN({k:'m',x:a,y:b});});
}
const TP=new Map(),PV=$('cp-pv');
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
W.querySelectorAll('#cp-pad [data-k]').forEach(b=>b.onclick=()=>IN({k:'p',c:b.dataset.k}));
$('cp-rk').onclick=()=>IN({k:'c',b:2});
const TX=$('cp-tx');
TX.addEventListener('input',e=>{
  if(e.isComposing)return;
  if(TX.value){IN({k:'t',s:TX.value});TX.value='';}
  else if(e.inputType==='deleteContentBackward')IN({k:'p',c:'Backspace'});
});
TX.addEventListener('compositionend',()=>{if(TX.value){IN({k:'t',s:TX.value});TX.value='';}});
TX.addEventListener('keydown',e=>{if(e.key==='Enter'){e.preventDefault();IN({k:'p',c:'Enter'});}else if(e.key==='Backspace'&&!TX.value)IN({k:'p',c:'Backspace'});});

function fsT(el,c){
  c=c||'cp-fs';
  if(el.classList.contains(c)){fsX(el);return;}
  el.classList.add(c);
  FQm.set(el,[c,CZ?CZ(()=>fsX(el,1)):null]);
  if(el.requestFullscreen)el.requestFullscreen().catch(()=>{});
  if(el.id==='cp-pw'){$('cp-wx').hidden=false;$('cp-wg').hidden=true;}
}
function fsX(el,b){
  const m=FQm.get(el);if(!m)return;
  FQm.delete(el);el.classList.remove(m[0]);
  if(document.fullscreenElement===el)document.exitFullscreen().catch(()=>{});
  if(!b&&m[1])m[1]();
  if(el.id==='cp-pw'){$('cp-wx').hidden=true;$('cp-wg').hidden=false;}
}
const FSC=()=>{if(!document.fullscreenElement)for(const el of [...FQm.keys()])fsX(el);};
document.addEventListener('fullscreenchange',FSC);
W.addEventListener('click',e=>{const b=e.target.closest('[data-f]');if(b)fsT($(b.dataset.f));});
$('cp-cfb').onclick=()=>V&&V.send({t:'cf'});

function bk(){
  if(BS)return BS;
  const p=(async()=>{
    await window.__AP1;
    let k;const rd=new Promise(r=>k=r);
    const t=window.CA1(ID,'cp',{},o=>{if(o&&o.rd){k();return;}const w=o&&BW.get(o.i);if(!w)return;BW.delete(o.i);if('e' in o)w[1](new Error(String(o.e)));else w[0](o.r);});
    const F=()=>{if(BS===p)BS=null;BW.forEach(w=>w[1](new Error('Error Motor')));BW.clear();};
    t.fin.then(F,F);
    await Promise.race([rd,t.fin.then(()=>{throw new Error('Error Motor');},()=>{throw new Error('Error Motor');})]);
    return t;
  })();
  BS=p;return p;
}
async function bq(o){const t=await bk();const i=++BI;return new Promise((ok,no)=>{BW.set(i,[ok,no]);t.parar(Object.assign({i},o));});}
function bkX(){const p=BS;BS=null;PMO=0;if(p)p.then(t=>t.parar()).catch(()=>{});}
function mq(o,t){
  return new Promise((ok,no)=>{
    if(!one())return no(new Error('Sin conexion'));
    const i=++MI;MW.set(i,[ok,no,o.o]);V.send(Object.assign({t:'mq',i},o));
    setTimeout(()=>{if(MW.has(i)){MW.delete(i);no(new Error('Sin respuesta'));}},t||20000);
  });
}
function mwX(){MW.forEach(w=>w[1](new Error('Sin conexion')));MW.clear();}
async function onMq(d){
  const o=String(d.o||''),i=d.i;
  if(!MO.has(o)){V.send({t:'mr',i,e:'No'});return;}
  const nd=FSO.has(o)?['ar']:o==='cap'?['ar','mm']:['mm'];
  for(const k of nd)if(!G[k]&&hasP(k))G[k]=1;
  if(!PY||!nd.some(k=>G[k])){V.send({t:'mr',i,e:'Sin permiso'});return;}
  if(o==='get'){fget(i,d.p,d.c);return;}
  const q={o};
  for(const k of ['p','c','k','v','s'])if(d[k]!=null)q[k]=d[k];
  try{V.send({t:'mr',i,r:await bq(q)});}catch(e){V.send({t:'mr',i,e:e.message});}
}
async function fget(i,p,c){
  try{
    const r=await bq({o:'sz',p,c});
    V.send({t:'mr',i,r:1});
    FQ.push({n:r.n,s:r.s,m:'',rd:(o,n)=>bq({o:'rd',p:r.p,of:o,n}).then(b=>b64u(b).buffer)});
    fsend();
  }catch(e){V.send({t:'mr',i,e:e.message});}
}

async function capGet(){
  if(PCAP.length)return;
  try{PCAP=await mq({o:'cap'})||[];}catch(e){return;}
  panUI();
}
function panUI(){
  $('cp-p0').hidden=!!OK.mm;$('cp-pw').hidden=!OK.mm;
  $('cp-p0t').textContent='Musica, volumen, presentaciones, atajos, portapapeles y estado de '+PNm()+'. La PC tiene que permitirlo una vez.';
  $('cp-pq').textContent=PQ.mm?'⏳ Esperando permiso...':'🎛️ Pedir acceso al panel';
  W.querySelectorAll('#cp-pw [data-c]').forEach(e=>{e.hidden=!e.dataset.c.split(' ').some(c=>PCAP.includes(c));});
  if(!OK.mm)fsX($('cp-pw'));
}
function ckUI(){
  const d=new Date();
  $('cp-hr').textContent=d.toLocaleTimeString('es',{hour:'2-digit',minute:'2-digit'});
  const f=d.toLocaleDateString('es',{weekday:'long',day:'numeric',month:'long'});
  $('cp-fe').textContent=f.charAt(0).toUpperCase()+f.slice(1);
}
function panOn(){if(!PT){PTn=0;PT=setInterval(()=>{ckUI();if(++PTn%2===0)tick();},1000);}ckUI();tick();}
function panOff(){clearInterval(PT);PT=0;}
async function tick(){
  if(PK||VC!=='pan'||!OK.mm||!PCAP.includes('st'))return;
  PK=1;
  try{stUI(await mq({o:'st'}));}catch(e){}
  PK=0;
}
function stUI(r){
  const e=$('cp-st');e.replaceChildren();
  const row=(t,v,p)=>{
    const d=document.createElement('div');d.className='cp-sr';
    const a=document.createElement('span');a.textContent=t;
    const b=document.createElement('span');b.textContent=v;
    d.append(a,b);
    if(p!=null){const g=document.createElement('div');g.className='GA_PB';const i=document.createElement('i');i.style.width=Math.max(0,Math.min(100,p))+'%';g.append(i);d.append(g);}
    e.append(d);
  };
  row('Procesador',r.cpu+'%',r.cpu);
  if(r.ram&&r.ram[1])row('Memoria',SZ(r.ram[0])+' de '+SZ(r.ram[1]),r.ram[0]/r.ram[1]*100);
  for(const k of r.dk||[])if(k[2])row('Disco '+k[0],SZ(k[2]-k[1])+' libres',k[1]/k[2]*100);
  if(r.bt)row('Bateria',(r.bt[1]?'🔌 ':'🔋 ')+r.bt[0]+'%',r.bt[0]);
  if(r.up!=null)row('Encendida hace',UP(r.up));
  if(r.vol&&!VD){$('cp-vv').value=r.vol[0];$('cp-vm').textContent=r.vol[1]?'🔇':'🔊';$('cp-vm').classList.toggle('act',!!r.vol[1]);}
  if(r.mic){$('cp-mc').textContent=r.mic[1]?'🎙️ Microfono de la PC apagado':'🎙️ Microfono de la PC prendido';$('cp-mc').classList.toggle('act',!!r.mic[1]);}
}
const pe=e=>msg(e.message,true);
W.querySelectorAll('#cp-pw [data-q]').forEach(b=>b.onclick=()=>mq({o:'k',k:b.dataset.q}).catch(pe));
$('cp-vv').addEventListener('input',()=>{VD=1;clearTimeout(VT);VT=setTimeout(()=>mq({o:'vs',v:+$('cp-vv').value}).catch(pe).finally(()=>{VD=0;}),120);});
$('cp-vm').onclick=()=>{const m=$('cp-vm').classList.contains('act');mq({o:'vm',v:m?0:1}).then(tick,pe);$('cp-vm').classList.toggle('act',!m);$('cp-vm').textContent=m?'🔊':'🔇';};
$('cp-mc').onclick=()=>mq({o:'mic',v:$('cp-mc').classList.contains('act')?0:1}).then(tick,pe);
$('cp-lk').onclick=()=>{
  if(!LKT){LKT=setTimeout(()=>{LKT=0;$('cp-lk').textContent='🔒 Bloquear';},3000);$('cp-lk').textContent='🔒 Toca de nuevo';return;}
  clearTimeout(LKT);LKT=0;$('cp-lk').textContent='🔒 Bloquear';
  mq({o:'lk'}).then(()=>msg('PC bloqueada'),pe);
};
$('cp-cg').onclick=async()=>{
  try{const s=await mq({o:'cg'});$('cp-cbt').textContent=s?s.slice(0,300):'El portapapeles de la PC esta vacio';if(s){$('cp-cbi').value=s.slice(0,5000);navigator.clipboard?.writeText(s).then(()=>msg('Copiado en este equipo'),()=>{});}}catch(e){pe(e);}
};
$('cp-cs').onclick=async()=>{
  let s='';
  try{s=await navigator.clipboard.readText();}catch(e){msg('Pega el texto en la caja y toca Copiar en la PC',true);return;}
  if(!s){msg('Tu portapapeles esta vacio',true);return;}
  mq({o:'cs',s:s.slice(0,100000)}).then(()=>msg('Copiado en la PC'),pe);
};
$('cp-cbs').onclick=()=>{const s=$('cp-cbi').value;if(s)mq({o:'cs',s}).then(()=>msg('Copiado en la PC'),pe);};
$('cp-cbo').onclick=()=>{
  let s=$('cp-cbi').value.trim();
  if(s&&!/^https?:\/\//i.test(s)&&/^[\w-]+(\.[\w-]+)+(\/\S*)?$/.test(s))s='https://'+s;
  if(!/^https?:\/\/\S+$/i.test(s)){msg('Escribe un enlace que empiece con https://',true);return;}
  mq({o:'ou',s}).then(()=>msg('Abierto en la PC'),pe);
};
$('cp-pq').onclick=()=>req('mm');
$('cp-wg').onclick=()=>fsT($('cp-pw'),'cp-wg');
$('cp-wx').onclick=()=>fsX($('cp-pw'));

function fsUI(){
  $('cp-fx').hidden=!(CN&&RA.py);
  $('cp-f0').hidden=!!OK.ar;$('cp-f1').hidden=!OK.ar;
  $('cp-f0t').textContent='Mira las carpetas de '+PNm()+', baja lo que quieras o sube archivos a una carpeta. La PC tiene que permitirlo una vez.';
  $('cp-fq').textContent=PQ.ar?'⏳ Esperando permiso...':'📂 Pedir acceso';
  if(OK.ar&&VC==='fil'&&!FL.r)fsRoots();
}
async function fsRoots(){
  FL.r=[];
  try{FL.r=await mq({o:'rt'});}catch(e){FL.r=null;pe(e);return;}
  const b=$('cp-fr');b.replaceChildren();
  for(const[l,p]of FL.r)b.append(BT(l,()=>fsLs(p)));
  if(!FL.p&&FL.r[0])fsLs(FL.r[0][1]);
}
async function fsLs(p,c){
  const L=$('cp-flst');
  let r;
  try{r=await mq(c!=null?{o:'ls',p,c}:{o:'ls',p});}catch(e){pe(e);return;}
  FL.p=r.p;FL.u=r.u;$('cp-fc').textContent=r.p;$('cp-fup').disabled=!r.u;
  L.replaceChildren();
  if(!r.e.length){const x=document.createElement('p');x.className='cp-h';x.style.padding='14px';x.textContent='Carpeta vacia';L.append(x);}
  for(const[n,d,s]of r.e){
    const w=document.createElement('div');w.className='cp-fr';w.tabIndex=0;w.setAttribute('role','button');
    const i=document.createElement('span');i.className='cp-fi';i.textContent=d?'📁':FI(n);
    const a=document.createElement('span');a.className='cp-fn';a.textContent=n;
    const m=document.createElement('span');m.className='cp-fm';m.textContent=d?'':SZ(s);
    w.append(i,a,m);
    const f=()=>d?fsLs(r.p,n):mq({o:'get',p:r.p,c:n}).then(()=>msg('Bajando '+n),pe);
    w.onclick=f;w.onkeydown=e=>{if(e.key==='Enter')f();};
    L.append(w);
  }
  if(r.m){const x=document.createElement('p');x.className='cp-h';x.style.padding='8px 14px';x.textContent='Hay mas archivos de los que se muestran';L.append(x);}
}
$('cp-fq').onclick=()=>req('ar');
$('cp-fup').onclick=()=>{if(FL.u)fsLs(FL.u);};
$('cp-fh').onclick=()=>{if(FL.p)fsLs(FL.p);};
$('cp-fu').onclick=()=>$('cp-fl2').click();
$('cp-fl2').onchange=e=>{const d=FL.p;for(const f of e.target.files){f.cpD=d;FQ.push(f);}e.target.value='';fsend();};

function log(o,ty,s,z2,b){
  LG.unshift({o,ty,s,z:z2,b});
  if(LG.length>40)LG.pop();
  let n=0;for(const x of LG)if(x.b&&++n>8)x.b=null;
  const e=$('cp-lg');e.replaceChildren();
  for(const x of LG){
    const r=document.createElement('div');r.className='cp-li';
    const i=document.createElement('b');i.textContent=(x.o?'↗ ':'↙ ')+(x.ty==='f'?'📄':'💬');
    const s=document.createElement('span');s.textContent=x.s;
    if(x.ty==='f'){const m=document.createElement('small');m.textContent=SZ(x.z)+(x.o?' enviado':' recibido');s.append(m);}
    r.append(i,s);
    if(!x.o&&x.ty==='t'){
      r.append(BT('Copiar',()=>navigator.clipboard.writeText(x.s).then(()=>msg('Copiado'),()=>msg('No se pudo copiar',true))));
      const u=(x.s.match(/https?:\/\/[^\s<>"']+/i)||[])[0];
      if(u){const a=document.createElement('a');a.className='RD_B1';a.href=u;a.target='_blank';a.rel='noopener noreferrer';a.textContent='Abrir';r.append(a);}
    }
    if(!x.o&&x.ty==='f'&&x.b&&window.AA2)r.append(BT('Abrir',()=>window.AA1(x.b,x.s).catch(()=>msg('No se pudo abrir',true))));
    e.append(r);
  }
}
async function fsend(){
  if(FB)return;
  FB=1;
  while(FQ.length){
    const f=FQ.shift(),c=one();
    if(!c||!c.db||c.db.readyState!=='open'){msg('Sin conexion',true);FQ=[];break;}
    const x=f instanceof Blob?{n:f.name||'archivo',s:f.size,m:f.type,d:f.cpD,rd:(o,n)=>f.slice(o,o+n).arrayBuffer()}:f;
    c.db.bufferedAmountLowThreshold=1<<20;
    const h={n:x.n,s:x.s,m:x.m};if(x.d)h.d=x.d;
    c.db.send(JSON.stringify(h));
    bar(0,'Enviando '+x.n);
    let ok=1;
    try{
      for(let o=0;o<x.s;){
        const b=new Uint8Array(await x.rd(o,262144));
        if(!b.length)throw 0;
        for(let j=0;j<b.length;j+=65536){
          if(c.db.readyState!=='open')throw 0;
          while(c.db.bufferedAmount>8<<20)await new Promise(r=>{c.db.onbufferedamountlow=r;setTimeout(r,250);});
          c.db.send(b.subarray(j,j+65536));
        }
        o+=b.length;bar(o/x.s*100,'Enviando '+x.n);
      }
    }catch(e){ok=0;}
    if(!ok){msg('No se pudo enviar '+x.n,true);FQ=[];break;}
    log(1,'f',x.n,x.s);msg('Enviado '+x.n);
  }
  bar(null);FB=0;
}
function fq2(f){FR.q=FR.q.then(f);FR.q.catch(()=>{});}
function frecv(x){
  if(typeof x==='string'){
    let h;try{h=JSON.parse(x);}catch(e){return;}
    if(FR&&FR.w)fq2(k=>bq({o:'wx',h:k}));
    FR={n:String(h.n||'archivo').slice(0,120),s:Math.max(0,+h.s||0),m:String(h.m||''),p:[],k:[],r:0};
    if(h.d!=null){
      if(PY&&G.ar){FR.w=1;FR.q=bq({o:'wo',d:String(h.d),n:FR.n}).then(r=>r.h);FR.q.catch(()=>{});}
      else{FR.x=1;V.send({t:'fw',n:FR.n,e:'Sin permiso'});}
    }
    bar(0,'Recibiendo '+FR.n);
    if(!FR.s)fend();
    return;
  }
  if(!FR)return;
  FR.r+=x.byteLength;
  if(FR.w){const b=ab64(new Uint8Array(x));fq2(k=>bq({o:'wc',h:k,b}).then(()=>k));}
  else if(!FR.x){FR.p.push(x);if(FR.p.length>=256){FR.k.push(new Blob(FR.p));FR.p=[];}}
  bar(FR.r/FR.s*100,'Recibiendo '+FR.n);
  if(FR.r>=FR.s)fend();
}
function fend(){
  const f=FR;FR=null;bar(null);
  if(f.x)return;
  if(f.w){
    f.q.then(k=>bq({o:'we',h:k})).then(n=>{log(0,'f',n||f.n,f.s);msg('Guardado en la PC: '+(n||f.n));V.send({t:'fw',n:f.n,ok:1});},e=>{msg('Error Archivo '+e.message,true);V.send({t:'fw',n:f.n,e:e.message});});
    return;
  }
  const b=new Blob([...f.k,...f.p],{type:f.m}),u=URL.createObjectURL(b),a=document.createElement('a');
  a.href=u;a.download=f.n;a.click();
  setTimeout(()=>URL.revokeObjectURL(u),60000);
  log(0,'f',f.n,f.s,b);msg('Recibido '+f.n);
}
const DZ=$('cp-dz');
DZ.onclick=()=>$('cp-fl').click();
DZ.onkeydown=e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();$('cp-fl').click();}};
DZ.addEventListener('dragover',e=>{e.preventDefault();DZ.classList.add('on');});
DZ.addEventListener('dragleave',()=>DZ.classList.remove('on'));
DZ.addEventListener('drop',e=>{e.preventDefault();DZ.classList.remove('on');if(CN&&e.dataTransfer.files.length){FQ.push(...e.dataTransfer.files);fsend();}});
$('cp-fl').onchange=e=>{FQ.push(...e.target.files);e.target.value='';fsend();};
const PS=e=>{if(!CN||VC!=='fil')return;const f=[...(e.clipboardData&&e.clipboardData.files||[])];if(!f.length)return;e.preventDefault();FQ.push(...f);fsend();};
document.addEventListener('paste',PS);
function txSend(){const s=$('cp-te').value.trim();if(!s||!CN)return;V.send({t:'tt',s:s.slice(0,20000)});log(1,'t',s.slice(0,20000));$('cp-te').value='';}
$('cp-ts').onclick=txSend;
$('cp-te').addEventListener('keydown',e=>{if(e.key==='Enter'&&!e.shiftKey&&!MOB){e.preventDefault();txSend();}});

async function shr(){
  try{
    const C={cacheName:'share-pending'},r=await caches.match('/__share_data',C);
    if(!r||Date.now()>+r.headers.get('X-Expires'))return;
    const d=await r.json();
    const f=await Promise.all((d.files||[]).map(async b=>new File([await(await caches.match(b.key,C)).blob()],b.name||'archivo',{type:b.type||''})));
    const t=[...new Set([d.text,d.url].map(x=>String(x||'').trim()).filter(Boolean))];
    if(!f.length&&!t.length)return;
    await caches.delete('share-pending');
    SHR={f,t};shrGo();
  }catch(e){}
}
function shrGo(){
  if(!SHR)return;
  if(!CN){msg('Lo compartido se manda al conectar');return;}
  const s=SHR;SHR=null;
  for(const t of s.t){V.send({t:'tt',s:t.slice(0,20000)});log(1,'t',t);}
  if(s.f.length){FQ.push(...s.f);fsend();}
  go('fil');
}

async function btOn(){
  if(!MOB)return;
  try{
    const b=await navigator.getBattery();
    const s=()=>{if(one())V.send({t:'bt',l:Math.round(b.level*100),c:b.charging?1:0});};
    if(!b.cpH){b.cpH=1;b.addEventListener('levelchange',s);b.addEventListener('chargingchange',s);}
    s();
  }catch(e){}
}
function ringOn(){
  if(RG)return;
  let ac=null,iv=0;
  try{
    ac=new AudioContext();
    const o=ac.createOscillator(),g=ac.createGain();
    o.type='square';g.gain.value=.5;o.connect(g).connect(ac.destination);o.start();
    let f=0;iv=setInterval(()=>{o.frequency.value=(f^=1)?1320:880;},250);
    ac.resume().catch(()=>{});
  }catch(e){}
  const vi=setInterval(()=>navigator.vibrate&&navigator.vibrate(400),600);
  RG={ac,iv,vi,to:setTimeout(()=>ringOff(1),60000),q:null};
  $('cp-rgt').textContent=PNm()+' te esta buscando';
  const D=$('cp-ring');if(!D.open)D.showModal();
  RG.q=CZ?CZ(()=>ringOff(1,1)):null;
  if(PC)op('u','v').catch(()=>{});
}
function ringOff(s,b){
  if(!RG)return;
  const r=RG;RG=null;
  clearInterval(r.iv);clearInterval(r.vi);clearTimeout(r.to);
  if(r.ac)r.ac.close().catch(()=>{});
  if(navigator.vibrate)navigator.vibrate(0);
  const D=$('cp-ring');if(D.open)D.close();
  if(!b&&r.q)r.q();
  if(s&&one())V.send({t:'rg',v:0});
}
$('cp-rgx').onclick=()=>ringOff(1);
$('cp-ring').querySelector('[data-x]').onclick=()=>ringOff(1);
$('cp-ring').addEventListener('close',()=>ringOff(1));
$('cp-rg').onclick=()=>{if(!CN)return;RGS=RGS?0:1;V.send({t:'rg',v:RGS});hdUI();};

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
    SK=d.deviceId;att();
    t.textContent='Listo. En Zoom, Discord u otro programa elige '+(/BlackHole/i.test(d.label)?'BlackHole':'CABLE Output')+' como microfono.';
    $('cp-vb-b').classList.add('act');
  }catch(e){t.textContent='Error Microfono '+(e.name||'');}
}

function lost(t){
  if(XD||dead)return;
  CN=0;rmAll();PQ={};mwX();
  if(CT){CT=0;op('u','0').catch(()=>{});}
  VK=0;FR=null;FQ=[];bar(null);ringOff(0);RGS=0;RB=null;
  clearTimeout(GT);
  GT=setTimeout(()=>{GT=0;if(CN)return;for(const k of Object.keys(LS))delL(k);G={};OK={};PCAP=[];bkX();if(NA)op('o','0').catch(()=>{});},30000);
  msg(t,true);offUI();
  const e=CE();
  if(e)wr(e);else pair();
}
function xd(){
  XD=1;CN=0;clearTimeout(GT);GT=0;clearInterval(CY);CY=0;
  for(const k of Object.keys(LS))delL(k);
  rmAll();
  if(CT){CT=0;op('u','0').catch(()=>{});}
  VK=0;PQ={};G={};OK={};PCAP=[];FQ=[];FR=null;RB=null;GP='';FL.p='';FL.r=null;bar(null);mwX();ringOff(0);RGS=0;
  bkX();if(NA)op('o','0').catch(()=>{});
  if(V){const l=Object.values(V.conns);V.send({t:'by'});setTimeout(()=>l.forEach(c=>{try{c.close();}catch(e){}}),300);}
  offUI();
}
function wr(e,nc){
  RMS=e.s;
  V.room('pcm-'+e.s);
  if(!nc)cyc();
  wtUI(e,!!CY);
}
function cyc(){
  clearInterval(CY);CY=0;
  if(!PC||RL().length<2)return;
  let j=0;
  CY=setInterval(()=>{
    if(CN||dead||!V){clearInterval(CY);CY=0;return;}
    const l=RL().sort((a,b)=>b.t-a.t);
    if(l.length<2){clearInterval(CY);CY=0;return;}
    j=(j+1)%l.length;RMS=l[j].s;V.room('pcm-'+l[j].s);
  },15000);
}
function conn(e){
  clearInterval(CY);CY=0;
  if(CN)xd();
  msg('');wr(e,1);
}
function pair(){clearInterval(CY);CY=0;RMS='';parUI();V.reset();}
function home(){
  const l=RL().sort((a,b)=>b.t-a.t);
  if(l.length)wr(l[0]);else pair();
}
async function join(){
  let r=($('cp-in').value||'').trim();
  if(r.includes('#'))r=r.split('#').pop();
  r=r.toUpperCase();
  if(!V.pin(r)){msg('Ese codigo no es de Control PC',true);return;}
  clearInterval(CY);CY=0;RMS='';
  msg('Conectando...');
  const x=await V.join(r);
  if(x!==true&&!dead){msg(x,true);V.reset();}
}
$('cp-go').onclick=join;
$('cp-in').addEventListener('keydown',e=>{if(e.key==='Enter')join();});
$('cp-sc').onclick=()=>V&&V.scan(t=>{$('cp-in').value=t;join();});
$('cp-ot').onclick=pair;
$('cp-x').onclick=()=>{xd();msg('Desconectado');pair();};
W.querySelector('#cp-md').addEventListener('click',e=>{
  const a=e.target.closest('[data-a]'),m=e.target.closest('[data-m]');
  if(a)aq(a.dataset.a);else if(m)tog(m.dataset.m);
});
$('cp-pl').onclick=()=>{$('cp-pl').hidden=true;for(const i in AE)AE[i].play().catch(()=>{});};
$('cp-vo').oninput=e=>{for(const i in AE)AE[i].volume=+e.target.value;};
$('cp-vb-b').onclick=vbOn;
$('cp-me').onchange=()=>{const v=$('cp-me').value.trim().slice(0,40);if(v){ME=v;localStorage.CP_N1=v;}else{localStorage.removeItem('CP_N1');}if(CN)V.send({t:'hi',n:ME,id:MID,a:CA});};
$('cp-pm').checked=!!CF.pm;
const SVF=()=>{localStorage.CP_A1=JSON.stringify(CF);};
$('cp-pm').onchange=()=>{CF.pm=$('cp-pm').checked?1:0;SVF();if(!CF.pm&&PMO){PMO=0;bq({o:'pm',v:0}).catch(()=>{});}else if(CF.pm&&LS.sys&&PC&&PY&&!PMO){PMO=1;bq({o:'pm',v:1}).catch(()=>{PMO=0;});}};
$('cp-sd').value=CF.d;$('cp-sq').value=CF.q;
$('cp-sd').onchange=$('cp-sq').onchange=()=>{CF.d=$('cp-sd').value;CF.q=$('cp-sq').value;SVF();JB();QB();};

const UL=e=>{if(e.data==='U:0'&&CT)ctEnd('Cortaste el control');};
function teardown(){
  if(dead)return;
  dead=true;
  for(const k of Object.keys(LS))delL(k);
  rmAll();
  if(CT)op('u','0').catch(()=>{});
  if(NA)op('o','0').catch(()=>{});
  bkX();ringOff(0);clearInterval(CY);clearTimeout(GT);panOff();
  for(const el of [...FQm.keys()])fsX(el,1);
  if(document.pointerLockElement)document.exitPointerLock();
  for(const k in DL)document.removeEventListener(k,DL[k]);
  document.removeEventListener('paste',PS);
  document.removeEventListener('fullscreenchange',FSC);
  if(window.__CS)window.__CS.removeEventListener('message',UL);
  if(V){V.fin();V=null;}
  window.removeEventListener('beforeunload',teardown);
}
window.addEventListener('beforeunload',teardown);
const cEl=document.getElementById('content');
if(cEl)cEl.addEventListener('contentUnload',teardown,{once:true});

(async()=>{
  if(window.__APP)await window.__AP1;
  if(dead)return;
  AG=(()=>{try{return JSON.parse(window.__APP.cfg());}catch(e){return {};}})();
  NA=!!AG.cp&&!!window.OP1;PC=NA&&!!AG.pc;PY=!!(AG.pc&&AG.rt&&window.CA1);
  DM=!MOB&&!!(navigator.mediaDevices&&navigator.mediaDevices.getDisplayMedia);
  const MV=!!(navigator.mediaDevices&&navigator.mediaDevices.getUserMedia);
  CA={sys:NA||DM?1:0,scr:DM?1:0,cam:MV?1:0,mic:MV?1:0,py:PY?1:0,ctl:PC?1:0};
  ME=localStorage.CP_N1||(PC?'PC Windows':AG.lx?'PC Linux':/Android/.test(UA)?'Android':/iPhone|iPad/.test(UA)?'iPhone':/Mac/.test(UA)?'Mac':/Windows/.test(UA)?'PC Windows':'PC Linux');
  $('cp-me').value=ME;
  if(!localStorage.CP_N1&&navigator.userAgentData&&navigator.userAgentData.getHighEntropyValues)navigator.userAgentData.getHighEntropyValues(['model']).then(h=>{if(h.model&&!localStorage.CP_N1){ME=h.model;$('cp-me').value=ME;}}).catch(()=>{});
  $('cp-pml').hidden=!(PC&&PY);
  if(NA)(async()=>{while(!window.__CS&&!dead)await z(100);if(!dead)window.__CS.addEventListener('message',UL);})();
  if(!window.AA1)LJ('web/js/lib/Abrir.js').catch(()=>{});
  try{
    const[m,a]=await Promise.all([import('/web/js/lib/Vincular.js'),import('/web/js/lib/Atras.js')]);
    if(dead)return;
    CZ=a.CZ1;
    V=m.VN1({px:'pc-',pin:'PC',qr:$('cp-qr'),cd:$('cp-cd'),bc:'RD_B1',po:{a:1,b:1},msg,open:onOpen,data:onData,stream:onStream,bin:frecv,lost});
    await V.init();
  }catch(e){msg('Error Conexion',true);return;}
  if(dead)return;
  devUI();
  shr();
  if(PRE&&V.pin(PRE)){$('cp-in').value=PRE;pair();join();return;}
  home();
})();
})();
</script>

<script type="text/python" id="cp">
import sys,os,json,base64,time,shutil,subprocess,re,tempfile
for s in (sys.stdin,sys.stdout):s.reconfigure(encoding='utf-8')
W=os.name=='nt'
H={}
M=[0]
R0=[]
def O(o):
    sys.stdout.write(json.dumps(o,ensure_ascii=False)+'\n');sys.stdout.flush()
WH=shutil.which
def RN(*a):return subprocess.run(a,capture_output=True,text=True,timeout=5,env=dict(os.environ,LC_ALL='C'))
if W:
    import ctypes as C,winreg,uuid
    K=C.windll.kernel32;U=C.windll.user32;OL=C.windll.ole32
    OL.CoInitialize(None)
    K.GlobalAlloc.restype=C.c_void_p;K.GlobalAlloc.argtypes=[C.c_uint,C.c_size_t]
    K.GlobalLock.restype=C.c_void_p;K.GlobalLock.argtypes=[C.c_void_p]
    K.GlobalUnlock.argtypes=[C.c_void_p]
    K.GetTickCount64.restype=C.c_ulonglong
    U.GetClipboardData.restype=C.c_void_p
    U.SetClipboardData.restype=C.c_void_p;U.SetClipboardData.argtypes=[C.c_uint,C.c_void_p]
    U.OpenClipboard.argtypes=[C.c_void_p]
    class GD(C.Structure):_fields_=[('b',C.c_ubyte*16)]
    def GU(s):
        g=GD();C.memmove(C.byref(g),uuid.UUID(s).bytes_le,16);return g
    CE=GU('BCDE0395-E52F-467C-8E3D-C4579291692E');IE=GU('A95664D2-9614-4F35-A746-DE8DB63617E6');IV=GU('5CDF2C82-841E-4546-9722-0CF74078229A')
    def VT(p,i):return C.cast(p,C.POINTER(C.POINTER(C.c_void_p)))[0][i]
    def VF(p,i,*a):
        r=C.WINFUNCTYPE(C.c_long,C.c_void_p,*[t for t,_ in a])(VT(p,i))(p,*[v for _,v in a])
        if r<0:raise OSError('Audio %x'%(r&0xffffffff))
    def RL(p):C.WINFUNCTYPE(C.c_ulong,C.c_void_p)(VT(p,2))(p)
    def EP(fl):
        e=C.c_void_p();d=C.c_void_p();v=C.c_void_p()
        if OL.CoCreateInstance(C.byref(CE),None,23,C.byref(IE),C.byref(e))<0:raise OSError('Audio')
        try:
            VF(e,4,(C.c_int,fl),(C.c_int,0),(C.c_void_p,C.addressof(d)))
            try:VF(d,3,(C.c_void_p,C.addressof(IV)),(C.c_uint,23),(C.c_void_p,None),(C.c_void_p,C.addressof(v)))
            finally:RL(d)
        finally:RL(e)
        return v
    def VG(fl):
        v=EP(fl);f=C.c_float();m=C.c_int()
        try:
            VF(v,9,(C.c_void_p,C.addressof(f)));VF(v,15,(C.c_void_p,C.addressof(m)))
            return [round(f.value*100),1 if m.value else 0]
        finally:RL(v)
    def VS(fl,lv=None,mu=None):
        v=EP(fl)
        try:
            if lv is not None:VF(v,7,(C.c_float,max(0.0,min(1.0,float(lv)/100))),(C.c_void_p,None))
            if mu is not None:VF(v,14,(C.c_int,1 if mu else 0),(C.c_void_p,None))
        finally:RL(v)
    KY={'pp':[0xB3],'nx':[0xB0],'pv':[0xB1],'lt':[0x25],'rt':[0x27],'f5':[0x74],'esc':[0x1B],'bk':[0x42],'desk':[0x5B,0x44],'alt':[0x12,0x09]}
    EX={0xB0,0xB1,0xB3,0x25,0x27,0x5B}
    def KP(k):
        l=KY.get(k)
        if not l:raise OSError('Tecla')
        for c in l:U.keybd_event(c,0,1 if c in EX else 0,0)
        for c in reversed(l):U.keybd_event(c,0,(1 if c in EX else 0)|2,0)
        return 1
    def OC():
        for _ in range(20):
            if U.OpenClipboard(None):return
            time.sleep(.05)
        raise OSError('Portapapeles ocupado')
    def CG():
        OC()
        try:
            h=U.GetClipboardData(13)
            if not h:return ''
            p=K.GlobalLock(h)
            try:return C.wstring_at(p)[:100000]
            finally:K.GlobalUnlock(h)
        finally:U.CloseClipboard()
    def CS(t):
        b=(t+'\0').encode('utf-16-le')
        h=K.GlobalAlloc(2,len(b));p=K.GlobalLock(h);C.memmove(p,b,len(b));K.GlobalUnlock(h)
        OC()
        try:
            U.EmptyClipboard()
            if not U.SetClipboardData(13,h):raise OSError('Portapapeles')
        finally:U.CloseClipboard()
    class MS(C.Structure):_fields_=[('l',C.c_ulong),('ld',C.c_ulong)]+[(n,C.c_ulonglong) for n in ('tp','ap','tf','af','tv','av','ae')]
    class PS(C.Structure):_fields_=[('ac',C.c_ubyte),('bf',C.c_ubyte),('bp',C.c_ubyte),('ss',C.c_ubyte),('lt',C.c_ulong),('ft',C.c_ulong)]
    P0=[0,0]
    def CPU():
        i,k,u=C.c_ulonglong(),C.c_ulonglong(),C.c_ulonglong()
        K.GetSystemTimes(C.byref(i),C.byref(k),C.byref(u))
        t=k.value+u.value;a=i.value-P0[0];b=t-P0[1];P0[0]=i.value;P0[1]=t
        return max(0,min(100,round(100*(1-a/b)))) if b>0 else 0
    def DR():
        m=K.GetLogicalDrives();return [chr(65+i)+':\\' for i in range(26) if m>>i&1]
    def ST():
        m=MS();m.l=C.sizeof(MS);K.GlobalMemoryStatusEx(C.byref(m))
        p=PS();K.GetSystemPowerStatus(C.byref(p))
        d=[]
        for x in DR():
            if K.GetDriveTypeW(x)==3:
                try:u=shutil.disk_usage(x);d.append([x[:2],u.used,u.total])
                except OSError:pass
        r={'cpu':CPU(),'ram':[m.tp-m.ap,m.tp],'dk':d,'bt':None if p.bf==128 or p.bp==255 else [p.bp,1 if p.ac==1 else 0],'up':K.GetTickCount64()//1000}
        for n,f in (('vol',0),('mic',1)):
            try:r[n]=VG(f)
            except OSError:r[n]=None
        return r
    def RT():
        h=os.path.expanduser('~');r=[['🏠 '+os.path.basename(h),h]]
        try:
            k=winreg.OpenKey(winreg.HKEY_CURRENT_USER,r'Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders')
            for n,l in (('Desktop','🖥️ Escritorio'),('{374DE290-123F-4565-9164-39C4925E467B}','⬇️ Descargas'),('Personal','📄 Documentos'),('My Pictures','🖼️ Imagenes'),('My Music','🎵 Musica'),('My Video','🎬 Videos')):
                try:
                    p=os.path.expandvars(winreg.QueryValueEx(k,n)[0])
                    if os.path.isdir(p):r.append([l,p])
                except OSError:pass
        except OSError:pass
        s=os.environ.get('SystemDrive','C:').upper()
        for x in DR():
            if x[:2].upper()!=s and K.GetDriveTypeW(x) in (2,3) and os.path.isdir(x):r.append(['💽 '+x[:2],x])
        return r
    def LK():U.LockWorkStation();return 1
    def OU(u):os.startfile(u);return 1
else:
    import glob
    P0=[0,0]
    def CPU():
        a=[int(x) for x in open('/proc/stat').readline().split()[1:]]
        i=a[3]+(a[4] if len(a)>4 else 0);t=sum(a);x=i-P0[0];y=t-P0[1];P0[0]=i;P0[1]=t
        return max(0,min(100,round(100*(1-x/y)))) if y>0 else 0
    def PA(*a):return RN('pactl',*a).stdout
    def VG(fl):
        n=('@DEFAULT_SINK@','@DEFAULT_SOURCE@')[fl];t=('sink','source')[fl]
        v=re.search(r'(\d+)%',PA('get-%s-volume'%t,n));mu=PA('get-%s-mute'%t,n)
        if not v:raise OSError('Audio')
        return [int(v.group(1)),1 if 'yes' in mu else 0]
    def VS(fl,lv=None,mu=None):
        n=('@DEFAULT_SINK@','@DEFAULT_SOURCE@')[fl];t=('sink','source')[fl]
        if lv is not None:PA('set-%s-volume'%t,n,'%d%%'%max(0,min(100,int(lv))))
        if mu is not None:PA('set-%s-mute'%t,n,'1' if mu else '0')
    KY={'pp':'play-pause','nx':'next','pv':'previous'}
    def KP(k):
        if k not in KY:raise OSError('Tecla')
        RN('playerctl',KY[k]);return 1
    def CG():
        r=RN('wl-paste','-n') if WH('wl-paste') else RN('xclip','-selection','clipboard','-o')
        return r.stdout[:100000]
    def CS(t):
        a=['wl-copy'] if WH('wl-copy') else ['xclip','-selection','clipboard']
        subprocess.run(a,input=t,text=True,timeout=5)
    def ST():
        m={}
        for l in open('/proc/meminfo'):
            k,_,v=l.partition(':')
            try:m[k]=int(v.split()[0])*1024
            except (ValueError,IndexError):pass
        d=[];sn=set()
        for p in ('/',os.path.expanduser('~')):
            try:
                dv=os.stat(p).st_dev
                if dv in sn:continue
                sn.add(dv);u=shutil.disk_usage(p);d.append([p,u.used,u.total])
            except OSError:pass
        b=None
        for f in glob.glob('/sys/class/power_supply/BAT*'):
            try:b=[int(open(f+'/capacity').read()),1 if open(f+'/status').read().strip() in ('Charging','Full') else 0];break
            except (OSError,ValueError):pass
        r={'cpu':CPU(),'ram':[m.get('MemTotal',0)-m.get('MemAvailable',0),m.get('MemTotal',0)],'dk':d,'bt':b,'up':int(float(open('/proc/uptime').read().split()[0]))}
        for n,f in (('vol',0),('mic',1)):
            try:r[n]=VG(f)
            except Exception:r[n]=None
        return r
    def RT():
        h=os.path.expanduser('~');r=[['🏠 Carpeta personal',h]];D={}
        try:
            for l in open(os.path.join(h,'.config','user-dirs.dirs'),encoding='utf-8'):
                m=re.match(r'XDG_(\w+)_DIR="(.*)"',l.strip())
                if m:D[m.group(1)]=m.group(2).replace('$HOME',h)
        except OSError:pass
        for n,l,f in (('DESKTOP','🖥️ Escritorio','Desktop'),('DOWNLOAD','⬇️ Descargas','Downloads'),('DOCUMENTS','📄 Documentos','Documents'),('PICTURES','🖼️ Imagenes','Pictures'),('MUSIC','🎵 Musica','Music'),('VIDEOS','🎬 Videos','Videos')):
            p=D.get(n,os.path.join(h,f))
            if os.path.normpath(p)!=os.path.normpath(h) and os.path.isdir(p):r.append([l,p])
        u=os.environ.get('USER','')
        for b in ('/media/'+u,'/run/media/'+u):
            if u and os.path.isdir(b):
                for x in sorted(os.listdir(b)):
                    p=os.path.join(b,x)
                    if os.path.isdir(p):r.append(['💽 '+x,p])
        return r
    def LK():RN('loginctl','lock-session');return 1
    def OU(u):subprocess.Popen(['xdg-open',u],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL);return 1
def CAP():
    c=['fs','st','ou']
    if W:c+=['mk','kx','lk','cb','pm']
    else:
        if WH('playerctl'):c.append('mk')
        if WH('loginctl'):c.append('lk')
        if WH('wl-copy') or WH('xclip'):c.append('cb')
    for n,f in (('vol',0),('mic',1)):
        try:VG(f);c.append(n)
        except Exception:pass
    return c
def NC(p):return os.path.normcase(os.path.realpath(p))
def OK(p):
    p=os.path.realpath(str(p));q=os.path.normcase(p)
    for _,b in R0:
        b=NC(b).rstrip('\\/')
        if q==b or q.startswith(b+os.sep):return p
    raise OSError('Fuera de las carpetas permitidas')
def JN(p,c):
    p=OK(p)
    if c is None:return p
    c=str(c)
    if not c or c in ('.','..') or '/' in c or '\\' in c or '\0' in c:raise OSError('Nombre')
    return OK(os.path.join(p,c))
def LS(p,c=None):
    p=JN(p,c)
    if not os.path.isdir(p):raise OSError('No es una carpeta')
    e=[]
    with os.scandir(p) as it:
        for x in it:
            if x.name.startswith('.'):continue
            try:
                s=x.stat()
                if W and getattr(s,'st_file_attributes',0)&6:continue
                d=x.is_dir()
                e.append([x.name,1 if d else 0,0 if d else s.st_size,int(s.st_mtime)])
            except OSError:pass
    e.sort(key=lambda a:(-a[1],a[0].casefold()))
    u=os.path.dirname(os.path.normpath(p))
    try:u=OK(u) if u and NC(u)!=NC(p) else None
    except OSError:u=None
    return {'p':p,'u':u,'e':e[:3000],'m':1 if len(e)>3000 else 0}
def SZ(p,c=None):
    p=JN(p,c)
    if not os.path.isfile(p):raise OSError('No es un archivo')
    return {'p':p,'n':os.path.basename(p),'s':os.path.getsize(p)}
def RD(p,o,n):
    p=OK(p)
    with open(p,'rb') as f:
        f.seek(int(o));return base64.b64encode(f.read(max(1,min(int(n),1<<20)))).decode()
def WO(d,n):
    d=OK(d)
    if not os.path.isdir(d):raise OSError('No es una carpeta')
    n=re.sub(r'[\\/:*?"<>|\x00-\x1f]','_',str(n)).strip(' .')[:180] or 'archivo'
    if W and re.match(r'(?i)^(con|prn|aux|nul|com\d|lpt\d)(\.|$)',n):n='_'+n
    b,x=os.path.splitext(n);f=os.path.join(d,n);i=1
    while os.path.exists(f):f=os.path.join(d,'%s (%d)%s'%(b,i,x));i+=1
    h=open(f,'xb')
    if W:
        try:
            with open(f+':Zone.Identifier','w') as z:z.write('[ZoneTransfer]\nZoneId=3\n')
        except OSError:pass
    k='%d-%d'%(len(H)+1,int(time.time()*1000));H[k]=[h,f]
    return {'h':k,'n':os.path.basename(f)}
def WC(h,b):H[h][0].write(base64.b64decode(b));return 1
def WE(h):
    x=H.pop(h);x[0].close();return os.path.basename(x[1])
def WX(h):
    x=H.pop(h,None)
    if x:
        x[0].close()
        try:os.remove(x[1])
        except OSError:pass
    return 1
MK=os.path.join(tempfile.gettempdir(),'cheagana_cp_pm')
def PM(v):
    if v:
        if not VG(0)[1]:
            VS(0,mu=1);M[0]=1;open(MK,'w').close()
    elif M[0]:
        M[0]=0
        if VG(0)[1]:VS(0,mu=0)
        try:os.remove(MK)
        except OSError:pass
    return 1
def DO(q):
    o=q.get('o')
    if o=='cap':return CAP()
    if o=='rt':
        R0[:]=RT();return R0
    if o=='ls':return LS(q.get('p'),q.get('c'))
    if o=='sz':return SZ(q.get('p'),q.get('c'))
    if o=='rd':return RD(q.get('p'),q.get('of',0),q.get('n',262144))
    if o=='wo':return WO(q.get('d'),q.get('n'))
    if o=='wc':return WC(q.get('h'),q.get('b',''))
    if o=='we':return WE(q.get('h'))
    if o=='wx':return WX(q.get('h'))
    if o=='st':return ST()
    if o=='k':return KP(q.get('k'))
    if o=='vs':VS(0,lv=q.get('v'));return 1
    if o=='vm':VS(0,mu=q.get('v'));return 1
    if o=='mic':VS(1,mu=q.get('v'));return 1
    if o=='lk':return LK()
    if o=='cg':return CG()
    if o=='cs':CS(str(q.get('s',''))[:100000]);return 1
    if o=='ou':
        u=str(q.get('s',''))
        if not re.match(r'^https?://\S+$',u,re.I):raise OSError('Enlace no valido')
        return OU(u)
    if o=='pm':return PM(q.get('v'))
    raise OSError('Orden')
sys.stdin.readline()
R0[:]=RT()
if os.path.exists(MK):
    M[0]=1
    try:PM(0)
    except Exception:pass
O({'rd':1})
try:
    for l in sys.stdin:
        l=l.strip()
        if l=='q':break
        if not l.startswith('{'):continue
        try:q=json.loads(l)
        except ValueError:continue
        i=q.get('i')
        try:O({'i':i,'r':DO(q)})
        except Exception as e:O({'i':i,'e':str(e)[:160] or type(e).__name__})
finally:
    for k in list(H):WX(k)
    if M[0]:
        try:PM(0)
        except Exception:pass
</script>

</div>
