import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PackedPencilStackSemantics
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeData
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.ActualResidualPencil
import Mathlib.Tactic.FinCases

namespace Sl3Rank.PackedPencilControls
open Matrix Finset Bits Sl3 Sl3.Sem12TightFourActual
open Sl3.Sem12TightFourActual.PositiveFrames
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

theorem packed_target_slices_are_actual : ∀ u : Fin 3,∀ i j : Fin 4,
    bitF (targetSlices u) (4*i.val+j.val)=
      (tau.map offRadicalRows quotientRows offRadicalRows) i u j := by
  decide +kernel

theorem packed_original_frame_products_are_actual : ∀ f : Fin 59,∀ t i j : Fin 4,
    bitF (frameProducts f t) (4*i.val+j.val)=
      (offRadicalRows*ᵥvec 8 (representativeFirst f t)) i *
      (offRadicalRows*ᵥvec 8 (representativeThird f t)) j := by
  decide +kernel

theorem same_three_original_words_have_one_flat_code (f : Fin 59)
    (b : Fin 4 → Fin 3 → F2) :
    ∃ code : Fin 241664, frameIndex code.val=f ∧
      ∀ t u,bitF (evaluationWord code.val u) t.val=b t u := by
  classical
  have hex (u : Fin 3) : ∃ word : ℕ,word<16 ∧ vec 4 word=(fun t=>b t u) :=
    exists_vec 4 (fun t=>b t u)
  choose words hw hv using hex
  have h0:=hw 0
  have h1:=hw 1
  have h2:=hw 2
  have hf:=f.isLt
  let flat:=4096*f.val+256*words 0+16*words 1+words 2
  have hbound : flat<241664 := by dsimp [flat];omega
  have hframe : frameIndex flat=f := by
    apply Fin.ext
    change (flat/4096)%59=f.val
    dsimp [flat]
    omega
  have hd (u : Fin 3) : evaluationWord flat u=words u := by
    fin_cases u
    · change (flat/256)%16=words 0
      dsimp [flat]
      omega
    · change (flat/16)%16=words 1
      dsimp [flat]
      omega
    · change (flat/1)%16=words 2
      dsimp [flat]
      omega
  refine ⟨⟨flat,hbound⟩,hframe,?_⟩
  intro t u
  rw [hd]
  exact congrFun (hv u) t

theorem packed_pencil_eq_same_original_actual_residual {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (eK : Fin 4 ≃ tightActive D)
    (f : Fin 59)
    (ha : ∀ t,D.a (eK t)=vec 8 (representativeFirst f t))
    (hc : ∀ t,D.c (eK t)=vec 8 (representativeThird f t))
    (code : Fin 241664) (hf : frameIndex code.val=f)
    (hb : ∀ t u,bitF (evaluationWord code.val u) t.val=(quotientRows*ᵥD.b (eK t)) u) :
    packedFieldPencil code.val=originalResidualPencil D eK := by
  have hindex (t : Fin 4) : (⟨t.val%4,Nat.mod_lt _ (by decide)⟩ : Fin 4)=t := by
    apply Fin.ext
    exact Nat.mod_eq_of_lt t.isLt
  funext u i j
  change bitF (targetSlices u ^^^ xorSel (evaluationWord code.val u)
      (fun t=>frameProducts (frameIndex code.val) ⟨t%4,Nat.mod_lt _ (by decide)⟩) 4)
      (4*i.val+j.val)=
    (tau.map offRadicalRows quotientRows offRadicalRows) i u j-
      ∑ t : Fin 4,(offRadicalRows*ᵥD.a (eK t)) i *
        (quotientRows*ᵥD.b (eK t)) u * (offRadicalRows*ᵥD.c (eK t)) j
  rw [Bits.bitF_xor,Bits.bitF_xorSel,packed_target_slices_are_actual,
    sub_eq_add_neg,ZMod.neg_eq_self_mod_two]
  congr 1
  apply Finset.sum_congr rfl
  intro t _ht
  rw [hf,hindex,packed_original_frame_products_are_actual,hb,ha,hc]
  ring

end Sl3Rank.PackedPencilControls
#print axioms Sl3Rank.PackedPencilControls.packed_target_slices_are_actual
#print axioms Sl3Rank.PackedPencilControls.packed_original_frame_products_are_actual
#print axioms Sl3Rank.PackedPencilControls.same_three_original_words_have_one_flat_code
#print axioms Sl3Rank.PackedPencilControls.packed_pencil_eq_same_original_actual_residual
