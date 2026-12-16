<div class="CQ1">
<style>
.CQ1{text-align:center}
#CQ_D h2{margin:0 44px 8px}
#CQ_D p{white-space:pre-line;margin:8px 0 14px}
#CQ_D pre{max-height:38vh;overflow:auto;text-align:left;font-size:.75rem;line-height:1.45;white-space:pre;margin:14px 0 0;padding:12px;border:1px solid var(--RD_L);border-radius:12px;background:rgba(0,0,0,.35)}
#CQ_M{display:flex;flex-direction:column;align-items:center;gap:10px;margin-top:14px}
#CQ_M code{word-break:break-all;user-select:all}
#CQ_M:empty{display:none}
.CQ_B{display:flex;flex-wrap:wrap;justify-content:center;gap:10px}
</style>

<h1>Che Code</h1>
<p>Scripts listos para Termux y Linux. Toca uno para ver que hace.</p>

<div id="CQ_G"><div class="grid-gallery" data-json-path="web/adjuntos/Che_Code/data.json" data-gallery-key="Che_Code" data-title="" data-href=""></div></div>

<dialog id="CQ_D" class="DX1"><button data-x aria-label="Cerrar">✕</button><h2></h2><p></p><div class="CQ_B"></div><div id="CQ_M"></div><pre></pre></dialog>

<script>
(()=>{
const D=document.getElementById('CQ_D'),M=document.getElementById('CQ_M'),$=s=>D.querySelector(s),P='web/adjuntos/Che_Code/',TL='https://f-droid.org/packages/com.termux/';
const AP=/CheAgana\//.test(navigator.userAgent),TM=AP&&JSON.parse(window.__APP?.cfg()||'{}').tm;
const LN='echo "allow-external-apps = true" >> ~/.termux/termux.properties && termux-reload-settings';
const PX='[ -f "$PREFIX/lib/libtermux-exec.so" ] && export LD_PRELOAD="$PREFIX/lib/libtermux-exec.so"\n';
const EL=(t,x,f)=>{const e=document.createElement(t);if(t==='button'||t==='a')e.className='RD_B1';e.textContent=x;if(f)typeof f==='string'?(e.href=f,e.target='_blank',e.rel='noopener'):e.onclick=f;return e;};
const CP=t=>async e=>{const b=e.currentTarget,x=b.textContent;try{await navigator.clipboard.writeText(t);b.textContent='✅ Copiado';}catch{b.textContent='Error Copiar';}setTimeout(()=>b.textContent=x,1500);};
const MS=(...l)=>M.replaceChildren(...l.map(x=>typeof x==='string'?EL('div',x):x));
const LS=async u=>{
  let r=await fetch(u);
  const E=x=>(x.headers.get('etag')||'').replace('W/',''),h=await fetch(u,{method:'HEAD',cache:'no-store'}).catch(()=>0);
  if(h&&h.ok&&E(h)!==E(r)){for(const k of await caches.keys())await(await caches.open(k)).delete(u);r=await fetch(u);}
  if(!r.ok)throw new Error(r.status);
  return r.text();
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
const AB=async(i,n)=>{
  const B=$('.CQ_B'),u=P+i+'.sh',c='curl -fsSL '+location.origin+'/'+u+' | bash';
  $('h2').textContent=n;$('p').textContent='Cargando...';$('pre').textContent='';B.replaceChildren();MS();
  if(!D.open)D.showModal();
  try{
    const s=await LS(u),l=s.split('\n').slice(s.startsWith('#!')?1:0),k=l.findIndex(x=>!x.startsWith('#'));
    $('p').textContent=l.slice(0,k).map(x=>x.slice(1).trim()).join('\n');
    $('pre').textContent=s;
    if(TM)B.append(EL('button','▶️ Ejecutar',EJ(n,s)));
    else if(AP)MS('Actualiza la app para ejecutarlo directo.',EL('a','⬇️ Actualizar',window.__CFG.apk.u));
    B.append(EL('button','📋 Copiar comando',CP(c)));
  }catch(x){$('p').textContent='Error Script '+x.message;}
};
$('[data-x]').onclick=()=>D.close();
document.getElementById('CQ_G').addEventListener('click',e=>{
  const a=e.target.closest('a.gallery-item'),m=a&&/ID=(\w+)-NB=(.+)\.\w+$/.exec(decodeURIComponent(a.getAttribute('href')));
  if(!m)return;
  e.preventDefault();e.stopPropagation();
  AB(m[1],m[2]);
},true);
if(/^\w+$/.test(window.__AN1||''))AB(window.__AN1,window.__AN1);
})();
</script>

</div>
