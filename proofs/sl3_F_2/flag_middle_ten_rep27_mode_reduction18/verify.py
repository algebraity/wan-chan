"""All64 rep27 near orientations: 48 linear duals, six rank-sum caps, ten old minors."""
from pathlib import Path
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
SOURCE=P/'flag_middle_ten_minor_obstruction18/verify.py'
s=importlib.util.spec_from_file_location('frozen_rep27_domain_helpers',SOURCE);V=importlib.util.module_from_spec(s);s.loader.exec_module(V)
ACTUAL=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
APIN='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
sp=importlib.util.spec_from_file_location('owned_actual_rep27_points',ACTUAL);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def compute():
 assert sha(ACTUAL)==APIN
 parent=json.loads((SOURCE.parent/'data.json').read_text());assert parent['verifier_sha256']==sha(SOURCE)
 c=next(r for r in parent['cases']if r['index']==27);first=c['fixed_first'];assert len(c['orientations'])==64
 target=V.target();records=[];counts={'LINEAR_SEPARATOR':0,'PAIRED_POINT_CAPACITY':0,'RETAINED_OLD_MINOR':0}
 for r in c['orientations']:
  choice=r['choice'];dom=V.D.branch_domains(first,choice);assert dom==r['domain']
  _,gs=V.generators(first,dom);h=V.membership(gs,target)
  out={'choice':choice,'full_domains':dom}
  if h is not None:
   assert 0<h<1<<196 and V.parity(h,target)and all(not V.parity(h,g)for g in gs)
   out.update(kind='LINEAR_SEPARATOR',separator196=h,full_matrix_generators=len(gs),old_kind=r['kind'])
  else:
   caps=V.caps(dom)
   bad=next(((mode,v,caps[mode]['point'][v-1])for mode in('U','V')for v in(5,7)if caps[mode]['point'][v-1]<=2),None)
   if bad is None:
    assert r['kind']=='MINOR_CONTRADICTION';out.update(kind='RETAINED_OLD_MINOR')
   else:
    mode,v,cap=bad;y=V.D.B.lin([2,32,64],v);z=y^1;rs=[A.rows(y),A.rows(z)];ranks=[A.rank(q)for q in rs]
    assert sorted(ranks)==[4,6]and cap==2 and 2*cap+5<sum(ranks)
    # Explicit whole full-domain evaluation, not the old ALL_LINES_FAIL leaf.
    direct=sum(any(V.parity(q,y)for q in row['basis_covectors8'])for row in dom[mode]);assert direct==cap
    out.update(kind='PAIRED_POINT_CAPACITY',mode=mode,quotient_input=v,
               physical_pair=[y,z],actual_matrix_rows8=rs,actual_matrix_ranks=ranks,
               inside_point_capacity=cap,outside_first_support_size=5,
               full_pair_weight_upper=2*cap+5,required_actual_pair_rank_sum=sum(ranks),inside_point_floor_sufficient=3,
               old_kind=r['kind'])
  counts[out['kind']]+=1;records.append(out)
 assert counts=={'LINEAR_SEPARATOR':48,'PAIRED_POINT_CAPACITY':6,'RETAINED_OLD_MINOR':10}
 assert[r['choice']for r in records if r['kind']=='PAIRED_POINT_CAPACITY']==[12,14,17,46,49,51]
 scalar=[]
 for j in range(14):
  for k in range(6):
   pair=[j+k,j+5-k];assert sum(pair)==2*j+5
   if j<=2:assert sum(pair)<10
   scalar.append({'inside_count':j,'outside_count_at_first_point':k,'paired_full_weights':pair})
 deps={str(SOURCE.relative_to(ROOT)):sha(SOURCE),str((SOURCE.parent/'data.json').relative_to(ROOT)):sha(SOURCE.parent/'data.json'),str(ACTUAL.relative_to(ROOT)):APIN}
 deps.update(V.dependencies())
 return {'scope':'Rep27 all64 near orientations:48 coefficientwise linear negatives plus6 original-five paired-rank contradictions,10 original minor leaves retained; not a standalone whole-rep negative.',
         'source_sha256':sha(HERE/'verify.py'),'dependencies':deps,'first_code_index':27,'fixed_first':first,
         'near_input_order':c['near'],'all64_near_orientation_choices':records,'counts':counts,
         'all84_paired_support_scalar_cases':scalar,'needs_common_I_line_uniformity':False,
         'needs_eight_way_common_line_floor_split':False,'needs_inside_live11':False,
         'needs_neighbor_inside6':False,'whole_rep27_excluded_here':False,'solver_calls':0,'formal_pending':True,'global_rank_claim':None}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'REP27_48_LINEAR_6_SIMPLE_RANK_SUM_CAPS_10_OLD_MINOR_LEAVES_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),**d['counts'],
      'full_orientation_cover':64,'residual_inside_capacity':2,'required_inside_lower_sufficient':3,
      'uses_common_I_line_split':False,'whole_rep27_excluded_here':False,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
