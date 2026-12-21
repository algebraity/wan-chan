#!/usr/bin/env python3
"""Assemble explicit finite-case and ordinary-product theorem aliases."""
from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True);ns='Sl3Rank.BinaryMinor.FinalModes'
header='namespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 4000000\nset_option maxRecDepth 100000\n'
imports=['BasePartition']+[f'ModePartition{i:02}'for i in range(28)]+[f'BaseSeparator{c}_{i}'for c in range(2)for i in range(8)]+[f'ModeSeparator{i:02}'for i in range(28)]
s=''.join('import sl3_F_2.flag_middle_ten_final_mode_reduction18.'+i+'\n'for i in imports)+header
s+='''theorem all_mode_partitions (i : Fin 28) (a b c : Fin 7) :
 simple (modeRecords i).caseIndex (modeIndex i a b c) (modeWitness i a b c) ∨
 modeSeparators i a b c≠0 ∨ modeChoice a b c∈retainedChoices i := by
 fin_cases i
'''+''.join(f' · exact mode_partition_{i:02} a b c\n'for i in range(28))
s+='''theorem all_base_separators (c : Fin 2) (m : Fin 64) (h : baseSeparators c m≠0) :
 separatorGood c (baseSeparators c m) (baseBasis c m true) (baseBasis c m false) := by
 fin_cases c
'''
for c in range(2):
 s+=' ·\n'
 for i in range(7):s+=f'   by_cases h{i} : m.val<{8*(i+1)}\n   · exact base_separator_{c}_{i} m (by omega) h{i} h\n'
 s+=f'   exact base_separator_{c}_7 m (by omega) m.isLt h\n'
s+='''theorem all_mode_separators (i : Fin 28) (a b c : Fin 7) (h : modeSeparators i a b c≠0) :
 separatorGood (modeRecords i).caseIndex (modeSeparators i a b c) (modeSepB i a b c) (modeSepC i a b c) := by
 fin_cases i
'''+''.join(f' · exact mode_separator_{i:02} a b c h\n'for i in range(28))+'end '+ns+'\n'
for th in ['all_mode_partitions','all_base_separators','all_mode_separators']:s+='#print axioms '+ns+'.'+th+'\n'
(out/'Cases.lean').write_text(s)
imports=[f'ProductCheck{i:02}'for i in range(8)]+[f'OrdinarySourceCheck{i:02}'for i in range(32)]+[f'PairSeparator{g}_{u:02}'for g,n in enumerate([8,8,4,16])for u in range(n)]
s=''.join('import sl3_F_2.flag_middle_ten_final_mode_reduction18.'+i+'\n'for i in imports)+header
s+='''theorem all_leaf_good (i : Fin 32) : (leaves i).good := by
 fin_cases i
'''+''.join(f' · exact leaf_good_{i:03}\n'for i in range(32))
s+='''theorem all_source_good (i : Fin 32) : (sources i).good
 (pairBasis (leafGroups i) true (leafChoicesU i)) (pairBasis (leafGroups i) false (leafChoicesV i))
 (fun t => vec 4 (firstCodes 0 t).val) literalTarget := by
 fin_cases i
'''+''.join(f' · exact source_good_{i:03}\n'for i in range(32))
s+='''theorem all_pair_separators (g : Fin 4) (u v : Fin 16)
 (hu : u.val<pairCountU g) (hv : v.val<pairCountV g) (h : pairSeparators g u v≠0) :
 separatorGood (pairGroups g).caseIndex (pairSeparators g u v)
 (pairBasis g true (pairChoicesU g u)) (pairBasis g false (pairChoicesV g v)) := by
 fin_cases g <;> fin_cases u
'''
for g,n in enumerate([8,8,4,16]):
 for u in range(16):
  if u<n:s+=f' · exact pair_separator_{g}_{u:02} v hv h\n'
  else:s+=' · norm_num [pairCountU] at hu\n'
s+='''theorem literal_target : tau.map R Q Q=literalTarget := by
 ext k i j
 exact (target196_checked k i j).symm
theorem leaf_case_zero : ∀ k : Fin 32,(pairGroups (leafGroups k)).caseIndex=0 := by decide +kernel

theorem actual_product_impossible (c : Fin 2) (C : CompletionAt (caseIds c))
 (hcase : caseIds c=0) (k : Fin 32)
 (hb : ∀ t,C.E.b t∈spanL 7 (pairBasis (leafGroups k) true (leafChoicesU k) t))
 (hc : ∀ t,C.E.c t∈spanL 7 (pairBasis (leafGroups k) false (leafChoicesV k) t)) : False := by
 have hg := all_source_good k
 apply (sources k).actual_impossible (all_leaf_good k) C.E
   (fun t => vec 4 (firstCodes 0 t).val) _ literalTarget
   (C.restriction.trans literal_target) _ _ hb hc hg.1 hg.2.1 hg.2.2
 funext t
 rw [C.prescribed,hcase]

theorem pair_basis_of_choice (g : Fin 4) (side : Bool) (v : Fin 343) (ch : Fin 3 → Fin 7)
 (hv : v.val=modeChoice (ch 0) (ch 1) (ch 2)) :
 pairBasis g side v=modeBasis (if side then (pairGroups g).U else (pairGroups g).V)
   (ch 0) (ch 1) (ch 2) := by
 have h0 : decodeChoice v 0=ch 0 := Fin.ext (by
   change v.val/49=(ch 0).val
   unfold modeChoice at hv
   omega)
 have h1 : decodeChoice v 1=ch 1 := Fin.ext (by
   change (v.val/7)%7=(ch 1).val
   unfold modeChoice at hv
   omega)
 have h2 : decodeChoice v 2=ch 2 := Fin.ext (by
   change v.val%7=(ch 2).val
   unfold modeChoice at hv
   omega)
 funext t
 unfold pairBasis
 rw [h0,h1,h2]
end '''+ns+'\n'
for th in ['all_leaf_good','all_source_good','all_pair_separators','actual_product_impossible','pair_basis_of_choice']:s+='#print axioms '+ns+'.'+th+'\n'
(out/'Products.lean').write_text(s)
