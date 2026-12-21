import sl3_F_2.code20_tight_domain_obstruction18.Choices
import sl3_F_2.code20_tight_domain_obstruction18.Diagonal

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def regularSlot (i : Fin 16) : Fin 18 := Fin.ofNat 18 (regularSlots.getD i 0)
def permSlot (i : Fin 18) : Fin 18 :=
  if h : i.val<16 then regularSlot ⟨i.val,h⟩ else if i.val=16 then 2 else 5

theorem perm_slot_bijective : Function.Bijective permSlot := by decide +kernel
noncomputable def slotPerm : Equiv.Perm (Fin 18) := Equiv.ofBijective permSlot perm_slot_bijective

theorem sum_split (f : Fin 18 → F2) : (∑ t,f t)=(∑ i : Fin 16,f (regularSlot i))+f 2+f 5 := by
  have hh : (∑ i : Fin 18,f (permSlot i))=∑ t,f t :=
    Fintype.sum_equiv slotPerm (fun i => f (permSlot i)) f (fun i => rfl)
  rw [← hh]
  change (∑ i : Fin (16+2),f (permSlot i))=_
  rw [Fin.sum_univ_add]
  have hl : (∑ i : Fin 16,f (permSlot (Fin.castAdd 2 i)))=∑ i : Fin 16,f (regularSlot i) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [permSlot]
    simp only [Fin.val_castAdd]
    rw [dif_pos i.isLt]
  rw [hl]
  simp [Fin.sum_univ_two,permSlot,add_assoc]

def rowCoord (j : Fin 56) : Fin 8 := ⟨j.val/7,by omega⟩
def rowVector (j : Fin 56) : Fin 8 → F2 := vec 8 (kernelRows.getD (j.val%7) 0)

theorem selected_regular_checked : ∀ (v2 v5 : ℕ) (i : Fin 16),
    selectedSecond v2 v5 (regularSlot i)=v (regularSlot i) := by
  intro v2 v5
  have ht : ∀ i : Fin 16,regularSlot i≠2 ∧ regularSlot i≠5 := by decide +kernel
  intro i
  rw [selectedSecond,if_neg (ht i).1,if_neg (ht i).2]

theorem branch_cover : ∀ v2∈planeReps,∀ v5∈planeReps,∀ d2 d5 : F2,
    ∃ c : Fin 196,branchV2.getD c 0=v2 ∧ branchV5.getD c 0=v5 ∧
      bitF (branchD2.getD c 0) 0=d2 ∧ bitF (branchD5.getD c 0) 0=d5 := by decide +kernel


end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.sum_split
