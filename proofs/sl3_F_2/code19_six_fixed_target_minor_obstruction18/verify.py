"""Six full affine preimage covers with ordinary (unreduced) minor XOR=1."""
from pathlib import Path
import importlib.util,itertools,json,hashlib,time,functools
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
VP=ROOT/'proofs/sl3_F_2/six_low_rankone_minor_obstruction18/verify.py';s=importlib.util.spec_from_file_location('V',VP);V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C
IP=ROOT/'proofs/sl3_F_2/code19_six_relaxed_gl8_equivalence18/input.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def affine_minors(slots,entries,m):
 mons=[(),*[(i,) for i in range(m)],*[(i,i) for i in range(m)],*itertools.combinations(range(m),2)];ix={v:i for i,v in enumerate(mons)}
 @functools.lru_cache(None)
 def prod(a,b):
  v=0
  for i in range(m+1):
   if a>>i&1:
    for j in range(m+1):
     if b>>j&1:
      mi=tuple(sorted([k-1 for k in (i,j) if k]));v^=1<<ix[mi]
  return v
 P=[];labels=[]
 for sl in slots:
  d=len(sl['domain_basis']);M=[entries[j] for j in sl['coefficient_parameter_indices']]
  for a,b in itertools.combinations(range(d),2):
   for c,e in itertools.combinations(range(d),2):P.append(prod(M[a*d+c],M[b*d+e])^prod(M[a*d+e],M[b*d+c]));labels.append([sl['slot'],a,b,c,e])
 return P,labels,mons

def main():
 st=time.monotonic();D=json.loads((HERE/'data.json').read_text());assert D['dependencies']=={'minor_helper':sha(VP),'gl8_positive_input':sha(IP)};controls=json.loads(IP.read_text());Q=D['code_columns'];E=D['exceptional_inputs'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];GG=[]
 for t,sl in enumerate(D['slots']):
  H=C.span([y for y in Y if y not in E and C.dot(Q[t],y)]);assert sl['domain_basis']==C.basis([b for b in range(256) if all(not C.dot(b,y) for y in H)]);ids=[]
  for b,c in itertools.product(sl['domain_basis'],repeat=2):ids.append(len(GG));GG.append(C.outer(Q[t],b,c))
  assert ids==sl['coefficient_parameter_indices']
 n=len(GG);rows=[sum(((g>>i)&1)<<j for j,g in enumerate(GG)) for i in range(512)];K,fs=V.check_rref(rows,D['full_tensor_map_rref_certificates'],n);assert K==D['full_tensor_map_kernel_basis'] and fs==D['full_tensor_map_free_coordinates'] and len(K)==29
 for d,w in zip(D['cases'],controls['explicit_tensor_maps']):
  assert d['tensor']==w['source_tensor_integer'] and d['source_parameter_mask']==w['parameter_mask'];base=d['particular_coefficient_mask'];assert V.xor(g for i,g in enumerate(GG) if base>>i&1)==d['tensor'];ent=[((base>>j)&1)|sum(((k>>j)&1)<<(i+1) for i,k in enumerate(K)) for j in range(n)];assert ent==d['affine_entry_masks'];P,la,mo=affine_minors(D['slots'],ent,len(K));assert P==d['raw_affine_minor_polynomials'] and la==D['minor_labels'] and [list(a) for a in mo]==D['raw_affine_monomial_order'];assert V.xor(P[i] for i in d['contradiction_minor_indices'])==1
  mats=[]
  for sl in D['slots']:
   B=sl['domain_basis'];dd=len(B);ids=sl['coefficient_parameter_indices'];M=[V.xor((B[j]>>a&1)*B[k] for j,k in itertools.product(range(dd),repeat=2) if base>>ids[j*dd+k]&1) for a in range(8)];mats.append(M)
  assert mats==d['particular_slot_matrix_rows'];assert d['tensor']==V.xor(C.outer(Q[t],1<<a,1<<b) for t in range(18) for a,b in itertools.product(range(8),repeat=2) if mats[t][a]>>b&1)
 print(json.dumps({'status':'SIX_FULL_PREIMAGE_RAW_MINOR_CONTRADICTIONS_PASS','coefficient_count':n,'tensor_map_rank':len(D['full_tensor_map_rref_certificates']),'affine_kernel_dimension':len(K),'targets':len(D['cases']),'raw_minors_per_target':len(P),'ordinary_polynomial_xor_rhs':1,'square_reduction_used':False,'fixed_target_field_scope':'any characteristic-two field','all6_targets_actual_GL8_equivalent_by_separate_certificate':True,'no_rank_one_algorithm_found':True,'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'seconds':time.monotonic()-st,'global_interval':[18,19],'no_solver':True},indent=2))
if __name__=='__main__':main()
