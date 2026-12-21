"""Actual regular slices and complete support-kernel sanity; no solver."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent
DATA='5a48da42ec436ac14bb770efc9952525c15226211f5f55774f08ff150deb5eca'
GP=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());dep=P.parent/'flag_minimal_live13_middle_ten18'
 assert sha(dep/'data.json')=='ef958372f5c7c78f8abb2e3ee78687cf3d4da003c669570087acd60b621a21c9'
 assert sha(dep/'verify.py')=='7ab057ac7b50fea029ade78fc1ea932c9d854659485ae51b357b3aad25326d8a'
 assert d['selected_plane_counts_00_10_01_11']==[0,5,3,5]
 assert d['block_sizes']=={'S':5,'T':5,'R':3,'J':13}
 assert d['opposite_inside_regular_lower']-5==d['active_intersection_lower']==2
 ranks={(a,b) for a,b in product(range(7,9),repeat=2) if a+b<=8+6}
 assert ranks=={tuple(d['regular_active_full_factor_ranks'])}=={(7,7)}
 Q=d['opposite_input_quotient_basis'];assert Q==[2,4,8,16,32,64,128]
 matrices={}
 for p in d['canonical_x_y_z']:
  matrices[p]=[sum(G.tau(G.matrix(p),G.matrix(a),G.matrix(b))<<j for j,b in enumerate(Q)) for a in Q]
 assert G.rank(matrices[1])==4 and G.rank(matrices[34])==G.rank(matrices[35])==6
 assert [a^b for a,b in zip(matrices[34],matrices[35])]==matrices[1]
 # Use disjoint five-slot S,T and final three-slot R; indicator kernels on both
 #eight-slot active sets could share an R-supported dependence only in7 low cases.
 compatible=[];tests=0
 for c in range(1<<13):
  cr=c>>10;cs=c&31;ct=(c>>5)&31
  for r in range(1,8):
   tests+=1
   if (cs|(cr<<5))==(r<<5) and (ct|(cr<<5))==(r<<5):
    assert c.bit_count()<=3<7;compatible.append((c,r))
 assert compatible==[(r<<10,r) for r in d['nonzero_R_dependency_masks']]
 assert d['full_R3_opposite_ranks']==[3,3] and d['common_R_matrix_rank']==3 and d['five_block_completion_rank_upper']==5
 assert not d['N_required_alternating'] and not d['full_extension_coordinates_fixed']
 out={'status':'MIDDLE10_FULL_R3_OPPOSITE_INDEPENDENCE_N_RANK3_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),
  'regular_active_full_rank_alternatives':1,'binary_indicator_kernel_tests':tests,'R_only_low_indicator_cases':7,
  'actual_quotient_contraction_cells':147,'opposite_R3_column_ranks':[3,3],'common_matrix_N_rank':3,
  'N_alternation_assumed':False,'full_extensions_free':True,'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,'seconds':time.monotonic()-st}
 (P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
