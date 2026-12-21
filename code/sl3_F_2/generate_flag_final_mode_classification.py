#!/usr/bin/env python3
"""Export compact 0/10 case partitions, simple witnesses and literal duals."""
from pathlib import Path
import json,hashlib,argparse
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_final_mode_reduction18'
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
assert hashlib.sha256((P/'data.json').read_bytes()).hexdigest()=='d9aa88a8b48b65cc0970d0068ac704583e871f0ac5aa17552d5f88de72c130d6'
d=json.loads((P/'data.json').read_text());cases=d['all128_near_orientation_cases'];modes=d['all28_complete343_mode_tables']
vec=lambda xs:'!['+','.join(map(str,xs))+']';ln=lambda xs:'['+','.join(map(str,xs))+']';bl=lambda b:'true'if b else'false'
def witness(r):
 w=r.get('witness',{'kind':'POINT','v':1})
 return 7 if w['kind']=='LIVE'else 8+[2,3,5].index(w['input'])if w['kind']=='ACTIVITY'else w['v']-1
def cube(xs):return vec([vec([vec(xs[49*a+7*b:49*a+7*b+7])for b in range(7)])for a in range(7)])
ns='Sl3Rank.BinaryMinor.FinalModes';head='''import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainData
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionFloors
import sl3_F_2.flag_near5_exclusion18.TwoModeSeparator
namespace '''+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
'''
s=head+'''def activeFlags (c : Fin 2) (f : Fin 3) (t : Fin 13) : Bool :=
 incidenceFlags (flagInputs f) (firstCodes (caseIds c) t)
def simple (c : Fin 2) (ix : Fin 13 → Fin 2226) (w : Fin 11) : Prop :=
 if h : w.val<7 then boolSlotCount (fun t => pointStats (ix t) ⟨w.val,h⟩)<uniformInsideFloors ⟨w.val,h⟩
 else if w.val=7 then boolSlotCount (fun t => liveStats (ix t))<11
 else boolSlotCount (fun t => activeFlags c ⟨w.val-8,by omega⟩ t && activityStats (ix t) ⟨w.val-8,by omega⟩)<2
instance (c : Fin 2) (ix : Fin 13 → Fin 2226) (w : Fin 11) : Decidable (simple c ix w) := by
 unfold simple;infer_instance
def literalTarget : Tensor3 (Fin 4) (Fin 7) (Fin 7) :=
 fun k i j => bitF target196 (49*k.val+7*i.val+j.val)
def separatorGood (c : Fin 2) (mask : ℕ) (U V : Fin 13 → List ℕ) : Prop :=
 tensorFunctional mask literalTarget=1 ∧ ∀ t : Fin 13,(U t).all (fun u => (V t).all
 (fun v => decide (vec 7 u ⬝ᵥ (separatorMatrix mask (vec 4 (firstCodes (caseIds c) t).val)*ᵥ vec 7 v)=0)))=true
instance (c : Fin 2) (mask : ℕ) (U V : Fin 13 → List ℕ) : Decidable (separatorGood c mask U V) := by
 unfold separatorGood;infer_instance
'''
s+='def baseSeparators : Fin 2 → Fin 64 → ℕ := '+vec([vec([r.get('separator196',0)for r in c['all64_near_orientations']])for c in cases])+'\n'
s+='def baseSimpleSide : Fin 2 → Fin 64 → Bool := '+vec([vec([bl(r.get('mode')=='U')for r in c['all64_near_orientations']])for c in cases])+'\n'
s+='def baseWitness : Fin 2 → Fin 64 → Fin 11 := '+vec([vec([witness(r)for r in c['all64_near_orientations']])for c in cases])+'\n'
for key,typ,fun in [('modeSeparators','ℕ',lambda r:r.get('separator196',0)),('modeWitness','Fin 11',witness)]:
 names=[]
 for i,m in enumerate(modes):
  name=f'{key}{i:02}';names.append(name)
  s+='@[noinline] def '+name+' : Fin 7 → Fin 7 → Fin 7 → '+typ+' := '+cube([fun(r)for r in m['all343_line_choices']])+'\n'
 s+='def '+key+' : Fin 28 → Fin 7 → Fin 7 → Fin 7 → '+typ+' := '+vec(names)+'\n'
s+='def retainedChoices : Fin 28 → List ℕ := '+vec([ln(m['retained_line_choices'])for m in modes])+'\n'
s+='''def modeSepB (i : Fin 28) (a b c : Fin 7) (t : Fin 13) : List ℕ :=
 if (modeRecords i).side then modeBasis i a b c t else
 baseBasis (modeRecords i).caseIndex (modeRecords i).near true t
def modeSepC (i : Fin 28) (a b c : Fin 7) (t : Fin 13) : List ℕ :=
 if (modeRecords i).side then baseBasis (modeRecords i).caseIndex (modeRecords i).near false t
 else modeBasis i a b c t
structure PairGroup where
 caseIndex : Fin 2
 near : Fin 64
 U : Fin 28
 V : Fin 28
'''
groups=[]
for ci,c in enumerate(cases):
 for r in c['all64_near_orientations']:
  if r.get('outcome')=='RETAINED_ORDERED_PAIRS' or r.get('retained_pair_record')is not None:print('group',r)
  ii=r.get('mode_table_indices',[])
  if len(ii)==2 and all(modes[i]['retained_line_choices']for i in ii):
   u=next(i for i in ii if modes[i]['mode']=='U');v=next(i for i in ii if modes[i]['mode']=='V');groups.append((ci,r['near_choice'],u,v))
assert len(groups)==4,groups
s+='def pairGroups : Fin 4 → PairGroup := '+vec(['⟨'+','.join(map(str,g))+'⟩'for g in groups])+'\n'
s+='''def modeChoice (a b c : Fin 7) : ℕ := 49*a.val+7*b.val+c.val
def decodeChoice (n : Fin 343) : Fin 3 → Fin 7 :=
 ![⟨n.val/49,by omega⟩,⟨(n.val/7)%7,by omega⟩,⟨n.val%7,by omega⟩]
def pairBasis (g : Fin 4) (side : Bool) (choice : Fin 343) (t : Fin 13) : List ℕ :=
 modeBasis (if side then (pairGroups g).U else (pairGroups g).V)
 (decodeChoice choice 0) (decodeChoice choice 1) (decodeChoice choice 2) t
'''
s+='end '+ns+'\n';(out/'CaseData.lean').write_text(s)
im='import sl3_F_2.flag_middle_ten_final_mode_reduction18.CaseData\nnamespace '+ns+'\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
s=im+'''theorem base_partition : ∀ c : Fin 2,∀ m : Fin 64,
 baseSeparators c m≠0 ∨ simple c (baseIndex c m (baseSimpleSide c m)) (baseWitness c m) ∨
 (∃ i : Fin 28,(modeRecords i).caseIndex=c ∧ (modeRecords i).near=m ∧ retainedChoices i=[]) ∨
 (∃ g : Fin 4,(pairGroups g).caseIndex=c ∧ (pairGroups g).near=m) := by decide +kernel
end '''+ns+'\n#print axioms '+ns+'.base_partition\n';(out/'BasePartition.lean').write_text(s)
for i in range(28):
 s=im+f'''theorem mode_partition_{i:02} : ∀ a b c : Fin 7,
 simple (modeRecords {i}).caseIndex (modeIndex {i} a b c) (modeWitness {i} a b c) ∨
 modeSeparators {i} a b c≠0 ∨ modeChoice a b c∈retainedChoices {i} := by decide +kernel
end {ns}
#print axioms {ns}.mode_partition_{i:02}
''';(out/f'ModePartition{i:02}.lean').write_text(s)
for ci in range(2):
 for k in range(8):
  s=im+f'''theorem base_separator_{ci}_{k} : ∀ m : Fin 64,{8*k}≤m.val → m.val<{8*k+8} →
 baseSeparators {ci} m≠0 → separatorGood {ci} (baseSeparators {ci} m)
 (baseBasis {ci} m true) (baseBasis {ci} m false) := by decide +kernel
end {ns}
#print axioms {ns}.base_separator_{ci}_{k}
''';(out/f'BaseSeparator{ci}_{k}.lean').write_text(s)
for i in range(28):
 s=im+f'''theorem mode_separator_{i:02} : ∀ a b c : Fin 7,modeSeparators {i} a b c≠0 →
 separatorGood (modeRecords {i}).caseIndex (modeSeparators {i} a b c)
 (modeSepB {i} a b c) (modeSepC {i} a b c) := by decide +kernel
end {ns}
#print axioms {ns}.mode_separator_{i:02}
''';(out/f'ModeSeparator{i:02}.lean').write_text(s)
print('case data:40base+120mode duals;28mode partitions;4pair groups',groups)
