"""Independent complete count/affine cover and ordered FULL512 gadget review."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import importlib.util, hashlib, json, time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PINS={'data.json':'18f66eddb46532a3da2bec77e53aa377f02a2e042a60b6aa5e36f39905dc18ef','input.json':'ef6c2d36617676f915ccf8d38338cb50f5c93a6093bd8aa5c642dd9c2505816f','query.py':'e96079b71edcb9732cf2e2e06cda5d9d52830c5596108870c9f9b3140cdca857','prepare.py':'4d4679967c817693f0dc194102e0579a7301b6205120efeb42de6565523ca999','verify.py':'1d5743b85166cf4ba66d8c32943b7c183ae2f47c7e87550ec164fc8eb9b16297','controlled_instance_manifest.json':'f9000f0d335ec470d4f4e3a14a81b7bf9ed386abd18d33f73082eaa8cb0f1a86'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
OLDPATH=P/'semisimple_minimal12_six_completion_query18/independent_audit.py'
assert sha(OLDPATH)=='a963a131c95c09d793b73f142ff333399bc14f4942ed5e6e7c846d87748a4f6f'
O=mod(OLDPATH,'prior_independent_ordered_gadgets');A=O.A;Q=mod(HERE/'query.py','balanced_ten_subject')
def counts(total):
 # Distinct stars-and-bars construction from three ordered cut positions.
 for cuts in combinations(range(total+3),3):
  a,b,c=cuts;yield(a,b-a-1,c-b-1,total+2-c)
def ancestor_pins(seed):
 todo=list(seed);seen={};json_nodes=0
 while todo:
  rel,pin=todo.pop();path=ROOT/rel
  assert sha(path)==pin,rel
  if rel in seen:assert seen[rel]==pin;continue
  seen[rel]=pin
  if path.suffix!='.json' or path.name not in ('data.json','input.json'):continue
  obj=json.loads(path.read_text());json_nodes+=1
  if not isinstance(obj,dict):continue
  for key in('dependencies','dependency_sha256','immutable_dependency_sha256'):
   ds=obj.get(key,{})
   if isinstance(ds,dict):
    todo.extend((r,h)for r,h in ds.items()if isinstance(h,str)and len(h)==64 and r.startswith(('proofs/','code/','lean/')))
 return seen,json_nodes
def affine_layout(data,profile,frame):
 n=data['canonical_outside_normal_form'];X=n['Annx_basis7'];N=n['AnnW_basis'];W=data['W_basis'];out=[]
 # Assemble by parameter contributions to physical coordinates, rather
 # than calling the subject vector-expression helper.
 def vector(basis,start,offset):
  v=[int(bool(offset>>i&1))for i in range(8)]
  for j,b in enumerate(basis):
   for i in range(8):
    if b>>i&1:v[i]^=1<<(1+start+j)
  return v
 for t,q in enumerate(data['selected_profiles309'][profile]):
  k=14+18*t;out.append([vector(X,k,0),vector(N,k+7,A.lin(W,q)),vector(X,k+11,0)])
 f=n['all168_binary_fiveframe_records'][frame]
 for b,u in zip(f['full_B_columns5'],f['canonical_u_columns5']):
  aa=vector(X,0,n['a_origin']^u);cc=vector(X,0,n['a_origin']^u)
  for j,e in enumerate(X):
   for i in range(8):
    if e>>i&1:cc[i]^=1<<(8+j)
  out.append([aa,[(b>>i)&1 for i in range(8)],cc])
 return out
def terms(forms,bits):
 return [tuple(sum(((v&1)^((v>>1)&bits).bit_count()%2)<<i for i,v in enumerate(f))for f in t)for t in forms]
class Replay(O.Replay):
 def threshold(self,ls,k):
  row=[1]+[-1]*k
  for v in ls:row=[1]+[-self.mul(-row[j],-self.mul(row[j-1],v))for j in range(1,k+1)]
  return row[k]
 def check_new(self,forms,inside=False,point=133):
  ids=[self.free()for _ in range(248)]
  raw=[[[self.sum(([1]if e&1 else[])+[v for j,v in enumerate(ids)if e>>(j+1)&1])for e in f]for f in t]for t in forms]
  assert raw==self.q.raw_literals and ids==self.q.coefficient_variables
  assert len(set(ids))==248 and ids==list(range(2,250))
  guards=[]
  if inside:
   for m in (0,2):
    ls=[self.sum([raw[t][m][i]for i in range(8)if point>>i&1])for t in range(13)]
    guards.append(self.threshold(ls,9))
  assert guards==self.q.derived_units and self.q.derived_unit_start==self.at
  assert self.q.clauses[self.at:self.at+len(guards)]==[(v,)for v in guards];self.at+=len(guards)
  pair=[[[self.mul(t[0][i],t[2][k])for k in range(8)]for i in range(8)]for t in raw]
  outputs=[self.sum([self.mul(pair[t][i][k],raw[t][1][j])for t in range(18)])for i,j,k in product(range(8),repeat=3)]
  assert outputs==self.q.output_literals and self.at==self.q.equation_clause_start
  assert self.n==self.q.nvars and self.g==len(self.q.gates)
  assert self.q.clauses[self.at:]==[(v if self.q.target>>i&1 else-v,)for i,v in enumerate(outputs)]
def control(q,forms,bits,expect_guards=True):
 ts=terms(forms,bits);target=O.tensor(ts);model={1:True,**{v:bool(bits>>j&1)for j,v in enumerate(q.coefficient_variables)}}
 for op,v,a,b in q.gates:
  x=model[abs(a)]==(a>0);y=model[abs(b)]==(b>0);model[v]=(x!=y)if op=='XOR'else(x and y)
 assert model==q.intended_model(bits)and set(model)==set(range(1,q.nvars+1))
 val=lambda x:model[abs(x)]==(x>0)
 assert [tuple(sum(val(x)<<i for i,x in enumerate(f))for f in t)for t in q.raw_literals]==ts
 assert sum(val(v)<<i for i,v in enumerate(q.output_literals))==target
 syn=Q.retarget(q,target)
 assert syn.clauses==q.clauses[:q.equation_clause_start]+[(v if target>>i&1 else-v,)for i,v in enumerate(q.output_literals)]
 assert syn.target_is_actual is False
 failures=[i for i,cs in enumerate(syn.clauses)if not any(val(v)for v in cs)]
 if expect_guards:
  assert not failures and Q.verify_model(syn,model,include_hash=False)['terms']==ts
 else:
  assert failures and set(failures)<=set(range(q.derived_unit_start,q.derived_unit_start+len(q.derived_units)))
 # Flipping one labelled target coefficient always rejects this same model.
 flipped=Q.retarget(q,target^1);assert not any(val(v)for v in flipped.clauses[q.equation_clause_start])
 return len(syn.clauses),str(target)
def main():
 st=time.monotonic()
 for n,h in PINS.items():assert sha(HERE/n)==h
 protected={p.name:sha(p)for p in HERE.glob('verification*.json')}
 data=json.loads((HERE/'input.json').read_text());manifest=json.loads((HERE/'data.json').read_text())
 assert data['query_source_sha256']==PINS['query.py']and data['prepare_source_sha256']==PINS['prepare.py']
 ancestors,njson=ancestor_pins(data['dependencies'].items())
 flag=P/'flag_near5_exclusion18/data.json';assert sha(flag)=='a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d'
 assert data['count_cover_uses_analytic_noFLAG5']and not manifest['full_casecover_refuted']and manifest['solver_calls']==0
 W=[1,4,64,128];assert data['W_basis']==W and A.span(W)==A.radical(64)
 assert data['regular_pair']==[133,197]and A.rank(A.rows(133))==A.rank(A.rows(197))==6
 target=O.actual_target();assert target==data['actual_tau512']==O.tensor(data['actual_tau19_terms'])
 norm=data['all28_actual_SEM_normalizations'];sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(norm)==28 and {r['point']for r in norm}==sem
 for r in norm:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 floors=[A.rank(A.rows(A.lin(W,v)))for v in range(1,16)];assert data['point_floors15']==floors
 flags=[v for v in range(1,16)if not any(A.mul(A.mat(A.lin(W,v)),A.mat(A.lin(W,v))))];assert data['FLAG_locals']==flags==[1,2,7]
 pc=json.loads((P/'pencil_capacity18/data.json').read_text());pencils={tuple(r['points']):r for r in pc['pencils']}
 planes={tuple(sorted((u,v,u^v)))for u,v in combinations(range(1,16),2)};assert len(planes)==35
 stored=data['all35_actual_pencil_records'];assert len(stored)==35 and {tuple(r['local_points'])for r in stored}==planes
 for r in stored:
  ps=tuple(sorted(A.lin(W,v)for v in r['local_points']));p=pencils[ps]
  assert r['lower']==p['rank']and r['zero_covectors']==[q for q in range(1,16)if all(not A.dot(q,v)for v in r['local_points'])]
 groups=[[q for q in range(1,16)if (A.dot(q,4),A.dot(q,11))==pair]for pair in [(1,0),(1,1),(0,1)]]
 assert [len(g)for g in groups]==[4,4,4]
 c5=list(counts(5));c3=list(counts(3));assert len(c5)==len(set(c5))==56 and len(c3)==len(set(c3))==20
 all_counts=set();survivors=[];hist=Counter()
 for a,b,c in product(c5,c5,c3):
  ns=[0]*15
  for group,cs in zip(groups,(a,b,c)):
   for q,n in zip(group,cs):ns[q-1]=n
  assert sum(ns)==13;key=tuple(ns);assert key not in all_counts;all_counts.add(key)
  weights=[sum(n*A.dot(q,v)for q,n in enumerate(ns,1))for v in range(1,16)]
  if any(w<f for w,f in zip(weights,floors)):hist['point_failures']+=1
  elif any(13-sum(ns[q-1]for q in r['zero_covectors'])<r['lower']for r in stored):hist['pencil_failures']+=1
  elif any(weights[v-1]==5 for v in flags):hist['FLAG5_failures']+=1
  else:survivors.append(ns)
 survivors.sort();assert len(all_counts)==62720 and len(survivors)==309
 assert dict(total=62720,**hist)==data['complete_profile_count_stages']=={'total':62720,'point_failures':58837,'pencil_failures':3184,'FLAG5_failures':390}
 assert survivors==data['selected_profile_counts309']
 profiles=[[q for q,n in enumerate(ns,1)for _ in range(n)]for ns in survivors];assert profiles==data['selected_profiles309']
 normal=data['canonical_outside_normal_form'];assert normal['SEM_input']==64
 X=normal['Annx_basis7'];N=normal['AnnW_basis'];assert len(X)==A.rank(X)==7 and A.span(X)=={v for v in range(256)if not A.dot(v,64)}
 assert len(N)==A.rank(N)==4 and A.span(N)==A.span(A.rows(64))and A.dot(normal['a_origin'],64)
 frames=normal['all168_binary_fiveframe_records'];expected={f for f in combinations(range(1,16),5)if A.rank(f)==4 and O.A.lin(f,31)==0}
 assert len(frames)==168 and {tuple(f['frame_coordinates5'])for f in frames}==expected
 for f in frames:
  bs=f['full_B_columns5'];us=f['canonical_u_columns5'];assert bs==[A.lin(N,v)for v in f['frame_coordinates5']]
  assert O.A.lin(bs,31)==0 and A.rank(bs[:4])==4 and us[-1]==0 and all(u in A.span(N)for u in us)
  assert [O.A.lin([b for u,b in zip(us,bs)if u>>i&1],(1<<sum(u>>i&1 for u in us))-1)for i in range(8)]==A.rows(64)
 # Shared fourteen outside parameters, and independent full7/4/7 selected
 # extensions, have an immediate inverse from any fixed outside slot and
 # the selected basis coordinates. Their labels never overlap.
 forms_J=[affine_layout(data,p,0)[:13]for p in range(309)]
 forms_I=[affine_layout(data,0,f)[13:]for f in range(168)]
 layouts=0
 for p,f in product(range(309),range(168)):
  actual=Q.factor_expressions(p,f);assert actual[:13]==forms_J[p]and actual[13:]==forms_I[f]
  layouts+=1
 assert layouts==51912 and data['parameter_cases']==51912 and data['independent_factor_bits']==248
 print('ALL_GEOMETRY_62720_COUNTS_AND51912_SYMBOLIC_LAYOUTS_PASS',round(time.monotonic()-st,3),flush=True)
 controlled=json.loads((HERE/'controlled_instance_manifest.json').read_text());cases=[(p,0)for p in range(309)]+[(0,f)for f in range(1,168)]
 assert len(controlled)==476 and [(r['profile'],r['frame'])for r in controlled]==cases
 modelcount=clauses=0;hashes=[]
 for index,((p,f),r)in enumerate(zip(cases,controlled)):
  forms=forms_J[p]+forms_I[f];q=Q.encode_case(p,f);assert not q.params['inside_nine']and q.target_is_actual and q.target==target
  Replay(q).check_new(forms)
  assert q.nvars==r['variables']and len(q.clauses)==r['clauses']and q.cnf_hash()==r['cnf_sha256']
  masks=[0,(1<<248)-1]
  if index<40:masks.append(int.from_bytes(hashlib.sha256(('balanced10mixed'+str(index)).encode()).digest(),'little')&((1<<248)-1))
  targets=[]
  for m in masks:
   n,t=control(q,forms,m);clauses+=n;modelcount+=1
   if len(targets)<2:targets.append(t)
  assert targets==r['synthetic_targets'];hashes.append({'profile':p,'frame':f,'cnf_sha256':q.cnf_hash()})
  if (index+1)%60==0:print('ORDERED_FULL512_CASES',index+1,'SECONDS',round(time.monotonic()-st,2),flush=True)
 guarded=[]
 for p,f in [(0,0),(308,167)]:
  forms=forms_J[p]+forms_I[f];q=Q.encode_case(p,f,inside_nine=True);Replay(q).check_new(forms,True)
  n,_=control(q,forms,(1<<248)-1);clauses+=n;modelcount+=1
  control(q,forms,0,False)
  guarded.append({'profile':p,'frame':f,'cnf_sha256':q.cnf_hash(),'variables':q.nvars,'clauses':len(q.clauses)})
 counter=Q.CNF();raw=[counter.free()for _ in range(13)];out=Q.threshold(counter,raw,9)
 for bits in range(8192):
  m=counter.intended_model(bits);val=lambda v:m[abs(v)]==(v>0)
  assert val(out)==(bits.bit_count()>=9)and all(any(val(v)for v in cs)for cs in counter.clauses)
 genuine,model=Q.G.generic_tau19_control();val=lambda v:model[abs(v)]==(v>0)
 assert all(any(val(v)for v in cs)for cs in genuine.clauses)
 ts=[tuple(sum(val(v)<<i for i,v in enumerate(f))for f in t)for t in genuine.raw_literals]
 assert ts==[tuple(t)for t in data['actual_tau19_terms']]and O.tensor(ts)==target
 # Supplemental normal input reconstruction without writing prepared data.
 assert mod(HERE/'prepare.py','subject_normal_input_roundtrip').build()==data
 for name,h in {**PINS,**protected}.items():assert sha(HERE/name)==h
 report={'status':'INDEPENDENT_BALANCED_SEM13_TEN_FULL512_ENCODER_PASS','independent_source_sha256':sha(Path(__file__)),'primary_pins':PINS,'recursive_ancestor_pins_checked':len(ancestors),'recursive_dependency_json_nodes':njson,'actual_SEM_normalizations':28,'actual_tensor_cells':512,'complete_count_candidates':62720,'count_failures':dict(hist),'selected_profiles':309,'outside_frames':168,'all_joint_symbolic_affine_layouts':layouts,'free_factor_bits':248,'shared_outside_bits':14,'opposite_J_full_bits':182,'selected_J_lift_bits':52,'ordered_actual_CNF_cases':476,'matched_controlled_actual_CNF_hashes':hashes,'synthetic_full_CNF_models':modelcount,'synthetic_clauses_checked':clauses,'truth_table_counter_inputs':8192,'optional_inside9_actual_CNF_cases':guarded,'genuine19_gadget_variables':genuine.nvars,'genuine19_gadget_clauses':len(genuine.clauses),'signed_gate_truth_rows':O.truth_tables(),'base_variant_omits_inside9_counters':True,'count_cover_uses_analytic_noFLAG5':True,'synthetic_controls_are_actual18_witnesses':False,'primary_receipts_unchanged':True,'solver_calls':0,'formal_encoder_case_cover_pending':True,'full_case_cover_refuted':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items()if k!='matched_controlled_actual_CNF_hashes'},indent=2))
if __name__=='__main__':main()
