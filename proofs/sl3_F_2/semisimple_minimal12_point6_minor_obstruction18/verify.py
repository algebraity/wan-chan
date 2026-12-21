"""Static complete-cover verifier; no solver, generation or product search."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,argparse,time
import proof as P
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def geometry():
 d=P.load();BS=[2,4,8,32,64,128,17,272]
 def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
 def tr(a):return(a&273).bit_count()%2
 ts=[[[tr(mul(mul(a,b)^mul(b,a),c))for c in BS]for b in BS]for a in BS]
 def T(a,b,c):return sum(ts[i][j][k]for i,j,k in product(range(8),repeat=3)if a>>i&1 and b>>j&1 and c>>k&1)%2
 tau=sum(ts[i][j][k]<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3));assert tau==d['actual_tau512']
 assert all(ts[i][j][k]==ts[k][j][i]for i,j,k in product(range(8),repeat=3))
 W=d['W_basis'];N=P.span(d['AnnW_basis']);pairs=[(r['line_W4'],r['y'])for r in d['coupled_line_opposite_span_choices27']];ix={p:i for i,p in enumerate(pairs)};S={r['y']:P.span(r['basis'])for r in d['exact_remainder_spans9']}
 for y,sy in S.items():
  image=P.span([sum(T(y,1<<i,1<<j)<<j for j in range(8))for i in range(8)])
  assert len(image)==16 and len(sy)==32 and image=={c for c in sy if not P.dot(c,y)}
 for a in d['actual_stabilizers12']:
  im,iv,act=a['images'],a['inverse_images'],a['W_covector_action'];assert len(P.span(im))==256 and P.lin(im,64)==64
  assert all(P.lin(im,P.lin(iv,1<<i))==1<<i for i in range(8))
  assert all(T(im[i],im[j],im[k])==ts[i][j][k]for i,j,k in product(range(8),repeat=3))
  assert act==[sum(P.dot(P.lin(W,q),P.lin(im,w))<<j for j,w in enumerate(W))for q in range(16)]
  cov=lambda c:sum(P.dot(c,w)<<j for j,w in enumerate(im))
  assert {cov(c)for c in N}==N
  for y,sy in S.items():assert{cov(c)for c in sy}==S[P.lin(iv,y)]
  for line,y in pairs:
   assert(act[line],P.lin(iv,y))in ix
   assert{cov(c)for c in P.span(d['AnnW_basis']+[P.lin(W,line)])}==P.span(d['AnnW_basis']+[P.lin(W,act[line])])
 cov=json.loads((HERE/'cover.json').read_text());assert cov==P.cover();reps=cov['all8964_representatives'];expected={tuple(r)for r in reps};assert len(reps)==len(expected)==8964
 rows=cov['all29160_case_transports'];assert len(rows)==29160 and {tuple(r['case'])for r in rows}==set(product(range(40),range(27),range(27)))
 st={}
 for rep,ss in enumerate(cov['all40_selected_profile_stabilizers']):
  first=d['representatives40'][rep]['first_W12']
  for z in ss:
   ai=z['actual_stabilizer_index'];a=d['actual_stabilizers12'][ai];pm=z['whole18_term_permutation'];assert sorted(pm)==list(range(18))and pm[12:]==list(range(12,18))
   assert[a['W_covector_action'][first[pm[t]]]for t in range(12)]==first;st[rep,ai]=pm
 for z in rows:
  rep,aa,cc=z['case'];rr,pa,pc=z['representative'];assert rr==rep and(rr,pa,pc)in expected
  ai=z['actual_stabilizer_index'];assert(rep,ai)in st;a=d['actual_stabilizers12'][ai]
  f=lambda i:ix[a['W_covector_action'][pairs[i][0]],P.lin(a['inverse_images'],pairs[i][1])]
  actual=(f(cc),f(aa))if z['swap_A_C']else(f(aa),f(cc));assert actual==(pa,pc)
 # Exact support calibration for the common-point lemma. A tight outer4
 # would leave only two slots for the other outer point; near5 kills B there.
 common_patterns=[]
 for aa,bb,cc in product(range(64),repeat=3):
  if aa.bit_count()<4 or cc.bit_count()<4 or bb.bit_count()<2:continue
  if aa.bit_count()==4 and aa&cc:continue
  if cc.bit_count()==4 and aa&cc:continue
  if aa.bit_count()==5 and aa&bb:continue
  if cc.bit_count()==5 and cc&bb:continue
  assert aa==cc==63;common_patterns.append((aa,bb,cc))
 assert len(common_patterns)==57
 # A zero active matrix row and a nonzero opposite full column forces the
 # corresponding factor-line coordinate zero, including zero first factors.
 truth=0
 for a,c in product(range(32),repeat=2):
  zero=not any((a>>4&1)and(c>>j&1)for j in range(5))
  if c and zero:assert not(a>>4&1)
  truth+=1
 control=json.loads((HERE/'local_W_positive_control.json').read_text());terms=control['terms'];assert len(terms)==12
 assert all(sum(P.dot(a,1<<i)*P.dot(b,w)*P.dot(c,1<<k)for a,b,c in terms)%2==T(1<<i,w,1<<k)for w,i,k in product(W,range(8),range(8)))
 first,bs,_,_=P.layout(0,0,5)
 for t,(a,b,c)in enumerate(terms):
  assert a in P.span(bs[t][0])and c in P.span(bs[t][1])and a and c
  assert sum(P.dot(b,w)<<i for i,w in enumerate(W))==first[t]
  if first[t]&4:assert all(not P.dot(a,w)and not P.dot(c,w)for w in W)
 return {'actual_tensor_cells':512,'actual_symmetries':12,'complete_raw_cases':29160,'certificate_representatives':8964,'common_point_support_patterns':57,'zero_line_factor_truth_cases':truth,'local_positive_actual_cells':256}
def inputs():
 files=['proof.py','verify.py','cover.json','local_W_positive_control.json']+[f'certificates_shard{i}.json'for i in range(4)]
 return {n:sha(HERE/n)for n in files}
def index_data():
 cov=json.loads((HERE/'cover.json').read_text());cs=[]
 for i in range(4):
  shard=json.loads((HERE/f'certificates_shard{i}.json').read_text());assert shard['shard']==i
  expected=[r for j,r in enumerate(cov['all8964_representatives'])if j%4==i];assert[c['case']for c in shard['cases']]==expected;cs+=shard['cases']
 by={tuple(c['case']):c for c in cs};assert len(by)==8964
 raw=Counter(by[tuple(r['representative'])]['leaf']for r in cov['all29160_case_transports']);leaves=Counter(c['leaf']for c in cs)
 deps={'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json':P.INPUT,'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/query.py':P.QUERY_SOURCE}
 for name in ['semisimple_minimal12_active_lines18','semisimple_minimal12_six_remainders_exact5_18','semisimple_minimal12_six_nine_remainder_domains18','semisimple_minimal12_rank7_count_diagnostic18']:
  n=f'proofs/sl3_F_2/{name}/data.json';deps[n]=sha(ROOT/n)
 return {'scope':'ordinary r<=18 selectedSEM radical-live12 ownpoint6 impossible conditional on analytic noFLAG5 used only by first-count cover; binary static matrix certificates; formal pending','frozen_files':inputs(),'dependencies':deps,'certificate_case_count':8964,'raw_case_count':29160,'certificate_leaf_counts':dict(sorted(leaves.items())),'raw_transported_leaf_counts':dict(sorted(raw.items())),'all8964_representative_leaf_records':[{'case':list(k),'leaf':v['leaf'],'diagonal_all_six':v.get('diagonal_all_six',False)}for k,v in sorted(by.items())],'uses_boolean_square_reduction':True,'extension_field_claim':False,'uses_global_minimum_six':False,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19]}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--shard',type=int);args=ap.parse_args();st=time.monotonic();index=index_data()
 if args.freeze:
  (HERE/'data.json').write_text(json.dumps(index,indent=2)+'\n');print('FROZEN',sha(HERE/'data.json'));return
 assert index==json.loads((HERE/'data.json').read_text())
 for n,h in index['dependencies'].items():assert sha(ROOT/n)==h
 if args.shard is not None:
  i=args.shard;assert i in range(4);cs=json.loads((HERE/f'certificates_shard{i}.json').read_text())['cases']
  for c in cs:P.check_certificate(c)
  out={'status':'SEM12_POINT6_STATIC_SHARD_PASS','shard':i,'data_sha256':sha(HERE/'data.json'),'proof_source_sha256':sha(HERE/'proof.py'),'verifier_sha256':sha(Path(__file__)),'certificates_sha256':sha(HERE/f'certificates_shard{i}.json'),'cases':len(cs),'leaf_counts':dict(Counter(c['leaf']for c in cs)),'seconds':time.monotonic()-st}
  (HERE/f'verification_shard{i}.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2));return
 g=geometry();total=0
 for i in range(4):
  r=json.loads((HERE/f'verification_shard{i}.json').read_text());assert r['status']=='SEM12_POINT6_STATIC_SHARD_PASS'and r['shard']==i and r['data_sha256']==sha(HERE/'data.json')and r['proof_source_sha256']==sha(HERE/'proof.py')and r['verifier_sha256']==sha(Path(__file__))and r['certificates_sha256']==sha(HERE/f'certificates_shard{i}.json');total+=r['cases']
 assert total==8964
 out={'status':'SEM12_POINT6_COMPLETE_STATIC_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'proof_source_sha256':sha(HERE/'proof.py'),'verifier_sha256':sha(Path(__file__)),'geometry':g,'certificate_leaf_counts':index['certificate_leaf_counts'],'raw_transported_leaf_counts':index['raw_transported_leaf_counts'],'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
