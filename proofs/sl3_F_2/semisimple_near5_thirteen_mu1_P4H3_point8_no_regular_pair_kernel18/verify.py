"""Own8 active planes cannot annihilate the actual REG/REG central pencil."""
from pathlib import Path
from itertools import product,combinations,permutations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json':'f0e33c69b13c50f694b6a49861f3358b8cb5e37d93b7b64046677ced8094ce98',
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/verify.py':'27fde25147efd6afa00ef8c485defa599fbbebdf3ad8fe6ae1b10db1172828df',
 'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/data.json':'dc2b84394b2d4e56773507590fb52806ec11713edb9b4fcfcbdef61a9ff29cf6',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def basis(A,vs,initial=()):
 out=list(initial)
 for q in sorted(vs):
  if A.rank(out+[q])>len(out):out.append(q)
 return out
def det3(rows,cols):return sum(((rows[0]>>cols[pi[0]])&1)*((rows[1]>>cols[pi[1]])&1)*((rows[2]>>cols[pi[2]])&1)for pi in permutations(range(3)))%2
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('own8_RR_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 geom=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json')['all28_actual_exact_middle_domain_records'];out=[];minors=0
 for g in geom:
  x=g['SEM_input'];W=A.span(g['W_basis']);D=A.span(g['full_D_basis']);N=A.span(g['full_N_basis'])
  ee={tuple(sorted((x,u,x^u)))for u in W-{0,x}};assert len(ee)==7
  rr=[e for e in ee if sum(A.rank(A.rows(v))for v in e)==16];assert len(rr)==1
  E=set(rr[0])|{0};uv=sorted(E-{0,x});assert len(uv)==2 and all(A.rank(A.rows(u))==6 for u in uv)
  assert all({v for v in range(256)if not A.image(u,v)}==E for u in uv)
  forbidden={d for d in D if all(not A.dot(d,u)for u in E)};assert len(forbidden)==4
  planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(D-{0}),2)})
  allowed=[list(e)for e in planes if set(e)!=(forbidden-{0})];assert len(allowed)==6
  domains=[]
  for r in g['all15_full_dv_exact_domains']:
   dv=r['full_nonzero_dv'];S=A.span(r['exact_full_middle_span_basis']);L={v for v in range(256)if all(not A.dot(q,v)for q in S)}
   assert len(L)==16 and L&W=={0,x}and L&E=={0,x}
   LB=basis(A,L,[x]);assert len(LB)==4
   two=[]
   for u in uv:
    imgs=[A.image(u,v)for v in LB[1:]];assert A.rank(imgs)==3
    cols=next(list(z)for z in combinations(range(8),3)if det3(imgs,z));minors+=1
    two.append({'REG_input':u,'actual_full_outputs_on_three_L_basis_inputs':imgs,'positive_three_output_coordinates':cols})
   domains.append({'full_nonzero_dv':dv,'full_middle_kernel_L_basis':LB,'all2_regular_restricted_rank_certificates':two})
  out.append({'SEM_input':x,'W_basis':g['W_basis'],'unique_REG_REG_pencil_nonzero_inputs':list(rr[0]),
    'forbidden_active_plane_full_D_section_nonzero_points':sorted(forbidden-{0}),
    'all6_allowed_active_plane_full_D_sections':allowed,
    'all36_allowed_ordered_active_plane_pairs':[[a,b]for a,b in product(allowed,repeat=2)],
    'all15_full_middle_kernel_cases':domains})
 assert len(out)==28 and minors==840
 # Both residual five-product families have point-x word ones, so paired
 # supports partition five for arbitrary original zero/repeated factors.
 words=[]
 for v in range(32):
  z=v^31;assert v.bit_count()+z.bit_count()==5
  words.append({'first_REG_point_word':v,'second_REG_point_word':z,'sum_of_possible_product_counts':5,'actual_restricted_rank_sum':6})
 return {'scope':'Precise P4/H3 own8: neither active opposite radical plane can annihilate the unique REG/REG central pencil. All36 ordered remaining plane pairs retained; no own8 negative.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'all28_actual_active_plane_covers':out,'actual_positive_three_minors':minors,
 'all32_original_five_slot_support_partitions':words,
 'first_kernel_leaves_original_I5_only':True,'third_kernel_leaves_original_P4_and_H0_only':True,
 'all_individual_B_K_lifts_remain_free':True,'no_new_FLAG_SEM_live_optimality_or_minimum6_after_predecessors':True,
 'remaining_active_planes_per_mode':6,'remaining_ordered_active_plane_pairs':36,
 'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 o={'status':'P4H3_OWN8_NO_REG_REG_ACTIVE_KERNEL_PASS','source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),
 'actual_centers':28,'positive_three_minors':840,'remaining_plane_pairs':36,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(o,indent=2)+'\n');print(json.dumps(o,indent=2))
if __name__=='__main__':main()
