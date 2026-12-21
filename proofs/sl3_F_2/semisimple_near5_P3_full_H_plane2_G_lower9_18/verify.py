"""Count-independent original P3/shared-d core: full B_G rank>=7, |G|>=9."""
from pathlib import Path
from itertools import combinations,product,permutations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json':'beeebe201e837a0bdd0ca8d8832888926d62d0991e77826b751aed85a242793f',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/verify.py':'fe897e8137894bc96833c7ca01bec497e900959ff54eaffec73c73e422fbe10c',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 piv={};out=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;out.append(v);break
 return out
def det(rows,cs):return sum(all((rows[i]>>cs[p[i]])&1 for i in range(len(rows)))for p in permutations(range(len(rows))))&1
def image(A,a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('generic_P3_S2_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 base=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json')
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json')
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
 W=span([1,4,64,128]);D=span([1,4,128]);AnnD={v for v in range(256)if all(not dot(v,d)for d in D)}
 assert AnnD&W=={0,64}
 # All possible rank<=6 spans arise as annihilators of graphs over subspaces
 # of Ann(D)/<x>; this does not use the number of H or G slots.
 qb=[]
 for v in sorted(AnnD):
  if len(basis([64]+qb+[v]))>len(qb)+1:qb.append(v)
 assert len(qb)==4
 graph_spaces=set();counts={}
 for k in(2,3,4):
  Us={tuple(sorted(span(z)))for z in combinations(range(1,16),k)if len(span(z))==1<<k}
  count=0
  for U in Us:
   ub=basis(U)
   for bits in range(1<<k):
    K=span(A.lin(qb,u)^(((bits>>i)&1)*64)for i,u in enumerate(ub));assert len(K)==1<<k and not(K&W-{0})
    F={a for a in range(256)if all(not dot(a,v)for v in K)};assert len(F)==1<<(8-k) and D<=F
    graph_spaces.add(tuple(sorted(F)));count+=1
  counts[str(8-k)]=count
 spaces=base['canonical_all306_rank4_to7_G_full_span_domains'];low={i for i,r in enumerate(spaces)if r['selected_full_rank']<=6}
 assert len(low)==276 and counts=={'6':140,'5':120,'4':16}
 assert graph_spaces=={tuple(sorted(span(spaces[i]['exact_full_selected_span_basis'])))for i in low}
 covers=[];positive=0;rejected=retained=0;framechecks=0
 for sr in base['all35_full_AH_plane_records']:
  S=set(sr['exact_full_AH_plane']);ab=sr['physical_AnnS_basis6'];assert span(ab)=={v for v in range(256)if all(not dot(v,s)for s in S)}
  tests={r['common_G_kernel_v']:r for r in sr['all30_common_kernel_tests']}
  for v,r in tests.items():
   rows=[sum(A.tr(a,v,b)<<j for j,b in enumerate(ab))for a in ab];assert rows==r['AnnS_restricted_actual_matrix_rows6']
   if not r['passes_necessary_test']:
    rr,cc=r['positive_failing_minor'];assert len(rr)==r['required_rank_upper']+1 and det([rows[i]for i in rr],cc);positive+=1
  reject={r['full_span_index']:r['literal_bad_common_kernel']for r in sr['all_rejected_exact_G_full_spans_with_kernel_witness']}
  keep=set(sr['all_retained_exact_G_full_span_indices']);cc=[]
  for i in sorted(low):
   if i in reject:
    v=reject[i];assert v in spaces[i]['all_nonzero_common_kernel_inputs']and not tests[v]['passes_necessary_test'];rejected+=1
    cc.append({'full_span_index':i,'negative_type':'positive_single_kernel_minor','actual_kernel_v':v})
   else:
    assert i in keep and spaces[i]['selected_full_rank']==6;retained+=1
    cc.append({'full_span_index':i,'negative_type':'shared_original_d_or_joint_first_image'})
  for fi in sr['all48_original_outside_frame_indices']:
   f=frames[fi];U=f['actual_dual_columns_U'];B=f['outside_B_columns_two_missing_then_P3'];assert span(U[:2])==S
   for v,r in tests.items():
    word=[dot(b,v)for b in B[2:]];assert sum(word)in(0,2)and r['required_rank_upper']==(2 if any(word)else 0)
   framechecks+=30
  covers.append({'full_S_plane':sorted(S),'all276_complete_low_fullspan_cases':cc})
 assert(positive,rejected,retained,framechecks)==(822,9572,88,50400)
 strong=[];shared=joint=0
 for r in old['all88_rank6_domains_with_positive_shared_d_or_joint_image_witness']:
  S=set(r['full_AH_plane'])
  if r['outcome']=='TWO_DISTINCT_FORCED_VALUES_OF_ONE_ORIGINAL_D':
   v,w=r['kernel_inputs'];ims=[image(A,64,v),image(A,64,w)];f=r['physical_outer_input_in_AnnS']
   assert ims==r['full_Mx_images']and all(not dot(s,f)for s in S)and dot(ims[0]^ims[1],f)
   shared+=1
  else:
   v,w=r['kernel_basis'];rows=A.rows(v)+A.rows(w);assert rows==r['joint_actual_contraction_rows16']
   rr,cc=r['positive5minor_rows'],r['positive5minor_columns'];assert det([rows[i]for i in rr],cc);joint+=1
  strong.append(r)
 assert(shared,joint)==(80,8)
 lower=[]
 for g in range(19):lower.append({'original_G_slots':g,'full_middle_rank_lower':7,'original_outer_pair_rank_lower':5,
  'Sylvester_target_rank':3,'excluded_by_7_plus5_minus_g_exceeds3':7+5-g>3})
 return dict(scope='Generic original P3 shared-d frame with all AH in the fixed full S2: rank(fullBG)>=7 and number of originalG slots>=9, independent of H cardinality and BH radical rank.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  complete_low_rank_fullspan_graph_census=counts,all35_S_planes_complete_lowrank_covers=covers,
  all88_count_independent_stronger_kernel_witnesses=strong,positive_single_kernel_minors=822,
  excluded_lowrank_plane_span_pairs=9660,original_frame_kernel_checks=50400,
  all19_original_G_cardinality_sylvester_cases=lower,
  generic_full_BG_rank_lower7=True,generic_original_G_slot_lower9=True,
  original_H_cardinality_never_assumed=True,original_BH_radical_rank_never_assumed=True,
  formal_pending=True,solver_calls=0,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='GENERIC_ORIGINAL_P3_FULL_H_PLANE2_REQUIRES_G_AT_LEAST_NINE_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_lowrank_plane_span_pairs=9660,positive_single_kernel_minors=822,strong_rank6_cases=88,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
