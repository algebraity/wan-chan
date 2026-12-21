"""Rebuild frozen necessary queries and verify explicit finite coverage data.

No solver is invoked. This is an exact finite-input audit, not a formal
proof of common-kernel dimension or the pending universal floor premises.
"""
import ast, hashlib, importlib.util, itertools, json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def apply(img,x):
 y=0
 for i in range(8):
  if x>>i&1:y^=img[i]
 return y
def image(img,U):return tuple(sorted(apply(img,x) for x in U))
def cnf_hash(e):
 h=hashlib.sha256();h.update(f'p cnf {e.n} {len(e.clauses)}\n'.encode())
 for c in e.clauses:h.update((' '.join(map(str,c))+' 0\n').encode())
 return h.hexdigest()

def main():
 J=json.loads((HERE/'input.json').read_text())
 p=ROOT/J['intended_canonical_encoder_path']
 if not p.exists():p=ROOT/J['encoder_path']
 assert sha(p)==J['encoder_sha256']
 for q,h in J['dependencies_sha256'].items():assert sha(ROOT/q)==h,(q,h)
 s=importlib.util.spec_from_file_location('E',p);E=importlib.util.module_from_spec(s);s.loader.exec_module(E)
 line=next(x for x in (ROOT/'lean/Sl3RankComp/AutData.lean').read_text().splitlines() if x.startswith('def autImgs '))
 auts=ast.literal_eval(line.split(':=',1)[1].strip());assert len(auts)==336
 R=tuple(J['canonical_plane']);assert list(R)==E.Q.PLANES[0]
 stab=[i for i,a in enumerate(auts) if image(a,R)==R]
 assert stab==J['stabilizer_aut_indices'] and len(stab)==42
 extensions={tuple(sorted(E.Q.span(list(R[:2])+[v])-{0})) for v in range(1,256) if v not in E.Q.span(R[:2])}
 reps=[tuple(sorted(E.Q.span(list(R[:2])+[v])-{0})) for v in J['representative_extra_vectors']]
 orbits=[{image(auts[i],U) for i in stab} for U in reps]
 assert list(map(len,orbits))==J['extension_orbit_sizes']==[21,14,21,7]
 assert set.union(*orbits)==extensions and sum(map(len,orbits))==63
 assert {tuple(r['extension']) for r in J['extension_table']}==extensions
 assert len(J['extension_table'])==63
 used=set()
 for row in J['extension_table']:
  i=row['aut_index'];j=row['inverse_aut_index'];used|={i,j}
  assert i in stab and row['images']==auts[i]
  assert image(auts[i],reps[row['representative_index']])==tuple(row['extension'])
  assert image(auts[i],R)==R
  assert all(apply(auts[j],apply(auts[i],1<<k))==1<<k for k in range(8))
  assert row['R_color_permutation']==[R.index(apply(auts[i],x)) for x in R]
  assert row['representative_v_image']==apply(auts[i],row['representative_v'])
 assert [r['plane'] for r in J['plane_transports']]==E.Q.PLANES
 for row in J['plane_transports']:
  i=row['aut_index'];j=row['inverse_aut_index'];used|={i,j}
  assert row['images']==auts[i] and image(auts[i],R)==tuple(row['plane'])
  assert all(apply(auts[j],apply(auts[i],1<<k))==1<<k for k in range(8))
 # Check actual trace-tensor invariance for every supplied map and inverse.
 matrices={x:[E.Q.pack(r) for r in E.Q.contraction(E.Q.TAU,0,x)] for x in range(256)}
 def tau(x,y,z):return E.Q.dot(z,sum(E.Q.dot(r,y)<<k for k,r in enumerate(matrices[x])))
 for i in used:
  a=auts[i];assert len(E.Q.span(a))==256
  assert all(tau(a[j],a[k],a[l])==E.Q.TAU[j][k][l] for j,k,l in itertools.product(range(8),repeat=3)),i
 profiles=sorted((a,b,c) for a in range(14) for b in range(14-a) for c in [13-a-b] if min(a+b,a+c,b+c)>=8)
 assert profiles==[tuple(c) for c in J['profile_cases']]==E.CASES
 assert len(J['cases'])==24
 for row in J['cases']:
  e,f,c,T,a,m=E.build(row['extension_index'],row['counts'])
  assert cnf_hash(e)==row['cnf_sha256']
  assert all(row[k]==v or (isinstance(v,tuple) and row[k]==list(v)) for k,v in m.items())
  assert T==row['adapted_targets']
 e,f,c,T,a,m,raw=E.positive_control();row=J['actual19_positive_control']
 terms,bits=E.decode(raw,f,a);assert E.verify(terms,c,bits,T)
 assert cnf_hash(e)==row['cnf_sha256'] and e.n==row['variables'] and len(e.clauses)==row['clauses']
 assert terms==row['adapted_terms'] and bits==row['first_extension_bits'] and T==row['adapted_targets']
 assert {str(k):int(v) for k,v in raw.items()}==row['raw_bit_assignments']
 report={'status':'EXACT_FINITE_INPUT_AUDIT_PASSED','input_sha256':sha(HERE/'input.json'),
         'encoder_sha256':J['encoder_sha256'],'actual_automorphism_maps_checked':len(used),
         'actual_automorphism_tensor_coefficients_checked':len(used)*512,
         'extension_witnesses':63,'physical_plane_transports':8,'profile_cases':6,
         'rebuilt_cnf_cases':24,'actual_control_coefficients':192,
         'scope':'No UNSAT result; common-kernel and universal-floor semantic Lean coverage remain pending'}
 print(json.dumps(report,indent=2));return report

if __name__=='__main__':main()
