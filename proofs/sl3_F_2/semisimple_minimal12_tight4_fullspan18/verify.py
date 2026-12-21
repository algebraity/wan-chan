"""Literal reciprocal-pencil geometry and the small eight-slot support count."""
from pathlib import Path
from itertools import product
from functools import cache
import json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent;DATA='16b4a134a713f2e940ef9fa3ee5b550e827adacb4365fe0ac459fdf192891f55'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(bs):return {lin(bs,v) for v in range(1<<len(bs))}
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s=span(bs)
 return bs
def mat(x):return [x>>6&1,x&1,x>>1&1,x>>2&1,(x>>6^x>>7)&1,x>>3&1,x>>4&1,x>>5&1,x>>7&1]
def mul(a,b):return [sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i,j in product(range(3),repeat=2)]
@cache
def tau(x,y,z):
 a,b,c=mat(x),mat(y),mat(z);p=mul(a,b);q=mul(b,a);r=mul([u^v for u,v in zip(p,q)],c);return r[0]^r[4]^r[8]
T=[[[tau(1<<i,1<<j,1<<k) for k in range(8)] for j in range(8)] for i in range(8)]
@cache
def rows(x):return [sum((sum(T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
@cache
def radical(x):return {v for v in range(256) if all(not dot(v,r) for r in rows(x))}
def compute():
 deps={}
 for name,pin in [('semisimple_minimal12_inside_full_rank18/data.json','8c2b165ff12350246ab333b3cb2c398db565e22e167471d8b7ad375fd8f1e938'),
  ('semisimple_minimal12_inside_full_rank18/verify.py','1d4eb7eaa0e68fa669903b8b69a333fece67ba1c1c58814a8b090511f9bd8934'),
  ('minimal_restriction_live18/data.json','d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'),
  ('pencil_capacity18/data.json','478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788')]:
  p=P/name;assert sha(p)==pin;deps[str(p.relative_to(ROOT))]=pin
 parent=json.loads((P/'semisimple_minimal12_inside_full_rank18/data.json').read_text())
 pc={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 records=[]
 for d in parent['all28_semisimple_records']:
  x=d['x'];Wx=radical(x)
  for v in d['possible_rank7_kernel_inputs']:
   U=Wx&radical(v);PP=span([x,v]);assert len(U)==len(PP)==4 and U&PP=={0}
   ub=basis(U);common=radical(ub[0])&radical(ub[1]);assert common==PP
   us=sorted(U-{0});ps=sorted(PP-{0});pr=pc[tuple(us)];assert pr['rank']==8
   assert all(len(span(rows(u)))==16 for u in us)
   assert all(tau(u,p,1<<i)==0 for u,p,i in product(us,ps,range(8)))
   records.append({'sem_input':x,'rank7_kernel_input':v,'U_basis':ub,'U_points':us,'P_basis':[x,v],
    'P_points':ps,'joint_radical_of_U':sorted(common),'U_pencil_rank_lower':pr['rank'],'U_pencil_witness':pr['witness']})
 assert len(records)==336
 codes=[]
 for n1 in range(9):
  for n2 in range(9-n1):
   n3=8-n1-n2;weights=[n1+n3,n2+n3,n1+n2]
   if min(weights)>=5:codes.append({'nonzero_U_covector_counts':[n1,n2,n3],'point_weights':weights})
 assert len(codes)==3 and all(sorted(r['point_weights'])==[5,5,6] for r in codes)
 support=[];compatible=0
 for ia,ic,delta in product(range(3),range(3),range(4)):
  aa=codes[ia]['point_weights'];cc=codes[ic]['point_weights']
  five={j+1 for j in range(3) if aa[j]==5 or cc[j]==5};ds={u for u in range(1,4) if dot(delta,u)}
  ok=five<=ds
  if ok:
   assert delta and len(five)==len(ds)==2 and aa==cc;compatible+=1
  support.append({'A_code':ia,'C_code':ic,'extra_B_covector2':delta,'all_five_points_covered':ok})
 assert len(support)==36 and compatible==3
 counts=[]
 for L in(7,8):
  third=2*L-6;assert third>L
  counts.append({'R_B_live_U':L,'two_five_points_R_B_weights':[3,3],'forced_third_R_B_weight':third,'point_weight_upper':L})
 return {'scope':'SelectedSEMminimal12andselectedpoint4forcefullselectedinsidecolumnrank8; notSEM12exclusion',
  'dependencies':deps,'all336_reciprocal_pencil_records':records,'all_three_eight_live_codes_minpoint5':codes,
  'all36_A_C_code_and_extra_B_support_cases':support,'last_two_numeric_contradictions':counts,
  'selected_full_inside_rank':8,'new_noFLAG5_or_allFLAGlive14_used':False,'near5_trigger_used':False,
  'global_min6_used':False,'extension_field_claim':False,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;assert compute()==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM_MINIMAL12_TIGHT4_FULLSPAN_DATA_PASS','data_sha256':DATA,'verifier_sha256':sha(Path(__file__)),
  'literal_reciprocal_pencil_pairs':336,'actual_U_P_cross_coefficients':336*72,'eight_live_U_codes_minpoint5':3,
  'code_support_cases':36,'compatible_support_cases':3,'last_numeric_contradictions':2,
  'selected_full_inside_rank_forced':8,'new_noFLAG5_or_allFLAGlive14_used':False,'near5_trigger_used':False,
  'global_min6_used':False,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
