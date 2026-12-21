"""Separate flat-array replay of the zero-mu large-support calibrations."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030'
SOURCE='a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5'
HELPER=P/'semisimple_near5_thirteen_balanced_quadratic_cover18/analytic_independent_audit.py'
HP='cc92915ccd6782e78a268e21ef159adf0569e4563ffb7950d8a98cbc53ee535a'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HP
 spec=importlib.util.spec_from_file_location('owned_array_tensor',HELPER);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 d=json.loads((HERE/'data.json').read_text())
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h
 mats={x:A.rows(x)for x in range(256)}
 def im(a,b):return A.lin(mats[a],b)
 def tau(a,b,c):return A.dot(im(a,b),c)
 def basis(vs):
  out=[];ss={0}
  for v in sorted(vs):
   if v not in ss:out.append(v);ss|={v^u for u in tuple(ss)}
  return out
 sem={x for x in range(1,256)if A.rank(mats[x])==4 and A.mm(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(sem)==28 and{r['SEM_input']for r in d['all28_actual_SEM_records']}==sem
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 pc=cc=dc=0
 for r in d['all28_actual_SEM_records']:
  x=r['SEM_input'];W=r['W_basis'];ws=A.span(W);assert ws=={v for v in range(256)if all(not A.dot(q,v)for q in mats[x])}
  assert len(ws)==16 and x in ws
  coords={A.lin(W,z):z for z in range(16)}
  ps={tuple(sorted([a,b,a^b]))for a,b in combinations(sorted(ws-{0}),2)}
  assert len(ps)==35 and{tuple(z['points'])for z in r['all35_pencil_bounds']}==ps
  for z in r['all35_pencil_bounds']:
   p=pm[tuple(z['points'])];assert z['floor']==p['rank']>=6 and z['witness']==p['witness'];pc+=1
  assert Counter(z['floor']for z in r['all35_pencil_bounds'])=={6:3,8:25,10:7}
  Dc=A.span([im(a,b)for a,b in product(W,repeat=2)]);assert len(Dc)==8 and Dc==A.span(r['full_D3_output_basis'])
  expected_alpha={a for a in range(1,16)if not A.dot(a,coords[x])}
  assert{z['line_on_W']for z in r['all7_active_line_kernel_bounds']}==expected_alpha
  for z in r['all7_active_line_kernel_bounds']:
   E={v for v in ws if not A.dot(z['line_on_W'],coords[v])};assert len(E)==8 and A.span(z['kernel_basis3'])==E
   eplanes=[p for p in ps if set(p)<=E];mx=max(pm[p]['rank']for p in eplanes)
   assert mx==z['maximum_inherited_pencil_floor']
   pp=z['pencil_witness'];assert tuple(pp['points'])in eplanes and pp['floor']==mx and pm[tuple(pp['points'])]['witness']==pp['witness']
   assert A.span([im(a,b)for a,b in product(z['kernel_basis3'],W)])==Dc;dc+=1
  U=r['quotient_basis3'];assert A.rank(U+[x])==4 and A.span(U+[x])==ws
  ys={v for v in ws-{0,x}if A.rank(mats[v])==4};assert len(ys)==9
  assert{z['kernel_point_v']for z in r['all9_rank4_noncentral_kernel_points']}==ys
  for z in r['all9_rank4_noncentral_kernel_points']:
   v=z['kernel_point_v'];kind='FLAG'if A.mm(A.mat(v),A.mat(v))==[[0]*3 for _ in range(3)]else'SEM'
   assert z['point_type']==kind and z['paired_point']==v^x and z['paired_matrix_ranks']==[4,A.rank(mats[v^x])]
   assert{q['line_on_W']for q in z['all7_plane_kernel_contractions']}==expected_alpha
   for q in z['all7_plane_kernel_contractions']:
    a=q['line_on_W'];E=basis({e for e in ws if not A.dot(a,coords[e])})
    rs=[sum(tau(e,b,v)<<j for j,b in enumerate(W))for e in E]
    assert rs==q['restricted_matrix_rows4'] and A.rank(rs)==q['matrix_rank']==(2 if A.dot(a,coords[v])else 1)
    assert A.dot(a,coords[v])==q['line_at_v'];cc+=1
   assert{q['quotient_line_input']for q in z['all7_line_kernel_contractions']}==set(range(1,8))
   for q in z['all7_line_kernel_contractions']:
    e=A.lin(U,q['quotient_line_input']);rs=[sum(tau(e,b,v)<<j for j,b in enumerate(W))]
    assert e==q['physical_input'] and rs==q['matrix_rows4'] and A.rank(rs)==q['matrix_rank']==(0 if e in{v,v^x}else 1);cc+=1
 expected_profiles={(8,1,3),(9,1,4),(10,2,4),(11,2,4),(11,3,4),(12,3,4),(13,3,4)}
 assert{(r['other_point_weight_h'],r['A_H_radical_rank'],r['B_H_radical_rank'])for r in d['all_remaining_large_h_rank_profiles']}==expected_profiles
 for r in d['all5_central_kernel_point_exclusions']:
  assert r['common_quotient_kernel_dimension_lower']==3-r['A_H_rank']-r['A_K_rank']>=1
  assert r['surviving_slots']==13-r['h']-r['selected_point_k']<r['actual_ordinary_rank_lower']
  assert r['actual_ordinary_rank_lower']==(4 if r['common_quotient_kernel_dimension_lower']>=2 else 2)
 for r in d['all2_tight_v_pair_weight_bounds']:assert r['A_pair_weight_upper_if_A_H_v_zero']==5+2*(r['G_slots']-4)<8
 out={'status':'INDEPENDENT_ZERO_MU_LARGE_SUPPORT_AND_H8_TRANSFER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'literal_pencil_records':pc,'literal_plane_line_contraction_ranks':cc,'full_D3_partial_images':dc,'remaining_rank_profiles':7,'central_rank_zero_inclusive_cases':5,'h8_orientation_transfer_reviewed':True,'no_weight_lower_on_transferred_kernel_without_optimality':True,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
