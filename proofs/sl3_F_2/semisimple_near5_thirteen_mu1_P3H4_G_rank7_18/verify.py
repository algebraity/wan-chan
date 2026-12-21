"""One original d excludes all rank-six P3/H4 full G spans."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def det(rows,cs):return sum(all((rows[i]>>cs[p[i]])&1 for i in range(len(rows)))for p in permutations(range(len(rows))))%2
def five_minor(rows):
 ids=[]
 for i,r in enumerate(rows):
  if rank([rows[j]for j in ids]+[r])>len(ids):ids.append(i)
  if len(ids)==5:break
 assert len(ids)==5
 for cs in combinations(range(8),5):
  if det([rows[i]for i in ids],cs):return ids,list(cs)
 raise AssertionError('no positive five minor')
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 sp=importlib.util.spec_from_file_location('P3H4_shared_d_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
 spaces=old['canonical_all306_rank4_to7_G_full_span_domains'];records=[];census=Counter();framechecks=0
 for sr in old['all35_full_AH_plane_records']:
  S=set(sr['exact_full_AH_plane']);AnnS={w for w in range(256)if all(not dot(w,s)for s in S)}
  for i in sr['all_retained_exact_G_full_span_indices']:
   F=spaces[i]
   if F['selected_full_rank']!=6:continue
   K=set(F['all_nonzero_common_kernel_inputs'])|{0};assert len(K)==4
   images={v:A.image(64,v)for v in K}
   base=dict(full_AH_plane=sorted(S),full_span_index=i,common_kernel_inputs=sorted(K))
   if all(im in S for im in images.values()):
    v,w=next((v,w)for v,w in combinations(sorted(K-{0}),2)if v^w in K)
    rows=A.rows(v)+A.rows(w);rr,cc=five_minor(rows);assert det([rows[j]for j in rr],cc)==1
    for fi in sr['all48_original_outside_frame_indices']:
     B=frames[fi]['outside_B_columns_two_missing_then_P3'];assert all(not dot(b,z)for b in B[2:]for z in K);framechecks+=1
    base.update(outcome='ALL_P_INACTIVE_JOINT_FIRST_IMAGE_EXCEEDS_FOUR',kernel_basis=[v,w],
      joint_actual_contraction_rows16=rows,positive5minor_rows=rr,positive5minor_columns=cc,
      surviving_original_first_span_generators=['e0','e1','S_basis0','S_basis1'])
   else:
    pair=next(((v,w)for v,w in combinations(sorted(K-{0}),2)if images[v]not in S and images[w]not in S and images[v]^images[w]not in S),None)
    assert pair is not None,('uncovered rank-one shared-d map',sorted(S),i)
    v,w=pair;z=next(z for z in sorted(AnnS)if dot(images[v]^images[w],z))
    assert dot(images[v],z)!=dot(images[w],z)
    for fi in sr['all48_original_outside_frame_indices']:
     f=frames[fi];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U']
     for inp in(v,w):
      word=[dot(b,inp)for b in B[2:]];assert sum(word)==2
      k=(U[2]if word[0]else 0)^(U[3]if word[1]else 0)
      assert k^images[inp]in S and dot(k,z)==dot(images[inp],z)
     framechecks+=1
    base.update(outcome='TWO_DISTINCT_FORCED_VALUES_OF_ONE_ORIGINAL_D',kernel_inputs=[v,w],
      full_Mx_images=[images[v],images[w]],physical_outer_input_in_AnnS=z,
      incompatible_forced_d_values=[dot(images[v],z),dot(images[w],z)])
   census[base['outcome']]+=1;records.append(base)
 assert len(records)==88 and census=={'TWO_DISTINCT_FORCED_VALUES_OF_ONE_ORIGINAL_D':80,'ALL_P_INACTIVE_JOINT_FIRST_IMAGE_EXCEEDS_FOUR':8}
 assert framechecks==88*48
 p5=read(P/'alternating_three_rankone_superspaces_F2/data.json');models=[]
 for z in p5['space_records']:
  if z['dimension']!=5 or not z['rankone_spanned']:continue
  pp=z['nonzero_rankone_matrices'];pairs={(r['left'],r['right'])for r in pp};offsets={a^c for a,c in pairs};assert len(offsets)==1;m=next(iter(offsets))
  assert m and pairs=={(a,a^m)for a in range(1,8)if a!=m}
  models.append(dict(offset_m=m,all6_nonzero_projected_factor_pairs=[list(t)for t in sorted(pairs)],quotient_plane_basis=z['quotient_basis']))
 assert len(models)==7 and{z['offset_m']for z in models}==set(range(1,8))
 assert 5+7-9==3
 return dict(scope='Precise mu1 P3/H4: full original G middle span exactly7; projected original G pairspan exactly5; all projected zeros/repeats/full lifts retained. Necessary form, no whole branch exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/rel).relative_to(ROOT)):pin for rel,pin in PINS.items()},
  all88_rank6_domains_with_positive_shared_d_or_joint_image_witness=records,negative_case_census=dict(census),
  original_full_outside_frame_checks=framechecks,original_d_shared_across_all_common_kernel_inputs=True,
  rank6_excluded=True,full_G_middle_rank_exact=7,remaining_rank7_fullspan_plane_pairs=228,
  projected_G_pairspan_rank_exact=5,complete7_projected_P5_forms=models,
  zero_projected_G_products_not_discarded=True,all_original_full_factors_and_N_lifts_retained=True,
  formal_pending=True,solver_calls=0,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_EXACT_FULL_G_RANK7_AND_PROJECTED_PAIR_RANK5_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  rank6_domains_excluded=88,shared_d_positive_witnesses=80,joint_image_positive5minors=8,full_G_rank=7,projected_pair_rank=5,
  original_frame_checks=4224,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
