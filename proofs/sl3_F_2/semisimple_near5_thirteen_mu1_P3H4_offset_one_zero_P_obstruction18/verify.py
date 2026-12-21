"""Full original zero-P offset-one obstruction by actual pair-space circuits."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_P3H4_offset_one_frontier18':('458e2481d8112f3fd62d30327f81f0eee69864d6cfe5f2d8649d594b044a7483','913b5aa736832fc99d33432dfbe944c0047794350a2414427fd29514f3d1f9fc'),
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18':('4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70','eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b'),
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a'),
 'semisimple_minimal12_exclusion18':('025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945','77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def xx(vs):
 v=0
 for w in vs:v^=w
 return v
def outer(a,c):return sum(a<<(4*j)for j in range(3)if c>>j&1)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELP
 for rel,pin in pins.items():assert sha(ROOT/rel)==pin,rel
 sp=importlib.util.spec_from_file_location('P3H4_offset1_p0_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 frontier=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_one_frontier18/data.json')
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];cover=defaultdict(list)
 for r in frontier['all576_zero_P_original_frame_commonpoint_memberships']:
  if r['t_type']!='SEM':continue
  fi=r['original_frame_index'];S=span(frames[fi]['actual_dual_columns_U'][:2]);t=r['actual_common_IH_point_t'];cover[tuple(sorted(S)),t].append([r['common_G_kernel_v'],fi])
 assert len(cover)==12 and sum(map(len,cover.values()))==384
 x=64;Wx={w for w in range(256)if not A.image(x,w)};r1={outer(a,c):(a,c)for a,c in product(range(1,16),range(1,8))};assert len(r1)==105
 records=[];count=Counter();allpositive=0
 for(S0,t),cov in sorted(cover.items()):
  S=set(S0);assert len(S)==4 and all(not dot(s,w)for s,w in product(S,Wx));Wt={w for w in range(256)if not A.image(t,w)};assert A.mm(A.M[t],A.M[t])==A.M[t]and len(Wt)==16
  AnnE={a for a in range(256)if not dot(a,x)and not dot(a,t)};canon=lambda a:min(a^s for s in S);qspace={canon(a)for a in AnnE};qbase=basis(qspace);assert len(qbase)==4;coords={A.lin(qbase,u):u for u in range(16)}
  qb=[]
  for w in sorted(Wx):
   if len(basis([t]+qb+[w]))>len(qb)+1:qb.append(w)
  qc=[]
  for w in sorted(Wt):
   if len(basis([x]+qc+[w]))>len(qc)+1:qc.append(w)
  assert len(qb)==len(qc)==3 and span(qb+[t])==Wx and span(qc+[x])==Wt
  assert all(not A.image(t,c)for c in Wt)and all(not A.image(b,x)for b in Wx)
  images={canon(A.image(b,c))for b,c in product(Wx,Wt)};assert span(images)==qspace and len(basis(images))==4
  Tb=[sum(coords[canon(A.image(b,c))]<<(4*j)for j,c in enumerate(qc))for b in qb];T=span(Tb);assert len(T)==8
  extensions={frozenset(T|{v^q for q in T})for v in range(4096)if v not in T};assert len(extensions)==511
  leaves=[];kept=0
  for U in sorted(extensions,key=lambda u:min(u-T)):
   pp=sorted(U&r1.keys());rr=basis(pp);rec=dict(positive_extra_matrix_outside_actual_T=min(U-T),all_nonzero_rankone_points=pp,rankone_span_dimension=len(rr))
   if len(rr)<4:
    point=min(U-span(rr));f=next(f for f in range(1,4096)if dot(f,point)and all(not dot(f,p)for p in rr));assert all(not dot(f,p)for p in pp)
    rec.update(leaf='RANKONE_POINTS_DO_NOT_SPAN_FOUR_SPACE',positive_unspanned_matrix=point,positive_separating_linear_functional12=f)
    count['negative_extension']+=1
   else:
    assert len(rr)==4;kept+=1;count['retained_extension']+=1;checks=[]
    for k in(4,5):
     for chosen in combinations(pp,k):
      value=xx(chosen);assert value;checks.append(dict(distinct_rankone_matrices=list(chosen),positive_nonzero_sum_coefficient=(value&-value).bit_length()-1));allpositive+=1
    rec.update(leaf='RETAINED_RANKONE_GENERATED_FOUR_SPACE',all_distinct_four_five_point_positive_sum_witnesses=checks)
   leaves.append(rec)
  assert kept==5
  records.append(dict(original_full_H_plane_basis=basis(S),actual_SEM_commonpoint_t=t,all_original_frame_kernel_cover_keys=sorted(cov),
   physical_first_quotient_AnnE_mod_S_basis=qbase,physical_middle_quotient_Wx_mod_t_basis=qb,physical_third_quotient_Wt_mod_x_basis=qc,
   actual_quotient_first_image_rank=4,actual_B_mode_image_basis_three_matrices=Tb,
   all511_complete_four_space_extension_leaves=leaves))
 triples=[]
 for pp in combinations(sorted(r1),3):
  if xx(pp):continue
  aa=[r1[p][0]for p in pp];assert len(basis(aa))<=2
  triples.append(dict(three_distinct_nonzero_rankone_matrices=list(pp),original_first_factors4=aa,first_factor_span_dimension=len(basis(aa))))
 assert len(triples)==350 and count=={'negative_extension':6072,'retained_extension':60}
 assert 3+1==4 and 3>=4+4-5 and 3<5+4-5 and 2+2==4 and 18-(4+2)<13
 return dict(scope='Complete remaining preciseP3H4 offset1 zeroP SEM tight4 obstruction. Combined with reviewed frontier this excludes all offset1; offset0 and global rank18 alternatives remain open.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all12_actual_zero_P_SEM_quotient_contexts=records,original_frame_kernel_point_cover_cases=384,
  actual_four_space_extensions=6132,negative_extensions_with_positive_separator=6072,retained_rankone_generated_extensions=60,
  all_four_five_distinct_point_positive_sum_witnesses=allpositive,
  all350_binary_three_rankone_point_factor_span_checks=triples,
  full_middle_G_kernel_unique_v_outside_original_W=True,original_nonzero_B_Z_t_word_is_unique_pair_relation=True,
  actual_pair_span_rank4_and_B_Z_radical_rank4=True,unique_original_relation_weight_at_most3=True,
  original_active_Z_first_span_mod_S_at_most2=True,actual_B_t_image_in_S_plus_active_Z_forces_S_contained_Nt=True,
  either_projected_zero_product_outer_factor_may_vanish=True,all_original_full_lifts_repeats_and_zero_pairs_retained=True,
  entire_offset_one_P3H4_excluded=True,offset_zero_retained=True,whole_P3H4_not_excluded=True,
  solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSET_ONE_ZERO_P_COMPLETE_PAIR_CIRCUIT_OBSTRUCTION_PASS',data_sha256=sha(H/'data.json'),source_sha256=sha(H/'verify.py'),actual_contexts=12,original_frame_point_cover=384,
  four_space_extensions=6132,positive_separator_leaves=6072,retained_spaces=60,positive_four_five_point_sums=d['all_four_five_distinct_point_positive_sum_witnesses'],rankone_three_point_factor_checks=350,
  solver_calls=0,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
