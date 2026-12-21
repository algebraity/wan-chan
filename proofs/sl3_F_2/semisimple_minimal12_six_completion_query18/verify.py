"""Complete parameter coverage and full-CNF synthetic controls; no solver."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
INPUT='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
SOURCE='c19d92e231389e45dc1c5ac28c5fa533f9293f1d992757ed653f7a501725e20e'
s=importlib.util.spec_from_file_location('actual_query',HERE/'query.py');Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def span(bs):
 ss={0}
 for b in bs:ss|={z^b for z in tuple(ss)}
 return ss
def tensor(terms):
 out=0
 for a,b,c in terms:
  bc=sum(c<<(8*j)for j in range(8)if b>>j&1)
  for i in range(8):
   if a>>i&1:out^=bc<<(64*i)
 return out

def pins():
 assert sha(HERE/'query.py')==SOURCE and sha(HERE/'input.json')==INPUT
 d=Q.load_input()
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 return d

def geometry():
 d=pins();BS=[2,4,8,32,64,128,17,272]
 def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
 def tr(a):return(a&273).bit_count()%2
 tau=[[[tr(mul(mul(a,b)^mul(b,a),c))for c in BS]for b in BS]for a in BS]
 def T(a,b,c):return sum(tau[i][j][k]for i,j,k in product(range(8),repeat=3)if a>>i&1 and b>>j&1 and c>>k&1)%2
 target=sum(tau[i][j][k]<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3));assert target==d['actual_tau512']and tensor(d['actual_tau19_terms'])==target
 W=d['W_basis'];N=span(d['AnnW_basis']);pairs=d['coupled_line_opposite_span_choices27'];pset={(r['line_W4'],r['y'])for r in pairs};assert len(pset)==27 and len(pairs)==27
 nine=json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_nine_remainder_domains18/data.json').read_text());row=next(r for r in nine['all28_actual_SEM_records']if r['SEM_input']==64)
 assert pset=={(r['source_active_line_W4'],r['opposite_R_kernel_point_y'])for r in row['all27_coupled_source_line_opposite_span_choices']}
 domains={r['y']:span(r['basis'])for r in d['exact_remainder_spans9']};assert len(domains)==9
 for r in d['full_annihilator_bases9']:assert len(r['basis'])==7 and span(r['basis'])=={a for a in range(256)if not dot(a,r['y'])}
 for z in d['actual_stabilizers12']:
  im,iv,act=z['images'],z['inverse_images'],z['W_covector_action'];assert Q.lin(im,64)==64 and len(span(im))==256
  assert all(Q.lin(im,Q.lin(iv,1<<i))==1<<i for i in range(8))
  assert all(T(im[i],im[j],im[k])==tau[i][j][k]for i,j,k in product(range(8),repeat=3))
  assert act==[sum(dot(Q.lin(W,q),Q.lin(im,w))<<j for j,w in enumerate(W))for q in range(16)]
  for a,y in pset:assert (act[a],Q.lin(iv,y))in pset
  for y,vs in domains.items():assert {sum(dot(c,v)<<i for i,v in enumerate(im))for c in vs}==domains[Q.lin(iv,y)]
 actuals=d['all28_actual_SEM_normalizations'];assert len(actuals)==28 and len({r['point']for r in actuals})==28
 for r in actuals:
  im=r['images'];assert Q.lin(im,64)==r['point']and len(span(im))==256
  assert all(T(im[i],im[j],im[k])==tau[i][j][k]for i,j,k in product(range(8),repeat=3))
 count=json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json').read_text());codes=count['all268_conditional_codes'];rs=d['all268_profile_transports'];assert {tuple(r['source_counts15'])for r in rs}==set(map(tuple,codes))and len(rs)==268
 reps=d['representatives40'];assert len(reps)==40
 for r in rs:
  c=r['source_counts15'];z=d['actual_stabilizers12'][r['actual_stabilizer_index']];act=z['W_covector_action'];rep=reps[r['representative_index']];first=[q for q,n in enumerate(c,1)for _ in range(n)];pm=r['whole18_term_permutation'];assert sorted(pm)==list(range(18))and pm[12:]==list(range(12,18))
  assert [act[first[pm[i]]]for i in range(12)]==rep['first_W12']
  assert r['representative_counts15']==rep['counts15']
 assert {r['representative_index']for r in rs}==set(range(40))
 assert d['complete_case_count']==40*27*27==29160
 # Full8x8 actualtarget symmetry/alternation and explicit gate truth tables.
 for a,b in product([False,True],repeat=2):
  for v in[False,True]:
   def clause(ls):return any({2:a,3:b,4:v}[abs(k)]==(k>0)for k in ls)
   assert all(clause(c)for c in[(2,3,-4),(-2,-3,-4),(2,-3,4),(-2,3,4)])==(v==(a^b))
   assert all(clause(c)for c in[(-2,-3,4),(2,-4),(3,-4)])==(v==(a and b))
 q,m=Q.generic_tau19_control();ans=Q.verify_model(q,m,include_hash=True);assert ans['terms']==[tuple(t)for t in d['actual_tau19_terms']]
 bad=Q.retarget(q,q.target^1);assert any(not any(bool(m[abs(v)])==(v>0)for v in cs)for cs in bad.clauses)
 return {'actual_stabilizers':12,'physical_normalizations':28,'complete_profile_transports':268,'representatives':40,'coupled_choices_each':27,'case_count':29160,'actual_tau19_control':{k:v for k,v in ans.items()if k!='terms'}}

def symbolic(q):
 sym={1:1};sym.update({v:1<<(j+1)for j,v in enumerate(q.coefficient_variables)})
 def value(l):return sym[abs(l)]^(l<0)
 for kind,v,a,b in q.gates:
  if kind=='AND':break
  sym[v]=value(a)^value(b)
 for t,layout in zip(q.raw_literals,q.factor_layout):
  for raw,f in zip(t,layout):
   for i,l in enumerate(raw):
    expected=int(bool(f['offset8']>>i&1))
    for basis,var in zip(f['basis'],f['variables']):
     if basis>>i&1:expected^=sym[var]
    assert value(l)==expected
 # All gate equivalences are exactly represented, before equationunits.
 at=1
 for kind,v,a,b in q.gates:
  cs=[(a,b,-v),(-a,-b,-v),(a,-b,v),(-a,b,v)]if kind=='XOR'else[(-a,-b,v),(a,-v),(b,-v)]
  assert q.clauses[at:at+len(cs)]==cs;at+=len(cs)
 assert at==q.equation_clause_start and len(q.clauses)==at+512

def shard(index,total):
 st=time.monotonic();d=pins();pairs=d['coupled_line_opposite_span_choices27'];records=[];checks=0;clausechecks=0
 for caseid in range(index,29160,total):
  rep,r=divmod(caseid,729);ai,ci=divmod(r,27);a,c=pairs[ai],pairs[ci];q=Q.encode_case(rep,a['line_W4'],a['y'],c['line_W4'],c['y']);assert len(q.coefficient_variables)==276;symbolic(q)
  targets=[]
  for bit in[0,1]:
   free=(1<<276)-1 if bit else 0;m=q.intended_model(free)
   terms=[]
   for tt in q.factor_layout:
    vv=[]
    for f in tt:
     v=f['offset8']
     if bit:
      for b in f['basis']:v^=b
     vv.append(v)
    terms.append(tuple(vv))
   target=tensor(terms);syn=Q.retarget(q,target);ans=Q.verify_model(syn,m,include_hash=False);assert ans['terms']==terms
   if bit:assert len(set(t[0]for t in terms[12:]))==1 and terms[12][0]and len(set(t[2]for t in terms[12:]))==1 and terms[12][2]
   else:assert all(not t[0]and not t[2]for t in terms)
   targets.append(hashlib.sha256(target.to_bytes(64,'little')).hexdigest());checks+=1;clausechecks+=len(q.clauses)
  records.append({'case_id':caseid,'rep':rep,'source_A_choice_index':ai,'source_C_choice_index':ci,'variables':q.nvars,'clauses':len(q.clauses),'cnf_sha256':Q.CNFhash(q),'synthetic_target_sha256_zero_one':targets})
  if len(records)%200==0:print('SHARD',index,'CASES',len(records),'SECONDS',round(time.monotonic()-st,2),flush=True)
 out={'status':'FULL_BRANCH_CONTROL_SHARD_PASS','input_sha256':INPUT,'query_source_sha256':SOURCE,'verifier_source_sha256':sha(Path(__file__)),'shard':index,'shards':total,'cases':records,'synthetic_full512_models_checked':checks,'CNF_clauses_checked':clausechecks,'every276_lift_both_values_per_case':True,'every_raw_affine_polynomial_checked':True,'seconds':time.monotonic()-st};(HERE/f'controls_shard{index}.json').write_text(json.dumps(out,indent=2)+'\n');print('COMPLETE',index,len(records),out['seconds'],flush=True)

def aggregate(total):
 st=time.monotonic();gg=geometry();allrecords=[];clauses=controls=0
 for index in range(total):
  z=json.loads((HERE/f'controls_shard{index}.json').read_text());assert z['status']=='FULL_BRANCH_CONTROL_SHARD_PASS'and z['input_sha256']==INPUT and z['query_source_sha256']==SOURCE and z['verifier_source_sha256']==sha(Path(__file__))and z['shard']==index and z['shards']==total
  assert [r['case_id']for r in z['cases']]==list(range(index,29160,total));allrecords+=z['cases'];clauses+=z['CNF_clauses_checked'];controls+=z['synthetic_full512_models_checked']
 allrecords.sort(key=lambda r:r['case_id']);assert [r['case_id']for r in allrecords]==list(range(29160))and controls==58320
 manifest={'input_sha256':INPUT,'query_source_sha256':SOURCE,'verifier_source_sha256':sha(Path(__file__)),'all29160_actual_instances':allrecords};(HERE/'instance_manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
 out={'status':'COMPLETE_FULL18_SEM12_POINT6_QUERY_COVER_AND_CONTROLS_PASS','input_sha256':INPUT,'query_source_sha256':SOURCE,'verifier_source_sha256':sha(Path(__file__)),'instance_manifest_sha256':sha(HERE/'instance_manifest.json'),'complete_cases':29160,'synthetic_full512_models_checked':controls,'CNF_clauses_checked':clauses,'factor_coordinates_each':276,'all_original_B_J_lifts':48,'actual_equations_each':512,'case_variable_range':[min(r['variables']for r in allrecords),max(r['variables']for r in allrecords)],'case_clause_range':[min(r['clauses']for r in allrecords),max(r['clauses']for r in allrecords)],'geometry_and_actual_control':gg,'solver_calls':0,'actual_full18_witness_claimed':False,'formal_coverage_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--shard',type=int);ap.add_argument('--shards',type=int,default=4);ap.add_argument('--geometry',action='store_true');a=ap.parse_args()
 if a.geometry:print(json.dumps(geometry(),indent=2));return
 if a.shard is not None:assert 0<=a.shard<a.shards;shard(a.shard,a.shards)
 else:aggregate(a.shards)
if __name__=='__main__':main()
