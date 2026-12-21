#!/usr/bin/env python3
"""Export complete case26 domains and simple necessary finite partitions."""
from pathlib import Path
import argparse,json
from flag_rep26_inputs import build
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep26_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
d=build();N=len(d['raw_domains']);B=len(d['bases']);assert(N,B,len(d['separator_pool']))==(192,146,260)
ln=lambda xs:'['+','.join(map(str,xs))+']';vec=lambda xs:'!['+','.join(map(str,xs))+']';bl=lambda b:'true'if b else'false'
def cube(xs):return vec([vec([vec(xs[49*a+7*b:49*a+7*b+7])for b in range(7)])for a in range(7)])
def witness(r):
 w=r.get('witness',dict(kind='POINT',v=1))
 return 7 if w['kind']=='LIVE'else w['v']-1
def inp(g):return '⟨'+str(g['local'])+','+str(g['physical'])+','+str(g['rank'])+','+ln(g['radical_basis'])+'⟩'
ns='Sl3Rank.BinaryMinor.Rep26';head='''import sl3_F_2.flag_near5_exclusion18.EncodedDomainStatistics
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionFloors
namespace '''+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
'''
s=head+'''structure Input where
 input : Fin 16
 physical : ℕ
 rank : ℕ
 kernelInputs : List ℕ
def tightInputs : List Input := '''+ln([inp(g)for g in d['tight']])+'''
def flags : Fin 3 → FlagRec := '''+vec(['⟨'+str(f['physical'])+','+ln(f['radical_basis'])+'⟩'for f in d['flags']])+'''
def flagInputs : Fin 3 → Fin 16 := '''+vec([f['local']for f in d['flags']])+'''
def lineKernels : Fin 3 → Fin 7 → List ℕ := '''+vec([vec([ln(o['kernel_inputs'])for o in os])for os in d['options']])+'''
def choiceVector (a b c : Fin 7) : Fin 3 → Fin 7 := ![a,b,c]
def choiceIndex (a b c : Fin 7) : Fin 343 := ⟨49*a.val+7*b.val+c.val,by omega⟩
def rawBase (t : Fin 13) : List ℕ := tightInputs.flatMap (fun p =>
 if incidenceFlags p.input (firstCodes 26 t)=true then p.kernelInputs else [])
def rawConstraints (a b c : Fin 7) (t : Fin 13) : List ℕ := rawBase t ++
 (List.finRange 3).flatMap (fun f => if incidenceFlags (flagInputs f) (firstCodes 26 t)=true
 then lineKernels f (choiceVector a b c f) else [])
def bases : Fin 146 → List ℕ := '''+vec([ln(b)for b in d['bases']])+'''
def domainEquations : Fin 192 → List ℕ := '''+vec([ln(x['equations'])for x in d['raw_domains']])+'''
def domainBasis : Fin 192 → Fin 146 := '''+vec([x['basis']for x in d['raw_domains']])+'''
def domains (i : Fin 192) : LinearDomain7 := ⟨domainEquations i,bases (domainBasis i)⟩
def baseIndex : Fin 13 → Fin 192 := '''+vec(d['base_domains'])+'''
@[noinline] def slotIndex : Fin 7 → Fin 7 → Fin 7 → Fin 13 → Fin 192 := '''+cube([vec(r)for r in d['slot_domains']])+'''
def baseBasis (t : Fin 13) := bases (domainBasis (baseIndex t))
def modeBasis (a b c : Fin 7) (t : Fin 13) := bases (domainBasis (slotIndex a b c t))
def liveRows : Fin 4 → ℕ := ![0,1,16,32]
'''
stat=[]
par=lambda x,y:(x&y).bit_count()%2
for bs in d['bases']:
 bits=[any(par(b,q)for b in bs)for q in [1,16,17,32,33,48,49]]+[any(b&49 for b in bs)]
 stat.append(sum(int(b)<<i for i,b in enumerate(bits)))
s+='def statCode : Fin 146 → ℕ := '+vec(stat)+'\n'
s+='''def pointStat (b : Fin 146) (q : Fin 7) : Bool := (statCode b).testBit q.val
def liveStat (b : Fin 146) : Bool := (statCode b).testBit 7
def statsGood (b : Fin 146) : Prop :=
 (∀ q : Fin 7,pointDomainCode (bases b) (quotientPointMasks q)=pointStat b q) ∧
 projectionDomainCode (bases b) liveRows=liveStat b
instance (b : Fin 146) : Decidable (statsGood b) := by unfold statsGood;infer_instance
def simple (a b c : Fin 7) (w : Fin 8) : Prop :=
 if h : w.val<7 then boolSlotCount (fun t => pointStat (domainBasis (slotIndex a b c t)) ⟨w.val,h⟩)<uniformInsideFloors ⟨w.val,h⟩
 else boolSlotCount (fun t => liveStat (domainBasis (slotIndex a b c t)))<11
instance (a b c : Fin 7) (w : Fin 8) : Decidable (simple a b c w) := by unfold simple;infer_instance
'''
s+='def modeWitness : Fin 7 → Fin 7 → Fin 7 → Fin 8 := '+cube([witness(r)for r in d['mode_outcomes']])+'\n'
s+='def modeLinear : Fin 7 → Fin 7 → Fin 7 → Bool := '+cube([bl(r['kind']=='LINEAR')for r in d['mode_outcomes']])+'\n'
s+='def modeMask : Fin 7 → Fin 7 → Fin 7 → Fin 260 := '+cube([r.get('separator',0)for r in d['mode_outcomes']])+'\n'
s+='def retained : Fin 104 → Fin 343 := '+vec(d['retained'])+'\n'
ref={v:i for i,v in enumerate(d['retained'])}
s+='def retainRef : Fin 7 → Fin 7 → Fin 7 → Fin 104 := '+cube([ref.get(i,0)for i in range(343)])+'\n'
s+='''theorem tight_geometry : ∀ p∈tightInputs,p.physical=physical p.input ∧
 codeWeight 26 p.input=p.rank ∧ rankRows 8 (List.ofFn (contrRows p.physical))=p.rank ∧
 ∀ z∈p.kernelInputs,z<256 ∧ kernel8 p.physical z=true := by decide +kernel
theorem flag_geometry : ∀ f : Fin 3,flags f∈flagRecords ∧ (flags f).x=physical (flagInputs f) ∧
 (flags f).x∈([1,2,3,32,33] : List ℕ) ∧ codeWeight 26 (flagInputs f)=6 := by decide +kernel
theorem line_geometry : ∀ f : Fin 3,∀ k : Fin 7,∀ z∈lineKernels f k,z<256 ∧
 ∃ q : Fin 16,vec 8 z=vec 4 q.val ᵥ* rows (flags f) ∧
 vec 4 (sevenLineMasks k) ⬝ᵥ vec 4 q.val=0 := by decide +kernel
end '''+ns+'\n'
(out/'DomainData.lean').write_text(s)
im='import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainData\nnamespace '+ns+'\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range(6):
 (out/f'DomainCheck{k:02}.lean').write_text(im+f'''theorem domain_good_{k:02} : ∀ i : Fin 192, {32*k} ≤ i.val → i.val < {32*k+32} → (domains i).goodCode := by decide +kernel
end {ns}
#print axioms {ns}.domain_good_{k:02}
''')
for k in range(5):
 hi=min(146,32*k+32)
 (out/f'StatsCheck{k:02}.lean').write_text(im+f'''theorem stats_good_{k:02} : ∀ i : Fin 146, {32*k} ≤ i.val → i.val < {hi} → statsGood i := by decide +kernel
end {ns}
#print axioms {ns}.stats_good_{k:02}
''')
(out/'BaseEquation.lean').write_text(im+'''theorem base_equations : ∀ t : Fin 13,(domainEquations (baseIndex t)).all
 (fun z => decide (z∈(rawBase t).map (fun w => w/2)))=true := by decide +kernel
end '''+ns+'\n')
for a in range(7):
 (out/f'ModeEquation{a}.lean').write_text(im+f'''theorem mode_equations_{a} : ∀ b c : Fin 7,∀ t : Fin 13,(domainEquations (slotIndex {a} b c t)).all
 (fun z => decide (z∈(rawConstraints {a} b c t).map (fun w => w/2)))=true := by decide +kernel
end {ns}
#print axioms {ns}.mode_equations_{a}
''')
 (out/f'ModePartition{a}.lean').write_text(im+f'''theorem mode_partition_{a} : ∀ b c : Fin 7,
 simple {a} b c (modeWitness {a} b c) ∨ modeLinear {a} b c=true ∨ retained (retainRef {a} b c)=choiceIndex {a} b c := by decide +kernel
end {ns}
#print axioms {ns}.mode_partition_{a}
''')
(out/'domain_export_receipt.json').write_text(json.dumps(dict(raw_domains=N,bases=B,mode_choices=343,simple_modes=211,linear_modes=28,retained_modes=104,source_data_sha256=d['source_data_sha256']),indent=2)+'\n')
print('case26:192 complete domains,146 bases,343mode choices,211simple/28linear/104retained')
