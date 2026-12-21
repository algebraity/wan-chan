"""Agent4 independent local-model/mask stream and positive-minor audit.

No subject imports. Affine values are first tabulated in ordinary binary
order, then visited in certificate Gray order. Rank-one factors are recovered
by a pivot-entry outer product, and active ranks use literal XOR-span tables.
"""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='300b6141f4b0bedb8bc1588a8b4d7e682a2c02eb031ac0ae9cf031debb1f57a3'
SOURCE='525087b0a7aac5eb281e99fcf1e69747a08eae8debef38e82b17f22e5ecba960'
CERT='e76f9f3069a663d244cd1bed1a6a102c664477026894186ea78a2fc22f32a7a5'
ACTUAL='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
CORE='57b7611184fdda10638d594006c8c631612e94f70eb3486bb180cb91285d09bb'
CORE_PEER='6ca7aacb44521ed391fda0eb81d17577185f31005cbb7623ee4cd342d0f29425'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
path=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(path)==ACTUAL
s=importlib.util.spec_from_file_location('agent4_actual_H3_stream',path)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
QB=[1,2,4,8,16,32,128];HB=[1,4,128]
def outer(a,c):return sum(c<<(7*i)for i in range(7)if a>>i&1)
def factor(m):
 if not m:return(0,0)
 low=(m&-m).bit_length()-1;i,j=divmod(low,7)
 a=sum(((m>>(7*k+j))&1)<<k for k in range(7));c=(m>>(7*i))&127
 return(a,c)if outer(a,c)==m else None
def xorspan_bits(vs):
 sp={0}
 for v in vs:sp|={u^v for u in tuple(sp)}
 return sum(1<<u for u in sp)
def main():
 st=time.monotonic()
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 assert sha(HERE/'residual_minors.bin')==CERT
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 corepath=P/'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18'
 assert sha(corepath/'data.json')==CORE and sha(corepath/'independent_audit.py')==CORE_PEER
 core=json.loads((corepath/'data.json').read_text())
 target=sum(A.tr(a,b,c)<<(49*h+7*i+j)for h,b in enumerate(HB)for i,a in enumerate(QB)for j,c in enumerate(QB))
 assert target==core['actual_target147']
 mx=sum(A.tr(a,64,c)<<(7*i+j)for i,a in enumerate(QB)for j,c in enumerate(QB))
 assert A.span(QB)|{v^64 for v in A.span(QB)}==set(range(256))
 assert len(A.span(QB))==128 and all(not A.tr(64,64,c)and not A.tr(a,64,64)for a,c in product(QB,repeat=2))
 # Independent complete rank table on all128 possible nonzero-vector
 # presence sets, and a separate span-growth operation on actual8-bit spans.
 ranks=[]
 for mask in range(128):
  bs=[u for u in range(1,8)if mask>>(u-1)&1]
  ranks.append((xorspan_bits(bs).bit_count()).bit_length()-1)
 assert ranks==d['all128_projected_presence_ranks']
 add=[[sp|sum(((sp>>u)&1)<<(u^v)for u in range(8))for sp in range(256)]for v in range(8)]
 dimensions=[sp.bit_count().bit_length()-1 for sp in range(256)]
 restrict=[sum(A.dot(A.lin(QB,a),w)<<i for i,w in enumerate(HB))for a in range(128)]
 # Recover every symbolic local family by its complete original-core index,
 # rather than accepting a new enumerator's list of four survivors.
 families=[]
 for pi,pr in enumerate(core['all3003_first_count_profiles']):
  if pr['kind']!='ALL_NEAR_ORIENTATIONS':continue
  first=[q for q,n in zip(core['complete_allowed_H3_first_covectors'],pr['first_multiplicities'])for _ in range(n)]
  for ni,nr in enumerate(pr['all_near_orientation_leaves']):
   for li,leaf in enumerate(nr.get('all_ordered_line_pair_leaves',[])):
    if 'symbolic_group_certificate'in leaf:
     families.append((pi,ni,li,first,leaf['symbolic_group_certificate']['final15_parameter_slot_entry_forms']))
 assert len(families)==len(d['all4_complete_affine_family_records'])==4
 rowsets={sum(1<<i for i in ids):ids for ids in combinations(range(7),3)}
 compress={mask:[sum(((v>>j)&1)<<i for i,j in enumerate(ids))for v in range(128)]for mask,ids in rowsets.items()}
 # det(r0,r1,r2)=r0 dot cross(r1,r2), independent of the primary
 # six-permutation representation. All512 literal3x3 matrices are covered.
 det=[]
 for m in range(512):
  r0,r1,r2=m&7,(m>>3)&7,(m>>6)&7
  cross=(((r1>>1)&1)*((r2>>2)&1)^((r1>>2)&1)*((r2>>1)&1))
  cross|=((((r1>>2)&1)*(r2&1)^(r1&1)*((r2>>2)&1))<<1)
  cross|=(((r1&1)*((r2>>1)&1)^((r1>>1)&1)*(r2&1))<<2)
  det.append(A.dot(r0,cross))
 assert sum(det)==168
 stream=(HERE/'residual_minors.bin').read_bytes();assert len(stream)==4141824
 position=0;counts=Counter();reports=[]
 for fi,(pi,ni,li,first,es)in enumerate(families):
  rec=d['all4_complete_affine_family_records'][fi]
  assert [pi,ni,li]==[rec['source_profile'],rec['near_leaf'],rec['line_pair_leaf']]and first==rec['first10']
  assert len(es)==10 and all(len(e)==49 and all(0<=v<65536 for v in e)for e in es)
  coeff=[[sum(((v>>j)&1)<<i for i,v in enumerate(e))for j in range(16)]for e in es]
  for j in range(16):
   local=0
   for q,cs in zip(first,coeff):
    for h in range(3):
     if q>>h&1:local^=cs[j]<<(49*h)
   assert local==(target if j==0 else 0)
   counts['exact_full147_affine_coefficient_vectors']+=1
  # Exhaust all2^15 assignments lexicographically; the later Gray index is
  # only for locating the corresponding streamed positive witness.
  tables=[]
  for cs in coeff:
   table=[0]*32768;table[0]=cs[0]
   for mask in range(1,32768):
    low=mask&-mask;table[mask]=table[mask^low]^cs[low.bit_length()]
   tables.append(table)
  fc=Counter()
  for step in range(32768):
   mask15=step^(step>>1);mats=[tab[mask15]for tab in tables]
   pairs=[factor(m)for m in mats]
   if any(p is None for p in pairs):fc['assignments_failing_ordinary_slot_rank1']+=1;continue
   # The rank-one test admits zero products. The actual rank-ten local
   # pencil forces every slot of every complete local model to be nonzero.
   assert all(a and c for a,c in pairs)
   fc['complete_local_rankone_models']+=1
   av=[restrict[a]for a,c in pairs];cv=[restrict[c]for a,c in pairs]
   sa=[1]*1024;sc=[1]*1024;ms=[0]*1024
   fc['zero_g_masks_rejected_by_rank4_point_floor']+=1
   for g in range(1,1024):
    low=g&-g;j=low.bit_length()-1;prev=g^low
    sa[g]=add[av[j]][sa[prev]];sc[g]=add[cv[j]][sc[prev]]
    ms[g]=ms[prev]^mats[j]
    if dimensions[sa[g]]+dimensions[sc[g]]>g.bit_count()-2:
     fc['selected_masks_failing_necessary_radical_defect']+=1;continue
    assert position+2<=len(stream)
    rr,cc=stream[position],stream[position+1];position+=2
    assert rr in rowsets and cc in compress
    residual=mx^ms[g];r0,r1,r2=rowsets[rr];C=compress[cc]
    minor=C[(residual>>(7*r0))&127]|(C[(residual>>(7*r1))&127]<<3)|(C[(residual>>(7*r2))&127]<<6)
    assert det[minor]==1
    fc['positive_full_residual_3minors']+=1
  assert fc['complete_local_rankone_models']==7776
  assert fc['assignments_failing_ordinary_slot_rank1']==24992
  assert fc['positive_full_residual_3minors']==517728
  assert fc['selected_masks_failing_necessary_radical_defect']+fc['positive_full_residual_3minors']==7776*1023
  expected={k:v for k,v in fc.items()if k!='zero_g_masks_rejected_by_rank4_point_floor'}
  assert expected==rec['counts'];counts.update(fc)
  reports.append({'family':fi,'core_indices':[pi,ni,li],'first10':first,'counts':dict(fc)})
  print(json.dumps({'independently_checked_family':fi,'stream_bytes':position,'seconds':time.monotonic()-st}),flush=True)
 assert position==len(stream)and counts['positive_full_residual_3minors']==2070912
 assert counts['complete_local_rankone_models']==31104
 assert counts['zero_g_masks_rejected_by_rank4_point_floor']==31104
 assert {k:counts[k]for k in d['aggregate_counts']}==d['aggregate_counts']
 assert d['only_local147_core_classification_used_not_its_old_completion_conclusion'] is True
 assert d['generic_H3_leaf_uses_SEM12_or_FLAG_master'] is False
 assert d['precise_mu1_common_H_line_beta_x1_composition_uses_defect_rank2_and_repeat_cap'] is True
 assert d['all_full_original_lifts_zero_products_repeats_retained'] is True
 assert d['global_rank_claim'] is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'residual_minors.bin')==CERT
 assert sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_MU1_H3_BETA_ONE_OBSTRUCTION_PASS','data_sha256':DATA,
      'primary_source_sha256':SOURCE,'certificate_sha256':CERT,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':ACTUAL,'previous_local_classification_peer_source_sha256':CORE_PEER,
      'all4_complete_families':reports,'counts':dict(counts),
      'all_four_times32768_parameter_assignments':True,'all31104_times1024_G_masks':True,
      'stream_bytes_consumed_exactly':position,'rank_one_factors_checked_by_literal_outer_product':True,
      'all128_projected_presence_rank_sets_checked':True,'all512_determinants_checked_by_cross_product':True,
      'every_defect_passing_case_has_explicit_positive_full3minor':True,
      'no_negative_Gaussian_rank_oracle':True,'no_subject_verifier_import':True,
      'no_P_size_or_AH_radical_rank_premise':True,'generic_core_no_SEM12_FLAG_optimality_premise':True,
      'full_composition_SEM12_and_repetition_ancestors_explicit':True,
      'all_full_lifts_zeros_repeats_retained':True,'primary_files_and_receipt_unchanged':True,
      'formal_pending':True,'global_certified_interval':[18,19],
      'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
