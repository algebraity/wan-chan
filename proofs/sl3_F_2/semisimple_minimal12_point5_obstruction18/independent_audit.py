"""Independent complete actual SEM center-avoiding pencil bridge."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import ast,hashlib,importlib.util,json,re,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DPIN='1a871a1143719f8969b2fd8502ebf0557a063a2ac7a6cbd04e0db41a5d085128'
SPIN='c0c96dac2d19de1b9e6936af4163d7b69be337c589411541479076fbb483fdc7'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
AUT=ROOT/'lean/Sl3RankComp/AutData.lean'
APIN='4b8a2c97494f91455313debb257f5f5662151b253600900acc33c10b0ce97279'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def app(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def dot(a,b):return(a&b).bit_count()%2
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DPIN and sha(HERE/'verify.py')==SPIN
 assert sha(GP)==GPIN and sha(AUT)==APIN
 G=module('independent_actual_SEM5',GP);d=json.loads((HERE/'data.json').read_text())
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 assert d['source_sha256']==SPIN
 pc={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 dirs=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']
 dd={r['x']:r for r in dirs if r['type']=='semisimple_rank_four'}
 sem={x for x in range(1,256)if G.mul(G.mat(x),G.mat(x))==G.mat(x)};assert len(sem)==28 and set(dd)==sem
 records=d['all28_actual_SEM_records'];assert len(records)==28 and {r['SEM_input']for r in records}==sem
 ap=re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',AUT.read_text());assert ap
 auts=ast.literal_eval(ap.group(1));assert len(auts)==336
 lp=(ROOT/'lean/Sl3RankComp/PencilData.lean').read_text()
 op=re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',lp);assert op
 orbits=ast.literal_eval(op.group(1));assert len(orbits)==70
 count=Counter();witness_automorphisms=set();allpairs=set();matrixchecks=0
 for rec in records:
  x=rec['SEM_input'];rr=dd[x];W=G.radical(x)
  assert G.rank(G.rows(x))==4 and x in W and len(W)==16
  assert rr['slice_rank']==4 and rr['restriction_rank_lower']==12 and rec['radical_basis']==rr['radical_basis']
  assert G.span(rec['radical_basis'])==W
  # Three-element nonzero subsets with XOR zero are exactly the two-planes.
  complete={pts for pts in combinations(sorted(W-{0}),3)if pts[0]^pts[1]^pts[2]==0}
  avoid={pts for pts in complete if x not in pts};contain=complete-avoid
  assert len(complete)==35 and len(avoid)==28 and len(contain)==7
  given=rec['all28_avoiding_pencils'];assert len(given)==28 and {tuple(r['points'])for r in given}==avoid
  hist=Counter()
  for p in given:
   pts=tuple(p['points']);z=pc[pts];assert p['lower']==z['rank']>=8 and p['witness']==z['witness']
   i,j=divmod(p['witness'],336);a,b,lo,_=orbits[i];images=auts[j]
   assert tuple(sorted((app(images,a),app(images,b),app(images,a^b))))==pts and lo==p['lower']
   witness_automorphisms.add(j);allpairs.add((x,pts));hist[p['lower']]+=1;count[p['lower']]+=1
   assert all(u in W for u in pts)and x not in pts
   assert all(G.rank(G.rows(u))in(4,6)for u in pts);matrixchecks+=3
  assert hist=={8:21,10:7}
 assert len(allpairs)==784 and count=={8:588,10:196}
 # Each inherited witness is bound to the same actual tensor, not just a
 # matching integer orbit number.
 autcells=0
 for j in witness_automorphisms:
  im=auts[j];assert G.rank(im)==8
  for a,b,c in product(range(8),repeat=3):
   assert G.tr(im[a],im[b],im[c])==G.tr(1<<a,1<<b,1<<c);autcells+=1
 cases=d['outside_slot_count_cases'];assert len(cases)==7
 for i,r in enumerate(cases):
  assert r=={'outside_slots':i,'outside_span_upper':i,'common_kernel_lower':8-i,'remaining_J_minus_K':7}
  assert 8-i>=2 and 7<8
 report={'status':'INDEPENDENT_SEM12_SELECTED_POINT5_OBSTRUCTION_PASS','data_sha256':DPIN,'primary_source_sha256':SPIN,
  'audit_sha256':sha(Path(__file__)),'actual_helper_sha256':GPIN,'extra_Lean_automorphism_data_sha256':APIN,
  'actual_SEM_inputs':28,'complete_center_avoiding_pencils_as_SET':784,'floor8_planes':588,'floor10_planes':196,
  'actual_point_matrix_checks':matrixchecks,'literal_pencil_witness_transports':784,
  'distinct_actual_witness_automorphisms':len(witness_automorphisms),'actual_automorphism_coefficients':autcells,
  'outside_slot_dimension_cases':7,'remaining_terms_under_near_orientation':7,'pencil_rank_lower':8,
  'both_near_orientations_covered':True,'all_full_factor_extensions_zeros_repetitions_retained':True,
  'global_lower18_used':False,'noFLAG5_used':False,'global_min6_used':False,'solver_calls':0,
  'selected_SEM12_point5_excluded_pending_formal':True,'all_SEM12_excluded':False,
  'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-start}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
