#!/usr/bin/env python3
"""Export all64 complete near domains and the48+6+10 rep27 partition."""
from pathlib import Path
import argparse,json,hashlib,importlib.util
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_rep27_mode_reduction18';ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep27_mode_reduction18');a=ap.parse_args();out=a.output;out.mkdir(parents=True,exist_ok=True)
p=P/'data.json';assert hashlib.sha256(p.read_bytes()).hexdigest()=='976cf8a4bd6577ff01cf657a495720694d1d6a5ac3f9442c55db365e18815778';d=json.loads(p.read_text())
for p,h in d['dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
sp=importlib.util.spec_from_file_location('frozen_rep27_primary',R/'proofs/sl3_F_2/flag_middle_ten_minor_obstruction18/verify.py');V=importlib.util.module_from_spec(sp);sp.loader.exec_module(V)
first=d['fixed_first'];records=d['all64_near_orientation_choices'];near=[g for g in V.D.GEOMETRY if g['local']in d['near_input_order']];assert len(near)==6 and not records[0]['full_domains']['tight'];domains=[];ids={};tables=[]
for mode in ['U','V']:
 table=[]
 for m,r in enumerate(records):
  row=[]
  for t,q in enumerate(first):
   raw=[z for f,g in enumerate(near) if bool(m>>f&1)==(mode=='U') and V.parity(q,g['local']) for z in g['radical_basis']];eq=tuple(sorted(set(z>>1 for z in raw)));basis=tuple(b>>1 for b in r['full_domains'][mode][t]['basis_covectors8']);assert set(V.D.span(basis))=={v for v in range(128)if all(not V.parity(v,z)for z in eq)};key=(eq,basis)
   if key not in ids:ids[key]=len(domains);domains.append(key)
   row.append(ids[key])
  table.append(row)
 tables.append(table)
N=len(domains);ln=lambda a:'['+','.join(map(str,a))+']';vec=lambda a:'!['+','.join(map(str,a))+']'
s='''import sl3_F_2.flag_near5_exclusion18.LinearDomains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
namespace Sl3Rank.BinaryMinor.Rep27Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
structure NearInput27 where
 input : Fin 16
 physical : ℕ
 rank : ℕ
 kernelInputs : List ℕ

def nearInputs27 : Fin 6 → NearInput27 := '''+vec(['⟨'+','.join(map(str,[g['local'],g['physical'],g['rank']]))+','+ln(g['radical_basis'])+'⟩'for g in near])+'''
def choice27 (m : Fin 64) (f : Fin 6) : Bool := m.val.testBit f.val

def rawConstraints27 (m : Fin 64) (side : Bool) (t : Fin 13) : List ℕ :=
 (List.finRange 6).flatMap (fun f => if choice27 m f=side ∧
   incidenceFlags (nearInputs27 f).input (firstCodes 27 t)=true then (nearInputs27 f).kernelInputs else [])

def domains27 : Fin '''+str(N)+''' → LinearDomain7 := '''+vec(['⟨'+ln(e)+','+ln(b)+'⟩'for e,b in domains])+'''
def slotDomainB27 : Fin 64 → Fin 13 → Fin '''+str(N)+''' := '''+vec([vec(row)for row in tables[0]])+'''
def slotDomainC27 : Fin 64 → Fin 13 → Fin '''+str(N)+''' := '''+vec([vec(row)for row in tables[1]])+'''
def domainAt27 (m : Fin 64) (side : Bool) (t : Fin 13) : LinearDomain7 :=
 domains27 (if side then slotDomainB27 m t else slotDomainC27 m t)
def basisAt27 (m : Fin 64) (side : Bool) (t : Fin 13) : List ℕ := (domainAt27 m side t).basisMasks

theorem near_geometry27 : ∀ f : Fin 6,(nearInputs27 f).physical=physical (nearInputs27 f).input ∧
 codeWeight 27 (nearInputs27 f).input=(nearInputs27 f).rank+1 ∧
 rankRows 8 (List.ofFn (contrRows (nearInputs27 f).physical))=(nearInputs27 f).rank ∧
 ∀ z∈(nearInputs27 f).kernelInputs,z<256 ∧ kernel8 (nearInputs27 f).physical z=true := by decide +kernel

theorem complete_choices27 : ∀ ch : Fin 6 → Bool,∃ m : Fin 64,∀ f,choice27 m f=ch f := by decide +kernel
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.complete_choices27
''';(out/'DomainData.lean').write_text(s)
for i in range((N+23)//24):
 lo=24*i;hi=min(N,lo+24);(out/f'DomainCheck{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep27Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem domain_good_{i:02} : ∀ d : Fin {N},{lo}≤d.val → d.val<{hi} → (domains27 d).good := by decide +kernel
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.domain_good_{i:02}
''')
for i in range(8):
 (out/f'DomainEquation{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep27Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem domain_equations_{i:02} : ∀ m : Fin 64,{8*i}≤m.val → m.val<{8*i+8} →
 ∀ side : Bool,∀ t : Fin 13,((domainAt27 m side t).equations.all
  (fun z => decide (z∈(rawConstraints27 m side t).map (fun w => w/2))))=true := by decide +kernel
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.domain_equations_{i:02}
''')
# Alllinear functionals and elementary paired-point witness values.
seps=[r.get('separator196',0)for r in records];caps=[r for r in records if r['kind']=='PAIRED_POINT_CAPACITY'];ret=[r['choice']for r in records if r['kind']=='RETAINED_OLD_MINOR'];assert len(ret)==10
s='''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainData
import sl3_F_2.flag_near5_exclusion18.TwoModeSeparator
import sl3_F_2.flag_near5_exclusion18.SpanCapacity
namespace Sl3Rank.BinaryMinor.Rep27Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000

def literalTarget196 : Tensor3 (Fin 4) (Fin 7) (Fin 7) := fun k i j => bitF target196 (49*k.val+7*i.val+j.val)
def separators27 : Fin 64 → ℕ := '''+vec(seps)+'''
def capacitySide27 : Fin 64 → Bool := '''+vec(['true'if r.get('mode')=='U'else'false'for r in records])+'''
def capacityPoint27 : Fin 64 → ℕ := '''+vec([r['physical_pair'][0]//2 if 'physical_pair'in r else 0 for r in records])+'''
def retainedChoices27 : Fin 10 → Fin 64 := '''+vec(ret)+'''
def separatorGood27 (m : Fin 64) : Prop :=
 tensorFunctional (separators27 m) literalTarget196=1 ∧
 ∀ t : Fin 13,(basisAt27 m true t).all (fun u => (basisAt27 m false t).all
   (fun v => decide (vec 7 u ⬝ᵥ (separatorMatrix (separators27 m)
     (vec 4 (firstCodes 27 t).val)*ᵥ vec 7 v)=0)))=true
instance (m : Fin 64) : Decidable (separatorGood27 m) := by unfold separatorGood27;infer_instance

theorem partition27 : ∀ m : Fin 64,separators27 m≠0 ∨
 (capacityPoint27 m∈([33,49] : List ℕ) ∧
   basisCapacity7 (basisAt27 m (capacitySide27 m)) (vec 7 (capacityPoint27 m))≤2) ∨
 ∃ i : Fin 10,retainedChoices27 i=m := by decide +kernel
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.partition27
''';(out/'SeparatorData.lean').write_text(s)
for i in range(8):
 (out/f'SeparatorCheck{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorData
namespace Sl3Rank.BinaryMinor.Rep27Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem separator_good_{i:02} : ∀ m : Fin 64,{8*i}≤m.val → m.val<{8*i+8} →
 separators27 m≠0 → separatorGood27 m := by decide +kernel
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.separator_good_{i:02}
''')
(out/'export_receipt.json').write_text(json.dumps(dict(unique_domains=N,slots=1664,near=[g['local']for g in near],linear=48,paired_capacity=6,retained_choices=ret),indent=2)+'\n');print(N,'complete domains;48linear/6paired/10retained')
