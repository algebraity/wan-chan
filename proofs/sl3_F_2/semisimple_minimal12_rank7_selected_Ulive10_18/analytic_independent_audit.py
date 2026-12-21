"""Agent2 separate finite review, direct 3x3 trace tensor; no primary imports."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import json,hashlib,time
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=P.parents[1]
PINS={'semisimple_minimal12_rank7_selected_Ulive10_18':('01397d392775d9eca6d57136c85e3d428e092b3185f352001bd81e276172197b','ae7a5369e233d05b48fa6cf05f022d8447a31f35bc0beb5ccbce3d2cd096c01f'),'semisimple_near5_thirteen_balanced_point_lower8_18':('83b4b2327076092f39cf0f16cbf28ab612992a683dd88616b9fec66c06f07a6e','86c8156142568866911acf9579f930af6f37424c1a4cf20ae8617e85caee5827')}
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in tuple(s)}
 return s
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return (a&273).bit_count()%2
def planes(s):return {tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(s-{0}),2)if a^b in s}
def main():
 st=time.monotonic();pd,ps=PINS[HERE.name];assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps;d=json.loads((HERE/'data.json').read_text())
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 tau=[[[tr(mul(mul(a,b)^mul(b,a),c))for c in BS]for b in BS]for a in BS]
 rows={x:[sum((sum(tau[i][j][k]for i in range(8)if x>>i&1)%2)<<k for k in range(8))for j in range(8)]for x in range(1,256)}
 rads={x:{v for v in range(256)if all(not dot(v,r)for r in rs)}for x,rs in rows.items()}
 sem={x for x in range(1,256)if mul(lin(BS,x),lin(BS,x))==lin(BS,x)};assert len(sem)==28
 if HERE.name.endswith('Ulive10_18'):
  rs=d['all336_actual_geometries'];assert len(rs)==336 and len({(r['sem_input'],r['rank7_kernel_input'])for r in rs})==336
  for r in rs:
   x,v=r['sem_input'],r['rank7_kernel_input'];assert x in sem
   U=span(r['U_basis']);V=span(r['W_v_basis']);assert U==rads[x]&rads[v] and len(U)==4 and V==rads[v] and len(V)==16
   AU={a for a in range(256)if all(not dot(a,u)for u in U)};AV={a for a in range(256)if all(not dot(a,w)for w in V)}
   assert span(r['AnnU_basis'])==AU and span(r['restriction_kernel_basis'])==AV and len(AU)==64 and len(AV)==16
   images={sum(dot(a,w)<<i for i,w in enumerate(r['W_v_basis']))for a in AU};assert len(images)==4 and r['restriction_rank']==2
  hs=d['all502_nontrivial_nine_live_relations'];assert {r['relation9']for r in hs}=={h for h in range(512)if h.bit_count()>=2}
  absorptions=retained=0
  diag=sum(1<<(9*j+j)for j in range(9))
  for r in hs:
   h=r['relation9'];support=[p for p in range(9)if h>>p&1];assert r['all_allowed_removals']==support
   for p in support:
    changed=0
    for j in range(9):
     if j==p:continue
     changed^=1<<(9*j+j)
     if h>>j&1:changed^=1<<(9*j+p)
    assert changed^diag==sum(1<<(9*j+p)for j in support);absorptions+=1
   assert len(r['removal_retaining_each_slot'])==9
   for j,p in enumerate(r['removal_retaining_each_slot']):assert p!=j and p in support;retained+=1
  assert absorptions==2295 and retained==4518
  table=d['all49_eight_live_point_support_cases'];assert {(r['A_v_support6'],r['C_v_support6'])for r in table}=={(a,c)for a,c in product(range(64),repeat=2)if a.bit_count()>=5 and c.bit_count()>=5}
  cats=Counter()
  for z in table:
   a,c=z['A_v_support6'],z['C_v_support6'];L=48
   if a==63:kind='A6_forces_six_B_radical_zeros'
   elif c==63:kind='C6_forces_six_B_radical_zeros'
   elif a&L==L:kind='A5_contains_two_independent_C_radical_columns'
   elif c&L==L:kind='C5_contains_two_independent_A_radical_columns'
   elif a!=c:assert a|c==63;kind='different_five_supports_force_six_B_radical_zeros'
   else:assert a&15==15 and (a&L).bit_count()==1;kind='same_five_support_is_forbidden_balanced_5_4_5'
   assert z['exclusion']==kind;cats[kind]+=1
  assert dict(cats)==d['eight_live_exclusion_histogram']
  assert Counter(r['rank4_kernel_type']for r in rs)=={'SEM':168,'FLAG':168}
  counts={'actual_quotient_geometries':336,'eight_live_support_cases':49,'relations':502,'packed_full_absorptions':absorptions,'retained_slot_cover':retained}
 else:
  pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
  rs=d['all28_actual_SEM_records'];assert {r['SEM_input']for r in rs}==sem;hc=lc=0;hh=Counter();lh=Counter()
  for r in rs:
   x=r['SEM_input'];wb=r['W_basis'];assert span(wb)==rads[x] and lin(wb,r['center_local'])==x
   xc=r['center_local'];records=r['all8_outside_kernel_hyperplanes'];expected={frozenset(v for v in range(16)if not dot(n,v))for n in range(1,16)if dot(n,xc)}
   assert {frozenset(h['kernel_locals'])for h in records}==expected and len(records)==8
   avoiding=planes(set(range(16)))-{ps for ps in planes(set(range(16)))if xc in ps};assert len(avoiding)==28
   assert Counter(pm[tuple(sorted(lin(wb,u)for u in ps))]['rank']for ps in avoiding)=={8:21,10:7}
   for h in records:
    H=set(h['kernel_locals']);n=h['outside_W_line'];assert H=={v for v in range(16)if not dot(n,v)} and xc not in H
    actualten={ps for ps in planes(H)if pm[tuple(sorted(lin(wb,u)for u in ps))]['rank']==10};assert len(actualten)==h['rank10_pencil_count'];hh[len(actualten)]+=1
    ps=tuple(h['rank10_local_pencil']);phys=tuple(sorted(lin(wb,u)for u in ps));assert ps in actualten and list(phys)==h['rank10_physical_pencil'] and pm[phys]['witness']==h['rank10_witness'];hc+=1
    lines=h['all16_active_line_intersections'];assert {z['active_line']for z in lines}==set(range(16))
    for z in lines:
     ell=z['active_line'];ker={v for v in H if not dot(ell,v)};assert len(ker)==1<<z['kernel_dimension']
     pp=tuple(z['local_pencil']);assert pp in planes(ker);phy=tuple(sorted(lin(wb,u)for u in pp));assert list(phy)==z['physical_pencil'];q=pm[phy];assert q['rank']==z['lower']>=8 and q['witness']==z['witness'];lc+=1;lh[q['rank']]+=1
  assert hc==224 and lc==3584 and hh=={1:168,4:56};assert {str(k):v for k,v in hh.items()}==d['hyperplane_rank10_count_histogram'];assert {str(k):v for k,v in lh.items()}==d['line_intersection_pencil_histogram']
  assert all(z['remaining_terms']==13-z['selected_point_weight']<z['chosen_pencil_lower']for z in d['excluded_point_weights'])
  counts={'actual_SEM_inputs':28,'complete_outside_kernel_hyperplanes':hc,'line_intersection_pencils':lc,'literal_avoiding_planes':784}
 report={'status':'AGENT2_INDEPENDENT_PEER_PASS','primary_data_sha256':pd,'primary_source_sha256':PINS[HERE.name][1],'audit_source_sha256':sha(Path(__file__)),**counts,'solver_calls':0,'global_rank19_claimed':False,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
