<a style="position:absolute;top:0;left:0;font-size:1.8rem;text-decoration:none;z-index:10" href="web/es.html">🏠</a>

<div style="text-align:center">
<h2>Notas Anonimas 🤫</h2>
<p>Escribi lo que quieras, sin cuenta y sin nombre, en el muro de tu pais o de tu zona.<br><small>Todo lo que publiques es publico: queda en servidores abiertos y tambien se ve en la app bitchat.</small></p>
<div id="MU_W"></div>
</div>

<script>
!function(){
const D=document.getElementById('content'),W=document.getElementById('MU_W'),A=window.__AN1;
let M=null,F=0;
const X=()=>{F=1;if(M)M.fin();};
D.addEventListener('contentUnload',X,{once:true});
window.addEventListener('pagehide',e=>{if(!e.persisted)X();},{once:true});
import('/web/js/lib/Muro.js').then(m=>{if(!F)M=m.MU1(W,{a:A});},()=>{W.textContent='Error de conexion';});
}();
</script>
