"""Independent complete64 full-domain near cover and paired support proof."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='976cf8a4bd6577ff01cf657a495720694d1d6a5ac3f9442c55db365e18815778';SOURCE='90dd98e26f312e1f9e7bae86fd7455c96c0e4cf42aacf207de429dbac68bb951'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
A=mod(ACT,'actual_rep27_no_subject_helpers')
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['dependencies'].items():assert sha(ROOT/rel)==h
 old=json.loads((P/'flag_middle_ten_minor_obstruction18/data.json').read_text());case=next(c for c in old['cases']if c['index']==27)
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];first=d['fixed_first'];assert first==case['fixed_first']and d['first_code_index']==27
 geo={v:(A.rank(A.rows(A.lin(W,v))),A.radical(A.lin(W,v)))for v in range(1,16)}
 wt={v:sum(A.dot(q,v)for q in first)for v in geo};tight=[v for v in geo if wt[v]==geo[v][0]];near=[v for v in geo if wt[v]==geo[v][0]+1]
 assert near==d['near_input_order']==case['near']==[8,10,11,12,14,15]
 rows=d['all64_near_orientation_choices'];assert [r['choice']for r in rows]==list(range(64))
 target=sum(A.tr(b,w,c)<<(49*k+7*i+j)for k,w in enumerate(W)for i,b in enumerate(Q)for j,c in enumerate(Q))
 counts=Counter();pairings=domains=0;caps=[];ret=[];oldkinds=Counter()
 for r,parent in zip(rows,case['orientations']):
  choice=r['choice'];assert parent['choice']==choice
  dom=r['full_domains'];assert dom==parent['domain']and dom['tight']==tight and dom['near']==near
  allowed={}
  for mode in ('U','V'):
   allowed[mode]=[];assert len(dom[mode])==13
   for q,rec in zip(first,dom[mode]):
    constraints={1}
    for v in tight:
     if A.dot(q,v):constraints|=geo[v][1]
    for i,v in enumerate(near):
     chosen='U'if choice>>i&1 else'V'
     if mode==chosen and A.dot(q,v):constraints|=geo[v][1]
    expected={c for c in range(256)if all(not A.dot(c,u)for u in constraints)}
    bs=rec['basis_covectors8'];assert len(bs)==A.rank(bs)and A.span(bs)==expected
    rs=rec['constraint_rows7'];assert A.rank(rs)==len(rs)
    assert expected=={c for c in range(0,256,2)if all(not A.dot(c>>1,w)for w in rs)}
    allowed[mode].append(expected);domains+=1
  kind=r['kind'];counts[kind]+=1
  if kind=='LINEAR_SEPARATOR':
   h=r['separator196'];assert 0<h<1<<196 and A.dot(h,target);ng=0
   for q,aa,cc in zip(first,dom['U'],dom['V']):
    for a,c in product(aa['basis_covectors8'],cc['basis_covectors8']):
     g=sum((A.dot(a,b)&A.dot(c,e))<<(49*k+7*i+j)for k in range(4)if q>>k&1 for i,b in enumerate(Q)for j,e in enumerate(Q))
     assert not A.dot(h,g);ng+=1
   assert ng==r['full_matrix_generators']and r['old_kind']==parent['kind'];pairings+=ng;oldkinds[parent['kind']]+=1
  elif kind=='PAIRED_POINT_CAPACITY':
   mode=r['mode'];v=r['quotient_input'];y=A.lin([2,32,64],v);z=y^1
   assert v in(5,7)and r['physical_pair']==[y,z]
   assert r['actual_matrix_rows8']==[A.rows(y),A.rows(z)]and r['actual_matrix_ranks']==[A.rank(A.rows(y)),A.rank(A.rows(z))]
   assert sorted(r['actual_matrix_ranks'])==[4,6]
   capacity=sum(any(A.dot(c,y)for c in ds)for ds in allowed[mode])
   assert capacity==r['inside_point_capacity']==2
   assert all(A.dot(c,y)==A.dot(c,z)for ds in allowed[mode]for c in ds)
   assert r['outside_first_support_size']==5 and r['full_pair_weight_upper']==2*capacity+5==9<r['required_actual_pair_rank_sum']==10
   assert r['inside_point_floor_sufficient']==3 and r['old_kind']==parent['kind'];caps.append(choice)
  else:
   assert kind=='RETAINED_OLD_MINOR'and parent['kind']=='MINOR_CONTRADICTION';ret.append(choice)
 assert counts==d['counts']=={'LINEAR_SEPARATOR':48,'PAIRED_POINT_CAPACITY':6,'RETAINED_OLD_MINOR':10}
 assert caps==[12,14,17,46,49,51]and oldkinds=={'CAPACITY':44,'LINEAR_SEPARATOR':4}
 assert ret==[r['choice']for r in case['orientations']if r['kind']=='MINOR_CONTRADICTION']
 scalar=d['all84_paired_support_scalar_cases'];assert len(scalar)==84
 for r,(j,k)in zip(scalar,product(range(14),range(6))):
  w=[j+k,j+5-k];assert r=={'inside_count':j,'outside_count_at_first_point':k,'paired_full_weights':w}and sum(w)==2*j+5
  if j<=2:assert sum(w)<10
 assert not any(d[k]for k in ['needs_common_I_line_uniformity','needs_eight_way_common_line_floor_split','needs_inside_live11','needs_neighbor_inside6','whole_rep27_excluded_here'])
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_REP27_48_LINEAR6_PAIRED_CAP10_RETAINED_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'complete_near_orientations':64,'complete_full_slot_domains':domains,'counts':dict(counts),'linear_dual_generator_pairings':pairings,'linear_replacements_old_kinds':dict(oldkinds),'exact_six_capacity_choices':caps,'exact_ten_retained_choices':ret,'complete_original_five_support_scalar_cases':84,'no_common_line_or_inside11_or_neighbor6_premise':True,'ten_old_minor_chains_rechecked_here':False,'all_original_factor_lifts_zeros_repeats_retained':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'whole_rep_excluded_by_this_supplement_alone':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
