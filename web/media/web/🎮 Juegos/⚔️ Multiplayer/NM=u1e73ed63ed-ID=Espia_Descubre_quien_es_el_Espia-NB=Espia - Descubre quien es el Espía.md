<style>
#ES_J{max-width:560px;margin:0 auto;display:flex;flex-direction:column;gap:12px}
#ES_J :is(h2,p,ol){margin:0}
#ES_J h2{text-align:center;font-size:2rem}
#ES_J :is(button,input){min-height:44px;margin:0}
.ES_C{text-align:center}
.ES_G{color:var(--RD_MF);font-size:.9rem}
#ES_J .ES_M{font-size:1.15rem;font-weight:700;min-height:54px}
.ES_U{background:none;border:0;color:inherit;text-decoration:underline;cursor:pointer;padding:4px;font:inherit}
.ES_F{display:flex;gap:8px}
.ES_F input{flex:1;min-width:0;box-sizing:border-box}
.ES_LI{display:flex;flex-direction:column;gap:8px}
.ES_B{display:flex;align-items:center;gap:8px}
.ES_B b{flex:1;font-size:1.15rem}
.ES_B .RD_B1{padding:8px 12px}
.ES_J{display:flex;flex-wrap:wrap;gap:8px}
.ES_N{display:flex;align-items:center;gap:8px;min-height:44px;box-sizing:border-box;max-width:100%;padding:5px 12px 5px 6px;border:2px solid transparent;border-radius:var(--r-md);background:var(--RD_C2);color:var(--RD_F);font:inherit;font-size:.92rem}
button.ES_N{cursor:pointer}
.ES_N>span:nth-child(2){overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.ES_N i{font-style:normal;font-weight:700;color:var(--RD_MF)}
.ES_N.tu{border-color:var(--RD_F)}
.ES_N.vo i::after{content:' 🗳️'}
.ES_A{flex:none;width:30px;height:30px;border-radius:50%;display:grid;place-items:center;color:#fff;font-weight:700;font-size:.9rem;transition:box-shadow .15s}
.ha .ES_A{box-shadow:0 0 0 3px #34c759}
.ES_P{display:flex;flex-direction:column;gap:10px;padding:14px;border-radius:var(--r-md);background:var(--RD_C2)}
.ES_H{display:flex;justify-content:space-between;gap:10px;font-size:1.1rem}
.ES_T{font-weight:700;font-variant-numeric:tabular-nums;white-space:nowrap}
.ES_W{text-align:center;font-size:1.5rem;font-weight:700}
.ES_K{display:flex;flex-direction:column;align-items:center;gap:6px;padding:18px;border:1px solid var(--RD_L);border-radius:var(--r-md);background:var(--RD_C2);color:var(--RD_F);font:inherit;cursor:pointer}
.ES_K b{font-size:1.9rem;line-height:1.2;text-align:center;overflow-wrap:anywhere}
.ES_K span{color:var(--RD_MF);font-size:.85rem}
.ES_V{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:8px}
.ES_V button{display:flex;align-items:center;gap:8px;padding:6px 10px;text-align:left}
.ES_V button span:last-child{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.ES_L{display:flex;flex-direction:column;gap:6px}
.ES_L div{display:flex;align-items:center;gap:8px}
.ES_L div>span:last-child{overflow-wrap:anywhere}
.ES_CH{max-height:150px;overflow:auto;font-size:.92rem;color:var(--RD_F2);overflow-wrap:anywhere}
.ES_D{width:min(360px,calc(100vw - 32px));box-sizing:border-box;border:.5px solid var(--RD_L);border-radius:var(--r-lg);background:var(--RD_PN);color:var(--RD_F);padding:18px}
.ES_D[open]{display:flex;flex-direction:column;gap:12px}
.ES_D :is(h3,p){margin:0;overflow-wrap:anywhere}
.ES_D::backdrop{background:rgba(0,0,0,.5)}
</style>
<div id="ES_J"><h2>🕵️ Espia</h2><p class="ES_C">Juego gratis de palabras para jugar online con amigos y chat de voz: todos conocen la palabra secreta menos el espia. Den pistas, voten y descubranlo.</p></div>

<script>
!function(){
const j=document.getElementById('ES_J'),a=String(window.__AN1||'').toUpperCase();
import('/web/adjuntos/Espia_Descubre_quien_es_el_Espia/Espia.js').then(m=>{if(j.isConnected)window.__ES=m.ES1(j,/^[A-Z0-9]{4,8}$/.test(a)?a:'').z}).catch(()=>{j.textContent='Error Espia'});
}();
</script>
