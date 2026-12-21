#!/usr/bin/env python3
"""Export ordinary aggregation of every independently kernel-checked cache row."""
from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep1_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
pre='sl3_F_2.flag_middle_ten_rep1_mode_reduction18.';ns='Sl3Rank.BinaryMinor.Rep1'
s=''.join('import '+pre+f'RowCheck{i:02}\n'for i in range(80))+''.join('import '+pre+f'FactCheck{i:03}\n'for i in range(145))+''.join('import '+pre+f'PairRow{i:03}\n'for i in range(130))+'import '+pre+'TargetCheck\nnamespace '+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
'''
def aggregate(name,n,step,count,statement,prefix,pad):
 global s
 s+=f'theorem {name} (i : Fin {n}) : {statement} := by\n'
 for j in range(count-1):
  s+=f' by_cases h{j} : i.val < {step*(j+1)}\n · have hh := {prefix}{j:0{pad}} ⟨i.val-{step*j},by omega⟩\n   have he : (⟨{step*j}+(i.val-{step*j}),by omega⟩ : Fin {n})=i := Fin.ext (by simp only [Fin.val_mk];omega)\n   simpa only [he] using hh\n'
 j=count-1
 s+=f' have hh := {prefix}{j:0{pad}} ⟨i.val-{step*j},by omega⟩\n have he : (⟨{step*j}+(i.val-{step*j}),by omega⟩ : Fin {n})=i := Fin.ext (by simp only [Fin.val_mk];omega)\n simpa only [he] using hh\n'
aggregate('all_separator_rows_good',2560,32,80,'(separatorRows i).good separatorPool','row_good_',2)
aggregate('all_separator_facts_good',18498,128,145,'(separatorFacts i).good separatorRows bases','fact_good_',3)
s+='''theorem all_pair_links (i j : Fin 130) (h : (pairMask i j).val<256) (t : Fin 13) :
 factLinks (pairFacts i j t) ⟨(pairMask i j).val,h⟩ (firstCodes 1 t) (retainedBasis i t) (retainedBasis j t) := by
 fin_cases i
'''+''.join(f' · exact pair_row_link_{i:03} j h t\n'for i in range(130))+'''
theorem all_negative_pairs (i j : Fin 130) (h : (pairMask i j).val<256) :
 ∀ t,∀ u∈bases (retainedBasis i t),∀ v∈bases (retainedBasis j t),
 vec 7 u ⬝ᵥ (separatorMatrix (separatorPool ⟨(pairMask i j).val,h⟩)
   (vec 4 (firstCodes 1 t).val)*ᵥ vec 7 v)=0 := by
 exact cached_separator_pairs separatorPool separatorRows bases separatorFacts
   all_separator_rows_good all_separator_facts_good ⟨(pairMask i j).val,h⟩
   (firstCodes 1) (retainedBasis i) (retainedBasis j) (pairFacts i j) (all_pair_links i j h)
end '''+ns+'\n#print axioms '+ns+'.all_negative_pairs\n'
(out/'CacheChecks.lean').write_text(s)
