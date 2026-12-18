Arma una notificacion de broma en tu propio telefono o PC: elegi quien te escribe, el mensaje y las fotos, y mostrasela a tus amigos. Se arma y se muestra solo en tu equipo: no se envia a nadie.

<style>
#NF{display:flex;flex-direction:column;gap:12px}
#NF [hidden]{display:none!important}
.NF_L{display:flex;flex-direction:column;gap:4px;font-size:.85rem}
.NF_L :is(input,textarea,select){width:100%}
.NF_L textarea{min-height:70px;resize:vertical}
.NF_R{display:flex;gap:8px;flex-wrap:wrap;align-items:center}
.NF_F{flex:1;min-width:130px;padding:14px 10px;font-size:.85rem}
.NF_F img{max-width:100%;max-height:90px;border-radius:10px}
#NF .NF_H{font-size:.78rem;color:var(--RD_MF);margin:0}
#NF_PV{padding:12px 14px;border:1px solid var(--RD_BB);border-radius:18px;background-color:var(--RD_BT)}
.NF_PH{font-size:.72rem;color:var(--RD_MF);margin-bottom:6px}
.NF_PR{display:flex;gap:10px;align-items:flex-start}
.NF_PR>div{flex:1;min-width:0;overflow-wrap:anywhere}
#NF_PB{font-size:.85rem;white-space:pre-wrap}
#NF_PI{width:44px;height:44px;border-radius:50%;object-fit:cover}
#NF_PG{display:block;width:100%;max-height:220px;object-fit:cover;border-radius:10px;margin-top:8px}
</style>

<div id="NF">
<div id="NF_A">
<p>Primero activa las notificaciones. Despues aparece el armador.</p>
<button class="RD_B1" id="NF_B" style="display:none"></button>
<p class="NF_H" id="NF_X"></p>
</div>
<div id="NF_E" hidden>
<label class="NF_L">Quien te escribe<input id="NF_T" maxlength="60" placeholder="Ej: Lionel Messi" autocomplete="off"></label>
<label class="NF_L">Mensaje<textarea id="NF_D" maxlength="300" placeholder="Ej: Che, te vi jugar ayer. Venis a entrenar con nosotros?"></textarea></label>
<div class="NF_R">
<label class="DZ1 NF_F" id="NF_FI">📷 Foto de quien escribe<input type="file" id="NF_I" accept="image/*" hidden><img id="NF_IV" alt="" hidden></label>
<label class="DZ1 NF_F" id="NF_FG">🖼️ Foto grande (opcional)<input type="file" id="NF_G" accept="image/*" hidden><img id="NF_GV" alt="" hidden></label>
</div>
<button class="RD_B1" id="NF_Q" hidden>Quitar fotos</button>
<label class="NF_L">Hora que muestra<select id="NF_W"><option value="0">Ahora</option><option value="1">Hace 1 min</option><option value="5">Hace 5 min</option><option value="15">Hace 15 min</option><option value="60">Hace 1 hora</option></select></label>
<label class="NF_L">Al tocarla abre (vacio = inicio de la app)<input id="NF_U" type="url" placeholder="https://..." autocomplete="off"></label>
<p class="NF_H">Llega en</p>
<div class="NF_R" id="NF_S"><button class="RD_B1 act" data-s="0">Ya</button><button class="RD_B1" data-s="10">10 s</button><button class="RD_B1" data-s="30">30 s</button><button class="RD_B1" data-s="45">45 s</button></div>
<p class="NF_H">Vista previa</p>
<div id="NF_PV">
<div class="NF_PH"><span id="NF_PO"></span> · <span id="NF_PT"></span></div>
<div class="NF_PR"><div><b id="NF_PN"></b><div id="NF_PB"></div></div><img id="NF_PI" alt="" hidden></div>
<img id="NF_PG" alt="" hidden>
</div>
<p class="NF_H">Arriba siempre aparece el nombre del navegador o de la app: eso lo pone el sistema y no se puede cambiar.</p>
<div class="NF_R"><button class="RD_B1" id="NF_GO">🔔 Mostrar notificacion</button><button class="RD_B1" id="NF_C" hidden>Cancelar</button></div>
<p class="NF_H" id="NF_M" role="status"></p>
</div>
</div>

<script>
(function(){
const R=document.getElementById('NF');
if(!R)return;
const $=i=>document.getElementById(i);
const AP=!!window.__APP||/CheAgana\//.test(navigator.userAgent);
const AG=(()=>{try{return JSON.parse(window.__APP.cfg());}catch(e){return {};}})();
const E={A:$('NF_A'),E:$('NF_E'),B:$('NF_B'),X:$('NF_X'),T:$('NF_T'),D:$('NF_D'),Q:$('NF_Q'),W:$('NF_W'),U:$('NF_U'),S:$('NF_S'),GO:$('NF_GO'),C:$('NF_C'),M:$('NF_M')};
const FT={i:'',g:''};
let SD=0,TM=0,IV=0,PL=0;
const MS=t=>{E.M.textContent=t;};
const OK=()=>{
  if(AP){try{const a=JSON.parse(window.__APP.cfg());return !!(a.nf&&a.nt);}catch(e){return false;}}
  return 'Notification' in window&&Notification.permission==='granted';
};
const SH=()=>{const o=OK();E.A.hidden=o;E.E.hidden=!o;if(o&&PL){clearInterval(PL);PL=0;}};
const CV=(b,w,h,sx,sy,sw,sh)=>{const c=document.createElement('canvas'),x=c.getContext('2d');c.width=w;c.height=h;x.fillStyle='#fff';x.fillRect(0,0,w,h);x.drawImage(b,sx,sy,sw,sh,0,0,w,h);return c.toDataURL('image/jpeg',.85);};
const IM=async(f,k)=>{
  const b=await createImageBitmap(f);
  if(k==='i'){const m=Math.min(b.width,b.height);return CV(b,192,192,(b.width-m)/2,(b.height-m)/2,m,m);}
  const z=Math.min(1,720/b.width);
  return CV(b,Math.round(b.width*z),Math.round(b.height*z),0,0,b.width,b.height);
};
const TL=()=>{const v=+E.W.value;return !v?'ahora':v<60?v+' min':'1 h';};
const PV=()=>{
  $('NF_PO').textContent=AP||window.__ENV?.pwa?'Che😻Agana':location.hostname;
  $('NF_PT').textContent=TL();
  $('NF_PN').textContent=E.T.value.trim()||'Quien te escribe';
  $('NF_PB').textContent=E.D.value.trim();
  for(const[k,p,v]of[['i','NF_PI','NF_IV'],['g','NF_PG','NF_GV']]){for(const n of[$(p),$(v)]){n.hidden=!FT[k];if(FT[k])n.src=FT[k];else n.removeAttribute('src');}}
  E.Q.hidden=!FT.i&&!FT.g;
};
const LF=async(f,k)=>{
  if(!f)return;
  try{FT[k]=await IM(f,k);MS('');}catch(e){MS('No se pudo leer esa foto');}
  PV();
};
for(const[k,z,n]of[['i','NF_FI','NF_I'],['g','NF_FG','NF_G']]){
  const d=$(z),i=$(n);
  i.onchange=()=>{const f=i.files[0];i.value='';LF(f,k);};
  d.addEventListener('dragover',e=>{e.preventDefault();d.classList.add('on');});
  d.addEventListener('dragleave',()=>d.classList.remove('on'));
  d.addEventListener('drop',e=>{e.preventDefault();d.classList.remove('on');LF(e.dataTransfer.files[0],k);});
}
E.Q.onclick=()=>{FT.i=FT.g='';PV();};
for(const n of[E.T,E.D])n.addEventListener('input',PV);
E.W.onchange=PV;
E.S.onclick=e=>{const b=e.target.closest('button');if(!b)return;SD=+b.dataset.s;for(const x of E.S.children)x.classList.toggle('act',x===b);};
const KA=v=>{if(AG.pc)window.OP1?.('o',v);};
const CL=()=>{clearTimeout(TM);clearInterval(IV);TM=IV=0;E.C.hidden=true;E.GO.disabled=false;KA('0');};
E.C.onclick=()=>{CL();MS('Cancelada');};
E.GO.onclick=()=>{
  const t=E.T.value.trim(),d=E.D.value.trim(),u=E.U.value.trim();
  if(!t){MS('Escribe quien te escribe');E.T.focus();return;}
  if(u){let x=null;try{x=new URL(u);}catch(e){}if(!x||x.protocol!=='https:'){MS('El enlace tiene que empezar con https://');E.U.focus();return;}}
  const o={body:d,badge:'/web/recursos/iconos/NOTIFY-MNCM-96x96.png',tag:'nf',renotify:true,data:{url:u}},w=+E.W.value;
  if(FT.i)o.icon=FT.i;
  if(FT.g)o.image=FT.g;
  CL();
  const go=async()=>{
    CL();
    try{
      if(AP)await window.__AP1;
      o.timestamp=Date.now()-w*6e4;
      await(await navigator.serviceWorker.ready).showNotification(t,o);
      MS('Listo');
    }catch(e){MS('Error Notificacion '+(e.name||''));}
  };
  if(!SD){go();return;}
  let n=SD;
  const tk=()=>MS('Llega en '+n+' s: bloquea la pantalla o cambia de app');
  E.GO.disabled=true;E.C.hidden=false;tk();KA('1');
  IV=setInterval(()=>{if(--n>0)tk();},1000);
  TM=setTimeout(go,SD*1000);
};
PV();SH();
if(!OK())PL=setInterval(SH,1000);
(async()=>{
  if(AP&&!AG.nf){E.X.textContent='Esta version de la app no puede mostrar notificaciones de broma: actualizala, o abri esta pagina en el navegador.';return;}
  if(!window.PS1)await new Promise(r=>{const s=document.createElement('script');s.src='web/js/lib/Push.js';s.onload=s.onerror=r;document.head.appendChild(s);});
  if(window.PS1?.(E.B))return;
  E.X.textContent='Notification' in window&&Notification.permission==='denied'?'Las notificaciones estan bloqueadas para este sitio: activalas en los ajustes del navegador (el candado junto a la direccion).':'Este navegador no muestra notificaciones. En iPhone, primero agrega la pagina a la pantalla de inicio (Compartir > Agregar a inicio) y abrila desde ahi.';
})();
document.getElementById('content')?.addEventListener('contentUnload',()=>{clearInterval(PL);PL=0;},{once:true});
})();
</script>

</div>
