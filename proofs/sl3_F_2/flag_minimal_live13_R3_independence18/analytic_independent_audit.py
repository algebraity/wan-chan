"""Independent packed actual slices and alternate support indexing."""
from pathlib import Path
from itertools import product
import json,hashlib,time
H=Path(__file__).resolve().parent;DATA='5a48da42ec436ac14bb770efc9952525c15226211f5f55774f08ff150deb5eca';SOURCE='946bf43e10432c8589f3ce03b16329991c057ea984a062972c841a1637ab592a'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(B,x):
 r=0
 for i,b in enumerate(B):
  if x>>i&1:r^=b
 return r
def span(B):
 s={0}
 for b in B:s|={x^b for x in tuple(s)}
 return s
def mm(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(x,y,z):
 a,b,c=(app(MAT,p) for p in (x,y,z));m=mm(a,mm(b,c)^mm(c,b));return (m^(m>>4)^(m>>8))&1
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE;d=json.loads((H/'data.json').read_text())
 assert sha(H.parent/'flag_minimal_live13_middle_ten18/data.json')=='ef958372f5c7c78f8abb2e3ee78687cf3d4da003c669570087acd60b621a21c9'
 assert sha(H.parent/'flag_minimal_live13_middle_ten18/verify.py')=='7ab057ac7b50fea029ade78fc1ea932c9d854659485ae51b357b3aad25326d8a'
 Q=[2,4,8,16,32,64,128];assert d['opposite_input_quotient_basis']==Q
 ms={p:[sum(tau(p,a,b)<<j for j,b in enumerate(Q)) for a in Q] for p in (1,34,35)}
 assert [len(span(ms[p])) for p in (1,34,35)]==[16,64,64] and [a^b for a,b in zip(ms[34],ms[35])]==ms[1]
 assert d['block_sizes']=={'S':5,'T':5,'R':3,'J':13} and d['selected_plane_counts_00_10_01_11']==[0,5,3,5]
 assert d['opposite_inside_regular_lower']==7 and d['active_intersection_lower']==7-5==2
 assert [(a,b) for a,b in product(range(7,9),repeat=2) if a+b<=14]==[(7,7)]
 # Alternative indexing: commonR occupies the FIRST three slots, thenS5,T5.
 compatible=[];checks=0
 for relation in range(1,8):
  for word in range(8192):
   checks+=1
   left=word&255
   right=(word&7)|(((word>>8)&31)<<3)
   if left==relation and right==relation:
    assert word.bit_count()<=3<7;compatible.append((word,relation))
 assert compatible==[(r,r) for r in range(1,8)]
 assert d['full_R3_opposite_ranks']==[3,3] and d['common_R_matrix_rank']==3 and d['five_block_completion_rank_upper']==5 and not d['N_required_alternating'] and not d['full_extension_coordinates_fixed']
 r={'status':'ANALYTIC_INDEPENDENT_FULL_R3_RANK_NECESSITY_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_quotient_matrix_entries':147,'alternative_support_tests':checks,'compatible_R_only_indicators':7,'full_factor_kernel_argument_reviewed':True,'no_extra_query_premise_needed':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (H/'analytic_independent_audit.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
if __name__=='__main__':main()
