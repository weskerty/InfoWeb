<div style="text-align:center;">
<style>
.app-btn{margin:10px auto 0;padding:8px 18px;border-radius:20px;border:1px solid rgba(var(--W1),.2);background:rgba(var(--W1),.08);color:rgba(var(--W1),.85);font-size:.78rem;letter-spacing:.05em;cursor:pointer;transition:background .2s,transform .15s}
.app-btn:hover{background:rgba(var(--W1),.16);transform:translateY(-1px)}
.app-btn:disabled{opacity:.5;cursor:default;transform:none}
#IN_T{justify-content:center}
#IN_T>div>p{max-width:460px;margin:12px auto}
.IN_2{font-size:.8rem;opacity:.8}
#IL_1,.IL_1{display:block;max-width:460px;margin:12px auto;padding:12px;border-radius:12px;background:#000;overflow-x:auto;white-space:nowrap;color:#fff}
</style>

<div id="INS_W">
  <h2>Instalar Aplicacion</h2>
  <p>Al instalar como aplicacion gastas menos saldo al navegar por aqui, carga mas rapido y tienes casi todo disponible incluso sin conexion. Util si tienes datos limitados para no gastar saldo innecesariamente.</p>
  <div class="TB1" id="IN_T">
    <input type="radio" name="IN_T" id="IN_A"><label for="IN_A">🤖 Android</label>
    <div>
      <p id="IA_3" hidden>Ya estas usando la app ✅</p>
      <a id="IA_2" class="RD_B1 GL_C" target="_blank" rel="noopener">🤖 Descargar APK</a>
      <p>Sin gastar saldo y con apps mas rapidas y con mas funciones.</p>
      <p class="IN_2">Tambien se instala desde el navegador: toca los 3 puntitos ⋮ y Instalar app o Agregar a la pantalla principal. Ocupa casi nada y recibe notificaciones.</p>
    </div>
    <input type="radio" name="IN_T" id="IN_W"><label for="IN_W">🪟 Windows</label>
    <div>
      <p id="IC_3" hidden>Ya estas usando la app ✅</p>
      <a id="IC_2" class="RD_B1 GL_C" target="_blank" rel="noopener">🪟 Descargar para Windows</a>
      <p>Sin gastar saldo y con apps mas rapidas y con mas funciones. Un doble clic y se instala, despues se actualiza solo. Windows 10 y 11.</p>
      <p class="IN_2">¿Windows dice que protegio tu PC? Toca Mas informacion y Ejecutar de todas formas: pasa con todo programa nuevo sin firma paga.</p>
      <p class="IN_2">Tambien se instala desde el navegador: en Chrome o Edge, toca el icono de instalar al final de la barra de direcciones, o los 3 puntitos ⋮ y Instalar. Recibe notificaciones.</p>
    </div>
    <input type="radio" name="IN_T" id="IN_C"><label for="IN_C">🐧 Linux</label>
    <div>
      <p id="IL_3" hidden>Ya estas usando la app ✅</p>
      <p>Pega esta linea en una terminal, sin sudo:</p>
      <code id="IL_1">curl -fsSL https://cheagana.com/linux.sh | bash</code>
      <button id="IL_2" class="RD_B1">📋 Copiar</button>
      <p>Sin gastar saldo y con apps mas rapidas y con mas funciones. Se instala en tu carpeta personal y despues se actualiza solo. PC de 64 bits.</p>
      <p class="IN_2">Para borrarla: cheagana --borrar</p>
      <p class="IN_2">Tambien se instala desde el navegador: en Chrome o Edge, toca el icono de instalar al final de la barra de direcciones, o los 3 puntitos ⋮ y Instalar. Recibe notificaciones.</p>
    </div>
    <input type="radio" name="IN_T" id="IN_I"><label for="IN_I">🍎 iPhone / Mac</label>
    <div>
      <p id="IO_3" hidden>Ya estas usando la app ✅</p>
      <a id="IO_2" class="RD_B1 GL_C">🍎 Agregar a AltStore</a>
      <p>Sin gastar saldo y con apps mas rapidas y con mas funciones. iPhone con iOS 16 o mas, sin jailbreak.</p>
      <p class="IN_2">¿Usas SideStore, Feather u otra? Agrega esta fuente:</p>
      <code id="IO_1" class="IL_1">https://cheagana.com/ios.json</code>
      <button id="IO_4" class="RD_B1">📋 Copiar</button> <a class="RD_B1" href="https://github.com/weskerty/InfoWeb/releases/latest/download/CheAgana.ipa" target="_blank" rel="noopener">⬇️ IPA</a>
      <p class="IN_2">Tambien se instala desde Safari: toca Compartir ⬆️ y despues Agregar a inicio. En Mac, al Dock. Ocupa casi nada y recibe notificaciones.</p>
      <p class="IN_2"><a href="web/js/lib/Binarios/LICENSE-iOS.txt" target="_blank" rel="noopener">Programas que incluye la app de iPhone: licencias</a></p>
    </div>
  </div>
  <button id="PI" class="RD_B1" style="display:none">📲 Instalar desde aqui</button>
  <h3 style="display:flex;justify-content:center;">⬆️ Pruebalo ⬆️</h3>
  <p>y si no te gusta se desinstala como cualquier otra app 🤗</p>
  <div style="display:flex;justify-content:center;">
    <img src="web/adjuntos/app/UnInstall.avif"
    style="width:320px;height:120px;object-fit:cover;border-radius:12px">
  </div>
  <p class="IN_2"><a href="web/js/lib/Binarios/LICENSE.txt" target="_blank" rel="noopener">Programas que incluye la app: licencias y codigo fuente</a></p>
</div>

<div id="NT_W">
<h2>Notificaciones</h2>
<p>Tambien puedes activar notificaciones para recibir ofertas y nuevos productos</p>
<button id="NT" class="app-btn" style="display:none"></button>
</div>

<div id="NC_W" style="display:none">
  <p style="font-size:3rem;margin:0">😿</p>
  <p>Tu Navegador no es compatible con las Aplicaciones Web</p>
</div>

<script>
(function(){
  const u=navigator.userAgent,i=/iP(hone|od|ad)/.test(u);
  const t=document.getElementById(i||/Mac OS/.test(u)?'IN_I':/Android/.test(u)?'IN_A':/Windows/.test(u)?'IN_W':'IN_C');
  t.checked=true;t.nextElementSibling.nextElementSibling.append(document.getElementById('PI'));
  document.getElementById('IA_2').href=window.__CFG.apk.u;
  document.getElementById('IC_2').href=window.__CFG.pc.u;
  const w=/CheAganaPC\//.test(u);
  document.getElementById('IA_3').hidden=!/CheAgana\//.test(u)||i;
  for(const [k,v] of [['IC_3',/Windows/.test(u)],['IL_3',!/Windows/.test(u)]])document.getElementById(k).hidden=!w||!v;
  for(const [k,c] of [['IL_2','IL_1'],['IO_4','IO_1']]){const b=document.getElementById(k);b.onclick=()=>navigator.clipboard.writeText(document.getElementById(c).textContent).then(()=>b.textContent='✅ Copiado');}
  document.getElementById('IO_2').href='altstore://source?url='+encodeURIComponent(document.getElementById('IO_1').textContent);
  document.getElementById('IO_3').hidden=JSON.parse(window.__APP?.cfg()||'{}').os!=='ios';
  if(w){document.getElementById('NT_W').style.display='none';return;}

  (async()=>{
    if(!window.PS1)await new Promise(r=>{const s=document.createElement('script');s.src='web/js/lib/Push.js';s.onload=s.onerror=r;document.head.appendChild(s)});
    if(window.PS1?.(document.getElementById('NT')))return;
    document.getElementById('NT_W').style.display='none';
    if(!window._PWA&&!i&&!/Android/.test(u))document.getElementById('NC_W').style.display='';
  })();
})();
</script>
</div>