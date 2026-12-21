"""Read-only independent literal original-source two-minor Lean audit."""
from pathlib import Path
from itertools import product,combinations
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
BASE=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18'
STD={'propext','Classical.choice','Quot.sound'}
RECEIPT='d7dfd14e730be13f66354acd6da9a317659068cbfe57a4d81a5cba1b12526ead'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def pmul(a,b):
 r=set()
 for x,y in product(a,b):
  z=x|y
  if z in r:r.remove(z)
  else:r.add(z)
 return r
def main():
 st=time.monotonic();rp=L/'first_verification.json';assert sha(rp)==RECEIPT;d=read(rp);pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin(str(rp.relative_to(ROOT)),RECEIPT)
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,a in d['rebuilt_objects_and_logs'].items():
  pin(a['olean_path'],a['olean_sha256']);pin(a['log_path'],a['log_sha256']);t=(ROOT/a['log_path']).read_text()
  assert 'error:'not in t and 'sorryAx'not in t
  for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",t,re.S):assert n not in gates;gates[n]={x.strip()for x in raw.split(',')}
 assert len(gates)==2 and {n:sorted(a)for n,a in gates.items()}==d['exact_public_axiom_gates'] and all(a==STD for a in gates.values())
 assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None
 assert not d['all_6974_minor_constant_cases_proved']and not d['actual_selected_profile_normalization_proved']and not d['actual_whole_SEM12_point6_exclusion_proved']
 leaf=(L/'OneRoundMinor6_8_9.lean').read_text();assert not re.search(r'\b(sorry|axiom|native_decide)\b',leaf)
 def array(name):return json.loads(re.search(r'\b'+name+r'\s*:=\s*(!\[[^\n]+\])',leaf).group(1).replace('!',''))
 q,U,V,free=array('profiles'),array('left'),array('right'),array('freeAt')
 assert len(q)==len(U)==len(V)==12 and all(len(b)==5 for b in U+V)
 assert free==[37,42,56,61,81,86,112,117,137,142] and len(set(free))==10 and all(0<=j<300 for j in free)
 ins=read(ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json')
 assert q==ins['representatives40'][6]['first_W12'];W=ins['W_basis'];N=ins['AnnW_basis'];a,c=[ins['coupled_line_opposite_span_choices27'][j]for j in(8,9)]
 ds={r['y']:r['basis']for r in ins['exact_remainder_spans9']}
 ext=lambda z:xor(W[h]for h in range(4)if z>>h&1)
 assert U==[(N+[ext(a['line_W4'])]if z&4 else ds[c['y']])for z in q]
 assert V==[(N+[ext(c['line_W4'])]if z&4 else ds[a['y']])for z in q]
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 assert sha(hp)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
 s=importlib.util.spec_from_file_location('multi_minor_independent_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 equations=[]
 for h,i,k in product(range(4),range(8),range(8)):
  row=sum(((q[t]>>h&1)*(U[t][j]>>i&1)*(V[t][l]>>k&1))<<(25*t+5*j+l)for t,j,l in product(range(12),range(5),range(5)))
  equations.append((row,A.tau(1<<i,W[h],1<<k)))
 target=sum(rhs<<j for j,(row,rhs)in enumerate(equations));targetsrc=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text()
 assert target==int(re.search(r'def canonicalTargetCode\s*:\s*ℕ\s*:=\s*(\d+)',targetsrc).group(1))
 assert rank(row for row,rhs in equations)==148 and rank(row|(rhs<<300)for row,rhs in equations)==148
 readouts=[(int(mask),int(form),list(map(int,refs.split(','))))for mask,form,refs in re.findall(r'⟨(\d+),(\d+),\[([0-9,]+)\]⟩',leaf)]
 # Parse the displayed original-slot labels without interpreting Lean.
 labels=[tuple(map(int,z.strip('⟩').split(',')))for z in re.findall(r'⟨([0-9,]+)⟩',re.search(r'labels := !\[([^\n]+)\]',leaf).group(1))]
 assert labels==[(9,1,2,1,2),(9,1,3,1,2)] and len(readouts)==8
 pairs=list(combinations(range(5),2));minorids=[100*t+10*pairs.index((i,j))+pairs.index((k,l))for t,i,j,k,l in labels];assert minorids==[944,954]
 polys=[];recovered=[];refsused=set()
 for n,(mask,form,refs)in enumerate(readouts):
  t,i0,i1,k0,k1=labels[n//4];i,k=[(i0,k0),(i0,k1),(i1,k0),(i1,k1)][n%4];coordinate=25*t+5*i+k
  assert mask==1<<coordinate and form<1<<11 and all(0<=j<256 for j in refs)
  scatter=xor(1<<free[j]for j in range(10)if form>>(j+1)&1)
  assert xor(equations[j][0]for j in refs)==mask^scatter and xor(equations[j][1]for j in refs)==form&1
  poly={frozenset({free[j]})for j in range(10)if form>>(j+1)&1}
  if form&1:poly.add(frozenset())
  polys.append(poly);recovered.append(coordinate);refsused.update(refs)
 allminor=set()
 for offset in(0,4):allminor^=pmul(polys[offset],polys[offset+3])^pmul(polys[offset+1],polys[offset+2])
 assert allminor=={frozenset()}
 # Independently check the entire compact Boolean polynomial as a control.
 for z in range(1<<10):
  values=[(form&1)^((form>>1&z).bit_count()%2)for mask,form,refs in readouts]
  assert xor(values[o]*values[o+3]^values[o+1]*values[o+2]for o in(0,4))==1
 certificate=[]
 for shard in BASE.glob('certificates_shard*.json'):certificate.extend(c for c in read(shard)['cases']if c['case']==[6,8,9])
 assert len(certificate)==1;c=certificate[0]
 assert c['leaf']=='MINOR_CONSTANT_ONE'and not c['diagonal_all_six']and len(c['initial_free'])==152 and set(free)<=set(c['initial_free'])and c['rounds']==[{'parameter_count':152,'constant_one_hint':[944,954]}]
 assert 'by decide +kernel'in leaf and 'restrictionTarget canonicalW'in leaf and 'rw [← canonical_target_eq]'in leaf
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_FIRST_TWO_ORIGINAL_SLOT_MINOR_TARGET_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_receipt_sha256=RECEIPT,authenticated_unique_file_pins=len(pins),exact_STD3_axiom_gates=2,new_native_premises=0,literal_case=[6,8,9],original_minor_indices=minorids,full_actual_coefficient_rows_reconstructed=256,actual_source_row_rank=148,original_affine_nullity=152,compact_literal_original_source_coordinates=free,readouts_recovered_by_independent_actual_row_XORs=len(readouts),distinct_reconstructed_cited_rows=sorted(refsused),original_minor_source_coordinates=recovered,Boolean_polynomial_XOR_is_constant_one=True,compact_assignment_checks=1024,same_original300_vector_and_full_factor_domains_preserved=True,no_RREF_completeness_or_replacement_factor_premise=True,no_primary_exporter_or_certificate_verifier_imported=True,no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,all_nonlinear_cases_proved=False,actual_whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
