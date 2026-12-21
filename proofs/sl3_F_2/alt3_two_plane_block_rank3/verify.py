"""Alt3 modulo P2 tensor V tensor Q2 needs at least3 ordinary products."""
from pathlib import Path
from itertools import product,combinations
import hashlib,json,argparse,time
HERE=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 ss={0}
 for b in bs:ss|={v^b for v in tuple(ss)}
 return ss
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={w^v for w in tuple(ss)}
 return bs
def product27(a,b,c):return sum(((a>>i&1)&(b>>j&1)&(c>>k&1))<<(9*i+3*j+k)for i,j,k in product(range(3),repeat=3))
def pivots(gs):
 ps={}
 for g in gs:
  while g:
   k=g.bit_length()-1
   if k in ps:g^=ps[k]
   else:ps[k]=g;break
 return ps
def reduced(ps,v):
 for k in sorted(ps,reverse=True):
  if v>>k&1:v^=ps[k]
 return v
def compute():
 planes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(range(1,8),2)});assert len(planes)==7
 volume=sum(1<<(9*i+3*j+k)for i,j,k in product(range(3),repeat=3)if len({i,j,k})==3)
 ordinary=[product27(a,b,c)for a,b,c in product(range(1,8),repeat=3)];assert len(ordinary)==343
 records=[];memberships=0
 for ps,qs in product(planes,repeat=2):
  P=basis(ps);Q=basis(qs);gs=[product27(a,b,c)for a,b,c in product(P,[1,2,4],Q)]
  piv=pivots(gs);assert len(piv)==12
  target=reduced(piv,volume);products={0}|{reduced(piv,r)for r in ordinary}
  assert target not in products
  for r in products:assert target^r not in products;memberships+=1
  # Complete generic middle-span argument: dimensions0/1 cannot host
  # all contraction images; dimension2 forces P=Q=middle plane.
  possible=[]
  allH=[[]]+[[a]for a in range(1,8)]+[basis(vs)for vs in planes]
  for H in allH:
   kernel=[v for v in range(1,8)if all(not dot(c,v)for c in H)]
   ok=all({c for c in range(8)if not dot(c,v)}<=set(ps)and{c for c in range(8)if not dot(c,v)}<=set(qs)for v in kernel)
   if ok:possible.append(H)
  assert possible==([P]if ps==qs else[])
  records.append({'first_plane_basis':P,'third_plane_basis':Q,'block_matrix_pivot_rows':[piv[k]for k in sorted(piv,reverse=True)],'quotient_volume_target':target,'complete_rank_one_quotient_images_including_zero':sorted(products),'all_possible_middle_spans_for_two_outside_terms':possible})
 # Three outside terms plus a P=Q plane block give the volume. This is
 # a calibration of sharpness only for that literal equal-plane pair.
 P=[1,2];Q=[1,2]
 terms=[(1^4,2,1^4),(2^4,1,2^4),(4,1^2,4)]
 residual=volume
 for a,b,c in terms:residual^=product27(a,b,c)
 expected=product27(1,2,1)^product27(2,1,2)^product27(1,4,2)^product27(2,4,1)
 assert residual==expected
 return {'scope':'Nonzero3D alternating volume cannot be a tensor in P2 tensor Vdual tensor Q2 plus at mosttwo ordinary products; generic hand lower3, binary full49-pair calibration.','source_sha256':sha(Path(__file__)),'field_of_finite_calibration':'F2','generic_hand_lower_valid_over_any_field':True,'volume27':volume,'all49_binary_plane_pairs':records,'ordinary_products_per_pair':343,'quotient_pair_membership_checks':memberships,'equal_plane_three_outside_positive_control':{'first_plane_basis':P,'third_plane_basis':Q,'three_outside_rank_one_factors':[list(r)for r in terms],'remaining_block_tensor27':expected},'all_zero_and_repeated_outside_factors_retained':True,'no_actual_tensor_automorphism_assumed':True,'no_decomposition_minimality_assumed':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None}
def main():
 t=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ALT3_TWO_PLANE_BLOCK_REQUIRES3_OUTSIDE_ORDINARY_TERMS_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'complete_binary_plane_pairs':49,'rank_one_products_per_pair':343,'quotient_pair_membership_checks':d['quotient_pair_membership_checks'],'three_outside_equal_plane_positive_control':True,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-t};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
