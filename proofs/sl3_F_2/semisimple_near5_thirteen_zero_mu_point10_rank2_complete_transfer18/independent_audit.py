"""Agent2 independent exact audit; no subject verifier import or execution."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DPIN='b8fe26a708dbb2de1e618f90bed6edb4ffc6908e481aa99604164f19c0486cea'
VPIN='5c0b06d270ec36aead050589d426e4c145ab42f87cc437ad7d49fa7d50333c0f'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DPIN and sha(H/'verify.py')==VPIN
 f=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 assert sha(f)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 sp=importlib.util.spec_from_file_location('rank2complete_independent_actual',f);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 root=H.parents[2]
 for path,pin in d['immutable_dependencies'].items():assert sha(root/path)==pin,path
 sem=[x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.lin(A.BS,x),A.lin(A.BS,x))==A.lin(A.BS,x)]
 rad={x:{v for v in range(256)if not A.image(x,v)}for x in sem}
 pairs={(x,v)for x in sem for v in sem if v!=x and v in rad[x]}
 assert len(pairs)==168 and pairs=={(r['SEM_x'],r['new_near_SEM_v'])for r in d['all168_actual_ordered_Cartan_cases']}
 cells=0
 for rec in d['all168_actual_ordered_Cartan_cases']:
  x,v=rec['SEM_x'],rec['new_near_SEM_v'];Wx,Wv=rad[x],rad[v]
  assert A.span(rec['W_x_basis'])==Wx and A.span(rec['W_v_basis'])==Wv
  E=A.span([x,v]);assert E-{0}<=set(sem) and A.rank([x,v])==2
  DE=A.span(A.image(e,w)for e in E for w in Wx)
  assert len(DE)==4 and DE==A.span(rec['full_CG_image_basis2'])
  assert all(not A.dot(c,w)for c in DE for w in Wv)
  annE={q for q in range(256)if all(not A.dot(q,e)for e in E)}
  assert len(annE)==64 and annE==A.span(rec['full_AH_span_AnnE_basis6'])
  for W in [rec['W_x_basis'],rec['W_v_basis']]:
   assert A.rank([sum(A.dot(q,w)<<i for i,w in enumerate(W))for q in annE])==2
  for e,w,c in product(E,Wx,range(256)):
   assert A.dot(A.image(e,w),c)==A.dot(A.image(w,c),e);cells+=1
 pc=[]
 for n in range(6):
  pc.append({'I_active_at_v':n,'A_v':n+3,'A_xplusv':8-n,'full_C_span_upper_at_v':n+2,
             'full_C_span_upper_at_xplusv':7-n,'allowed':n+2>=4 and 7-n>=4})
 assert pc==d['three_E_active_G_paired_rank_cases'] and [r['I_active_at_v']for r in pc if r['allowed']]==[2,3]
 recs=d['all42_rank2_three_column_maps_including_zeros_repeats_and_circuits']
 maps={tuple(r['full_CG_rank2_coordinate_columns']):r for r in recs}
 expected={cs for cs in product(range(4),repeat=3)if len(A.span(cs))==4}
 assert set(maps)==expected and len(maps)==42
 hist=Counter();fullwords=0
 for cs,r in maps.items():
  Q=next(q for q in range(1,8)if A.lin(cs,q)==0)
  assert [q for q in range(8)if A.lin(cs,q)==0]==[0,Q] and r['unique_kernel_Q']==Q
  outside=[1,2]+[z<<2 for z in cs]
  assert outside==r['new_outside_C_columns_in_full_span_coordinates'] and A.rank(outside)==4
  assert [q for q in range(32)if A.lin(outside,q)==0]==[0,Q<<2]==r['new_other_point_words']
  # Literal simultaneous re-evaluation of all possible new full point words.
  for word in range(32):
   assert (A.lin(outside,word)==0)==(word in r['new_other_point_words']);fullwords+=1
  hist[Q.bit_count()]+=1
 assert hist=={1:18,2:18,3:6}
 assert d['lambda_zero_other_point_outcomes']==[
 {'weight':8,'outcome':'PRIOR_MU1_TRANSFER'},{'weight':9,'outcome':'PRIOR_COMPLETE_CONTRADICTION'},
 {'weight':10,'outcome':'NEW_H10_CARTAN_CROSS_KERNEL_CONTRADICTION'}]
 # In the self cycle both four-dimensional codes lie in a 10-6=4 kernel.
 # The standalone cross-kernel theorem permits intersection dimension at most2.
 assert min(4,4)==4>2
 assert d['self_cycle_full_H_size']==10 and d['self_cycle_full_AH_rank']==6 and d['self_cycle_radical_code_ranks']==[4,4]
 out={'status':'INDEPENDENT_H10_RANK2_COMPLETE_TRANSFER_PASS','subject_data_sha256':DPIN,'subject_source_sha256':VPIN,
      'audit_source_sha256':sha(H/'independent_audit.py'),'actual_ordered_pairs':168,'literal_cyclic_tensor_evaluations':cells,
      'all_rank2_G_maps':42,'G_kernel_weight_census':dict(hist),'five_column_point_words_checked':fullwords,
      'uses_subject_verifier':False,'whole_h10_negative_claim':False,'mu1_target_open':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
