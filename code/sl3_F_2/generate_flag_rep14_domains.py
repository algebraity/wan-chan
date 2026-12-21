#!/usr/bin/env python3
"""Export complete rep14 full-domain records for kernel checking; no solver is used."""
from pathlib import Path
import argparse,importlib.util,itertools,json,hashlib
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18');args=ap.parse_args();out=args.output;out.mkdir(parents=True,exist_ok=True)
primary=json.loads((R/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/data.json').read_text())
assert hashlib.sha256((R/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/data.json').read_bytes()).hexdigest()=='668ef6a86dcc755cf425c54b6b0fc5e6fe2b37335ed2a4316ea952b4ec08ace9'
for path,digest in primary['dependencies'].items():assert hashlib.sha256((R/path).read_bytes()).hexdigest()==digest,path
p=R/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/verify.py';sp=importlib.util.spec_from_file_location('rep14_primary',p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
first=m.select(14);base=m.V.D.branch_domains(first,0);ff=m.S.flags();tight=[r for r in m.V.D.GEOMETRY if r['local'] in base['tight']];options=[m.S.options(r['radical_basis']) for r in ff];assert [[r['mask'] for r in o] for o in options]==[[2,4,6,8,10,12,14]]*3
mode=m.mode_table(first,base,'U');domains=[];ids={};table=[]
for ci,choice in enumerate(itertools.product(*options)):
 row=[]
 for t,q in enumerate(first):
  raw=[r for p in tight if m.V.parity(q,p['local']) for r in p['radical_basis']]+[r for p,c in zip(ff,choice) if m.V.parity(q,p['local']) for r in c['kernel_inputs']]
  eq=tuple(sorted(set(r>>1 for r in raw)));basis=tuple(b>>1 for b in mode[ci]['domains'][t]);assert set(m.V.D.span(basis))=={b for b in range(128) if all(not m.V.parity(b,r) for r in eq)}
  key=(eq,basis)
  if key not in ids:ids[key]=len(domains);domains.append(key)
  row.append(ids[key])
 table.append(row)
assert len(domains)==231 and len(table)==343
vec=lambda xs:'!['+','.join(map(str,xs))+']';lst=lambda xs:'['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_near5_exclusion18.LinearDomains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.SevenLines
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

structure TightInput where
  input : Fin 16
  physical : ℕ
  rank : ℕ
  kernelInputs : List ℕ

def tightInputs14 : List TightInput := ['''+','.join('⟨'+','.join(map(str,[p['local'],p['physical'],p['rank']]))+','+lst(p['radical_basis'])+'⟩' for p in tight)+''']

def flagInputs14 : Fin 3 → Fin 16 := '''+vec([p['local'] for p in ff])+'''
def flagRecords14 : Fin 3 → FlagRec := !['''+','.join('⟨'+str(p['physical'])+','+lst(p['radical_basis'])+'⟩' for p in ff)+''']
def lineKernels14 : Fin 3 → Fin 7 → List ℕ := !['''+','.join('!['+','.join(lst(r['kernel_inputs']) for r in opts)+']' for opts in options)+''']

def choiceIndex14 (a b c : Fin 7) : Fin 343 := ⟨49*a.val+7*b.val+c.val,by omega⟩
def choiceVector14 (a b c : Fin 7) : Fin 3 → Fin 7 := ![a,b,c]

def rawConstraints14 (ch : Fin 3 → Fin 7) (t : Fin 13) : List ℕ :=
  tightInputs14.flatMap (fun p => if incidenceFlags p.input (firstCodes 14 t)=true then p.kernelInputs else []) ++
  (List.finRange 3).flatMap (fun f => if incidenceFlags (flagInputs14 f) (firstCodes 14 t)=true
    then lineKernels14 f (ch f) else [])

def domains14 : Fin 231 → LinearDomain7 := !['''+','.join('⟨'+lst(eq)+','+lst(bs)+'⟩' for eq,bs in domains)+''']
def slotDomain14 : Fin 343 → Fin 13 → Fin 231 := !['''+','.join(vec(r) for r in table)+''']

theorem tightGeometry14 : ∀ p∈tightInputs14,p.physical=physical p.input ∧
    codeWeight 14 p.input=p.rank ∧ rankRows 8 (List.ofFn (contrRows p.physical))=p.rank ∧
    ∀ z∈p.kernelInputs,z<256 ∧ kernel8 p.physical z=true := by decide +kernel

theorem flagGeometry14 : ∀ f : Fin 3,flagRecords14 f∈flagRecords ∧
    (flagRecords14 f).x=physical (flagInputs14 f) ∧
    (flagRecords14 f).x∈([1,2,3,32,33] : List ℕ) ∧ codeWeight 14 (flagInputs14 f)=6 := by decide +kernel

theorem lineKernelGeometry14 : ∀ f : Fin 3,∀ k : Fin 7,∀ z∈lineKernels14 f k,z<256 ∧
    ∃ q : Fin 16,vec 8 z=vec 4 q.val ᵥ* rows (flagRecords14 f) ∧
      vec 4 (sevenLineMasks k) ⬝ᵥ vec 4 q.val=0 := by decide +kernel

end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.lineKernelGeometry14

'''
(out/'DomainData.lean').write_text(s)
for i in range(7):
 s=f'''import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainData
namespace Sl3Rank.BinaryMinor.Rep14Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem domain_equations_{i:02d} : ∀ b c : Fin 7,∀ t : Fin 13,
    ((domains14 (slotDomain14 (choiceIndex14 {i} b c) t)).equations.all
      (fun z => decide (z∈(rawConstraints14 (choiceVector14 {i} b c) t).map (fun w => w/2))))=true := by
  decide +kernel
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.domain_equations_{i:02d}
''';(out/f'DomainEquation{i:02d}.lean').write_text(s)
for i in range(8):
 a=32*i;b=min(231,32*(i+1));s=f'''import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainData
namespace Sl3Rank.BinaryMinor.Rep14Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem domain_good_{i:02d} : ∀ d : Fin 231,{a}≤d.val → d.val<{b} → (domains14 d).good := by
  decide +kernel
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.domain_good_{i:02d}
''';(out/f'DomainCheck{i:02d}.lean').write_text(s)
(out/'export_receipt.json').write_text(json.dumps(dict(unique_domains=len(domains),slot_records=343*13,line_masks=[2,4,6,8,10,12,14],tight=[p['local'] for p in tight],flag=[p['local'] for p in ff],primary_sha256=hashlib.sha256(p.read_bytes()).hexdigest()),indent=2)+'\n')
print(len(domains),'domains;343x13 membership records')
