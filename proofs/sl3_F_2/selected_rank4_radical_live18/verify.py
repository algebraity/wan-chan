"""Exact sum-free equality cases and all49 actual radical geometries."""
from pathlib import Path
import hashlib,importlib.util,itertools,json,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
p=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py'
s=importlib.util.spec_from_file_location('Actual',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
def sumfree(S):return all(a^b not in S for a,b in itertools.combinations(S,2))
def quad(S):return next((list(v) for v in itertools.combinations(sorted(S),4) if v[0]^v[1]^v[2]^v[3]==0),None)
def contractions(x):return [sum((sum(Q.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
def main():
 generic=[];counts=collections.Counter()
 for mask in range(1<<15):
  S={v for v in range(1,16) if mask>>(v-1)&1}
  if not sumfree(S):continue
  counts[len(S)]+=1;assert len(S)<=8
  if len(S)==8:
   a=min(S);H={a^b for b in S};assert H==set(range(16))-S and Q.span(Q.basis(H))==H
   q=quad(S);assert q is not None
   generic.append({'parity':0,'six_inputs':sorted(S),'affine_quad':q})
 for pi in range(1,16):
  H=[v for v in range(1,16) if not Q.dot(pi,v)]
  for v in itertools.combinations(H,4):
   S=set(v)
   if not sumfree(S):continue
   q=quad(S);assert q is not None
   generic.append({'parity':pi,'six_inputs':list(v),'affine_quad':q})
 assert len(generic)==15+15*7
 source=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
 records=json.loads(source.read_text())['directions'];out=[]
 for rec in records:
  if rec['slice_rank']!=4:continue
  x=rec['x'];rows=contractions(x);assert Q.rank(rows)==4
  W=sorted(v for v in range(256) if all(not Q.dot(r,v) for r in rows));assert len(W)==16 and x in W
  assert Q.span(rec['radical_basis'])==set(W)
  regular=[v for v in W if v and Q.rank(contractions(v))==6]
  assert len(regular)==(6 if rec['type']=='flag' else 5)
  assert quad(regular) is None
  out.append({'x':x,'type':rec['type'],'radical_basis':rec['radical_basis'],'radical_points':W,'rank_six_points':regular,'all_four_subsets_checked':len(list(itertools.combinations(regular,4))),'selected_live_lower':14})
 assert len(out)==49 and sum(r['type']=='flag' for r in out)==21
 deps=[source,p,ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json',ROOT/'proofs/sl3_F_2/plane65_capacity13_18/data.json']
 data={'term_limit':18,'selected_branch':'weight>=7 on all49 actual rank4 inputs','selected_radical_live_lower':14,'opposite_flag_weight5_excluded':True,'generic_equality_cases':generic,'radicals':out,'dependency_sha256':{str(p.relative_to(ROOT)):sha(p) for p in deps}}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'EXACT_SELECTED_RADICAL_GEOMETRY_VERIFIED','sumfree_subsets_by_size':dict(sorted(counts.items())),'generic_equality_cases':len(generic),'actual_radicals':49,'actual_four_subsets_checked':sum(r['all_four_subsets_checked'] for r in out),'affine_rank_six_quads':0,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'new_global_bound':False,'lean_pending':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
