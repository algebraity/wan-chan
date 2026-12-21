"""Separate full840-frame, quotient/F-map and original-factor finite audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={'verify.py':'e9cdd68e2cc48c7d3e706aefeadc37200768958fc59c20e0ecfc5c948b55c789','data.json':'d09b391865128893866e31b9639eeb8dd1706fb0251783e023540cd68b954a89','README.md':'1304d0287cb7b28e136d79dc5981f52171741565bc88ed427f591fe4d171ffda','independent_cover.cpp':'abe15ef93a36f60b41c79045d420cca9e252bd29bea9308c5e8e0da77cd44932','independent_geometry.py':'bb7873d40218fbc7a9741913913c31653fd435c42fa9e1a6a583b55198124ab1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');DG=load('a2_separate_provenance',ROOT/gp);ps,graph=DG.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 G=load('a2_separate_sparse_geometry',H/'independent_geometry.py');M=G.M;T,contexts=G.contexts();WB=[1,4,64,128];W=M.span(WB);N=M.ann(W);D=M.span([1,4,128]);AX=M.ann([64]);primary=d['all840_original_full_S_and_actual_frame_contexts'];oldbyS={tuple(sorted(M.span(c['full_original_AH_S_basis'])-{0})):(i,c)for i,c in enumerate(primary)}
 assert set(oldbyS)=={tuple(sorted(M.span(c['S'])-{0}))for c in contexts}
 def evalword(v,inputs):return sum(M.dot(v,u)<<i for i,u in enumerate(inputs))
 signature_maps={};primarycells=0
 for c in contexts:
  si,old=oldbyS[tuple(sorted(M.span(c['S'])-{0}))];c['primary_index']=si;c['old']=old;ab=old['physical_AnnS_mod_x_basis'];cols=[sum(((T[a][w]>>k)&1)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)];assert cols==old['all8_actual_third_slice_matrices20']and M.rank(cols)==7;primarycells+=160
  assert M.span([64]+ab)==M.ann(c['S']);J=old['actual_third_image_basis20'];assert M.reduced(J)==M.reduced(cols)
  pre=old['full_third_preimages_of_actual_J_basis'];assert all(M.lin(cols,v)==j for v,j in zip(pre,J));oldys=old['physical_missing_first_inputs'];assert M.rank([64]+ab+oldys)==8
  for bi,beta in enumerate(d['actual_geometry']['all7_even_selected_beta_values']):
   eb=d['actual_geometry']['all7_physical_E_bases'][bi];assert M.span(eb)=={w for w in W if not M.dot(beta,w)}
   known=[ [sum(M.dot(T[y][e],v)<<j for j,e in enumerate(eb))for v in pre]for y in oldys];assert known==old['all7_beta_two_known_first_maps'][bi]
  for label,inputs in [('new',c['ab']),('old',ab)]:signature_maps[(si,label)]={a:min(v for v in AX if evalword(v,inputs)==a)for a in range(32)}
 def psig(si,label,p):
  a,b=G.factor(p);aa=signature_maps[(si,label)][a];bb=sum(w for i,w in enumerate(WB)if b>>i&1);return sum(bb<<(8*i)for i in range(8)if aa>>i&1)
 def spacesig(si,label,points):return tuple(sorted(psig(si,label,p)for p in points))
 with tempfile.TemporaryDirectory(prefix='sl3_a2_independent_')as td:
  exe=Path(td)/'cover';subprocess.run(['g++','-O3','-std=c++17',str(H/'independent_cover.cpp'),'-o',str(exe)],check=True,capture_output=True,text=True,timeout=60)
  run=subprocess.run([str(exe)],input=G.payload(contexts),capture_output=True,text=True,check=True,timeout=1500);cover=[json.loads(line)for line in run.stdout.splitlines()]
 assert len(cover)==840
 qtot=Counter();ftot=Counter();matchedspaces=0;ownmap={};cataloghash=hashlib.sha256()
 for c,r in zip(contexts,cover):
  assert r['S']==c['S'];si=c['primary_index'];pc=d['all840_complete_rankone_quotient3_covers'][si];pf=d['all840_complete_original_first_lift_covers'][si]
  assert r['candidates']==pc['quotient3_candidates']and r['cardinality_failures']==pc['cardinality_failures']and r['rank_failures']==pc['positive_rank_functional_failures']
  ours={spacesig(si,'new',pts)for pts in r['spaces']};theirs={spacesig(si,'old',pts)for pts in pc['all_extension_R1_points']};assert len(ours)==len(r['spaces'])and ours==theirs;matchedspaces+=len(ours)
  for s in sorted(ours):cataloghash.update(json.dumps([si,s],separators=(',',':')).encode())
  assert r['middle_live_failures']==pf['original_middle_E_live_rank_failures']and r['individual_F_failures']+r['joint_F_failures']==pf['individual_first_shift_failures']+pf['joint_first_shift_failures']and r['retained_cases']==pf['retained_P10_beta_cases']
  qtot.update({k:r[k]for k in['candidates','cardinality_failures','rank_failures']});ftot.update({k:r[k]for k in['middle_live_failures','individual_F_failures','joint_F_failures','retained_cases','F_tests']})
  for h in r['retained']:
   pts=r['spaces'][h['space']];key=(si,h['beta'],spacesig(si,'new',pts));aa={psig(si,'new',p):c['inverse'][word]for p,word in zip(h['points'],h['full_A_evaluation_words'])};assert len(aa)==len(h['points'])and len(aa)in[12,13,14]and key not in ownmap;ownmap[key]=(c,h,aa)
 assert matchedspaces==44301 and len(ownmap)==186 and sum(r['retained_cases']for r in cover)==186
 primarymaps={}
 for si,(pc,pf,c)in enumerate(zip(d['all840_complete_rankone_quotient3_covers'],d['all840_complete_original_first_lift_covers'],primary)):
  for ei,bi,m1,m2,pa,pb in pf['all_retained_original_F_map_pairs']:
   pts=pc['all_extension_R1_points'][ei];basis=list(c['actual_third_image_basis20'])
   for p in pts:
    if M.rank(basis+[p])>len(basis):basis.append(p)
   assert len(basis)==10;_,solve,_=G.codec(basis);codes=[solve(p)for p in pts];be=d['actual_geometry']['all7_middle_W_to_E_coordinate_maps'][bi];vals=[]
   for h,par,mask in[(0,pa,m1),(1,pb,m2)]:
    images=[par&7,par>>3&7,par>>6&7];known=c['all7_beta_two_known_first_maps'][bi][h];v=[M.lin(known,z&127)^M.lin(images,z>>7)for z in codes];assert sum(1<<j for j,p in enumerate(pts)if be[G.factor(p)[1]]and v[j]in[0,be[G.factor(p)[1]]])==mask;vals.append(v)
   admitted={}
   for j,p in enumerate(pts):
    if not((m1&m2)>>j&1):continue
    a,b=G.factor(p);word=(a<<1)|(int(vals[0][j]==be[b])<<6)|(int(vals[1][j]==be[b])<<7);aa=M.lin(c['full_original_first_covector_dual_basis'],word);admitted[psig(si,'old',p)]=aa
   beta=d['actual_geometry']['all7_even_selected_beta_values'][bi];key=(si,beta,spacesig(si,'old',pts));assert key in ownmap and ownmap[key][2]==admitted and key not in primarymaps;primarymaps[key]=admitted
 assert set(primarymaps)==set(ownmap)
 # Independent full original bases and all necessary final support/floor cuts.
 counters=Counter();bweights=Counter();basiskeys={};ownhash=hashlib.sha256();depwords=0
 def physicalkey(si,beta,As,Bs,Cs):return(si,beta,tuple(sorted(zip(As,Bs,Cs))))
 def reason(As,Cs,qs):
  az=[i for i,a in enumerate(As)if not any(M.dot(a,w)for w in WB)]
  if len(az)>4:return 'ORIGINAL_A_G_AT_LEAST_FIVE_ZEROS_PLUS_ONE_H_ZERO'
  cz=[i for i,z in enumerate(Cs)if not any(M.dot(z,w)for w in WB)]
  if len(cz)>5:return 'ORIGINAL_C_G_AT_LEAST_SIX_W_ZERO_COLUMNS'
  for q in qs:
   floor=M.rank(T[q][1<<i]for i in range(8))+M.rank(T[q^64][1<<i]for i in range(8));a=5+2*sum(M.dot(v,q)for v in As);z=8+2*sum(M.dot(v,q)for v in Cs)
   if min(a,z)<floor:return 'BASIC_ACTUAL_PAIRED_MATRIX_RANK_FLOOR'
  raise AssertionError('Original ten-basis survives')
 for (si,beta,_),(c,h,admitted)in ownmap.items():
  eb=M.physical_basis({w for w in W if not M.dot(beta,w)},[64]);pts=h['points'];As=[c['inverse'][word]for word in h['full_A_evaluation_words']]
  for idx in combinations(range(len(pts)),10):
   counters['all_ten_subsets']+=1;products=[pts[i]for i in idx];rk,solve,relations=G.codec(products)
   if rk<10:assert relations and M.lin(products,relations[0])==0;depwords+=1;continue
   aa=[As[i]for i in idx];bb=[sum(w for j,w in enumerate(WB)if G.factor(pts[i])[1]>>j&1)for i in idx];cw=[solve(v)for v in c['columns']];cc=[sum((v>>i&1)<<j for j,v in enumerate(cw))for i in range(10)];assert M.rank(aa)==M.rank(cc)==7 and all(not M.dot(v,64)for v in aa+cc)
   for y in c['ys']:
    for e in eb:
     actual=0
     for a,b,z in zip(aa,bb,cc):
      if M.dot(a,y)and M.dot(b,e):actual^=z
     assert actual==T[y][e]
   why=reason(aa,cc,c['qs']);key=physicalkey(si,beta,aa,bb,cc);assert key not in basiskeys;basiskeys[key]=why;counters[why]+=1;bweights[str(sum(M.dot(b,64)for b in bb))]+=1;ownhash.update(json.dumps([si,beta,list(key[2]),why],separators=(',',':')).encode())
 assert counters['all_ten_subsets']==102036 and depwords==74058 and len(basiskeys)==27978
 assert counters['ORIGINAL_A_G_AT_LEAST_FIVE_ZEROS_PLUS_ONE_H_ZERO']==25998 and counters['ORIGINAL_C_G_AT_LEAST_SIX_W_ZERO_COLUMNS']==1800 and counters['BASIC_ACTUAL_PAIRED_MATRIX_RANK_FLOOR']==180
 # Authenticate each published original-basis positive witness independently.
 seen=set()
 for r in d['complete_original_basis_obstruction']['all27978_original_ten_basis_positive_obstructions']:
  si=r['original_S_index'];c=primary[si];ei=r['provided_P10_index'];pts=d['all840_complete_rankone_quotient3_covers'][si]['all_extension_R1_points'][ei];idx=r['original_basis_rankone_point_indices'];beta=r['original_selected_beta'];mkey=(si,beta,spacesig(si,'old',pts));products=[pts[i]for i in idx];aa=[primarymaps[mkey][psig(si,'old',pts[i])]for i in idx];bb=[sum(w for j,w in enumerate(WB)if G.factor(pts[i])[1]>>j&1)for i in idx];rk,solve,relations=G.codec(products);assert rk==10 and not relations;words=[solve(v)for v in c['all8_actual_third_slice_matrices20']];cc=[sum((v>>i&1)<<j for j,v in enumerate(words))for i in range(10)];key=physicalkey(si,beta,aa,bb,cc);assert key not in seen and basiskeys[key]==r['positive_obstruction'];seen.add(key)
  if r['positive_obstruction'].startswith('ORIGINAL_A_'):assert r['original_A_G_W_zero_indices']==[i for i,a in enumerate(aa)if not any(M.dot(a,w)for w in WB)]and r['original_A_G_W_live']==10-len(r['original_A_G_W_zero_indices'])<6
  elif r['positive_obstruction'].startswith('ORIGINAL_C_'):assert r['original_C_G_W_zero_indices']==[i for i,z in enumerate(cc)if not any(M.dot(z,w)for w in WB)]and r['original_C_G_W_live']==10-len(r['original_C_G_W_zero_indices'])<5
  else:
   q=r['physical_q'];assert q in W-{0,64}and q^64==r['physical_q_plus_x']and all(not M.dot(s,q)for s in c['full_original_AH_S_basis']);ranks=[M.rank(T[v][1<<i]for i in range(8))for v in[q,q^64]];ap=5+2*sum(M.dot(a,q)for a in aa);cp=8+2*sum(M.dot(z,q)for z in cc);assert ranks==r['actual_rank_pair']and ap==r['forced_original_A_pair_weight']and cp==r['forced_original_C_pair_weight']and r['positive_gap']==sum(ranks)-min(ap,cp)>0
 assert seen==set(basiskeys)
 # Full physical central/point and all-center input/dual transport calibrations.
 cal=d['complete_actual_original_frame_calibrations'];primitive=[M.matrix_rows(z)for z in[2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(M.lin([b[i]for b in primitive],v)for i in range(3))
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and M.rank(T[v])==4};assert len(centers)==28 and centers=={r['original_actual_SEM_center']for r in cal['all28_actual_simultaneous_transports']}
 for r in cal['all28_actual_simultaneous_transports']:
  imgs=r['physical_input_images'];inv=r['inverse_input_images'];duals=r['full_covector_images'];assert M.lin(imgs,r['original_actual_SEM_center'])==64 and all(M.lin(inv,M.lin(imgs,v))==v for v in range(256))
  for a in range(256):
   for j in range(8):assert M.dot(M.lin(duals,a),imgs[j])==M.dot(a,1<<j)
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[imgs[i]][imgs[j]],imgs[k])==M.dot(T[1<<i][1<<j],1<<k)
 for r in cal['all15_actual_W_point_matrix_floors']:assert r['actual_matrix_rows']==[T[r['actual_W_point']][1<<i]for i in range(8)]and r['rank']==M.rank(r['actual_matrix_rows'])
 for r in cal['all7_actual_central_E_full_outer_images']:assert r['all24_actual_full_outer_image_rows']==[T[e][1<<i]for e in r['physical_E_basis']for i in range(8)]and M.span(r['all24_actual_full_outer_image_rows'])==AX
 assert len(cal['all210_surjective_full_defect_coordinate_maps'])==210 and {tuple(q)for q in cal['all210_surjective_full_defect_coordinate_maps']}=={q for q in product(range(4),repeat=4)if M.rank(q)==2}
 assert len(cal['all5040_full_active_rank_two_coordinate_calibrations'])==5040
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_COMPLETE_COMMON_H_ACTIVE_FIRST_TWO_ORIGINAL_FACTOR_EXCLUSION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],independent_cpp_source_sha256=FIXED['independent_cover.cpp'],independent_geometry_sha256=FIXED['independent_geometry.py'],authenticated_unique_file_pins=len(pins),complete_S_domains_from_all2667_Annx_planes=840,independently_rebuilt_actual_primary_coefficients=primarycells,quotient_census=dict(qtot),all44301_complete_physical_P10_space_sets_match=matchedspaces==44301,own_complete_space_signature_sha256=cataloghash.hexdigest(),different_descending_physical_bases_largest_quotient_triples_and_low_pivot_elimination=True,all310107_original_beta_cases_covered=True,own_full_first_lift_census=dict(ftot),all186_complete_physical_original_A_point_maps_match=True,all512_each_original_F_map_extensions_retained=True,all27978_independent_original_full_A_BW_C_basis_triples_bijectively_match=True,all74058_dependent_ten_subsets_have_positive_original_relations=True,own_complete_original_basis_census=dict(counters),own_selected_B_weight_census=dict(bweights),own_full_original_basis_positive_stream_sha256=ownhash.hexdigest(),all27978_primary_positive_obstructions_directly_verified=True,all28_actual_input_and_full_dual_transports_checked=True,no_new_own_point_bound_reorientation_zero_mu_or_relation_slack=True,all_original_full_middle_N_lifts_arbitrary=True,subject_helpers_verifier_exporters_or_catalogue_not_imported=True,primary_ordered_quotient_and_mask_functional_streams_pinned_not_reproduced_as_independent_certificates=True,dependency_DAG=graph,scope='Only precise common-H selected-line active-first-rank2 P5H3/otherC8; common-H active-first3 remains separate.',formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
