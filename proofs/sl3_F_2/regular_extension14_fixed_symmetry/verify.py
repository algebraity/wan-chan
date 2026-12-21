"""Exact finite simultaneous-automorphism histogram cover audit."""
import ast,hashlib,importlib.util,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 J=json.loads((HERE/'data.json').read_text());P=ROOT/'proofs/sl3_F_2/regular_extension14_fixed_query/input.json'
 assert sha(P)==J['parent_input_sha256'];K=json.loads(P.read_text())
 p=ROOT/K['intended_canonical_encoder_path']
 if not p.exists():p=ROOT/K['encoder_path']
 assert sha(p)==J['parent_encoder_sha256']==K['encoder_sha256']
 s=importlib.util.spec_from_file_location('H',p);H=importlib.util.module_from_spec(s);s.loader.exec_module(H)
 autp=ROOT/'lean/Sl3RankComp/AutData.lean';assert sha(autp)==J['aut_data_sha256']
 auts=ast.literal_eval(next(l for l in autp.read_text().splitlines() if l.startswith('def autImgs ')).split(':=',1)[1])
 R=set(H.Q.PLANES[0]);U=H.Q.span(H.BASIS[:2]+[5])-{0};UB=[*H.BASIS[:2],5]
 ids=[i for i,g in enumerate(auts) if {H._apply(g,x) for x in R}==R and {H._apply(g,x) for x in U}==U]
 assert ids==[0,92,322]==[r['index'] for r in J['group']]
 index={(tuple(p['counts']),tuple(p['alpha_ones_by_color'])):i for i,p in enumerate(H.PATTERNS)}
 actions={}
 for row in J['group']:
  g=auts[row['index']];assert g==row['images']
  cs=[next(c for c in range(8) if H._apply(UB,c)==H._apply(g,x)) for x in UB]
  assert cs==row['U_coordinate_images']
  M=[H.contraction(x) for x in g]
  assert all(H.Q.dot(g[l],sum(H.Q.dot(r,g[k])<<t for t,r in enumerate(M[j])))==H.Q.TAU[j][k][l] for j in range(8) for k in range(8) for l in range(8))
  action=[]
  for p in H.PATTERNS:
   cols=[c+4*a for c,(n,k) in enumerate(zip(p['counts'],p['alpha_ones_by_color']),1) for a in [0]*(n-k)+[1]*k]
   new=[sum(H.Q.dot(a,c)<<j for j,c in enumerate(cs)) for a in cols]
   n=[sum(v&3==c for v in new) for c in range(1,4)]
   k=[sum(v>>2&1 for v in new if v&3==c) for c in range(1,4)]
   action.append(index[tuple(n),tuple(k)])
  assert action==row['histogram_action'] and sorted(action)==list(range(18))
  actions[row['index']]=action
 orbits=sorted({tuple(sorted({actions[g][i] for g in ids})) for i in range(18)})
 assert [list(o) for o in orbits]==J['histogram_orbits']
 assert J['representative_cases']==list(range(6))
 assert len(J['case_cover'])==18 and {r['source_case'] for r in J['case_cover']}==set(range(18))
 for row in J['case_cover']:
  assert actions[row['pullback_aut_index']][row['source_case']]==row['representative_case']
  assert row['representative_case'] in J['representative_cases']
 report={'status':'EXACT_ACTUAL_AUTOMORPHISM_COVER_VERIFIED','data_sha256':sha(HERE/'data.json'),
 'group_order':3,'basis_tensor_invariance_coefficients':1536,'covered_histograms':18,
 'representative_histograms':6,'scope':'No negative result; semantic Lean coverage pending'}
 print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
