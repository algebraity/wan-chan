import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeData
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.AllCenters
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairTransport

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 4000000

def frameTransport {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) :=
  if normalizerSwap w then stabilizerMap (outerSwap D) (normalizerSymmetry w)
  else stabilizerMap D (normalizerSymmetry w)

theorem frame_transport_actual {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (w : ℕ) :
    (frameTransport D w).eval=tau := by
  unfold frameTransport
  split
  · exact stabilizerMap_actual _ (outerSwap_actual D hD) _
  · exact stabilizerMap_actual D hD _

theorem frame_transport_middle {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) (t : Fin r) :
    (frameTransport D w).b t=stabilizerMatrix (normalizerSymmetry w)*ᵥD.b t := by
  cases h : normalizerSwap w <;>
    simp [frameTransport,h,stabilizerMap,outerSwap,Decomp.map,Decomp.swap12,Decomp.swap23]

theorem frame_transport_first {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) (t : Fin r) :
    (frameTransport D w).a t=stabilizerMatrix (normalizerSymmetry w)*ᵥ
      (if normalizerSwap w then D.c t else D.a t) := by
  cases h : normalizerSwap w <;>
    simp [frameTransport,h,stabilizerMap,outerSwap,Decomp.map,Decomp.swap12,Decomp.swap23]

theorem frame_transport_third {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) (t : Fin r) :
    (frameTransport D w).c t=stabilizerMatrix (normalizerSymmetry w)*ᵥ
      (if normalizerSwap w then D.a t else D.c t) := by
  cases h : normalizerSwap w <;>
    simp [frameTransport,h,stabilizerMap,outerSwap,Decomp.map,Decomp.swap12,Decomp.swap23]

theorem frame_transport_original_point_evaluation {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) (t : Fin r) :
    (frameTransport D w).b t ⬝ᵥvec 8 64=D.b t ⬝ᵥvec 8 64 := by
  rw [frame_transport_middle,dotProduct_comm,Matrix.dotProduct_mulVec,
    frame_stabilizers_fix_actual_center,dotProduct_comm]

theorem frame_transport_original_active_slots {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) :
    tightActive (frameTransport D w)=tightActive D := by
  classical
  ext t
  simp only [tightActive,Finset.mem_filter,Finset.mem_univ,true_and,
    frame_transport_original_point_evaluation]

theorem frame_transport_original_selected_slots {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) :
    Sem12Actual.selected (frameTransport D w) 64=Sem12Actual.selected D 64 := by
  classical
  let s:=normalizerSymmetry w
  have hr:=radical_vecMul (stabilizerMatrix s) (stabilizerInverseMatrix s)
    (stabilizers_inverse s).1 (stabilizers_inverse s).2
    (map_autMat _ (stabilizers_autOK s)) (vec 8 64)
  rw [frame_stabilizers_fix_actual_center] at hr
  ext t
  simp only [Sem12Actual.selected,Finset.mem_filter,Finset.mem_univ,true_and,
    frame_transport_middle]
  change (¬∀ v∈radical tau (vec 8 64),(stabilizerMatrix s*ᵥD.b t) ⬝ᵥv=0) ↔ _
  rw [full_factor_vanish_under_dual_map,←hr]

theorem frame_transport_original_remainder_slots {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) :
    tightRemainder (frameTransport D w)=tightRemainder D := by
  rw [tightRemainder,tightRemainder,frame_transport_original_selected_slots,
    frame_transport_original_active_slots]

theorem frame_transport_original_weight_and_live {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (w : ℕ) :
    (frameTransport D w).wt2 (vec 8 64)=D.wt2 (vec 8 64) ∧
    subspaceLive (frameTransport D w).b (radical tau (vec 8 64))=
      subspaceLive D.b (radical tau (vec 8 64)) := by
  constructor
  · change (tightActive (frameTransport D w)).card=(tightActive D).card
    rw [frame_transport_original_active_slots]
  · have hb : (frameTransport D w).b=(fun t=>stabilizerMatrix (normalizerSymmetry w)*ᵥD.b t) :=
      funext (frame_transport_middle D w)
    rw [hb,FlagStrict.live_mulVec]
    have hr:=radical_vecMul (stabilizerMatrix (normalizerSymmetry w))
      (stabilizerInverseMatrix (normalizerSymmetry w))
      (stabilizers_inverse _).1 (stabilizers_inverse _).2
      (map_autMat _ (stabilizers_autOK _)) (vec 8 64)
    rw [frame_stabilizers_fix_actual_center] at hr
    rw [←hr]

theorem checked_original_pair_gives_transported_representative {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (eK : Fin 4 ≃ tightActive D)
    (w : ℕ) (h : NormalizesPair (fun t=>D.a (eK t)) (fun t=>D.c (eK t)) w) :
    ∃ e : Fin 4 ≃ tightActive (frameTransport D w),
      (∀ t,(e t).val=(eK (sharedSlotPermutation (normalizerPermutation w) t)).val) ∧
      ∀ t,(frameTransport D w).a (e t)=vec 8 (representativeFirst (normalizerRepresentative w) t) ∧
        (frameTransport D w).c (e t)=vec 8 (representativeThird (normalizerRepresentative w) t) := by
  classical
  let same : tightActive D ≃ tightActive (frameTransport D w):=
    Equiv.subtypeEquivRight (fun t=>by rw [frame_transport_original_active_slots])
  let e:= (sharedSlotPermutation (normalizerPermutation w)).trans (eK.trans same)
  refine ⟨e,fun _=>rfl,?_⟩
  intro t
  change (frameTransport D w).a (eK (sharedSlotPermutation (normalizerPermutation w) t))=_ ∧
    (frameTransport D w).c (eK (sharedSlotPermutation (normalizerPermutation w) t))=_
  rw [frame_transport_first,frame_transport_third]
  simpa only [ite_apply] using h t

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_transport_actual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_transport_original_point_evaluation
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_transport_original_active_slots
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_transport_original_selected_slots
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_transport_original_remainder_slots
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_transport_original_weight_and_live
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.checked_original_pair_gives_transported_representative
