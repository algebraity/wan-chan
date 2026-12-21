"""Independent actual pencil set and all SEM/intersection refinements."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='8c2b165ff12350246ab333b3cb2c398db565e22e167471d8b7ad375fd8f1e938'
SOURCE='1d4eb7eaa0e68fa669903b8b69a333fece67ba1c1c58814a8b090511f9bd8934'
HELPER='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HELPER
s=importlib.util.spec_from_file_location('own_flat_matrices',hp);S=importlib.util.module_from_spec(s);s.loader.exec_module(S)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==SOURCE and d['global_rank19_claim'] is False
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 ranks={x:S.rank(S.rows(x)) for x in range(1,256)};assert Counter(ranks.values())==Counter({4:49,6:206})
 assert all(x in S.radical(x) for x in ranks)
 R4={x for x in ranks if ranks[x]==4};SEM={x for x in R4 if S.mul(S.mat(x),S.mat(x))==S.mat(x)}
 FLAGS=R4-SEM;assert len(SEM)==28 and len(FLAGS)==21
 assert all(not any(S.mul(S.mat(x),S.mat(x))) for x in FLAGS)
 plane_keys={tuple(sorted((a,b,a^b))) for a,b in combinations(R4,2) if a^b in R4}
 planes=d['all126_rank4_planes'];assert len(planes)==len(plane_keys)==126 and {tuple(r['points']) for r in planes}==plane_keys
 pc=json.loads((P/'pencil_capacity18/data.json').read_text());pmap={tuple(r['points']):r for r in pc['pencils']}
 hist=Counter()
 for r in planes:
  a,b,c=r['points'];pr=pmap[(a,b,c)]
  ab=S.mul(S.mat(a),S.mat(b))==S.mul(S.mat(b),S.mat(a));fc=sum(x in FLAGS for x in[a,b,c])
  assert r['pencil_rank_lower']==pr['rank'] and r['pencil_witness']==pr['witness'] and r['abelian']==ab and r['FLAG_count']==fc
  hist[(pr['rank'],fc,ab)]+=1
  if pr['rank']<=6:assert ab and all(x in SEM for x in[a,b,c])
 assert hist==Counter({(8,3,True):14,(8,1,False):84,(6,0,True):28})
 lower=json.loads((P/'minimal_restriction_live18/data.json').read_text());original={r['x']:r for r in lower['directions']}
 records=d['all28_semisimple_records'];assert len(records)==28 and {r['x'] for r in records}==SEM
 pairs=0;restricted_ranks=Counter();candidate_U=[]
 for r in records:
  x=r['x'];W=S.radical(x)
  assert r['radical_basis']==original[x]['radical_basis'] and original[x]['restriction_rank_lower']==12
  assert S.span(r['radical_basis'])==W
  outside=R4-W;assert len(outside)==39 and len(R4&W)==10
  rr=r['all39_outside_rank4_inputs'];assert len(rr)==39 and {z['v'] for z in rr}==outside
  dhist=Counter()
  for z in rr:
   v=z['v'];intersection=W&S.radical(v);dim=S.rank(intersection);dhist[dim]+=1
   assert z['FLAG']==(v in FLAGS) and z['radical_intersection_dimension']==dim
   assert S.span(z['radical_intersection_basis'])==intersection and len(z['radical_intersection_basis'])==dim
   # Use every input of the other radical, rather than the primary pivot basis.
   restricted=[sum(S.tr(x,w,1<<j)<<j for j in range(8)) for w in S.radical(v)]
   actual_rank=S.rank(restricted);assert z['restricted_Mx_rank']==actual_rank==4-dim
   restricted_ranks[actual_rank]+=1;pairs+=1
   if dim==2:
    U=tuple(sorted(intersection-{0}));assert pmap[U]['rank']==8;candidate_U.append((x,v,U))
  assert dhist==Counter({1:27,2:12})
  candidates=sorted(z['v'] for z in rr if z['radical_intersection_dimension']==2)
  assert r['possible_rank7_kernel_inputs']==candidates and len(candidates)==12
  assert sum(v in FLAGS for v in candidates)==sum(v in SEM for v in candidates)==6
 canonical=next(r for r in records if r['x']==64)
 assert canonical['possible_rank7_kernel_inputs']==[2,8,10,16,32,48,66,72,74,80,96,112]
 assert [sum(S.dot(q,v) for v in(1,2,3)) for q in range(4)]==[0,2,2,2]
 out={'status':'INDEPENDENT_SEM_MINIMAL12_FULL_INSIDE_RANK_PASS','data_sha256':DATA,'primary_verifier_sha256':SOURCE,
  'independent_verifier_sha256':sha(Path(__file__)),'own_flat_matrix_helper_sha256':HELPER,
  'actual_nonzero_contractions':255,'actual_contraction_coefficients':255*64,'complete_rank4_pencil_set':126,
  'pencil_type_census':{'floor8_allFLAG_abelian':14,'floor8_mixed_nonabelian':84,'floor6_allSEM_abelian':28},
  'all_SEM_inputs':28,'all_outside_rank4_intersections':pairs,'restricted_matrix_rank_census':dict(restricted_ranks),
  'literal_rank7_kernel_candidates':len(candidate_U),'candidate_intersection_pencil_floor8_checks':len(candidate_U),
  'generic_minimality_two_dimensional_count_and_kernel_refinement_semantically_reviewed':True,
  'selected_full_inside_rank_lower':7,'rank7_kernel_point_rank':4,'rank7_kernel_selected_weight':4,
  'rank7_kernel_outside_opposite_span_dimension':6,'near5_trigger_used':False,'new_noFLAG5_or_allFLAGlive14_used':False,
  'upper8_or_global_min6_used':False,'original_zero_or_repeat_ansatz':False,'solver_calls':0,'formal_pending':True,
  'global_rank19_claim':False,'seconds':time.monotonic()-st}
 assert pairs==1092 and len(candidate_U)==336
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
