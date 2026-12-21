import sl3_F_2.flag_near5_exclusion18.LinearDomains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.OrbitTarget
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem mulVec_mem_spanL_of_basis (P : Matrix (Fin 7) (Fin 7) F2)
 (U V : List ℕ) (h : ∀ u∈U,P*ᵥ vec 7 u∈spanL 7 V)
 (v : Fin 7 → F2) (hv : v∈spanL 7 U) : P*ᵥ v∈spanL 7 V := by
 unfold spanL at hv
 induction hv using Submodule.span_induction with
 | mem w hw =>
   obtain ⟨u,hu,rfl⟩ := hw
   exact h u hu
 | zero => rw [mulVec_zero];exact Submodule.zero_mem _
 | add v w _ _ hv hw => rw [mulVec_add];exact Submodule.add_mem _ hv hw
 | smul a v _ hv => rw [mulVec_smul];exact Submodule.smul_mem _ a hv

def ordinaryTransform (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (s : Fin 16) (p : Equiv.Perm (Fin 13)) (swap : Bool) :
 Decomp (Fin 4) (Fin 7) (Fin 7) 13 :=
 let F := (E.map (stabilizerMaps s).A (stabilizerMaps s).B (stabilizerMaps s).B).reindex p
 if swap then F.swap23 else F

theorem small_target_swap23 : smallTarget.swap23=smallTarget := by decide +kernel

theorem ordinaryTransform_target (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (hE : E.eval=smallTarget) (s : Fin 16) (p : Equiv.Perm (Fin 13)) (swap : Bool) :
 (ordinaryTransform E s p swap).eval=smallTarget := by
 cases swap
 · change ((E.map (stabilizerMaps s).A (stabilizerMaps s).B (stabilizerMaps s).B).reindex p).eval=_
   rw [Decomp.eval_reindex,Decomp.eval_map,hE]
   exact stabilizer_target_checked s
 · change (((E.map (stabilizerMaps s).A (stabilizerMaps s).B (stabilizerMaps s).B).reindex p).swap23).eval=_
   rw [Decomp.eval_swap23,Decomp.eval_reindex,Decomp.eval_map,hE,stabilizer_target_checked]
   exact small_target_swap23

theorem ordinaryTransform_first (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (q : Fin 13 → Fin 4 → F2) (hq : E.a=q)
 (s : Fin 16) (p : Equiv.Perm (Fin 13)) (swap : Bool)
 (hf : ∀ t,(stabilizerMaps s).A*ᵥ q (p t)=q t) :
 (ordinaryTransform E s p swap).a=q := by
 cases swap <;> funext t <;>
   change (stabilizerMaps s).A*ᵥ E.a (p t)=q t <;> rw [hq] <;> exact hf t

/-- Literal basis images prove full factor-domain membership after a single
whole-term permutation, simultaneous linear map, and optional mode swap. -/
theorem ordinaryTransform_memberships
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (s : Fin 16) (p : Equiv.Perm (Fin 13)) (swap : Bool)
 (U V U' V' : Fin 13 → List ℕ)
 (hu : ∀ t,E.b t∈spanL 7 (U t)) (hv : ∀ t,E.c t∈spanL 7 (V t))
 (hU : ∀ t,∀ u∈(if swap then V (p t) else U (p t)),
   (stabilizerMaps s).B*ᵥ vec 7 u∈spanL 7 (U' t))
 (hV : ∀ t,∀ v∈(if swap then U (p t) else V (p t)),
   (stabilizerMaps s).B*ᵥ vec 7 v∈spanL 7 (V' t)) :
 (∀ t,(ordinaryTransform E s p swap).b t∈spanL 7 (U' t)) ∧
 (∀ t,(ordinaryTransform E s p swap).c t∈spanL 7 (V' t)) := by
 cases swap
 · constructor
   · intro t
     exact mulVec_mem_spanL_of_basis _ _ _ (hU t) _ (hu (p t))
   · intro t
     exact mulVec_mem_spanL_of_basis _ _ _ (hV t) _ (hv (p t))
 · constructor
   · intro t
     exact mulVec_mem_spanL_of_basis _ _ _ (hU t) _ (hv (p t))
   · intro t
     exact mulVec_mem_spanL_of_basis _ _ _ (hV t) _ (hu (p t))
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.mulVec_mem_spanL_of_basis
#print axioms Sl3Rank.BinaryMinor.ordinaryTransform_target
#print axioms Sl3Rank.BinaryMinor.ordinaryTransform_first
#print axioms Sl3Rank.BinaryMinor.ordinaryTransform_memberships
