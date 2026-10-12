"""Independent clause parsing for full and necessary standalone output profiles."""
from pathlib import Path
from itertools import combinations,product
import collections,datetime,hashlib,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(ROOT/'code/P_6_2'))
from output_quotient_tail_support import output_quotient_tail_support_packet
from output_profile import encode_profile
CERT=ROOT/'proofs/P_6_2/output_quotient_tail_support/certificate.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def inspect(clauses,rows,start,lower):
 flags_all=[];gates_all=[];position=0;cursor=start
 assert len(rows)==13 and all(len(r)==8 for r in rows)
 assert len(set(v for r in rows for v in r))==104
 for row in rows:
  flags={};gates=[]
  for mask in range(1,256):
   coords=[i for i in range(8) if mask//2**i%2]
   if len(coords)==1:flags[mask]=row[coords[0]];continue
   rest=sum(2**i for i in coords[1:]);a=flags[rest];b=row[coords[0]];cursor+=1;c=cursor
   actual=clauses[position:position+4];assert actual==[[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]];position+=4
   for x,y,z in product([False,True],repeat=3):
    assignment={a:x,b:y,c:z};sat=all(any(assignment[abs(v)]==(v>0) for v in clause) for clause in actual);assert sat==(z==(x!=y))
   flags[mask]=c;gates.append((a,b,c))
  assert len(gates)==247
  flags_all.append(flags);gates_all.append(gates)
 assert position==12844 and cursor==start+3211
 parity_cases=0
 for row,flags,gates in zip(rows,flags_all,gates_all):
  for word in range(256):
   value={v:bool(word//2**i%2) for i,v in enumerate(row)}
   for a,b,c in gates:value[c]=value[a]!=value[b]
   for mask in range(1,256):assert value[flags[mask]]==bool(sum(word//2**i%2 for i in range(8) if mask//2**i%2)%2);parity_cases+=1
 class_counts=collections.Counter();cardinality_literals=0
 for mask in range(1,256):
  width=14-lower[mask];byflag={flags_all[r][mask]:r for r in range(13)};expected=list(combinations(range(13),width));actual=clauses[position:position+len(expected)];assert len(actual)==len(expected)
  for clause,scope in zip(actual,expected):
   assert len(clause)==width and all(type(v)is int and v>0 and v in byflag for v in clause);assert tuple(byflag[v] for v in clause)==scope
  position+=len(expected);class_counts[lower[mask]]+=len(expected);cardinality_literals+=sum(map(len,actual))
 assert position==len(clauses)==144040 and cardinality_literals==1205997 and sum(map(len,clauses))==1244529
 return flags_all,{'fresh_variables':3211,'xor_gates':3211,'xor_clauses':12844,'cardinality_clauses':131196,'signed_literals':1244529,'parity_assignments':parity_cases,'cardinality_clause_class_counts':dict(sorted(class_counts.items()))}

if __name__=='__main__':
 started=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();paths=['code/P_6_2/output_quotient_tail_support.py','code/P_6_2/audit_output_quotient_tail_support.py','code/P_6_2/output_profile.py','code/P_6_2/constraints.py','code/P_6_2/encode.py','proofs/P_6_2/output_quotient_tail_support/certificate.json'];before={f:sha(ROOT/f) for f in paths};data=json.loads(CERT.read_text());records=data['all_nonzero_quotient_words'];assert [r['coordinate_word'] for r in records]==list(range(1,256));assert all(r['representative_output_word']==2*r['coordinate_word'] for r in records);lower={r['coordinate_word']:r['lower'] for r in records};assert collections.Counter(lower.values())=={2:6,3:20,4:81,5:147,6:1}
 counts=0
 for L in range(2,7):
  scopes=[sum(2**i for i in c) for c in combinations(range(13),14-L)]
  for assignment in range(8192):assert all(assignment&scope for scope in scopes)==(assignment.bit_count()>=L);counts+=1
 toy,toyrows=encode_profile();assert toy.primary_variables==104 and toy.variables==3315;assert toyrows==[[1+8*r+i for i in range(8)] for r in range(13)];_,toyinfo=inspect(toy.clauses,toyrows,104,lower);calibrations=[]
 fullrows=[[193+11*(r+3)+(i+1) for i in range(8)] for r in range(13)]
 for start in [14552,18000]:
  full=output_quotient_tail_support_packet(start);assert full['variables']==start+3211 and full['lean_verified'] is False;_,info=inspect(full['clauses'],fullrows,start,lower);rename={fullrows[r][i]:toyrows[r][i] for r in range(13) for i in range(8)};rename.update({start+g:104+g for g in range(1,3212)});assert len(rename)==len(set(rename.values()))==3315
  for source,target in zip(full['clauses'],toy.clauses):assert [(1 if lit>0 else -1)*rename[abs(lit)] for lit in source]==target
  calibrations.append({'starting_variables':start,'ending_variables':full['variables'],**info,'all_144040_ordered_clauses_match_standalone_under_bijective_renaming':True})
 assert {f:sha(ROOT/f) for f in paths}==before
 out={'status':'INDEPENDENT_OUTPUT_LITERAL_PROFILE_AND_PROJECTION_AUDIT_PASSED','started_utc':started,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'reviewer_sha256':sha(Path(__file__)),'sources_sha256':before,'actual_output_degrees':list(range(1,9)),'full_tail_slots':list(range(3,16)),'all_nonzero_masks':255,'singleton_masks_reuse_primary_bits':8,'nonsingleton_masks_per_row':247,'subset_equivalence_assignments':counts,'standalone':{'primary_variables':104,'variables':3315,**toyinfo},'full_packet_calibrations':calibrations,'profile_sat_does_not_assert_tensor_rank_sixteen':True,'scope':'Exact complete255mask DAG and cardinality/literal mapping plus standalone syntactic renaming. Native corroboration only; generic tensor support and Lean existential projection remain separate obligations.'}
 (HERE/'agent4_emitter_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
