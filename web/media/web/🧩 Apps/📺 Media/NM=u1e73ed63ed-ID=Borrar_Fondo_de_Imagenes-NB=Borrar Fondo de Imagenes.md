<div class="BF1" id="BF1">
<style>
.BF1{text-align:left;color:var(--RD_F)}
.BF1 [hidden]{display:none!important}
.BF_H{margin:0 0 10px;text-align:center}
.BF_AV{max-width:640px;margin:0 auto 12px;padding:8px 12px;border-radius:12px;border:1px solid var(--RD_L);background:rgba(var(--W1),.06);color:var(--RD_F2);font-size:.88rem;text-align:center}
.BF_AV a{color:var(--RD_A);font-weight:600}
.BF_L{display:grid;grid-template-columns:minmax(0,1fr);gap:12px}
.BF_ST{min-width:0}
.BF_DZ{display:flex;flex-direction:column;align-items:center;justify-content:center;gap:6px;min-height:260px;padding:20px;text-align:center}
.BF_DZ b{font-size:2.8rem;font-weight:400;line-height:1.2}
.BF_DZ small{color:var(--RD_MF)}
.BF_IM{position:relative;display:flex;align-items:center;justify-content:center;min-height:220px;padding:8px;border-radius:16px;border:1px solid var(--RD_L);background:rgba(var(--W1),.04)}
.BF_RW{position:relative;line-height:0;max-width:100%}
.BF_RW img{display:block;max-width:100%;max-height:min(62vh,640px);border-radius:8px}
#BF_IR{position:absolute;inset:0;width:100%;height:100%;object-fit:contain;background:repeating-conic-gradient(#888 0 25%,#bbb 0 50%) 0 0/16px 16px;clip-path:inset(0 0 0 var(--c,0%))}
.BF_RW.cr #BF_IO{display:none}
.BF_RW.cr #BF_IR{position:static;width:auto;height:auto;clip-path:none}
#BF_LN{display:none;position:absolute;top:0;bottom:0;left:var(--c,0%);width:2px;margin-left:-1px;background:#fff;box-shadow:0 0 6px rgba(0,0,0,.8);pointer-events:none}
.BF_RW.cp #BF_LN{display:block}
.BF_BZ{position:absolute;inset:0;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:10px;padding:16px;border-radius:16px;background:rgba(0,0,0,.5);color:#fff;text-align:center;font-size:.9rem}
.BF_BZ img{width:64px;height:64px}
.BF_BZ .PB1{width:min(260px,80%)}
.BF_CP{display:flex;align-items:center;gap:8px;margin:8px 4px 0;color:var(--RD_MF);font-size:.82rem}
.BF_CP input{flex:1}
.BF_MS{margin:6px 4px;min-height:1.2em;color:var(--RD_MF);font-size:.82rem;word-break:break-word}
.BF_AC{display:flex;flex-wrap:wrap;gap:8px}
.BF_TL{display:flex;gap:8px;overflow-x:auto;padding:2px 2px 6px;scrollbar-width:thin}
.BF_TL>button,.BF_TL>label{flex:none;position:relative;width:72px;height:72px;padding:0;border-radius:12px;overflow:hidden}
.BF_TL>button img{display:block;width:100%;height:100%;object-fit:cover;background:repeating-conic-gradient(#888 0 25%,#bbb 0 50%) 0 0/12px 12px}
.BF_TL>button[data-s]::after{content:attr(data-s);position:absolute;right:4px;bottom:4px;font-size:1rem;line-height:1;filter:drop-shadow(0 0 2px #000)}
.BF_TL>label{display:flex;align-items:center;justify-content:center;font-size:1.6rem;cursor:pointer}
.BF_OP{min-width:0;padding:12px;border-radius:16px;border:1px solid var(--RD_L);background:var(--RD_C)}
.BF_OP h3{margin:14px 0 6px;font-size:.9rem;color:var(--RD_F)}
.BF_OP h3:first-child{margin-top:0}
.BF_MD{display:grid;gap:6px}
.BF_MD>button{display:grid;grid-template-columns:1fr auto;gap:2px 8px;align-items:center;width:100%;min-height:0;padding:8px 10px;border-radius:12px;text-align:left}
.BF_MD b{font-weight:600}
.BF_MD i{font-style:normal;color:var(--RD_MF);font-size:.72rem;white-space:nowrap}
.BF_MD small{grid-column:1/-1;color:var(--RD_MF);font-size:.75rem;line-height:1.35}
.BF_MD>button:disabled{opacity:.5;cursor:default}
.BF_SG{display:flex;flex-wrap:wrap;gap:6px}
.BF_SG>button{flex:1 1 auto;min-height:0;padding:6px 8px;border-radius:10px;font-size:.82rem}
.BF_RG{display:grid;grid-template-columns:1fr auto;gap:2px 8px;align-items:center;margin:10px 0 0;color:var(--RD_F2);font-size:.82rem}
.BF_RG input{grid-column:1/-1;width:100%;margin:0}
.BF_RG span{color:var(--RD_MF)}
.BF_CK{display:flex;align-items:center;gap:8px;margin:10px 0 0;color:var(--RD_F2);font-size:.85rem}
.BF_OP details{margin:14px 0 0}
.BF_OP details label{display:flex;align-items:center;justify-content:space-between;gap:8px;margin:6px 0;font-size:.82rem}
.BF_OP select{max-width:62%;padding:4px 6px;border-radius:8px;border:1px solid var(--RD_L);background:var(--RD_FL);color:var(--RD_F);font-family:inherit}
.BF_IN{margin:6px 0;color:var(--RD_MF);font-size:.75rem;line-height:1.5}
.BF_IN a{color:inherit}
.BF_GL>div{display:flex;align-items:center;justify-content:space-between;gap:6px;padding:3px 0;font-size:.8rem}
.BF_GL button{min-height:0;padding:2px 8px}
@media(orientation:landscape) and (min-width:700px){
.BF_L{grid-template-columns:84px minmax(0,1fr) clamp(240px,27%,300px);align-items:start}
.BF_L.e{grid-template-columns:minmax(0,1fr) clamp(240px,27%,300px)}
.BF_TL{grid-column:1;grid-row:1;flex-direction:column;overflow-x:hidden;overflow-y:auto;max-height:calc(100vh - 120px)}
.BF_ST{grid-column:2;grid-row:1}
.BF_OP{grid-column:3;grid-row:1}
.BF_L.e .BF_ST{grid-column:1}
.BF_L.e .BF_OP{grid-column:2}
.BF_RW img{max-height:max(220px,calc(100vh - 240px))}
}
@media(orientation:landscape) and (min-width:700px){body:has(#BF1) .content{max-width:max(800px,min(1280px,calc(100vw - 48px)))}}
@media(orientation:landscape) and (min-width:700px){body:has(#BF1) .markdown-content{max-width:none}}
</style>
<h2 class="NB_TT BF_H">✂️ Borrar Fondo</h2>
<p class="BF_AV" id="BF_AV" hidden></p>
<div class="BF_L e" id="BF_L">
<div class="BF_ST">
<label class="DZ1 BF_DZ" id="BF_DZ"><b>🖼️</b>Toca, arrastra o pega fotos<small>Se procesan en tu equipo, sin subirlas</small><input type="file" id="BF_FI" accept="image/*" multiple hidden></label>
<div id="BF_VW" hidden>
<div class="BF_IM"><div class="BF_RW" id="BF_RW"><img id="BF_IO" alt="Original"><img id="BF_IR" alt="Sin fondo" hidden><i id="BF_LN"></i></div>
<div class="BF_BZ" id="BF_BZ" hidden><img id="BF_WI" alt=""><span id="BF_BT"></span><div class="PB1" id="BF_PB" hidden><i></i></div></div></div>
<label class="BF_CP" id="BF_CPL" hidden>👁️ Comparar<input type="range" id="BF_CP" min="0" max="100" value="0"></label>
<p class="BF_MS" id="BF_MS" role="status"></p>
<div class="BF_AC"><button type="button" id="BF_DL">⬇️ Descargar</button><button type="button" id="BF_SH">📤 Compartir</button><button type="button" id="BF_RP" title="Procesar de nuevo">🔄</button><button type="button" id="BF_XX" title="Quitar foto">✖️</button><button type="button" id="BF_DA">⬇️ Todas</button><button type="button" id="BF_SA">📤 Todas</button></div>
</div>
</div>
<div class="BF_TL" id="BF_TL" hidden><label class="DZ1" title="Agregar fotos">➕<input type="file" id="BF_FI2" accept="image/*" multiple hidden></label></div>
<div class="BF_OP">
<h3>🧠 Modelo</h3>
<div class="BF_MD" id="BF_MD"></div>
<h3>🎨 Fondo</h3>
<div class="BF_SG" id="BF_BG"><button type="button" data-v="t">Transparente</button><button type="button" data-v="c">Color</button><button type="button" data-v="b">Desenfocado</button></div>
<label class="BF_RG" id="BF_CLL" hidden>Color<input type="color" id="BF_CL" value="#ffffff"></label>
<label class="BF_RG">Suavizar borde<span id="BF_SVV">0 px</span><input type="range" id="BF_SV" min="0" max="10" value="0"></label>
<label class="BF_RG">Corte duro<span id="BF_UV">No</span><input type="range" id="BF_U" min="0" max="95" step="5" value="0"></label>
<label class="BF_CK"><input type="checkbox" id="BF_RC">Recortar al objeto</label>
<h3>💾 Guardar como</h3>
<div class="BF_SG" id="BF_F"><button type="button" data-v="image/png">PNG</button><button type="button" data-v="image/webp">WebP</button><button type="button" data-v="image/jpeg">JPG</button></div>
<label class="BF_RG" id="BF_QL" hidden>Calidad<span id="BF_QV">90</span><input type="range" id="BF_Q" min="40" max="100" value="90"></label>
<p class="BF_IN" id="BF_JN" hidden>JPG no tiene transparencia: sale con fondo blanco.</p>
<details id="BF_AD"><summary>⚙️ Avanzado</summary>
<label>Motor<select id="BF_DV"></select></label>
<label>Precision<select id="BF_D"></select></label>
<label>Tamano maximo<select id="BF_MX"><option value="1024">1024 px</option><option value="2048">2048 px</option><option value="4096">4096 px</option><option value="0">Original</option></select></label>
<p class="BF_IN" id="BF_MI"></p>
<p class="BF_IN" id="BF_EQ"></p>
<p class="BF_IN"><b>Modelos guardados</b></p>
<div class="BF_GL" id="BF_GL"></div>
</details>
</div>
</div>

<script>
(function(){
const $=i=>document.getElementById(i),ID='Borrar_Fondo_de_Imagenes',WA=window.__CFG?.waitAnim||'';
const BF_M=[
['onnx-community/ormbg-ONNX','ormbg','Apache-2.0','Rapido y bueno para casi todo.',{q8:42,fp16:84,fp32:168},'model.onnx','model.onnx',1],
['onnx-community/BiRefNet_lite-ONNX','BiRefNet lite','MIT','Bordes mas finos. Mas lento.',{fp16:109,fp32:214},'model.onnx','model_fp16.onnx',7],
['onnx-community/BEN2-ONNX','BEN2','MIT','Muy bueno con pelo y bordes finos.',{fp16:209},'model_fp16.onnx','model_fp16.onnx',3],
['onnx-community/MVANet-ONNX','MVANet','MIT','Detalles finos como rejas o ramas.',{q4f16:81,q8:135,fp16:202,fp32:402},'model.onnx','model_fp16.onnx',3],
['onnx-community/BiRefNet-ONNX','BiRefNet','MIT','La mejor calidad. Pesado: mejor en PC.',{fp16:467,fp32:928},'model_fp16.onnx','model_fp16.onnx',8],
['onnx-community/BiRefNet-portrait-ONNX','BiRefNet Retratos','MIT','Personas con la calidad de BiRefNet. Pesado: mejor en PC.',{fp16:467,fp32:928},'model_fp16.onnx','model_fp16.onnx',8],
['Xenova/modnet','MODNet','Apache-2.0','Solo personas. El mas liviano.',{q8:6,fp16:12,fp32:25},'model.onnx','model.onnx',1]
];
const BF_FD={'model.onnx':'fp32','model_fp16.onnx':'fp16','model_quantized.onnx':'q8'};
const BF_SRC=`import{pipeline,RawImage}from'https://cdn.jsdelivr.net/npm/@huggingface/transformers@4.3.2/+esm';
let S=null,K='';
self.onmessage=async e=>{const{id,m,d,dv,w,h,px}=e.data;
try{const k=m+'|'+d+'|'+dv;
if(K!==k){K='';const o=S;S=null;try{await o?.dispose()}catch{}
S=await pipeline('image-segmentation',m,{dtype:d,device:dv,progress_callback:p=>{if(p.status==='progress'&&p.total)self.postMessage({id,t:'p',f:p.file,l:p.loaded,n:p.total})}});K=k}
self.postMessage({id,t:'r'});
const t=performance.now(),[o]=await S(new RawImage(new Uint8ClampedArray(px),w,h,4)),a=new Uint8Array(o.mask.data);
self.postMessage({id,t:'ok',a,ms:performance.now()-t},[a.buffer]);
}catch(x){self.postMessage({id,t:'er',m:String(x&&x.message||x)})}};`;
let I0,BF_W=null,BF_Q=Promise.resolve(),BF_N=0,BF_GA=false,BF_F16=false,BF_C=[],BF_SL=null,BF_S=null,BF_SC=null,BF_X0=false,BF_PR={},BF_MO='',BF_BV='t',BF_FV='image/png',BF_GP;
const BF_H={},BF_PN=e=>{const f=[...(e.clipboardData?.files||[])];if(f.length){e.preventDefault();BF_F(f)}};
try{BF_PR=JSON.parse(localStorage.getItem('bf'))||{}}catch{}
const BF_SZ=n=>n<1048576?Math.round(n/1024)+' KB':(n/1048576).toFixed(n<1e8?1:0).replace('.',',')+' MB';
const BF_MD=()=>BF_M.find(m=>m[0]===BF_MO)||BF_M[0];
const BF_NV=()=>I0.n==='py'&&!BF_X0&&['auto','app'].includes($('BF_DV').value);
const BF_WK=m=>m[0]==='apple'?I0.n==='vs':/ormbg|modnet/.test(m[0])?true:/MVANet/.test(m[0])?BF_GA:/BEN2/.test(m[0])?BF_GA&&BF_F16:false;
const BF_RM=m=>I0.pc||m[7]*2<=(navigator.deviceMemory||4),BF_NM=m=>BF_NV()&&BF_RM(m);
const BF_OK=m=>m[0]==='apple'?I0.n==='vs':BF_NM(m)||BF_WK(m);
const BF_WHY=m=>I0.n==='py'&&!BF_RM(m)?'Falta memoria':I0.a==='i'?'Solo en la app':I0.a==='a'?'Actualiza la app':'No anda en este equipo';
const BF_RD=(d,g)=>g?(BF_F16&&d.fp16?'fp16':d.fp32?'fp32':Object.keys(d)[0]):(d.q8?'q8':d.fp32?'fp32':Object.keys(d)[0]);
const BF_EN=m=>m[0]==='apple'?'vs':BF_NM(m)?'app':$('BF_DV').value==='wasm'||!BF_GA||/BEN2/.test(m[0])&&!BF_F16?'wasm':'webgpu';
const BF_DP=m=>{const e=BF_EN(m),v=$('BF_D').value;return m===BF_MD()&&v in m[4]?v:BF_RD(m[4],e==='webgpu')};
const BF_MB=m=>{if(m[0]==='apple')return'Sin descarga';const e=BF_EN(m);return(e==='app'?m[4][BF_FD[I0.w?m[6]:m[5]]]:m[4][BF_DP(m)])+' MB'};
function BF_SV(){try{localStorage.setItem('bf',JSON.stringify({m:BF_MO,dv:$('BF_DV').value,d:$('BF_D').value,mx:$('BF_MX').value,bg:BF_BV,cl:$('BF_CL').value,u:$('BF_U').value,sv:$('BF_SV').value,rc:$('BF_RC').checked,f:BF_FV,q:$('BF_Q').value}))}catch{}}
function BF_DO(){
  const s=$('BF_DV'),v=s.value||BF_PR.dv||'auto',o=[['auto','Auto']];
  if(I0.n==='py'&&!BF_X0)o.push(['app','App']);
  if(BF_GA)o.push(['webgpu','Web: placa de video']);
  o.push(['wasm','Web: procesador']);
  s.replaceChildren(...o.map(([k,t])=>new Option(t,k)));
  s.value=o.some(x=>x[0]===v)?v:'auto';
}
function BF_ML(){
  if(!BF_OK(BF_MD()))BF_MO=(BF_M.find(BF_OK)||BF_M[0])[0];
  $('BF_MD').replaceChildren(...BF_M.map(m=>{
    const b=document.createElement('button'),n=document.createElement('b'),t=document.createElement('i'),s=document.createElement('small'),ok=BF_OK(m);
    b.type='button';n.textContent=m[1];s.textContent=m[3];t.textContent=ok?BF_MB(m):BF_WHY(m);
    b.append(n,t,s);b.disabled=!ok;b.setAttribute('aria-pressed',m[0]===BF_MO);
    b.onclick=()=>{if(BF_MO===m[0])return;BF_MO=m[0];BF_DS();BF_ML();BF_SV();BF_RE()};
    return b;
  }));
}
function BF_DS(){
  const m=BF_MD(),e=BF_EN(m),d=m[4],s=$('BF_D'),v=s.value&&s.value in d?s.value:BF_PR.d in d?BF_PR.d:BF_RD(d,e==='webgpu');
  s.replaceChildren(...(m[0]==='apple'?[new Option('Automatica','')]:Object.keys(d).map(k=>new Option(`${k} · ${d[k]} MB`,k,k===v,k===v))));
  s.disabled=e==='app'||e==='vs';
  const i=$('BF_MI');
  if(m[0]==='apple'){i.textContent='Recorte de objetos del sistema de tu iPhone (iOS 17 o mas).';return}
  const a=document.createElement('a');a.href='https://huggingface.co/'+m[0];a.target='_blank';a.rel='noopener';a.textContent='ver modelo';
  i.replaceChildren(`${m[1]}: licencia ${m[2]} · `,a);
}
function BF_EQ(){
  const n=navigator;
  $('BF_EQ').textContent=`Tu equipo: ${I0.n==='py'&&!BF_X0?'motor de la app':I0.n==='vs'?'motor de Apple':'sin motor de la app'} · WebGPU ${BF_GA?'si'+(BF_F16?' (fp16)':''):'no'} · ${n.hardwareConcurrency||'?'} nucleos${n.deviceMemory?' · RAM ~'+n.deviceMemory+' GB':''}.`;
}
function BF_UI(){
  const u=+$('BF_U').value;
  $('BF_UV').textContent=u?u+'%':'No';$('BF_SVV').textContent=$('BF_SV').value+' px';$('BF_QV').textContent=$('BF_Q').value;
  $('BF_CLL').hidden=BF_BV!=='c';$('BF_QL').hidden=BF_FV==='image/png';$('BF_JN').hidden=BF_FV!=='image/jpeg'||BF_BV!=='t';
  for(const[g,v]of[['BF_BG',BF_BV],['BF_F',BF_FV]])for(const b of $(g).children)b.setAttribute('aria-pressed',b.dataset.v===v);
}
function BF_W1(){
  if(!BF_W){BF_W=new Worker(URL.createObjectURL(new Blob([BF_SRC],{type:'text/javascript'})),{type:'module'});BF_W.onmessage=e=>BF_H[e.data.id]?.(e.data)}
  return BF_W;
}
function BF_RN(c,m,d,dv,st){
  const id=++BF_N,pr={},px=c.x.getImageData(0,0,c.w,c.h).data.buffer;
  return new Promise((ok,er)=>{
    BF_H[id]=r=>{
      if(r.t==='p'){pr[r.f]=[r.l,r.n];let l=0,t=0;for(const k in pr){l+=pr[k][0];t+=pr[k][1]}st(`Bajando modelo ${Math.round(l/t*100)}% (${BF_SZ(t)}, una sola vez)`,l/t)}
      else if(r.t==='r')st('Quitando fondo...');
      else{delete BF_H[id];r.t==='ok'?ok(r):er(new Error(r.m))}
    };
    BF_W1().postMessage({id,m,d,dv,w:c.w,h:c.h,px},[px]);
  });
}
const BF_B64=b=>new Promise(r=>{const f=new FileReader();f.onload=()=>r(f.result.slice(f.result.indexOf(',')+1));f.readAsDataURL(new Blob([b]))});
async function BF_UP(o,w,h,W,H){
  const a=new Uint8Array(await(await fetch('data:application/octet-stream;base64,'+o)).arrayBuffer()),id=new ImageData(w,h),D=id.data;
  for(let i=0;i<a.length;i++){const j=i*4;D[j]=D[j+1]=D[j+2]=a[i];D[j+3]=255}
  const s=document.createElement('canvas');s.width=w;s.height=h;s.getContext('2d').putImageData(id,0,0);
  const t=document.createElement('canvas');t.width=W;t.height=H;
  const x=t.getContext('2d',{willReadFrequently:true});x.imageSmoothingQuality='high';x.drawImage(s,0,0,W,H);
  const E=x.getImageData(0,0,W,H).data,r=new Uint8Array(W*H);
  for(let i=0;i<r.length;i++)r[i]=E[i*4];
  s.width=t.width=0;
  return r;
}
function BF_SX(){if(BF_S){try{BF_S.s.cerrar()}catch{}BF_S=null}}
async function BF_AP(c,m,st){
  try{
    if(!BF_S||BF_S.k!==m[0]){
      BF_SX();st('Preparando motor...');
      const k=m[0],s=await window.IA1(ID,'ia',{m:k,c:m[5],g:m[6]},o=>{
        if(o.d){const[n,l,t]=o.d;if(t&&t<1048576)return;BF_SC?.(t?`${n} ${Math.round(l/t*100)}% (${BF_SZ(t)}, una sola vez)`:n,t?l/t:null)}
        else if(o.p&&BF_S)BF_S.p=o.p;
      });
      BF_S={k,s,r:s.listo};
    }
    BF_SC=st;
    const o=await BF_S.r;
    if(o.e)throw new Error(o.e);
    if(!BF_S.p)BF_S.p=o.p;
    const[W,H]=o.s,t=document.createElement('canvas');
    st('Quitando fondo...');
    t.width=W;t.height=H;
    const x=t.getContext('2d',{willReadFrequently:true});x.imageSmoothingQuality='high';x.drawImage(c.cv,0,0,W,H);
    const D=x.getImageData(0,0,W,H).data,R=new Uint8Array(W*H*3);
    for(let i=0,j=0;i<D.length;i+=4,j+=3){R[j]=D[i];R[j+1]=D[i+1];R[j+2]=D[i+2]}
    t.width=0;
    const q=await BF_S.s.pedir({i:await BF_B64(R)});
    if(q.e)throw new Error(q.e);
    return{a:await BF_UP(q.o,q.w,q.h,c.w,c.h),ms:q.ms,e:'App, '+(BF_S.p==='gpu'?'placa de video':'procesador')};
  }catch(e){BF_SX();throw e}
}
async function BF_VS(c,st){
  st('Quitando fondo...');
  const k=Math.min(1,1536/Math.max(c.w,c.h)),W=Math.round(c.w*k),H=Math.round(c.h*k),t=document.createElement('canvas');
  t.width=W;t.height=H;t.getContext('2d').drawImage(c.cv,0,0,W,H);
  const b=await new Promise(r=>t.toBlob(r,'image/jpeg',.92));t.width=0;
  const T=performance.now(),q=await window.IA2(await BF_B64(b));
  if(q.e)throw new Error(q.e);
  return{a:await BF_UP(q.o,q.w,q.h,c.w,c.h),ms:performance.now()-T,e:'Apple'};
}
function BF_P1(c){
  const g=++c.q;
  c.s='q';c.m='En espera...';c.pr=null;BF_TH(c);BF_VW();
  BF_Q=BF_Q.then(async()=>{
    await BF_GP;
    if(!BF_C.includes(c)||g!==c.q)return;
    const st=(t,p)=>{if(g!==c.q)return;c.m=t;c.pr=p==null?null:p;if(c===BF_SL)BF_VW()},m=BF_MD();
    c.s='p';st('Leyendo imagen...');
    try{
      const mx=+$('BF_MX').value;
      if(!c.cv||c.mx!==mx){
        const bm=await createImageBitmap(c.f),k=mx?Math.min(1,mx/Math.max(bm.width,bm.height)):1;
        if(c.cv)c.cv.width=0;
        c.w=Math.max(1,Math.round(bm.width*k));c.h=Math.max(1,Math.round(bm.height*k));
        c.cv=document.createElement('canvas');c.cv.width=c.w;c.cv.height=c.h;
        c.x=c.cv.getContext('2d',{willReadFrequently:true});c.x.drawImage(bm,0,0,c.w,c.h);bm.close();c.mx=mx;
      }
    }catch{c.s='er';st('Error Imagen (formato no soportado)');BF_TH(c);return}
    let en=BF_EN(m),r=null;
    try{
      if(en==='app'){
        try{r=await BF_AP(c,m,st)}
        catch(e){
          if(!/sin motor/.test(e.message)||$('BF_DV').value!=='auto')throw e;
          BF_X0=true;BF_DO();BF_ML();BF_DS();BF_EQ();
          if(!BF_WK(m))throw new Error('este modelo no anda en este equipo');
          en=BF_EN(m);
        }
      }
      else if(en==='vs')r=await BF_VS(c,st);
      if(!r){
        const au=$('BF_DV').value==='auto';let d=BF_DP(m);
        st('Preparando modelo...');
        try{r=await BF_RN(c,m[0],d,en,st)}
        catch(e){if(!au||en!=='webgpu')throw e;en='wasm';d=BF_RD(m[4],0);st('La placa de video fallo, probando con el procesador...');r=await BF_RN(c,m[0],d,en,st)}
        r.e=`Web, ${en==='webgpu'?'placa de video':'procesador'} ${d}`;
      }
    }catch(e){if(g===c.q){c.s='er';{const t=String(e&&e.message||e);st(/out of memory|bad_alloc|memory access/i.test(t)?'Falta memoria en este equipo para este modelo':'Error Modelo '+t.slice(0,160))};BF_TH(c)}return}
    if(g!==c.q||!BF_C.includes(c))return;
    c.a=r.a;c.i=`${m[1]} · ${r.e} · ${(r.ms/1000).toFixed(1).replace('.',',')} s`;c.s='ok';
    await BF_R1(c);
  });
}
async function BF_R1(c){
  if(!c.a||c.s!=='ok')return;
  const g=++c.g,q=c.q,w=c.w,h=c.h,u=Math.round(+$('BF_U').value*2.55),sv=+$('BF_SV').value,bg=BF_BV,ty=BF_FV,rc=$('BF_RC').checked;
  const id=new ImageData(w,h),D=id.data,A=c.a;
  for(let i=0;i<A.length;i++)D[i*4+3]=u?(A[i]>=u?255:0):A[i];
  let x0=0,y0=0,cw=w,ch=h;
  if(rc){
    const t=u||128;let a=w,b=h,e=-1,f=-1;
    for(let y=0;y<h;y++)for(let x=0;x<w;x++)if(A[y*w+x]>=t){if(x<a)a=x;if(x>e)e=x;if(y<b)b=y;if(y>f)f=y}
    if(e>=0){const p=Math.round(Math.max(e-a,f-b)*.02)+sv*2;x0=Math.max(0,a-p);y0=Math.max(0,b-p);cw=Math.min(w,e+p+1)-x0;ch=Math.min(h,f+p+1)-y0}
  }
  const mk=document.createElement('canvas');mk.width=w;mk.height=h;mk.getContext('2d').putImageData(id,0,0);
  const o=document.createElement('canvas');o.width=cw;o.height=ch;
  const x=o.getContext('2d');
  if(sv)x.filter=`blur(${sv}px)`;
  x.drawImage(mk,-x0,-y0);x.filter='none';
  x.globalCompositeOperation='source-in';x.drawImage(c.cv,-x0,-y0);
  x.globalCompositeOperation='destination-over';
  if(bg==='b'){x.filter=`blur(${Math.max(4,Math.round(Math.max(w,h)/80))}px)`;x.drawImage(c.cv,-x0,-y0);x.filter='none';x.drawImage(c.cv,-x0,-y0)}
  else if(bg==='c'||ty==='image/jpeg'){x.fillStyle=bg==='c'?$('BF_CL').value:'#ffffff';x.fillRect(0,0,cw,ch)}
  const b=await new Promise(r=>o.toBlob(r,ty,+$('BF_Q').value/100));
  o.width=o.height=mk.width=mk.height=0;
  if(g!==c.g||q!==c.q||!b||!BF_C.includes(c))return;
  if(c.ru)URL.revokeObjectURL(c.ru);
  c.ru=URL.createObjectURL(b);c.b=b;c.cr=cw!==w||ch!==h;
  c.nm=c.f.name.replace(/\.[^.]+$/,'')+'-sin-fondo.'+(ty==='image/jpeg'?'jpg':ty.split('/')[1]);
  c.m=`${c.i} · ${cw}x${ch} · ${BF_SZ(b.size)}`;
  BF_TH(c);if(c===BF_SL)BF_VW();
}
async function BF_RA(){BF_SV();BF_UI();for(const c of BF_C)await BF_R1(c)}
function BF_RE(){BF_SV();BF_SX();BF_C.forEach(BF_P1)}
function BF_TH(c){
  const b=c.th;if(!b)return;
  const s=c.s==='q'||c.s==='p'?'⏳':c.s==='er'?'⚠️':'';
  s?b.dataset.s=s:delete b.dataset.s;
  const u=c.s==='ok'&&c.ru||c.fu;if(b.firstChild.src!==u)b.firstChild.src=u;
  b.setAttribute('aria-pressed',c===BF_SL);
}
function BF_VW(){
  const c=BF_SL,e=!c;
  $('BF_DZ').hidden=!e;$('BF_VW').hidden=e;$('BF_TL').hidden=e;$('BF_L').classList.toggle('e',e);
  if(e)return;
  const io=$('BF_IO'),ir=$('BF_IR'),ok=c.s==='ok'&&!!c.ru,bz=c.s==='q'||c.s==='p';
  if(io.dataset.u!==c.fu){io.src=c.fu;io.dataset.u=c.fu}
  ir.hidden=!ok;if(ok&&ir.dataset.u!==c.ru){ir.src=c.ru;ir.dataset.u=c.ru}
  $('BF_RW').classList.toggle('cr',ok&&c.cr);
  $('BF_CPL').hidden=!ok||c.cr;
  $('BF_BZ').hidden=!bz;$('BF_BT').textContent=c.m||'';
  $('BF_PB').hidden=c.pr==null;$('BF_PB').firstChild.style.width=Math.round((c.pr||0)*100)+'%';
  $('BF_MS').textContent=bz?'':c.m||'';
  $('BF_DL').disabled=!ok;$('BF_SH').disabled=!ok;$('BF_SH').hidden=!navigator.share;
  $('BF_DA').hidden=BF_C.length<2;$('BF_SA').hidden=BF_C.length<2||!navigator.share;
}
function BF_SE(c){
  BF_SL=c;$('BF_CP').value=0;$('BF_RW').style.setProperty('--c','0%');$('BF_RW').classList.remove('cp');
  BF_C.forEach(BF_TH);BF_VW();
}
function BF_DL(c){const a=document.createElement('a');a.href=c.ru;a.download=c.nm;a.click()}
function BF_SH(l){const f=l.filter(c=>c.b).map(c=>new File([c.b],c.nm,{type:c.b.type}));if(f.length&&navigator.canShare?.({files:f}))navigator.share({files:f}).catch(()=>{})}
function BF_X(c){
  const i=BF_C.indexOf(c);
  BF_C=BF_C.filter(k=>k!==c);c.g++;c.q++;
  if(c.cv)c.cv.width=0;
  URL.revokeObjectURL(c.fu);if(c.ru)URL.revokeObjectURL(c.ru);
  c.th.remove();
  BF_SE(BF_C[Math.min(i,BF_C.length-1)]||null);
}
function BF_A1(f){
  const c={f,fu:URL.createObjectURL(f),g:0,q:0,s:'q',m:''},b=document.createElement('button'),im=document.createElement('img');
  b.type='button';b.title=f.name;im.alt='';b.append(im);b.onclick=()=>BF_SE(c);c.th=b;
  $('BF_TL').insertBefore(b,$('BF_TL').lastElementChild);
  BF_C.push(c);
  return c;
}
function BF_F(fl){
  let p=null;
  for(const f of fl)if(/^image\//.test(f.type)||/\.(jpe?g|png|webp|avif|gif|bmp|heic)$/i.test(f.name)){const c=BF_A1(f);p=p||c;BF_P1(c)}
  if(p)BF_SE(p);
}
async function BF_GL(){
  const l=$('BF_GL'),R=[],nm=k=>BF_M.find(m=>m[0]===k)?.[1]||k;
  l.textContent='Calculando...';
  const DR=async()=>{
    l.textContent=R.length?'':'Ningun modelo guardado.';
    for(const[n,z,f]of R){const d=document.createElement('div'),s=document.createElement('span'),b=document.createElement('button');s.textContent=`${n} · ${BF_SZ(z)}`;b.type='button';b.textContent='🗑️';b.title='Borrar';b.onclick=async()=>{b.disabled=true;await f();BF_GL()};d.append(s,b);l.append(d)}
  };
  if(I0.n==='py'&&!BF_X0)try{
    const s=await window.IA1(ID,'ia',{l:1}),o=await s.listo;s.cerrar();
    for(const[k,z]of o.l||[])R.push([k?nm(k)+' (app)':'Motor de la app',z,async()=>{BF_SX();const t=await window.IA1(ID,'ia',{x:k});await t.listo.catch(()=>{});t.cerrar()}]);
  }catch{}
  try{
    const ca=await caches.open('transformers-cache'),T={};
    for(const q of await ca.keys()){
      const m=BF_M.find(k=>q.url.includes('/'+k[0]+'/'));if(!m)continue;
      const r=await ca.match(q),t=T[m[0]]??={n:m[1]+' (web)',s:0,q:[]};
      t.s+=+r?.headers.get('content-length')||(r?(await r.blob()).size:0);t.q.push(q);
    }
    for(const t of Object.values(T))R.push([t.n,t.s,async()=>{for(const q of t.q)await ca.delete(q)}]);
  }catch{}
  DR();
}
function BF_I1(){
  if(I0.n==='vs')BF_M.unshift(['apple','Apple','Sistema','El de tu iPhone: rapido y sin descargar nada.',{}]);
  const p=BF_PR;
  BF_MO=p.m||(I0.n==='vs'?'apple':BF_M[0][0]);
  if(['t','c','b'].includes(p.bg))BF_BV=p.bg;
  if(['image/png','image/webp','image/jpeg'].includes(p.f))BF_FV=p.f;
  for(const[k,i]of[['cl','BF_CL'],['u','BF_U'],['sv','BF_SV'],['q','BF_Q']])if(p[k]!=null)$(i).value=p[k];
  $('BF_RC').checked=!!p.rc;
  $('BF_MX').value=['1024','2048','4096','0'].includes(p.mx)?p.mx:'4096';
  if(WA)$('BF_WI').src=WA;
  I0.av($('BF_AV'));
  BF_DO();BF_DS();BF_ML();BF_EQ();BF_UI();BF_VW();
  $('BF_DV').onchange=()=>{BF_DS();BF_ML();BF_EQ();BF_RE()};
  $('BF_D').onchange=()=>{BF_ML();BF_RE()};
  $('BF_MX').onchange=BF_RE;
  for(const g of['BF_BG','BF_F'])$(g).onclick=e=>{const v=e.target.closest('button')?.dataset.v;if(!v)return;g==='BF_BG'?BF_BV=v:BF_FV=v;BF_RA()};
  for(const i of['BF_U','BF_SV','BF_Q'])$(i).oninput=BF_UI;
  for(const i of['BF_U','BF_SV','BF_Q','BF_CL','BF_RC'])$(i).onchange=BF_RA;
  $('BF_CP').oninput=e=>{const v=e.target.value;$('BF_RW').style.setProperty('--c',v+'%');$('BF_RW').classList.toggle('cp',v>0)};
  $('BF_DL').onclick=()=>BF_SL?.b&&BF_DL(BF_SL);
  $('BF_SH').onclick=()=>BF_SL&&BF_SH([BF_SL]);
  $('BF_RP').onclick=()=>BF_SL&&(BF_SX(),BF_P1(BF_SL));
  $('BF_XX').onclick=()=>BF_SL&&BF_X(BF_SL);
  $('BF_DA').onclick=async()=>{for(const c of BF_C)if(c.b){BF_DL(c);await new Promise(r=>setTimeout(r,300))}};
  $('BF_SA').onclick=()=>BF_SH(BF_C);
  $('BF_AD').ontoggle=e=>{if(e.target.open)BF_GL()};
  for(const i of['BF_FI','BF_FI2'])$(i).onchange=e=>{BF_F(e.target.files);e.target.value=''};
  const r=$('BF1'),dz=$('BF_DZ');
  r.ondragover=e=>{e.preventDefault();dz.classList.add('on')};
  r.ondragleave=e=>{if(!r.contains(e.relatedTarget))dz.classList.remove('on')};
  r.ondrop=e=>{e.preventDefault();dz.classList.remove('on');BF_F(e.dataTransfer.files)};
  document.addEventListener('paste',BF_PN);
  BF_GP=(async()=>{
    try{const a=await navigator.gpu?.requestAdapter();BF_GA=!!a;BF_F16=!!a?.features.has('shader-f16')}catch{}
    BF_DO();BF_DS();BF_ML();BF_EQ();
  })();
  (async()=>{
    try{
      const C={cacheName:'share-pending'},q=await caches.match('/__share_data',C);
      if(!q||Date.now()>+q.headers.get('X-Expires'))return;
      const b=(await q.json()).files.filter(x=>/^image\//.test(x.type));
      if(!b.length)return;
      const f=await Promise.all(b.map(async x=>new File([await(await caches.match(x.key,C)).blob()],x.name||'foto.jpg',{type:x.type})));
      await caches.delete('share-pending');
      BF_F(f);
    }catch{}
  })();
}
document.addEventListener('contentUnload',()=>{
  document.removeEventListener('paste',BF_PN);
  BF_W?.terminate();BF_W=null;BF_SX();
  for(const c of BF_C){c.g++;c.q++;URL.revokeObjectURL(c.fu);if(c.ru)URL.revokeObjectURL(c.ru);if(c.cv)c.cv.width=0}
  BF_C=[];
},{once:true});
(window.IA0?Promise.resolve():new Promise(r=>{const s=document.createElement('script');s.src='web/js/lib/IA.js';s.onload=s.onerror=r;document.head.append(s)})).then(()=>{I0=window.IA0||{n:'',a:'',pc:false,w:false,av:e=>{e.hidden=true}};BF_I1()});
})();
</script>

<script type="text/python" id="ia">
import sys,os,re,json,base64,hashlib,zipfile,time,shutil,platform,urllib.request
H=os.path.join(os.environ.get('HOME') or os.path.expanduser('~'),'ia')
WH={'nt':[('https://files.pythonhosted.org/packages/b7/04/816932a3ade867a687e406716ca76e0774c6b921545b45818e3ebfcc54ce/onnxruntime_directml-1.24.4-cp314-cp314-win_amd64.whl','51d86bb949488e572b00422f344990a4a81d982416d73b6c0e4ced2bcd423d19'),('https://files.pythonhosted.org/packages/74/e2/494516771374b43060c1b778b371cba53d576abd3aee1275eecd73896e3b/numpy-2.5.5-cp314-cp314-win_amd64.whl','20145b11776d2f7570cd61351b156a51d3a341822282095baa819d87272bc710')],
'lx':[('https://files.pythonhosted.org/packages/94/b5/cd55e7f1dfcf2e5fbf3a6915a8c6b4cf81df091e81de2db40e58357ffba4/onnxruntime-1.32.0-cp314-cp314-manylinux_2_28_x86_64.whl','48b878f9551d465aa79ee94ecaf49a1f6b5d27f2975efa775ded374db14d0af1'),('https://files.pythonhosted.org/packages/a4/1f/fcdce1061fba2bfb2e9bfda01fbd8132d5f7522a4f7c8e2b2f629d54ee38/numpy-2.5.5-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl','c48960d420e90cf305cb1fde0d4e6082cc90512cda87a9acf0b6e04e91cf4abe')]}
RR,RF=re.compile(r'^[\w.-]+/[\w.-]+$'),re.compile(r'^[\w.-]+\.onnx$')
def O(**k):
    sys.stdout.write(json.dumps(k)+'\n');sys.stdout.flush()
def DL(u,f,n,h=None):
    if os.path.exists(f):return f
    os.makedirs(os.path.dirname(f),exist_ok=True)
    r=urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'CheAgana'}),timeout=60)
    t,d,z,g=int(r.headers.get('Content-Length') or 0),0,0,hashlib.sha256()
    with open(f+'.t','wb') as o:
        while True:
            b=r.read(1<<20)
            if not b:break
            o.write(b);g.update(b);d+=len(b)
            if time.time()-z>.4:z=time.time();O(d=[n,d,t])
    if h and g.hexdigest()!=h:
        os.remove(f+'.t');raise Exception('archivo alterado')
    os.replace(f+'.t',f);return f
def RT():
    try:
        import numpy,onnxruntime;return
    except ImportError:pass
    k='nt' if os.name=='nt' else 'lx' if sys.platform=='linux' and platform.machine()=='x86_64' and 'ANDROID_ROOT' not in os.environ else ''
    if not k:raise Exception('sin motor')
    p=os.path.join(H,'rt-'+k+'-1')
    if not os.path.isdir(p):
        t,w=p+'.t',os.path.join(H,'w')
        shutil.rmtree(t,ignore_errors=True)
        for i,(u,h) in enumerate(WH[k]):
            with zipfile.ZipFile(DL(u,os.path.join(w,u.rsplit('/',1)[1]),'Preparando motor %d/2'%(i+1),h)) as z:z.extractall(t)
        os.replace(t,p);shutil.rmtree(w,ignore_errors=True)
    sys.path.insert(0,p)
    import numpy,onnxruntime
def MD(r,f):
    if not RR.match(r) or not RF.match(f):raise Exception('modelo')
    b=os.path.join(H,'m',r.replace('/','_'))
    c=json.load(open(DL('https://huggingface.co/'+r+'/resolve/main/preprocessor_config.json',os.path.join(b,'pp.json'),'Modelo')))
    return c,DL('https://huggingface.co/'+r+'/resolve/main/onnx/'+f,os.path.join(b,f),'Bajando modelo')
def SS(q):
    import onnxruntime as ort
    so=ort.SessionOptions();so.log_severity_level=3
    if q.get('g') and 'DmlExecutionProvider' in ort.get_available_providers() and not os.path.exists(os.path.join(H,'m',q['m'].replace('/','_'),'nogpu')):
        try:
            c,m=MD(q['m'],q['g']);so.enable_mem_pattern=False
            return ort.InferenceSession(m,so,providers=['DmlExecutionProvider','CPUExecutionProvider']),c,'gpu'
        except Exception:so=ort.SessionOptions();so.log_severity_level=3
    c,m=MD(q['m'],q['c'])
    return ort.InferenceSession(m,so,providers=['CPUExecutionProvider']),c,'cpu'
def WH1(c):
    z=c.get('size') or {}
    w=z.get('width') or z.get('shortest_edge') or 1024
    return w,z.get('height') or w
def RN(s,c,b):
    import numpy as np
    W,Hh=WH1(c)
    x=np.frombuffer(b,np.uint8).reshape(Hh,W,3).astype(np.float32)*c.get('rescale_factor',1/255)
    if c.get('do_normalize',True):x=(x-np.array(c.get('image_mean',[.5]*3),np.float32))/np.array(c.get('image_std',[1]*3),np.float32)
    i=s.get_inputs()[0]
    o=s.run(None,{i.name:x.transpose(2,0,1)[None].astype(np.float16 if 'float16' in i.type else np.float32)})[0].astype(np.float32)
    o=o.reshape(o.shape[-2],o.shape[-1])
    if o.min()<0 or o.max()>1:o=1/(1+np.exp(-o))
    return (o*255+.5).clip(0,255).astype(np.uint8),o.shape[1],o.shape[0]
def SZ(p):
    return sum(os.path.getsize(os.path.join(a,f)) for a,_,l in os.walk(p) for f in l)
def LS():
    m,r=os.path.join(H,'m'),[]
    if os.path.isdir(m):r+=[[d.replace('_','/',1),SZ(os.path.join(m,d))] for d in sorted(os.listdir(m))]
    if os.path.isdir(H):r+=[['',SZ(os.path.join(H,d))] for d in os.listdir(H) if d.startswith('rt-')]
    return r
def main():
    S=C=None;Q={}
    while True:
        l=sys.stdin.readline()
        if not l or l.strip()=='q':return
        try:q=json.loads(l)
        except ValueError:continue
        try:
            if 'm' in q:
                RT();S,C,p=SS(q);Q=q;O(s=list(WH1(C)),p=p)
            elif 'i' in q:
                if not S:raise Exception('sin modelo')
                t=time.time()
                try:a,w,h=RN(S,C,base64.b64decode(q['i']))
                except Exception:
                    if 'Dml' not in S.get_providers()[0]:raise
                    open(os.path.join(H,'m',Q['m'].replace('/','_'),'nogpu'),'w').close()
                    S,C,p=SS({'m':Q['m'],'c':Q['c']});O(p=p);t=time.time();a,w,h=RN(S,C,base64.b64decode(q['i']))
                O(o=base64.b64encode(a.tobytes()).decode(),w=w,h=h,ms=int((time.time()-t)*1000))
            elif 'l' in q:O(l=LS())
            elif 'x' in q:
                x=q['x']
                if x=='' or RR.match(x):
                    k=os.urandom(16).hex();O(cf=['Borrar '+(x.split('/')[-1].replace('-ONNX','') if x else 'el motor')+' de este equipo?',k])
                    if sys.stdin.readline().strip()==k+'1':
                        if x=='':
                            for d in os.listdir(H):
                                if d.startswith('rt-'):shutil.rmtree(os.path.join(H,d),ignore_errors=True)
                        else:shutil.rmtree(os.path.join(H,'m',x.replace('/','_')),ignore_errors=True)
                O(l=LS())
        except Exception as e:O(e=str(e)[:200])
main()
</script>

</div>

<div id="ads"></div>
