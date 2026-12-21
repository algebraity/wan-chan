"""Independent complete64/full7x7 line domains and all196-bit duals."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='d05b37c6f0cba54e36cb797d762382e103dc115ac10fcd14724047fc8d2367e2';SOURCE='9a8ca6b9b430bfc1d02d735574e5f34eb52f7b8f007a320a20f219d8ce3b9e22'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('independent_actual_rep4_lines',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 assert all('flag_near5_exclusion18/'not in p for p in d['immutable_dependencies'])
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];first=[1,3,3,4,4,5,5,7,9,11,12,15,15]
 assert d['fixed_first']==first and d['first_code_index']==4
 target=sum(A.tr(b,w,c)<<(49*k+7*i+j)for k,w in enumerate(W)for i,b in enumerate(Q)for j,c in enumerate(Q))
 geo={v:(A.rank(A.rows(A.lin(W,v))),A.radical(A.lin(W,v)))for v in range(1,16)};wt={v:sum(A.dot(q,v)for q in first)for v in geo}
 tight=[v for v in geo if wt[v]==geo[v][0]];near=[v for v in geo if wt[v]==geo[v][0]+1]
 assert near==d['near_input_order']==[8,9,10,11,13,15]
 f=d['single_FLAG6_input'];rad=f['radical_basis'];assert f=={'local':2,'physical':2,'rank':4,'radical_basis':[1,2,8,192]}
 assert A.span(rad)==A.radical(2)and A.rank(A.rows(2))==4 and not any(A.mul(A.mat(2),A.mat(2)))and wt[2]==6
 assert 1 in A.span(rad);xc=next(v for v in range(16)if A.lin(rad,v)==1)
 masks=[m for m in range(1,16)if not A.dot(m,xc)];assert masks==[2,4,6,8,10,12,14]
 records=d['all64_near_orientation_records'];assert[r['near_choice']for r in records]==list(range(64))
 counts=Counter();pairings=base_domains=line_domains=0;caps=[];lines=[]
 def dual(h,aa,cc,n):
  nonlocal pairings
  assert 0<h<1<<196 and A.dot(h,target);ng=0
  for q,bs,cs in zip(first,aa,cc):
   for a,c in product(bs,cs):
    g=sum((A.dot(a,b)&A.dot(c,e))<<(49*k+7*i+j)for k in range(4)if q>>k&1 for i,b in enumerate(Q)for j,e in enumerate(Q))
    assert not A.dot(h,g);ng+=1
  assert ng==n;pairings+=ng
 for r in records:
  choice=r['near_choice'];dom=r['full_base_domains'];assert dom['tight']==tight and dom['near']==near
  allowed={}
  for mode in('U','V'):
   allowed[mode]=[];assert len(dom[mode])==13
   for q,rec in zip(first,dom[mode]):
    constraints={1}
    for v in tight:
     if A.dot(q,v):constraints|=geo[v][1]
    for i,v in enumerate(near):
     if mode==('U'if choice>>i&1 else'V')and A.dot(q,v):constraints|=geo[v][1]
    ds={c for c in range(256)if all(not A.dot(c,w)for w in constraints)}
    bs=rec['basis_covectors8'];assert len(bs)==A.rank(bs)and A.span(bs)==ds
    cr=rec['constraint_rows7'];assert A.rank(cr)==len(cr)and ds=={c for c in range(0,256,2)if all(not A.dot(c>>1,w)for w in cr)}
    allowed[mode].append(ds);base_domains+=1
  kind=r['kind'];counts[kind]+=1
  if kind=='BASE_LINEAR':dual(r['separator196'],[v['basis_covectors8']for v in dom['U']],[v['basis_covectors8']for v in dom['V']],r['matrix_generator_count'])
  elif kind=='NEIGHBOR_INSIDE_CAPACITY':
   mode=r['mode'];cap=sum(any(A.dot(c,2)for c in ds)for ds in allowed[mode]);assert cap==r['direct_full_domain_capacity']==5<r['required_inside_floor']==6 and r['physical_input']==2;caps.append(choice)
  else:
   assert kind=='COMPLETE_LINE_PAIRS';lines.append(choice);tables={}
   for mode in('U','V'):
    rows=r['all7_'+mode+'_choices'];assert[v['index']for v in rows]==list(range(7));tables[mode]=[]
    for v,mask in zip(rows,masks):
     assert v['line_masks']==[mask]
     kernel={A.lin(rad,c)for c in range(16)if not A.dot(mask,c)}
     ds=[base&{c for c in range(256)if all(not A.dot(c,w)for w in kernel)}if A.dot(q,2)else base for q,base in zip(first,allowed[mode])]
     bs=v['full_slot_domains'];assert len(bs)==13
     for b,expect in zip(bs,ds):assert len(b)==A.rank(b)and A.span(b)==expect;line_domains+=1
     tables[mode].append(bs)
   leaves=r['all49_ordered_line_pair_duals'];assert[(v['U_choice'],v['V_choice'])for v in leaves]==list(product(range(7),repeat=2))
   for v in leaves:dual(v['separator196'],tables['U'][v['U_choice']],tables['V'][v['V_choice']],v['matrix_generator_count'])
 assert counts==d['counts']=={'BASE_LINEAR':56,'NEIGHBOR_INSIDE_CAPACITY':2,'COMPLETE_LINE_PAIRS':6}and caps==[10,53]and lines==[5,21,26,37,42,58]
 assert pairings==d['dual_generator_pairings']==44972 and d['line_pair_duals']==294
 # Reconstruct the inherited acyclic residual inside-six scalar bridge.
 floor=json.loads((P/'flag_middle_ten_rep14_mode_reduction18/residual_floor_data.json').read_text())
 assert floor['point_x']==1 and floor['neighbor_FLAG_pair']==[2,3]and floor['conclusion_inside_count_at_least']==6
 for y in(1,2,3):assert A.rank(A.rows(y))==4 and not any(A.mul(A.mat(y),A.mat(y)))
 for y in(2,3):assert 1 in A.radical(y)and y in A.radical(1)
 assert len(floor['all28_paired_scalar_cases'])==28
 for rec,(j,e)in zip(floor['all28_paired_scalar_cases'],product(range(14),range(2))):
  ws=[j+5*e,j+5*(1-e)];valid=all(w>=5 and w!=5 for w in ws)
  assert valid==(j>=6)and rec=={'inside_count':j,'common_I_first_bit':e,'paired_full_weights':ws,'strict_and_not_five':valid}
 assert d['whole_rep4_excluded_here']and not any(d[k]for k in ['uses_inside_live11','uses_common_I_line_eight_way_split','uses_FLAG6_marker_support_or_parity','uses_original_global_FLAG_no5_master'])
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_REP4_COMPLETE56_DUAL2_CAP294_LINE_PAIR_DUAL_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'complete_near_orientations':64,'complete_base_full_domains':base_domains,'complete_refined_line_full_domains':line_domains,'counts':dict(counts),'all_ordered_line_pair_leaves':294,'literal_dual_generator_pairings':pairings,'exact_neighbor_cap_choices':caps,'exact_complete_line_cover_choices':lines,'acyclic_inside_floor_scalar_cases':28,'all_full_lifts_zero_restrictions_repeats_retained':True,'no_old_capacity_minors_markers_inside11_or_global_FLAG_master':True,'primary_files_and_receipt_unchanged':True,'whole_representative4_excluded':True,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
