"""Independent complete static replacements for the two earlier RAM classes."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2]
DATA='668ef6a86dcc755cf425c54b6b0fc5e6fe2b37335ed2a4316ea952b4ec08ace9'
VERIFY='095bb9be57d634f5a5ff97301347bc81930da7de803d3f21506d89a61b2898a2'
HP=P.parent/'flag_middle_ten_six_line_obstruction18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(HP)=='252ecf6c20070632ea850766e2158fe5edb5364766e9e6e7537e0c42979839dd'
s=importlib.util.spec_from_file_location('independent_line_and_minor_algebra',HP);H=importlib.util.module_from_spec(s);s.loader.exec_module(H)
M=H.M;G=H.G;app=H.app;span=H.span;dot=H.dot
def basis(values):
 p={}
 for v in values:
  while v:
   b=v.bit_length()-1
   if b in p:v^=p[b]
   else:p[b]=v;break
 return [p[b] for b in sorted(p)]
def check_base_failure(c,sets,floors):
 assert c['mode'] in ('U','V');caps=M.capacities(sets)[c['mode']];assert c['caps']==caps
 if c['kind']=='LIVE_CAPACITY':assert caps['live']<11;return 0
 assert c['kind']=='ALL_LINES_FAIL' and [r['line'] for r in c['failures']]==list(range(8))
 for r in c['failures']:assert 1<=r['input']<=7 and caps['point'][r['input']-1]<floors[r['input'],r['line']]
 return 8
def mode_cover(records,first,flags,options,base,floors):
 assert len(records)==7**len(flags) and [r['index'] for r in records]==list(range(7**len(flags)))
 assert [tuple(r['line_masks']) for r in records]==list(product(*options))
 tables=[];types=Counter();linefail=0
 for rec in records:
  sets=[];bs=[]
  for t in range(13):
   allowed={c for c in base[t] if all(not dot(first[t],f['local']) or sum(dot(c,w)<<j for j,w in enumerate(f['radical_basis'])) in(0,ell) for f,ell in zip(flags,rec['line_masks']))}
   # Reconstruct the deterministic basis convention for the certificate's
   # matrix-coordinate labels; completeness is checked separately on full sets.
   basebasis=basis(sorted(base[t]));assert span(basebasis)==base[t]
   B=basis([c for c in span(basebasis) if c in allowed]);assert G.rank(B)==len(B) and span(B)==allowed
   sets.append(allowed);bs.append(B)
  kind,n=H.cap_check(rec,sets,flags,first,floors);types[kind or 'SURVIVES']+=1;linefail+=n;tables.append((sets,bs))
 survivors=[i for i,r in enumerate(records) if r['capacity_failure'] is None]
 return tables,survivors,types,linefail
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==VERIFY
 assert sha(M.GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());assert d['verifier_sha256']==VERIFY and [r['index'] for r in d['cases']]==[4,14]
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 cover=json.loads((P.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());geo=M.geometry()
 target=sum(G.tau(G.matrix(M.W[k]),G.matrix(M.Q[i]),G.matrix(M.Q[j]))<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 floors={(v,e):M.point_floor(v,e) for v,e in product(range(1,8),range(8))}
 outer={(a,b):M.outer(a,b) for a,b in product(range(128),repeat=2)};summaries=[];orbitcases=[]
 for case in d['cases']:
  index=case['index'];first=case['fixed_first'];assert first==cover['survivors'][index]['fixed_first']
  tight=[(u,rad) for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r]
  near=[u for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r+1]
  assert len(near)=={4:6,14:0}[index] and near==case['near'] and [r['choice'] for r in case['orientations']]==list(range(1<<len(near)))
  flags=[];options=[]
  for u,y,r,rad in geo:
   X=G.matrix(y)
   if all(v==0 for row in G.mul(X,X) for v in row) and sum(dot(q,u) for q in first)==6:
    B=basis(sorted(rad));assert G.rank(B)==4 and span(B)==rad and 1 in rad
    coords=[v for v in range(16) if app(B,v)==1];assert len(coords)==1
    opts=[a for a in range(1,16) if not dot(a,coords[0])];assert len(opts)==7
    flags.append({'local':u,'physical':y,'rank':r,'radical_basis':B});options.append(opts)
  assert len(flags)=={4:1,14:3}[index]
  stats=Counter();mode_hist=Counter();rounds=Counter();before=dict(M.COUNTS)
  for rec in case['orientations']:
   constraints={m:[{1} for _ in range(13)] for m in ('U','V')}
   for u,y,r,rad in geo:
    active=[t for t,q in enumerate(first) if dot(q,u)]
    if any(u==q for q,rr in tight):modes=('U','V')
    elif u in near:modes=('U',) if rec['choice']>>near.index(u)&1 else ('V',)
    else:modes=()
    for m,t in product(modes,active):constraints[m][t]|=rad
   base={m:[{c for c in range(0,256,2) if all(not dot(c,w) for w in ws)} for ws in constraints[m]] for m in ('U','V')}
   assert all(1 in ws for rows in constraints.values() for ws in rows)
   kind=rec['kind'];assert kind in ('BASE_CAPACITY','MODE_CAPACITY','PAIRS')
   if kind=='BASE_CAPACITY':
    stats['base_capacity_orientations']+=1;stats['base_all_commonline_failures']+=check_base_failure(rec['certificate'],base,floors);continue
   tables={};survivors={}
   names=(rec['mode'],) if kind=='MODE_CAPACITY' else ('U','V')
   assert all(m in ('U','V') for m in names)
   for m in names:
    records=rec['line_choices'] if kind=='MODE_CAPACITY' else rec[m+'_line_choices']
    table,surv,types,n=mode_cover(records,first,flags,options,base[m],floors)
    tables[m]=table;survivors[m]=surv;mode_hist.update(types);stats['mode_line_tables']+=1;stats['line_all_commonline_failures']+=n;stats['full_line_slot_domains']+=(7**len(flags))*13
   if kind=='MODE_CAPACITY':
    assert not survivors[rec['mode']];stats['complete_zero_survivor_mode_orientations']+=1;continue
   assert survivors['U']==rec['U_survivors'] and survivors['V']==rec['V_survivors']
   assert survivors['U'] and survivors['V'];stats['pair_orientations']+=1
   assert [(r['U'],r['V']) for r in rec['pair_leaves']]==list(product(survivors['U'],survivors['V']))
   for leaf in rec['pair_leaves']:
    a,b=leaf['U'],leaf['V'];bu=tables['U'][a][1];bv=tables['V'][b][1]
    stats['ordered_pair_leaves']+=1
    if leaf['kind']=='LINEAR_SEPARATOR':
     h=leaf['separator196'];assert 0<h<1<<196 and dot(h,target);parts=[(h>>(49*k))&((1<<49)-1) for k in range(4)]
     for t,q in enumerate(first):
      local=app(parts,q)
      for c,e in product(bu[t],bv[t]):assert not dot(local,outer[c>>1,e>>1]);stats['separator_generator_pairings']+=1
     stats['linear_negative_pairs']+=1
    else:
     assert leaf['kind']=='MINOR_CONTRADICTION'
     dom={name:[{'basis_covectors8':B} for B in bs] for name,bs in (('U',bu),('V',bv))}
     labels,gs=M.generators(first,dom);M.minor_proof(labels,gs,target,leaf['certificate']);stats['product_leaves']+=1;rounds[len(leaf['certificate']['rounds'])]+=1
  assert stats['base_capacity_orientations']=={4:58,14:0}[index] and stats['base_capacity_orientations']+stats['complete_zero_survivor_mode_orientations']+stats['pair_orientations']==1<<len(near)
  assert stats['linear_negative_pairs']=={4:32,14:192}[index] and stats['product_leaves']=={4:0,14:64}[index]
  assert stats['ordered_pair_leaves']=={4:32,14:256}[index]
  delta={k:M.COUNTS[k]-before[k] for k in M.COUNTS if k not in ('capacity_line_failures','domain_sets','separator_pairings')}
  orbit=next(r['cases'] for r in cover['orbits'] if r['representative']==index);orbitcases+=orbit
  summaries.append({'index':index,'near_inputs':near,'complete_near_orientations':1<<len(near),'line_inputs':[r['local'] for r in flags],**dict(stats),
   'line_mode_capacity_histogram':dict(mode_hist),'minor_round_histogram':dict(rounds),**delta,'actual_orbit_first_lists':orbit})
 assert len(orbitcases)==len(set(orbitcases))==16
 report={'status':'INDEPENDENT_COMPLETE_CLASSES4_14_STATIC_NEAR_LINE_AND_MINOR_PASS','data_sha256':DATA,'primary_verifier_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
  'cases':summaries,'actual_target_coefficients':196,'complete_actual_first_lists':sorted(orbitcases),'full_covector_extensions_and_affine_preimages_retained':True,
  'all_common_outside_lines_retained':True,'no_internal_pair_symmetry_reduction_used':True,'separate_boolean_monomial_representation':True,'field_scope':'F2 only; Boolean squares explicit',
  'primary_verifier_imported':False,'formal_pending':True,'solver_calls':0,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
