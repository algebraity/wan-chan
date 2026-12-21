"""Preserve all eight larger-relaxation invariant controls, including slot matrices."""
from pathlib import Path
import importlib.util,itertools,json,hashlib,collections
HERE=Path(__file__).resolve().parent
s=importlib.util.spec_from_file_location('V',HERE/'verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C

def solve(cols,target):
 B={}
 for j,g in enumerate(cols):
  v=g;m=1<<j
  while v:
   h=v.bit_length()-1
   if h not in B:B[h]=(v,m);break
   a,n=B[h];v^=a;m^=n
 m=0;v=target
 while v:
  h=v.bit_length()-1;assert h in B
  a,n=B[h];v^=a;m^=n
 assert V.xor(g for j,g in enumerate(cols) if m>>j&1)==target
 return m

def rankrows(m):return len(C.basis(C.span([m>>(8*i)&255 for i in range(8)])))
def packedmat(b,c):return sum((b>>i&1)*(c>>j&1)<<(8*i+j) for i,j in itertools.product(range(8),repeat=2))
def main():
 D=json.loads((HERE/'data.json').read_text());Q=D['canonical_codes'][0]['factor_columns'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];chosen={(1,6,64),(1,6,84),(6,64,113),(6,84,98)};out=[]
 for case in D['cases']:
  E=tuple(case['exceptional_triple'])
  if case['code_index'] or E not in chosen:continue
  G=[];desc=[]
  for t,ss in enumerate(case['slot_domains']):
   B=C.basis(ss['domain_elements'])
   for b,c in itertools.product(B,repeat=2):G.append(C.outer(Q[t],b,c));desc.append((t,b,c))
  constraints=[sum(b<<i for i,b in enumerate(C.necessary(g)[0])) for g in G];K=V.null(constraints);TB={}
  for k in K:
   v=V.xor(g for j,g in enumerate(G) if k>>j&1)
   while v:
    h=v.bit_length()-1
    if h not in TB:TB[h]=v;break
    v^=TB[h]
  tensors=list(TB.values())
  for zz in range(1<<len(tensors)):
   T=V.xor(g for j,g in enumerate(tensors) if zz>>j&1)
   mats=[sum(row<<(8*j) for j,row in enumerate(V.contraction(T,x))) for x in range(1,256)];ranks=[rankrows(m) for m in mats]
   if min(ranks)<4 or any(ranks[y-1]!=6 for y in Y if y not in E):continue
   assert collections.Counter(ranks)=={4:21,6:234} and not any(C.necessary(T)[0])
   coeff=solve(G,T);slotmat=[0]*18
   for j,(t,b,c) in enumerate(desc):
    if coeff>>j&1:slotmat[t]^=packedmat(b,c)
   replay=0
   for t,M in enumerate(slotmat):
    for i in range(8):
     if Q[t]>>i&1:replay^=M<<(64*i)
   assert replay==T
   for t,M in enumerate(slotmat):
    for y in case['slot_domains'][t]['retained_active_inputs']:
     rows=[M>>(8*i)&255 for i in range(8)]
     assert all(not C.dot(r,y) for r in rows)
     assert all(not C.dot(sum((rows[i]>>j&1)<<i for i in range(8)),y) for j in range(8))
   out.append({'code_index':0,'exceptional_triple':list(E),'tensor_rows':[T>>(64*i)&((1<<64)-1) for i in range(8)],'all255_contraction_ranks':ranks,'rank_census':{'4':21,'6':234},'relaxed_slot_matrix_rows':[[M>>(8*i)&255 for i in range(8)] for M in slotmat],'slot_matrix_ranks':[rankrows(M) for M in slotmat],'linear_decomposition_checked_all512':True,'actual_product_decomposition_found':False})
 assert len(out)==8
 p=HERE/'relaxed_tensor_witnesses.json';p.write_text(json.dumps({'scope':'Eight larger homogeneous matrix-relaxation witnesses; not eighteen-product algorithms, no extension-field equivalence asserted','source_data_sha256':V.sha(HERE/'data.json'),'source_sha256':V.sha(Path(__file__)),'witnesses':out},indent=2)+'\n')
 print(json.dumps({'status':'ALL_EIGHT_RELAXATION_WITNESSES_PRESERVED_AND_REPLAYED','records':len(out),'data_sha256':V.sha(p),'full_tensor_coefficient_checks':8*512,'contraction_rank_checks':8*255,'actual_product_algorithms_found':0},indent=2))
if __name__=='__main__':main()
