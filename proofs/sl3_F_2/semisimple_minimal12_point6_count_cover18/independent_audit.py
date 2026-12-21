"""Read-only conditional count caps and complete bounded-tuple Lean review."""
from pathlib import Path
from itertools import product,combinations
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
STD={'propext','Classical.choice','Quot.sound'};TWO={'propext','Quot.sound'}
SUBJECTS={'bounds_verification.json':'d67b6032a7bea817638c20398cc98bc9cf735d58149b4b14daf188bde510b15a','composition_verification.json':'5246c4caa9398de35e7e94e91bef101b0fc13588610697a3e13c22707e638e78'}
CAPS=[2,2,1,2,2,2,1,2,1,1,2,2,2,2,1]
ODD=[3,4,5,6,11,12,13,14];EVEN=[0,1,2,7,8,9,10]
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def parse(s):
 s=s.replace(' ','');left,op,right=re.fullmatch(r'(.+?)(=|≤)(.+)',s).groups()
 if left.isdigit():return(tuple(map(int,re.findall(r'n(\d+)',right))),'ge',int(left))
 return(tuple(map(int,re.findall(r'n(\d+)',left))),'eq'if op=='='else'le',int(right))
def comp(total,k):
 if k==0:
  if total==0:yield()
 else:
  for n in range(total+1):
   for rest in comp(total-n,k-1):yield(n,)+rest
def main():
 st=time.monotonic();pins={};reports=[]
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for filename,h in SUBJECTS.items():
  rp=L/filename;assert sha(rp)==h;d=read(rp);pin(str(rp.relative_to(ROOT)),h)
  for field,value in d.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,ph in value.items():
     if isinstance(ph,str)and re.fullmatch('[a-f0-9]{64}',ph):pin(p,ph)
  gates={}
  for source,a in d['rebuilt_objects_and_logs'].items():
   pin(a['olean_path'],a['olean_sha256']);pin(a['log_path'],a['log_sha256']);t=(ROOT/a['log_path']).read_text()
   assert 'error:'not in t and 'sorryAx'not in t and not re.search(r'\b(sorry|axiom|native_decide)\b',(ROOT/source).read_text())
   for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",t,re.S):assert n not in gates;gates[n]={x.strip()for x in raw.split(',')}
   for n in re.findall(r"'([^']+)' does not depend on any axioms",t):assert n not in gates;gates[n]=set()
  assert {n:sorted(a)for n,a in gates.items()}==d['exact_public_axiom_gates']
  for n,a in gates.items():assert a==(set()if n.endswith('bounded_composition_sizes')else TWO if n.endswith(('pencil_counts_small','necessary_counts_small','necessary_counts_fit'))else STD)
  assert d['new_native_premises']==0 and not d['actual_decomposition_to_count_premises_proved']and not d['actual_count853_or268_cover_proved']and not d['actual_selected_profile_normalization_proved']and not d['actual_whole_SEM12_point6_exclusion_proved']
  assert d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None
  reports.append(dict(receipt=filename,receipt_sha256=h,exact_axiom_gates=len(gates),fresh_sources=d['fresh_sources_compiled']))
 src=(L/'NatBounds.lean').read_text();bounded=(L/'BoundedCompositions.lean').read_text()
 diagpath=ROOT/'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
 assert sha(diagpath)=='959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7';diag=read(diagpath)
 def predicate(name):
  text=src.split('def '+name+' ',1)[1].split(': Prop :=',1)[1].split('\n\n',1)[0]
  return[parse(x)for x in re.findall(r'\((n [^()]+|\d+≤n [^()]+)\)',text)]
 necessary,pencil=predicate('NecessaryCounts'),predicate('PencilCounts')
 expected=[(tuple(ODD),'eq',6),(tuple(EVEN),'eq',6)]
 for v,floor in enumerate(diag['point_floors15'],1):expected.append((tuple(q-1 for q in range(1,16)if(q&v).bit_count()%2),'ge',floor))
 for r in diag['all35_actual_pencil_records']:expected.append((tuple(q-1 for q in r['zero_covectors']),'le',12-r['lower']))
 assert necessary==expected and len(necessary)==52 and pencil==expected[:2]+expected[17:] and len(pencil)==37
 # Reconstruct all 35 two-plane/annihilator-triple pairs independently.
 planes={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)};assert len(planes)==35
 assert {tuple(r['local_points'])for r in diag['all35_actual_pencil_records']}==planes
 for r in diag['all35_actual_pencil_records']:
  zeros=tuple(q for q in range(1,16)if all((q&v).bit_count()%2==0 for v in r['local_points']))
  assert zeros==tuple(r['zero_covectors'])and len(zeros)==3
 # Source-level check that every helper uses only exact totals and pencil
 # inequalities, followed by the exact kernel-checked Omega implication.
 helpercount=0
 for i,body in re.findall(r'theorem small_bound_(\d+) (.*?)(?=\ntheorem|\nend)',src,re.S):
  i=int(i);hyp=[(int(j),parse(s))for j,s in re.findall(r'\(h(\d+) : ([^()]+)\)',body)]
  assert hyp and all(j in[0,1]+list(range(17,52))and s==expected[j]for j,s in hyp)
  assert f': n {i}≤{CAPS[i]} := by\n  omega'in body;helpercount+=1
 assert helpercount==15
 # Complete independent finite check before imposing any multiplicity cap:
 # all natural tuples satisfying the two totals lie in these weak compositions.
 odd=list(comp(6,8));even=list(comp(6,7));assert len(odd)==1716 and len(even)==924
 projodd=[[(j,ODD.index(j))for j in inds if j in ODD]for inds,op,b in pencil[2:]]
 projeven=[[(j,EVEN.index(j))for j in inds if j in EVEN]for inds,op,b in pencil[2:]]
 bs=[b for inds,op,b in pencil[2:]]
 eo=[(z,tuple(sum(z[t]for j,t in ix)for ix in projodd))for z in odd]
 ee=[(z,tuple(sum(z[t]for j,t in ix)for ix in projeven))for z in even]
 checked=0;valid=0;maxseen=[0]*15
 for a,ac in eo:
  for b,bc in ee:
   checked+=1
   if all(x+y<=cap for x,y,cap in zip(ac,bc,bs)):
    n=[0]*15
    for i,x in zip(ODD,a):n[i]=x
    for i,x in zip(EVEN,b):n[i]=x
    assert all(x<=cap for x,cap in zip(n,CAPS));valid+=1;maxseen=[max(x,y)for x,y in zip(maxseen,n)]
 assert checked==1585584 and maxseen==CAPS
 # An independent Cartesian-product enumerator, rather than a recursive
 # reimplementation of the Lean bounded-composition routine.
 oc=[CAPS[i]for i in ODD];ec=[CAPS[i]for i in EVEN]
 oddbounded={z for z in product(*(range(c+1)for c in oc))if sum(z)==6}
 evenbounded={z for z in product(*(range(c+1)for c in ec))if sum(z)==6}
 assert(len(oddbounded),len(evenbounded),len(oddbounded)*len(evenbounded))==(483,131,63273)
 for name,value in(('oddCaps',oc),('evenCaps',ec)):
  assert json.loads(re.search(r'def '+name+r' : List ℕ := (\[[0-9,]+\])',bounded).group(1))==value
 for a,b in product(oddbounded,evenbounded):
  n=[b[0],b[1],b[2],a[0],a[1],a[2],a[3],b[3],b[4],b[5],b[6],a[4],a[5],a[6],a[7]]
  assert tuple(n[i]for i in ODD)==a and tuple(n[i]for i in EVEN)==b
 for needle in('induction cs generalizing xs','List.mem_flatMap.2','List.mem_map.2','exact ih xs hfit.2','join_odd_even','necessary_counts_small n h','boundedCompositions_complete oddCaps','boundedCompositions_complete evenCaps','by decide +kernel'):
  assert needle in bounded
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_CONDITIONAL_COUNT_CAPS_AND_COMPLETE_BOUNDED_INPUT_COVER_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_reviews=reports,authenticated_unique_file_pins=len(pins),exact_public_axiom_gates=7,new_native_premises=0,conditional_total_equations=2,explicit_pencil_inequalities=35,additional_explicit_point_floors=15,exact_integer_cap_vector=CAPS,helpers_using_only_totals_and_pencils=15,unbounded_two_total_natural_tuples_independently_checked=checked,finite_pencil_only_calibration_valid_tuples=valid,multiplicity_caps_derived_without_assuming_them=True,odd_bounded_tuple_count=483,even_bounded_tuple_count=131,complete_conditional_candidate_pairs=63273,all_candidate_pair_reconstructions_checked=True,generic_enumerator_completeness_reviewed=True,closed_Lean_size_gate_has_no_axioms=True,no_LP_or_solver_or_numerical_oracle_imported=True,actual_decomposition_to_count_premises_proved=False,actual_count853_or268_cover_proved=False,actual_selected_profile_normalization_proved=False,actual_whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
