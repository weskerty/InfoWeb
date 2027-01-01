<meta name="description" content="Pedi moto o coche - Alternativa a Taxi/Bolt/Uber. Gratis, sin cuenta y sin comision">

<style>
#EL *{box-sizing:border-box}
.EL_R{display:flex;flex-wrap:wrap;gap:8px;justify-content:center;align-items:center;margin-bottom:10px}
#EL_A button{font-size:1rem;padding:12px 16px}
#EL_M{height:340px;border-radius:14px;overflow:hidden;border:1px solid rgba(var(--W1),.1)}
#EL_M.leaflet-container{background:#1a1f2e}
#EL_M .leaflet-control-attribution{background:rgba(10,12,20,.75)!important;color:rgba(255,255,255,.45)!important;font-size:.6em!important}
#EL_M .leaflet-control-attribution a{color:rgba(255,255,255,.55)!important}
.EL_I{position:relative;display:flex;align-items:center;justify-content:center;width:38px;height:38px;border-radius:50%;background:#fff;border:2px solid #16a34a;box-shadow:0 2px 6px rgba(0,0,0,.45);font:20px/1 var(--font)}
.EL_I.b{border-color:#ea580c}
.EL_I b{position:absolute;top:-7px;right:-9px;min-width:18px;padding:0 4px;border-radius:9px;background:#16a34a;color:#fff;font:700 11px/18px sans-serif;text-align:center}
.EL_I.b b{background:#ea580c}
#EL_M :is(.leaflet-marker-icon,.EL_I){max-width:none}
#EL_N{margin:10px 0;text-align:center;font-size:.85rem;color:var(--RD_MF)}
#EL_G{display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:10px}
.EL_C{padding:12px;border-radius:14px;background:var(--RD_C2);border:1px solid var(--RD_L)}
.EL_C.on{outline:2px solid var(--RD_BSB)}
.EL_H{display:flex;gap:10px;align-items:center}
.EL_H img{width:42px;height:42px;border-radius:50%;flex:none}
.EL_H b{overflow-wrap:anywhere}
.EL_H small{display:block;color:var(--RD_MF)}
.EL_T{margin:8px 0 0;font-size:.92rem;overflow-wrap:anywhere}
.EL_B{display:flex;gap:6px;margin-top:10px}
.EL_B{flex-wrap:wrap}
.EL_B :is(button,a):first-child,#EL_Y .EL_B>*{flex:1}
#EL_Y{scroll-margin-top:76px;margin-bottom:12px;text-align:center;font-size:1.05rem}
#EL_Y.al{outline:3px solid var(--RD_VD,#16a34a)}
#EL_Y.no{outline:3px solid #ea580c}
#EL_M.pk::after{content:'📍';position:absolute;left:50%;top:50%;transform:translate(-50%,-92%);z-index:900;pointer-events:none;font:44px/1 var(--font)}
#EL_Y button{max-width:100%;overflow-wrap:anywhere}
#EL_D{background:var(--RD_PP,rgb(22,22,30));width:min(420px,calc(100vw - 32px))}
#EL_D label{display:block;margin-bottom:12px;font-size:.9rem}
#EL_D input{display:block;width:100%;max-width:none;margin-top:4px}
#EL_D small{display:block;margin-bottom:14px;color:var(--RD_MF)}
#EL [hidden]{display:none!important}
</style>

<div id="EL">
<h1>🙋 Estoy Libre</h1>
<p>Pedi una moto o un coche: la app llama al que esta mas cerca. Gratis, sin cuenta y sin comision, el precio se arregla por chat.</p>
<div id="EL_Y" class="EL_C" role="status" hidden></div>
<div class="EL_R" id="EL_A"><button data-p="moto"></button><button data-p="coche"></button><button id="EL_L">🟢 Estoy libre</button></div>
<div id="EL_M"></div>
<div id="EL_N" role="status">Conectando...</div>
<div class="EL_R"><button id="EL_U">🎯 Mi ubicacion</button></div>
<div id="EL_G"></div>
<details id="EL_F" hidden><summary>⭐ Mis contactos</summary><div id="EL_FL"></div></details>
<dialog id="EL_D"><h3 id="EL_DT"></h3><label id="EL_DN">Tu nombre<input id="EL_NK" maxlength="24" autocomplete="off"></label><div class="EL_R" id="EL_DS"><button data-s="moto"></button><button data-s="coche"></button></div><label><span id="EL_DL"></span><input id="EL_DX" maxlength="80" autocomplete="off"></label><small id="EL_DI"></small><div class="EL_R"><button id="EL_OK"></button><button id="EL_CX">Cancelar</button></div></dialog>
</div>

<script>
!function(){
const ET='cheagana:libre',TL=600,IH=/^[0-9a-f]{64}$/,GH=/^[0-9b-hjkmnp-z]{6}$/;
const SV={moto:['🏍️','Moto'],coche:['🚗','Coche']};
const $=i=>document.getElementById(i),mk=(t,c,x)=>{const e=document.createElement(t);if(c)e.className=c;if(x!=null)e.textContent=x;return e;};
const BN=(x,f)=>{const b=mk('button','',x);b.type='button';b.onclick=f;return b;};
const LJ=(k,d)=>{try{return JSON.parse(localStorage.getItem(k))||d;}catch(e){return d;}},LW=(k,v)=>{try{localStorage.setItem(k,JSON.stringify(v));}catch(e){}};
const TX=(x,n)=>String(x==null?'':x).replace(/[\s\u0000-\u001f\u061c\u200e\u200f\u202a-\u202e\u2066-\u2069]+/g,' ').trim().slice(0,n);
const UH=h=>Uint8Array.from(h.match(/../g),x=>parseInt(x,16)),TG=(v,k)=>(v.tags.find(t=>t[0]===k)||[])[1];
const KT=(a,o,b,p)=>window.GeoUtils?GeoUtils.haversine(a,o,b,p):0,KE=k=>k<1?Math.round(k*100)*10+' m':k.toFixed(1)+' km',KM=k=>k<1.5?'a 1 km o menos':'a '+(k<20?Math.round(k):Math.round(k/5)*5)+' km';

function EL0(){
  const E={AV:new Map(),MS:new Map(),NO:new Map(),LQ:new Map(),my:null,LL:null,VJ:null,BS:null,gp:null,gx:0,gm:0,LR:0,ms:'',f:null},SN=new Audio('/web/recursos/notificaciones/cat.mp3'),VI=new Set(),RJ=new Set();
  let Q=null,KC=null,SK=null,ti=0,wi=null,WL=null,CH=null,TM=0,TP=0,GT=0,LT=0,LS=[0,0],TC=0,SU=false;
  E.go=()=>Q||(Q=Promise.all([import('/web/js/lib/Salas.js'),import('/web/js/lib/Zonas.js'),import('/web/js/lib/Chat.js'),import('/web/js/lib/MediaUP.js')]).then(async([S,Z,C])=>{
    await S.SL_T0;Object.assign(E,{S,Z,C,N:await S.SL_N1()});
    const k=localStorage.getItem('cw_k')||'';if(IH.test(k))E.me=E.N.getPublicKey(UH(k));
    E.P=S.SL_R1({op:()=>E.f?.(),cl:()=>E.f?.()});
    return E;
  }).catch(e=>{Q=null;throw e;}));
  SN.onpause=()=>{if(SN.loop)setTimeout(()=>{if(SN.loop)SN.play().catch(()=>{});},600);};
  const GA=n=>{
    clearTimeout(GT);SN.loop=n>1;navigator.vibrate?.(Array(n).fill([300,450]).flat());
    if(!n)return SN.pause();
    SN.currentTime=0;SN.play().catch(()=>{});GT=setTimeout(()=>{SN.loop=false;},n*750-300);
  };
  const CP=()=>{
    const w=$('chatw');if(w)E.MS.clear();
    if(!E.my||E.f||w&&!E.LL&&(E.my.m==='l'||E.VJ)){CH?.remove();CH=null;return;}
    if(!CH){CH=mk('a','RD_B1');CH.style.cssText='position:fixed;right:0;top:42%;z-index:30;padding:10px 8px;border-radius:12px 0 0 12px;background:var(--RD_PP,rgba(18,18,28,.95))';document.body.append(CH);}
    const n=E.MS.size;CH.href='#'+E.ru;CH.textContent=E.LL?'🔔 Te llaman':n?'💬 '+n:E.VJ?'✅':E.my.m==='b'?'🔎':E.my.a==null?'📍':'🟢';
  };
  E.chip=CP;
  const UP=()=>E.f?E.f():CP();
  const IV=v=>{
    const t=E.S.SL_NW(),o=E.AV.get(v.pubkey);
    if(v.kind!==30078||TG(v,'d')!==ET||!IH.test(v.pubkey)||v.content.length>600||v.created_at<t-TL||v.created_at>t+120||+TG(v,'expiration')<=t||o&&o.t>=v.created_at||E.AV.size>3000&&!o||!E.N.verifyEvent(v))return;
    let c;try{c=JSON.parse(v.content);}catch(e){return;}
    const g=(v.tags.find(t=>t[0]==='g'&&GH.test(t[1]||''))||[])[1];
    if(!c||!/^[lx]$/.test(c.m)||!g||!Object.hasOwn(SV,c.s))return;
    const[a,b]=E.Z.GD1(g),h=i=>parseInt(v.pubkey.slice(i,i+4),16)/65535-.5;
    E.AV.set(v.pubkey,{p:v.pubkey,t:v.created_at,m:c.m,s:c.s,x:TX(c.x,80),z:c.z?1:0,n:TX(TG(v,'n'),24)||'anon',a,o:b,ma:a+h(0)*.003,mo:b+h(4)*.006});
    UP();
  };
  E.li=s=>{const t=E.S.SL_NW()-TL,bl=E.S.SL_BL();return[...E.AV.values()].filter(n=>n.m==='l'&&n.t>=t&&n.p!==E.me&&!bl.has(n.p)&&(!s||n.s===s));};
  E.su=r=>{
    const n=!!E.f||!!E.my&&E.my.m==='b'&&!E.VJ;
    if(n===SU&&!r)return;SU=n;
    if(!n){E.LR=0;return E.P.x('el-v');}
    E.P.s('el-v',E.S.SL_PV,()=>{const f={kinds:[30078],'#t':[ET],since:E.S.SL_NW()-TL,limit:500};return[f,...E.gp?[{...f,'#g':E.Z.ZB1(E.Z.GE1(...E.gp,4))}]:[]];},IV,(u,c)=>{if(!c&&!E.LR)E.LR=Date.now();UP();});
  };
  const PU=m=>{
    const y=E.my;if(!y||y.m!=='l'||y.a==null)return;
    const g=E.Z.GE1(y.a,y.o,6);
    TM=Math.max(E.S.SL_NW(),TM+1);TP=Date.now();y.g=g;y.z=E.gx?0:1;
    const v=E.N.finalizeEvent({kind:30078,created_at:TM,tags:[['d',ET],['t',ET],...Array.from(g,(_,i)=>['g',g.slice(0,6-i)]),['n',y.n],['expiration',String(TM+TL)]],content:JSON.stringify({m:m||'l',s:y.s,x:y.x,z:y.z})},SK);
    E.P.p(v,E.S.SL_PV,m?null:r=>{if(E.my===y){y.r=r;UP();}});
  };
  const SE=(p,k,i,o)=>{
    const v={kind:20007,created_at:E.S.SL_NW(),tags:[['p',p]],content:JSON.stringify({k,i,...o}),pubkey:KC.PK};
    v.id=E.N.getEventHash(v);E.P.p(KC.GW1(v,p,21059),E.S.SL_PV,()=>{});
  };
  const LA=b=>{const y=E.my;SE(b.p,'q',y.i,{s:y.s,x:y.x,n:y.n,g:E.Z.GE1(y.a,y.o,6)});b.u=Date.now();};
  const LV=()=>{const w=E.VJ,y=E.my;LT=Date.now();LS=[y.a,y.o];SE(w.p,'g',w.i,{a:+y.a.toFixed(5),o:+y.o.toFixed(5),z:E.gx?0:1,r:w.e});},PE=()=>{const w=E.VJ,y=E.my;w.v=Date.now();w.u=(w.u||0)+1;SE(w.p,'v',w.i,{a:+y.a.toFixed(5),o:+y.o.toFixed(5)});};
  const TI=()=>{
    const y=E.my,t=Date.now(),b=E.BS,w=E.VJ;if(!y)return;
    if(w){if(y.m==='l'?t-LT>(KT(y.a,y.o,...LS)>.01?4e3:12e3):!w.r&&w.u<20&&t-w.v>4e3)(y.m==='l'?LV:PE)();if(!(++TC%5))UP();return;}
    if(t>y.f)return E.off();
    if(y.m==='l'){
      if(E.LL&&t-E.LL.t>38e3){E.ms='No contestaste a '+E.LL.n;E.LL=null;GA(0);UP();}
      if(t-TP>24e4)PU();
      return;
    }
    if(b){
      if(t-b.t<(b.k?35e3:9e3)){if(!b.k&&t-b.u>3e3)LA(b);return;}
      SE(b.p,'c',y.i);E.NO.set(b.p,t+(b.k?18e4:6e4));E.BS=null;
    }
    if(t<Math.min(y.w,(E.LR||1/0)+3e3))return;
    const n=E.li(y.s).filter(n=>!(E.NO.get(n.p)>t)).map(n=>({...n,d:KT(y.a,y.o,n.a,n.o)})).sort((a,b)=>a.z-b.z||a.d-b.d||b.t-a.t)[0];
    if(n){E.BS={...n,t};E.LQ.set(n.p,n);LA(E.BS);}
    if(n||b)UP();
  };
  const OC=d=>Number.isFinite(d.a)&&Number.isFinite(d.o)&&Math.abs(d.a)<=90&&Math.abs(d.o)<=180;
  function RQ(p,r){
    let d;try{d=JSON.parse(r.content);}catch(e){return;}
    const y=E.my,i=d&&d.i,b=E.BS,l=E.LL,w=E.VJ;
    if(!y||!/^[0-9a-f]{12}$/.test(i)||r.content.length>500||Math.abs(E.S.SL_NW()-r.created_at)>60)return;
    if(y.m==='l'){
      if(d.k==='q'){
        if(y.a==null)return;
        if(w)return SE(p,w.p===p&&w.i===i?'y':'o',i);
        if(RJ.has(i)||d.s!==y.s||!GH.test(d.g))return SE(p,'n',i);
        if(l)return SE(p,l.p===p&&l.i===i?'k':'o',i);
        const[a,o]=E.Z.GD1(d.g);
        E.LL={p,i,n:TX(d.n,24)||'anon',x:TX(d.x,80),s:y.s,a,o,t:Date.now(),d:KT(y.a,y.o,a,o)};E.ms='';SE(p,'k',i);GA(50);
      }else if(d.k==='c'&&l&&l.p===p&&l.i===i){E.LL=null;GA(0);E.ms=l.n+' cancelo';}
      else if(d.k==='c'&&w&&w.p===p&&w.i===i){E.VJ=null;E.ms=w.n+' cancelo';GA(1);PU();}
      else if(d.k==='v'&&w&&w.p===p&&w.i===i&&OC(d)){w.a=d.a;w.o=d.o;w.e=1;w.d=KT(y.a,y.o,w.a,w.o);LV();}
      else return;
    }else{
      if(i!==y.i||!E.LQ.has(p))return;
      if(d.k==='y'){
        if(w){if(w.p!==p)SE(p,'c',i);return;}
        if(b&&b.p!==p)SE(b.p,'c',i);
        E.VJ={...E.LQ.get(p),i};E.BS=null;E.ms='';GA(4);PE();E.su();
      }else if(d.k==='c'&&w&&w.p===p){E.VJ=null;E.NO.set(p,1/0);E.ms=w.n+' cancelo';GA(1);E.su();}
      else if(d.k==='g'&&w&&w.p===p&&OC(d)){
        Object.assign(w,{a:d.a,o:d.o,z:d.z?1:0,r:d.r,lt:Date.now(),d:KT(y.a,y.o,d.a,d.o)});
        if(!w.z&&w.d<.2&&!w.ll){w.ll=1;E.ms=w.n+' esta llegando';GA(4);}
      }else if(d.k==='f'&&w&&w.p===p){w.f=1;GA(1);}
      else if(!b||b.p!==p)return;
      else if(d.k==='k')b.k=1;
      else if(d.k==='n'||d.k==='o'){E.NO.set(p,d.k==='n'?1/0:Date.now()+6e4);E.BS=null;TI();}
      else return;
    }
    UP();
  }
  E.si=()=>{const l=E.LL;if(!l)return;E.VJ=l;E.LL=null;E.ms='';GA(1);SE(l.p,'y',l.i);LV();setTimeout(()=>{if(E.VJ===l)SE(l.p,'y',l.i);},3000);PU('x');UP();};
  E.no=()=>{const l=E.LL;if(!l)return;RJ.add(l.i);SE(l.p,'n',l.i);E.LL=null;GA(0);UP();};
  E.ya=c=>{const w=E.VJ;if(!w)return;if(c||E.my.m==='l')SE(w.p,c?'c':'f',w.i);E.VJ=null;E.ms='';if(E.my.m==='b')return E.off();PU();UP();};
  const WK=async()=>{if(!E.my||document.hidden||!navigator.wakeLock)return;try{WL=await navigator.wakeLock.request('screen');if(!E.my)WL.release();}catch(e){}};
  const VS=()=>{if(document.hidden||!E.my)return;WK();E.P.v();if(!E.VJ&&Date.now()-TP>2e5)PU();};
  const FN=()=>{const y=E.my;if(E.LL)SE(E.LL.p,'n',E.LL.i);if(E.BS)SE(E.BS.p,'c',y.i);if(!E.VJ)PU('x');},PH=e=>{if(!e.persisted&&E.my)FN();};
  async function IN(v){
    if(VI.has(v.id)||!E.my)return;VI.add(v.id);
    const z=await KC.IN1(v).catch(()=>null);
    if(!z||z.me||z.B||!E.my||E.S.SL_BL().has(z.o))return;
    if(v.kind===21059){if(z.r.kind===20007)RQ(z.o,z.r);return;}
    if(z.r.kind!==14&&z.r.kind!==15||z.r.created_at<E.my.t)return;
    const m=E.C.ME1(z.r,KC.PK),o=E.MS.get(z.o);
    if(E.C.RX1.test(m.x)||$('chatw')||o&&o.t>m.t)return;
    E.MS.set(z.o,{n:TX(m.n,24)||'anon',x:TX(E.C.PM(m),80),t:m.t});
    if(!E.LL)GA(1);UP();
  }
  E.pr=()=>{SN.muted=true;SN.play().then(()=>{SN.pause();SN.currentTime=0;SN.muted=false;},()=>{SN.muted=false;});};
  E.gu=(a,o,x,f)=>{
    const p=!E.gp,y=E.my,w=E.VJ;E.gp=[a,o];E.gx=x;if(p&&E.P)E.su(1);
    if(y&&y.m==='l'){
      y.a=a;y.o=o;
      if(w)w.d=KT(a,o,w.a,w.o);
      else if(y.z!==(x?0:1)||E.Z.GE1(a,o,6)!==y.g&&(f||Date.now()-TP>3e4))PU();
    }
    UP();
  };
  E.ps=c=>{
    const x=c.accuracy<2000?1:0;
    if(E.gm&&c.accuracy>200||!x&&E.gx&&KT(...E.gp,c.latitude,c.longitude)<100)return;
    E.gu(c.latitude,c.longitude,x);
  };
  E.on=y=>{
    SK=UH(E.S.SL_KE());KC=E.C.CI1(E.N,SK);E.me=KC.PK;
    E.my={...y,...y.m==='l'&&E.gp?{a:E.gp[0],o:E.gp[1]}:{},i:E.C.HX(E.C.RB(6)),t:E.S.SL_NW(),w:Date.now()+6e3,f:Date.now()+(y.m==='b'?36e5:432e5)};
    E.NO.clear();E.LQ.clear();E.MS.clear();E.ms='';E.ru=decodeURI(window.__RUTA||'');
    E.P.s('el-yo',E.S.SL_PV,()=>[{kinds:[1059],'#p':[KC.PK],since:E.S.SL_NW()-172800,limit:60},{kinds:[21059],'#p':[KC.PK],since:E.S.SL_NW()-60}],IN);
    PU();WK();E.su();clearInterval(ti);ti=setInterval(TI,1000);if(y.m==='b')TI();
    if(y.m==='l'&&navigator.geolocation)wi=navigator.geolocation.watchPosition(p=>E.ps(p.coords),()=>{},{enableHighAccuracy:true,maximumAge:2000});
    document.addEventListener('visibilitychange',VS);window.addEventListener('pagehide',PH);
  };
  E.off=()=>{
    if(!E.my)return;
    FN();GA(0);clearInterval(ti);if(wi!==null)navigator.geolocation.clearWatch(wi);wi=null;WL?.release().catch(()=>{});WL=null;
    E.my=E.LL=E.VJ=E.BS=null;E.P.x('el-yo');E.su();document.removeEventListener('visibilitychange',VS);window.removeEventListener('pagehide',PH);
    if(E.f)E.f();else{CP();E.fin();}
  };
  E.fin=()=>{if(E.my||E.f)return;window.__EL=null;document.removeEventListener('contentLoaded',CP);Q?.then(()=>E.P.fin(),()=>{});};
  document.addEventListener('contentLoaded',CP);
  return E;
}

const E=window.__EL||(window.__EL=EL0()),D=$('content');
let FI=0,map=null,CG=null,MR={},LN=null,PK=null,QP=null,KW='',KQ='',TD=0,SEL='',KP='',KG='',KY='',KF='',MT=0,MD='l',SS='moto',CZ=null,QZ=null,UW=null,FV=LJ('el_f',{}),T0=Date.now();
const SY=x=>{$('EL_N').textContent=x;},PN=(h,s,w)=>L.divIcon({html:`<div style="font:${s}px/1 var(--font)">${h}</div>`,className:'',iconSize:[s,s],iconAnchor:w});
const IC=(l,n)=>{const e=mk('div','EL_I',SV[l[0].s][0]);if(n)e.append(mk('b','',n));return L.divIcon({html:e,className:'',iconSize:[38,38],iconAnchor:[19,19]});};
async function CHT(p,n){
  try{
    const h=/data-r="([^"]+)"/.exec(await(await fetch('/A/Secret_Chat')).text());if(!h)throw 0;
    const l=LJ('cw_l',[]);if(!l.some(c=>c.k==='p'&&c.i===p)){l.push({k:'p',i:p,n});LW('cw_l',l);}
    E.MS.delete(p);const a=mk('a');a.href='#'+h[1]+'#~p-'+p;document.body.append(a);a.click();a.remove();
  }catch(e){SY('Error Secret Chat');}
}
const ES=(p,n)=>{if(FV[p])delete FV[p];else FV[p]=n;LW('el_f',FV);DR();};
const BQ=n=>{
  if(!confirm('Ocultar a '+n.n+'?'))return 0;
  E.S.SL_BA(n.p);if(E.S.SL_MK()&&confirm('Ocultar para todos?'))E.S.SL_MP(E.P,E.N,[n.p],r=>SY(r===1?'Oculto para todos':'Error al ocultar'));
  DR();return 1;
};
const DI=n=>{const y=E.my,c=PK?null:y&&y.a!=null?[y.a,y.o]:E.gp;return c?KT(...c,n.a,n.o):null;},DT=n=>n.z||E.my?.m==='l'&&!E.gx?'distancia sin confirmar':n.d==null?'':KM(n.d),NM=n=>n.n+' #'+n.p.slice(-4);
function CA(n){
  const c=mk('div','EL_C'+(SEL===n.p?' on':'')),h=mk('div','EL_H'),i=mk('img'),t=mk('div'),b=mk('div','EL_B'),f=BN('⭐',()=>ES(n.p,n.n)),q=BN('🚫',()=>BQ(n));
  c.dataset.p=n.p;i.alt='';i.loading='lazy';i.referrerPolicy='no-referrer';i.src=E.S.SL_AV(n.p);i.onerror=()=>{i.style.visibility='hidden';};
  t.append(mk('b','',n.n),' #'+n.p.slice(-4),mk('small','',[SV[n.s].join(' '),DT(n)].filter(Boolean).join(' · ')));h.append(i,t);
  f.setAttribute('aria-pressed',!!FV[n.p]);f.title='Mis contactos';q.title='Ocultar';
  b.append(BN('💬 Escribir',()=>CHT(n.p,n.n)),f,q);
  c.append(h,...n.x?[mk('p','EL_T',n.x)]:[],b);return c;
}
function YO(){
  const y=E.my,e=$('EL_Y'),l=E.LL,w=E.VJ,b=E.BS,O=y&&y.m==='b'&&!b&&!w?[E.li(y.s).length,E.li(y.s==='moto'?'coche':'moto').length,E.AV.get(E.me)?.m,E.LQ.size]:0,K=JSON.stringify([!!PK,E.gx,O,y&&[y.m,y.r,y.s,y.a==null],E.ms,l&&l.i,w&&w.i+w.p+w.e+w.f,b&&b.p+b.k,[...E.MS]]);
  if(K===KY)return;KY=K;
  e.hidden=!y&&!PK;$('EL_A').hidden=!e.hidden;e.classList.toggle('al',!!l||!!w||!!PK);e.classList.toggle('no',!!y&&y.a==null);
  const R=(...x)=>{const d=mk('div','EL_B');d.append(...x);return d;},T=x=>mk('div','EL_T',x),H=x=>mk('b','',x);
  const VE=(n,x)=>{const a=mk('a','RD_B1','🗺️ '+(x||'Ver donde es'));a.href=GeoUtils.MU1(localStorage.getItem('MA1')||'',n.a,n.o);a.target='_blank';a.rel='noopener';return a;};
  const C=[];
  if(PK){const b=BN('',()=>{
    if(map.getZoom()<14)return map.setZoom(15);
    const c=map.getCenter().wrap(),y=PK;PX();LW('el_g',[c.lat,c.lng]);E.on({...y,a:c.lat,o:c.lng});D1();
  });b.id='EL_PB';C.push(H('📍 Donde te buscamos?'),T('Move el mapa hasta dejar el pin en el lugar'),R(b,BN('Cancelar',()=>PX())));}
  else if(l)C.push(H('🔔 '+NM(l)+' pide '+SV[l.s].join(' ').toLowerCase()),T(DT(l)+(l.x?' · '+l.x:'')),R(BN('✅ Aceptar',E.si),BN('✖️ Rechazar',E.no)),R(VE(l),BN('🚫 No me llames mas',()=>{if(BQ(l))E.no();})));
  else if(w){
    const k=T('');k.id='EL_KM';
    C.push(H(w.f?'🏁 '+NM(w)+' termino el viaje':'✅ '+NM(w)+(y.m==='l'?' te espera':' va hacia vos')),k,T(y.m==='l'?(w.x?'Va: '+w.x+'. ':'')+'Arregla el precio por chat. Si abris otra app, deja de verte en vivo':SV[w.s].join(' ')+(w.x?' · '+w.x:'')+'. Arregla el precio por chat'),R(BN('💬 Abrir chat',()=>CHT(w.p,w.n)),...y.m==='l'?[VE(w,'Como llegar')]:[]),R(BN('🏁 Terminado',()=>E.ya()),BN('✖️ Cancelar',()=>{if(confirm('Cancelar el viaje?'))E.ya(1);})));
  }
  else if(y&&y.m==='b'){
    C.push(H(b?'📞 Llamando a '+NM(b):'🔎 Buscando '+SV[y.s].join(' ').toLowerCase()),T(b?DT(b)+(b.k?' · le esta sonando':''):O[0]?O[3]?'No contesto ninguno, seguimos llamando':'Eligiendo el mas cercano':'No hay '+y.s+' libre. Deja la pagina abierta: llamamos apenas aparezca'));
    if(O&&O[2]==='l')C.push(T('⚠️ Estas libre en otro equipo con esta misma cuenta: uno no puede pedirse a si mismo'));
    const q=y.s==='moto'?'coche':'moto';if(O&&!O[0]&&O[1])C.push(R(BN('Hay '+O[1]+' '+q+' libre: pedir '+q+' '+SV[q][0],()=>{y.s=q;D1();})));
    C.push(R(BN('⏹️ Cancelar',()=>E.off())));
  }
  else if(y&&y.a==null)C.push(H('📍 Falta tu ubicacion'),T('Todavia no figuras libre. Permiti la ubicacion en el navegador, o toca el mapa donde estas'),R(BN('🔄 Reintentar',()=>UB()),BN('⏹️ Cancelar',()=>E.off())));
  else if(y)C.push(H('🟢 Estas libre'),T(SV[y.s].join(' ')+(y.x?' · '+y.x:'')+(y.r===1?' · te suena el gato si te piden':y.r===2?' · ⚠️ sin conexion, reintentando':' · 🕓')),R(BN('⏹️ Terminar',()=>E.off())));
  if(y&&y.m==='l'&&y.a!=null&&!E.gx)C.push(T('📍 Tu ubicacion es aproximada: toca el mapa donde estas'));
  if(E.ms&&y)C.splice(0,0,T('ℹ️ '+E.ms));
  for(const[p,m]of E.MS)C.push(R(BN('💬 '+m.n+': '+m.x,()=>CHT(p,m.n))));
  e.replaceChildren(...C);PB();
  if(l||w&&!E.MS.size)e.scrollIntoView();
}
function DR(){if(!TD&&!FI)TD=setTimeout(()=>{TD=0;D1();},200);}
function D1(){
  if(FI||!E.S)return;
  const l=E.li().map(n=>({...n,d:DI(n)})).sort((a,b)=>a.z-b.z||(a.d??0)-(b.d??0)||b.t-a.t);
  document.querySelectorAll('#EL_A [data-p]').forEach(b=>{const k=b.dataset.p;b.textContent=SV[k][0]+' Pedir '+k+' ('+l.filter(n=>n.s===k).length+')';});
  SY(E.VJ?'':!E.S.SL_PV.some(E.P.o)?'Conectando...':l.length?l.length+(l.length>1?' libres ahora':' libre ahora')+(l[0].d==null?'':', del mas cercano al mas lejano'):Date.now()-T0<4000?'Buscando...':'Nadie libre ahora. Pedi igual: te avisamos apenas haya uno.');
  const W=l.slice(0,40),G=JSON.stringify([W,SEL,FV]);if(G!==KG){KG=G;$('EL_G').replaceChildren(...W.map(CA));}
  const k=Object.entries(FV),F=JSON.stringify([k,l]);
  if(F!==KF){KF=F;$('EL_F').hidden=!k.length;$('EL_FL').replaceChildren(...k.map(([p,n])=>{const a=l.find(y=>y.p===p),r=mk('div','EL_B');r.append(BN((a?'🟢 ':'⚪ ')+TX(n,24)+(a?' · '+SV[a.s].join(' '):''),()=>CHT(p,TX(n,24))),BN('✕',()=>ES(p)));return r;}));}
  YO();
  const y=E.my,w=E.LL||E.VJ,q=y&&y.m==='l',S=w&&w.lt?Math.round((Date.now()-w.lt)/1e3):0;
  if($('EL_KM'))$('EL_KM').textContent=w.f?'':q&&w.e?'A '+KE(w.d)+' del punto de encuentro':!q&&w.lt&&!w.z?'A '+KE(w.d)+' de vos'+(S>25?' · ubicacion de hace '+S+' s':' · en vivo'):DT(w);
  if(!map)return;
  PO('y',E.gp,q?SV[y.s][0]:'🔵',q?34:18);PO('r',y&&!q?[y.a,y.o]:0,'📍',36);PO('w',w?[w.a,w.o]:0,w?q?w.e?'📍':'🙋':SV[w.s][0]:'',36);
  const A=y&&y.a!=null?[y.a,y.o]:E.gp;
  if(w&&A){if(!LN)LN=L.polyline([],{color:'#16a34a',weight:4,dashArray:'2 10'}).addTo(map);LN.setLatLngs([A,[w.a,w.o]]);}else if(LN){LN.remove();LN=null;}
  if(w&&w.i!==KW){KW=w.i;MT=0;}
  if(PK&&!MT&&E.gp&&KQ!==''+E.gp){KQ=''+E.gp;map.setView(E.gp,16,{animate:false});}
  const V=w?[]:l,K=V.map(n=>n.p+n.s+n.a+n.o).join()+(w?w.i+w.a+w.o:'')+A+!!PK;
  if(K===KP)return;KP=K;
  CG.clearLayers();CG.addLayers(V.map(n=>L.marker([n.ma,n.mo],{icon:IC([n]),n,title:n.n}).on('click',()=>{SEL=n.p;D1();document.querySelector(`#EL_G [data-p="${n.p}"]`)?.scrollIntoView({behavior:'smooth',block:'center'});})));
  const X=[...A?[A]:[],...w?[[w.a,w.o]]:l.slice(0,A?3:40).map(n=>[n.ma,n.mo])];
  if(X.length&&!MT&&!PK)map.fitBounds(X,{padding:[45,45],maxZoom:w?16:13,animate:false});
}
const PO=(k,c,h,s)=>{
  let m=MR[k];if(m&&(!c||m.h!==h)){m.remove();m=MR[k]=null;}
  if(!c)return;
  if(!m){m=MR[k]=L.marker(c,{icon:PN(h,s,[s/2,h==='📍'?s*.92:s/2]),interactive:false,zIndexOffset:900}).addTo(map);m.h=h;}
  m.setLatLng(c);
};
const PB=()=>{const b=$('EL_PB');if(b)b.textContent=map.getZoom()<14?'🔍 Acercar':'✅ Buscarme aca';};
const PX=()=>{PK=null;QP?.();QP=null;$('EL_M')?.classList.remove('pk');MT=0;KP='';DR();};
function PI(y){
  PK=y;QP=CZ?.(PX);MT=0;KQ='';$('EL_M').classList.add('pk');
  const g=E.gp||LJ('el_g',null);if(g)map.setView(g,16,{animate:false});
  UB();D1();setTimeout(()=>$('EL_Y')?.scrollIntoView(),350);
}
const SM=c=>{c=c.wrap();E.gm=1;E.gu(c.lat,c.lng,1,1);};
function UB(q){
  if(q){MT=0;KP=KQ='';DR();}
  navigator.geolocation?.getCurrentPosition(p=>{try{localStorage.setItem('UBI','1');}catch(e){}E.ps(p.coords);},()=>{if(!FI&&q)SY('Sin acceso a la ubicacion');},{enableHighAccuracy:true,maximumAge:10000,timeout:12000});
}
function AM(){
  map=L.map('EL_M',{scrollWheelZoom:false,minZoom:3,worldCopyJump:true});
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',{attribution:'© <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',maxZoom:17}).addTo(map);
  CG=L.markerClusterGroup({showCoverageOnHover:false,iconCreateFunction:c=>{const l=c.getAllChildMarkers().map(m=>m.options.n);return IC(l,l.length);}}).addTo(map);
  map.on('click',e=>{if(PK){MT=1;map.panTo(e.latlng);}else if(E.my?.m==='l'&&!E.gx)SM(e.latlng);});
  map.on('zoomend',PB);
  $('EL_M').addEventListener('pointerdown',()=>{MT=1;});
  map.setView(E.gp||[-25.3,-57.5],E.gp?12:9);
}
const LD=()=>{
  const A='web/js/lib/Leaflet/',B='https://cdn.jsdelivr.net/npm/leaflet@1/dist/',C='https://cdn.jsdelivr.net/npm/leaflet.markercluster@1/dist/';
  const js=u=>new Promise((r,n)=>{const s=mk('script');s.src=u;s.onload=r;s.onerror=()=>{s.remove();n();};document.head.append(s);}),S=(f,c)=>js(A+f).catch(()=>js(c+f)),K=(f,c)=>{const l=mk('link');l.rel='stylesheet';l.href=A+f;l.onerror=()=>{l.href=c+f;};document.head.append(l);};
  return Promise.all([window.GeoUtils||js('web/js/lib/GeoUtils.js'),(async()=>{if(!window.L){K('leaflet.css',B);await S('leaflet.js',B);}if(!L.MarkerClusterGroup){K('MarkerCluster.css',C);await S('leaflet.markercluster.js',C);}})()]);
};
const DX=()=>{QZ?.();QZ=null;$('EL_D').close();};
const DY=s=>{SS=s;document.querySelectorAll('#EL_DS [data-s]').forEach(b=>{b.textContent=SV[b.dataset.s].join(' ');b.setAttribute('aria-pressed',b.dataset.s===s);});};
function DA(m,s){
  const l=m==='l',n=localStorage.getItem('cw_n')||'',u=LJ('el_u',{});
  MD=m;DY(s||(Object.hasOwn(SV,u.s)?u.s:'moto'));
  $('EL_DT').textContent=l?'🟢 Estoy libre':SV[s][0]+' Pedir '+s;$('EL_DN').hidden=!!n;$('EL_NK').value=n;$('EL_DS').hidden=!l;
  $('EL_DL').textContent=l?'Detalle (opcional)':'A donde vas (opcional)';$('EL_DX').value=l&&u.x||'';$('EL_DX').placeholder=l?'Ej: 4 lugares, con aire':'Ej: al centro de Luque';$('EL_OK').textContent=l?'Publicar':'Seguir';
  $('EL_DI').textContent=l?'Hace falta tu ubicacion. Todos ven tu nombre y tu zona, a 1 km; el cliente que aceptes te ve en vivo en el mapa. Si te piden suena el gato y decidis si vas. Deja la pagina abierta y la pantalla prendida: con la pantalla apagada desapareces a los 10 minutos.':'Ahora elegis en el mapa donde te buscan. Llamamos al mas cercano y, si no acepta, al siguiente. El punto exacto lo ve solo el que acepta.';
  $('EL_D').showModal();QZ=CZ?.(DX);
}
$('EL_OK').onclick=async()=>{
  const n=TX($('EL_NK').value,24),b=$('EL_OK'),y={m:MD,s:SS,x:TX($('EL_DX').value,80),n};if(!n)return $('EL_NK').focus();
  E.pr();b.disabled=true;
  try{
    await(MD==='l'?E.go():GO());if(FI)return;
    localStorage.setItem('cw_n',n);if(MD==='l')LW('el_u',{s:y.s,x:y.x});
    DX();if(MD==='l'){E.on(y);UB();D1();}else PI(y);
  }catch(e){SY('Error de conexion');DX();}
  finally{b.disabled=false;}
};
$('EL_CX').onclick=DX;$('EL_D').addEventListener('close',()=>{QZ?.();QZ=null;});
$('EL_L').onclick=()=>DA('l');$('EL_U').onclick=()=>UB(1);
document.querySelectorAll('#EL_A [data-p]').forEach(b=>{b.textContent=SV[b.dataset.p][0]+' Pedir '+b.dataset.p;b.onclick=()=>DA('b',b.dataset.p);});
document.querySelectorAll('#EL_DS [data-s]').forEach(b=>b.onclick=()=>DY(b.dataset.s));
E.f=DR;E.chip();
let RL=null;
const GO=()=>RL||(RL=Promise.all([E.go(),LD()]).then(()=>{
  if(FI)return;
  UW=E.S.SL_MW(E.P,E.N,DR);AM();E.su();D1();
  if(localStorage.getItem('UBI')==='1')UB();
}).catch(e=>{RL=null;throw e;}));
const TN=setInterval(DR,30000);setTimeout(DR,4500);
D.addEventListener('contentUnload',()=>{FI=1;clearInterval(TN);clearTimeout(TD);if($('EL_D').open)$('EL_D').close();UW?.();QP?.();map?.remove();map=null;E.f=null;if(E.P)E.su();E.fin();},{once:true});
import('/web/js/lib/Atras.js').then(m=>{CZ=m.CZ1;});
GO().catch(()=>{if(!FI)SY('Error de conexion');});
}();
</script>

<h2>Como funciona</h2>

<p>🏍️ Elegi <b>Pedir moto</b> o <b>Pedir coche</b> y marca en el mapa donde te buscan. La app busca entre todos los que estan libres y llama al mas cercano: si no acepta, llama al siguiente. Cuando uno acepta les suena el gato a los dos y lo ves venir en el mapa.</p>

<p>🟢 Si tenes moto o coche, toca <b>Estoy libre</b> con la ubicacion prendida y deja la pagina abierta. Cuando te pidan ves a que distancia esta y decidis si vas.</p>

<p>💬 El precio se arregla por <b>Secret Chat</b>. ⭐ Guarda a tus choferes de confianza para escribirles directo.</p>

<a href="web/paginas/apps.html" class="back-button">← Volver a Aplicaciones</a>
