"""Complete original full c,d affine lifts at a nonzero P G-middle kernel."""
from pathlib import Path
from itertools import permutations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
BD='d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032';BS='33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s|={v^w for w in tuple(s)}
 return bs
def compute():
 bp=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18';hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py'
 pins={str((bp/'data.json').relative_to(ROOT)):BD,str((bp/'verify.py').relative_to(ROOT)):BS,str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('cd_lifts_graph',gp);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('cd_lifts_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
 d=read(bp/'data.json');lv={tuple(r['original_C_L_plane_basis']):[v for v in r['all30_actual_v_necessary_equations']if v['reason']=='passes_original_P_W_necessary_equation']for r in d['all35_original_C_L_planes_and1050_actual_v_witnesses']}
 nz=[];zz=[];census=Counter();cells=0;pairs=0
 for sr in d['all980_physical_AH_S_spaces']:
  L=span(sr['original_C_L_plane_basis']);S=span(sr['full_original_AH_S_basis']);ab=sr['literal_AnnS_basis'];al={v for v in range(256)if all(not dot(v,l)for l in L)};cb=basis(al)
  assert len(ab)==5 and len(cb)==6
  for vr in lv[tuple(sr['original_C_L_plane_basis'])]:
   v=vr['v'];k=vr['actual_Mx_v'];rows=[sum(A.tr(a,v,b)<<j for j,b in enumerate(cb))for a in ab];r=len(basis(span(rows)))
   rec=dict(original_C_L_plane_basis=sr['original_C_L_plane_basis'],full_original_AH_S_basis=sr['full_original_AH_S_basis'],common_full_G_middle_kernel_v=v,actual_k_Mx_v=k,literal_AnnS_basis=ab,literal_AnnL_basis=cb,actual_full_rectangle_rows=rows)
   if not vr['quotient_k_mod_L']:
    assert r==0;rec.update(zero_P_word=True,full_c_and_d_not_restricted_by_this_rectangle=True);zz.append(rec);continue
   assert r==2 and k not in S and k not in L
   a0=next(a for a in sorted(span(ab))if dot(k,a));b0=next(b for b in sorted(al)if dot(k,b));t0=A.tr(a0,v,b0)
   c0=im(a0,v)^k;d0=im(v,b0)^(k if t0 else 0)
   gens=[k|(k<<8)]+basis(L)+[s<<8 for s in basis(S)];affine=sorted((c0|(d0<<8))^z for z in span(gens));assert len(affine)==64
   nullc=v in al;nulld=v in span(ab)
   for pair in affine:
    c,dd=pair&255,pair>>8;assert dot(c,64)==dot(dd,64)==1
    for i,a in enumerate(ab):
     row=sum((dot(dd,a)*dot(k,b)^dot(k,a)*dot(c,b)^dot(k,a)*dot(k,b))<<j for j,b in enumerate(cb));assert row==rows[i];cells+=6
    if nullc:assert not dot(c,v)
    if nulld:assert not dot(dd,v)
    assert all(not dot(c^dd^k,a)for a in ab)
    pairs+=1
   # A full pair is a solution iff it differs by exactly the six recorded homogeneous generators.
   assert len(span(gens))==64 and all(((z&255)in L and (z>>8)in S)or(((z&255)^k)in L and ((z>>8)^k)in S)for z in span(gens))
   rec.update(actual_rank2_rectangle=True,positive_k_first_pivot=a0,positive_k_third_pivot=b0,actual_pivot_bit=t0,full_original_c0=c0,full_original_d0=d0,all_full_pair_affine_generators_packed_c_low_d_high=gens,full_pair_family_size=64,v_annihilates_original_L=nullc,v_annihilates_original_S=nulld,all_full_c_at_v_zero_if_v_annL=True,all_full_d_at_v_zero_if_v_annS=True)
   nz.append(rec);census[str(int(nullc))+'_'+str(int(nulld))]+=1
 assert len(nz)==6048 and len(zz)==336 and pairs==6048*64 and cells==6048*64*30
 relabels=[]
 for p2,p3,p4 in permutations([2,3,4]):
  word=(1<<p2)|(1<<p4);relabels.append(dict(original_B_P_v_active_word18=word,new_P2_original_slot=p2,new_P3_original_slot=p3,new_P4_original_slot=p4,new_P_middle_word=[1,0,1],full_c_is_original_C_slot=p4,full_d_is_original_A_slot=p4))
 assert len(relabels)==6
 return dict(scope='Exact full original c,d affine families after an original active-P-slot relabelling at nonzero-k commonGmiddle kernel in precise point8 P3H5 active(2,2); zero-k not restricted, no branch negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all6_original_P_relabellings=relabels,all6048_nonzero_k_full_original_lift_contexts=nz,all336_zero_k_contexts_with_no_cd_restriction=zz,full_affine_pair_consequence_census=dict(census),full_original_pairs_checked=pairs,literal_full_rectangle_coefficient_checks=cells,
  same_original_c_d_and_coupled_epsilon_used_throughout_each_context=True,all_free_full_L_and_S_lifts_retained=True,affine_family_complete_by_rank2_rectangle_identity_in_README=True,
  actual_simultaneous_transports_inherited_from_matched_original_form=True,full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_FULL_ORIGINAL_CD_LIFT_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),nonzero_k_contexts=6048,zero_k_contexts_unrestricted=336,full_original_affine_pairs=387072,literal_rectangle_coefficients=11612160,seconds=time.monotonic()-st,branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
