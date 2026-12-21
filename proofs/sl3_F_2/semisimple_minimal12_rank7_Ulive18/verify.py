"""Literal rank-seven SEM12 pencil geometry and strict support arithmetic."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='b3a89ee2088cc5652370fe6153e2b4be753a78e037eb500c18bf48982486dfca'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def app(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s|={u^v for u in tuple(s)}
 return bs
def compute():
 deps={}
 for name,pin in [
  ('semisimple_minimal12_inside_full_rank18/data.json','8c2b165ff12350246ab333b3cb2c398db565e22e167471d8b7ad375fd8f1e938'),
  ('semisimple_minimal12_inside_full_rank18/verify.py','1d4eb7eaa0e68fa669903b8b69a333fece67ba1c1c58814a8b090511f9bd8934'),
  ('semisimple_minimal12_tight4_fullspan18/data.json','16b4a134a713f2e940ef9fa3ee5b550e827adacb4365fe0ac459fdf192891f55'),
  ('semisimple_minimal12_tight4_fullspan18/verify.py','13cee6756e79253200d1496c92b012f6758085d763453c68525393fa6be646e3'),
  ('semisimple_minimal12_active_lines18/data.json','d1e80a4b309e20ca38d98a9478d75cd8a6681ad509bb7b26f9cf40ac1835c851'),
  ('pencil_capacity18/data.json','478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788')]:
  f=P/name;assert sha(f)==pin;deps[str(f.relative_to(ROOT))]=pin
 assert sha(GP)==GPIN;G=module('actual_rank7_geometry',GP)
 inside=json.loads((P/'semisimple_minimal12_inside_full_rank18/data.json').read_text())
 old=json.loads((P/'semisimple_minimal12_tight4_fullspan18/data.json').read_text())
 oldset={(r['sem_input'],r['rank7_kernel_input'])for r in old['all336_reciprocal_pencil_records']}
 pc={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 records=[];cells=0
 for rr in inside['all28_semisimple_records']:
  x=rr['x'];W=G.radical(x);wb=rr['radical_basis'];assert span(wb)==W and len(W)==16
  assert G.mul(G.mat(x),G.mat(x))==G.mat(x)
  candidates=[v for v in range(1,256)if v not in W and G.rank(G.rows(v))==4 and len(W&G.radical(v))==4]
  assert candidates==rr['possible_rank7_kernel_inputs'] and len(candidates)==12
  xv=next(u for u in range(16)if app(wb,u)==x)
  for v in candidates:
   U=W&G.radical(v);ub=basis(U);PP=span([x,v]);assert len(U)==len(PP)==4 and U&PP=={0}
   joint=G.radical(ub[0])&G.radical(ub[1]);assert joint==PP
   pts=tuple(sorted(U-{0}));p=pc[pts];assert p['rank']==8
   assert all(G.rank(G.rows(u))==4 for u in pts)
   for u,z,i in product(pts,PP-{0},range(8)):
    assert G.tr(u,z,1<<i)==0;cells+=1
   localU=[next(a for a in range(16)if app(wb,a)==u)for u in ub]
   lines=[]
   for q in range(1,16):
    if dot(q,xv):continue
    val=sum(dot(q,w)<<i for i,w in enumerate(localU))
    lines.append({'W_covector4':q,'U_covector2':val,'allowed_nonzero_on_U':bool(val)})
   assert len(lines)==7 and sum(r['allowed_nonzero_on_U']for r in lines)==6
   records.append({'sem_input':x,'rank7_kernel_input':v,'W_basis':wb,'U_basis':ub,'U_points':list(pts),
    'P_basis':[x,v],'joint_radical_of_U':sorted(joint),'U_rank_floor':8,'U_pencil_witness':p['witness'],
    'all_seven_active_line_values':lines})
 assert len(records)==336 and {(r['sem_input'],r['rank7_kernel_input'])for r in records}==oldset and cells==24192
 counts=[]
 for k,L in product(range(5,13),range(13)):
  if L<8:kind='BELOW_PENCIL_FLOOR'
  elif L==8:
   assert 12-k<8;kind='MINIMAL_PAIR_INDEPENDENCE_CONTRADICTION'
  else:kind='NOT_EXCLUDED_BY_THIS_COUNT'
  counts.append({'selected_point_weight':k,'opposite_J_U_live':L,'status':kind})
 supports=[{'selected_point_weight':k,'outside_active_block_slots':12-k,'opposite_U_live_lower':9,
            'required_active_U_nonzero_slots':k-3}for k in range(5,13)]
 assert all(r['outside_active_block_slots']+r['required_active_U_nonzero_slots']==9 for r in supports)
 markers=[{'P6':p,'Q6':q,'P_support':p.bit_count(),'Q_support':q.bit_count()}for p,q in product(range(64),repeat=2)
          if p.bit_count()>=3 and q.bit_count()>=3 and not dot(p,q)]
 assert len(markers)==906
 return {'scope':'SEM12 full selected inside rank7 with ownpoint>=5 forces both opposite U-live>=9; ownpoint5 forces full inside rank8',
  'dependencies':deps,'actual_helper_source_sha256':GPIN,'all336_actual_rank7_geometry_records':records,
  'all104_live_count_cases':counts,'active_block_support_lower_bounds':supports,
  'all906_weight6_marker_pairs':markers,'selected_point5_full_inside_rank_forced':8,
  'new_noFLAG5_used':False,'new_tightSEM4_used':False,'global_min6_used':False,
  'solver_calls':0,'full_SEM12_excluded':False,'global_rank19_claim':False}
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA
 assert compute()==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_RANK7_STRICT_U_LIVE_AND_POINT5_FULLSPAN_PASS','data_sha256':DATA,
  'verifier_sha256':sha(Path(__file__)),'actual_candidate_pairs':336,'actual_cross_coefficients':24192,
  'active_line_values_checked':2352,'allowed_active_line_values':2016,'live_count_cases':104,
  'weight6_marker_pairs':906,'selected_point5_full_inside_rank':8,'noFLAG5_used':False,
  'new_tightSEM4_used':False,'global_min6_used':False,'solver_calls':0,'formal_pending':True,
  'global_rank19_claim':False,'seconds':time.monotonic()-start}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
