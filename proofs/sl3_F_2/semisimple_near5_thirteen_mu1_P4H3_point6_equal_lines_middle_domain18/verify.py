"""Equal own-six active lines force the exact full compressed middle domain."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/data.json':'64ff9d79a045694aad889e9066aa6391678a3b74d2a84a4d37ba5c56c019d748',
 'semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/verify.py':'ccc65c34e789f94d55ad4e71267ed3e3a13df85dc7c86d2ea494634f48ae8fc5',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json':'f0e33c69b13c50f694b6a49861f3358b8cb5e37d93b7b64046677ced8094ce98',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 old=read(P/'alternating_three_rankone_superspaces_F2/data.json');five=[z for z in old['space_records']if z['dimension']==5 and z['rankone_spanned']];assert len(five)==7
 no_squares=[]
 for r in five:
  # The symmetric quotient map has kernel Alt3, so a source quotient
  # plane describes exactly this full five-space.
  qspace=span(r['quotient_basis'])
  def sigma(v):return sum(((v>>(3*i+i))&1)<<i for i in range(3))|sum((((v>>(3*i+j))^(v>>(3*j+i)))&1)<<(3+k)for k,(i,j)in enumerate(((0,1),(0,2),(1,2))))
  full={v for v in range(512)if sigma(v)in qspace};assert len(full)==32
  assert all(mat(a,a)not in full for a in range(1,8))
  no_squares.append({'quotient_plane_basis':r['quotient_basis'],'all7_supplied_nonzero_square_columns':[mat(a,a)for a in range(1,8)],'all7_squares_absent':True})
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('own6_equal_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 actual=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json')['all28_actual_exact_middle_domain_records'];records=[]
 for r in actual:
  x=r['SEM_input'];W=span(r['W_basis']);D=span(r['full_D_basis']);N=span(r['full_N_basis']);assert len(D)==8 and len(N)==16 and D&N=={0}
  assert W=={v for v in range(256)if not A.image(x,v)}and all(not A.dot(d,x)for d in D)
  ds=[]
  for z in r['all15_full_dv_exact_domains']:
   dv=z['full_nonzero_dv'];S=D|{d^dv for d in D};assert dv in N-{0}and len(S)==16
   assert S==span(z['exact_full_middle_span_basis'])
   allowed=[v for v in sorted(S)if any(A.dot(v,w)for w in W)]
   assert len(allowed)==14 and allowed==z['all14_allowed_original_B_R_and_b_values']
   ds.append({'full_nonzero_dv':dv,'exact_full_middle_span_basis':z['exact_full_middle_span_basis'],
    'all14_allowed_full_original_B_R_and_b':allowed,'all16_allowed_weighted_K_Q':sorted(S)})
  assert len(ds)==15
  records.append({'SEM_input':x,'W_basis':r['W_basis'],'full_D_basis':r['full_D_basis'],'full_N_basis':r['full_N_basis'],
   'all7_possible_common_active_line_D_representatives':sorted(D-{0}),'all15_exact_full_middle_domains':ds})
 assert len(records)==28
 return{'scope':'Precise P4/H3 own6 with equal active opposite W lines: supplied pair rank6 and full compressed middle span exactlyD+dv. Necessary form only, no own6 negative.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  'all7_complete_P5_square_exclusions':no_squares,'all28_actual_domain_records':records,
  'supplied_outer_columns_H2_K1_R4':7,'supplied_K_square_column_is_retained_even_if_its_full_Q_vanishes':True,
  'pair_span_contains_Alt3_and_nonzero_square':True,'supplied_pair_span_rank':6,'full_middle_coefficient_span_rank':4,
  'exact_full_compressed_middle_span':'D+span(dv)','all_original_full_B_R_and_b_and_weighted_K_Q_in_exact_domain':True,
  'only_Q_x_zero_initially_Q_W_not_assumed_zero':True,'individual_original_B_K_not_claimed_in_domain':True,
  'all_full_factor_lifts_zeros_and_repeats_retained':True,'new_own8_negative_not_a_dependency':True,
  'solver_calls':0,'formal_pending':True,'global_rank_claim':None}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_OWN6_EQUAL_ACTIVE_LINES_EXACT_MIDDLE_DOMAIN_PASS','source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),
  'actual_centers':28,'complete_exact_domains':420,'P5_square_exclusions':49,'own6_negative_claim':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
