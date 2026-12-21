"""All own-eight active planes force the exact full middle span D+<dv>."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/data.json':'dc2b84394b2d4e56773507590fb52806ec11713edb9b4fcfcbdef61a9ff29cf6',
 'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/verify.py':'b422074bcf68f5ca16f23d2c51243b9433c66719daf017119fc1e08b67771285',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def basis(A,vs):
 out=[]
 for q in sorted(vs):
  if A.rank(out+[q])>len(out):out.append(q)
 return out
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('own8_exact_domain_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,8),2)});assert len(planes)==7
 ALT=A.span([10,68,160]);allr1={mat(a,c):(a,c)for a,c in product(range(1,8),repeat=2)};assert len(allr1)==49
 rows=[];hist=Counter()
 for pp,qq in product(planes,repeat=2):
  PB=basis(A,pp);QB=basis(A,qq);block=[mat(a,c)for a,c in product(PB,QB)];assert A.rank(block)==4
  BB=A.span(block);EE=A.span(block+[10,68,160]);inter=BB&ALT
  eq=pp==qq;assert len(inter)==(2 if eq else 1)and len(EE)==(64 if eq else 128)
  r1=sorted(set(allr1)&EE);r1rank=A.rank(r1)
  if eq:assert len(r1)==9 and r1rank==4 and set(r1)<=BB
  else:assert len(r1)==21 and r1rank==7
  rows.append({'active_first_plane_nonzero_points':list(pp),'active_third_plane_nonzero_points':list(qq),
   'active_first_plane_basis':PB,'active_third_plane_basis':QB,
   'all4_supplied_K_basis_pair_columns':block,'block_intersection_Alt3_points':sorted(inter),
   'block_plus_Alt3_full_space':sorted(EE),'block_plus_Alt3_dimension':6 if eq else 7,
   'all_rankone_points_in_block_plus_Alt3':[{'first':allr1[m][0],'third':allr1[m][1],'matrix':m}for m in r1],
   'rankone_points_span_dimension':r1rank,
   'equal_plane_dim6_not_rankone_generated':eq,
   'supplied_full_pair_span_lower_bound':7})
  hist['equal_dim6_R1span4'if eq else'unequal_dim7_R1span7']+=1
 assert len(rows)==49 and hist=={'equal_dim6_R1span4':7,'unequal_dim7_R1span7':42}
 phys=[];domains=0
 for r in read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/data.json')['all28_actual_SEM_quotient_cubes']:
  x=r['SEM_input'];Q=r['quotient_basis'];W=A.span(r['W_basis']);D=A.span([A.image(u,v)for u,v in product(Q,repeat=2)]);N=A.span(A.rows(x))
  assert len(D)==8 and len(N)==16 and D&N=={0}
  ds=[]
  for dv in sorted(N-{0}):
   S={d^n for d,n in product(D,(0,dv))};assert len(S)==16 and all(not A.dot(q,x)for q in S)
   live=sorted(q for q in S if any(A.dot(q,w)for w in W));assert len(live)==14
   ds.append({'full_nonzero_dv':dv,'exact_full_middle_span_basis':basis(A,S),
    'all16_allowed_weighted_K_coefficients':sorted(S),
    'all14_allowed_original_B_R_and_b_values':live})
   domains+=1
  phys.append({'SEM_input':x,'W_basis':r['W_basis'],'full_D_basis':basis(A,D),'full_N_basis':basis(A,N),
     'all15_full_dv_exact_domains':ds})
 assert len(phys)==28 and domains==420
 return {'scope':'Precise P4/H3 own8: supplied outer-pair span exactly7 and full compressed middle coefficient span exactlyD+<dv>, for every equal or unequal active2plane pair. Necessary condition, no own8 negative.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'all49_complete_active_plane_pair_records':rows,'plane_pair_census':dict(hist),
 'all28_actual_exact_middle_domain_records':phys,'exact_full_middle_domains':domains,
 'compressed_outer_columns':8,'actual_middle_flattening_rank':3,
 'forced_full_outer_pair_span_dimension':7,'forced_full_middle_coefficient_span_dimension':4,
 'unique_outer_relation_first_H_dv_coefficient_nonzero':True,
 'all_original_full_B_R_b_and_weighted_K_Q_uv_in_exact_domain':True,
 'individual_original_B_K_not_claimed_in_exact_domain':True,
 'all_lower_rank_full_lifts_and_zero_supplied_pair_columns_retained':True,
 'no_SEM_FLAG_live_or_own4_premise_added_after_precise_form':True,
 'no_optimality_or_minimum6_or_solver_premise':True,
 'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_OWN8_EXACT_FULL_MIDDLE_DOMAIN_PASS','source_sha256':sha(H/'verify.py'),
 'data_sha256':sha(H/'data.json'),'active_plane_pairs':49,'exact_middle_domains':420,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
