import json,importlib.util,itertools,collections,hashlib
from pathlib import Path
import os
os.chdir(Path(__file__).resolve().parents[3])
s=importlib.util.spec_from_file_location('Actual','proofs/sl3_F_2/cross_mode_rank4_18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
R=Path('proofs/sl3_F_2/residual_triangle_gap18');D=json.load(open(R/'data.json'));P=json.load(open('proofs/sl3_F_2/pencil_capacity18/data.json'))['pencils']
F=set(D['flags']);S=set(D['semisimple_points']);special=set(json.load(open('proofs/sl3_F_2/plane65_capacity13_18/data.json'))['directions'])
assert F=={x for x in range(1,256) if A.rank([sum((A.actual(x)>>(3*i+j)&1)<<j for j in range(3)) for i in range(3)])==1 and A.mul(A.actual(x),A.actual(x))==0}
E=[q['points'] for q in P if q['rank']<=9 and not (set(q['points'])&(F|special))];assert E==D['eligible_no_flag_planes'] or sorted(E)==sorted(D['eligible_no_flag_planes'])
deg=collections.Counter(x for e in E for x in e);regular=set(deg)-S;assert len(E)==266 and len(regular)==182 and collections.Counter(deg[x] for x in regular)=={1:98,2:84}
core=[e for e in E if set(e)<=S];assert len(core)==28 and collections.Counter(x for e in core for x in e)=={x:3 for x in S}
visited={min(S)}
while True:
 nxt=visited|set(x for e in core if set(e)&visited for x in e)
 if nxt==visited:break
 visited=nxt
assert visited==S and len(A.span(S))==256
h=collections.Counter((sum(A.dot(a,x) for x in F),sum(A.dot(a,x) for x in S)) for a in range(1,256));assert all(a<=b for a,b in h)
assert h=={(8,8):21,(12,12):42,(14,14):24,(10,14):84,(12,16):56,(6,18):28}
N=Path('proofs/sl3_F_2/no_flag_min6_branch18');C=json.load(open(N/'data.json'));codes=json.load(open('proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'))['canonical_codes']
def action(I,x):
 y=0
 for i,v in enumerate(I):
  if x>>i&1:y^=v
 return y
cells=0
for rec in C['physical_semisimple_covers']:
 I=rec['images'];assert len(A.span(I))==256 and action(I,64)==rec['physical_input']
 for i,j,k in itertools.product(range(8),repeat=3):
  aa,bb,cc=[A.actual(I[z]) for z in (i,j,k)]
  assert A.tr(A.mul(A.mul(aa,bb)^A.mul(bb,aa),cc))==A.T[i][j][k];cells+=1
words=0
for ci,cover in enumerate(C['code_covers']):
 rows=codes[ci]['generator_rows']
 for rec in cover['low6_input_maps']:
  H=rec['input_linear_images'];pi=rec['coordinate_permutation'];assert len(A.span(H))==256 and action(H,rec['source'])==rec['representative']
  for x in range(256):
   word=action(rows,x);moved=sum((word>>i&1)<<pi[i] for i in range(18));assert moved==action(rows,action(H,x));words+=1
out={'status':'PASS','review_scope':'Mathematical gap/branch audit plus independent packed actual matrix and static code-map replay','eligible_planes':len(E),'regular_degree_counts':dict(collections.Counter(deg[x] for x in regular)),'semisimple_cubic_edges':len(core),'core_connected':True,'actual_sem_tensor_cells':cells,'codeword_transport_checks':words,'residual_data_sha256':hashlib.sha256((R/'data.json').read_bytes()).hexdigest(),'partition_data_sha256':hashlib.sha256((N/'data.json').read_bytes()).hexdigest(),'new_global_bound':False}
for p in (R,N):(p/'analytic_review.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
