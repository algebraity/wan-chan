import sl3_F_2.code20_tight_domain_obstruction18.DiagonalData

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix
set_option maxHeartbeats 1400000

theorem single_mask_vec (i : Fin 16) : vec 16 (1 <<< i.val)=Pi.single i 1 := by
  revert i;decide +kernel

theorem bit_rhs_eq (x i : ℕ) : bitF (if x.testBit i then 1 else 0) 0=bitF x i := by
  unfold bitF;cases x.testBit i <;> rfl

theorem branch_solution (c : Fin 196) (d : Fin 16 → F2)
    (h : ∀ j,rowEquation d (regularRows.getD j 0) ((targetRhs (branchTarget.getD c 0)).getD j 0)) :
    (d=0 ∧ branchD2.getD c 0=0 ∧ branchD5.getD c 0=0) ∨
    (d=1 ∧ branchV2.getD c 0=172 ∧ branchV5.getD c 0=172 ∧
      branchD2.getD c 0=1 ∧ branchD5.getD c 0=1) := by
  have hInv (hn : branchKind.getD c 0≠1) : d=vec 16 (branchExpected.getD c 0) := by
    funext i
    have hh := certificate_relation d regularRows (targetRhs (branchTarget.getD c 0))
      (inverseRefs.getD i []) _ _ (inverse_checked i) (inverse_rhs_checked c hn i)
      (fun j hj => h j)
    unfold rowEquation at hh
    rw [single_mask_vec,single_dotProduct,one_mul,bit_rhs_eq] at hh
    exact hh
  rcases branch_kinds_checked c with h0 | h1 | h2
  · have hn : branchKind.getD c 0≠1 := by omega
    obtain ⟨hd2,hd5,he⟩ := zero_branch_checked c h0
    have hD := hInv hn
    rw [he,vec_zero] at hD
    exact Or.inl ⟨hD,hd2,hd5⟩
  · obtain ⟨hl,hr⟩ := separators_checked c h1
    have hh := certificate_relation d regularRows (targetRhs (branchTarget.getD c 0))
      (branchSepRefs.getD c []) 0 1 hl hr (fun j hj => h j)
    have hFalse : ¬ rowEquation d 0 1 := by
      simp [rowEquation,vec_zero,bitF]
    exact False.elim (hFalse hh)
  · have hn : branchKind.getD c 0≠1 := by omega
    obtain ⟨hv2,hv5,hd2,hd5,he⟩ := nonzero_branch_checked c h2
    have hD := hInv hn
    rw [he] at hD
    have he1 : vec 16 65535=(1 : Fin 16 → F2) := by decide +kernel
    rw [he1] at hD
    exact Or.inr ⟨hD,hv2,hv5,hd2,hd5⟩

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.branch_solution
