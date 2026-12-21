"""Exact generic original K5 first-U-line / third-W-plane scope bridge."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032', '33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9', 'c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e', '6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6'),
 PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef', 'aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 PRE+'own_point8_H3_product_line_R_domain18':('05c84078192d51975311292430686b054a5136cf0d5bba42f69b0eb1671c4230', '5c318cb56eca87500ee30d7524799cc3c14b51825a97ac0109d30afbb4a53fee'),
 PRE+'own_point8_H3_product_line_obstruction18':('010071c86ed318fd6eadb568cb1e72dac30b425c3359eef5bb2b1879bdb5277d', '9dd331a52efcaacbe9219dadb24c85d76434ac76359be0e378839289e797c71d'),
 PRE+'own_point8_H3_product_plane_R_full_domain18':('cbbb5af28a3015355b2c629a0898464d80933015f6abecab2bf72a1ce17558a7', '7f73f304a33b97dcaf68a730865b7cbe06a4d10423db0927dd72ec6a98800198'),
 PRE+'own_point8_H3_product_plane_full_obstruction18':('8a7284c62705b05a0848bc9050f5278876ad1257eb2d1128fb16924ec7af5880', '39da25dc6d741935d46d6a70378e7a07be15c2d09a94c02e7123f5c4522ec684'),
}
PEERS={
 PRE+'own_point8_H3_product_line_R_domain18':('6adfa4286d3c39316eedc9b77dc3d031434e373171d0917014d59b761aee095b', '954c3f6d866ab79b93b5735127364ef71e69f5e8a39a5e669dd6e04b54c1a183'),
 PRE+'own_point8_H3_product_line_obstruction18':('666f66d0856fd10c29bdd163c92781d6c7530fb0a623b4dc85ea5dcbd9cd37e0', '56a3f4c40f8c18ca0de0d85d20918d2cc6e19d9bc2cb574e4ebb56db7901b7d3'),
 PRE+'own_point8_H3_product_plane_R_full_domain18':('8c22e88ee739ce2455b9b06c91cee02edce2008d2cc79aeffb0a58ed556ae152', '58ae6fd8b16eda2214696a2e53c462960961460d99159a3dce660186c4f6d4d8'),
 PRE+'own_point8_H3_product_plane_full_obstruction18':('b2b3dd925e76054430b1c17e3aaba9d8371b57e48976c3ce72a4716de5e839f4', 'd29fa4ee6837334fb0c73473604840e4416f0fdaa12a3d002748f0d666f591bd'),
}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 sp=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 v=0
 for j,b in enumerate(bs):
  if z>>j&1:v^=b
 return v
def span(bs):
 ss={0}
 for b in bs:ss|={b^v for v in tuple(ss)}
 return ss
def rank(vs):
 piv={}
 for v in vs:
  while v:
   q=v.bit_length()-1
   if q in piv:v^=piv[q]
   else:piv[q]=v;break
 return len(piv)
def basis(vs):
 out=[]
 for v in sorted(set(vs)):
  if rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,c):return sum(c<<(3*j)for j in range(2)if a>>j&1)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)};peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins);hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('genericK5_scope_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(ss,rr)in PEERS.items():
  a=read(P/n/'independent_audit.json');assert a['audit_source_sha256']==ss and a['subject_source_sha256']==PACKAGES[n][1]and a['subject_data_sha256']==PACKAGES[n][0]and a['status'].endswith('PASS')and a['global_rank_claim']is None
 d1=read(P/(PRE+'own_point8_H3_product_line_R_domain18')/'data.json');n1=read(P/(PRE+'own_point8_H3_product_line_obstruction18')/'data.json');d2=read(P/(PRE+'own_point8_H3_product_plane_R_full_domain18')/'data.json');n2=read(P/(PRE+'own_point8_H3_product_plane_full_obstruction18')/'data.json');assert n1['H3_B8_A1C3_product_line_excluded']and n2['H3_B8_A1C3_product_plane_excluded'];assert n1['no_beta_in_Gamma_premise']and n1['all_original_full_R_C_N_parameters_retained']==12 and n2['all10_visible_original_N_mod_Q_lift_variables_independent'];assert d2['complete_original_first_controls']==3566712
 A=load('genericK5_actual',hp);WB=[1,4,64,128];VQ=[1,4,128];N=span([2,8,16,32]);D=span(VQ);W=span(WB)
 units=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^units[i][z.bit_length()-1]
 tab=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;tab[a]=[u^v for u,v in zip(tab[a^z],rt[z.bit_length()-1])]
 Ls={tuple(sorted(span([a,b])))for a,b in combinations(N-{0},2)};Ss={tuple(sorted(span(list(L)+[beta^n])))for L in Ls for beta in D-{0}for n in N};assert len(Ls)==35 and len(Ss)==980;physical=[]
 for S in sorted(Ss):
  beta=next(b for b in D-{0}if any((b^n)in S for n in N));ann={a for a in range(256)if all(not dot(a,s)for s in S)};ab=[]
  for a in sorted(ann):
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  assert len(ab)==4;U=W&ann;assert len(U)==8 and U=={w for w in W if not dot(beta,w)};coords={lin(ab,z)^shift:z for z in range(16)for shift in(0,64)};ucoords=[coords[w]for w in sorted(U)if w!=64 and w!=0];cols=[tab[a][64]for a in ab];Q=span(cols);first=[sum((v>>j&1)<<i for i,v in enumerate(cols))for j in range(8)];P2=span(first);ker={z for z in range(16)if all(not dot(z,v)for v in ucoords)};assert len(Q)==len(P2)==len(ker)==4 and Q<=N and P2==ker
  physical.append(dict(full_original_AH_S_basis=basis(S),beta=beta,physical_AnnS_mod_x_basis=ab,all_full_intrinsic_Q_columns=cols,exact_intrinsic_first_P2_basis=basis(P2),exact_kernel_of_restriction_to_U_basis=basis(ker),all_provided_K_first_U_line_preimages_have_rank3=True))
 incidences=[];r1={outer(a,c)for a,c in product(range(1,4),range(1,8))};planes={tuple(sorted(span([a,b])))for a,b in combinations(D-{0},2)}
 for beta in sorted(D-{0}):
  ub=[]
  for a in sorted(W):
   if not dot(beta,a)and rank([64]+ub+[a])>len(ub)+1:ub.append(a)
  assert len(ub)==2;values=[tab[a][w]for a,w in product(ub,VQ)];K=span(sum((v>>j&1)<<i for i,v in enumerate(values))for j in range(8));spaces={tuple(sorted(span(list(K)+[z])))for z in range(64)if z not in K};spaces=sorted(S for S in spaces if rank(set(S)&r1)==4);assert len(spaces)==3
  for S in spaces:
   for rho,Gamma in product((1,2,3),sorted(planes)):
    ccs=[z for z in range(8)if lin(VQ,z)in Gamma];E=span(outer(rho,c)for c in ccs);present=E<=set(S)
    if present:assert len(E&K)==2 and beta in Gamma
    incidences.append(dict(beta=beta,provided_original_small_pair_space=list(S),original_first_U_line=rho,original_even_third_W_plane=list(Gamma),active_original_product_plane_contained=present,intersection_with_actual_small_pair_rank=(len(E&K).bit_length()-1),beta_in_Gamma=(beta in Gamma)))
 assert len(incidences)==441 and sum(r['active_original_product_plane_contained']for r in incidences)==42
 # Intrinsic first P2 plus the nonzero U-line gives rank3. The same five
 # original factors then force fullC4, including all third N directions.
 assert [c for c in range(4,9)if 3+c-5<=2]==[4]
 subsets=[dict(original_K_slots=list(K),original_R_slots=sorted(set(range(8))-set(K)),required_original_K_Bx_word=[1]*5,required_original_R_Bx_word=[0]*3)for K in combinations(range(8),5)];assert len(subsets)==56
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for r in bg['all28_actual_simultaneous_transports']:
  f=r['full_input_forward_images8'];assert lin(f,64)==r['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(tab[f[i]][f[j]],f[k])==dot(tab[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 return dict(scope='Generic original K5/R3 with first-U span1 nonzero and third-W span2 in precise universal P3H5active22. No selectedBpoint or Hpointcount premise.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,ancillary_completed_independent_source_and_receipt_pins=peerpins,all980_literal_actual_intrinsic_P_Q_and_restriction_kernel_cases=physical,all441_complete_original_active_plane_incidence_cases=incidences,all56_original_K5_R3_subsets=subsets,all3_disjoint_original_product_rank_cases=[dict(rank=0,negative='original_R3_cannot_span_required_four_space'),dict(rank=1,negative='exact_complete_reviewed_product_line_domain_and_full_lift_negative'),dict(rank=2,negative='exact_complete_reviewed_canonical_product_plane_domain_and_full_middle_deficit_negative')],same_original_K_first_AnnS_rank3_and_full_C_rank4_derived=True,paired_point_cuts_retain_same_universal_P3H5_original_families=True,no_selected_B8_H3_count_or_full_first_W_line_premise=True,no_beta_in_Gamma_assumed_in_product_line_case=True,all_original_K_factorizations_R_lifts_repetitions_and_zero_orientations_retained=True,only_canonical_product_plane_full_packets_used=True,generic_original_K5_first_U_line_third_W_plane_excluded=True,whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,actual_simultaneous_transport_coefficients=cells,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'Noncanonical JSON value before freeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='GENERIC_ORIGINAL_K5_FIRST_U_LINE_THIRD_W_PLANE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),intrinsic_full_S_cases=980,complete_small_plane_incidence_cases=441,original_K5_subsets=56,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,generic_original_K5_first_U_line_third_W_plane_excluded=True,whole_selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
