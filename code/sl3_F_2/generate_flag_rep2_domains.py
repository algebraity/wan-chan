#!/usr/bin/env python3
"""Export complete rep2 full-domain records for kernel checking; no solver is used."""
from pathlib import Path
import argparse,importlib.util,itertools,json,hashlib
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep2_mode_reduction18');args=ap.parse_args();out=args.output;out.mkdir(parents=True,exist_ok=True)
primary=json.loads((R/'proofs/sl3_F_2/flag_middle_ten_rep2_mode_reduction18/data.json').read_text())
assert hashlib.sha256((R/'proofs/sl3_F_2/flag_middle_ten_rep2_mode_reduction18/data.json').read_bytes()).hexdigest()=='64d7c51f6260d4d8bf879c044656b02959193d63f574d570f40c40a2d8348056'
for path,digest in primary['dependencies'].items():assert hashlib.sha256((R/path).read_bytes()).hexdigest()==digest,path
p=R/'proofs/sl3_F_2/flag_middle_ten_rep2_mode_reduction18/verify.py';sp=importlib.util.spec_from_file_location('rep2_primary',p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
m.F.select_case(2);first=m.F.FIRST;base=m.F.V.D.branch_domains(first,0);tight=[r for r in m.F.V.D.GEOMETRY if r['local'] in base['tight']];ff=m.F.flags();options=[m.F.options(r['radical_basis']) for r in ff];assert [[r['mask']for r in o]for o in options]==[[2,4,6,8,10,12,14]]*3
mode=primary['all343_single_mode_choices'];domains=[];ids={};table=[]
for ci,choice in enumerate(itertools.product(*options)):
 row=[]
 for t,q in enumerate(first):
  raw=[r for z in tight if m.F.V.parity(q,z['local']) for r in z['radical_basis']]+[r for z,c in zip(ff,choice) if m.F.V.parity(q,z['local']) for r in c['kernel_inputs']]
  eq=tuple(sorted(set(r>>1 for r in raw)));basis=tuple(b>>1 for b in mode[ci]['chosen_mode_full_domains'][t]);assert set(m.F.V.D.span(basis))=={b for b in range(128) if all(not m.F.V.parity(b,r) for r in eq)}
  key=(eq,basis)
  if key not in ids:ids[key]=len(domains);domains.append(key)
  row.append(ids[key])
 table.append(row)
N=len(domains);assert len(table)==343
vec=lambda xs:'!['+','.join(map(str,xs))+']';lst=lambda xs:'['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_near5_exclusion18.LinearDomains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.SevenLines
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
namespace Sl3Rank.BinaryMinor.Rep2Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

structure TightInput where
  input : Fin 16
  physical : ℕ
  rank : ℕ
  kernelInputs : List ℕ

def tightInputs2 : List TightInput := ['''+','.join('⟨'+','.join(map(str,[p['local'],p['physical'],p['rank']]))+','+lst(p['radical_basis'])+'⟩' for p in tight)+''']

def flagInputs2 : Fin 3 → Fin 16 := '''+vec([p['local'] for p in ff])+'''
def flagRecords2 : Fin 3 → FlagRec := !['''+','.join('⟨'+str(p['physical'])+','+lst(p['radical_basis'])+'⟩' for p in ff)+''']
def lineKernels2 : Fin 3 → Fin 7 → List ℕ := !['''+','.join('!['+','.join(lst(r['kernel_inputs']) for r in opts)+']' for opts in options)+''']

def choiceIndex2 (a b c : Fin 7) : Fin 343 := ⟨49*a.val+7*b.val+c.val,by omega⟩
def choiceVector2 (a b c : Fin 7) : Fin 3 → Fin 7 := ![a,b,c]

def rawConstraints2 (ch : Fin 3 → Fin 7) (t : Fin 13) : List ℕ :=
  tightInputs2.flatMap (fun p => if incidenceFlags p.input (firstCodes 2 t)=true then p.kernelInputs else []) ++
  (List.finRange 3).flatMap (fun f => if incidenceFlags (flagInputs2 f) (firstCodes 2 t)=true
    then lineKernels2 f (ch f) else [])

def domains2 : Fin {N} → LinearDomain7 := !['''+','.join('⟨'+lst(eq)+','+lst(bs)+'⟩' for eq,bs in domains)+''']
def slotDomain2 : Fin 343 → Fin 13 → Fin {N} := !['''+','.join(vec(r) for r in table)+''']

theorem tightGeometry2 : ∀ p∈tightInputs2,p.physical=physical p.input ∧
    codeWeight 2 p.input=p.rank ∧ rankRows 8 (List.ofFn (contrRows p.physical))=p.rank ∧
    ∀ z∈p.kernelInputs,z<256 ∧ kernel8 p.physical z=true := by decide +kernel

theorem flagGeometry2 : ∀ f : Fin 3,flagRecords2 f∈flagRecords ∧
    (flagRecords2 f).x=physical (flagInputs2 f) ∧
    (flagRecords2 f).x∈([1,2,3,32,33] : List ℕ) ∧ codeWeight 2 (flagInputs2 f)=6 := by decide +kernel

theorem lineKernelGeometry2 : ∀ f : Fin 3,∀ k : Fin 7,∀ z∈lineKernels2 f k,z<256 ∧
    ∃ q : Fin 16,vec 8 z=vec 4 q.val ᵥ* rows (flagRecords2 f) ∧
      vec 4 (sevenLineMasks k) ⬝ᵥ vec 4 q.val=0 := by decide +kernel

end Sl3Rank.BinaryMinor.Rep2Domains
#print axioms Sl3Rank.BinaryMinor.Rep2Domains.lineKernelGeometry2

'''
s=s.replace('{N}',str(N))
(out/'DomainData.lean').write_text(s)
for i in range(7):
 s=f'''import sl3_F_2.flag_middle_ten_rep2_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep2Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem domain_equations_{i:02d} : ∀ b c : Fin 7,∀ t : Fin 13,
    ((domains2 (slotDomain2 (choiceIndex2 {i} b c) t)).equations.all
      (fun z => decide (z∈(rawConstraints2 (choiceVector2 {i} b c) t).map (fun w => w/2))))=true := by
  decide +kernel
end Sl3Rank.BinaryMinor.Rep2Domains
#print axioms Sl3Rank.BinaryMinor.Rep2Domains.domain_equations_{i:02d}
''';(out/f'DomainEquation{i:02d}.lean').write_text(s)
for i in range((N+31)//32):
 a=32*i;b=min(N,32*(i+1));s=f'''import sl3_F_2.flag_middle_ten_rep2_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep2Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem domain_good_{i:02d} : ∀ d : Fin {N},{a}≤d.val → d.val<{b} → (domains2 d).good := by
  decide +kernel
end Sl3Rank.BinaryMinor.Rep2Domains
#print axioms Sl3Rank.BinaryMinor.Rep2Domains.domain_good_{i:02d}
''';(out/f'DomainCheck{i:02d}.lean').write_text(s)
(out/'export_receipt.json').write_text(json.dumps(dict(unique_domains=len(domains),slot_records=343*13,line_masks=[2,4,6,8,10,12,14],tight=[p['local'] for p in tight],flag=[p['local'] for p in ff],primary_sha256=hashlib.sha256(p.read_bytes()).hexdigest()),indent=2)+'\n')
print(len(domains),'domains;343x13 membership records')
