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
<div class="LE_F" id="LE_wo"></div>
<div class="BS1"><input id="LE_jn" placeholder="Codigo de otro letrero" autocomplete="off"><button id="LE_jb">Ser pantalla</button><button id="LE_sc" title="Escanear con la camara">📷</button></div>
</div>
<div class="BS1" id="LE_ad"><button id="LE_ai">🖼️ Imagen o video</button></div>
<input type="file" id="LE_fi" accept="image/*,video/*" multiple hidden>
<div id="LE_L"></div>
<details><summary>⚙️ Opciones</summary><div class="LE_F" id="LE_op"></div></details>
</div>

<script>
(function(){
const $=i=>document.getElementById('LE_'+i);
if(!$('A'))return;
const PRE=String(window.__AN1||'').trim().toUpperCase(),RE=/^LE[A-HJ-NP-Z2-9]{6}$/,VM=60<<20,RU='web/recursos/fuentes/';
const FU={'LE Pixel':'web/adjuntos/Letrero_LED/Pixel.woff2',Ubuntu:RU+'Ubuntu/UbuntuSans-Regular.woff2',Comfortaa:RU+'Comfortaa/font.woff2'},FK={p:'LE Pixel',u:'Ubuntu',c:'Comfortaa'};
const HAS=!!navigator.storage?.getDirectory&&!!window.FileSystemFileHandle?.prototype.createWritable;
let L=[],O,AB='',VI,ST=null,E=null,QA=null,CZ=null,V=null,PN=[],SE=-1,T0=Date.now(),PT=0,GT=0,XT=0,WL=null,FS=0,GU=false,HC=null,GO=null,OF=0,CK=[],RB=null,dead=false;
const AV=new Map(),PE=new Map();

function LE_M(C,fi,now,cb){
  const X=C.getContext('2d'),B=document.createElement('canvas'),Y=B.getContext('2d'),K=document.createElement('canvas'),KT=new Map(),AR=new Map(),FL=new Set(),FN={p:'LE Pixel',u:'Ubuntu',c:'Comfortaa'},EM='"Fluent Emoji Color"';
  let S=null,w=null,W=0,H=0,D=[],TT=0,p=1,ox=0,oy=0,zk=1,uk='',I=0,N=0,raf=0,vis=null;
  const lie=(a,b)=>{const c=document.createElement('canvas');c.width=Math.max(1,Math.ceil(a));c.height=Math.max(1,Math.ceil(b));return c;};
  const cu=(a,b,r)=>{const q=Math.max(1,Math.floor(Math.min(a,b)/r));return{w:Math.floor(a/q),h:Math.floor(b/q)};};
  const mov=x=>x.m==='i'||x.m==='d',vel=x=>H*x.v/4,gr=()=>Math.max(1,Math.round(H/32)),ins=x=>x.o==='n'?0:2*gr();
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
  const dur=x=>mov(x)?Math.round((W+(x.k==='t'?tex(x,now()).w:alt(x)*x.ar))/vel(x)*1e3):x.s*1e3;
  const alt=x=>Math.round((H-2*ins(x))*x.z/100);
  const tex=(x,T)=>{
    const f=new Date(T),s=x.t.replace(/\{hora\}/gi,f.toLocaleTimeString('es',{hour:'2-digit',minute:'2-digit'})).replace(/\{fecha\}/gi,f.toLocaleDateString('es',{weekday:'long',day:'numeric',month:'long'}));
    const m=mov(x),ph=x.r&&!m?Math.floor(T/120)%16:0,aw=W-2*ins(x),ah=alt(x),k=[s,x.f,x.c,x.r,ph,m,aw,ah].join('|'),v=KT.get(x.id);
    if(v&&v.k===k)return v;
    const F=e=>'700 '+e+'px "'+FN[x.f]+'","Ubuntu",'+EM+',sans-serif',c0=lie(1,1).getContext('2d'),A=new Map();
    c0.font=F(100);
    const an=t=>{let n=A.get(t);if(n===undefined)A.set(t,n=c0.measureText(t).width/100);return n;};
    const l0=s.split('\n'),q=c0.measureText(s.replace(/\n/g,' ')),as=Math.max(.3,q.actualBoundingBoxAscent/100),al=as+Math.max(0,q.actualBoundingBoxDescent/100),il=al*1.18;
    const alto=n=>al+(n-1)*il,aj=e=>x.f==='p'&&e>=27?Math.floor(e/27)*27:e;
    let l=l0,e=aj(ah/alto(l.length));
    if(!m)for(let n=ah/al;n>4;n*=.96){
      l=[];e=aj(n);
      for(const r of l0){let a='';for(const u of r.split(' ')){const n=a?a+' '+u:u;if(a&&an(n)*e>aw){l.push(a);a=u;}else a=n;}l.push(a);}
      if(alto(l.length)*e<=ah&&l.every(r=>an(r)*e<=aw))break;
    }
    const c=lie(Math.max(...l.map(an))*e+2,alto(l.length)*e+1),j=c.getContext('2d',{willReadFrequently:true});
    j.font=F(e);j.fillStyle=x.c;
    if(x.r){const n=Math.min(200,Math.max(2,Math.ceil(c.width/(H*.4)))),g=j.createLinearGradient(0,0,c.width,0);for(let i=0;i<=n;i++)g.addColorStop(i/n,'hsl('+(i*45+ph*22.5)%360+' 100% 58%)');j.fillStyle=g;}
    l.forEach((r,i)=>j.fillText(r,Math.round((c.width-an(r)*e)/2),Math.round((i*il+as)*e)));
    const d=j.getImageData(0,0,c.width,c.height),u=d.data;
    for(let i=3;i<u.length;i+=4)u[i]=u[i]>105?255:0;
    j.putImageData(d,0,0);
    const o={k,c,w:c.width,h:c.height,s:++N};
    KT.set(x.id,o);return o;
  };
  const sol=o=>{o.f?.forEach(q=>q.c.close());if(o.v){o.v.pause();URL.revokeObjectURL(o.v.src);}};
  const img=k=>{
    let o=AR.get(k);
    if(o)return o;
    AR.set(k,o={});
    if(AR.size>6)for(const[q,r]of AR){if(vis.has(q))continue;sol(r);AR.delete(q);break;}
    fi(k).then(async b=>{
      if(b.type.startsWith('video/')){
        const v=document.createElement('video');
        v.muted=v.loop=v.playsInline=true;v.src=URL.createObjectURL(b);
        await new Promise((a,z)=>{v.onloadeddata=a;v.onerror=z;v.load();});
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
  const ima=(x,t,T)=>{
    const o=img(x.a),l=x.j==='l'&&!mov(x),h=mov(x)?alt(x):l?Math.max(H,W/x.ar):Math.min(alt(x),(W-2*ins(x))*x.z/100/x.ar),r={w:h*x.ar,h,s:''};
    if(o.v){
      const v=o.v,u=v.duration||1e9,q=t/1e3%u,g=((q-v.currentTime+u*1.5)%u)-u/2;
      if(v.paused)v.play().catch(()=>{});
      if(Math.abs(g)>.4&&Math.abs(T-(o.z||0))>3000){o.z=T;v.currentTime=q;}
      else{const e=Math.abs(g)>.02?1+Math.max(-.3,Math.min(.3,g))*.5:1;if(Math.abs(v.playbackRate-e)>.004)v.playbackRate=e;}
      r.c=v;r.s=T;
    }else if(o.f){
      const n=o.f.length,q=t%o.f[n-1].t,i=n>1?o.f.findIndex(f=>q<f.t):0;
      r.c=o.f[i].c;r.s=x.a+i;
    }
    return r;
  };
  const mar=(x,T)=>{
    const g=gr(),n=Math.floor(T/110),a=Math.ceil(W/g),b=Math.ceil(H/g),t=2*(a+b)-4;
    for(let i=0;i<t;i++){
      const q=i<a?[i,0]:i<a+b-1?[a-1,i-a+1]:i<2*a+b-2?[2*a+b-3-i,b-1]:[0,t-i];
      Y.fillStyle=x.o==='a'?'hsl('+((i*9-n*24)%360+360)%360+' 100% 55%)':((i-n)%4+4)%4<2?'#ffcf33':'#4a2c00';
      Y.fillRect(Math.min(W-g,q[0]*g),Math.min(H-g,q[1]*g),g,g);
    }
  };
  const cua=()=>{
    raf=requestAnimationFrame(cua);
    if(!S||(zk&&!med()))return;
    const T=now(),n=D.length;
    let t=TT?(((T-S.t0)%TT)+TT)%TT:0,i=0;
    while(i<n-1&&t>=D[i])t-=D[i++];
    const x=S.l[i];I=i;
    if(!x){if(uk!=='-'){uk='-';X.fillStyle='#000';X.fillRect(0,0,C.width,C.height);}return;}
    const sg=S.l[(i+1)%n];
    vis=new Set([x.a,sg.a]);
    AR.forEach((o,k)=>{if(o.v&&k!==x.a&&!o.v.paused)o.v.pause();});
    if(sg.a)img(sg.a);
    const P=x.k==='t'?tex(x,T):ima(x,t,T),m=mov(x),ni=x.n&&x.k!=='t';
    const px=m?Math.round(x.m==='i'?W-t*vel(x)/1e3:t*vel(x)/1e3-P.w):Math.round((W-P.w)/2),py=Math.round((H-P.h)/2);
    const q=m||x.e==='n'?1:Math.min(1,Math.round(t/16)/38),on=x.m!=='p'||t%1000<600,u=[i,px,q,on,x.o==='n'?0:Math.floor(T/110),P.s,!!P.c].join();
    if(u===uk)return;
    uk=u;
    const pon=c=>{
      if(!on||!P.c)return;
      c.save();
      if(x.e==='c'&&q<1){c.beginPath();c.rect(0,0,W*q,H);c.clip();}
      if(x.e==='f')c.globalAlpha=q;
      if(x.e==='s')c.translate(0,Math.round(H*(1-q)));
      c.drawImage(P.c,px,py,P.w,P.h);c.restore();
    };
    Y.setTransform(1,0,0,1,0,0);Y.fillStyle=x.b==='#000000'?'#151515':x.b;Y.fillRect(0,0,B.width,B.height);
    Y.translate(-w.x,-w.y);Y.imageSmoothingEnabled=x.k!=='t';Y.imageSmoothingQuality='high';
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
    if(ni){X.imageSmoothingEnabled=true;X.translate(ox,oy);X.scale(p,p);X.translate(-w.x,-w.y);pon(X);}
  };
  const ro=new ResizeObserver(()=>{zk=1;});
  ro.observe(C);cua();
  return{
    cu,du:l=>l.map(dur),
    get i(){return I;},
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
  const P=document.querySelector('p'),wl=()=>navigator.wakeLock?.request('screen').catch(()=>{});
  for(const n in F)document.fonts.add(new FontFace(n,'url('+F[n]+')',{weight:n==='LE Pixel'?'700':'400'}));
  LE_M(document.querySelector('canvas'),k=>fetch(A[k]).then(r=>r.blob()),Date.now).set({...S,t0:Date.now()});
  setTimeout(()=>P.remove(),8000);
  onclick=onkeydown=()=>{
    P.remove();
    if(!document.fullscreenElement)document.documentElement.requestFullscreen?.().then(()=>S.o.h&&screen.orientation.lock('landscape')).catch(()=>{});
  };
  document.onvisibilitychange=()=>{if(!document.hidden)wl();};
  wl();
}

const el=(t,o,...h)=>{const e=Object.assign(document.createElement(t),o);e.append(...h);return e;};
const nid=()=>Array.from(crypto.getRandomValues(new Uint32Array(3)),n=>n.toString(36)).join('');
const nu=(v,a,b,d)=>Number.isFinite(v=+v)?Math.min(b,Math.max(a,v)):d,un=(v,l,d)=>l.includes(v)?v:d,co=(v,d)=>/^#[0-9a-f]{6}$/i.test(v)?v:d;
const SZ=x=>({id:/^\w{1,30}$/.test(x.id||'')?x.id:nid(),k:un(x.k,['t','i','v'],'t'),t:String(x.t??'').slice(0,500),nb:String(x.nb??'').slice(0,80),a:/^a\w{5,30}$/.test(x.a)?x.a:'',ar:nu(x.ar,.05,20,1),f:un(x.f,['p','u','c'],'p'),c:co(x.c,'#ffb000'),r:x.r?1:0,b:co(x.b,'#000000'),j:un(x.j,['m','l'],'m'),n:x.n?1:0,m:un(x.m,['i','d','q','p'],'i'),z:nu(x.z,20,100,100),v:nu(x.v,1,12,4),s:nu(x.s||5,1,600,5),e:un(x.e,['n','c','s','f'],'n'),o:un(x.o,['n','l','a'],'n')});
const OZ=o=>({r:nu(o?.r,16,128,48),f:un(o?.f,['r','c'],'r'),h:o?.h===0?0:1,n:nu(o?.n,1,6,1),g:nu(o?.g,0,20,0)});
const msg=t=>{clearTimeout(XT);$('ms').textContent=t;if(t)XT=setTimeout(()=>{$('ms').textContent='';},6000);};
const now=()=>Date.now()+OF;

const PL=[['➕ Texto',{t:'Tu texto'}],['🟢 Abierto',{t:'ABIERTO',c:'#39ff14',m:'q',o:'l',e:'c'}],['🔴 Cerrado',{t:'CERRADO',c:'#ff2d2d',m:'q'}],['🔥 Oferta',{t:'🔥 OFERTA 🔥',c:'#ffe100',b:'#7a0000',m:'p',o:'l'}],['🧉 Terere',{t:'HAY TERERE 🧉 HIELO 🧊 YUYOS 🌿',c:'#7cff6b'}],['🎂 Cumple',{t:'🎂 FELIZ CUMPLE 🎉',r:1,o:'a'}],['❤️ Te amo',{t:'TE AMO ❤️',c:'#ff4fa3',m:'q',e:'s'}],['🕒 Hora',{t:'{hora}\n{fecha}',c:'#00e5ff',m:'q',s:8}]];
const tx=x=>x.k==='t',mv=x=>x.m==='i'||x.m==='d';
const CA=[
  ['t','Texto. {hora} y {fecha} se actualizan solos','a',tx],
  ['f','Letra',{p:'Pixel',u:'Normal',c:'Redonda'},tx],
  ['c','Color','c',tx],
  ['b','Fondo','c'],
  ['m','Movimiento',{i:'Pasar a la izquierda',d:'Pasar a la derecha',q:'Quieto',p:'Parpadear'}],
  ['v','Velocidad',[1,12],mv],
  ['s','Segundos',[1,600,'number'],x=>!mv(x)],
  ['e','Entrada',{n:'Directa',c:'Cortina',s:'Subir',f:'Fundido'},x=>!mv(x)],
  ['j','Ajuste',{m:'Entera',l:'Llenar'},x=>!tx(x)&&!mv(x)],
  ['z','Tamano',[20,100]],
  ['o','Marco',{n:'Sin marco',l:'Luces',a:'Arcoiris'}],
  ['r','Arcoiris','b',tx],
  ['n','Nitida, sin puntos','b',x=>!tx(x)]
];
const OP=[['r','Cantidad de puntos',{24:'Pocos',32:'Medio',48:'Normal',64:'Muchos',96:'Maximo'}],['f','Forma del punto',{r:'Redondo',c:'Cuadrado'}],['h','Girar a horizontal','b']];
const OW=[['n','Filas',[1,6,'number']],['g','Separacion entre pantallas',[0,20]]];

function cam(x,[k,lb,ty],f){
  let i;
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
  const ar=()=>c.replaceChildren(...CA.filter(q=>!q[3]||q[3](x)).map(q=>cam(x,q,k=>{if(k==='m')ar();if(k==='t')ti();pub();})),
    el('div',{className:'BS1'},bo('⬆️','Subir',i=>mu(i,i-1)),bo('⬇️','Bajar',i=>mu(i,i+1)),bo('📋','Duplicar',i=>L.splice(i+1,0,{...x,id:nid()})),bo('🗑️','Borrar',i=>{L.splice(i,1);AB='';})));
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
const gua=()=>{clearTimeout(GT);GT=setTimeout(()=>{if(!GU)wr('letrero.json',JSON.stringify({l:L,o:O})).catch(()=>msg('Error al guardar'));},500);};
async function car(){
  try{
    const d=await dir(),j=JSON.parse(await(await(await d.getFileHandle('letrero.json')).getFile()).text());
    L=j.l.map(SZ);O=OZ(j.o);
    for await(const n of d.keys())if(n!=='letrero.json'&&!L.some(x=>x.a===n))d.removeEntry(n).catch(()=>{});
  }catch(e){}
  O=O||OZ();
  if(!L.length)L=[SZ({t:'LETRERO LED 💡 cheagana.com',r:1})];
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

const DR=()=>Math.min(2,devicePixelRatio||1);
function muro(){
  if(!PN.length){
    const a=screen.width*DR(),b=screen.height*DR(),z=O.h?VI.cu(Math.max(a,b),Math.min(a,b),O.r):VI.cu(a,b,O.r);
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
    const b=el('button',{type:'button',textContent:(i+1)+(PN[i].p==='me'?' 📍':''),onclick:()=>{if(SE<0||SE===i||SE>=PN.length)SE=SE===i?-1:i;else{[PN[SE],PN[i]]=[PN[i],PN[SE]];SE=-1;}pub();}});
    b.style.cssText='left:'+q.x/M.W*100+'%;top:'+q.y/M.H*100+'%;width:'+q.w/M.W*100+'%;height:'+q.h/M.H*100+'%;opacity:'+(PN[i].x?.4:1);
    b.setAttribute('aria-pressed',SE===i);
    return b;
  }));
  $('mt').textContent=M.p.length?(M.p.length>1?'Toca una pantalla y despues otra para cambiarlas de lugar. ':'')+'Iniciar suma este dispositivo.':'Todavia no hay pantallas unidas.';
}
function pub(){
  if(GU||dead)return;
  const M=muro(),l=L.map(SZ),i=AB?Math.max(0,l.findIndex(x=>x.id===AB)):Math.min(VI.i,Math.max(0,l.length-1)),S={l:AB?l.filter(x=>x.id===AB):l,o:O,t0:Date.now(),w:{x:0,y:0,w:M.W,h:M.H,W:M.W,H:M.H,v:1}};
  VI.set(S);
  const d=VI.du(l);
  if(E)VI.set(null);
  T0=Date.now()-d.slice(0,i).reduce((a,b)=>a+b,0);
  if(!AB)S.t0=T0;
  mapa(M);gua();
  clearTimeout(PT);
  PT=setTimeout(()=>PN.forEach((q,n)=>{
    const s={l,o:O,d,t0:T0,w:M.p[n]};
    if(q.p==='me')ST?.set(s);
    else{const c=V?.conns[q.p];if(c?.open)c.send({t:'w',i:n+1,...s});}
  }),200);
}

const wl=async()=>{try{if(E&&!WL&&!document.hidden){WL=await navigator.wakeLock.request('screen');WL.onrelease=()=>{WL=null;};if(!E)WL.release();}}catch(e){}};
const num=n=>{const b=E.querySelector('b');b.textContent=n;clearTimeout(E.t);E.t=setTimeout(()=>{b.textContent='';},4000);};
const fs=()=>E.requestFullscreen?.().then(()=>{FS=1;E.querySelector('p').textContent='';if((GO||O).h)return screen.orientation.lock('landscape');}).catch(()=>{});
function esc(t){
  const c=el('canvas'),x=el('button',{type:'button',textContent:'✕ Salir',hidden:true,onclick:e=>{e.stopPropagation();cer();}});
  E=el('div',{className:'LE_E'},c,el('b'),el('p',{textContent:t||''}),x);
  E.onclick=()=>{if(!document.fullscreenElement)fs();x.hidden=false;clearTimeout(E.u);E.u=setTimeout(()=>{x.hidden=true;},3000);};
  document.body.append(E);document.body.style.overflow='hidden';
  QA=CZ?.(()=>cer(1));
  fs();wl();VI.set(null);
  ST=LE_M(c,fi,now,(w,h)=>{if(w)tam(w,h);});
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
  if(GU){if(TA[0]!==w||TA[1]!==h){TA=[w,h];V?.send({t:'s',w,h});}return;}
  const q=PN.find(q=>q.p==='me');
  if(q&&(q.w!==w||q.h!==h)){q.w=w;q.h=h;pub();}
}
function ini(){
  if(!L.length)return msg('Agrega un texto o una imagen');
  AB='';$('L').querySelectorAll('details').forEach(d=>{d.open=false;});
  esc();
  if(PN.length){PN.push({p:'me',w:innerWidth*DR(),h:innerHeight*DR()});pub();num(PN.length);}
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
      let q=PN.find(q=>q.p===p);
      if(!q){if(PN.length>=24)return;PN.push(q={p});}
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
    GO=OZ(d.o);
    ST.set({l,o:GO,d:d.d.map(v=>nu(v,100,36e5,1e3)),t0:nu(d.t0,0,1e14,0),w});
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
      if(GU&&TA[0])c.send({t:'s',w:TA[0],h:TA[1]});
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

PL.forEach(([t,x],i)=>{const b=el('button',{type:'button',textContent:t,onclick:()=>mas(x)});if(i)$('ad').append(b);else $('ad').prepend(b);});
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
  cer();dead=true;
  [PT,GT,XT].forEach(clearTimeout);clearInterval(CI);
  V?.fin();VI?.fin();
  document.removeEventListener('fullscreenchange',fsc);
  document.removeEventListener('visibilitychange',wl);
  screen.orientation?.removeEventListener('change',rz);
},{once:true});
import('/web/js/lib/Atras.js').then(m=>{CZ=m.CZ1;}).catch(()=>{});
document.fonts.add(new FontFace('LE Pixel','url('+FU['LE Pixel']+')',{weight:'700'}));
car().then(()=>{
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
