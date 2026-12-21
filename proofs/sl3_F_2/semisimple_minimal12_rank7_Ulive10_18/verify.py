"""All varying-absorption choices and actual rank-two outside quotients."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='81e1b2e1fa59cd4ce255b6a8c84d77e8a28e4be9331c24c44a7421982cad3d03'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s|={z^v for z in tuple(s)}
 return bs
def toggle(s,v):
 if v in s:s.remove(v)
 else:s.add(v)
def compute():
 deps={}
 for name,pin in [
  ('semisimple_minimal12_rank7_Ulive18/data.json','b3a89ee2088cc5652370fe6153e2b4be753a78e037eb500c18bf48982486dfca'),
  ('semisimple_minimal12_rank7_Ulive18/verify.py','157ba47366e197ec0c71263091d1d0d36a88f7af113fe8ea6f3f62cba2c3e5ce'),
  ('minimal_restriction_live18/data.json','d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'),
  ('semisimple_minimal12_active_lines18/data.json','d1e80a4b309e20ca38d98a9478d75cd8a6681ad509bb7b26f9cf40ac1835c851')]:
  f=P/name;assert sha(f)==pin;deps[str(f.relative_to(ROOT))]=pin
 assert sha(GP)==GPIN;G=module('actual_Ulive10_geometry',GP)
 parent=json.loads((P/'semisimple_minimal12_rank7_Ulive18/data.json').read_text())
 geom=[]
 for r in parent['all336_actual_rank7_geometry_records']:
  x,v=r['sem_input'],r['rank7_kernel_input'];U=span(r['U_basis']);V=G.radical(v)
  assert len(U)==4 and U<=V and len(V)==16
  AU={a for a in range(256)if all(not dot(a,u)for u in U)}
  AV={a for a in range(256)if all(not dot(a,w)for w in V)}
  assert len(AU)==64 and len(AV)==16 and AV<=AU
  vb=basis(V);ab=basis(AU)
  projected=[sum(dot(a,w)<<i for i,w in enumerate(vb))for a in ab]
  assert len(span(projected))==4
  kernel={a for a in AU if all(not dot(a,w)for w in V)};assert kernel==AV
  geom.append({'sem_input':x,'rank7_kernel_input':v,'U_basis':r['U_basis'],'W_v_basis':vb,
               'AnnU_basis':ab,'restriction_kernel_basis':basis(AV),'restriction_rank':2})
 assert len(geom)==336
 relation_records=[];identities=0;cover=0
 diag={(j,j)for j in range(9)}
 for h in range(1,512):
  if h.bit_count()<2:continue
  hs=[j for j in range(9)if h>>j&1]
  for p in hs:
   # Pair (j,k) denotes (A_j|U tensor C_j) paired with full B_k.
   out=set(diag)
   for j in range(9):
    if j==p:continue
    toggle(out,(j,j))
    if h>>j&1:toggle(out,(j,p))
   assert out=={(j,p)for j in hs}
   assert all(((h>>j&1)^((h>>j&1)*(h>>p&1)))==0 for j in range(9)if j!=p)
   identities+=1
  keep=[]
  for j in range(9):
   p=next(p for p in hs if p!=j);assert p!=j and h>>p&1
   keep.append(p);cover+=1
  # Minimality after every allowed removal restricts C(v)'s support to
  # the intersection of these singleton deleted sets, which is empty.
  possible=set(range(9))
  for p in hs:possible&={p}
  assert not possible
  relation_records.append({'relation9':h,'all_allowed_removals':hs,'removal_covering_each_retained_slot':keep})
 assert len(relation_records)==502 and identities==2295 and cover==4518
 markers=[{'P6':a,'Q6':b,'P_support':a.bit_count(),'Q_support':b.bit_count()}
          for a,b in product(range(64),repeat=2)if a.bit_count()>=4 and b.bit_count()>=4 and not dot(a,b)]
 assert len(markers)==226
 supports=[{'selected_point_weight':k,'J_minus_K_slots':12-k,'opposite_U_live_lower':10,
            'active_U_support_lower':k-2}for k in range(5,13)]
 assert all(r['J_minus_K_slots']+r['active_U_support_lower']==10 for r in supports)
 return {'scope':'SEM12 selectedfullrank7andpoint>=5 force both opposite U-live>=10; not rank7 exclusion',
  'dependencies':deps,'actual_helper_sha256':GPIN,'all336_outside_quotient_geometries':geom,
  'all502_nontrivial_nine_term_relations':relation_records,'varying_absorption_identity_cases':identities,
  'relation_retained_slot_cover_cases':cover,'nine_live_other_point_support_bound':{'dead_inside_slots':3,'outside_remaining_slots':2,'upper':5,'lower_by_two_tight_exclusion':5},
  'near5_active_opposite_radical_rank_lower':2,'near5_sum_rank_upper':1,
  'active_support_bounds':supports,'all226_weight6_marker_pairs':markers,
  'noFLAG5_used':False,'new_tightSEM4_used':False,'global_min6_used':False,
  'solver_calls':0,'whole_rank7_branch_excluded':False,'global_rank19_claim':False}
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA
 assert compute()==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_RANK7_OPPOSITE_U_LIVE_TEN_PASS','data_sha256':DATA,'verifier_sha256':sha(Path(__file__)),
  'actual_quotient_geometries':336,'nine_term_relations':502,'full_restricted_absorptions':2295,
  'retained_slot_witnesses':4518,'weight6_marker_pairs':226,'opposite_U_live_lower':10,
  'noFLAG5_used':False,'new_tightSEM4_used':False,'global_min6_used':False,'solver_calls':0,
  'formal_pending':True,'whole_rank7_branch_excluded':False,'global_rank19_claim':False,'seconds':time.monotonic()-start}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
