"""Complete four-local-family/full contraction obstruction for H3 beta(x)=1.
Verification uses streamed positive3x3 minors, never a negative rank oracle.
"""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import argparse,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
CORE=P/'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18'
PINS={
 'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/data.json':'57b7611184fdda10638d594006c8c631612e94f70eb3486bb180cb91285d09bb',
 'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/verify.py':'4afcea01281e08e4144ae1e977b2eba61dc7c5b2683e6c802e26e2b5316441d7',
 'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/algebra.py':'7bf48bc56d9ae975cbe21bfb4f8ff4e89cbb9387fd1abe7ce19707c2e06439fa',
 'semisimple_near5_thirteen_ten_completion_query18/input.json':'ef6c2d36617676f915ccf8d38338cb50f5c93a6093bd8aa5c642dd9c2505816f',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':'849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':'6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
 'semisimple_avoiding_hyperplane_lower11_F2/data.json':'eb36258d0cb552511deb14c5a87e8d0e2927ff7ae9690738dd2933cde0c8d14e',
 'semisimple_avoiding_hyperplane_lower11_F2/verify.py':'99c195aee7d2abf7979a57d6acaba76f926656e6ab7342d4e4c0bd7de22f5ddb',
}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def literal_span(bs):
 ss={0}
 for b in bs:ss|={z^b for z in tuple(ss)}
 return ss
RANKS=[len(literal_span([j for j in range(1,8)if mask>>(j-1)&1])).bit_length()-1 for mask in range(128)]
SETS={m:tuple(i for i in range(7)if m>>i&1)for m in range(128)if m.bit_count()==3}
COMP={m:[sum((v>>k&1)<<j for j,k in enumerate(cs))for v in range(128)]for m,cs in SETS.items()}
DET=[]
for v in range(512):
 DET.append(xor(((v>>p[0])&1)*((v>>(3+p[1]))&1)*((v>>(6+p[2]))&1)for p in permutations(range(3))))
assert sum(DET)==168

def positive_minor(matrix):
 # Discovery only: select three independent rows, then independent columns.
 rows=[];piv={}
 for i in range(7):
  v=matrix>>(7*i)&127;r=v
  while r:
   j=r.bit_length()-1
   if j in piv:r^=piv[j]
   else:piv[j]=r;rows.append(i);break
  if len(rows)==3:break
 assert len(rows)==3,'candidate full residual rank below three'
 cols=[];piv={}
 for k in range(7):
  r=sum(((matrix>>(7*i+k))&1)<<j for j,i in enumerate(rows))
  while r:
   j=r.bit_length()-1
   if j in piv:r^=piv[j]
   else:piv[j]=r;cols.append(k);break
  if len(cols)==3:break
 assert len(cols)==3
 return sum(1<<i for i in rows),sum(1<<j for j in cols)

def check_minor(matrix,rr,cc):
 assert rr in SETS and cc in COMP
 rows=SETS[rr];compress=COMP[cc]
 v=compress[matrix>>(7*rows[0])&127]|(compress[matrix>>(7*rows[1])&127]<<3)|(compress[matrix>>(7*rows[2])&127]<<6)
 assert DET[v]==1

def families(core):
 out=[]
 for pi,pr in enumerate(core['all3003_first_count_profiles']):
  if pr['kind']!='ALL_NEAR_ORIENTATIONS':continue
  first=[q for q,n in zip(core['complete_allowed_H3_first_covectors'],pr['first_multiplicities'])for _ in range(n)]
  for ni,nr in enumerate(pr['all_near_orientation_leaves']):
   for li,leaf in enumerate(nr.get('all_ordered_line_pair_leaves',[])):
    if 'symbolic_group_certificate'in leaf:
     cert=leaf['symbolic_group_certificate'];out.append({'source_profile':pi,'near_leaf':ni,'line_pair_leaf':li,'first10':first,'entry_forms':cert['final15_parameter_slot_entry_forms']})
 assert len(out)==4
 return out

def compute(generate=False):
 for rel,h in PINS.items():assert sha(P/rel)==h,rel
 core=json.loads((CORE/'data.json').read_text());actual=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text())['actual_tau512']
 qb=[0,1,2,3,4,5,7];hb=[0,2,7]
 target147=sum(((actual>>(64*i+8*j+k))&1)<<(49*h+7*a+c)for h,j in enumerate(hb)for a,i in enumerate(qb)for c,k in enumerate(qb))
 assert target147==core['actual_target147']
 mx=sum(((actual>>(64*i+8*6+k))&1)<<(7*a+c)for a,i in enumerate(qb)for c,k in enumerate(qb))
 fs=families(core);assert core['complete224_beta_one_hyperplane_cover']is True
 certificate=HERE/'residual_minors.bin'
 if generate:assert not certificate.exists()
 stream=certificate.open('wb'if generate else'rb');counts=Counter();reports=[]
 try:
  for fi,rec in enumerate(fs):
   es=rec['entry_forms'];first=rec['first10'];assert len(es)==len(first)==10 and all(len(r)==49 for r in es)
   constants=[sum((e&1)<<j for j,e in enumerate(row))for row in es]
   changes=[[sum((e>>(f+1)&1)<<j for j,e in enumerate(row))for row in es]for f in range(15)]
   # All affine15 coordinates retain the complete exact local147 target.
   for f,mats in enumerate([constants]+changes):
    value=xor(m<<(49*j)for q,m in zip(first,mats)for j in range(3)if q>>j&1)
    assert value==(target147 if f==0 else 0)
   current=list(constants);local=Counter()
   for step in range(32768):
    if step:
     bit=(step&-step).bit_length()-1;current=[m^c for m,c in zip(current,changes[bit])]
    pairs=[];valid=True
    for m in current:
     rows=[m>>(7*i)&127 for i in range(7)];right=next((a for a in rows if a),0)
     if any(a not in(0,right)for a in rows):valid=False;break
     left=sum(int(a==right and right!=0)<<i for i,a in enumerate(rows));pairs.append((left,right))
    if not valid:local['assignments_failing_ordinary_slot_rank1']+=1;continue
    # Zero products are allowed by the test; no complete local model has one.
    assert all(a and c for a,c in pairs)
    local['complete_local_rankone_models']+=1
    av=[sum((a>>j&1)<<i for i,j in enumerate([0,2,6]))for a,c in pairs]
    cv=[sum((c>>j&1)<<i for i,j in enumerate([0,2,6]))for a,c in pairs]
    aps=[0]*1024;cps=[0]*1024;sums=[0]*1024
    for mask in range(1,1024):
     bit=mask&-mask;j=bit.bit_length()-1;prev=mask^bit
     aa=aps[mask]=aps[prev]|(1<<(av[j]-1)if av[j]else 0)
     cc=cps[mask]=cps[prev]|(1<<(cv[j]-1)if cv[j]else 0)
     sums[mask]=sums[prev]^current[j]
     # H3 adds3 active terms and an independent C radical direction atx.
     if RANKS[aa]+RANKS[cc]>mask.bit_count()-2:
      local['selected_masks_failing_necessary_radical_defect']+=1;continue
     residual=mx^sums[mask]
     if generate:
      rr,cc=positive_minor(residual);stream.write(bytes((rr,cc)))
     else:
      raw=stream.read(2);assert len(raw)==2;rr,cc=raw
     check_minor(residual,rr,cc);local['positive_full_residual_3minors']+=1
   assert local['complete_local_rankone_models']==7776 and local['assignments_failing_ordinary_slot_rank1']==24992
   assert local['positive_full_residual_3minors']==517728
   assert local['selected_masks_failing_necessary_radical_defect']+local['positive_full_residual_3minors']==7776*1023
   reports.append({'family':fi,'source_profile':rec['source_profile'],'near_leaf':rec['near_leaf'],'line_pair_leaf':rec['line_pair_leaf'],'first10':first,'counts':dict(local)})
   counts.update(local);print(json.dumps({'checked_family':fi,'positive_minor_cases':local['positive_full_residual_3minors']}),flush=True)
  if not generate:assert stream.read(1)==b''
 finally:stream.close()
 assert counts['positive_full_residual_3minors']==2070912 and certificate.stat().st_size==4141824
 deps={str((P/rel).relative_to(ROOT)):h for rel,h in PINS.items()}
 return {'scope':'Complete generic H3 beta_x1 full completion obstruction; original four local15bitfamilies remain valid localrank10 controls','source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'streamed_minor_certificate_sha256':sha(certificate),'streamed_minor_certificate_bytes':certificate.stat().st_size,'certificate_order':'family0..3,15bit reflectedGraystep0..32767,selectedGmask1..1023; consumeonlywhenallslotsrank<=1andnecessarydefectpasses','minor_record_format':'two uint8 physical7-coordinate row/column masks,eachpopcount3,positiveF2determinant','all128_projected_presence_ranks':RANKS,'all4_complete_affine_family_records':reports,'aggregate_counts':dict(counts),'all15_parameters_and_all1024_G_x_masks_retained':True,'no_projected_R_rank_restriction_used':True,'H_full_product_residual_rank_at_most2_follows_from_sum_A_H0':True,'necessary_active_C_radical_extra_direction_follows_from_C_H_x1':True,'only_local147_core_classification_used_not_its_old_completion_conclusion':True,'all168_generic_hyperplane_transports_inherited':True,'all56_special_hyperplanes_local_rank11_inherited':True,'generic_H3_leaf_uses_SEM12_or_FLAG_master':False,'precise_mu1_common_H_line_beta_x1_composition_uses_defect_rank2_and_repeat_cap':True,'all_full_original_lifts_zero_products_repeats_retained':True,'Boolean_scope_only_F2':True,'new_solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--generate',action='store_true');args=ap.parse_args();d=compute(args.generate)
 if args.generate:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'MU1_H3_BETA_ONE_FULL_CONTRACTION_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'minor_certificate_sha256':sha(HERE/'residual_minors.bin'),'positive_3minor_cases':2070912,'certificate_bytes':4141824,'all_local_models':31104,'all15_parameters_and1024selected_masks_complete':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
