"""Clean all-P original H7/AH4/BHW3 obstruction, after complete proof."""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
GEOMETRY='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18/geometry.py'
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
PINS={GEOMETRY:'9757fcc3cfd178a0bfee72e68b2f03d04a0585596aea9da5741c03fc33af7937',
 'proofs/sl3_F_2/semisimple_AnnS3_radical_J5_rank8_common_kernel_middle_obstruction18/verify.py':'f7b0cce82e973b9ae4ca0a3058ade0e827fa63c71b8bddd5aed0ba4b0e773dc5',
 'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py':'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b',
 ACTUAL:'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m

def outside_identity(M):
 # Arbitrary full first, middle and third variables: the identity is not
 # restricted to a convenient outside basis or an actual special Mx.
 def plus(a,b):
  z=dict(a)
  for k,v in b.items():z[k]=z.get(k,0)^v
  return {k:v for k,v in z.items()if v}
 def tensor(a,b,c):return sum(c<<(64*i+8*j)for i in range(8)if a>>i&1 for j in range(8)if b>>j&1)
 counts=[]
 for p in range(16):
  index=0
  def variable():
   nonlocal index
   z={1<<(index+i):1<<i for i in range(8)};index+=8;return z
  a,c=variable(),variable();bs=[variable()for _ in range(4)];us=[variable()for _ in range(4)];ds=[];As=[]
  for j in range(4):
   if p>>j&1:d=variable();v=plus(plus(a,us[j]),d)
   else:d=us[j];v=variable()
   ds.append(d);As.append(v)
  poly={}
  def term(aa,bb,cc):
   for ka,va in aa.items():
    for kb,vb in bb.items():
     for kc,vc in cc.items():
      key=ka|kb|kc;poly[key]=poly.get(key,0)^tensor(va,vb,vc)
  b4={}
  for j in range(4):
   if p>>j&1:b4=plus(b4,bs[j])
   term(As[j],bs[j],plus(us[j],c if p>>j&1 else{}))
  term(a,b4,c)
  for j in range(4):
   term(a,bs[j],us[j]);term(us[j],bs[j],c);term(us[j],bs[j],us[j]);term(ds[j],bs[j],plus(c,us[j]))
   if not(p>>j&1):term(plus(As[j],a),bs[j],us[j])
  assert index==112 and all(v==0 for v in poly.values());counts.append(len(poly))
 return dict(all16_last_active_original_P_words=True,arbitrary_full_binary_variables_per_word=112,all512_physical_tensor_coefficients_per_monomial=True,monomial_counts=counts,all_middle_bases_and_full_U_lifts_covered=True)

def four_minor(M,T,rb):
 labels=[[a,c]for a in M.UNITS for c in rb];rows=[sum(M.dot(T[a][w],c)<<j for j,w in enumerate(M.WB))for a,c in labels];assert M.rank(rows)==4
 inds=[];vs=[]
 for i,v in enumerate(rows):
  if M.rank(vs+[v])>len(vs):inds.append(i);vs.append(v)
  if len(vs)==4:break
 assert M.rank(vs)==4
 return dict(full_third_kernel_basis=rb,all_actual_middle_rows=rows,row_labels=labels,positive_four_minor=dict(row_indices=inds,literal_rows=vs,all4_middle_columns=True,determinant_F2=1))

def compute():
 for p,h in PINS.items():assert sha(ROOT/p)==h,p
 F=load('H7_b3_unconditional_physical_geometry',ROOT/GEOMETRY);M=F.M;T=F.T;A=load('H7_b3_separate_actual_trace',ROOT/ACTUAL)
 assert all(M.dot(T[a][b],c)==A.tr(a,b,c)for a,b,c in product(M.UNITS,repeat=3))
 assert M.ann(M.NB)==M.span(M.WB)==A.radical(64)
 identity=outside_identity(M);R1=sorted(sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16));assert len(set(R1))==105
 target=sum(T[a][b]<<(32*i+8*j)for i,a in enumerate(M.UNITS)for j,b in enumerate(M.NB));actual=[];rank_census=Counter();prefix_census=Counter();kernel_neg=[];low=[];retained=[];seen=set();line_total=Counter()
 for si,S in enumerate(F.planes4()):
  key=tuple(sorted(M.span(S)));assert key not in seen;seen.add(key);assert len(key)==16 and all(not M.dot(v,64)for v in S)
  ab=M.physical(M.ann(S),[64])[1:];assert len(ab)==3
  cols=[sum(M.dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(M.WB))for k in range(8)];jp=M.pivots(cols);j=len(jp);rank_census[j]+=1
  rec=dict(actual_S4_index=si,full_original_AH_S_basis=S,physical_AnnS_mod_x_basis=ab,all8_actual_full_third_slice_matrices=cols,actual_J_dimension=j)
  if j>6:rec['provided_span_case']='ACTUAL_J_DIMENSION_EXCEEDS6';prefix_census['J7']+=1;actual.append(rec);continue
  groups=defaultdict(list)
  for point in R1:groups[M.rem(jp,point)].append(point)
  inside=groups.pop(0,[]);rec['all_rankone_points_in_actual_J']=inside;gen=M.rank(inside)==j
  if gen:assert j==6;rec['provided_span_case']='INDEPENDENT_G6_J6_GENERATED';prefix_census['GENERATED_J6']+=1
  else:
   rec['positive_J_not_generated']=M.positive(inside,list(jp.values()))
   if j==6:rec['provided_span_case']='J6_NOT_GENERATED';prefix_census['J6_NOT_GENERATED']+=1;actual.append(rec);continue
   lines=[];good=[]
   for q,pts in sorted(groups.items()):
    points=inside+pts;candidate=list(jp.values())+[q];assert M.rank(candidate)==j+1
    line=dict(quotient_direction=q,all_actual_rankone_points=points)
    if M.rank(points)==j+1:line['rankone_generated']=True;good.append(q)
    else:line.update(rankone_generated=False,positive_functional_and_target=M.positive(points,candidate))
    lines.append(line)
   rec['all_occupied_quotient_line_tests']=lines;rec['empty_quotient_directions_cannot_generate']=(1<<(12-j))-1-len(groups);line_total[j]+=len(lines)
   if j==5 and not good:rec['provided_span_case']='J5_NO_GENERATED_SIX_SPACE';prefix_census['J5_NO_GENERATED_SIX_SPACE']+=1;actual.append(rec);continue
   if j==5:assert good;rec['provided_span_case']='INDEPENDENT_G6_J5_EXTENSION';prefix_census['J5_WITH_SIX_SPACE']+=1
   elif j==4:assert not good;rec['provided_span_case']='INDEPENDENT_G6_J4_MINIMUM6';prefix_census['J4_MINIMUM6']+=1
   else:assert j==3 and not good;rec['provided_span_case']='J3_PROVIDED_RANK_AT_LEAST5';prefix_census['J3_MINIMUM5']+=1
  Q=M.pivots(T[a][w]for a in ab for w in M.WB);K=M.ann(Q.values());assert len(Q)==j and len(K)==1<<(8-j)and 64 in K
  rec['actual_full_Q_basis']=list(Q.values());rec['actual_Q_common_kernel']=sorted(K)
  if j==3:
   kb=M.physical(K,[64]);assert len(kb)==5;cases=[];keys=set()
   for f in range(1,16):
    sp={M.lin(kb[1:],v)for v in range(16)if not M.dot(f,v)};sp|={v^64 for v in tuple(sp)};rk=tuple(sorted(sp));assert rk not in keys;keys.add(rk);rb=M.physical(sp,[64]);assert len(rb)==4
    cases.append(four_minor(M,T,rb))
   assert len(keys)==15;low.append(dict(actual_S4_index=si,all15_physical_R4_common_kernel_controls=cases));rec['result']='LOW_J3_ALL_HIDDEN_FULL_C_KERNELS_EXCLUDED';actual.append(rec);continue
  kb=M.physical(K,[64]);middle=M.rank(sum(M.dot(T[a][w],c)<<k for k,w in enumerate(M.WB))for a in M.UNITS for c in kb);rec['actual_common_middle_rank']=middle
  if middle>3:kernel_neg.append(dict(actual_S4_index=si,positive_actual_joint_middle=four_minor(M,T,kb)));rec['result']='INDEPENDENT_G6_FULL_C_KERNEL_MIDDLE4'
  else:retained.append((rec,S,ab,cols,inside,list(Q.values())));rec['result']='RETAINED_FOR_FULL_N'
  actual.append(rec)
 assert len(actual)==11811 and dict(rank_census)=={7:9990,6:1479,5:312,4:29,3:1}
 assert prefix_census=={'J7':9990,'J6_NOT_GENERATED':1395,'J5_NO_GENERATED_SIX_SPACE':192,'GENERATED_J6':84,'J5_WITH_SIX_SPACE':120,'J4_MINIMUM6':29,'J3_MINIMUM5':1}
 assert len(kernel_neg)==134 and len(low)==1 and len(retained)==99
 universal=[];domains=[];all_basis=[];totals=Counter()
 for rec,S,ab,cols,points,Q in retained:
  fixed,NI=F.fixed(S);cs=list(fixed)
  for a in [1,2,4,8,16,32,128]:
   for c in Q:cs.extend(F.ac(a,c))
  up=M.pivots(cs)
  if M.rem(up,target):
   fv=M.positive(cs,[target]);assert M.dot(fv[0],target)and all(not M.dot(fv[0],v)for v in cs)
   universal.append(dict(actual_S4_index=rec['actual_S4_index'],full_original_S_basis=S,actual_J_dimension=rec['actual_J_dimension'],S_intersection_N_dimension=len(NI),full_universal_allowance_dimension=len(up),positive_full256_functional=fv[0],actual_target=fv[1]));continue
  assert rec['actual_J_dimension']==6 and len(NI)==2
  points=sorted(points);pb=[]
  for v in points:
   if M.rank(pb+[v])>len(pb):pb.append(v)
  assert len(pb)==6;solve=F.codec(pb);codes=[solve(v)for v in points];words=[solve(v)for v in cols]
  full=M.physical(range(256),[64]+ab);inverse={sum(M.dot(v,u)<<i for i,u in enumerate(full)):v for v in range(256)};aa=[inverse[F.factor(p)[0]<<1]for p in points]
  cc=[sum(M.dot(w,e)<<k for k,w in enumerate(words))for e in range(64)];fp=M.pivots(fixed);rt=M.rem(fp,target);cache={(i,e):[M.rem(fp,v)for v in F.ac(a,c)]for i,a in enumerate(aa)for e,c in enumerate(cc)};counts=Counter();rows=[]
  for choice0 in combinations(range(len(points)),6):
   choice=list(choice0);bp=[codes[i]for i in choice];counts['all_six_subsets']+=1
   if M.rank(bp)<6:
    counts['dependent_subsets']+=1;f,v=M.positive([points[i]for i in choice],cols);rows.append(dict(original_six_basis_indices=choice,case='POSITIVE_ACTUAL_SLICE_OUTSIDE_PROVIDED_SPAN',functional12=f,actual_full_third_slice=v,actual_full_third_slice_index=cols.index(v)));continue
   inv=F.codec(bp);ells=[sum((inv(1<<j)>>i&1)<<j for j in range(6))for i in range(6)];assert all(M.dot(bp[j],ells[i])==(i==j)for i in range(6)for j in range(6))
   cg=[cc[e]for e in ells];ag=[aa[i]for i in choice];provided=[points[i]for i in choice]
   assert all(M.lin(provided,sum((c>>k&1)<<i for i,c in enumerate(cg)))==cols[k]for k in range(8))
   assert all(not M.dot(a,64)for a in ag)and all(not M.dot(c,64)for c in cg)
   rp=M.pivots(v for i,e in zip(choice,ells)for v in cache[i,e]);assert M.rem(rp,rt)
   generators=fixed+[v for a,c in zip(ag,cg)for v in F.ac(a,c)];f,v=M.positive(generators,[target]);assert M.dot(f,target)and all(not M.dot(f,q)for q in generators)
   rows.append(dict(original_six_basis_indices=choice,case='POSITIVE_FULL_MIDDLE_N_NECESSITY',all6_full_first_lifts=ag,all6_full_original_third_covectors=cg,all6_restricted_original_middle_columns=[F.factor(p)[1]for p in provided],all6_unique_dual_readout_words=ells,positive_full256_functional=f,actual_target=v));counts['independent_fullN_negatives']+=1
  totals.update(counts);domains.append(dict(actual_S4_index=rec['actual_S4_index'],full_original_S_basis=S,rankone_coordinate_basis=pb,all_rankone_points=points,all_rankone_codes=codes,all_full_first_lifts=aa,all8_actual_full_third_readout_words=words,all64_full_third_readout_covectors=cc,all_original_basis_controls=rows,counts=dict(counts)))
 assert len(universal)==90 and len(domains)==9 and totals=={'all_six_subsets':10692,'dependent_subsets':7593,'independent_fullN_negatives':3099}
 circuits=[]
 for p in range(1,32):
  last=p.bit_length()-1;other=[i for i in range(5)if i!=last];bb=[0]*5
  for i,n in zip(other,M.NB):bb[i]=n
  bb[last]=M.lin(bb,p^(1<<last));assert M.rank(bb)==4 and [w for w in range(32)if not M.lin(bb,w)]==[0,p]
  circuits.append(dict(original_P_word=p,full_original_selected_outside_columns=bb,last_active_slot=last))
 supports=[]
 for p in range(1,32):
  for hh in combinations(range(5,18),7):
   gg=sorted(set(range(5,18))-set(hh));order=list(range(5))+list(hh)+gg;assert len(set(order))==18 and len(gg)==6
   supports.append(dict(original_P_word=p,original_H=list(hh),original_G=gg,canonical_to_original_whole_slot_order=order))
 assert len(supports)==53196
 slot_perms=list(permutations(range(6)));assert len(slot_perms)==720 and all(set(p)==set(range(6))for p in slot_perms)
 gl=[]
 for cols in product(range(1,8),repeat=3):
  if M.rank(cols)!=3:continue
  a=[cols[j]>>i&1 for i,j in product(range(3),repeat=2)];iv=[next(v for v in range(1,8)if M.lin(cols,v)==1<<i)for i in range(3)];ai=[iv[j]>>i&1 for i,j in product(range(3),repeat=2)];gl.append((a,ai))
 assert len(gl)==168;transports=[];tc=dc=0
 for x in range(1,256):
  if A.mul(A.mat(x),A.mat(x))!=A.mat(x)or M.rank(A.rows(x))!=4:continue
  a,ai=next((a,ai)for a,ai in gl if A.mul(A.mul(a,A.mat(x)),ai)==A.mat(64));imgs=[A.coord(A.mul(A.mul(a,A.mat(1<<i)),ai))for i in range(8)];back=[A.coord(A.mul(A.mul(ai,A.mat(1<<i)),a))for i in range(8)]
  dualinv={sum(M.dot(c,v)<<i for i,v in enumerate(imgs)):c for c in range(256)};dual=[dualinv[1<<i]for i in range(8)]
  assert M.rank(imgs)==M.rank(back)==8 and M.lin(imgs,x)==64 and all(M.lin(back,M.lin(imgs,v))==v for v in range(256))and {M.lin(imgs,v)for v in A.radical(x)}==M.span(M.WB)
  for i,j,k in product(range(8),repeat=3):assert A.tr(imgs[i],imgs[j],imgs[k])==A.tr(1<<i,1<<j,1<<k);tc+=1
  for c in range(256):
   for i in range(8):assert M.dot(M.lin(dual,c),imgs[i])==M.dot(c,1<<i);dc+=1
  transports.append(dict(actual_semisimple_center=x,full_input_images=imgs,full_inverse_input_images=back,full_original_covector_images=dual))
 assert len(transports)==28 and tc==14336 and dc==57344
 for perm in permutations(range(3)):
  for abc in product(M.UNITS,repeat=3):assert A.tr(*(abc[i]for i in perm))==A.tr(*abc)
 for p,h in PINS.items():assert sha(ROOT/p)==h,p
 out=dict(scope='Precise ordinary binary mu1 H7/G6 fullAH4/restrictedBH3 impossible, every P and all original full lifts.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_unconditional_geometry_sources=PINS,negative_mathematical_predecessors=[],no_H5_or_H6_tensor_negative_premise=True,full_arbitrary_outside_identity=identity,all11811_actual_original_S4_domains=actual,complete_actual_J_census={str(k):v for k,v in sorted(rank_census.items())},provided_span_prefix_census=dict(prefix_census),all_occupied_quotient_line_checks_by_actual_J={str(k):v for k,v in line_total.items()},all134_independent_full_C_kernel_positive_four_minors=kernel_neg,unique_low_J3_all15_hidden_full_C_R4_four_minors=low,all90_universal_allP_full_middle_N_negatives=universal,all9_residual_J6_original_basis_domains=domains,complete_original_six_basis_census=dict(totals),all31_original_P_full_selected_column_calibrations=circuits,all53196_original_P_H7_G6_support_maps=supports,all720_whole_G_slot_permutations=[list(p)for p in slot_perms],all28_actual_full_input_inverse_and_covector_transports=transports,actual_transport_coefficients=tc,full_dual_covector_pairings=dc,all6_whole_mode_permutations=[list(p)for p in permutations(range(3))],complete_precise_mu1_H7_AH4_BHW3_excluded=True,independent_G6_hypothesis_derived_after_complete_dependent_prefix=True,all_full_first_shifts_middle_N_lifts_and_full_third_readouts_retained=True,whole_H7_composition_or_global_rank_claim=False,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_rank_claim=None,certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');args=ap.parse_args();tick=time.monotonic();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists()and not(H/'verification.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 elif not args.preflight:assert d==read(H/'data.json')
 result=dict(status='COMPLETE_PRECISE_MU1_H7_FULL_AH4_MIDDLE_RANK3_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),data_sha256=sha(H/'data.json')if(H/'data.json').exists()else None,actual_S4=11811,provided_rank_prefix_exclusions=11577,independent_common_kernel_four_minors=134,dependent_low_J_R4_four_minors=15,universal_fullN_negatives=90,residual_J6_domains=9,original_six_subsets=10692,dependent_subset_negatives=7593,independent_fullN_positive_negatives=3099,original_P_H7_support_maps=53196,actual_semisimple_centers=28,complete_scoped_H7_AH4_BHW3_exclusion=True,whole_H7_or_global_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-tick)
 if args.freeze:(H/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps(result,indent=2))
if __name__=='__main__':main()
