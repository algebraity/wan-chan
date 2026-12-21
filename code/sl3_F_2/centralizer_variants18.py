"""Tensor-preserving C13 flips for structured upper search; no CDCL."""
import hashlib,importlib.util,json,random,sys,time,threading
from pathlib import Path
R=Path(__file__).resolve().parents[2];sp=importlib.util.spec_from_file_location('glue',R/'code/sl3_F_2/centralizer_glue18.py');G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
def packed(T):return [sum(T[i][j][k]<<k for k in range(7)) for i in range(4) for j in range(7)]
TARGET=packed(G.Q)
_LOCK=threading.Lock()
def pack(v):return sum(q<<i for i,q in enumerate(v))
def resum(terms):
 out=[0]*28
 for a,b,c in terms:
  for i in range(4):
   if a>>i&1:
    for j in range(7):
     if b>>j&1:out[7*i+j]^=c
 return out

def build_for(terms):
 assert len(terms)==13 and resum(terms)==TARGET
 known=[]
 for a,b,c in terms:
  A={w.bit_length()-1:bool(a>>i&1) for i,w in enumerate(G.W)};known.append((A,G.lift([(b>>j)&1 for j in range(7)]),G.lift([(c>>j)&1 for j in range(7)])))
 assert all(G.TAU[i][j][k]==sum(int(a[i])*int(b[j])*int(c[k]) for a,b,c in known)%2 for i in(0,1,5,6) for j in range(8) for k in range(8))
 with _LOCK:
  G.KNOWN=known;e,f,meta=G.build()
 meta['variant_terms_sha256']=hashlib.sha256(json.dumps(terms,separators=(',',':')).encode()).hexdigest();return e,f,meta

def main(count=256,seed=913):
 rng=random.Random(seed);D=[tuple(pack(v) for v in t) for t in G.J['terms']];assert resum(D)==TARGET;variants={};flips=0;start=time.time()
 while len(variants)<count and flips<1000000:
  i=rng.randrange(13);m=rng.randrange(3);partners=[j for j in range(13) if j!=i and D[j][m]==D[i][m]]
  if not partners:continue
  j=rng.choice(partners);p,q=[k for k in range(3) if k!=m]
  if rng.randrange(2):p,q=q,p
  X=list(D[i]);Y=list(D[j]);X[p]^=Y[p];Y[q]^=X[q];assert all(X) and all(Y);D[i]=tuple(X);D[j]=tuple(Y);flips+=1
  if flips%10:continue
  C=tuple(sorted(D));assert resum(C)==TARGET
  if C not in variants:
   e,f,meta=build_for(C);variants[C]={'index':len(variants),'terms':C,'raw_bits':meta['raw_factor_variables'],'variables':e.n,'clauses':len(e.clauses),'flag_first_weight':sum(a&1 for a,b,c in C),'sha256':meta['variant_terms_sha256']}
 out={'status':'ALL_C13_VARIANTS_COEFFICIENTWISE_VERIFIED','seed':seed,'flips':flips,'count':len(variants),'seconds':round(time.time()-start,3),'coordinate_shape':[4,7,7],'centralizer_basis':G.W,'quotient_basis':G.B,'target_coefficients':TARGET,'variants':list(variants.values())};(R/'.work/analytic/centralizer13_variants.json').write_text(json.dumps(out,indent=2)+'\n');print('VARIANTS',len(variants),'flips',flips,'seconds',out['seconds'],'firstweights',sorted({v['flag_first_weight'] for v in variants.values()}))
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 256)
