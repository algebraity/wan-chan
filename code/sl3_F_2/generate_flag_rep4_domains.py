#!/usr/bin/env python3
"""Export all rep4 full near/line domains and linear coefficient witnesses."""
from pathlib import Path
import argparse,json,hashlib,importlib.util
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_rep4_mode_reduction18';ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep4_mode_reduction18');a=ap.parse_args();out=a.output;out.mkdir(parents=True,exist_ok=True)
f=P/'data.json';assert hashlib.sha256(f.read_bytes()).hexdigest()=='d05b37c6f0cba54e36cb797d762382e103dc115ac10fcd14724047fc8d2367e2';d=json.loads(f.read_text())
for p,h in d['immutable_dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
sp=importlib.util.spec_from_file_location('frozen_rep4_helper',R/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/verify.py');M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);V=M.V;first=M.select(4);rs=d['all64_near_orientation_records'];near=[g for g in V.D.GEOMETRY if g['local']in d['near_input_order']];tight=[g for g in V.D.GEOMETRY if g['local']in rs[0]['full_base_domains']['tight']];flag=d['single_FLAG6_input'];opts=M.S.options(flag['radical_basis']);ret=[r['near_choice']for r in rs if r['kind']=='COMPLETE_LINE_PAIRS'];assert ret==[5,21,26,37,42,58]
ln=lambda xs:'['+','.join(map(str,xs))+']';vec=lambda xs:'!['+','.join(map(str,xs))+']';domains=[];ids={}
def raw(m,mode,t):
 q=first[t];return [z for g in tight if V.parity(q,g['local']) for z in g['radical_basis']]+[z for i,g in enumerate(near) if bool(m>>i&1)==(mode=='U') and V.parity(q,g['local'])for z in g['radical_basis']]
def record(raw,bs):
 eq=tuple(sorted(set(z>>1 for z in raw)));basis=tuple(b>>1 for b in bs);assert set(V.D.span(basis))=={v for v in range(128)if all(not V.parity(v,z)for z in eq)};key=(eq,basis)
 if key not in ids:ids[key]=len(domains);domains.append(key)
 return ids[key]
base=[];lines=[]
for mode in ['U','V']:
 base.append([[record(raw(m,mode,t),r['full_base_domains'][mode][t]['basis_covectors8'])for t in range(13)]for m,r in enumerate(rs)])
 lines.append([[[record(raw(m,mode,t)+([*opts[k]['kernel_inputs']]if V.parity(first[t],flag['local'])else[]),rs[m]['all7_'+mode+'_choices'][k]['full_slot_domains'][t])for t in range(13)]for k in range(7)]for m in ret])
N=len(domains);s='''import sl3_F_2.flag_near5_exclusion18.LinearDomains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
namespace Sl3Rank.BinaryMinor.Rep4Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
structure Input4 where
 input : Fin 16
 physical : ℕ
 rank : ℕ
 kernelInputs : List ℕ

def tightInputs4 : List Input4 := '''+ln(['⟨'+','.join(map(str,[g['local'],g['physical'],g['rank']]))+','+ln(g['radical_basis'])+'⟩'for g in tight])+'''
def nearInputs4 : Fin 6 → Input4 := '''+vec(['⟨'+','.join(map(str,[g['local'],g['physical'],g['rank']]))+','+ln(g['radical_basis'])+'⟩'for g in near])+'''
def choice4 (m : Fin 64) (f : Fin 6) : Bool := m.val.testBit f.val

def rawBase4 (m : Fin 64) (side : Bool) (t : Fin 13) : List ℕ :=
 tightInputs4.flatMap (fun p => if incidenceFlags p.input (firstCodes 4 t)=true then p.kernelInputs else []) ++
 (List.finRange 6).flatMap (fun f => if choice4 m f=side ∧
   incidenceFlags (nearInputs4 f).input (firstCodes 4 t)=true then (nearInputs4 f).kernelInputs else [])

def flagInput4 : Fin 16 := '''+str(flag['local'])+'''
def flagRecord4 : FlagRec := ⟨'''+str(flag['physical'])+','+ln(flag['radical_basis'])+'''⟩
def lineKernels4 : Fin 7 → List ℕ := '''+vec([ln(o['kernel_inputs'])for o in opts])+'''
def retained4 : Fin 6 → Fin 64 := '''+vec(ret)+'''
def rawLine4 (i : Fin 6) (side : Bool) (k : Fin 7) (t : Fin 13) : List ℕ :=
 rawBase4 (retained4 i) side t ++ (if incidenceFlags flagInput4 (firstCodes 4 t)=true then lineKernels4 k else [])

def domains4 : Fin '''+str(N)+''' → LinearDomain7 := '''+vec(['⟨'+ln(e)+','+ln(b)+'⟩'for e,b in domains])+'''
def baseB4 : Fin 64 → Fin 13 → Fin '''+str(N)+''' := '''+vec([vec(row)for row in base[0]])+'''
def baseC4 : Fin 64 → Fin 13 → Fin '''+str(N)+''' := '''+vec([vec(row)for row in base[1]])+'''
def lineB4 : Fin 6 → Fin 7 → Fin 13 → Fin '''+str(N)+''' := '''+vec([vec([vec(row)for row in branch])for branch in lines[0]])+'''
def lineC4 : Fin 6 → Fin 7 → Fin 13 → Fin '''+str(N)+''' := '''+vec([vec([vec(row)for row in branch])for branch in lines[1]])+'''
def baseDomain4 (m : Fin 64) (side : Bool) (t : Fin 13) : LinearDomain7 :=
 domains4 (if side then baseB4 m t else baseC4 m t)
def lineDomain4 (i : Fin 6) (side : Bool) (k : Fin 7) (t : Fin 13) : LinearDomain7 :=
 domains4 (if side then lineB4 i k t else lineC4 i k t)
def baseBasis4 (m : Fin 64) (side : Bool) (t : Fin 13) := (baseDomain4 m side t).basisMasks
def lineBasis4 (i : Fin 6) (side : Bool) (k : Fin 7) (t : Fin 13) := (lineDomain4 i side k t).basisMasks

theorem tight_geometry4 : ∀ p∈tightInputs4,p.physical=physical p.input ∧
 codeWeight 4 p.input=p.rank ∧ rankRows 8 (List.ofFn (contrRows p.physical))=p.rank ∧
 ∀ z∈p.kernelInputs,z<256 ∧ kernel8 p.physical z=true := by decide +kernel

theorem near_geometry4 : ∀ f : Fin 6,(nearInputs4 f).physical=physical (nearInputs4 f).input ∧
 codeWeight 4 (nearInputs4 f).input=(nearInputs4 f).rank+1 ∧
 rankRows 8 (List.ofFn (contrRows (nearInputs4 f).physical))=(nearInputs4 f).rank ∧
 ∀ z∈(nearInputs4 f).kernelInputs,z<256 ∧ kernel8 (nearInputs4 f).physical z=true := by decide +kernel

theorem complete_choices4 : ∀ ch : Fin 6 → Bool,∃ m : Fin 64,∀ f,choice4 m f=ch f := by decide +kernel

theorem flag_geometry4 : flagRecord4∈flagRecords ∧ flagRecord4.x=physical flagInput4 ∧
 flagRecord4.x∈([1,2,3,32,33] : List ℕ) ∧ codeWeight 4 flagInput4=6 := by decide +kernel

theorem line_geometry4 : ∀ k : Fin 7,∀ z∈lineKernels4 k,z<256 ∧
 ∃ q : Fin 16,vec 8 z=vec 4 q.val ᵥ* rows flagRecord4 ∧
 vec 4 (sevenLineMasks k) ⬝ᵥ vec 4 q.val=0 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.complete_choices4
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.line_geometry4
''';(out/'DomainData.lean').write_text(s)
for i in range((N+23)//24):
 lo=24*i;hi=min(N,lo+24);(out/f'DomainCheck{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep4Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem domain_good_{i:02} : ∀ d : Fin {N},{lo}≤d.val → d.val<{hi} → (domains4 d).good := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.domain_good_{i:02}
''')
for i in range(8):
 (out/f'BaseEquation{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep4Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem base_equations_{i:02} : ∀ m : Fin 64,{8*i}≤m.val → m.val<{8*i+8} →
 ∀ side : Bool,∀ t : Fin 13,((baseDomain4 m side t).equations.all
 (fun z => decide (z∈(rawBase4 m side t).map (fun w => w/2))))=true := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.base_equations_{i:02}
''')
for i in range(6):
 (out/f'LineEquation{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep4Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem line_equations_{i:02} : ∀ side : Bool,∀ k : Fin 7,∀ t : Fin 13,
 ((lineDomain4 {i} side k t).equations.all
 (fun z => decide (z∈(rawLine4 {i} side k t).map (fun w => w/2))))=true := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.line_equations_{i:02}
''')
seps=[r.get('separator196',0)for r in rs];s='''import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainData
import sl3_F_2.flag_near5_exclusion18.TwoModeSeparator
import sl3_F_2.flag_near5_exclusion18.SpanCapacity
namespace Sl3Rank.BinaryMinor.Rep4Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000

def literalTarget196 : Tensor3 (Fin 4) (Fin 7) (Fin 7) := fun k i j => bitF target196 (49*k.val+7*i.val+j.val)
def baseSeparators4 : Fin 64 → ℕ := '''+vec(seps)+'''
def capSide4 : Fin 64 → Bool := '''+vec(['true'if r.get('mode')=='U'else'false'for r in rs])+'''
def lineSeparators4 : Fin 6 → Fin 7 → Fin 7 → ℕ := '''+vec([vec([vec([rs[m]['all49_ordered_line_pair_duals'][7*a+b]['separator196']for b in range(7)])for a in range(7)])for m in ret])+'''
def separatorGood4 (mask : ℕ) (U V : Fin 13 → List ℕ) : Prop :=
 tensorFunctional mask literalTarget196=1 ∧ ∀ t : Fin 13,(U t).all (fun u => (V t).all
 (fun v => decide (vec 7 u ⬝ᵥ (separatorMatrix mask (vec 4 (firstCodes 4 t).val)*ᵥ vec 7 v)=0)))=true
instance (mask : ℕ) (U V : Fin 13 → List ℕ) : Decidable (separatorGood4 mask U V) := by
 unfold separatorGood4;infer_instance

theorem partition4 : ∀ m : Fin 64,baseSeparators4 m≠0 ∨
 basisCapacity7 (baseBasis4 m (capSide4 m)) (vec 7 1)≤5 ∨ ∃ i : Fin 6,retained4 i=m := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.partition4
''';(out/'SeparatorData.lean').write_text(s)
for i in range(8):
 (out/f'BaseSeparator{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.SeparatorData
namespace Sl3Rank.BinaryMinor.Rep4Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem base_separator_{i:02} : ∀ m : Fin 64,{8*i}≤m.val → m.val<{8*i+8} → baseSeparators4 m≠0 →
 separatorGood4 (baseSeparators4 m) (baseBasis4 m true) (baseBasis4 m false) := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.base_separator_{i:02}
''')
for i in range(6):
 for a in range(7):
  (out/f'LineSeparator{i:02}_{a:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.SeparatorData
namespace Sl3Rank.BinaryMinor.Rep4Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem line_separator_{i:02}_{a:02} : ∀ b : Fin 7,
 separatorGood4 (lineSeparators4 {i} {a} b) (lineBasis4 {i} true {a}) (lineBasis4 {i} false b) := by decide +kernel
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.line_separator_{i:02}_{a:02}
''')
(out/'export_receipt.json').write_text(json.dumps(dict(unique_domains=N,base_instances=1664,line_instances=1092,base_duals=56,neighbor_capacities=2,line_pair_duals=294,retained_choices=ret),indent=2)+'\n');print(N,'complete domains;56base+2neighbor+294line-pair')
