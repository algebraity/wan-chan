"""Exact finite coverage and generator audit, without a SAT solver."""
import hashlib,importlib.util,itertools,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def digest(e):
 h=hashlib.sha256();h.update(f'p cnf {e.n} {len(e.clauses)}\n'.encode())
 for c in e.clauses:h.update((' '.join(map(str,c))+' 0\n').encode())
 return h.hexdigest()
def main():
 J=json.loads((HERE/'input.json').read_text())
 p=ROOT/J['intended_canonical_encoder_path']
 if not p.exists():p=ROOT/J['encoder_path']
 assert sha(p)==J['encoder_sha256']
 for q,h in J['dependencies_sha256'].items():assert sha(ROOT/q)==h,q
 assert sha(ROOT/'proofs/sl3_F_2/regular_plane_extension13_query/input.json')==J['parent_coverage_input_sha256']
 s=importlib.util.spec_from_file_location('H',p)
 H=importlib.util.module_from_spec(s);s.loader.exec_module(H)
 assert J['outside_directions']==[5,30,227,248]==H.OUTSIDE
 assert J['outside_radicals']==H.RADICALS
 assert J['actual_three_slice_targets']==H.TARGET
 for x,K in zip(H.OUTSIDE,H.RADICALS):
  M=H.contraction(x);assert H.Q.rank2(M)==6 and len(K)==2
  assert H.Q.span(K)=={z for z in range(256) if all(not H.Q.dot(z,r) for r in M)}
 assert J['first_family_patterns']==H.PATTERNS and len(H.PATTERNS)==18
 profiles={tuple(c):0 for c in H.Q.CASES}
 for pat in H.PATTERNS:
  c=pat['counts'];k=pat['alpha_ones_by_color']
  w=[sum(k[i] if not H.Q.dot(i+1,r) else c[i]-k[i] for i in range(3)) for r in range(4)]
  assert w==pat['outside_weights'] and sum(w)==26 and min(w)==6
  assert sorted(w)==([6,6,6,8] if sorted(c)==[3,5,5] else [6,6,7,7])
  profiles[tuple(c)]+=1
 assert all(n==(4 if sorted(c)==[3,5,5] else 2) for c,n in profiles.items())
 domain_checks=0
 for row in J['cases']:
  e,f,c,T,params,m=H.build(row['case_index'])
  assert all(row[k]==v for k,v in m.items()) and digest(e)==row['cnf_sha256']
  assert T==J['actual_three_slice_targets']
  for t,D in enumerate(m['adapted_factor_domain_bases']):
   constraints=[z for i,w in enumerate(m['outside_weights']) if w==6 and (m['fixed_extension_bits'][t]^H.Q.dot(c[t],i)) for z in H.RADICALS[i]]
   expected={H.adapted(p) for p in range(256) if all(not H.Q.dot(p,z) for z in constraints)}
   assert H.Q.span(D)==expected and len(expected)==1<<len(D)
   domain_checks+=1
 e,f,c,T,params,m,raw=H.positive_control();row=J['actual19_positive_control']
 assert all(row[k]==v for k,v in m.items()) and digest(e)==row['cnf_sha256']
 terms=[]
 for t,D in enumerate(m['adapted_factor_domain_bases']):
  terms.append([H._apply(D,sum(int(raw[v])<<j for j,v in enumerate(vs))) for vs in params[t]])
 assert terms==m['control_terms']
 assert H.verify(terms,c,m['fixed_extension_bits'],T)
 report={'status':'EXACT_FINITE_INPUT_AUDIT_PASSED','input_sha256':sha(HERE/'input.json'),
 'encoder_sha256':J['encoder_sha256'],'first_U_histograms':18,
 'three_tight_cases':12,'two_tight_two_near_cases':6,
 'domain_spans_verified':domain_checks,'rebuilt_CNF_cases':18,
 'actual_control_coefficients':192,'scope':'No UNSAT or rank claim; semantic Lean coverage pending'}
 print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
