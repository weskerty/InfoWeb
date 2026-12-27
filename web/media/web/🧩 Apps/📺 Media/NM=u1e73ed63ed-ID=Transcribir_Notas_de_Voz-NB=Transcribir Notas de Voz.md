<div style="text-align:center;position:relative;padding-top:0;margin-top:0">
<style>
.tn-st{color:rgba(var(--W1),.75);font-size:1.3em;font-weight:600;margin:10px 0 6px}
.tn-nt{color:rgba(var(--W1),.45);font-size:.8em;max-width:440px;margin:0 auto 16px;line-height:1.5}
.tn-dz{max-width:420px;margin:0 auto 10px}
.tn-op{display:flex;gap:10px;justify-content:center;align-items:center;flex-wrap:wrap;margin:0 auto 14px;color:rgba(var(--W1),.7);font-size:.85em}
.tn-cd{border-radius:14px;padding:14px 16px;margin:10px auto;max-width:560px;text-align:left;border:1px solid rgba(var(--W1),.13);background:rgba(var(--W1),.06)}
.tn-nm{font-weight:700;color:var(--RD_F);word-break:break-all}
.tn-ms{color:rgba(var(--W1),.55);font-size:.82em;margin:4px 0}
.tn-tx{color:var(--RD_F);white-space:pre-wrap;line-height:1.6;margin-top:8px;user-select:text}
.tn-ac{display:flex;gap:8px;flex-wrap:wrap;margin-top:10px}
.tn-cd .wait-anim{width:40px;height:40px}
.tn-av{max-width:440px;margin:0 auto 12px;padding:8px 12px;border-radius:12px;border:1px solid var(--RD_L);background:rgba(var(--W1),.06);color:var(--RD_F2);font-size:.88rem}
.tn-av a{color:var(--RD_A);font-weight:600}
.tn-mo{color:rgba(var(--W1),.5);font-size:.8em;margin:0 auto 12px}
</style>

<div style="font-size:2.8rem;margin:0 auto 4px;line-height:1.2">🎙️</div>
<div class="tn-st">Transcribir Notas de Voz</div>
<div class="tn-nt">Pasa audios a texto en tu dispositivo, sin subirlos. Compartilos desde WhatsApp o elegilos aca. La primera vez se descarga el modelo (unos 250 MB), despues queda guardado.</div>
<p class="tn-av" id="tn-av" hidden></p>
<label class="DZ1 tn-dz" id="tn-dz">🎧 Toca o arrastra audios aca<input type="file" id="tn-in" accept="audio/*,video/*" multiple hidden></label>
<div class="tn-op"><button id="tn-rc">⏺️ Grabar</button><label><input type="checkbox" id="tn-ts"> Con tiempos</label></div>
<div class="tn-mo" id="tn-mo" hidden></div>
<div id="tn-ls"></div>

<script>
(function(){
const $=i=>document.getElementById(i),ID='Transcribir_Notas_de_Voz',TN_M={m:'onnx-community/whisper-small',e:'encoder_model_quantized.onnx',d:'decoder_model_merged_quantized.onnx'};
const WA=window.__CFG?.waitAnim||'';
const TN_SRC=`import{pipeline}from'https://cdn.jsdelivr.net/npm/@huggingface/transformers@4.3.2/+esm';
let P=null;
self.onmessage=async e=>{const{id,a,ts}=e.data;
try{P??=pipeline('automatic-speech-recognition','onnx-community/whisper-small',{dtype:'q8',device:'wasm',progress_callback:p=>{if(p.status==='progress'&&p.total)self.postMessage({id,t:'p',f:p.file,l:p.loaded,n:p.total})}});
const asr=await P;self.postMessage({id,t:'r'});
self.postMessage({id,t:'ok',o:await asr(a,{language:'spanish',task:'transcribe',chunk_length_s:30,stride_length_s:5,return_timestamps:ts})});
}catch(x){P=null;self.postMessage({id,t:'er',m:String(x&&x.message||x)})}};`;
let TN_W=null,TN_Q=Promise.resolve(),TN_N=0,TN_R=null,TN_S=null,I0={n:''},TN_X0=false,TN_SS=null,TN_CB=null,TN_BZ=false;
const TN_H={};
function TN_W1(){
  if(!TN_W){
    TN_W=new Worker(URL.createObjectURL(new Blob([TN_SRC],{type:'text/javascript'})),{type:'module'});
    TN_W.onmessage=e=>TN_H[e.data.id]?.(e.data);
  }
  return TN_W;
}
const TN_T=s=>{s=Math.max(0,Math.round(s||0));return Math.floor(s/60)+':'+String(s%60).padStart(2,'0')};
function TN_B(c,t,f){const b=document.createElement('button');b.textContent=t;b.onclick=f;c.append(b);return b}
async function TN_D(f){
  const ac=new AudioContext({sampleRate:16000});
  try{
    const b=await ac.decodeAudioData(await f.arrayBuffer());
    const a=new Float32Array(b.length);
    for(let c=0;c<b.numberOfChannels;c++){const d=b.getChannelData(c);for(let i=0;i<d.length;i++)a[i]+=d[i]/b.numberOfChannels}
    return a;
  }finally{ac.close()}
}
const TN_NV=()=>I0.n==='py'&&!TN_X0;
const TN_64=u=>{let s='';for(let i=0;i<u.length;i+=32768)s+=String.fromCharCode.apply(null,u.subarray(i,i+32768));return btoa(s)};
const TN_PG=(m,pr,d)=>{pr[d[0]]=[d[1],d[2]];if(/^Preparando/.test(d[0])){m.textContent=`${d[0]} ${d[2]?Math.round(d[1]/d[2]*100):0}%`;return}let l=0,t=0;for(const k in pr)if(!/^Preparando/.test(k)){l+=pr[k][0];t+=pr[k][1]}m.textContent=`Descargando modelo ${t?Math.round(l/t*100):0}% (${Math.round(t/1048576)} MB, una sola vez)`};
async function TN_S1(){
  if(!TN_SS)TN_SS=window.IA1(ID,'tr',TN_M,o=>TN_CB?.(o)).then(async s=>{const o=await s.listo;if(o.e){s.cerrar();throw new Error(o.e)}return s});
  try{return await TN_SS}catch(e){TN_SS=null;throw e}
}
async function TN_N1(a,ts,m,tx){
  const pr={};
  TN_CB=o=>{if(o.d)TN_PG(m,pr,o.d);else if(o.p)m.textContent=`Duracion ${TN_T(o.p[1])} · Transcribiendo con la app ${o.p[1]?Math.round(o.p[0]/o.p[1]*100):0}%`;else if(o.t)tx.textContent+=ts?`[${TN_T(o.t[0])}] ${o.t[2]}\n`:o.t[2]+' '};
  const s=await TN_S1(),b=new Int16Array(a.length);
  m.textContent=`Duracion ${TN_T(a.length/16000)} · Transcribiendo con la app...`;
  for(let i=0;i<a.length;i++)b[i]=Math.max(-1,Math.min(1,a[i]))*32767;
  const u=new Uint8Array(b.buffer);
  for(let i=0;i<u.length;i+=960000){const r=await s.pedir({a:TN_64(u.subarray(i,i+960000))});if(r.e)throw new Error(r.e)}
  const r=await s.pedir({r:1});
  if(r.e)throw new Error(r.e);
  return ts?r.o.map(k=>`[${TN_T(k[0])}] ${k[2]}`).join('\n'):r.o.map(k=>k[2]).join(' ');
}
async function TN_WB(a,ts,m){
  const du=TN_T(a.length/16000),id=++TN_N,pr={};
  m.textContent=`Duracion ${du} · Preparando modelo...`;
  const o=await new Promise((ok,er)=>{
    TN_H[id]=d=>{
      if(d.t==='p'){pr[d.f]=[d.l,d.n];let l=0,t=0;for(const k in pr){l+=pr[k][0];t+=pr[k][1]}m.textContent=`Descargando modelo ${Math.round(l/t*100)}% (${Math.round(t/1048576)} MB, una sola vez)`}
      else if(d.t==='r')m.textContent=`Duracion ${du} · Transcribiendo...`;
      else{delete TN_H[id];d.t==='ok'?ok(d.o):er(new Error(d.m))}
    };
    TN_W1().postMessage({id,a,ts},[a.buffer]);
  });
  return ts&&o.chunks?o.chunks.map(k=>`[${TN_T(k.timestamp[0])}] ${k.text.trim()}`).join('\n'):(o.text||'').trim();
}
async function TN_MO(){
  const e=$('tn-mo');
  if(!TN_NV()){e.hidden=true;return}
  try{
    const s=await window.IA1(ID,'tr',{l:1}),o=await s.listo;s.cerrar();
    const z=(o.l||[]).reduce((a,k)=>a+k[1],0);
    e.hidden=!z;if(!z)return;
    const b=document.createElement('button');b.textContent=`🗑️ Borrar modelo de la app (${Math.round(z/1048576)} MB)`;
    b.onclick=async()=>{if(TN_BZ)return;TN_SS?.then(s=>s.cerrar(),()=>{});TN_SS=null;for(const[k]of o.l){const t=await window.IA1(ID,'tr',{x:k});await t.listo.catch(()=>{});t.cerrar()}TN_MO()};
    e.replaceChildren(b);
  }catch{e.hidden=true}
}
function TN_A1(f){
  const c=document.createElement('div');c.className='tn-cd';
  const n=document.createElement('div');n.className='tn-nm';n.textContent=f.name;
  const m=document.createElement('div');m.className='tn-ms';m.textContent='En espera...';
  const w=document.createElement('div');
  if(WA){const i=document.createElement('img');i.className='wait-anim';i.src=WA;i.alt='';w.append(i)}
  const tx=document.createElement('div');tx.className='tn-tx';
  c.append(n,m,w,tx);$('tn-ls').prepend(c);
  const ts=$('tn-ts').checked;
  TN_Q=TN_Q.then(async()=>{
    TN_BZ=true;
    try{
      m.textContent='Leyendo audio...';
      const a=await TN_D(f);
      let t=null;
      if(TN_NV())try{t=await TN_N1(a,ts,m,tx)}catch(e){if(!/sin motor/.test(e.message)){TN_SS?.then(s=>s.cortar(),()=>{});TN_SS=null;throw e}TN_X0=true;tx.textContent='';$('tn-mo').hidden=true}
      if(t===null)t=await TN_WB(a,ts,m);
      w.remove();
      tx.textContent=t||'(sin voz detectada)';
      m.textContent='Listo';
      if(TN_NV()&&$('tn-mo').hidden)TN_MO();
      const ac=document.createElement('div');ac.className='tn-ac';c.append(ac);
      TN_B(ac,'📋 Copiar',async e=>{try{await navigator.clipboard.writeText(t);e.target.textContent='✅ Copiado'}catch{}});
      if(navigator.share)TN_B(ac,'📤 Compartir',()=>navigator.share({text:t}).catch(()=>{}));
    }catch(e){w.remove();m.textContent='Error Audio '+(e&&e.message||'').slice(0,80)}
    TN_BZ=false;TN_CB=null;
  });
}
const TN_F=fl=>{for(const f of fl)TN_A1(f)};
const dz=$('tn-dz');
$('tn-in').onchange=e=>{TN_F(e.target.files);e.target.value=''};
dz.ondragover=e=>{e.preventDefault();dz.classList.add('on')};
dz.ondragleave=()=>dz.classList.remove('on');
dz.ondrop=e=>{e.preventDefault();dz.classList.remove('on');TN_F(e.dataTransfer.files)};
const TN_X=()=>{TN_S?.getTracks().forEach(t=>t.stop());TN_S=null};
$('tn-rc').onclick=async e=>{
  const b=e.target;
  if(TN_R){TN_R.stop();return}
  try{
    TN_S=await navigator.mediaDevices.getUserMedia({audio:true});
    const ch=[];TN_R=new MediaRecorder(TN_S);
    TN_R.ondataavailable=d=>ch.push(d.data);
    TN_R.onstop=()=>{TN_X();TN_R=null;b.textContent='⏺️ Grabar';TN_A1(new File(ch,'Grabacion '+new Date().toLocaleTimeString('es-PY')+'.webm',{type:ch[0]?.type||'audio/webm'}))};
    TN_R.start();b.textContent='⏹️ Detener';
  }catch{TN_X();b.textContent='⏺️ Grabar'}
};
document.addEventListener('contentUnload',()=>{if(TN_R){TN_R.onstop=null;TN_R.stop();TN_R=null}TN_X();TN_W?.terminate();TN_W=null;TN_SS?.then(s=>s.cortar(),()=>{});TN_SS=null},{once:true});
(window.IA0?Promise.resolve():new Promise(r=>{const s=document.createElement('script');s.src='web/js/lib/IA.js';s.onload=s.onerror=r;document.head.append(s)})).then(()=>{if(window.IA0){I0=window.IA0;I0.av($('tn-av'),1)}TN_MO()});
(async()=>{
  try{
    const C={cacheName:'share-pending'},r=await caches.match('/__share_data',C);
    if(!r||Date.now()>+r.headers.get('X-Expires'))return;
    const b=(await r.json()).files.filter(x=>/^(audio|video)\//.test(x.type)||/\.(ogg|opus|oga|m4a|mp3|wav|aac|amr|webm|mp4)$/i.test(x.name||''));
    if(!b.length)return;
    const f=await Promise.all(b.map(async x=>new File([await(await caches.match(x.key,C)).blob()],x.name||'audio',{type:x.type||''})));
    await caches.delete('share-pending');
    TN_F(f);
  }catch{}
})();
})();
</script>

<script type="text/python" id="tr">
import sys,os,re,json,base64,hashlib,zipfile,time,shutil,platform,zlib,urllib.request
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
class W:
    def __init__(s,q):
        import numpy as np,onnxruntime as ort
        r=q['m']
        if not RR.match(r) or not RF.match(q['e']) or not RF.match(q['d']):raise Exception('modelo')
        b,u=os.path.join(H,'t',r.replace('/','_')),'https://huggingface.co/'+r+'/resolve/main/'
        g,p,v=[json.load(open(DL(u+f,os.path.join(b,f),f))) for f in ('generation_config.json','preprocessor_config.json','vocab.json')]
        so=ort.SessionOptions();so.log_severity_level=3
        s.E,s.D=[ort.InferenceSession(DL(u+'onnx/'+f,os.path.join(b,f),f),so,providers=['CPUExecutionProvider']) for f in (q['e'],q['d'])]
        s.np,s.N=np,p.get('feature_size',80)
        s.EOT,s.SOT,s.NT=g['eos_token_id'],g['decoder_start_token_id'],g['no_timestamps_token_id']
        s.TB,s.NS,s.MI=s.NT+1,s.NT-1,g.get('max_initial_timestamp_index',50)
        s.P=[s.SOT,g['lang_to_id']['<|es|>'],g['task_to_id']['transcribe']]
        s.SU,s.BS=g.get('suppress_tokens',[]),g.get('begin_suppress_tokens',[])
        bs=list(range(33,127))+list(range(161,173))+list(range(174,256));cs=bs[:];n=0
        for x in range(256):
            if x not in bs:bs.append(x);cs.append(256+n);n+=1
        m={chr(c):x for x,c in zip(bs,cs)};s.V={i:bytes(m[c] for c in t) for t,i in v.items() if i<s.EOT}
        s.PI=[i for i in s.D.get_inputs() if i.name.startswith('past_key_values')]
        s.PO=['past_key_values'+o.name[7:] for o in s.D.get_outputs()[1:]]
        hz=lambda x:np.where(x<15,200*x/3,1000*np.exp((x-15)*np.log(6.4)/27))
        ml=lambda f:3*f/200 if f<1000 else 15+27*np.log(f/1000)/np.log(6.4)
        f=hz(np.linspace(ml(0),ml(8000),s.N+2));k=np.linspace(0,8000,201);d=np.diff(f);x=f[:,None]-k[None,:]
        s.MF=(np.maximum(0,np.minimum(-x[:-2]/d[:-1,None],x[2:]/d[1:,None]))*(2/(f[2:]-f[:-2]))[:,None]).astype(np.float32)
        s.HW=np.hanning(401)[:-1]
    def TX(s,t):
        return b''.join(s.V.get(i,b'') for i in t).decode('utf-8','replace')
    def LM(s,a):
        np=s.np
        x=np.lib.stride_tricks.sliding_window_view(np.pad(a,200,mode='reflect'),400)[::160]
        m=np.log10(np.maximum(s.MF@(np.abs(np.fft.rfft(x*s.HW,axis=1))**2).T,1e-10))[:,:-1]
        return ((np.maximum(m,m.max()-8)+4)/4).astype(np.float32)[None]
    def LS(s,x):
        np=s.np;m=x.max()
        return m if m==-np.inf else m+np.log(np.exp(x-m).sum())
    def GN(s,e,T):
        np=s.np
        f={'input_ids':np.array([s.P],np.int64),'encoder_hidden_states':e,'use_cache_branch':np.array([False])}
        for i in s.PI:f[i.name]=np.zeros((1,i.shape[1],0,i.shape[3]),np.float32)
        K,t,L,ns={},[],0.,0.
        while len(t)<224:
            o=s.D.run(None,f)
            if not K:
                z=o[0][0,0].astype(np.float64);ns=float(np.exp(z[s.NS]-s.LS(z)));K.update(zip(s.PO,o[1:]))
            else:K.update((k,v) for k,v in zip(s.PO,o[1:]) if '.decoder.' in k)
            g=o[0][0,-1].astype(np.float64);g[s.SU]=-np.inf;g[s.NT]=-np.inf
            if not t:g[s.BS]=-np.inf;g[:s.TB]=-np.inf;g[s.TB+s.MI+1:]=-np.inf
            else:
                a=t[-1]>=s.TB;b=len(t)<2 or t[-2]>=s.TB
                if a:
                    if b:g[s.TB:]=-np.inf
                    else:g[:s.EOT]=-np.inf
                w=[x for x in t if x>=s.TB]
                if w:g[s.TB:w[-1] if a and not b else w[-1]+1]=-np.inf
            l=g-s.LS(g)
            if s.LS(l[s.TB:])>l[:s.TB].max():g[:s.TB]=-np.inf;l=g-s.LS(g)
            if T:
                p=np.exp((l-l.max())/T);q=int(np.random.choice(len(p),p=p/p.sum()))
            else:q=int(g.argmax())
            L+=l[q]
            if q==s.EOT:break
            t.append(q)
            f={'input_ids':np.array([[q]],np.int64),'encoder_hidden_states':e,'use_cache_branch':np.array([True]),**K}
        return t,L/(len(t)+1),ns
    def RN(s,a):
        np=s.np;n,k,r,tm=len(a),0,[],time.time()
        while k<n-1600:
            c=a[k:k+480000];c=np.pad(c,(0,480000-len(c)))
            e=s.E.run(None,{s.E.get_inputs()[0].name:s.LM(c)})[0]
            for T in (0,.2,.4,.6,.8,1):
                t,lp,ns=s.GN(e,T);x=s.TX(t).encode()
                if ns>.6 and lp<-1 or len(x)<=2.4*len(zlib.compress(x)) and lp>=-1 or T==1:break
            m=min(480000,n-k);o=k/16000
            if ns>.6 and lp<-1:t=[]
            tb=[x>=s.TB for x in t];j=[i+1 for i in range(len(t)-1) if tb[i] and tb[i+1]];se=tb[-2:]==[False,True]
            if j:
                if se:j.append(len(t))
                p=0
                for i in j:
                    v=t[p:i];x=s.TX(v).strip()
                    if x:z=[round(o+(v[0]-s.TB)*.02,2),round(o+(v[-1]-s.TB)*.02,2),x];r.append(z);O(t=z)
                    p=i
                k+=m if se else max(320,(t[p-1]-s.TB)*320)
            else:
                x=s.TX(t).strip()
                if x:z=[round(o,2),round(o+m/16000,2),x];r.append(z);O(t=z)
                k+=m
            O(p=[round(min(k,n)/16000,1),round(n/16000,1)])
        return r,int((time.time()-tm)*1000)
def SZ(p):
    return sum(os.path.getsize(os.path.join(a,f)) for a,_,l in os.walk(p) for f in l)
def LS():
    m=os.path.join(H,'t')
    return [[d.replace('_','/',1),SZ(os.path.join(m,d))] for d in sorted(os.listdir(m))] if os.path.isdir(m) else []
def main():
    S,A=None,[]
    while True:
        l=sys.stdin.readline()
        if not l or l.strip()=='q':return
        try:q=json.loads(l)
        except ValueError:continue
        try:
            if 'm' in q:
                RT();S=W(q);O(s=1)
            elif 'a' in q:
                A.append(base64.b64decode(q['a']));O(s=sum(len(x) for x in A)//2)
            elif 'r' in q:
                if not S:raise Exception('sin modelo')
                b=b''.join(A);A=[]
                r,ms=S.RN(S.np.frombuffer(b,'<i2').astype(S.np.float32)/32768)
                O(o=r,ms=ms)
            elif 'l' in q:O(l=LS())
            elif 'x' in q:
                x=q['x']
                if RR.match(x):
                    k=os.urandom(16).hex();O(cf=['Borrar '+x.split('/')[-1]+' de este equipo?',k])
                    if sys.stdin.readline().strip()==k+'1':shutil.rmtree(os.path.join(H,'t',x.replace('/','_')),ignore_errors=True)
                O(l=LS())
        except Exception as e:A=[];O(e=str(e)[:200])
main()
</script>

</div>

<div id="ads"></div>
