<link rel="stylesheet" href="web/js/lib/Gestor.css">
<style>
.GF_DL{display:grid;grid-template-columns:auto 1fr;gap:6px 14px;margin:0 0 14px;font-size:.88rem}
.GF_DL dt{color:var(--RD_MF)}
.GF_DL dd{margin:0;overflow-wrap:anywhere}
.GA1 .GF_W{color:var(--RD_AM,#ffb300)}
.GF_FN{color:var(--RD_MF);font-size:.85rem;overflow-wrap:anywhere}
.GA1 #GF_PLB p{margin:0 0 8px;line-height:1.45;overflow-wrap:anywhere}
.GA_M.dr{outline:2px dashed var(--ok);outline-offset:-4px}
@media(orientation:portrait){.GA1 #GF_NV{grid-template-columns:repeat(5,minmax(0,1fr))}}
</style>
<div class="GA1" id="GF1">
<h2 class="NB_TT GA_H">⚡ Gestor Fastboot</h2>
<div class="GA_L">
<nav class="GA_NV" id="GF_NV" aria-label="Secciones">
<button type="button" data-v="ini" aria-pressed="true"><b>🏠</b>Inicio</button>
<button type="button" data-v="gsi" aria-pressed="false" disabled><b>💿</b>GSI</button>
<button type="button" data-v="prt" aria-pressed="false" disabled><b>🧱</b>Particion</button>
<button type="button" data-v="slt" aria-pressed="false" disabled><b>🔀</b>Slots</button>
<button type="button" data-v="cmd" aria-pressed="false" disabled><b>📟</b>Comandos</button>
</nav>
<div class="GA_M" id="GF_M">
<p id="GF_ST" class="GA_ST" role="status">Iniciando...</p>
<div id="GF_PR" class="GA_PR" hidden><p id="GF_PRT"></p><div class="GA_PB"><i id="GF_PRB"></i></div><button type="button" id="GF_PRX">✖️ Cancelar</button><p id="GF_PRN" class="GF_W">No desconectes el cable ni cierres esta pagina.</p></div>
<section id="GF_ini">
<div id="GF_D0">
<div class="GA_HE"><b>⚡</b><p>Conecta un telefono en modo Fastboot con un cable USB</p><button type="button" id="GF_CN" class="RD_B1 GL_C" disabled>🔌 Conectar</button></div>
<p class="GA_TX GF_W">Sin probar en todos los telefonos. Un error al flashear puede dejar el equipo sin arrancar: ten a mano el firmware original.</p>
<details><summary>Como entrar a Fastboot</summary>
<ol>
<li>Apaga el telefono y mantene Volumen abajo + Encendido, o usa Reiniciar &gt; Bootloader en <a href="#web/🧩 Apps/💚 Android/NM=u1e73ed63ed-ID=Gestor_Android_Apps-NB=Gestor Android - Apps&amp;+.html">Gestor Android</a>.</li>
<li>Conecta el cable y toca Conectar.</li>
<li>Si en Windows no aparece, instala el controlador USB de tu marca o WinUSB con Zadig.</li>
<li>Samsung no usa Fastboot: esta app no le sirve.</li>
</ol>
</details>
</div>
<div id="GF_D1" hidden>
<dl class="GF_DL" id="GF_DI"></dl>
<div id="GF_UB" hidden>
<h3>🔓 Desbloquear bootloader</h3>
<p class="GA_TX GF_W">Borra TODO el telefono y puede anular la garantia. Antes activa "Desbloqueo OEM" en Opciones de desarrollador.</p>
<p class="GA_TX">Xiaomi exige su programa oficial. Motorola y Sony dan un codigo en su pagina web.</p>
<div class="GA_TB"><input id="GF_UC" type="text" placeholder="Codigo, solo si tu marca lo pide" aria-label="Codigo de desbloqueo" autocomplete="off" spellcheck="false"><button type="button" id="GF_UL" data-w>🔓 Desbloquear</button></div>
</div>
<div class="GA_TB GA_AC"><button type="button" id="GF_RF" data-w>🔄 Actualizar</button><button type="button" id="GF_RBB" data-w>🔁 Reiniciar</button><button type="button" id="GF_DX" data-w>⏏️ Desconectar</button></div>
</div>
</section>
<section id="GF_gsi" hidden>
<h3>1. Sistema (GSI)</h3>
<p class="GA_TX">Descarga una GSI de <a href="https://github.com/TrebleDroid/treble_experimentations/releases" target="_blank" rel="noopener">TrebleDroid</a> o <a href="https://developer.android.com/topic/generic-system-image/releases" target="_blank" rel="noopener">Google</a> y elegi el archivo tal cual: .img, .zip, .xz o .gz. Tambien podes soltarlo aca.</p>
<div class="GA_TB"><button type="button" id="GF_GB" data-w>📂 Elegir GSI</button><span class="GF_FN" id="GF_GN">Sin archivo</span></div>
<h3>2. vbmeta</h3>
<p class="GA_TX">Del firmware original de tu telefono o el que trae el zip de la GSI. Se graba con la verificacion desactivada. Sin esto muchos telefonos no arrancan.</p>
<div class="GA_TB"><button type="button" id="GF_VB" data-w>📂 Elegir vbmeta</button><span class="GF_FN" id="GF_VN">Sin archivo</span><button type="button" id="GF_VX" data-w hidden>✖️ Quitar</button></div>
<h3>3. Opciones</h3>
<div class="GA_BK">
<label><span><b>Borrar datos del telefono</b><small>Necesario al cambiar de ROM. Irreversible.</small></span><input type="checkbox" id="GF_WP"></label>
<label><span><b>Modo de instalacion</b><small>Automatico sirve casi siempre.</small></span><select id="GF_MD" aria-label="Modo de instalacion"><option value="">Automatico</option><option value="1">Fastbootd</option><option value="0">Bootloader</option></select></label>
</div>
<button type="button" id="GF_GO" class="RD_B1 GL_C" disabled>⚡ Ver plan</button>
</section>
<section id="GF_prt" hidden>
<h3>🧱 Flashear una particion</h3>
<p class="GA_TX">Para boot, init_boot, recovery, vbmeta y otras. El archivo tiene que ser de tu modelo exacto.</p>
<div class="GA_TB"><input id="GF_PN" type="text" list="GF_PNL" placeholder="Particion (ej. boot)" aria-label="Particion" autocomplete="off" autocapitalize="none" spellcheck="false"><datalist id="GF_PNL"></datalist><select id="GF_PS" aria-label="Slot" hidden><option value="">Slot activo</option><option value="a">Slot A</option><option value="b">Slot B</option><option value="ab">Ambos slots</option></select></div>
<div class="GA_TB"><button type="button" id="GF_PB" data-w>📂 Elegir imagen</button><span class="GF_FN" id="GF_PF">Sin archivo</span></div>
<div class="GA_BK" id="GF_PVL" hidden><label><span><b>Desactivar verificacion</b><small>Necesario si vas a usar una GSI o un sistema modificado.</small></span><input type="checkbox" id="GF_PV" checked></label></div>
<div class="GA_TB"><button type="button" id="GF_PG" class="RD_B1 GL_C" data-w>⚡ Flashear</button><button type="button" id="GF_PT" data-w>🧪 Probar sin instalar</button></div>
<p class="GA_TX">Probar sin instalar arranca un boot o recovery una sola vez. No todos los telefonos lo permiten.</p>
</section>
<section id="GF_slt" hidden>
<h3>🔀 Slots A/B</h3>
<p class="GA_TX" id="GF_SI"></p>
<div class="GA_BK" id="GF_SL"></div>
</section>
<section id="GF_cmd" hidden>
<div class="GA_TB" id="GF_CG"></div>
<pre id="GF_LG" class="GA_LG"></pre>
<form class="GA_TB" id="GF_CF"><input id="GF_CI" type="text" placeholder="getvar all" aria-label="Comando fastboot" autocomplete="off" autocapitalize="none" spellcheck="false"><button data-w>Ejecutar</button><button type="button" id="GF_CC">📋 Copiar registro</button></form>
</section>
</div>
</div>
<input type="file" id="GF_GF" accept=".img,.zip,.xz,.gz" hidden>
<input type="file" id="GF_VF" accept=".img" hidden>
<input type="file" id="GF_PI" hidden>
<dialog id="GF_RB" class="DX1 GA_SD"><button data-x="1" aria-label="Cerrar">✕</button><h3>🔁 Reiniciar</h3><div class="GA_RBL"><button type="button" data-r="">📱 Android</button><button type="button" data-r="recovery">🛟 Recovery</button><button type="button" data-r="bootloader">⚙️ Bootloader</button><button type="button" data-r="fastboot">⚡ Fastbootd</button></div></dialog>
<dialog id="GF_PL" class="DX1"><button data-x="1" aria-label="Cerrar">✕</button><h3 id="GF_PLT"></h3><div id="GF_PLB"></div><div class="GA_TB"><button type="button" id="GF_PLO"></button><button type="button" id="GF_PLC">Cancelar</button></div></dialog>
</div>

<script>
(async()=>{
const $=id=>document.getElementById(id),CT=$("content"),RT=$("GF1"),MB=1048576;
const LGS=new Set(["system","system_ext","system_dlkm","product","vendor","vendor_dlkm","odm","odm_dlkm"]);
const PNS=["boot","init_boot","vendor_boot","recovery","dtbo","vbmeta","vbmeta_system","vbmeta_vendor","system","product"];
const HRM=/^(xbl|abl|sbl|tz|hyp|rpm|aop|devcfg|keymaster|preloader|lk|bootloader|persist|modemst|fsg|fsc|nvram|nvdata|efs|partition|gpt)/;
const OPN=["gsi_img","gsi_prt"];
const st=$("GF_ST"),lgE=$("GF_LG"),prT=$("GF_PRT"),prB=$("GF_PRB"),NV=$("GF_NV"),VW={};
let GONE=0,BZ=0,X1=0,SW=0,MUT=0,FB=null,V={},GSI=null,VBM=null,PRT=null,VC="ini",ZJ=null;
const setSt=s=>{st.textContent=s},SL=ms=>new Promise(r=>setTimeout(r,ms)),hx=h=>parseInt(h,16)||0;
const sz=n=>n>=1024*MB?(n/1024/MB).toFixed(2)+" GB":n>=MB?(n/MB).toFixed(1)+" MB":Math.ceil(n/1024)+" KB";
const lg=s=>{if(MUT)return;lgE.append(s+"\n");lgE.scrollTop=lgE.scrollHeight};
const opfs=()=>navigator.storage.getDirectory();
const clr=async()=>{try{const d=await opfs();for(const n of OPN)await d.removeEntry(n).catch(()=>{})}catch(e){}};
const AB1=new AbortController(),on=(o,e,f,c)=>o.addEventListener(e,f,{signal:AB1.signal,capture:!!c});
CT.addEventListener("contentUnload",()=>{GONE=1;X1=1;AB1.abort();for(const d of RT.querySelectorAll("dialog"))d.close();if(!BZ){FB?.close();clr()}},{once:true});
try{
const[{FastbootDevice,FastbootError,imageSize},{CZ1}]=await Promise.all([import("/web/js/lib/Fastboot/fastboot.mjs"),import("/web/js/lib/Atras.js")]);
if(GONE)return;

function dOpen(d,f){
const q=CZ1(()=>d.close());
const h=()=>{if(d.open)return;d.removeEventListener("close",h);q();f?.()};
d.addEventListener("close",h);
d.showModal();
}
for(const d of RT.querySelectorAll("dialog"))d.querySelector("[data-x]").addEventListener("click",()=>d.close());
$("GF_PLC").addEventListener("click",()=>$("GF_PL").close());
function ask(t,ls,ok){
if(GONE)return Promise.resolve(0);
return new Promise(r=>{
let v=0;
$("GF_PLT").textContent=t;
$("GF_PLB").replaceChildren(...ls.filter(Boolean).map(x=>{const p=document.createElement("p"),w=x[0]==="!";p.textContent=w?"⚠️ "+x.slice(1):x;if(w)p.className="GF_W";return p}));
$("GF_PLO").textContent=ok;
$("GF_PLO").onclick=()=>{v=1;$("GF_PL").close()};
dOpen($("GF_PL"),()=>r(v));
});
}

function ui(){
const c=!!FB;
for(const b of NV.children)if(b.dataset.v!=="ini")b.disabled=!c;
$("GF_D0").hidden=c;$("GF_D1").hidden=!c;
for(const b of RT.querySelectorAll("[data-w]"))b.disabled=!!BZ;
$("GF_CN").disabled=!!BZ||!navigator.usb;
$("GF_GO").disabled=!!BZ||!GSI;
}
let prL=0;
function pr(t,f){const n=Date.now();if(f&&f<1&&n-prL<150)return;prL=n;prT.textContent=t+(f==null?"":" "+Math.round(f*100)+"%");prB.style.width=(f||0)*100+"%"}
const BU=e=>{e.preventDefault();e.returnValue=""};
async function job(t,f,cn){
if(BZ){setSt("Espera que termine la tarea en curso.");return}
BZ=1;X1=0;let wk=null;
$("GF_PRX").hidden=!cn;$("GF_PRN").hidden=!!cn;pr(t);$("GF_PR").hidden=false;setSt(t);ui();
if(!cn){window.addEventListener("beforeunload",BU);wk=await navigator.wakeLock?.request("screen").catch(()=>null)}
try{setSt(await f()||"Listo.")}
catch(e){lg("! "+e.message);setSt(X1&&cn?"Cancelado.":"Error: "+e.message)}
window.removeEventListener("beforeunload",BU);wk?.release().catch(()=>{});
BZ=0;$("GF_PR").hidden=true;
if(GONE){FB?.close();clr()}
else if(FB&&!FB.device?.opened)off(st.textContent);
else ui();
}
$("GF_PRX").addEventListener("click",()=>{X1=1});
on(document,"click",e=>{if(BZ&&$("GF_PRX").hidden&&e.target.closest?.("a[href]")&&!confirm("Se esta escribiendo el telefono. Salir de esta pagina?")){e.preventDefault();e.stopImmediatePropagation()}},1);

for(const b of NV.children)VW[b.dataset.v]=$("GF_"+b.dataset.v);
function go(v,h){
if(!FB||!VW[v])v="ini";
if(h&&v!==VC)window.__HS3?.("GV",{v});
VC=v;
for(const k in VW)VW[k].hidden=k!==v;
for(const b of NV.children)b.setAttribute("aria-pressed",String(b.dataset.v===v));
if(h&&$("GF_M").getBoundingClientRect().top<0)$("GF_M").scrollIntoView({block:"start"});
}
NV.addEventListener("click",e=>{const b=e.target.closest("button");if(b&&!b.disabled)go(b.dataset.v,1)});
on(document,"contentState",e=>go(e.detail?.GV?.v||"ini"));

const US=()=>V["is-userspace"]==="yes";
const DYN=()=>US()||!!V["super-partition-name"]||hx(V["partition-size:super"])>0;
const CS=()=>(V["current-slot"]||"").replace("_","");
const AB=()=>!!CS()||+V["slot-count"]>1;
const run=c=>FB.runCommand(c);
async function rdV(){
MUT=1;
try{
let o="";
for(let i=0;;i++){
try{o=(await Promise.race([run("getvar:all"),SL(20000).then(()=>{throw new Error("El telefono no responde")})])).text;break}
catch(e){if(e instanceof FastbootError)break;if(i>3)throw e;await SL(1000);await FB.open(FB.device)}
}
V={};
for(const l of o.split("\n")){
const m=l.replace(/^\(bootloader\)\s*/,"").match(/^((?:partition-(?:size|type)|has-slot|is-logical|slot-[\w-]+):[^:]+|[^:]+):\s*(.*)$/);
if(m)V[m[1].trim()]=m[2].trim();
}
for(const k of["product","unlocked","current-slot","slot-count","is-userspace","super-partition-name","snapshot-update-status"])if(!V[k])V[k]=await FB.getVariable(k)||"";
}finally{MUT=0}
draw();
}
function draw(){
if(GONE)return;
const f=[["Modelo",V.product],["Bootloader",V.unlocked==="yes"?"🔓 Desbloqueado":V.unlocked==="no"?"🔒 Bloqueado":"No lo informa"],["Modo",US()?"Fastbootd":"Bootloader"],["Slot activo",CS().toUpperCase()||"Sin slots"],["Particiones dinamicas",DYN()?"Si":"No detectadas"],["Android",V["version-os"]],["Procesador",V["cpu-abi"]],["Treble",V["treble-enabled"]==="true"?"Si":V["treble-enabled"]==="false"?"No":""],["Bateria",V["battery-soc"]?parseInt(V["battery-soc"])+"%":""],["Version bootloader",V["version-bootloader"]],["Anti-rollback",V.anti]];
$("GF_DI").replaceChildren(...f.filter(x=>x[1]).flatMap(([a,b])=>{const t=document.createElement("dt"),d=document.createElement("dd");t.textContent=a;d.textContent=b;return[t,d]}));
$("GF_UB").hidden=V.unlocked!=="no";
$("GF_PS").hidden=!AB();if(!AB())$("GF_PS").value="";
const ns=new Set(PNS);
for(const k in V){const m=k.match(/^partition-(?:size|type):(.+)$/);if(m)ns.add(AB()?m[1].replace(/_[ab]$/,""):m[1])}
$("GF_PNL").replaceChildren(...[...ns].sort().map(n=>new Option(n)));
$("GF_SI").textContent=AB()?"El telefono arranca desde el slot activo. Cambialo solo si el otro tiene un sistema completo.":"Este telefono no usa slots A/B.";
$("GF_SL").replaceChildren(...(AB()?["a","b"]:[]).map(s=>{
const d=document.createElement("div"),sp=document.createElement("span"),b=document.createElement("b"),m=document.createElement("small"),v=k=>V["slot-"+k+":"+s]||V["slot-"+k+":_"+s];
b.textContent="Slot "+s.toUpperCase()+(s===CS()?" (activo)":"");
m.textContent=[v("successful")&&"Arranco bien: "+(v("successful")==="yes"?"si":"no"),v("unbootable")&&"Marcado como roto: "+(v("unbootable")==="yes"?"si":"no"),v("retry-count")&&"Intentos: "+v("retry-count")].filter(Boolean).join(" · ")||"Sin datos";
sp.append(b,m);d.append(sp);
if(s!==CS()){const x=document.createElement("button");x.type="button";x.dataset.w="";x.disabled=!!BZ;x.textContent="Activar";x.addEventListener("click",()=>setSlot(s));d.append(x)}
return d;
}));
ui();
}
function off(t){FB?.close();FB=null;V={};if(GONE)return;for(const d of RT.querySelectorAll("dialog"))d.close();go("ini");ui();setSt(t)}
if(navigator.usb)on(navigator.usb,"disconnect",e=>{if(!SW&&!BZ&&FB&&e.device===FB.device)off("Telefono desconectado.")});

async function reconn(){
const o=FB.device;
for(let i=0;(await FastbootDevice.paired()).includes(o);i++){if(i>40)throw new Error("El telefono no se reinicio");await SL(500)}
let d=null,no=0,op=0;
const ck=async()=>{if(!d)d=(await FastbootDevice.paired())[0]||null;return d};
for(let i=0;!await ck();i++){
if(no||GONE)throw new Error("No se volvio a conectar el telefono");
if(i===24){
op=1;
ask("Volver a conectar",["El telefono cambio de modo y el navegador necesita permiso otra vez.","Cuando la pantalla muestre Fastboot, toca el boton y elegilo de la lista."],"🔌 Elegir telefono").then(async v=>{
if(!v){if(!d)no=1;return}
try{d=await FastbootDevice.ask()}catch(e){if(!d)no=1}
});
}
await SL(500);
}
if(op&&$("GF_PL").open)$("GF_PL").close();
await SL(500);
for(let i=0;;i++){try{await FB.open(d);break}catch(e){if(i>4)throw e;await SL(1000);d=(await FastbootDevice.paired())[0]||d}}
await rdV();
}
async function mode(u){
if(US()===!!u)return;
pr(u?"Entrando a fastbootd...":"Volviendo al bootloader...");
SW=1;
try{
try{await run(u?"reboot-fastboot":"reboot-bootloader")}catch(e){if(e instanceof FastbootError)throw e}
await reconn();
}finally{SW=0}
if(US()!==!!u)throw new Error(u?"El telefono no entro en fastbootd":"El telefono no volvio al bootloader");
}
async function guard(){
if(V.unlocked==="no")throw new Error("El bootloader esta bloqueado");
if(await FB.getVariable("snapshot-update-status")==="merging")throw new Error("Hay una actualizacion de Android a medio aplicar. Inicia el telefono, espera unos minutos y proba otra vez");
}
async function hasSl(p){
const h=V["has-slot:"+p]||await FB.getVariable("has-slot:"+p);
return h?h==="yes":!!V["partition-size:"+p+"_"+(CS()||"a")];
}
async function names(p,s){
if(/_[ab]$/.test(p)||!await hasSl(p))return[p];
if(s==="ab")return[p+"_a",p+"_b"];
s=s||CS();
if(!s)throw new Error("El telefono no informa el slot activo");
return[p+"_"+s];
}
async function wr(n,b){
const lm=hx(V["partition-size:"+n]),z=await imageSize(b);
if(lm&&z>lm&&V["is-logical:"+n]!=="yes")throw new Error(n+": la imagen ("+sz(z)+") no entra en la particion ("+sz(lm)+")");
await FB.flashBlob(n,b,p=>pr("Grabando "+n,p));
lg(n+" OK");
}

const MG={boot:"ANDROID!",init_boot:"ANDROID!",recovery:"ANDROID!",vendor_boot:"VNDRBOOT",vbmeta:"AVB0",vbmeta_system:"AVB0",vbmeta_vendor:"AVB0"};
async function okImg(p,b){
const m=MG[p.replace(/_[ab]$/,"")];
return!m||(await b.slice(0,m.length).text())===m;
}
async function okSys(b){
const u=new DataView(await b.slice(0,1088).arrayBuffer());
return u.byteLength===1088&&(u.getUint32(0,true)===0xed26ff3a||u.getUint16(1080,true)===0xef53||u.getUint32(1024,true)===0xe0f5e1e2);
}
async function vbOff(b){
const u=new Uint8Array(await b.arrayBuffer());
if(u.length<256||String.fromCharCode(...u.subarray(0,4))!=="AVB0")throw new Error("El archivo vbmeta no es valido");
u[123]|=3;
return new Blob([u]);
}

async function toDisk(s,n){
const h=await(await opfs()).getFileHandle(n,{create:true}),w=await h.createWritable(),r=s.getReader();
let b=[],z=0;
try{
for(;;){
if(X1)throw new Error("Cancelado");
const{done,value}=await r.read();
if(value){b.push(value.slice());z+=value.length}
if(b.length&&(done||z>=4*MB)){await w.write(new Blob(b));b=[];z=0}
if(done)break;
}
await w.close();
}catch(e){
r.cancel(e).catch(()=>{});await w.abort().catch(()=>{});
throw e.name==="QuotaExceededError"?new Error("Falta espacio en la computadora"):e;
}
return h.getFile();
}
const zjs=()=>ZJ||(ZJ=import("https://cdn.jsdelivr.net/npm/@zip.js/zip.js@2.28.0/+esm").catch(e=>{ZJ=null;throw e}));
async function unp(f,n){
const x=(f.name.match(/\.(xz|gz)$/i)||[])[1]?.toLowerCase();
if(!x)return{b:f,n:f.name};
let g=0;
const c=f.stream().pipeThrough(new TransformStream({transform(v,k){g+=v.length;pr("Descomprimiendo "+f.name,g/f.size);k.enqueue(v)}}));
const s=x==="gz"?c.pipeThrough(new DecompressionStream("gzip")):new((await import("https://cdn.jsdelivr.net/npm/xz-decompress@0.2.3/+esm")).default.XzReadableStream)(c);
return{b:await toDisk(s,n),n:f.name.replace(/\.(xz|gz)$/i,"")};
}
async function unzip(f){
const{ZipReader,BlobReader}=await zjs(),z=new ZipReader(new BlobReader(f));
try{
const L=(await z.getEntries()).filter(e=>!e.directory&&/\.img$/i.test(e.filename)),bn=e=>e.filename.split("/").pop();
const s=L.find(e=>bn(e).toLowerCase()==="system.img")||L.filter(e=>!/^(vbmeta|boot|init_boot|vendor|product|recovery|super|userdata)/i.test(bn(e))).sort((a,b)=>b.uncompressedSize-a.uncompressedSize)[0],v=L.find(e=>bn(e).toLowerCase()==="vbmeta.img");
if(!s)throw new Error("El zip no trae una imagen de sistema .img");
const q=await navigator.storage.estimate();
if(q.quota-q.usage<s.uncompressedSize)throw new Error("Falta espacio en la computadora: se necesitan "+sz(s.uncompressedSize));
const gt=async(e,fn)=>{const t=new TransformStream();const[r]=await Promise.all([fn(t.readable),e.getData(t.writable,{onprogress:(a,b)=>pr("Extrayendo "+bn(e),a/b)})]);return r};
const b=await gt(s,r=>toDisk(r,"gsi_img"));
return{b,n:bn(s),v:v&&v.uncompressedSize<4*MB?{b:await gt(v,r=>new Response(r).blob()),n:"vbmeta.img (del zip)"}:null};
}finally{await z.close().catch(()=>{})}
}
function drawF(){
$("GF_GN").textContent=GSI?GSI.n+" ("+sz(GSI.z)+")":"Sin archivo";
$("GF_VN").textContent=VBM?VBM.n:"Sin archivo";$("GF_VX").hidden=!VBM;
$("GF_PF").textContent=PRT?PRT.n+" ("+sz(PRT.b.size)+")":"Sin archivo";
ui();
}
function useGsi(f){
if(!f)return;
return job("Preparando "+f.name+"...",async()=>{
GSI=null;if(VBM?.z)VBM=null;drawF();
const r=/\.zip$/i.test(f.name)?await unzip(f):await unp(f,"gsi_img");
if(!await okSys(r.b))throw new Error(r.n+" no parece una imagen de sistema");
GSI={b:r.b,n:r.n,z:await imageSize(r.b)};
if(r.v&&!VBM)VBM={...r.v,z:1};
drawF();
return"GSI lista: "+r.n;
},1);
}
const fil=(b,i,f)=>{$(b).addEventListener("click",()=>$(i).click());$(i).addEventListener("change",()=>{const x=$(i).files[0];$(i).value="";if(x)f(x)})};
fil("GF_GB","GF_GF",useGsi);
fil("GF_VB","GF_VF",async f=>{if(!await okImg("vbmeta",f)){setSt("Error: "+f.name+" no es un vbmeta valido");return}VBM={b:f,n:f.name};drawF();setSt("vbmeta listo: "+f.name)});
$("GF_VX").addEventListener("click",()=>{VBM=null;drawF()});
fil("GF_PB","GF_PI",f=>{
if(/\.zip$/i.test(f.name)){setSt("Error: extrae el zip y elegi la imagen de la particion");return}
job("Preparando "+f.name+"...",async()=>{PRT=null;drawF();PRT=await unp(f,"gsi_prt");
const g=PRT.n.toLowerCase().replace(/\.[^.]*$/,"");if(!$("GF_PN").value&&PNS.includes(g)){$("GF_PN").value=g;pnCh()}
drawF();return"Imagen lista: "+PRT.n},1);
});
const drp=$("GF_gsi");
for(const e of["dragover","dragleave","drop"])drp.addEventListener(e,x=>{x.preventDefault();$("GF_M").classList.toggle("dr",e==="dragover");if(e==="drop")useGsi(x.dataTransfer.files[0])});

async function room(n,z){
if(V["is-logical:"+n]!=="yes"||z<=hx(V["partition-size:"+n]))return;
const c=CS(),o=c==="a"?"b":"a",L=(c?["system_"+o,"product_"+o,"system_ext_"+o,"product_"+c]:["product"]).filter(p=>V["is-logical:"+p]==="yes"&&hx(V["partition-size:"+p])>0);
for(;;){
try{await run("resize-logical-partition:"+n+":"+z);return}
catch(e){
if(!(e instanceof FastbootError))throw e;
const p=L.shift();
if(!p)throw new Error("No hay espacio para la GSI en el telefono. Proba una mas chica");
if(!await ask("Falta espacio",["La GSI no entra. Se puede borrar "+p+" ("+sz(hx(V["partition-size:"+p]))+").",p.endsWith("_"+o)?"!Es del slot inactivo: ese slot deja de arrancar.":"!Son apps y ajustes del fabricante del sistema actual: el sistema original deja de funcionar."],"🗑️ Borrar "+p))throw new Error("Cancelado, falta espacio para la GSI");
await run("delete-logical-partition:"+p);
}
}
}
async function wipe(){
pr("Borrando datos...");
try{await run("erase:userdata")}catch(e){if(!(e instanceof FastbootError)||!US())throw e;await mode(0);await run("erase:userdata")}
for(const p of["metadata","cache"])try{await run("erase:"+p)}catch(e){if(!(e instanceof FastbootError))throw e}
}
$("GF_GO").addEventListener("click",async()=>{
if(!GSI||BZ)return;
const md=$("GF_MD").value,dy=md?md==="1":DYN(),wp=$("GF_WP").checked,ab=V["cpu-abi"]||"",bt=parseInt(V["battery-soc"]),n=GSI.n.toLowerCase();
if(!await ask("Plan de instalacion",[
"Sistema: "+GSI.n+" ("+sz(GSI.z)+") en el slot "+(CS().toUpperCase()||"unico")+".",
"Modo: "+(dy?"fastbootd":"bootloader")+".",
VBM?"vbmeta: "+VBM.n+", con la verificacion desactivada.":"!Sin vbmeta: el telefono puede no arrancar.",
wp?"!Se borran TODOS los datos del telefono.":"!No se borran los datos: si vienes de otra ROM es probable que no arranque.",
V["snapshot-update-status"]==="snapshotted"&&"!Se cancela una actualizacion de Android pendiente.",
V["treble-enabled"]==="false"&&"!El telefono dice que no es compatible con Treble.",
(/arm64/.test(ab)&&/x86|arm32|_arm_|-arm-/.test(n)||/x86/.test(ab)&&/arm/.test(n)||/armeabi/.test(ab)&&/arm64/.test(n))&&"!La GSI parece ser para otro procesador ("+ab+").",
V.unlocked!=="yes"&&"!El telefono no confirma que el bootloader este desbloqueado.",
bt<30&&"!Bateria baja: "+bt+"%."
],"⚡ Instalar"))return;
job("Instalando GSI...",async()=>{
await guard();
await mode(dy?1:0);
await guard();
if(await FB.getVariable("snapshot-update-status")==="snapshotted")await run("snapshot-update:cancel");
const[s]=await names("system"),vb=VBM?[(await names("vbmeta"))[0],await vbOff(VBM.b)]:null;
if(dy)await room(s,GSI.z);
if(vb)await wr(...vb);
await wr(s,GSI.b);
if(wp)await wipe();
pr("Reiniciando...");
await run("reboot").catch(()=>{});
off("");
return"GSI instalada. El primer inicio puede tardar varios minutos.";
});
});

const pnV=()=>$("GF_PN").value.trim();
function pnCh(){$("GF_PVL").hidden=!/^vbmeta(_[ab])?$/.test(pnV())}
$("GF_PN").addEventListener("input",pnCh);
$("GF_PG").addEventListener("click",async()=>{
const p=pnV(),s=$("GF_PS").value;
if(!/^[\w-]{1,36}$/.test(p)){setSt("Error: escribi el nombre de la particion");return}
if(!PRT){setSt("Error: elegi una imagen");return}
const vo=!$("GF_PVL").hidden&&$("GF_PV").checked,im=PRT;
if(!await ask("Flashear "+p,[
"Archivo: "+im.n+" ("+sz(im.b.size)+").",
AB()&&"Slot: "+(s==="ab"?"A y B":(s||CS()).toUpperCase())+" (si la particion usa slots).",
vo&&"Se desactiva la verificacion.",
!await okImg(p,im.b)&&"!El archivo no parece ser una imagen de "+p+".",
HRM.test(p)&&"!Particion critica: un error aca puede dejar el telefono muerto sin arreglo por USB."
],"⚡ Flashear"))return;
job("Flasheando "+p+"...",async()=>{
await guard();
const l=DYN()&&(LGS.has(p.replace(/_[ab]$/,""))||V["is-logical:"+p]==="yes"||V["is-logical:"+p+"_"+CS()]==="yes");
await mode(l?1:0);
await guard();
const L=await names(p,s),b=vo?await vbOff(im.b):im.b,z=await imageSize(b);
for(const n of L){if(l)await room(n,z);await wr(n,b)}
await rdV();
return"Listo: "+L.join(" y ")+".";
});
});
$("GF_PT").addEventListener("click",async()=>{
if(!PRT){setSt("Error: elegi una imagen de boot o recovery");return}
const im=PRT;
if(!await ask("Probar sin instalar",["Se arranca "+im.n+" una sola vez. No se graba nada en el telefono.",!await okImg("boot",im.b)&&"!El archivo no parece ser un boot ni un recovery."],"🧪 Probar"))return;
job("Enviando "+im.n+"...",async()=>{
await guard();await mode(0);
await FB.bootBlob(im.b,p=>pr("Enviando "+im.n,p));
off("");
return"El telefono esta arrancando "+im.n+".";
});
});

async function setSlot(s){
if(!await ask("Activar slot "+s.toUpperCase(),["El telefono va a arrancar desde el slot "+s.toUpperCase()+".","!Si ese slot no tiene un sistema completo no arranca. Se arregla volviendo a Fastboot y activando el slot "+CS().toUpperCase()+"."],"🔀 Activar"))return;
job("Cambiando slot...",async()=>{await guard();await run("set_active:"+s);await rdV();if(CS()!==s)throw new Error("El telefono no cambio de slot");return"Slot activo: "+s.toUpperCase()});
}

$("GF_UL").addEventListener("click",async()=>{
const c=$("GF_UC").value.trim();
if(c&&!/^[\w-]{1,48}$/.test(c)){setSt("Error: el codigo no es valido");return}
if(!await ask("Desbloquear bootloader",["!Se borran TODOS los datos del telefono.","Despues mira el telefono: suele pedir confirmar con los botones de volumen y encendido."],"🔓 Desbloquear"))return;
job("Desbloqueando, confirma en el telefono...",async()=>{
await mode(0);
let er="";
for(const x of c?["oem unlock "+c]:["flashing unlock","oem unlock"]){
try{await run(x);er="";break}catch(e){if(!(e instanceof FastbootError)){er="";break}er=e.bootloaderMessage||e.message}
}
if(er)throw new Error("El telefono rechazo el desbloqueo: "+er);
await rdV().catch(()=>{V={}});
if(V.unlocked==="yes")return"Bootloader desbloqueado.";
off("");
return"Pedido enviado. Confirma en el telefono, volve a entrar en Fastboot y toca Conectar.";
});
});

$("GF_RF").addEventListener("click",()=>job("Leyendo...",async()=>{await rdV();return"Datos actualizados."}));
$("GF_DX").addEventListener("click",()=>off("Desconectado."));
$("GF_RBB").addEventListener("click",()=>dOpen($("GF_RB")));
async function rb(r){
if(r==="bootloader"&&US()||r==="fastboot"&&!US()){await mode(r==="fastboot"?1:0);return"Modo: "+(US()?"Fastbootd":"Bootloader")+"."}
if(r==="bootloader"||r==="fastboot")return"El telefono ya esta en ese modo.";
await run("reboot"+(r?"-"+r:""));off("");return"Telefono reiniciado.";
}
for(const b of $("GF_RB").querySelectorAll("[data-r]"))b.addEventListener("click",()=>{$("GF_RB").close();job("Reiniciando...",()=>rb(b.dataset.r))});

async function cmd(s){
s=s.trim().replace(/^fastboot\s+/,"").replace(/^reboot\s+/,"reboot-").replace(/^(getvar|erase|set_active|delete-logical-partition|snapshot-update)\s+/,"$1:").replace(/^((?:create|resize)-logical-partition)\s+(\S+)\s+/,"$1:$2:");
if(!s)return;
if(/^(flash|download|upload|boot|update|flashall|-w)(?=$|[\s:])/.test(s)){lg("! Usa las secciones GSI o Particion para eso");return}
if(/^(flashing|oem)\s+(re)?lock/.test(s)){if(!await ask("Bloquear bootloader",["!Con un sistema modificado el telefono puede quedar inutilizable, sin forma de repararlo.","!Tambien borra todos los datos."],"🔒 Bloquear igual"))return}
else if(/^(erase|delete-|resize-|set_active|flashing|oem (?!device-info))/.test(s)&&!await ask("Ejecutar comando",[s,"!Puede borrar datos o dejar el telefono sin arrancar."],"Ejecutar"))return;
job("Ejecutando...",async()=>{
const m=s.match(/^reboot(?:-(\w+))?$/);
if(m)return rb(m[1]||"");
if(/^(erase|delete-|resize-|create-|set_active)/.test(s))await guard();
await run(s);
if(/^(set_active|delete-|resize-|create-|snapshot-update)/.test(s))await rdV();
return"Listo.";
});
}
for(const[t,c]of[["📋 Todo","getvar all"],["🔓 Estado","oem device-info"],["🔀 Slot","getvar current-slot"]]){const b=document.createElement("button");b.type="button";b.dataset.w="";b.textContent=t;b.addEventListener("click",()=>cmd(c));$("GF_CG").append(b)}
$("GF_CF").addEventListener("submit",e=>{e.preventDefault();if(BZ)return;const v=$("GF_CI").value;$("GF_CI").value="";cmd(v)});
$("GF_CC").addEventListener("click",()=>navigator.clipboard.writeText(lgE.textContent).then(()=>setSt("Registro copiado."),()=>setSt("Error: no se pudo copiar")));

$("GF_CN").addEventListener("click",async()=>{
if(BZ)return;
let d;
try{const L=await FastbootDevice.paired();d=L.length===1?L[0]:await FastbootDevice.ask()}
catch(e){setSt(e.name==="NotFoundError"?"No elegiste ningun telefono.":"Error: "+e.message);return}
job("Conectando...",async()=>{
FB=new FastbootDevice(lg);
try{await FB.open(d);await rdV()}
catch(e){off("");throw/access|claim/i.test(e.message)?new Error("Otro programa esta usando el telefono. Cerralo y volve a intentar"):e}
return"Conectado: "+(V.product||"telefono")+(V.unlocked==="no"?". Bootloader bloqueado.":"");
});
});
await clr();
ui();
setSt(navigator.usb?"Listo para conectar.":"Este navegador no tiene WebUSB: usa Chrome o Edge.");
}catch(e){setSt("Error al iniciar: "+e.message);console.error(e)}
})();
</script>
