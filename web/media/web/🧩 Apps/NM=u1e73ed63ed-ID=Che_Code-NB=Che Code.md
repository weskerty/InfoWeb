<div class="CQ1">
<style>
.CQ1{text-align:center}
#CQ_D h2{margin:0 44px 8px}
#CQ_D p{white-space:pre-line;margin:8px 0 14px}
#CQ_D pre{max-height:38vh;overflow:auto;text-align:left;font-size:.75rem;line-height:1.45;white-space:pre;margin:14px 0 0;padding:12px;border:1px solid var(--RD_L);border-radius:12px;background:var(--RD_PI,rgba(0,0,0,.35))}
#CQ_M{display:flex;flex-direction:column;align-items:center;gap:10px;margin-top:14px}
#CQ_M code{word-break:break-all;user-select:all}
#CQ_M:empty{display:none}
.CQ_B{display:flex;flex-wrap:wrap;justify-content:center;gap:10px}
#CQ_S{justify-content:center}
#CQ_D details{margin:16px 0 0}
#CQ_I{display:flex;flex-direction:column;align-items:center;gap:10px;margin:14px auto;max-width:560px}
#CQ_R:empty,#CQ_L:empty,#CQ_S[hidden]{display:none}
#CQ_L{width:100%}
#CQ_L .BMD1{width:100%;padding:0;cursor:pointer}
#CQ_I input{width:100%;box-sizing:border-box}
</style>

<h1>Che Code</h1>
<p>Scripts listos para Termux, Linux y Windows. Toca uno para ver que hace.</p>

<form id="CQ_I"><input type="search" maxlength="300" placeholder="Buscar script" aria-label="Buscar script" autocomplete="off" enterkeyhint="search"><div id="CQ_R" role="status"></div><div id="CQ_L"></div></form>

<div id="CQ_G"><div class="grid-gallery" data-json-path="web/adjuntos/Che_Code/data.json" data-gallery-key="Che_Code" data-title="" data-href=""></div></div>

<dialog id="CQ_D" class="DX1"><button data-x aria-label="Cerrar">✕</button><h2></h2><p></p><div class="TB1" id="CQ_S"><input type="radio" name="CQ_S" id="CQ_S1" checked><label for="CQ_S1">Termux / Linux</label><input type="radio" name="CQ_S" id="CQ_S2"><label for="CQ_S2">Windows</label></div><div class="CQ_B"></div><div id="CQ_M"></div><details><summary>Mostrar script</summary><pre></pre></details></dialog>

<script>
(()=>{
const D=document.getElementById('CQ_D'),M=document.getElementById('CQ_M'),W=document.getElementById('CQ_S2'),$=s=>D.querySelector(s),P='web/adjuntos/Che_Code/',RX=/ID=(\w+)-NB=(.+)\.\w+$/,TL='https://f-droid.org/packages/com.termux/';
const AP=/CheAgana\//.test(navigator.userAgent),TM=AP&&JSON.parse(window.__APP?.cfg()||'{}').tm,WV=/CheAganaPC\//.test(navigator.userAgent)&&window.chrome?.webview;
const LN='echo "allow-external-apps = true" >> ~/.termux/termux.properties && termux-reload-settings';
const PX='[ -f "$PREFIX/lib/libtermux-exec.so" ] && export LD_PRELOAD="$PREFIX/lib/libtermux-exec.so"\n';
const EL=(t,x,f)=>{const e=document.createElement(t);if(t==='button'||t==='a')e.className='RD_B1';e.textContent=x;if(f)typeof f==='string'?(e.href=f,e.target='_blank',e.rel='noopener'):e.onclick=f;return e;};
const CP=t=>async e=>{const b=e.currentTarget,x=b.textContent;try{await navigator.clipboard.writeText(typeof t==='string'?t:t());b.textContent='✅ Copiado';}catch{b.textContent='Error Copiar';}setTimeout(()=>b.textContent=x,1500);};
const MS=(...l)=>M.replaceChildren(...l.map(x=>typeof x==='string'?EL('div',x):x));
const LS=async u=>{
  let r=await fetch(u);
  const E=x=>(x.headers.get('etag')||'').replace('W/',''),h=await fetch(u,{method:'HEAD',cache:'no-store'}).catch(()=>0);
  if(h&&h.ok&&E(h)!==E(r)){for(const k of await caches.keys())await(await caches.open(k)).delete(u);r=await fetch(u);}
  if(!r.ok)throw new Error(r.status);
  return r.text();
};
const G=document.getElementById('CQ_G'),R=document.getElementById('CQ_R'),QL=document.getElementById('CQ_L'),I=document.getElementById('CQ_I'),Q=I.querySelector('input');
const DS=s=>{const l=s.split('\n').slice(s.startsWith('#!')?1:0);return l.slice(0,l.findIndex(x=>!x.startsWith('#'))).map(x=>x.slice(1).trim()).join('\n');};
const CM=u=>{
  const c='curl -fsSL '+location.origin+'/'+u+' | bash',g="'C:\\Program Files\\Git\\bin\\bash.exe'";
  return W.checked?`powershell -NoProfile -c "if(-not(Test-Path ${g})){winget install -e --id Git.Git --silent --accept-source-agreements --accept-package-agreements}; & ${g} -lc '${c}'"`:c;
};
const ER={
  termux:()=>MS('Falta Termux. Instalalo desde F-Droid, abrilo una vez y volve a tocar Ejecutar.',EL('a','⬇️ Termux',TL)),
  play:()=>MS('Tu Termux es el de Google Play y no acepta ordenes de otras apps. Hace falta el de F-Droid.',EL('a','⬇️ Termux',TL)),
  permiso:()=>MS('Falta el permiso para usar Termux. Esta en Permisos, Permisos adicionales.',EL('button','⚙️ Abrir ajustes',()=>IN1('intent:package:com.cheagana#Intent;action=android.settings.APPLICATION_DETAILS_SETTINGS;end'))),
  ajuste:()=>MS('Una sola vez: copia esta linea, pegala en Termux, presiona Enter y volve a tocar Ejecutar.',EL('code',LN),EL('button','📋 Copiar linea',CP(LN)),EL('button','Abrir Termux',()=>IN1('intent:#Intent;action=android.intent.action.MAIN;category=android.intent.category.LAUNCHER;package=com.termux;end'))),
  cancelado:()=>MS()
};
const EJ=(n,s)=>async e=>{
  const b=e.currentTarget;
  b.disabled=true;MS();
  try{
    const t=await TM1();
    if(t<2)throw new Error(t?'play':'termux');
    const r=await TM1({n,s:PX+s});
    MS(r.c?'⚠️ Termino con error '+r.c:'✅ Termino bien');
  }catch(x){(ER[x.message]||(()=>MS('Error Termux '+x.message)))();}
  b.disabled=false;
};
const EP=(n,s)=>async e=>{
  const b=e.currentTarget,i=crypto.randomUUID();
  b.disabled=true;MS();
  const r=await new Promise(ok=>{
    const f=m=>{if(m.data.i!==i)return;WV.removeEventListener('message',f);ok(m.data.r);};
    WV.addEventListener('message',f);WV.postMessage({i,n,s});
  });
  if(r!=='cancelado')MS(r==='ok'?'✅ Sigue en la ventana que se abrio.':'Error '+r);
  b.disabled=false;
};
const AB=async(i,n)=>{
  const B=$('.CQ_B'),u=P+i+'.sh';
  $('h2').textContent=n;$('p').textContent='Cargando...';$('pre').textContent='';$('details').open=false;B.replaceChildren();MS();
  if(!D.open)D.showModal();
  try{
    const s=await LS(u);
    $('p').textContent=DS(s);
    $('pre').textContent=s;
    B.append(TM||WV?EL('button','▶️ Ejecutar',(TM?EJ:EP)(n,s)):EL('button','📋 Copiar comando',CP(()=>CM(u))));
    if(!AP&&!WV&&/Windows|Linux/.test(navigator.userAgent)){const a=EL('a','📲 Con la app se ejecuta con un toque','#web/paginas/ID=app-NB=Install.html');a.target='';a.onclick=()=>D.close();B.append(a);}
    if(AP&&!TM)MS('Actualiza la app para ejecutarlo directo.',EL('a','⬇️ Actualizar',window.__CFG.apk.u));
  }catch(x){$('p').textContent='Error Script '+x.message;}
};
let LP,SS;
const LL=()=>LP??=(async()=>{
  const J=await(await fetch(P+'data.json')).json();
  return Promise.all(J.galleries.Che_Code.map(async u=>{const[,id,nombre]=RX.exec(u);return{u,id,nombre,descripcion:DS(await LS(P+id+'.sh').catch(()=>''))};}));
})().catch(e=>{LP=null;throw e;});
const NR=s=>s.normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase();
const FI=x=>{
  const b=document.createElement('button'),i=new Image(),d=document.createElement('div');
  b.type='button';b.className='BMD1';i.src=x.u;i.alt='';d.className='BMD1-CN';
  d.append(EL('h3',x.nombre),EL('p',x.descripcion.split('\n')[0]));b.append(i,d);b.onclick=()=>AB(x.id,x.nombre);
  return b;
};
Q.oninput=async()=>{
  const v=Q.value,q=NR(v).split(/\s+/).filter(Boolean),L=q.length?await LL().catch(()=>[]):[];
  if(v!==Q.value)return;
  const r=L.filter(x=>{const t=NR(x.nombre+' '+x.descripcion);return q.every(w=>t.includes(w));});
  R.textContent='';G.hidden=!!q.length;
  QL.replaceChildren(...r.map(FI));
  if(q.length&&!r.length)R.textContent=SS?'Presiona Enter para preguntarle a la IA.':'Ningun script con eso.';
};
I.onsubmit=async e=>{
  e.preventDefault();
  const q=Q.value.trim();
  if(!SS||!q||Q.disabled)return;
  Q.disabled=true;QL.replaceChildren();R.textContent='Pensando...';
  try{
    const L=await LL(),r=JSON.parse(await SS(q)),x=L.find(y=>y.id===r.id);
    R.textContent=r.respuesta;
    if(x)QL.append(FI(x));
  }catch(x){R.textContent='Error IA '+x.name;}
  Q.disabled=false;
};
const IA=async()=>{
  await window.__AP1;
  const O={expectedInputs:[{type:'text',languages:['es']}],expectedOutputs:[{type:'text',languages:['es']}]};
  if(localStorage.IA1==='0'||await window.LanguageModel?.availability(O)!=='available')return;
  const C=new AbortController();
  document.getElementById('content').addEventListener('contentUnload',()=>C.abort(),{once:true});
  const L=(await LL()).map(({u,...x})=>x);
  const S=await LanguageModel.create({...O,signal:C.signal,initialPrompts:[{role:'system',content:'Sos el ayudante de Che Code, una pagina con scripts que instalan programas. Responde en espanol, en una o dos frases. Solo recomenda scripts de la lista. Si ninguno sirve, decilo y deja id vacio. No podes ejecutar nada: la persona abre el script y lo instala. Lista: '+JSON.stringify(L)}]});
  const F={type:'object',properties:{respuesta:{type:'string'},id:{type:'string',enum:['',...L.map(x=>x.id)]}},required:['respuesta','id'],additionalProperties:false};
  SS=q=>S.prompt(q,{responseConstraint:F,signal:C.signal});
  Q.placeholder='Busca o pregunta';
};
$('[data-x]').onclick=()=>D.close();
W.checked=/Windows/.test(navigator.userAgent);
document.getElementById('CQ_S').hidden=!!(TM||WV);
document.getElementById('CQ_G').addEventListener('click',e=>{
  const a=e.target.closest('a.gallery-item'),m=a&&RX.exec(decodeURIComponent(a.getAttribute('href')));
  if(!m)return;
  e.preventDefault();e.stopPropagation();
  AB(m[1],m[2]);
},true);
if(/^\w+$/.test(window.__AN1||''))AB(window.__AN1,window.__AN1);
IA().catch(()=>{});
})();
</script>

</div>
