#!/usr/bin/env python3
"""Export ordinary aggregation of every independently kernel-checked cache row."""
from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep5_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
pre='sl3_F_2.flag_middle_ten_rep5_mode_reduction18.';ns='Sl3Rank.BinaryMinor.Rep5'
s=''.join('import '+pre+f'RowCheck{i:03}\n'for i in range(199))+''.join('import '+pre+f'FactCheck{i:03}\n'for i in range(423))+''.join('import '+pre+f'PairRow{i:03}\n'for i in range(248))+''.join('import '+pre+f'ModeLink{i}\n'for i in range(7))+'import '+pre+'TargetCheck\nnamespace '+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
'''
def aggregate(name,n,step,count,statement,prefix,pad):
 global s
 s+=f'theorem {name} (i : Fin {n}) : {statement} := by\n'
 def tree(lo,hi,indent):
  if hi-lo==1:
   j=lo
   return indent+f'have hh := {prefix}{j:0{pad}} ⟨i.val-{step*j},by omega⟩\n'+indent+f'have he : (⟨{step*j}+(i.val-{step*j}),by omega⟩ : Fin {n})=i := Fin.ext (by simp only [Fin.val_mk];omega)\n'+indent+'simpa only [he] using hh\n'
  mid=(lo+hi)//2
  return indent+f'by_cases h{lo}_{hi} : i.val < {step*mid}\n'+indent+'·\n'+tree(lo,mid,indent+' ')+indent+'·\n'+tree(mid,hi,indent+' ')
 s+=tree(0,count,' ')
aggregate('all_separator_rows_good',6358,32,199,'(separatorRows i).good separatorPool','row_good_',3)
aggregate('all_separator_facts_good',54108,128,423,'(separatorFacts i).good separatorRows bases','fact_good_',3)
s+='''theorem all_mode_links (a b c : Fin 7) (hl : modeLinear a b c=true) (t : Fin 13) :
 factLinks (modeFacts a b c t) (modeMask a b c) (firstCodes 5 t)
 (domainBasis (slotIndex a b c t)) (domainBasis (baseIndex t)) := by
 fin_cases a
'''+''.join(f' · exact mode_link_{i} b c hl t\n'for i in range(7))
s+='''theorem all_mode_pairs (a b c : Fin 7) (hl : modeLinear a b c=true) :
 ∀ t,∀ u∈modeBasis a b c t,∀ v∈baseBasis t,
 vec 7 u ⬝ᵥ (separatorMatrix (separatorPool (modeMask a b c)) (vec 4 (firstCodes 5 t).val)*ᵥ vec 7 v)=0 := by
 exact cached_separator_pairs separatorPool separatorRows bases separatorFacts
   all_separator_rows_good all_separator_facts_good (modeMask a b c)
   (firstCodes 5) (fun t => domainBasis (slotIndex a b c t))
   (fun t => domainBasis (baseIndex t)) (modeFacts a b c) (all_mode_links a b c hl)
'''
s+='''theorem all_pair_links (i j : Fin 248) (h : (pairMask i j).val<583) (t : Fin 13) :
 factLinks (pairFacts i j t) ⟨(pairMask i j).val,h⟩ (firstCodes 5 t) (retainedBasis i t) (retainedBasis j t) := by
 fin_cases i
'''+''.join(f' · exact pair_row_link_{i:03} j h t\n'for i in range(248))+'''
theorem all_negative_pairs (i j : Fin 248) (h : (pairMask i j).val<583) :
 ∀ t,∀ u∈bases (retainedBasis i t),∀ v∈bases (retainedBasis j t),
 vec 7 u ⬝ᵥ (separatorMatrix (separatorPool ⟨(pairMask i j).val,h⟩)
   (vec 4 (firstCodes 5 t).val)*ᵥ vec 7 v)=0 := by
 exact cached_separator_pairs separatorPool separatorRows bases separatorFacts
   all_separator_rows_good all_separator_facts_good ⟨(pairMask i j).val,h⟩
   (firstCodes 5) (retainedBasis i) (retainedBasis j) (pairFacts i j) (all_pair_links i j h)
end '''+ns+'\n#print axioms '+ns+'.all_negative_pairs\n'
(out/'CacheChecks.lean').write_text(s)
