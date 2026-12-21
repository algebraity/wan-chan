"""Complete original-factor seven-D2 common-H obstruction.

Rebuilds actual restrictions and every containing rank-one space, checks
positive proper-span witnesses and all coupled original-factor XOR failures.
The full ordinary-rank argument and finite completeness proof are in README.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter, defaultdict
import argparse, hashlib, importlib.util, json, struct, subprocess, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
P = H.parent
ACTUAL = 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py'
ACTUAL_PIN = '332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695'
PRIMITIVE = 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
PRIMITIVE_PIN = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
PACKAGES = {
 'semisimple_central_hyperplane_lower10_F2': {
  'README.md': 'ee87178c42fa99fbb17fd610dda53cadb5a325a7866049f55d826f650c1a9f6f',
  'verify.py': 'c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d',
  'data.json': 'fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47',
  'independent_audit.py': '692b7d1336be16eadf29516d043b0299d361a846ea5ba259939163d1bfeedd20',
  'independent_audit.json': '16b4ff8d63d11e79a2345b5bdcc2e2f292fbceee5fc2972b1b361a53483176c6'},
 'semisimple_near5_thirteen_mu1_common_H_line_point8_form18': {
  'README.md': 'e4f5f3dcceaafb43780add1134e171fd98d46354e88c96e7460f451c2f67ddaf',
  'verify.py': 'cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2',
  'data.json': 'fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285',
  'independent_audit.py': 'b62283f07e2f8501022dc031e5e75d088ce081aa178cff87a3844c976c87a48d',
  'independent_audit.json': '41cf47d3c06da7e49c01691b046d396901c1aef5036d2ebffa41e9499b52df5f'}
}
WB = (1, 4, 64, 128)

def sha(p):
 return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def load(name, path):
 spec = importlib.util.spec_from_file_location(name, path)
 m = importlib.util.module_from_spec(spec)
 spec.loader.exec_module(m)
 return m

def dot(a, b):
 return (a & b).bit_count() & 1

def span(vs):
 s = {0}
 for v in vs:
  s.update(v ^ w for w in tuple(s))
 return s

def pivots(vs):
 ps = {}
 for v in vs:
  while v:
   i = v.bit_length() - 1
   if i in ps: v ^= ps[i]
   else:
    ps[i] = v
    break
 return ps

def rem(v, ps):
 for i in sorted(ps, reverse=True):
  if v >> i & 1: v ^= ps[i]
 return v

def basis(space, initial=()):
 bs = list(initial)
 s = span(bs)
 for v in sorted(space):
  if v not in s:
   bs.append(v)
   s = span(bs)
 assert s == set(space)
 return bs

def ann(vs):
 return {v for v in range(256) if all(not dot(v, s) for s in vs)}

def factors(p):
 b = next(p >> (4*i) & 15 for i in range(5) if p >> (4*i) & 15)
 a = sum(bool(p >> (4*i) & 15) << i for i in range(5))
 assert p == sum(b << (4*i) for i in range(5) if a >> i & 1)
 return a, b

def codec(vs, targets):
 ps = {}
 rel = 0
 for j, v in enumerate(vs):
  z = 1 << j
  while v:
   i = v.bit_length() - 1
   if i in ps:
    v ^= ps[i][0]
    z ^= ps[i][1]
   else:
    ps[i] = v, z
    break
  if not v:
   if rel: return None
   rel = z
 if len(ps) != 9: return None
 assert rel
 zs = []
 for v in targets:
  z = 0
  while v:
   i = v.bit_length() - 1
   assert i in ps
   v ^= ps[i][0]
   z ^= ps[i][1]
  zs.append(z)
 return rel, zs

def positive_xor(columns, target):
 ps = pivots(columns)
 missing = rem(target, ps)
 assert missing, 'Compatible original-factor two-block extension found'
 f = missing & -missing
 for i in sorted(ps):
  if dot(ps[i], f): f ^= 1 << i
 assert 0 < f < 1 << 48
 assert dot(f, target) == 1 and all(not dot(f, c) for c in columns)
 return f, len(ps)

def compute():
 pins = {str((P/n/f).relative_to(ROOT)): h for n, fs in PACKAGES.items() for f, h in fs.items()}
 pins.update({ACTUAL: ACTUAL_PIN, PRIMITIVE: PRIMITIVE_PIN})
 pins[str((H/'catalogue.cpp').relative_to(ROOT))] = sha(H/'catalogue.cpp')
 gp = H/'dependency_graph.py'
 pins[str(gp.relative_to(ROOT))] = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
 for p, h in pins.items(): assert sha(ROOT/p) == h, p
 graph = load('seven_D2_dependencies', gp).compute(pins)
 assert not graph['errors'] and graph['all_transitive_shortcuts_redundant']
 M = load('seven_D2_actual', ROOT/ACTUAL)
 T = M.actual()
 x = 64
 W = span(WB)
 D = span((1,4,128))
 AX = ann([x])
 assert len(W) == 16 and len(AX) == 128 and all(T[x][w] == 0 for w in W)
 planes = sorted({tuple(sorted(span((a,b)))) for a,b in combinations(sorted(D-{0}),2)})
 assert len(planes) == 7
 r1 = [sum(b << (4*i) for i in range(5) if a >> i & 1) for a in range(1,32) for b in range(1,16)]
 assert len(set(r1)) == 465
 contexts = []
 lines = ['7']
 for plane in planes:
  S = basis(plane)
  assert len(S) == 2
  ab = basis(ann(S), [x])[1:]
  assert len(ab) == 5
  columns = [sum(dot(T[a][w],1 << k) << (4*i+j) for i,a in enumerate(ab) for j,w in enumerate(WB)) for k in range(8)]
  jp = pivots(columns)
  assert len(jp) == 6
  J = [jp[i] for i in sorted(jp, reverse=True)]
  Q = span(T[a][w] for a in ab for w in WB)
  assert len(Q) == 64 and Q < AX
  ys = [next(y for y in sorted(W) if all(dot(s,y) == int(i==j) for i,s in enumerate(S))) for j in range(2)]
  assert len(pivots([x]+ab+ys)) == 8
  groups = defaultdict(list)
  for p in r1: groups[rem(p,jp)].append(p)
  inside = groups.pop(0,[])
  lines.append(' '.join(map(str,S+[len(J)]+J+[len(inside)]+inside+[len(groups)])))
  lines.extend(' '.join(map(str,[q,len(pts)]+pts)) for q,pts in sorted(groups.items()))
  contexts.append(dict(full_S_basis=S,physical_AnnS_mod_x_basis=ab,physical_middle_W_basis=list(WB),physical_first_complement=ys,all8_actual_third_slice_matrices20=columns,actual_J_basis20=J,actual_full_third_Q_basis=basis(Q),all_R1_points_in_J=inside,occupied_quotient_classes=len(groups)))
 work = ROOT/'.work/sl3_F_2/seven_D2_clean_primary'
 work.mkdir(parents=True,exist_ok=True)
 binary = work/'catalogue'
 subprocess.run(['g++','-O3','-std=c++17',str(H/'catalogue.cpp'),'-o',str(binary)],check=True,capture_output=True,text=True,timeout=60)
 text = '\n'.join(lines)+'\n'
 (work/'actual_kernel_input.txt').write_text(text)
 run = subprocess.run([str(binary)],input=text,check=True,capture_output=True,text=True,timeout=120)
 catalogue = [json.loads(line) for line in run.stdout.splitlines()]
 assert len(catalogue) == 7
 lower = json.loads((P/'semisimple_central_hyperplane_lower10_F2/data.json').read_text())
 canonical_E = {(r['SEM_input'],tuple(r['central_E_points'])) for r in lower['all196_actual_central_E_records']}
 profile_rows = []
 totals = Counter()
 all_witnesses = hashlib.sha256()
 for si,(c,cat) in enumerate(zip(contexts,catalogue)):
  assert c['full_S_basis'] == cat['S_basis']
  J = c['actual_J_basis20']
  ab = c['physical_AnnS_mod_x_basis']
  Q = span(c['actual_full_third_Q_basis'])
  qb = c['actual_full_third_Q_basis']
  ys = c['physical_first_complement']
  pointsets = []
  seen = set()
  for pts in cat['all_extension_R1_points']:
   pp = pivots(pts)
   assert len(pp) == 9 and all(not rem(j,pp) for j in J)
   assert set(pts) == {p for p in r1 if not rem(p,pp)}
   key = tuple(sorted(span(pts)))
   assert key not in seen
   seen.add(key)
   pointsets.append(sorted(pts))
  assert len(pointsets) == cat['dimension9']['generated_spaces']
  for dim in (6,7,8): assert cat[f'dimension{dim}']['generated_spaces'] == 0
  c['complete_containing_space_catalogue'] = cat
  totals['S_planes'] += 1
  totals['rank9_pair_spaces'] += len(pointsets)
  totals['positive_quotient_proper_span_functionals'] += cat['positive_functionals_directly_checked']
  for beta in sorted(D-{0}):
   E = {w for w in W if not dot(beta,w)}
   eb = basis(E,[x])
   assert len(eb) == 3 and (x,tuple(sorted(E))) in canonical_E
   assert span(T[u][e] for u in range(256) for e in eb) == AX
   actual_targets = [sum(T[y][e] << (8*j) for j,e in enumerate(eb)) for y in ys]
   target = actual_targets[0] | (actual_targets[1] << 24)
   middle_beta = sum(dot(beta,w) << j for j,w in enumerate(WB))
   lambda0 = min(AX-Q)
   d = next(v for v in sorted(ann(Q)) if dot(lambda0,v))
   vh = [sum(dot(T[y][e],d) << j for j,e in enumerate(eb)) for y in ys]
   assert any(vh)
   q_columns = [sum(q << (8*j) for j in range(3) if vh[0] >> j & 1) | (sum(q << (8*j) for j in range(3) if vh[1] >> j & 1) << 24) for q in qb]
   census = Counter()
   ranks = Counter()
   stream = hashlib.sha256()

   def check(ps,bw,typ,space_index):
    cd = codec(ps,c['all8_actual_third_slice_matrices20'])
    if cd is None: return
    rel,zs = cd
    census[typ+'_rank9_profiles'] += 1
    support = rel
    for zz in zs: support |= zz
    if support != 1023:
     census[typ+'_forced_zero_full_C'] += 1
     return
    C0 = [sum((zz >> i & 1) << j for j,zz in enumerate(zs)) for i in range(10)]
    assert all(cc in Q for cc in C0) and span(C0) == Q
    be = [sum(dot(sum(w for j,w in enumerate(WB) if b >> j & 1),e) << k for k,e in enumerate(eb)) for b in bw]
    assert all(be)
    cb = [cc ^ (lambda0 if rel >> i & 1 else 0) for i,cc in enumerate(C0)]
    assert all(cb)
    cols0 = [sum(cc << (8*j) for j in range(3) if b >> j & 1) for b,cc in zip(be,cb)]
    columns = cols0 + [v << 24 for v in cols0] + q_columns
    assert len(columns) == 26
    f,rk = positive_xor(columns,target)
    raw = struct.pack('<28Q',si,beta,space_index,{'distinct10':0,'double':1,'zero':2}[typ],*ps,*bw,rel,rk,f,target)
    stream.update(raw)
    all_witnesses.update(raw)
    ranks[str(rk)] += 1
    census[typ+'_combined_26variable_systems'] += 1
    census[typ+'_positive_XOR_contradictions'] += 1

   for ei,pts in enumerate(pointsets):
    points = [p for p in pts if factors(p)[1] != middle_beta]
    if len(pivots(points)) != 9: continue
    census['allowed_rank9_pair_spaces'] += 1
    for pp in combinations(points,10):
     check(pp,[factors(p)[1] for p in pp],'distinct10',ei)
    for bs in combinations(points,9):
     if len(pivots(bs)) != 9: continue
     bw = [factors(p)[1] for p in bs]
     for q in bs: check(bs+(q,),bw+[factors(q)[1]],'double',ei)
     for b in range(1,16):
      if b != middle_beta: check(bs+(0,),bw+[b],'zero',ei)
   totals['S_beta_contexts'] += 1
   totals.update(census)
   profile_rows.append(dict(S_index=si,beta=beta,physical_central_E_basis=eb,actual_first_complement_targets24=actual_targets,full_lambda0=lambda0,actual_d_annihilating_Q=d,actual_v_h=vh,census=dict(census),combined_system_rank_census=dict(ranks),positive48bit_XOR_witness_stream_sha256=stream.hexdigest()))
 for p,h in pins.items(): assert sha(ROOT/p) == h,p
 assert totals['rank9_pair_spaces'] == 102 and totals['S_beta_contexts'] == 49
 systems = sum(v for k,v in totals.items() if k.endswith('_combined_26variable_systems'))
 assert systems == 540096
 return dict(scope='Exact canonical seven-S-in-D common-H-line P5/H3/G10 original-factor exclusion over F2; no other S-domain or global-rank claim.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,all465_nonzero_rankone_matrices20=r1,all7_actual_contexts_and_complete_pair_space_covers=contexts,all49_complete_original_product_controls=profile_rows,complete_census=dict(totals),positive48bit_XOR_witness_stream_sha256=all_witnesses.hexdigest(),all540096_combined_systems_have_directly_checked_positive_XOR_contradictions=True,all_original_first_S_coordinates_and_shared_full_C_lift_retained=True,zero_projected_products_all14_middle_directions_and_repetitions_retained=True,all_full_middle_N_lifts_arbitrary_and_invisible_to_both_actual_blocks=True,no_new_selected_B_point_or_full_original_C_upper_bound_premise=True,complete_canonical_seven_S_common_H_subcase_excluded=True,other1785_disjoint_N_and840_line_N_common_H_S_domains_separate=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=None)

def main():
 ap = argparse.ArgumentParser()
 ap.add_argument('--freeze',action='store_true')
 a = ap.parse_args()
 started = time.time()
 st = time.monotonic()
 data = compute()
 if a.freeze:
  assert not (H/'data.json').exists()
  (H/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 else:
  assert data == json.loads((H/'data.json').read_text())
 receipt = dict(status='COMPLETE_CANONICAL_SEVEN_D2_COMMON_H_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),started_unix=started,stopped_unix=time.time(),actual_S_planes=7,actual_S_beta_controls=49,complete_rank9_pair_spaces=102,combined_original_factor_systems=540096,positive_quotient_proper_span_functionals=data['complete_census']['positive_quotient_proper_span_functionals'],positive48bit_XOR_witness_stream_sha256=data['positive48bit_XOR_witness_stream_sha256'],all_original_factors_lifts_zero_products_and_repetitions_retained=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze: (H/'verification.json').write_text(json.dumps(receipt,indent=2)+'\n')
 print(json.dumps(receipt,indent=2))

if __name__ == '__main__': main()
