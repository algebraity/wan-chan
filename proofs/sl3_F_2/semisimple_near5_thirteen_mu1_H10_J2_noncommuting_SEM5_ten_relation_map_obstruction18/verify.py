"""Positive binary ten-to-nine relation-map calibration; no child execution."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
NINE_NAME='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18'
NINE=ROOT/'proofs/sl3_F_2'/NINE_NAME
PINS={'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/README.md': 'a84296a0ce8b3eb3bfaef2f86ceb43bf700e5ee950878febe4ae9854f033493f', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': '8ed4328630f67899c16eec40f2dd33bef9e23c3d0a0a1f6d848260f74e41e7ba', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/SECOND_SOURCE_MATHEMATICAL_REVIEW.md': '4bee193513aeebd08c213f5c50dda5da1bd450278346469f17f46f78abf28dc7', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/PRE_FREEZE_SOURCE_REVIEW.json': '0f7f0c12423cf17ab9ba382e86c68dace1b6c51e8df31931781a3599ed8aab19', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/verify.py': '1976dbc5bb3175f6fcf97ca60434a66bfa09fe170e693f547f42f72f796647b6', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/data.json': '3ce72095317a53a632441203245eb2adfaa2896e9c0e6e6a094494678bd5f66f', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/verification.json': '37b362f4698ff6305fab60fb9d291f1c96ddba77000d0d5417f8071f714c7582', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/ORDINARY_REPLAY.md': 'ae72a780867dc979a9618d2874231a7080c4ac07d2e26f5ecbd4269a33437f65', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '829481824a4c15ade235609e4094d5c82449ca1596f3ec2a69b3fbdffd4a15e0', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/independent_audit.py': '348ec51166982fb83558ce2af6efa845066288e71453ce4c96756f4df6cd57e5', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/independent_verification.json': '49bd3343e588e08ee8e968347d39ccfd0f64b1bceefc1d2c8b4a25eb7236593d', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/INDEPENDENT_REVIEW.md': 'd0e38b5dc3b96b5f608dc119e126254e5904b7690bc0aae09ace0de6e01011b7', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/parent_audit.json': '8874775c7841e3e084047830c194163b5e148ff0ce21355fe1281390e7cbf11e', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/README.md': '9584e5f5701c50479f5e302babe50955c66cca7626b099463009f3b13cd62c27', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '901c4fa4c43b07059f528108fc6aa1683bd60ed8f30c8c3ac57b3c1ad8329111', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': 'b8240a9f1f951b6f04ccc20d4bc535185fc5780bdb41655425cc85b63fe73f74', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/ordinary_replay.json': '633ae10ece2061e4de2f64b207c40347f380ff657c4ebbd186ecf88122892297', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18/ROOT_REPLAY.md': '14cf858e3bc9696be3f165a4c5557bdf209105259fde4df5d119b7cb0b4eb2fc'}

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return (a&b).bit_count()&1
def lin(bs,w):
 out=0
 for i,b in enumerate(bs):
  if w>>i&1:out^=b
 return out
def pivots(rows):
 p={}
 for v in rows:
  while v:
   j=(v&-v).bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return p
def rank(rows):return len(pivots(rows))
def kernel(rows,n):
 p=pivots(rows);out=[]
 for free in range(n):
  if free in p:continue
  v=1<<free
  for j in sorted(p,reverse=True):
   if dot(p[j],v):v^=1<<j
  assert all(not dot(r,v) for r in rows);out.append(v)
 assert len(out)==n-len(p) and rank(out)==len(out)
 return out
def span(bs):return {lin(bs,w) for w in range(1<<len(bs))}
def represent(rows,target):
 p={}
 for i,v in enumerate(rows):
  mask=1<<i
  while v:
   j=(v&-v).bit_length()-1
   if j in p:v^=p[j][0];mask^=p[j][1]
   else:p[j]=(v,mask);break
 out=0
 while target:
  j=(target&-target).bit_length()-1
  assert j in p
  target^=p[j][0];out^=p[j][1]
 return out
def outer(b,c):return sum(c<<(4*r) for r in range(4) if b>>r&1)
def matrix(word):
 a,b,c,d,e=[word>>i&1 for i in range(5)]
 return sum(v<<(4*r) for r,v in enumerate([b|((c^e)<<1),a|(d<<2)|(e<<3),(d<<1)|(c<<2),(a<<1)|(c<<2)|(b<<3)]))

def authenticate():
 for f,h in PINS.items():assert sha(ROOT/f)==h,(f,h)
 d=read(NINE/'data.json');v=read(NINE/'verification.json');peer=read(NINE/'independent_verification.json')
 parent=read(ROOT/'results/sl3_F_2'/NINE_NAME/'parent_audit.json');prefix=str(NINE.relative_to(ROOT))+'/'
 assert d['field']=='F2' and d['complete_pure_nine_relation_map_obstruction']
 assert d['physical_L5_F3_full_transport_gate_complete'] is False
 assert v['source_sha256']==PINS[prefix+'verify.py'] and v['data_sha256']==PINS[prefix+'data.json']
 assert v['proof_sha256']==PINS[prefix+'README.md']
 assert peer['audit_source_sha256']==PINS[prefix+'independent_audit.py']
 assert peer['subject_hashes']['verify.py']==v['source_sha256'] and peer['subject_hashes']['data.json']==v['data_sha256']
 assert peer['subject_hashes']['verification.json']==PINS[prefix+'verification.json']
 assert peer['complete_pure_binary_nine_relation_map_only'] and peer['all_frozen_bytes_preserved']
 for f,h in peer['subject_hashes'].items():assert PINS[prefix+f]==h
 for f,h in d['immutable_dependencies'].items():assert PINS[f]==h
 assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
 assert parent['historical_frozen_bytes_and_receipts_preserved'] and parent['historical_primary_receipt_restored_before_peer']
 assert parent['pure_nine_relation_map_obstruction_complete'] and parent['physical_sl3_application_complete'] is False
 assert all(r['complete_semantic_receipt_match'] for r in parent['runs'])
 for f,h in parent['frozen_pins'].items():assert PINS[prefix+f]==h
 assert d['exact_counts']==v['exact_counts']==peer['exact_counts']
 ordinary_path='results/sl3_F_2/'+NINE_NAME+'/ordinary_replay.json'
 ordinary=read(ROOT/ordinary_path)
 assert peer['ordinary_complete_payload_receipt_sha256']==PINS[ordinary_path]
 assert ordinary['status']=='UNCHANGED_ORDINARY_COMPLETE_PAYLOAD_JSON_ROUNDTRIP_AND_SEMANTIC_RECEIPT_PASS'
 assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
 assert ordinary['complete_computed_payload_rebuilt_and_compared'] and len(ordinary['frozen_sha256'])==7
 for f,h in ordinary['frozen_sha256'].items():assert PINS[prefix+f]==h
 assert ordinary['exact_counts']==v['exact_counts']
 assert {k:w for k,w in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:w for k,w in v.items() if k!='seconds'}
 return d,dict(complete_nine_relation_map_only=True,child_exact_counts=d['exact_counts'],child_negative_executed=False)

def positive_space(child):
 mats=[matrix(w) for w in range(32)];assert len(set(mats))==32 and rank(mats)==5
 rows=[];fib={};census=Counter()
 for w,M in enumerate(mats):
  cols=[sum((M>>(4*r+j)&1)<<r for r in range(4)) for j in range(4)];rr=rank(cols);census[rr]+=1
  rows.append(dict(parameters=w,packed_matrix=M,middle_columns=cols,rank=rr))
  if rr==2:fib.setdefault(tuple(sorted(span(cols)-{0})),[]).append(M)
 assert census=={0:1,2:15,3:8,4:8}
 assert [z['packed_matrix'] for z in child['all32_positive_scalar_matrices']]==mats
 assert [(list(k),v) for k,v in sorted(fib.items())]==[(z['middle_line'],z['all_ranktwo_matrices']) for z in child['all13_positive_ranktwo_middle_column_fibers']]
 lines={tuple(sorted([a,b,a^b])) for a,b in combinations(range(1,16),2)}
 assert len(lines)==35 and len(fib)==13
 return rows,fib,sorted(lines-set(fib))

def zero_image_readouts():
 pairs=[];triples=[];witnesses=0;coefficients=0
 for arity in [2,3]:
  domains=[(b,b) for b in range(1,16)] if arity==2 else [(a,b,a^b) for a,b in product(range(1,16),repeat=2) if a!=b]
  for B in domains:
   E=[sum(((b>>r)&1)<<(4*i+j) for i,b in enumerate(B)) for r,j in product(range(4),repeat=2)]
   Z=[(1<<(4*i+j))^(1<<(4*(arity-1)+j)) for i in range(arity-1) for j in range(4)]
   assert rank(E)==4*(arity-1)
   masks=[represent(E,z) for z in Z]
   assert all(lin(E,w)==z and 0<=w<1<<16 for w,z in zip(masks,Z))
   witnesses+=len(Z);coefficients+=len(Z)*4*arity
   rec=dict(nonzero_middle_columns=list(B),all16_zero_image_equation_rows=E,
    same_original_C_difference_rows=Z,positive16_row_XOR_masks=masks,equation_rank=rank(E))
   (pairs if arity==2 else triples).append(rec)
 assert len(pairs)==15 and len(triples)==210 and witnesses==1740
 return dict(all15_pair_same_C_readouts=pairs,all210_ordered_collinear_triple_same_C_readouts=triples),dict(zero_pair_readouts=15,zero_triple_readouts=210,positive_C_difference_XOR_masks=witnesses,full_C_difference_coefficients=coefficients)

def elimination(delta,k):
 assert delta>>k&1
 retained=[i for i in range(10) if i!=k]
 E=[(1<<i)^((1<<k) if delta>>i&1 else 0) for i in retained]
 I=[1<<i for i in retained]
 assert rank(E)==9 and kernel(E,10)==[delta]
 columns=[sum((row>>i&1)<<t for t,row in enumerate(E)) for i in range(10)]
 assert all(lin(columns,v)==1<<j for j,v in enumerate(I))
 assert all(lin(I,columns[j])==((1<<j)^(delta if j==k else 0)) for j in range(10))
 # Every retained scalar middle coordinate is an independent formal variable.
 B=[(1<<retained.index(i)) if i!=k else sum(1<<t for t,j in enumerate(retained) if delta>>j&1) for i in range(10)]
 assert lin(B,delta)==0 and columns==B
 support=[i for i in range(10) if delta>>i&1];group={};groups=0
 for i in range(10):
  if i in support:continue
  group[i]=groups;groups+=1
 for i in support:group[i]=groups
 groups+=1
 def poly(bword,cgroup):return sum(1<<(t*groups+cgroup) for t in range(9) if bword>>t&1)
 generic=[]
 for j in range(10):
  left=poly(B[j],group[j]);right=0
  for t,i in enumerate(retained):
   if E[t]>>j&1:right^=poly(1<<t,group[i])
  assert left==right;generic.append(left)
 # Check each of the sixteen middle/third coordinate embeddings separately.
 for br,cr in product(range(4),repeat=2):
  def fullpoly(bword,cgroup):return sum(1<<((4*t+br)*(4*groups)+4*cgroup+cr) for t in range(9) if bword>>t&1)
  for j in range(10):
   right=0
   for t,i in enumerate(retained):
    if E[t]>>j&1:right^=fullpoly(1<<t,group[i])
   assert fullpoly(B[j],group[j])==right
 return dict(original_kernel_word=delta,deleted_original_slot=k,retained_original_slots=retained,
  full_coefficient_elimination_rows=E,zero_coordinate_embedding_columns=I,
  symbolic_free_middle_coordinate_columns=B,common_C_group_for_each_original_slot=[group[i] for i in range(10)],
  free_C_groups=groups,all10_generic_bilinear_Psi_coefficient_images=generic,
  exact_elimination_rank=9,full_coefficient_kernel_basis=[delta])

def all_generic_quotients():
 records=[]
 for arity in [2,3]:
  for supp in combinations(range(10),arity):
   delta=sum(1<<i for i in supp)
   for k in supp:records.append(elimination(delta,k))
 assert len(records)==450
 return records,dict(pair_slot_quotients=90,triple_slot_quotients=360,generic_full_bilinear_coefficient_identities=450*10*16)

def partitions(n,least=1):
 if n==0:yield []
 else:
  for i in range(least,n+1):
   for rest in partitions(n-i,i):yield [i]+rest

def multiplicities():
 rows=[]
 for part in partitions(10):
  rels=[];offset=0
  for m in part:
   rels += [(1<<offset)^(1<<(offset+j)) for j in range(1,m)];offset+=m
  assert rank(rels)==10-len(part)
  rows.append(dict(multiplicity_partition=part,independent_supported_even_pair_words=rels,
   relation_rank=len(rels),compatible_with_one_dimensional_kernel=len(rels)<=1))
 assert len(rows)==42 and sum(r['compatible_with_one_dimensional_kernel'] for r in rows)==2
 return rows

def ten_supports(bad):
 out=[];domain_checks=0;quotients=0
 for S in combinations(range(1,16),10):
  line=next(l for l in bad if set(l)<=set(S));delta=sum(1<<S.index(b) for b in line)
  db=kernel([sum((b>>r&1)<<i for i,b in enumerate(S)) for r in range(4)],10)
  assert rank(S)==4 and len(db)==6 and lin(S,delta)==0
  cases=[]
  for k in [i for i in range(10) if delta>>i&1]:
   q=elimination(delta,k);R=[S[i] for i in q['retained_original_slots']]
   assert len(R)==len(set(R))==9 and rank(R)==4
   newdb=kernel([sum((b>>r&1)<<i for i,b in enumerate(R)) for r in range(4)],9)
   images=[sum(dot(row,d)<<i for i,row in enumerate(q['full_coefficient_elimination_rows'])) for d in db]
   assert len(newdb)==5 and rank(images)==5 and span(images)==span(newdb)
   for d in span(db):
    e=sum(dot(row,d)<<i for i,row in enumerate(q['full_coefficient_elimination_rows']))
    assert lin(S,d)==lin(R,e)==0 and (e==0)==(d in [0,delta]);domain_checks+=1
   cases.append(dict(deleted_original_slot=k,retained_original_middle_B=R,new_full_D5_basis=newdb,
    images_of_old_D6_basis=images,quotient_rank=rank(images),coefficient_kernel=[delta]));quotients+=1
  out.append(dict(all10_distinct_original_middle_B=list(S),positive_forbidden_line=list(line),
   same_original_zero_triple_word=delta,full_old_D6_basis=db,all3_restricted_quotient_checks=cases))
 assert len(out)==3003 and quotients==9009 and domain_checks==576576
 return out,dict(ten_distinct_supports=3003,positive_forbidden_line_witnesses=3003,
  actual_distinct_triple_quotients=9009,complete_original_D6_word_checks=domain_checks)

def compute():
 child,interface=authenticate();mats,fib,bad=positive_space(child)
 readouts,rc=zero_image_readouts();generic,gc=all_generic_quotients();multi=multiplicities();supports,sc=ten_supports(bad)
 return dict(scope='Pure displayed binary L5: no surjective original ten-nonzero-middle relation map kerB6 onto L5, arbitrary restricted C and no parity premise; actual sl3 separate',
  field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),
  immutable_dependencies=PINS,completed_pure_nine_interface=interface,
  all32_direct_positive_scalar_matrices=mats,all13_actual_middle_ranktwo_column_fibers=[dict(middle_line=list(k),matrices=v) for k,v in sorted(fib.items())],
  all42_original_middle_multiplicity_partitions=multi,positive_zero_image_same_C_readouts=readouts,
  all450_universal_same_original_coefficient_quotient_maps=generic,
  all3003_positive_distinct_ten_support_and_quotient_controls=supports,
  exact_counts=dict(scalar_matrices=32,ranktwo_middle_lines=13,multiplicity_partitions=42,**rc,**gc,**sc),
  complete_pure_ten_relation_map_obstruction=True,even_kernel_hypothesis_used=False,
  arbitrary_original_C_assignment_enumeration=False,child_negative_executed=False,
  full_global_tensor_factor_merge_or_deletion=False,actual_physical_sl3_application_complete=False,
  intrinsic_rank_or_whole_J2_H10_global_or_extension_claim=False,actual_Lean_or_production_admission=False)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--preflight',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 assert not(a.preflight and a.freeze);start=time.monotonic();data=compute();assert data==json.loads(json.dumps(data))
 dp,vp=HERE/'data.json',HERE/'verification.json'
 if a.preflight:
  assert not dp.exists() and not vp.exists()
  print(json.dumps(dict(status='PURE_TEN_COMPLETE_POSITIVE_PREFLIGHT_AND_JSON_ROUNDTRIP_PASS',source_sha256=sha(Path(__file__)),exact_counts=data['exact_counts'],seconds=time.monotonic()-start),indent=2));return
 if a.freeze:
  assert not dp.exists() and not vp.exists();dp.write_text(json.dumps(data,indent=2)+'\n')
 assert read(dp)==data
 result=dict(status='PURE_BINARY_L5_TEN_TO_NINE_POSITIVE_RELATION_QUOTIENT_CERTIFICATES_PASS',source_sha256=sha(Path(__file__)),data_sha256=sha(dp),proof_sha256=sha(HERE/'README.md'),exact_counts=data['exact_counts'],physical_sl3_or_global_claim=False,seconds=time.monotonic()-start)
 if a.freeze:vp.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps(result,indent=2))
if __name__=='__main__':main()
