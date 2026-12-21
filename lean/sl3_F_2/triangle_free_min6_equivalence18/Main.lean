import sl3_F_2.triangle_free_min6_equivalence18.Checks
import sl3_F_2.rank4_low_direction18.Obstructions

namespace Sl3Rank.TriangleFreeEquivalence
open Sl3Rank.TriangleFreeLifts TriangleFreeResidual Matrix Finset
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

noncomputable def Record.permutation (r : Record) (h : r.Ready) : Equiv.Perm (Fin 18) where
  toFun := r.slot
  invFun := r.inverseSlot
  left_inv t := (h.2.2.1 t).2
  right_inv t := (h.2.2.1 t).1

/-- Complete normalized code equivalence, with all three finite refutations
kept as explicit premises. The input change and whole-term permutation are
constructed; no catalogue or physical orientation premise is assumed. -/
theorem normalize_of_unsat (hcap : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(Sat.toCNF (Sat.TriangleFreeLifts.encode k)).Unsat)
    (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤LowWeightDirections.weight f x)
    (hno : NoSixTriple f) :
    ∃ (k : Fin 2) (P Q : Matrix (Fin 8) (Fin 8) F2) (e : Equiv.Perm (Fin 18)),
      P*Q=1 ∧ Q*P=1 ∧ ∀ t,P*ᵥf (e t)=canonicalColumns k t := by
  obtain ⟨F,p,hp⟩ := valid_parameters_exist_of_cap_unsat hcap f hnz hmin hno
  obtain ⟨r,hr,hforms⟩ := Sat.TriangleFreeLifts.listed_of_unsat hlifts F.kind (F.forms ∘ p) hp
  obtain ⟨w,hw,hkind,hwforms⟩ := records_cover F.kind r hr
  have hready := records_ready w hw
  let P0 := pullbackMatrix (inputEquiv F)
  let Q0 := pullbackMatrix (inputEquiv F).symm
  have hPQ0 : P0*Q0=1 := pullback_inverse _
  have hQP0 : Q0*P0=1 := pullback_inverse (inputEquiv F).symm
  let P := w.matrix*P0
  let Q := Q0*w.inverseMatrix
  let e := (w.permutation hready).trans (termPermutation F p)
  refine ⟨w.targetKind,P,Q,e,?_,?_,?_⟩
  · calc
      P*Q=w.matrix*(P0*Q0)*w.inverseMatrix := by simp only [P,Q,Matrix.mul_assoc]
      _ = 1 := by rw [hPQ0,Matrix.mul_one,hready.2.2.2.1]
  · calc
      Q*P=Q0*(w.inverseMatrix*w.matrix)*P0 := by simp only [P,Q,Matrix.mul_assoc]
      _ = 1 := by rw [hready.2.2.2.2.1,Matrix.mul_one,hQP0]
  · intro t
    change (w.matrix*P0)*ᵥf (termPermutation F p (w.slot t))=canonicalColumns w.targetKind t
    rw [← Matrix.mulVec_mulVec]
    have hnorm := columns_normalization F p (w.slot t)
    change P0*ᵥf (termPermutation F p (w.slot t))=columns F.kind (F.forms ∘ p) (w.slot t) at hnorm
    rw [hnorm,hforms]
    have hc := hready.2.2.2.2.2 t
    simpa only [hkind,hwforms] using hc

/-- The complete odd triangle-free minimum-six selected family contradicts
the intrinsic obstructions whenever every weight-six slice has rank at least
six and every nonzero slice has rank at least four. -/
theorem impossible_of_unsat (hcap : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(Sat.toCNF (Sat.TriangleFreeLifts.encode k)).Unsat)
    {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)} (hS : τ.IsSymm)
    (hAlt : ∀ x z,τ.form x x z=0) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hFloor : ∀ x : Fin 8 → F2,x≠0 → 4≤(τ.contract1 x).rank)
    (hLow : ∀ x,D.wt1 x=6 → 6≤(τ.contract1 x).rank)
    (hnz : ∀ t,D.a t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤LowWeightDirections.weight D.a x)
    (hno : NoSixTriple D.a) : False := by
  obtain ⟨k,P,Q,e,hPQ,hQP,hcanon⟩ := normalize_of_unsat hcap hlifts D.a hnz hmin hno
  have hfirst : ((D.reindex e).map P P P).a=canonicalColumns k := by
    funext t
    exact hcanon t
  fin_cases k
  · apply CodeNormalization.exclude_normalized_code19 hS hAlt D hD hFloor hLow P Q hPQ hQP e
    exact hfirst.trans (show canonicalColumns (⟨0,by decide⟩ : Fin 2)=CodeTightDomains.Code19.q from by rfl)
  · apply CodeNormalization.exclude_normalized_code20 hS hAlt D hD hFloor hLow P Q hPQ hQP e
    exact hfirst.trans (show canonicalColumns (⟨1,by decide⟩ : Fin 2)=CodeTightDomains.Code20.q from by rfl)

end Sl3Rank.TriangleFreeEquivalence
#print axioms Sl3Rank.TriangleFreeEquivalence.normalize_of_unsat
#print axioms Sl3Rank.TriangleFreeEquivalence.impossible_of_unsat
