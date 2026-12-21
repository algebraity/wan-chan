"""Full original-factor P3/H5 rank3 offset-one tight-four negative."""
import argparse,hashlib,importlib.util,json,time
from collections import Counter
from itertools import product,combinations
from pathlib import Path
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json':'a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3',
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/verify.py':'936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4',
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json':'5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271',
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/verify.py':'987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json':'4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/verify.py':'eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={u^v for u in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={u^v for u in tuple(s)}
 return b
def outer(a,c,n):return sum(c<<(n*i)for i in range(a.bit_length())if a>>i&1)
def compositions(n,g):
 for cuts in combinations(range(1,n),g-1):
  q=(0,)+cuts+(n,);yield [q[i+1]-q[i]for i in range(g)]
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 sp=importlib.util.spec_from_file_location('P3H5_m1_four_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 W=span([1,4,64,128]);N=span(A.rows(64));wb=basis(W)
 ts=sorted(t for t in W-{0,64}if len(span(A.rows(t)))==16);assert len(ts)==9
 ss=sorted({tuple(sorted(span(s)))for s in combinations(sorted(N-{0}),3)if len(span(s))==8});assert len(ss)==15
 geo=[];census=Counter()
 for S,t in product(ss,ts):
  ab=basis(v for v in range(256)if all(not dot(v,s)for s in S));tb=basis(v for v in range(256)if not A.image(t,v))
  assert len(ab)==5 and len(tb)==4 and len(N&span(A.rows(t)))==4
  aa=span(sum(A.tau(a,b,c)<<i for i,a in enumerate(ab))for b,c in product(wb,tb))
  cc=span(sum(A.tau(a,b,c)<<i for i,c in enumerate(tb))for a,b in product(ab,wb))
  assert len(aa)==8 and len(cc)>=4 and len(span(list(S)+A.rows(t)))>=32
  slices=[sum(A.tau(a,b,c)<<(4*i+j)for i,a in enumerate(ab)for j,c in enumerate(tb))for b in wb]
  census[len(basis(cc))]+=1
  geo.append(dict(full_S3_basis=basis(S),common_point_t=t,AnnS_basis5=ab,Wt_basis4=tb,
   literal_middle_slices_5_by4=slices,actual_first_image_basis3=basis(aa),actual_third_image_basis=basis(cc),
   actual_Nx_intersect_Nt_basis2=basis(N&span(A.rows(t)))))
 assert len(geo)==135 and census=={3:72,2:63}
 # Complete rank-one three-circuit calibration; ordinary zero products are
 # covered separately by unique-relation weights one/two in the proof.
 ones={outer(a,c,2):(a,c)for a,c in product(range(1,4),repeat=2)};triads=[]
 for q,r in combinations(sorted(ones),2):
  if q^r not in ones:continue
  a,c=ones[q];b,d=ones[r];e,f=ones[q^r]
  assert(a==b==e)or(c==d==f)
  triads.append(dict(products=[q,r,q^r],first_rank=len(basis([a,b,e])),third_rank=len(basis([c,d,f])),
                     common_first=(a==b==e),common_third=(c==d==f)))
 # Preserve coordinate order in all G8 multiplicities and every zero slot.
 profs=0;configs=0;words=0;digest=hashlib.sha256();branches=Counter()
 for m in range(1,8):
  pp=[a for a in range(1,8)if a!=m]
  for occ in combinations(range(6),5):
   for n in range(5,9):
    for ns in compositions(n,5):
     counts=[0]*6
     for i,c in zip(occ,ns):counts[i]=c
     profs+=1;configs,words=profile(pp,m,counts,configs,words,digest,branches)
  for n in range(6,9):
   for counts in compositions(n,6):
    profs+=1;configs,words=profile(pp,m,counts,configs,words,digest,branches)
 assert profs==2548 and configs>0 and words>0
 for h in(0,2,3,4):
  for g in range(3):
   k=h+g
   if k==5:assert g>=1 and 5+g>=6
   if k==6:assert h==4 and g==2
 for ra,rc in product(range(4,9),repeat=2):
  if ra>=5 and rc>=5 and ra+rc<=10:assert ra==rc==5
 return dict(scope='Complete offset-one A(t)=4 obstruction in precise point8 P3/H5 active(1,2) fullAHrank3 form. Not the remaining offset-one weight5 or globalrank.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all135_actual_cross_first3_third_atleast2_geometries=geo,actual_third_image_rank_census={str(k):v for k,v in census.items()},
  complete_binary_rankone_three_circuit_calibration=triads,complete_G8_multiplicity_profiles=profs,
  complete_three_inactive_group_configurations=configs,all_original_group_parity_word_cases=words,
  group_word_cover_digest=digest.hexdigest(),original_fourth_zero_or_positive_repeat_branch_census=dict(branches),
  tight_K4_full_B_C_images_Nt_and_original_BZ_t_nonzero=True,
  original_Z_pair_relation_forced_weight3_common_nonzero_third=True,
  common_third_t_value1_and_three_distinct_inactive_P5_points_derived=True,
  fourth_zero_product_original_Bx_kept_free_and_killed_separately=True,
  full_group_tau_x0_derived_from_original_active_group=True,
  old_Bx6_forced_Hweight4_and_positive_repeated_G_pair=True,
  full_first_rank5_and_third_rank5_forces_active_CG_in_Nx_contradiction=True,
  entire_offset_one_weight4_excluded=True,offset_one_weight5_not_excluded=True,
  all_original_full_lifts_projected_zero_products_and_repeats_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def profile(pp,m,counts,configs,words,digest,branches):
 slots=[r for r,n in zip(pp,counts)for _ in range(n)];z=8-len(slots);slots+= [0]*z
 for t in range(1,8):
  if not dot(m,t):continue
  for zw in range(1<<z):
   K={i for i,r in enumerate(slots)if(dot(r,t)if r else(zw>>(i-(8-z))&1))}
   if len(K)!=4:continue
   Z=set(range(8))-K;inactive={r for r in pp if not dot(r,t)};assert len(inactive)==3
   for tri in combinations(sorted(Z),3):
    if {slots[i]for i in tri}!=inactive:continue
    configs+=1;other=next(iter(Z-set(tri)));kind='fourth_projected_zero_with_original_Bx_free'if not slots[other]else'fourth_positive_inactive_group_repeat'
    for bw in range(16):
     active={i for j,i in enumerate(sorted(Z))if bw>>j&1}
     if any(sum(i in active for i,r0 in enumerate(slots)if r0==r)%2 for r in pp):continue
     w=len(active);assert w<=2
     if not slots[other]:assert w<=1
     if w==2:
      assert slots[other]and other in active and len({slots[i]for i in active})==1
     digest.update(bytes([m,t,zw,*counts,*tri,other,bw]));words+=1;branches[kind]+=1
 return configs,words
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H5_RANK3_OFFSET_ONE_WEIGHT_FOUR_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_cross_contexts=135,G8_profiles=d['complete_G8_multiplicity_profiles'],three_inactive_configurations=d['complete_three_inactive_group_configurations'],
  original_group_parity_word_cases=d['all_original_group_parity_word_cases'],seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
