<meta name="description" content="Letrero LED gratis en tu telefono, TV o PC: textos que pasan, imagenes, GIF y videos a pantalla completa. Une varios dispositivos para armar una pantalla gigante.">

<div id="LE_A">
<style>
.LE_P{position:sticky;top:8px;z-index:5;background:#000;border:1px solid var(--RD_L);border-radius:14px;overflow:hidden;line-height:0;margin:0 0 14px}
.LE_P canvas{width:100%;height:auto;max-height:40vh;object-fit:contain}
.LE_F{display:grid;grid-template-columns:repeat(auto-fill,minmax(140px,1fr));gap:12px;margin:12px 0;align-items:end}
.LE_F label{display:flex;flex-direction:column;gap:5px;font-size:.8rem;color:var(--RD_MF);text-align:left}
.LE_F :is(textarea,select,input:not([type=checkbox])){width:100%;margin:0}
.LE_F input[type=color]{height:42px;padding:4px}
.LE_F .BS1,.LE_T{grid-column:1/-1;margin:0}
#LE_W{text-align:center;margin:0 0 16px}
#LE_W .BS1{justify-content:center;margin:12px 0}
#LE_cd{display:block;font-size:1.5rem;letter-spacing:.09em;margin:8px 0}
#LE_jn{flex:1;min-width:150px;margin:0}
#LE_mp{position:relative;margin:0 auto}
#LE_mp button{position:absolute;padding:0;min-width:0;font-size:1rem}
#LE_pa:empty{display:none}
#LE_ro{width:640px}
#LE_rv{position:relative;height:min(46vh,70vw);background:#000;overflow:hidden;border-radius:10px;margin:0 0 12px}
#LE_rv>:is(video,img){position:absolute;inset:0;width:100%;height:100%;object-fit:contain;border-radius:0;margin:0}
#LE_rv .cropper-modal{background:none}
#LE_rv .cropper-view-box{outline:3000px solid rgba(0,0,0,.6)}
#LE_rv .cropper-crop-box::after{content:'';position:absolute;inset:0;border:2px solid #fff;pointer-events:none}
.LE_RG{position:relative;height:44px;max-width:460px;margin:0 auto}
.LE_RG::before{content:'';position:absolute;inset:19px 11px;border-radius:3px;background:var(--RD_L)}
.LE_RG i{position:absolute;top:12px;height:20px;border-radius:6px;background:var(--ok);opacity:.6;touch-action:none;cursor:grab;z-index:1}
#LE_rt input{position:absolute;inset:0;width:100%;height:44px;margin:0;padding:0;border:0!important;box-shadow:none!important;background:none!important;-webkit-appearance:none;appearance:none;pointer-events:none;z-index:2}
#LE_rt input::-webkit-slider-runnable-track{height:6px;background:none}
#LE_rt input::-moz-range-track{height:6px;background:none}
#LE_rt input::-webkit-slider-thumb{-webkit-appearance:none;width:22px;height:30px;margin-top:-12px;border-radius:7px;background:var(--ok);border:2px solid #fff;pointer-events:auto;touch-action:none;cursor:ew-resize}
#LE_rt input::-moz-range-thumb{width:18px;height:26px;border-radius:7px;background:var(--ok);border:2px solid #fff;pointer-events:auto;touch-action:none;cursor:ew-resize}
#LE_ro .BS1{justify-content:center}
#LE_ro [hidden]{display:none!important}
#LE_ro p{text-align:center;margin:4px 0}
#LE_ro label{display:flex;gap:8px;justify-content:center;align-items:center;margin:8px 0}
#LE_ms:empty{display:none}
body.NB_V .LE_P{top:72px}
.LE_E{position:fixed;inset:0;z-index:100000;background:#000;color:#fff;cursor:none;touch-action:none}
.LE_E canvas{width:100%;height:100%;display:block}
.LE_E b{position:absolute;inset:0;display:grid;place-items:center;font-size:45vmin;pointer-events:none;text-shadow:0 0 30px #000,0 0 30px #000}
.LE_E p{position:absolute;inset:auto 0 28px;text-align:center;margin:0;pointer-events:none;text-shadow:0 0 8px #000,0 0 8px #000}
.LE_E button[hidden]{display:none}
.LE_E button{position:absolute;top:16px;right:16px;background:rgba(0,0,0,.7);color:#fff}
</style>
<div class="LE_P"><canvas id="LE_V"></canvas></div>
<div class="BS1"><button id="LE_go">▶ Iniciar</button><button id="LE_un" aria-pressed="false">🧩 Unir pantallas</button><button id="LE_dl">💾 Guardar HTML</button></div>
<p id="LE_ms" role="status"></p>
<div id="LE_W" class="CJ1" hidden>
<p>Escanea con cada telefono, tablet, TV o PC. Juntos forman una sola pantalla.</p>
<div id="LE_qr"></div>
<b id="LE_cd">...</b>
<div id="LE_mp"></div>
<p id="LE_mt"></p>
<div id="LE_pa"></div>
<div class="LE_F" id="LE_wo"></div>
<div class="BS1"><input id="LE_jn" placeholder="Codigo de otro letrero" autocomplete="off"><button id="LE_jb">Ser pantalla</button><button id="LE_sc" title="Escanear con la camara">📷</button></div>
</div>
<div class="BS1" id="LE_ad"><button id="LE_ai">🖼️ Imagen o video</button></div>
<details><summary>✨ Carteles listos</summary><div class="BS1" id="LE_pl"></div></details>
<input type="file" id="LE_fi" accept="image/*,video/*" multiple hidden>
<div id="LE_L"></div>
<details><summary>⚙️ Opciones</summary><div class="LE_F" id="LE_op"></div></details>
<dialog id="LE_ro" class="DX1"><button type="button" data-x="1" aria-label="Cerrar">✕</button>
<div id="LE_rv"></div>
<div id="LE_rt"><div class="LE_RG"><i></i><input type="range" step="any" min="0" aria-label="Desde"><input type="range" step="any" min="0" aria-label="Hasta"></div><p></p></div>
<label id="LE_rl"><input type="checkbox"> Con la forma de la pantalla</label>
<div class="BS1"><button type="button" id="LE_rp">▶️ Ver tramo</button><button type="button" id="LE_re">↩️ Entero</button><button type="button" id="LE_rg" autofocus>✅ Guardar</button></div>
</dialog>
</div>

<script>
(function(){
const $=i=>document.getElementById('LE_'+i);
if(!$('A'))return;
const PRE=String(window.__AN1||'').trim().toUpperCase(),RE=/^LE[A-HJ-NP-Z2-9]{6}$/,VM=60<<20,RU='web/recursos/fuentes/';
const LU='web/adjuntos/Letrero_LED/',FU={'LE Pixel':LU+'Pixel.woff2','LE Cartel':LU+'Cartel.woff2','LE Cursiva':LU+'Cursiva.woff2','LE Digital':LU+'Digital.woff2',Ubuntu:RU+'Ubuntu/UbuntuSans-Regular.woff2',Comfortaa:RU+'Comfortaa/font.woff2'},FK={p:'LE Pixel',b:'LE Cartel',s:'LE Cursiva',d:'LE Digital',u:'Ubuntu',c:'Comfortaa'};
const HAS=!!navigator.storage?.getDirectory&&!!window.FileSystemFileHandle?.prototype.createWritable;
let L=[],O,AB='',VI,ST=null,E=null,QA=null,CZ=null,V=null,PN=[],SE=null,GI=0,CF={},T0=Date.now(),PT=0,GT=0,XT=0,WL=null,FS=0,GU=false,HC=null,GO=null,OF=0,CK=[],RB=null,dead=false;
const AV=new Map(),PE=new Map();

function LE_M(C,fi,now,cb){
  const X=C.getContext('2d'),B=document.createElement('canvas'),Y=B.getContext('2d'),K=document.createElement('canvas'),KT=new Map(),AR=new Map(),FL=new Set(),FN={p:'LE Pixel',b:'LE Cartel',s:'LE Cursiva',d:'LE Digital',u:'Ubuntu',c:'Comfortaa'},EM='"Fluent Emoji Color"';
  const RX=/((?:\p{Extended_Pictographic}[\u{1F3FB}-\u{1F3FF}\uFE0F\u20E3]*(?:\u200D\p{Extended_Pictographic}\uFE0F?)*)+)/u,CO=['#ff3b3b','#ffd23b','#3bff6f','#3bb8ff','#ff5bf0'],PY=['#e1061b','#ffffff','#1f4fff'],CR=['0110110','1111111','1111111','0111110','0011100','0001000'];
  let S=null,w=null,W=0,H=0,D=[],TT=0,p=1,ox=0,oy=0,zk=1,uk='',I=0,N=0,raf=0,vis=new Set();
  const lie=(a,b)=>{const c=document.createElement('canvas');c.width=Math.max(1,Math.ceil(a));c.height=Math.max(1,Math.ceil(b));return c;};
  const cu=(a,b,r)=>{const q=Math.max(1,Math.floor(Math.min(a,b)/r));return{w:Math.floor(a/q),h:Math.floor(b/q)};};
  const hz=n=>{const s=Math.sin(n*127.1+31.7)*43758.5453;return s-Math.floor(s);};
  const mov=x=>'idwa'.includes(x.m),bas=x=>'idw'.includes(x.m)?Math.min(H,Math.round(W*.75)):H,vel=x=>bas(x)*x.v/4,gr=()=>Math.max(1,Math.round(H/32)),ins=x=>x.o==='n'?0:2*gr(),amp=x=>x.m==='o'||x.m==='w'?Math.max(1,Math.round(H*.08)):0;
  const alt=x=>Math.round(((bas(x)-2*ins(x))*x.z/100-2*amp(x))*(x.m==='b'?.88:1)),raz=(x,q)=>q?x.ar*q.w/q.h:x.ar;
  const med=()=>{
    const dr=Math.min(2,devicePixelRatio||1),q=S.w;
    let a=Math.round(C.clientWidth*dr),b=Math.round(C.clientHeight*dr);
    if(q){w=q;W=q.W;H=q.H;}
    if(!a||(!b&&!q?.v))return 0;
    zk=0;uk='';
    if(q){if(q.v){p=Math.max(1,Math.ceil(a/W));a=W*p;b=H*p;}else p=Math.max(1,Math.floor(Math.min(a/q.w,b/q.h)));}
    else{w={x:0,y:0,...cu(a,b,S.o.r)};W=w.w;H=w.h;p=Math.floor(a/W);}
    if(C.width!==a||C.height!==b){C.width=a;C.height=b;}
    B.width=w.w;B.height=w.h;K.width=a;K.height=b;
    ox=(a-w.w*p)>>1;oy=(b-w.h*p)>>1;
    if(p>3){
      const t=lie(p,p),c=t.getContext('2d'),k=K.getContext('2d');
      c.fillRect(0,0,p,p);c.globalCompositeOperation='destination-out';c.beginPath();
      if(S.o.f==='c')c.rect(p*.08,p*.08,p*.84,p*.84);else c.arc(p/2,p/2,p*.46,0,7);
      c.fill();k.translate(ox,oy);k.fillStyle=k.createPattern(t,'repeat');k.fillRect(-ox,-oy,a,b);
    }
    D=S.d||S.l.map(dur);TT=D.reduce((m,n)=>m+n,0);
    if(!q?.v)cb?.(a,b);
    return 1;
  };
  const dur=x=>{
    if(!mov(x))return x.s*1e3;
    const P=x.k==='t'?tex(x,now()):{w:alt(x)*raz(x,x.q),h:alt(x)};
    return Math.round((x.m==='a'?(H+P.h)/vel(x)*2:(W+P.w)/vel(x))*1e3);
  };
  const tex=(x,T)=>{
    const f=new Date(T);let s=x.t.replace(/\{hora\}/gi,f.toLocaleTimeString('es',{hour:'2-digit',minute:'2-digit'})).replace(/\{fecha\}/gi,f.toLocaleDateString('es',{weekday:'long',day:'numeric',month:'long'}));
    if(x.f==='d')s=s.toUpperCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'');
    const mh=mov(x)&&x.m!=='a',ph=mov(x)?0:x.y==='r'||x.y==='f'?Math.floor(T/120)%16:x.y==='z'?Math.floor(T/50)%48:0,hal=!'ld'.includes(x.g)&&!'bo'.includes(x.y);
    const ma=hal||'bo'.includes(x.y)?Math.max(1,Math.round(H/40)):0,mb=x.y==='s'?ma+Math.max(1,Math.round(H/24)):ma,aw=W-2*ins(x)-ma-mb,ah=alt(x)-ma-mb,k=[s,x.f,x.y,x.c,x.c2,ph,x.m,ma,mb,aw,ah].join('|'),v=KT.get(x.id);
    if(v&&v.k===k)return v;
    const F=e=>'700 '+e+'px "'+FN[x.f]+'","Ubuntu",'+EM+',sans-serif',c0=lie(1,1).getContext('2d'),A=new Map();
    c0.font=F(100);
    const an=t=>{let n=A.get(t);if(n===undefined)A.set(t,n=c0.measureText(t).width/100);return n;};
    const l0=s.split('\n'),q=c0.measureText(s.replace(/\n/g,' ')),as=Math.max(.3,q.actualBoundingBoxAscent/100),al=as+Math.max(0,q.actualBoundingBoxDescent/100),il=al*(x.f==='s'?.92:1.14);
    const alto=n=>al+(n-1)*il,aj=e=>x.f==='p'&&e>=27?Math.floor(e/27)*27:e;
    let l=l0,e=aj(ah/alto(l.length));
    if(!mh)for(let n=ah/(x.m==='a'?alto(2):al);n>4;n*=.96){
      l=[];e=aj(n);
      for(const r of l0){let a='';for(const u of r.split(' ')){const n=a?a+' '+u:u;if(a&&an(n)*e>aw){l.push(a);a=u;}else a=n;}l.push(a);}
      if((x.m==='a'||alto(l.length)*e<=ah)&&l.every(r=>an(r)*e<=aw))break;
    }
    const lx=ma+(x.f==='s'?Math.ceil(e*.15):0),c=lie(Math.max(...l.map(an))*e+2*lx+mb-ma+2,alto(l.length)*e+ma+mb+1),j=c.getContext('2d',{willReadFrequently:true}),cw=c.width;
    const x0=r=>Math.round((cw-an(r)*e)/2),y0=i=>ma+Math.round((i*il+as)*e);
    const pas=(ft,fe)=>l.forEach((r,i)=>{let a='';r.split(RX).forEach((u,n)=>{(n%2?fe:ft)?.(u,x0(r)+an(a)*e,y0(i));a+=u;});});
    const gv=(y,...s)=>{const g=j.createLinearGradient(0,y-as*e,0,y);s.forEach(([o,c])=>g.addColorStop(o,c));return g;};
    const bor=c=>{j.lineWidth=2*ma+1;j.strokeStyle=c;pas((u,a,b)=>j.strokeText(u,a,b));};
    let gh=x.c;
    if(x.y==='r'||x.y==='z'){
      const n=Math.min(200,Math.max(2,Math.ceil(cw/(H*.4)))),o=ph/48*1.5-.25;
      gh=j.createLinearGradient(0,0,cw,0);
      if(x.y==='r')for(let i=0;i<=n;i++)gh.addColorStop(i/n,'hsl('+(i*45+ph*22.5)%360+' 100% 58%)');
      else if(mov(x))for(let i=0;i<=n;i++)gh.addColorStop(i/n,i%4===2?'#ffffff':x.c);
      else[[0,x.c],[o-.12,x.c],[o,'#ffffff'],[o+.12,x.c]].forEach(([a,c])=>gh.addColorStop(Math.min(1,Math.max(0,a)),c));
    }
    const est=y=>x.y==='d'?gv(y,[.15,x.c],[.9,x.c2]):x.y==='f'?gv(y,[0,'#ff1e00'],[.4+.15*Math.sin(ph*.785),'#ff8400'],[1,'#ffec70']):x.y==='p'?gv(y,...PY.flatMap((c,i)=>[[i/3,c],[(i+1)/3,c]])):gh;
    j.font=F(e);j.miterLimit=2;
    if(hal)bor('#000000');
    if(x.y==='s')for(let d=mb-ma;d;d--){j.fillStyle=x.c2;pas((u,a,b)=>j.fillText(u,a+d,b+d));}
    if(x.y==='b')bor(x.c2);
    if(x.y==='o'){bor(x.c);j.globalCompositeOperation='destination-out';pas((u,a,b)=>j.fillText(u,a,b));j.globalCompositeOperation='source-over';}
    pas(x.y==='o'?null:(u,a,b)=>{j.fillStyle=est(b);j.fillText(u,a,b);},(u,a,b)=>j.fillText(u,a,b));
    const d=j.getImageData(0,0,cw,c.height),u=d.data;
    for(let i=3;i<u.length;i+=4)u[i]=u[i]>105?255:0;
    j.putImageData(d,0,0);
    const o={k,c,w:cw,h:c.height,s:++N,l:x.m==='l'?l.map((r,i)=>({y:y0(i)+(al-as)*e+mb,p:Array.from(r,(_,n)=>x0(r)+an(Array.from(r).slice(0,n+1).join(''))*e+mb)})):null};
    KT.set(x.id,o);return o;
  };
  const sol=o=>{o.f?.forEach(q=>q.c.close());if(o.v){o.v.pause();o.b?.pause();URL.revokeObjectURL(o.v.src);}};
  const cla=(x,q)=>x.a+(x.k==='v'&&q?.i?'@'+q.i:'');
  const img=(x,q)=>{
    const k=cla(x,q);
    let o=AR.get(k);
    if(o)return o;
    AR.set(k,o={e:.05,z:0});
    if(AR.size>8)for(const[q,r]of AR){if(vis.has(q)||q===k)continue;sol(r);AR.delete(q);break;}
    fi(x.a).then(async b=>{
      if(b.type.startsWith('video/')){
        const s=URL.createObjectURL(b),hv=a=>new Promise((y,z)=>{
          const v=document.createElement('video');
          v.muted=v.playsInline=true;v.loop=!q?.f;v.src=s;
          v.onloadeddata=()=>{v.onloadeddata=null;if(a)v.currentTime=a;y(v);};v.onerror=z;v.load();
          v.onseeked=()=>{if(o.k&&o.v===v){o.k=0;o.e=Math.min(.8,(now()-o.z)/1e3);}};
        });
        const v=await hv(q?.i);
        if(q?.f)hv(q.i).then(b=>{o.b=b;}).catch(()=>{});
        o.v=v;
      }else{
        const f=[];let t=0;
        if(/gif|webp/.test(b.type)&&window.ImageDecoder)try{
          const d=new ImageDecoder({data:await b.arrayBuffer(),type:b.type});
          await d.completed;
          const n=Math.min(200,d.tracks.selectedTrack.frameCount);
          for(let i=0;n>1&&i<n;i++){
            const{image:m}=await d.decode({frameIndex:i}),e=Math.min(1,480/m.displayHeight);
            t+=Math.max(20,(m.duration||1e5)/1e3);
            f.push({c:await createImageBitmap(m,{resizeWidth:Math.ceil(m.displayWidth*e),resizeHeight:Math.ceil(m.displayHeight*e)}),t});m.close();
          }
          d.close();
        }catch(e){}
        o.f=f.length?f:[{c:await createImageBitmap(b),t:1}];
      }
      if(AR.get(k)!==o)sol(o);
      uk='';
    }).catch(()=>{});
    return o;
  };
  const tra=(v,q)=>{const d=v.duration||1e9,a=Math.min(q?.i||0,Math.max(0,d-.3));return[a,Math.min(q?.f||d,d-a)];};
  const ima=(x,t,T,q,R)=>{
    const o=img(x,q),ar=raz(x,q),l=x.j==='l'&&!mov(x),h=R?Math.max(R.h,R.w/ar):mov(x)?alt(x):l?Math.max(H,W/ar):Math.min(alt(x),(W-2*ins(x))*x.z/100/ar),r={w:h*ar,h,s:''};
    if(o.v){
      let v=o.v;
      const[a,u]=tra(v,q),z=t/1e3%u,f=()=>u<v.duration&&(v.ended||v.currentTime<a-.15||v.currentTime>=a+u-.01),b=o.b;
      if(f()&&b&&!b.seeking&&Math.abs(b.currentTime-a)<.1&&(z<.4||z>u-.2)){o.b=v;o.v=b;v.pause();v.currentTime=a;v=b;}
      const g=((z-v.currentTime+a+u*1.5)%u)-u/2,fu=f();
      if(v.paused&&!fu)v.play().catch(()=>{});
      if(!v.seeking&&(fu?T-o.z>200:Math.abs(g)>.3&&T-o.z>1200)){o.z=T;o.k=1;v.currentTime=a+(z+o.e)%u;}
      else{const e=Math.abs(g)>.02?1+Math.max(-.25,Math.min(.25,g)):1;if(Math.abs(v.playbackRate-e)>.004)v.playbackRate=e;}
      r.c=v;r.s=T;
    }else if(o.f){
      const n=o.f.length,q=t%o.f[n-1].t,i=n>1?o.f.findIndex(f=>q<f.t):0;
      r.c=o.f[i].c;r.s=x.a+i;
    }
    if(r.c){const a=r.c.videoWidth||r.c.width,b=r.c.videoHeight||r.c.height;r.r=q?[q.x*a,q.y*b,q.w*a,q.h*b]:[0,0,a,b];}
    return r;
  };
  const mar=(x,T)=>{
    const g=gr(),n=Math.floor(T/(x.o==='c'?40:110)),a=Math.ceil(W/g),b=Math.ceil(H/g),t=2*(a+b)-4,m=Math.ceil(t/2),re=(i,k)=>((i%k)+k)%k;
    for(let i=0;i<t;i++){
      const q=i<a?[i,0]:i<a+b-1?[a-1,i-a+1]:i<2*a+b-2?[2*a+b-3-i,b-1]:[0,t-i];
      Y.fillStyle=x.o==='a'?'hsl('+re(i*9-n*24,360)+' 100% 55%)':x.o==='p'?PY[Math.floor(re(i-n,12)/4)]:x.o==='l'?re(i-n,4)<2?'#ffcf33':'#4a2c00':x.oc;
      if(x.o==='c')Y.globalAlpha=Math.max(.06,1-re(n-i,m)/Math.min(m,a*.7));
      Y.fillRect(Math.min(W-g,q[0]*g),Math.min(H-g,q[1]*g),g,g);
    }
    Y.globalAlpha=1;
  };
  const fon=(x,T)=>{
    const g=gr(),s=T/1e3,k=x.g,n=f=>Math.min(400,Math.round(W*H/g/g/f)),cae=(i,v)=>(hz(i)+s*v)%1;
    Y.fillStyle=x.b2;
    if(k==='d'){const d=Y.createLinearGradient(0,0,0,H);d.addColorStop(0,x.b);d.addColorStop(1,x.b2);Y.fillStyle=d;Y.fillRect(0,0,W,H);}
    else if(k==='s')for(let i=0;i<12;i++){const a=(i/6+s*.08)*Math.PI,r=W+H;Y.beginPath();Y.moveTo(W/2,H/2);Y.lineTo(W/2+Math.cos(a)*r,H/2+Math.sin(a)*r);Y.lineTo(W/2+Math.cos(a+.262)*r,H/2+Math.sin(a+.262)*r);Y.fill();}
    else if(k==='o'){Y.globalAlpha=.4;for(let i=0;i<3;i++)for(let a=Math.floor(w.x/g)*g;a<w.x+w.w;a+=g)Y.fillRect(a,Math.round(H*(.42+.2*i)+Math.sin(a/H*(2+i*.7)+s*(1+i*.4)*(i%2?-1:1))*H*.13),g,H);}
    else if(k==='e')for(let i=n(26);i--;){Y.globalAlpha=Math.max(0,Math.sin(s*(.8+2*hz(i+.2))+i))*.9;Y.fillStyle=i%5?'#ffffff':'#8fd0ff';Y.fillRect(Math.floor(hz(i)*W),Math.floor(hz(i+.5)*H),g,g);}
    else if(k==='v'){Y.fillStyle='#ffffff';for(let i=n(30);i--;){Y.globalAlpha=.35+.5*hz(i+.7);Y.fillRect(Math.floor(hz(i+.5)*W+Math.sin(s+i)*H*.05),Math.floor(cae(i,.06+.1*hz(i+.3))*(H+2*g))-g,g,g);}}
    else if(k==='c'){Y.globalAlpha=.75;for(let i=n(34);i--;){Y.fillStyle=CO[i%5];const a=Math.abs(Math.sin(s*4+i));Y.fillRect(Math.floor(hz(i+.5)*W+Math.sin(s*1.5+i)*H*.06),Math.floor(cae(i,.15+.2*hz(i+.3))*(H+4*g))-2*g,Math.ceil(2*g*a)||1,2*g);}}
    else if(k==='h')for(let i=Math.ceil(W/H*6);i--;){const z=g*(hz(i+.9)>.6?2:1),a=Math.floor(hz(i+.5)*W+Math.sin(s*1.2+i)*H*.08),b=Math.floor((1-cae(i,.08+.1*hz(i+.3)))*(H+12*z))-6*z;Y.globalAlpha=.3+.5*hz(i+.7);CR.forEach((r,m)=>{for(let c=0;c<7;c++)if(r[c]==='1')Y.fillRect(a+c*z,b+m*z,z,z);});}
    else if(k==='q'){const q=Math.max(2,Math.round(H/6)),m=Math.floor(s*2.5);Y.globalAlpha=.55;for(let b=0;b*q<H;b++)for(let a=Math.floor(w.x/q);a*q<w.x+w.w;a++){Y.fillStyle=CO[Math.floor(hz(a*13+b*71+m*7.3)*5)];Y.fillRect(a*q,b*q,q-1,q-1);}}
    else if(k==='m'){const q=2*g,t=Math.ceil(H/q*.7);for(let a=Math.floor(w.x/q);a*q<w.x+w.w;a++){const m=Math.floor(cae(a,.25+.4*hz(a+.3))*(H/q+t));for(let i=0;i<t;i++){if(hz(a*31+m-i)<.25)continue;Y.globalAlpha=(1-i/t)*.75;Y.fillRect(a*q,(m-i)*q,g,q-1);}}}
    else if(k==='f')['#8a1200','#ff4a00','#ffb300'].forEach((c,i)=>{Y.fillStyle=c;Y.globalAlpha=.85;for(let a=Math.floor(w.x/g);a*g<w.x+w.w;a++){const u=a*g/H,h=H*(.55-.17*i)*(.55+.25*Math.sin(u*9+s*5+i)+.2*Math.sin(u*23-s*8+i*2)+.18*hz(a+Math.floor(s*14)*3.7));Y.fillRect(a*g,Math.round(H-h),g,H);}});
    else if(k==='a')for(let m=Math.ceil(W/H/1.5)*2;m--;){const v=s/1.6+m*.37,z=Math.floor(v),e=v-z,q=z*17+m*5.3,a=hz(q)*W,b=H*(.15+.45*hz(q+.4)),r=H*.5*(1-(1-e)**3);Y.fillStyle=CO[Math.floor(hz(q+.8)*5)];Y.globalAlpha=Math.max(0,1-e*1.1);for(let i=0;i<20;i++){const o=i*.314+hz(q+i),d=r*(.55+.45*hz(q+i*.7));Y.fillRect(Math.floor(a+Math.cos(o)*d),Math.floor(b+Math.sin(o)*d+e*e*H*.18),g,g);}}
    Y.globalAlpha=1;
  };
  const efe=(c,k,q,r)=>{
    if(k==='n'||q>=1)return;
    const a=r.x+r.w/2,b=r.y+r.h/2,g=2*gr(),u=Math.max(.01,q);
    if(k==='f')c.globalAlpha=q;
    else if(k==='s')c.translate(0,Math.round(r.h*(1-q)));
    else if(k==='b')c.translate(0,-Math.round(r.h*(q<.6?1-(q/.6)**2:q<.85?.14*Math.sin((q-.6)*12.57):.05*Math.sin((q-.85)*20.9))));
    else if(k==='l')c.translate(Math.round(r.w*(1-q)**2),0);
    else if(k==='z'){c.translate(a,b);c.scale(u,u);c.translate(-a,-b);}
    else{
      c.beginPath();
      if(k==='c')c.rect(r.x,r.y,r.w*q,r.h);
      else if(k==='o')c.arc(a,b,Math.hypot(r.w,r.h)/2*q,0,7);
      else if(k==='p')for(let i=0;i<8;i++)c.rect(r.x,r.y+i*r.h/8,r.w,r.h/8*q);
      else for(let n=0;n*g<r.h;n++)for(let m=Math.max(0,Math.floor((w.x-r.x)/g));m*g<r.w&&r.x+m*g<w.x+w.w;m++)if(hz(n*997+m)<q)c.rect(r.x+m*g,r.y+n*g,g,g);
      c.clip();
    }
  };
  const dib=(c,P,x,t,T)=>{
    const[a,b,u,v]=P.r||[0,0,P.c.width,P.c.height],z=P.R?0:amp(x);
    if(z){
      const s=gr(),f=u/P.w;
      for(let i=Math.max(0,Math.floor((w.x-P.x)/s)*s);i<P.w&&P.x+i<w.x+w.w;i+=s){const n=Math.min(s,P.w-i);c.drawImage(P.c,a+i*f,b,n*f,v,P.x+i,P.y+Math.round(Math.sin((P.x+i)/H*3.5-T/260)*z),n,P.h);}
      return;
    }
    if(!P.R&&x.m==='b'){const s=1+.13*Math.max(0,Math.sin(t*.0075))**3;c.translate(W/2,H/2);c.scale(s,s);c.translate(-W/2,-H/2);c.imageSmoothingEnabled=true;}
    if(P.l){
      let n=Math.floor(t/Math.min(110,x.s*550/P.l.reduce((a,r)=>a+r.p.length,1))),y=0;
      c.beginPath();
      for(const r of P.l){if(n<=0)break;c.rect(P.x,P.y+y,n>=r.p.length?P.w:r.p[n-1],r.y-y);y=r.y;n-=r.p.length;}
      c.clip();
    }
    c.drawImage(P.c,a,b,u,v,P.x,P.y,P.w,P.h);
  };
  const cap=x=>{
    const u=x.a?(S.u||[]).filter(r=>r.c?.[x.id]):[];
    return[...(u.some(r=>r.x<=w.x&&r.y<=w.y&&r.x+r.w>=w.x+w.w&&r.y+r.h>=w.y+w.h)?[]:[{q:x.q}]),...u.map((R,n)=>({R,q:n<4||x.k!=='v'?R.c[x.id]:{...R.c[x.id],i:x.q?.i||0,f:x.q?.f||0}}))];
  };
  const pos=(x,P,t,T)=>{
    const v=t/1e3*vel(x),a=W-P.w,b=H-P.h,i=ins(x),tri=u=>1-Math.abs(u%2-1);
    if(x.m==='r')return[Math.round(i+(a-2*i)*tri(v/Math.max(a,H/2))),Math.round(i+(b-2*i)*tri(v*.62/Math.max(b,H/2)))];
    const s=x.m==='t'?Math.floor(T/50):0,g=s&&gr();
    return[x.m==='d'?Math.round(v-P.w):x.m==='i'||x.m==='w'?Math.round(W-v):Math.round(a/2+(hz(s)-.5)*3*g),x.m==='a'?Math.round(H-v/2):Math.round(b/2+(hz(s+.5)-.5)*3*g)];
  };
  const cua=()=>{
    raf=requestAnimationFrame(cua);
    if(!S||(zk&&!med()))return;
    const T=now(),n=D.length;
    let t=TT?(((T-S.t0)%TT)+TT)%TT:0,i=0;
    while(i<n-1&&t>=D[i])t-=D[i++];
    const x=S.l[i];I=i;
    if(!x){if(uk!=='-'){uk='-';X.fillStyle='#000';X.fillRect(0,0,C.width,C.height);}return;}
    const sg=S.l[(i+1)%n],ca=cap(x),cs=sg.a?cap(sg):[],hoy=new Set(x.a?ca.map(o=>cla(x,o.q)):[]);
    vis=new Set([...hoy,...cs.map(o=>cla(sg,o.q))]);
    AR.forEach((o,k)=>{if(o.v&&!hoy.has(k)&&!o.v.paused)o.v.pause();});
    cs.forEach(({q})=>{
      if(hoy.has(cla(sg,q)))return;
      const o=img(sg,q);
      if(o.v&&!o.v.seeking&&T-o.z>2000&&Math.abs(o.v.currentTime-tra(o.v,q)[0])>.05){o.z=T;o.v.currentTime=tra(o.v,q)[0];}
    });
    const ni=x.n&&x.k!=='t',Q=ca.map(({q,R})=>{
      const P=x.k==='t'?{...tex(x,T)}:ima(x,t,T,q,R);
      P.R=R;[P.x,P.y]=R?[R.x+(R.w-P.w)/2,R.y+(R.h-P.h)/2]:pos(x,P,t,T);
      return P;
    });
    const ef=mov(x)?1:Math.min(1,Math.round(t/16)/38),sa=mov(x)?1:Math.min(1,Math.round((D[i]-t)/16)/38),on=x.m!=='p'||t%1000<600;
    const u=[i,ef,sa,on,x.o==='n'||x.o==='f'?0:Math.floor(T/(x.o==='c'?40:110)),'ld'.includes(x.g)&&!'owbl'.includes(x.m)?0:Math.floor(T/33),...Q.flatMap(P=>[P.x,P.y,P.s,!!P.c])].join();
    if(u===uk)return;
    uk=u;
    const pon=c=>{
      if(on)for(const P of Q){
        if(!P.c)continue;
        const r=P.R||{x:0,y:0,w:W,h:H};
        c.save();c.beginPath();c.rect(r.x,r.y,r.w,r.h);c.clip();
        efe(c,x.e,ef,r);if(x.u!=='n'&&sa<1)efe(c,x.u,sa,r);
        dib(c,P,x,t,T);c.restore();
      }
    };
    Y.setTransform(1,0,0,1,0,0);Y.fillStyle=x.b==='#000000'&&x.g!=='d'?'#151515':x.b;Y.fillRect(0,0,B.width,B.height);
    Y.translate(-w.x,-w.y);Y.imageSmoothingEnabled=x.k!=='t';Y.imageSmoothingQuality='high';
    if(x.g!=='l')fon(x,T);
    if(!ni)pon(Y);
    if(x.o!=='n')mar(x,T);
    X.setTransform(1,0,0,1,0,0);X.fillStyle='#000';X.fillRect(0,0,C.width,C.height);
    X.imageSmoothingEnabled=false;X.drawImage(B,ox,oy,B.width*p,B.height*p);
    if(p>3){
      X.drawImage(K,0,0);
      X.globalCompositeOperation='lighter';X.globalAlpha=.3;X.imageSmoothingEnabled=true;
      X.drawImage(B,ox,oy,B.width*p,B.height*p);
      X.globalCompositeOperation='source-over';X.globalAlpha=1;
    }
    if(ni){X.imageSmoothingEnabled=true;X.translate(ox,oy);X.scale(p,p);X.translate(-w.x,-w.y);X.beginPath();X.rect(w.x,w.y,w.w,w.h);X.save();X.clip();pon(X);X.restore();}
  };
  const ro=new ResizeObserver(()=>{zk=1;});
  ro.observe(C);cua();
  return{
    cu,du:l=>l.map(dur),
    get i(){return I;},
    gir(h,g=0){
      const e=C.parentNode,a=e.clientWidth,b=e.clientHeight,n=((h==='h'&&a<b||h==='v'&&a>b?1:h==='w'&&a>b?3:0)+g)%4;
      C.style.cssText=n?'position:absolute;transform-origin:0 0;width:'+(n%2?b:a)+'px;height:'+(n%2?a:b)+'px;left:'+(n<3?a:0)+'px;top:'+(n>1?b:0)+'px;transform:rotate('+n*90+'deg)':'';
      return n;
    },
    set(s){
      S=s;zk=1;
      if(!s)return AR.forEach(o=>o.v?.pause());
      const t=s.l.filter(x=>x.k==='t'),f=new Set(t.map(x=>'700 20px "'+FN[x.f]+'"'));
      if(t.some(x=>/\p{Extended_Pictographic}/u.test(x.t)))f.add('20px '+EM);
      f.forEach(q=>{if(FL.has(q))return;FL.add(q);document.fonts.load(q,'A🔥').then(r=>{if(r.length){KT.clear();zk=1;cb?.();}}).catch(()=>{});});
      if(!S.w||S.w.v)med();
    },
    fin(){cancelAnimationFrame(raf);ro.disconnect();AR.forEach(sol);AR.clear();}
  };
}

function LE_X(S,A,F){
  const P=document.querySelector('p'),M=LE_M(document.querySelector('canvas'),k=>fetch(A[k]).then(r=>r.blob()),Date.now),wl=()=>navigator.wakeLock?.request('screen').catch(()=>{}),g=()=>M.gir(S.o.h);
  for(const n in F)document.fonts.add(new FontFace(n,'url('+F[n]+')',{weight:n.startsWith('LE')?'700':'400'}));
  M.set({...S,t0:Date.now()});g();onresize=g;
  setTimeout(()=>P.remove(),8000);
  onclick=onkeydown=()=>{
    P.remove();
    if(!document.fullscreenElement)document.documentElement.requestFullscreen?.().then(()=>S.o.h!=='a'&&screen.orientation.lock(S.o.h==='h'?'landscape':'portrait')).catch(()=>{});
  };
  document.onvisibilitychange=()=>{if(!document.hidden)wl();};
  wl();
}

const el=(t,o,...h)=>{const e=Object.assign(document.createElement(t),o);e.append(...h);return e;};
const nid=()=>Array.from(crypto.getRandomValues(new Uint32Array(3)),n=>n.toString(36)).join('');
const nu=(v,a,b,d)=>Number.isFinite(v=+v)?Math.min(b,Math.max(a,v)):d,un=(v,l,d)=>l.includes(v)?v:d,co=(v,d)=>/^#[0-9a-f]{6}$/i.test(v)?v:d;
const RZ=(q,z)=>{
  if(!q||typeof q!=='object')return null;
  const w=nu(q.w,.02,1,1),h=nu(q.h,.02,1,1),f=nu(q.f,0,36e3,0),r={x:nu(q.x,0,1-w,0),y:nu(q.y,0,1-h,0),w,h,i:f?nu(q.i,0,36e3,0):0,f:f&&Math.max(.3,f)};
  return z||w<.995||h<.995||f?r:null;
};
const MO={i:'Pasar a la izquierda',d:'Pasar a la derecha',w:'Pasar en ola',a:'Subir',q:'Quieto',b:'Latido',o:'Ola',r:'Rebotar',t:'Temblar',l:'Letra por letra',p:'Parpadear'},EN={n:'Directa',c:'Cortina',s:'Subir',b:'Caer',l:'De costado',z:'Crecer',o:'Circulo',p:'Persiana',x:'Puntos',f:'Fundido'};
const FO={l:'Liso',d:'Degradado',e:'Estrellas',v:'Nieve',c:'Confeti',h:'Corazones',a:'Fuegos artificiales',q:'Disco',s:'Rayos',o:'Ondas',m:'Lluvia digital',f:'Fuego'},ES={n:'Liso',d:'Degradado',r:'Arcoiris',f:'Fuego',z:'Brillo',b:'Con borde',o:'Hueco',s:'Con sombra',p:'Paraguay'},MA={n:'Sin marco',l:'Luces',a:'Arcoiris',c:'Cometa',p:'Paraguay',f:'Linea'};
const mm=k=>Object.fromEntries(Object.entries(MO).filter(([m])=>!(k==='v'?'lwo':k==='i'?'l':'').includes(m))),ks=Object.keys;
const SZ=x=>({id:/^[a-z0-9]{1,30}$/.test(x.id||'')?x.id:nid(),k:un(x.k,['t','i','v'],'t'),t:String(x.t??'').slice(0,500),nb:String(x.nb??'').slice(0,80),a:/^a\w{5,30}$/.test(x.a)?x.a:'',ar:nu(x.ar,.05,20,1),f:un(x.f,ks(FK),'p'),y:un(x.y,ks(ES),'n'),c:co(x.c,'#ffb000'),c2:co(x.c2,'#d01020'),g:un(x.g,ks(FO),'l'),b:co(x.b,'#000000'),b2:co(x.b2,'#1e5bff'),q:x.a?RZ(x.q):null,j:un(x.j,['m','l'],'m'),n:x.n?1:0,m:un(x.m,ks(mm(x.k)),'i'),z:nu(x.z,20,100,100),v:nu(x.v,1,12,4),s:nu(x.s||5,1,600,5),e:un(x.e,ks(EN),'n'),u:un(x.u,ks(EN),'n'),o:un(x.o,ks(MA),'n'),oc:co(x.oc,'#ffffff')});
const OZ=o=>({r:nu(o?.r,16,128,48),f:un(o?.f,['r','c'],'r'),h:un(o?.h,['a','h','v','w'],'h'),n:nu(o?.n,1,6,1),g:nu(o?.g,0,20,0)});
const msg=t=>{clearTimeout(XT);$('ms').textContent=t;if(t)XT=setTimeout(()=>{$('ms').textContent='';},6000);};
const now=()=>Date.now()+OF,gi=(s,k)=>{try{return s[k]||=nid();}catch(e){return nid();}},YO={d:gi(localStorage,'LE_ID'),v:gi(sessionStorage,'LE_ID')};

const AN=new Date(Date.now()+12096e5).getFullYear();
const PL=[
  ['🟢 Abierto',{t:'ABIERTO',f:'b',c:'#39ff14',y:'z',m:'q',o:'l',e:'c'}],
  ['🔴 Cerrado',{t:'CERRADO',f:'b',c:'#ff2d2d',m:'q',o:'f',oc:'#ff2d2d',e:'o'}],
  ['🔥 Oferta',{t:'🔥 OFERTA 🔥',f:'b',c:'#ffe100',y:'s',c2:'#a30000',g:'f',b:'#1c0000',m:'b'}],
  ['🧉 Terere',{t:'HAY TERERE 🧉 HIELO 🧊 YUYOS 🌿',y:'d',c:'#d4ff5c',c2:'#12b33a',m:'w'}],
  ['🍦 Helados',{t:'Helados 🍦',f:'s',y:'d',c:'#ffffff',c2:'#ff6fb5',g:'o',b:'#1b0030',b2:'#7a3cff',m:'q',e:'b'}],
  ['🎂 Cumple',{t:'🎂 FELIZ CUMPLE 🎉',y:'r',g:'c',m:'q',e:'b',o:'a',s:7}],
  ['❤️ Te amo',{t:'Te amo ❤️',f:'s',c:'#ffd1e6',g:'h',b:'#1a0010',b2:'#ff1e56',m:'b',e:'z'}],
  ['🕒 Hora',{t:'{hora}',f:'d',c:'#00e5ff',m:'q',s:8}],
  ['⭐ Paraguay',{t:'PARAGUAY',f:'b',y:'p',g:'a',m:'q',o:'p',e:'p',s:7}],
  ['⚽ Gol',{t:'GOOOL ⚽',f:'b',y:'s',c:'#ffe100',c2:'#00420f',g:'s',b:'#00591a',b2:'#008a2b',m:'t',e:'z'}],
  ['🎄 Navidad',{t:'Feliz Navidad 🎄',f:'s',c:'#ffffff',g:'v',b:'#00210c',m:'q',e:'x',o:'l'}],
  ['🎆 Feliz '+AN,{t:'FELIZ '+AN+' 🥂',f:'b',y:'f',g:'a',m:'q',e:'z',s:8}],
  ['🎉 Fiesta',{t:'FIESTA 🎉',f:'b',c:'#ffffff',g:'q',m:'b',e:'z',o:'c'}],
  ['🚨 Atencion',{t:'🚨 ATENCION 🚨',c:'#ffe100',b:'#8a0000',m:'p',o:'l'}],
  ['👋 Bienvenidos',{t:'BIENVENIDOS',c:'#d8ffe0',g:'m',b2:'#27ff5a',m:'l',u:'x'}],
  ['🎬 Creditos',{t:'GRACIAS\nPOR\nVISITARNOS',c:'#ffffff',g:'e',m:'a'}]
];
const tx=x=>x.k==='t',mv=x=>'idwa'.includes(x.m);
const CA=[
  ['t','Texto. {hora} y {fecha} se actualizan solos','a',tx],
  ['f','Letra',{p:'Pixel',b:'Cartel',s:'Cursiva',d:'Digital',u:'Normal',c:'Redonda'},tx],
  ['y','Estilo',ES,tx],
  ['c','Color','c',x=>tx(x)&&!'rfp'.includes(x.y)],
  ['c2','Segundo color','c',x=>tx(x)&&'dbs'.includes(x.y)],
  ['m','Movimiento',x=>mm(x.k)],
  ['v','Velocidad',[1,12],x=>mv(x)||x.m==='r'],
  ['s','Segundos',[1,600,'number'],x=>!mv(x)],
  ['e','Entrada',EN,x=>!mv(x)],
  ['u','Salida',EN,x=>!mv(x)],
  ['g','Fondo',FO],
  ['b','Color de fondo','c'],
  ['b2','Color del dibujo','c',x=>'dsomh'.includes(x.g)],
  ['o','Marco',MA],
  ['oc','Color del marco','c',x=>'fc'.includes(x.o)],
  ['j','Ajuste',{m:'Entera',l:'Llenar'},x=>!tx(x)&&!mv(x)],
  ['z','Tamano',[20,100]],
  ['n','Nitida, sin puntos','b',x=>!tx(x)]
];
const OP=[['r','Cantidad de puntos',{24:'Pocos',32:'Medio',48:'Normal',64:'Muchos',96:'Maximo'}],['f','Forma del punto',{r:'Redondo',c:'Cuadrado'}],['h','Orientacion',{h:'Horizontal',v:'Vertical',w:'Vertical, al otro lado',a:'Como este el equipo'}]];
const OW=[['n','Filas',[1,6,'number']],['g','Separacion entre pantallas',[0,20]]];

function cam(x,[k,lb,ty],f){
  let i;
  if(typeof ty==='function')ty=ty(x);
  if(ty==='a')i=el('textarea',{rows:2,maxLength:500,value:x[k]});
  else if(ty==='b')i=el('input',{type:'checkbox',checked:!!x[k]});
  else if(ty==='c')i=el('input',{type:'color',value:x[k]});
  else if(Array.isArray(ty))i=el('input',{type:ty[2]||'range',min:ty[0],max:ty[1],value:x[k]});
  else{i=el('select',{},...Object.entries(ty).map(([v,t])=>el('option',{value:v,textContent:t})));i.value=x[k];}
  i.oninput=()=>{x[k]=ty==='b'?+i.checked:typeof x[k]==='number'?+i.value:i.value;f(k);};
  return el('label',{className:ty==='a'?'LE_T':''},lb,i);
}
function fila(x){
  const s=el('summary'),c=el('div',{className:'LE_F'}),d=el('details',{},s,c);
  const ti=()=>{s.textContent={t:'🔤 ',i:'🖼️ ',v:'🎬 '}[x.k]+((tx(x)?x.t:x.nb).replace(/\s+/g,' ').slice(0,40)||'...');};
  const bo=(t,n,f)=>el('button',{type:'button',textContent:t,title:n,onclick:()=>{f(L.indexOf(x));lista();pub();}});
  const mu=(i,j)=>{if(j>=0&&j<L.length)[L[i],L[j]]=[L[j],L[i]];};
  const ar=()=>c.replaceChildren(...CA.filter(q=>!q[3]||q[3](x)).map(q=>cam(x,q,k=>{if('mygo'.includes(k))ar();if(k==='t')ti();pub();})),
    el('div',{className:'BS1'},...(tx(x)?[]:[el('button',{type:'button',textContent:'✂️ Recortar'+(x.q?' ✅':''),onclick:()=>{const M=muro();rec(x,x.q,M.W/M.H,0,(q,d)=>{if(d&&!!(q?.f||x.q?.f))x.s=Math.max(1,Math.round(d));x.q=q;lista();pub();});}})]),bo('⬆️','Subir',i=>mu(i,i-1)),bo('⬇️','Bajar',i=>mu(i,i+1)),bo('📋','Duplicar',i=>L.splice(i+1,0,{...x,id:nid()})),bo('🗑️','Borrar',i=>{L.splice(i,1);AB='';})));
  ti();ar();d.open=x.id===AB;
  d.ontoggle=()=>{
    if(d.open){if(AB===x.id)return;AB=x.id;$('L').querySelectorAll('details').forEach(o=>{if(o!==d)o.open=false;});}
    else{if(AB!==x.id)return;AB='';}
    pub();
  };
  return d;
}
const lista=()=>$('L').replaceChildren(...L.map(fila));
function mas(x){if(L.length>=60)return msg('Maximo 60');L.push(x=SZ(x));AB=x.id;lista();pub();}

const dir=async()=>(await(await navigator.storage.getDirectory()).getDirectoryHandle('Apps',{create:true})).getDirectoryHandle('Letrero',{create:true});
const wr=async(n,b)=>{if(!HAS)return;const w=await(await(await dir()).getFileHandle(n,{create:true})).createWritable();await w.write(b);await w.close();};
const gua=()=>{clearTimeout(GT);GT=setTimeout(()=>{if(!GU)wr('letrero.json',JSON.stringify({l:L,o:O,d:Object.fromEntries(Object.entries(CF).filter(([,f])=>f.g||ks(f.c).length))})).catch(()=>msg('Error al guardar'));},500);};
async function car(){
  try{
    const d=await dir(),j=JSON.parse(await(await(await d.getFileHandle('letrero.json')).getFile()).text());
    L=j.l.map(SZ);O=OZ(j.o);
    Object.entries(j.d||{}).slice(-40).forEach(([k,f])=>{if(!/^_[a-z0-9]{2,40}$/.test(k))return;const c={};L.forEach(x=>{const q=RZ(f.c?.[x.id],1);if(q)c[x.id]=q;});cf(k.slice(1));CF[k]={g:nu(f.g,0,3,0)|0,c};});
    for await(const n of d.keys())if(n!=='letrero.json'&&!L.some(x=>x.a===n))d.removeEntry(n).catch(()=>{});
  }catch(e){}
  O=O||OZ();
  if(!L.length)L=[SZ({t:'LETRERO LED 💡 cheagana.com',y:'r'})];
}
const fi=async k=>{
  if(AV.has(k))return AV.get(k);
  if(!GU)return(await(await dir()).getFileHandle(k)).getFile();
  if(!PE.has(k)){let ok;const p=new Promise(r=>{ok=r;});PE.set(k,{p,ok});ped(k);}
  return PE.get(k).p;
};
async function sub(fs){
  for(const f of fs){
    if(L.length>=60){msg('Maximo 60');break;}
    try{
      const a='a'+nid();let b=f,x;
      if(f.type.startsWith('video/')){
        if(f.size>VM){msg('Video muy pesado, maximo 60 MB');continue;}
        const v=el('video',{muted:true,preload:'metadata',src:URL.createObjectURL(f)});
        await new Promise((r,z)=>{v.onloadedmetadata=r;v.onerror=z;});
        x={k:'v',ar:v.videoWidth/v.videoHeight,s:Math.round(v.duration)};URL.revokeObjectURL(v.src);
      }else{
        const m=await createImageBitmap(f);
        x={k:'i',ar:m.width/m.height};
        if(!/gif|webp/.test(f.type)||f.size>8<<20){
          const e=Math.min(1,1600/Math.max(m.width,m.height)),c=el('canvas',{width:Math.round(m.width*e),height:Math.round(m.height*e)});
          c.getContext('2d').drawImage(m,0,0,c.width,c.height);
          b=await new Promise(r=>c.toBlob(r,'image/webp',.85));
        }
        m.close();
      }
      AV.set(a,b);await wr(a,b);
      L.push(SZ({...x,a,nb:f.name,m:'q'}));
    }catch(e){msg('Error Archivo '+f.name);}
  }
  AB='';lista();pub();
}

const CPL=()=>window.Cropper||Promise.all([['link',{rel:'stylesheet',href:'web/js/lib/Cropper/cropper.min.css'}],['script',{src:'web/js/lib/Cropper/cropper.min.js'}]].map(([t,o])=>new Promise((onload,onerror)=>document.head.append(el(t,{...o,onload,onerror})))));
const fm=t=>Math.floor(t/60)+':'+(t%60).toFixed(1).padStart(4,'0');
async function rec(x,q,pr,pp,fin){
  const D=$('ro'),vd=x.k==='v',[lo,hi]=$('rt').querySelectorAll('input'),ba=$('rt').querySelector('i'),ck=$('rl').querySelector('input'),m=el(vd?'video':'img',vd?{muted:true,playsInline:true,preload:'auto'}:{});
  let u='',cr=null,du=0,a=0,b=0,ra=0,wn=0,qu=null;
  if(D.open)return;
  try{u=URL.createObjectURL(await fi(x.a));await CPL();m.src=u;await(vd?new Promise((r,z)=>{m.onloadeddata=r;m.onerror=z;}):m.decode());}catch(e){URL.revokeObjectURL(u);return msg('Error Recorte');}
  if(dead||D.open)return URL.revokeObjectURL(u);
  const w=m.videoWidth||m.naturalWidth,h=m.videoHeight||m.naturalHeight,e=Math.min(1,900/Math.max(w,h)),c=el('canvas',{width:Math.round(w*e),height:Math.round(h*e)}),mi=()=>Math.min(.5,du);
  const par=()=>{cancelAnimationFrame(ra);m.pause?.();$('rp').textContent='▶️ Ver tramo';},ir=t=>{wn=t;if(!m.seeking)m.currentTime=t;};
  const pin=()=>{lo.value=a;hi.value=b;ba.style.left='calc(11px + (100% - 22px)*'+a/du+')';ba.style.width='calc((100% - 22px)*'+(b-a)/du+')';$('rt').querySelector('p').textContent='De '+fm(a)+' a '+fm(b)+' ('+(b-a).toFixed(1)+' s)';};
  const mov=(n,f,t)=>{par();a=n;b=f;pin();ir(t);};
  $('rt').hidden=$('rp').hidden=!vd;$('rl').hidden=!!pp;ck.checked=!!pp;
  if(vd){
    du=m.duration;lo.max=hi.max=du;a=q?.f?Math.min(q.i,du-mi()):0;b=q?.f?Math.min(du,a+q.f):du;
    m.onseeked=()=>{if(m.paused&&Math.abs(m.currentTime-wn)>.05)m.currentTime=wn;};
    lo.oninput=()=>{const n=Math.min(+lo.value,du-mi());mov(n,Math.max(b,n+mi()),n);};
    hi.oninput=()=>{const n=Math.max(+hi.value,mi());mov(Math.min(a,n-mi()),n,n);};
    ba.onpointerdown=v=>{const x0=v.clientX,a0=a,d=b-a,r=ba.parentNode.clientWidth-22;ba.setPointerCapture(v.pointerId);ba.onpointermove=v=>{const n=Math.max(0,Math.min(du-d,a0+(v.clientX-x0)/r*du));mov(n,n+d,n);};};
    ba.onpointerup=ba.onpointercancel=()=>{ba.onpointermove=null;};
    $('rp').onclick=()=>{
      if(!m.paused)return par();
      m.currentTime=a;m.play().catch(()=>{});$('rp').textContent='⏸️ Parar';
      const f=()=>{ra=requestAnimationFrame(f);if(!m.seeking&&(m.ended||m.currentTime>=b||m.currentTime<a-.3)){m.currentTime=a;if(m.paused)m.play().catch(()=>{});}};f();
    };
    pin();ir(a);
  }
  ck.onchange=()=>cr.setAspectRatio(ck.checked?pr:NaN);
  $('re').onclick=()=>{if(!pp){ck.checked=false;cr.setAspectRatio(NaN);}cr.reset();if(vd)mov(0,du,0);};
  $('rg').onclick=()=>{const g=cr.getData(),t=vd&&(a>.05||b<du-.05);fin(RZ({x:g.x/c.width,y:g.y/c.height,w:g.width/c.width,h:g.height/c.height,i:a,f:t?b-a:0},pp),vd?b-a:0);D.close();};
  D.querySelector('[data-x]').onclick=()=>D.close();
  D.onclose=()=>{par();cr?.destroy();m.removeAttribute('src');URL.revokeObjectURL(u);$('rv').replaceChildren();qu?.();};
  $('rv').replaceChildren(m,c);D.showModal();qu=CZ?.(()=>D.close());
  cr=new Cropper(c,{viewMode:1,dragMode:'none',autoCropArea:1,movable:false,zoomable:false,rotatable:false,scalable:false,guides:true,center:false,background:false,toggleDragModeOnDblclick:false,minCropBoxWidth:24,minCropBoxHeight:24,aspectRatio:pp?pr:NaN,...(q?{data:{x:q.x*c.width,y:q.y*c.height,width:q.w*c.width,height:q.h*c.height}}:{})});
}

const cf=d=>CF['_'+d]??={g:0,c:{}};
const DR=()=>Math.min(2,devicePixelRatio||1);
function muro(){
  if(!PN.length){
    const a=screen.width*DR(),b=screen.height*DR(),z=O.h==='a'?VI.cu(a,b,O.r):O.h==='h'?VI.cu(Math.max(a,b),Math.min(a,b),O.r):VI.cu(Math.min(a,b),Math.max(a,b),O.r);
    return{W:z.w,H:z.h,p:[]};
  }
  const h=Math.min(...PN.map(q=>VI.cu(q.w,q.h,O.r).h)),g=Math.round(h*O.g/100),n=Math.ceil(PN.length/O.n),F=[];
  const p=PN.map(q=>({w:Math.max(4,Math.floor(q.w/Math.max(1,Math.floor(q.h/h)))),h}));
  for(let i=0;i<p.length;i+=n){let x=0;const f=p.slice(i,i+n);f.forEach(q=>{q.x=x;q.y=F.length*(h+g);x+=q.w+g;});F.push([f,x-g]);}
  const W=Math.max(...F.map(f=>f[1])),H=F.length*(h+g)-g;
  F.forEach(([f,a])=>f.forEach(q=>{q.x+=(W-a)>>1;q.W=W;q.H=H;}));
  return{W,H,p};
}
function mapa(M){
  const m=$('mp');
  m.style.cssText=M.p.length?'aspect-ratio:'+M.W+'/'+M.H+';width:min(100%,'+Math.round(220*M.W/M.H)+'px)':'';
  m.replaceChildren(...M.p.map((q,i)=>{
    const b=el('button',{type:'button',textContent:(i+1)+(PN[i].p==='me'?' 📍':''),onclick:()=>{SE=SE===PN[i]?null:PN[i];mapa(M);}});
    b.style.cssText='left:'+q.x/M.W*100+'%;top:'+q.y/M.H*100+'%;width:'+q.w/M.W*100+'%;height:'+q.h/M.H*100+'%;opacity:'+(PN[i].x?.4:1);
    b.setAttribute('aria-pressed',SE===PN[i]);
    return b;
  }));
  $('mt').textContent=M.p.length?'Toca una pantalla para moverla, girarla o darle su propio recorte. Iniciar suma este dispositivo.':'Todavia no hay pantallas unidas.';
  const n=PN.indexOf(SE);
  if(n<0){SE=null;return $('pa').replaceChildren();}
  const f=cf(SE.d),r=M.p[n],bo=(t,k,d)=>el('button',{type:'button',textContent:t,disabled:!!d,onclick:()=>{k();pub();}}),mu=j=>()=>{[PN[n],PN[j]]=[PN[j],PN[n]];};
  $('pa').replaceChildren(el('b',{textContent:'Pantalla '+(n+1)}),el('div',{className:'BS1'},bo('⬅️ Mover',mu(n-1),!n),bo('🔄 Girar',()=>{f.g=(f.g+1)%4;}),bo('Mover ➡️',mu(n+1),n===PN.length-1)),
    ...L.filter(x=>x.a).map(x=>{const q=f.c[x.id];return el('div',{className:'BS1'},el('button',{type:'button',textContent:'✂️ '+x.nb.slice(0,24)+(q?': recorte propio ✅':': su parte'),onclick:()=>rec(x,q,r.w/r.h,1,c=>{f.c[x.id]=c;pub();})}),...(q?[bo('↩️ Su parte',()=>{delete f.c[x.id];})]:[]));}));
}
function pub(){
  if(GU||dead)return;
  const M=muro(),l=L.map(SZ),i=AB?Math.max(0,l.findIndex(x=>x.id===AB)):Math.min(VI.i,Math.max(0,l.length-1)),S={l:AB?l.filter(x=>x.id===AB):l,o:O,t0:Date.now(),w:{x:0,y:0,w:M.W,h:M.H,W:M.W,H:M.H,v:1},u:M.p.map((r,n)=>({...r,c:cf(PN[n].d).c}))};
  VI.set(S);
  const d=VI.du(l);
  if(E)VI.set(null);
  T0=Date.now()-d.slice(0,i).reduce((a,b)=>a+b,0);
  if(!AB)S.t0=T0;
  mapa(M);gua();
  clearTimeout(PT);
  PT=setTimeout(()=>PN.forEach((q,n)=>{
    const f=cf(q.d),s={l,o:O,d,t0:T0,w:M.p[n]};
    if(q.p==='me'){GI=f.g;gir();ST?.set({...s,u:[{...s.w,c:f.c}]});}
    else{s.g=f.g;s.c=f.c;const c=V?.conns[q.p];if(c?.open)c.send({t:'w',i:n+1,...s});}
  }),200);
}

const wl=async()=>{try{if(E&&!WL&&!document.hidden){WL=await navigator.wakeLock.request('screen');WL.onrelease=()=>{WL=null;};if(!E)WL.release();}}catch(e){}};
const num=n=>{const b=E.querySelector('b');b.textContent=n;clearTimeout(E.t);E.t=setTimeout(()=>{b.textContent='';},4000);};
const fs=()=>E.requestFullscreen?.().then(()=>{FS=1;E.querySelector('p').textContent='';ori();}).catch(()=>{});
const ori=()=>{const h=(GO||O).h,o=screen.orientation;if(FS&&o?.lock)h==='a'?o.unlock():o.lock(h==='h'?'landscape':'portrait').catch(()=>{});};
const gir=()=>{if(E&&ST)E.querySelector('b').style.transform='rotate('+ST.gir((GO||O).h,GI)*90+'deg)';};
function esc(t){
  const c=el('canvas'),x=el('button',{type:'button',textContent:'✕ Salir',hidden:true,onclick:e=>{e.stopPropagation();cer();}});
  E=el('div',{className:'LE_E'},c,el('b'),el('p',{textContent:t||''}),x);
  E.onclick=()=>{if(!document.fullscreenElement)fs();x.hidden=false;clearTimeout(E.u);E.u=setTimeout(()=>{x.hidden=true;},3000);};
  document.body.append(E);document.body.style.overflow='hidden';
  QA=CZ?.(()=>cer(1));
  fs();wl();VI.set(null);
  GI=0;ST=LE_M(c,fi,now,(w,h)=>{if(w)tam(w,h);});new ResizeObserver(gir).observe(E);
}
function cer(b){
  if(!E)return;
  const e=E;E=null;
  clearTimeout(e.t);clearTimeout(e.u);ST.fin();ST=null;e.remove();
  document.body.style.overflow='';
  if(document.fullscreenElement)document.exitFullscreen().catch(()=>{});
  FS=0;WL?.release();
  if(!b)QA?.();
  QA=null;
  if(GU){GU=false;HC=GO=null;OF=0;CK=[];RB=null;PE.clear();V?.fin();V=null;}
  PN=PN.filter(q=>q.p!=='me');
  pub();
}
let TA=[0,0];
function tam(w,h){
  if(GU){if(TA[0]!==w||TA[1]!==h){TA=[w,h];V?.send({t:'s',w,h,...YO});}return;}
  const q=PN.find(q=>q.p==='me');
  if(q&&(q.w!==w||q.h!==h)){q.w=w;q.h=h;pub();}
}
function ini(){
  if(!L.length)return msg('Agrega un texto o una imagen');
  AB='';$('L').querySelectorAll('details').forEach(d=>{d.open=false;});
  esc();
  if(PN.length){PN.push({p:'me',d:'me',w:innerWidth*DR(),h:innerHeight*DR()});pub();num(PN.length);}
  else ST.set({l:L.map(SZ),o:O,t0:Date.now()});
}

const ped=k=>{if(HC?.open)HC.send({t:'q',k});};
const pin=()=>{if(HC?.open)HC.send({t:'c',a:Date.now()});};
async function man(c,k){
  const b=await fi(k),d=c.db;
  d.bufferedAmountLowThreshold=1<<20;
  d.send(JSON.stringify({k,s:b.size,m:b.type}));
  for(let o=0;o<b.size;o+=65536){
    while(d.bufferedAmount>4<<20&&d.readyState==='open')await new Promise(r=>{d.onbufferedamountlow=r;setTimeout(r,250);});
    d.send(await b.slice(o,o+65536).arrayBuffer());
  }
}
function bin(d,p){
  if(!GU||HC?.peer!==p)return;
  if(typeof d==='string'){
    RB=null;
    try{const h=JSON.parse(d);if(PE.has(h.k)&&h.s>0&&h.s<=VM)RB={k:h.k,s:h.s,m:String(h.m),n:0,b:[]};}catch(e){}
    return;
  }
  if(!RB)return;
  RB.b.push(d);RB.n+=d.byteLength;
  if(RB.n<RB.s)return;
  const b=new Blob(RB.b,{type:RB.m});
  AV.set(RB.k,b);PE.get(RB.k)?.ok(b);PE.delete(RB.k);RB=null;
}
function dat(d,p,c){
  if(!GU){
    if(d.t==='c')c.send({t:'c',a:d.a,b:Date.now()});
    else if(d.t==='q'){if(L.some(x=>x.a===d.k))c.q=(c.q||Promise.resolve()).then(()=>man(c,d.k)).catch(()=>{});}
    else if(d.t==='s'){
      const e=/^[a-z0-9]{6,40}$/.test(d.d||'')?d.d:'p'+nid();
      let q=PN.find(q=>q.p===p)||PN.find(q=>q.d===e&&(q.x||q.v===d.v));
      if(!q){if(PN.length>=24)return;PN.push(q={d:PN.some(q=>q.d===e)?'p'+nid():e});}
      q.p=p;q.v=d.v;
      q.w=nu(d.w,50,16384,800);q.h=nu(d.h,50,16384,400);q.x=0;
      pub();
    }
    return;
  }
  if(d.t==='w'&&!HC?.open){HC=c;CK=[];RB=null;for(let i=0;i<8;i++)setTimeout(pin,i*150);PE.forEach((v,k)=>ped(k));}
  if(c!==HC)return;
  if(d.t==='w'){
    if(!Array.isArray(d.l)||!Array.isArray(d.d)||d.l.length!==d.d.length||d.l.length>60||!d.w)return;
    const l=d.l.map(SZ),w={};
    for(const k of['x','y','w','h','W','H'])w[k]=Math.round(nu(d.w[k],k<'a'?4:k==='w'||k==='h'?4:0,20000,64));
    const h=GO?.h,c={};l.forEach(x=>{const q=x.a&&RZ(d.c?.[x.id],1);if(q)c[x.id]=q;});
    GO=OZ(d.o);GI=nu(d.g,0,3,0)|0;
    ST.set({l,o:GO,d:d.d.map(v=>nu(v,100,36e5,1e3)),t0:nu(d.t0,0,1e14,0),w,u:[{...w,c}]});
    gir();if(h&&h!==GO.h)ori();
    for(const k of AV.keys())if(![...l,...L].some(x=>x.a===k))AV.delete(k);
    l.forEach(x=>x.a&&fi(x.a));
    if(E.n!==d.i){E.n=d.i;num(nu(d.i,1,99,1));}
    if(!FS)E.querySelector('p').textContent=E.requestFullscreen?'Toca para pantalla completa':'';
  }else if(d.t==='n')num(E.n);
  else if(d.t==='c'&&Number.isFinite(d.a)&&Number.isFinite(d.b)){
    const r=Date.now()-d.a;
    CK=[...CK.slice(-11),[r,d.b-d.a-r/2]];
    const m=CK.reduce((x,y)=>y[0]<x[0]?y:x)[1];
    if(Math.abs(m-OF)>3)OF=m;
  }
}
async function vn(){
  if(V)return V;
  const m=await import('/web/js/lib/Vincular.js');
  if(V||dead)return V;
  return V=m.VN1({px:'letrero-',pin:'LE',qr:$('qr'),cd:$('cd'),msg:t=>E&&GU?E.querySelector('p').textContent=t:msg(t),po:{b:1},data:dat,bin,
    open:c=>{
      c.on('close',()=>{
        if(HC===c)HC=null;
        const q=PN.find(q=>q.p===c.peer);
        if(!q)return;
        const t=q.x=Date.now();mapa(muro());
        setTimeout(()=>{if(q.x!==t)return;PN=PN.filter(o=>o!==q);pub();},30000);
      });
      if(GU&&TA[0])c.send({t:'s',w:TA[0],h:TA[1],...YO});
    }});
}
async function unir(){
  const w=$('W');
  w.hidden=!w.hidden;$('un').setAttribute('aria-pressed',!w.hidden);
  if(w.hidden||V)return;
  try{await(await vn()).reset();}catch(e){msg('Error Conexion');}
}
async function ser(c){
  c=String(c).split('#').pop().trim().toUpperCase();
  if(!RE.test(c))return msg('Codigo no valido');
  if(E)return;
  if(V){V.fin();V=null;PN=[];$('W').hidden=true;$('un').setAttribute('aria-pressed',false);}
  GU=true;TA=[0,0];esc('Conectando...');
  const e=E;let r;
  ST.set({l:[],o:O,t0:0});
  try{r=await(await vn()).join(c);}catch(x){r='Error Conexion';}
  if(E!==e||r===true)return;
  cer();msg(r);
}

const B64=b=>new Promise((ok,no)=>{const r=new FileReader();r.onload=()=>ok(r.result);r.onerror=no;r.readAsDataURL(b);});
async function htm(){
  if(!L.length)return msg('Agrega un texto o una imagen');
  msg('Preparando...');
  try{
    const l=L.map(SZ),A={},F={};
    for(const x of l)if(x.a)A[x.a]=A[x.a]||await B64(await fi(x.a));
    for(const n of new Set(l.filter(tx).map(x=>FK[x.f])))F[n]=await B64(await(await fetch(FU[n])).blob());
    const J=v=>JSON.stringify(v).replace(/</g,'\\u003c');
    const b=new Blob(['<!DOCTYPE html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Letrero LED</title><style>html,body{margin:0;height:100%;background:#000;overflow:hidden;cursor:none}canvas{width:100%;height:100%;display:block}p{position:fixed;inset:auto 0 24px;margin:0;text-align:center;color:#fff;font:16px sans-serif;text-shadow:0 0 8px #000;pointer-events:none}<\/style></head><body><canvas></canvas><p>Toca para pantalla completa</p><script>',LE_M.toString(),'\n(',LE_X.toString(),')(',J({l,o:O}),',',J(A),',',J(F),')<\/script></body></html>'],{type:'text/html'});
    const a=el('a',{href:URL.createObjectURL(b),download:'letrero.html'});
    a.click();setTimeout(()=>URL.revokeObjectURL(a.href),60000);
    msg('Guardado: letrero.html');
  }catch(e){msg('Error HTML');}
}

$('ad').prepend(el('button',{type:'button',textContent:'➕ Texto',onclick:()=>mas({t:'Tu texto'})}));
$('pl').append(...PL.map(([t,x])=>el('button',{type:'button',textContent:t,onclick:()=>mas(x)})));
$('go').onclick=ini;$('un').onclick=unir;$('dl').onclick=htm;
$('ai').onclick=()=>$('fi').click();
$('fi').onchange=e=>{const f=[...e.target.files];e.target.value='';sub(f);};
$('jb').onclick=()=>ser($('jn').value);
$('jn').onkeydown=e=>{if(e.key==='Enter')ser(e.target.value);};
$('sc').onclick=async()=>(await vn()).scan(ser);
const fsc=()=>{if(!document.fullscreenElement&&FS)cer();},rz=()=>{if(!E&&VI)pub();},CI=setInterval(pin,8000);
document.addEventListener('fullscreenchange',fsc);
document.addEventListener('visibilitychange',wl);
screen.orientation?.addEventListener('change',rz);
document.addEventListener('contentUnload',()=>{
  cer();dead=true;if($('ro')?.open)$('ro').close();
  [PT,GT,XT].forEach(clearTimeout);clearInterval(CI);
  V?.fin();VI?.fin();
  document.removeEventListener('fullscreenchange',fsc);
  document.removeEventListener('visibilitychange',wl);
  screen.orientation?.removeEventListener('change',rz);
},{once:true});
const AT=import('/web/js/lib/Atras.js').then(m=>{CZ=m.CZ1;}).catch(()=>{});
for(const n in FU)if(n.startsWith('LE')&&![...document.fonts].some(f=>f.family.includes(n)))document.fonts.add(new FontFace(n,'url('+FU[n]+')',{weight:'700'}));
Promise.all([car(),AT]).then(()=>{
  if(dead)return;
  VI=LE_M($('V'),fi,()=>Date.now(),()=>{if(!GU)pub();});
  OP.forEach(q=>$('op').append(cam(O,q,()=>{O.r=+O.r;pub();})));
  OW.forEach(q=>$('wo').append(cam(O,q,()=>{O.n=nu(O.n||1,1,6,1);pub();})));
  $('wo').append(el('button',{type:'button',textContent:'🔢 Ver numeros',onclick:()=>pub()||V?.send({t:'n'})}));
  lista();pub();
  if(RE.test(PRE))ser(PRE);
});
})();
</script>

<a href="web/paginas/apps.html" class="back-button">← Volver a Aplicaciones</a>
