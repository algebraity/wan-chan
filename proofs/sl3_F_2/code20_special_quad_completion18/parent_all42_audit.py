"""Independent frozen-proof replay of all42 physical matrix completions."""
import sys,json,itertools,time,collections,datetime,hashlib
from pathlib import Path
HERE=Path(__file__).resolve().parent;R=HERE.parents[2];sys.path.insert(0,str(R/'code/verification'))
from sl3 import TAU,contraction,pack,dot,rank2,span2
began=time.monotonic();started=datetime.datetime.now(datetime.timezone.utc).isoformat()
d=json.loads((R/'proofs/sl3_F_2/code20_special_quad_sixspace18/data.json').read_text())
frozen=json.loads((HERE/'data.json').read_text())
assert hashlib.sha256((HERE/'data.json').read_bytes()).hexdigest()=='d24f04c05bb1c51934d31c4b5488430b429c0dc58129c11f7b7fcb8081a2e0c6'
assert hashlib.sha256((R/'proofs/sl3_F_2/code20_special_quad_sixspace18/data.json').read_bytes()).hexdigest()==frozen['sixspace_shape_sha256']
assert hashlib.sha256((R/'proofs/sl3_F_2/code20_special_quad_hosts18/data.json').read_bytes()).hexdigest()==frozen['physical_host_cover_sha256']
Q=d['code_columns'];E=d['exceptional_inputs'];HB=d['hook_input_basis'];L=span2([120,1]);G=[];regs=[]
for slot in d['slot_domains']:
 t=slot['slot']
 if t in (2,5):continue
 outside=[r for r in slot['domain_elements'] if r not in L];assert outside
 rv=pack([dot(outside[0],b) for b in HB]);assert rv
 assert all(pack([dot(r,b) for b in HB]) in (0,rv) for r in slot['domain_elements'])
 gen=[]
 for x in HB:
  gen.extend([rv if dot(Q[t],x) and rv>>i&1 else 0 for i in range(6)])
 G.append(sum(row<<(6*i) for i,row in enumerate(gen)));regs.append((t,rv))
assert len(G)==16 and rank2(G)==16
assert G==frozen['restricted_product_tensor_columns']
sumG=0
for g in G:sumG^=g
hook=[]
for i in range(6):
 for j in range(6):
  row=0
  for k in range(6):
   if len({i,j,k})==3 and sorted((i,j,k)) in ([0,1,2],[0,3,4]):row|=1<<k
  hook.append(row)
assert sumG==sum(row<<(6*i) for i,row in enumerate(hook))
source_rows=[sum(((g>>j)&1)<<t for t,g in enumerate(G)) for j in range(216)]
source_rhs=[(sumG>>j)&1 for j in range(216)]
assert source_rows==frozen['restricted_product_source_rows'] and source_rhs==frozen['restricted_product_source_rhs']
for t,c in enumerate(frozen['product_coefficient_certificates']):
    mask=rhs=0
    for i in c['source_row_indices']:mask^=source_rows[i];rhs^=source_rhs[i]
    assert mask==c['coefficient_mask']==1<<t and rhs==c['rhs']==1
canonical=[]
for e in E:
 rows=[0]*6
 for t,rv in regs:
  if dot(Q[t],e):
   for i in range(6):
    if rv>>i&1:rows[i]^=rv
 assert rank2(rows)==2 and all(not(row>>i&1) for i,row in enumerate(rows))
 canonical.append(rows)
assert canonical==[c['rows'] for c in frozen['canonical_regular_blocks']]
can_union=rank2([r for rows in canonical for r in rows]);assert can_union==3
can_inter=set.intersection(*(span2(rows) for rows in canonical));assert can_inter=={0}
Ns={(0,)*6}
for u,v in itertools.combinations(range(1,64),2):
 rows=tuple((v if u>>i&1 else 0)^(u if v>>i&1 else 0) for i in range(6))
 assert rank2(rows)==2 and all(not(row>>i&1) for i,row in enumerate(rows))
 Ns.add(rows)
assert len(Ns)==652 and Ns=={tuple(r['rows']) for r in frozen['rank_at_most_two_N']};Ns=sorted(Ns)
physical=json.loads((R/'proofs/sl3_F_2/code20_special_quad_hosts18/data.json').read_text())['surviving42_unordered_SEM_sets'];assert len(physical)==42
results=[];compatible=0;patterns=collections.Counter()
for record in physical:
 basis=record['U_basis'];mats=[]
 for e in record['E']:
  full=[pack(row) for row in contraction(TAU,0,e)]
  mv=[pack([dot(row,b) for row in full]) for b in basis]
  small=[pack([dot(a,mv[k]) for k in range(6)]) for a in basis]
  assert rank2(small)==4 and all(not(row>>i&1) for i,row in enumerate(small));mats.append(small)
 choices=[]
 for n in Ns:
  residual=[[a^b for a,b in zip(m,n)] for m in mats]
  if not all(rank2(rows)==2 for rows in residual):continue
  union=rank2([r for rows in residual for r in rows]);inter=set.intersection(*(span2(rows) for rows in residual))
  choices.append(dict(N_rows=n,combined_row_dimension=union,common_row_dimension=(len(inter)).bit_length()-1))
  patterns[(union,(len(inter)).bit_length()-1)]+=1
  if union==3 and inter=={0}:compatible+=1
 results.append(dict(**record,point_slices=mats,rank2_residual_completions=choices))
report=dict(status='ALL42_LITERAL_PHYSICAL_MATRIX_COMPLETION_CHECKS_PASS',started_utc=started,stopped_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),seconds=round(time.monotonic()-began,6),canonical_mu_map_rank=16,canonical_mu_all_one_for_hook=True,canonical_regular_residual_ranks=[2]*4,canonical_combined_row_dimension=3,canonical_common_row_dimension=0,canonical_regular_slice_rows=canonical,alternating_N_candidates=652,physical_cases=42,rank2_residual_completion_counts=[len(v['rank2_residual_completions']) for v in results],physical_rowspace_patterns={str(k):v for k,v in patterns.items()},compatible_with_canonical_invariants=compatible,records=results,frozen_proof_data_sha256=hashlib.sha256((HERE/'data.json').read_bytes()).hexdigest(),independent_verifier_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),actual_mathematical_composition_pending=True,Lean_pending=True,global_rank_claim=None)
assert compatible==0
(HERE/'parent_all42_audit.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:report[k] for k in ('status','seconds','canonical_mu_map_rank','alternating_N_candidates','physical_cases','physical_rowspace_patterns','compatible_with_canonical_invariants')}))
