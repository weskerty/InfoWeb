<div style="text-align:center;">
<style>
.app-btn{margin:10px auto 0;padding:8px 18px;border-radius:20px;border:1px solid rgba(255,255,255,.2);background:rgba(255,255,255,.08);color:rgba(255,255,255,.85);font-size:.78rem;letter-spacing:.05em;cursor:pointer;transition:background .2s,transform .15s}
.app-btn:hover{background:rgba(255,255,255,.16);transform:translateY(-1px)}
.app-btn:disabled{opacity:.5;cursor:default;transform:none}
.IN_1{display:flex;flex-wrap:wrap;justify-content:center;gap:14px}
.IN_1>div{flex:1 1 220px;max-width:320px}
.IN_1>div:has(>#PI[style*=none]){display:none}
.IN_2{font-size:.8rem;opacity:.8}
</style>

<div id="INS_W">
  <h2>Instalar Aplicacion</h2>
  <p>Al instalar como aplicacion gastas menos saldo al navegar por aqui, carga mas rapido y tienes casi todo disponible incluso sin conexion. Util si tienes datos limitados para no gastar saldo innecesariamente.</p>
  <div class="IN_1">
    <div id="IA_1">
      <a id="IA_2" class="RD_B1 GL_C" target="_blank" rel="noopener">🤖 Descargar APK</a>
      <p>Para Android. Descarga musica y videos, y carga stickers con sonido a tu WhatsApp. Todavia no recibe notificaciones.</p>
    </div>
    <div>
      <button id="PI" class="RD_B1" style="display:none">📲 Instalar PWA</button>
      <p>Se instala desde el navegador, ocupa casi nada y recibe notificaciones.</p>
    </div>
  </div>
  <h3 style="display:flex;justify-content:center;">⬆️ Pruebalo ⬆️</h3>
  <p>y si no te gusta se desinstala como cualquier otra app 🤗</p>
  <div style="display:flex;justify-content:center;">
    <img src="web/adjuntos/Install/UnInstall.avif"
    style="width:320px;height:120px;object-fit:cover;border-radius:12px">
  </div>
  <p class="IN_2"><a href="web/js/lib/Binarios/LICENSE.txt" target="_blank" rel="noopener">Programas que incluye el APK: licencias y codigo fuente</a></p>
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
  if(/CheAgana\//.test(u))document.getElementById('INS_W').hidden=true;
  if(i)document.getElementById('IA_1').hidden=true;
  document.getElementById('IA_2').href=window.__CFG.apk.u;

  (async()=>{
    if(!window.PS1)await new Promise(r=>{const s=document.createElement('script');s.src='web/js/lib/Push.js';s.onload=s.onerror=r;document.head.appendChild(s)});
    if(window.PS1?.(document.getElementById('NT')))return;
    document.getElementById('NT_W').style.display='none';
    if(!window._PWA&&!i&&!/Android/.test(u))document.getElementById('NC_W').style.display='';
  })();
})();
</script>
</div>