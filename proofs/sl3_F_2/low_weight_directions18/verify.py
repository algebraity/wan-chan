"""Exact finite verification of the short-word polynomial certificates."""
import hashlib, json, math
from fractions import Fraction as F
from pathlib import Path
HERE=Path(__file__).resolve().parent
def k(j,i,n=18):
 return sum((-1)**s*math.comb(i,s)*math.comb(n-i,j-s)
            for s in range(max(0,j-(n-i)),min(j,i)+1))
def main():
 p=HERE/'certificates.json';J=json.loads(p.read_text());result=[]
 for row in J['certificates']:
  d=row['minimum_distance'];assert row['length']==18 and row['dimension']==8
  u=F(row['mu_total']);v=F(row['mu_first_moment'])
  lam={int(j):F(q) for j,q in row['nonnegative_moment_coefficients'].items()}
  assert all(2<=j<=18 and q>=0 for j,q in lam.items())
  P=[u+v*k(1,i)+sum(q*k(j,i) for j,q in lam.items()) for i in range(19)]
  assert P==[F(q) for q in row['polynomial_values']]
  assert all(P[i]<=int(i<=6) for i in range(d,19))
  lower=256*u-P[0]
  assert lower==F(row['low_weight_rational_bound'])
  assert math.ceil(lower)==row['low_weight_integer_bound']
  assert row['counted_weights']==list(range(d,7))
  if d==6:
   assert lam[2]*256==F(34,3)
   assert math.ceil(lower+lam[2]*256)==27
  result.append({'minimum_distance':d,'exact_lower':str(lower),
                 'integer_lower':math.ceil(lower),'finite_inequalities_checked':19-d})
 assert [r['minimum_distance'] for r in result]==[4,5,6]
 report={'status':'EXACT_RATIONAL_CERTIFICATES_VERIFIED',
         'certificate_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),
         'results':result,'minimum_six_repeat_refinement':{'rational_lower':'(46+34p)/3','p_zero_integer_lower':16,'p_one_integer_lower':27},'scope':'Generic character-moment and actual-decomposition premises pending Lean; no new rank bound'}
 print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
