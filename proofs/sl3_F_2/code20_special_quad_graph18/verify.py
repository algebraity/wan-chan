"""Complete32 quadratic refinement graphs and exact source identities."""
from pathlib import Path
import importlib.util,json,itertools
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C
SOURCE=ROOT/'proofs/sl3_F_2/code20_special_quad_sixspace18/data.json'
SHA='a52f621c8d476f1d8cedb855efb83b366a11bfbdde8ddb24676c2a2d2595460d'
def Q(v):return (v&1)*(v>>1&1)^(v>>2&1)*(v>>3&1)
def omega(v,w):return (v&1)*(w>>1&1)^(v>>1&1)*(w&1)^(v>>2&1)*(w>>3&1)^(v>>3&1)*(w>>2&1)
def h(x,y,z):
 val=0
 for a,b,c in [(0,1,2),(0,3,4)]:
  for i,j,k in itertools.permutations((a,b,c)):val^=(x>>i&1)*(y>>j&1)*(z>>k&1)
 return val

def main():
 assert V.sha(SOURCE)==SHA
 D=json.loads(SOURCE.read_text());B=D['hook_input_basis'];cols=D['code_columns'];E=set(D['exceptional_inputs']);Y={y for y in range(1,256) if sum(C.dot(q,y) for q in cols)==6}-E
 assert B==[4,2,40,30,100,254] and len(Y)==16
 canonical=[]
 for v in range(16):
  coords=1|(v<<1)|(Q(v)<<5);x=V.app(B,coords);assert x in Y and sum(C.dot(q,x^B[5]) for q in cols)==10
  canonical.append({'v':v,'quadratic_value':Q(v),'hook_coordinates':coords,'code_input':x})
 assert {r['code_input'] for r in canonical}==Y
 assert len(Y|{y^B[5] for y in Y})==32 and not(Y&{y^B[5] for y in Y})
 for v,w in itertools.product(range(16),repeat=2):assert Q(v^w)==Q(v)^Q(w)^omega(v,w)
 for x,y,z in itertools.combinations([r['hook_coordinates'] for r in canonical],3):
  xyz=x^y^z;in_graph=(xyz>>5&1)==Q(xyz>>1&15);assert in_graph==(h(x,y,z)==0)
 graphs=[]
 for ell,c in itertools.product(range(16),range(2)):
  pts=[1|(v<<1)|((Q(v)^C.dot(ell,v)^c)<<5) for v in range(16)]
  I=[1|(c<<5)]+[(1<<(i+1))|((ell>>i&1)<<5) for i in range(4)]+[32]
  assert len({V.app(I,x) for x in range(64)})==64
  assert all(h(V.app(I,1<<i),V.app(I,1<<j),V.app(I,1<<k))==h(1<<i,1<<j,1<<k) for i,j,k in itertools.combinations(range(6),3))
  assert {V.app(I,r['hook_coordinates']) for r in canonical}==set(pts)
  graphs.append({'linear_mask':ell,'constant':c,'hook_coordinate_points':pts,'canonical_code_points':[V.app(B,x) for x in pts],'explicit_hook_isomorphism_coordinate_images':I})
 assert len({tuple(sorted(g['hook_coordinate_points'])) for g in graphs})==32
 data={'scope':'Complete32hook-isomorphism images of code20 retainedY16 in distinguishedquadbranch','hook_source_sha256':SHA,'canonical_hook_basis':B,'canonical_retained_graph':canonical,'quadratic_polynomial':'v0*v1 + v2*v3','polar_polynomial':'v0*w1 + v1*w0 + v2*w3 + v3*w2','graphs':graphs,'physical_test':'all16pointsinonegraphmustactualfullrank6','formal_pending':True,'no_global_rank19_claim':True}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'ALL32_QUADRATIC_GRAPHS_AND_COMPLETE_HOOK_COVERAGE_VERIFIED','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'canonical_points':16,'graph_count':32,'polar_identities':256,'ternary_graph_identities':560,'explicit_graph_maps_triple_checks':640,'formal_pending':True,'no_solver_calls':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
