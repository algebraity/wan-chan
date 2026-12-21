"""Independent full-coordinate H4 R5 enumeration and original AnnS lift cover."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='3dee3014ca06818e9a669b4276959874fa899956644108b72b50f47d1b0b8267';SOURCE='54e3bb95046111abc7dbf2ed27ee98b41944bd880fc7f386e3983f18ac496ea7'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 ps={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in ps:v^=ps[j]
   else:ps[j]=v;break
 return list(ps.values())
def rank(vs):return len(basis(vs))
def lin(vs,z):
 r=0
 for i,v in enumerate(vs):
  if z>>i&1:r^=v
 return r
def pair(a,c,n=3):return sum(((a>>i)&1)*((c>>j)&1)<<(n*i+j)for i in range(4)for j in range(n))
def decoder(cols):
 ps={};ker=[]
 for i,col in enumerate(cols):
  m=1<<i
  while col:
   j=col.bit_length()-1
   if j in ps:r,k=ps[j];col^=r;m^=k
   else:ps[j]=col,m;break
  else:ker.append(m)
 def decode(target):
  out=0
  while target:
   j=target.bit_length()-1
   if j not in ps:return None
   r,k=ps[j];target^=r;out^=k
  return out
 return decode,ker

def main():
 start=time.monotonic();before={f:sha(H/f)for f in('data.json','verify.py','verification.json','dependency_graph.py','local_R5.py','first_lifts.py')}
 assert before['data.json']==DATA and before['verify.py']==SOURCE;d=read(H/'data.json')
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 A,G=load('independent_H4_actual',ap),load('independent_H4_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 wb=[1,4,64,128];vq=[1,4,128];W=span(wb);D=span(vq);nb=[2,8,16,32];N=span(nb);factors={pair(a,c):(a,c)for a,c in product(range(1,4),range(1,8))};zero=[(0,c)for c in range(8)]+[(a,0)for a in range(1,4)]
 selected=d['all12444_paired_A_local_R5_prototypes'];key=lambda r:(r['beta_W_covector'],tuple(r['original_R5_pair_multiset']),tuple(r['original_R5_A_U_profiles']),tuple(r['original_R5_C_even_W_codes']),tuple(r['original_R5_B_D_parts']))
 stored={key(r):i for i,r in enumerate(selected)};assert len(stored)==12444;locals_by_beta=defaultdict(list);seen=set();fail_census=Counter();cnt=Counter();rankcache={q:rank(A.rows(q))for q in W-{0}}
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];us={0,64}
  for u in sorted(U):
   if u not in us:ub.append(u);us=span([64]+ub)
  rows=[sum(A.tau(u,1<<j,w)<<(3*i+k)for i,u in enumerate(ub)for k,w in enumerate(vq))for j in range(8)];K=span(rows);exts=sorted({tuple(sorted(span(list(K)+[q])))for q in range(64)if q not in K});ad=sorted([sorted(set(E)&factors.keys())for E in exts if rank(set(E)&factors.keys())==4]);assert len(ad)==3
  for ei,points in enumerate(ad):
   for ps in combinations_with_replacement([0]+points,5):
    if rank(ps)!=4:continue
    cnt['pair_multisets']+=1;dec,ker=decoder(ps);assert len(ker)==1;h=ker[0];co=[dec(row)for row in rows];assert all(z is not None for z in co);base=[sum(((z>>i)&1)<<j for j,z in enumerate(co))for i in range(5)];assert span(base)<=D
    options=zero if 0 in ps else[None]
    for shift in sorted(D):
     bd=[b^(shift if h>>i&1 else 0)for i,b in enumerate(base)]
     if any(not b for b in bd):cnt['rejected_B_W_zero']+=1;continue
     assert rank(bd)==3;cnt['live_B_W_profiles']+=1
     for orient in options:
      aa,cc=map(list,zip(*(factors[p]if p else orient for p in ps)));ds=[lin(vq,c)for c in cc];pab=[pair(a,sum(dot(b,w)<<k for k,w in enumerate(vq)))for a,b in zip(aa,bd)];pr=rank(pab);assert pr in(4,5)
      if any(A.image(u,w)!=lin(ds,sum(dot(a,1<<i)*dot(b,w)<<j for j,(a,b)in enumerate(zip(aa,bd))))for i,u in enumerate(ub)for w in vq):cnt['second_block_constant_failure']+=1;continue
      cker={z for z in range(32)if not lin(pab,z)};cg=[sum((n if k>>i&1 else 0)<<(8*i)for i in range(5))for k,n in product(basis(cker),nb)];assert rank(cg)==len(cg)==4*(5-pr)
      cnt['retained']+=1;cnt['AB_pairrank_'+str(pr)]+=1
      bf=[b^(2 if h>>i&1 else 0)for i,b in enumerate(bd)];kap=next(z for z in range(1,32)if not lin(bf,z));cases=[]
      for direction in(1,2,3):
       q=lin(ub,direction);selfword=sum(dot(a,direction)*dot(c,q)<<i for i,(a,c)in enumerate(zip(aa,ds)));assert selfword in(0,kap);delta=int(selfword==kap);rs=rankcache[q]+rankcache[q^64];wt=sum(dot(a,direction)for a in aa);cases.append(dict(U_direction=direction,physical_q=q,kappa_direction=delta,full_paired_rank_sum=rs,A_R_weight=wt,necessary_lower=rs//2-2+delta))
      fail=next((c for c in cases if c['A_R_weight']<c['necessary_lower']),None)
      if fail:fail_census[tuple(fail.items())]+=1;continue
      kk=(beta,ps,tuple(aa),tuple(cc),tuple(bd));assert kk in stored and kk not in seen;seen.add(kk);li=stored[kk];r=selected[li]
      assert r['physical_U_mod_x_basis']==ub and r['local_pair_extension_index']==ei and r['original_R5_B_N_word']==h and r['original_R5_C_D_parts']==ds
      assert set(r['complete_original_C_N_kernel_basis'])<=cker and span(r['complete_original_C_N_kernel_basis'])==cker and span(cg)==span(r['complete_full_C_N_generators40'])and len(cg)==r['full_original_C_parameter_count']
      assert r['original_full_BR_kernel_word']==kap and r['paired_A_cases']==cases
      locals_by_beta[beta].append((li,r))
 assert len(seen)==12444 and cnt['retained']==46410 and cnt['pair_multisets']==2604 and cnt['live_B_W_profiles']==15540 and cnt['AB_pairrank_4']==31458 and cnt['AB_pairrank_5']==14952
 failures=d['all33966_positive_paired_A_floor_failures'];assert len(failures)==33966 and fail_census==Counter(tuple(r['positive_failed_actual_paired_A_case'].items())for r in failures)
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');gs=[g for g in fd['all7840_full_original_S_c_physical_geometries']if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'];assert len(gs)==1152
 contexts=d['all1272_complete_full_BR_quotient_contexts'];lookup={(c['geometry_index'],c['full_BR_extra_N']):i for i,c in enumerate(contexts)};assert len(lookup)==1272;seenctx=set();qcnt=Counter()
 rankone43={pair(a,c):(a,c)for a,c in product(range(1,16),range(1,8))}
 for gi,g in enumerate(gs):
  ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];images=[A.image(a,t)for a,t in product(ab,tb)]
  for n in sorted(N-{0}):
   F=span([1,4,128,n]);annF=basis(z for z in range(256)if all(not dot(f,z)for f in F));K=span(sum(dot(z,c)<<j for j,c in enumerate(images))for z in annF);q=rank(K);pts=K-{0};good=q in(1,2)and all(p in rankone43 for p in pts)and len({rankone43[p][1]for p in pts})==1;qcnt['all_contexts']+=1
   if not good:continue
   assert(gi,n)in lookup;ci=lookup[gi,n];seenctx.add(ci);c=contexts[ci];gamma=rankone43[next(iter(pts))][1];P2=span(sum(dot(A.image(64,u),1<<j)<<i for i,u in enumerate(ab))for j in range(8));assert len(P2)==4 and all(rankone43[p][0]in P2 for p in pts)
   assert span(c['actual_pair_image_basis'])==K and set(c['rankone_image_points'])==pts and c['forced_active_C_even_T_line']==gamma
   assert span(c['actual_middle_input_AnnBR_basis'])=={z for z in range(256)if all(not dot(f,z)for f in F)};qcnt['rank'+str(q)+'_common_third']+=1
 assert seenctx==set(range(1272))and qcnt['rank1_common_third']==360 and qcnt['rank2_common_third']==912
 controls=d['all50352_complete_original_R_AnnS_first_lift_controls'];assert len(controls)==50352
 def normalize_profile(ab,physical,aa):
  co={lin([64]+physical,z):z>>1 for z in range(32)}
  return tuple(sum(dot(a,co[u])<<i for i,u in enumerate(ab))for a in aa)
 stored_first={}
 for r in controls:
  g=gs[r['original_geometry_index']];kk=(r['quotient_context_index'],r['filtered_local_control_index'],normalize_profile(g['physical_AnnS_mod_x_basis'],r['physical_first_basis_U_E'],r['full_R_first_restriction_profiles']));assert kk not in stored_first;stored_first[kk]=r
 seenfirst=set();fcnt=Counter()
 for ci,ctx in enumerate(contexts):
  g=gs[ctx['geometry_index']];ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any(all(dot(b,w)==dot(s,w)for w in W)for s in S));ub=locals_by_beta[beta][0][1]['physical_U_mod_x_basis'];annS=span([64]+ab);ef=[];old=span([64]+ub)
  # Different physical complement from primary: descending actual inputs.
  for e in sorted(annS,reverse=True):
   if e not in old:ef.append(e);old=span([64]+ub+ef)
   if len(ef)==2:break
  assert old==annS
  gamma=next(z for z in D-{0}if all(dot(z,t)==((ctx['forced_active_C_even_T_line']>>j)&1)for j,t in enumerate(tb)));T0={t for t in span(tb)if not dot(t,gamma)};t0b=basis(T0);tg=next(t for t in sorted(span(tb))if dot(t,gamma));n=ctx['full_BR_extra_N'];q=rank(ctx['actual_pair_image_basis']);wK=1+q
  targets=[sum(((A.image(e,t)>>j)&1)<<(2*j+k)for j in range(8)for k,t in enumerate(t0b))for e in ef]
  for li,r in locals_by_beta[beta]:
   fcnt['context_local_controls']+=1
   if any(sum(dot(c,case['physical_q'])for c in r['original_R5_C_D_parts'])+wK*dot(gamma,case['physical_q'])<case['full_paired_rank_sum']//2-3+case['kappa_direction']for case in r['paired_A_cases']):fcnt['paired_C_rejected']+=1;continue
   bb=[b^(n if r['original_R5_B_N_word']>>i&1 else 0)for i,b in enumerate(r['original_R5_B_D_parts'])];ds=r['original_R5_C_D_parts'];cols=[sum(((b>>j)&1)*dot(c,t)<<(2*j+k)for j in range(8)for k,t in enumerate(t0b))for b,c in zip(bb,ds)];dec,ker=decoder(cols);sol=[dec(t)for t in targets]
   if any(z is None for z in sol):fcnt['R_only_T0_linear_rejected']+=1;continue
   fcnt['R_only_T0_controls']+=1
   solutions=[{b^v for v in span(ker)}for b in sol]
   for e0,e1 in product(*solutions):
    aa=[a|(((e0>>i)&1)<<2)|(((e1>>i)&1)<<3)for i,a in enumerate(r['original_R5_A_U_profiles'])];yy=[A.image(e,tg)^lin(ds,0)for e in ef]
    yy=[A.image(e,tg)^lin(bb,sum(((word>>i)&1)*dot(c,tg)<<i for i,c in enumerate(ds)))for e,word in zip(ef,(e0,e1))]
    if q==1:
     p=ctx['rankone_image_points'][0];a4=rankone43[p][0];oldco={lin([64]+ab,z):z>>1 for z in range(32)};a2=sum(dot(a4,oldco[e])<<j for j,e in enumerate(ef));z=next(z for z in(1,2,3)if not dot(a2,z));assert a2
     if lin(yy,z):fcnt['K_common_first_linear_rejected']+=1;continue
    kk=(ci,li,normalize_profile(ab,ub+ef,aa));assert kk in stored_first and kk not in seenfirst;seenfirst.add(kk);record=stored_first[kk]
    assert record['full_original_B_R']==bb and record['full_original_C_D_parts']==ds and record['forced_active_C_even_W_line']==gamma and record['quotient_rank']==q
    assert span(record['actual_K_point_Q_basis'])==span(A.image(e,64)for e in ef)
    ownco={lin([64]+ub+ef,z):z>>1 for z in range(32)}
    assert record['full_K_gamma_coefficient_columns']==[lin(yy,ownco[e]>>2)for e in record['physical_first_basis_U_E'][2:]]
    assert span(record['complete_full_C_N_generators40'])==span(r['complete_full_C_N_generators40'])
    fcnt['full_first_reconstructions']+=1;fcnt['quotient_rank_'+str(q)]+=1
 assert seenfirst==set(stored_first)and dict(fcnt)==d['complete_first_reconstruction_counter_census']
 cells=0;bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336 and before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_H4_R5_FULL_MIDDLE_AND_ANN_S_LIFT_DOMAIN_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),independent_local_counters=dict(cnt),complete_paired_A_prototypes=12444,complete_positive_paired_A_failures=33966,complete_middle_quotient_contexts=1272,independent_first_lift_counters=dict(fcnt),all50352_original_first_controls_matched_under_different_physical_complement=True,full_middle_8_coordinate_column_elimination_used=True,all_zero_orientations_repeats_full_N_and_AR_S_lifts_retained=True,two_actual_blocks_kept_separate=True,actual_transport_coefficients=cells,subject_verifier_and_helper_modules_not_imported=True,primary_bytes_preserved=True,H4G3_excluded=False,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
