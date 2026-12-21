import sl3_F_2.rank4_low_direction18.NoSix

namespace Sl3Rank.Sl3.Rank4LowDirection
open Matrix Finset Bits LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

/-- Complete actual selected-first-family low direction, with lower18 and the
three new classification refutations explicitly supplied. -/
theorem first_mode_low (hcap : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(Sat.toCNF (Sat.TriangleFreeLifts.encode k)).Unsat)
    (hLower : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ z∈rank4,D.wt1 (vec 8 z)≤6 := by
  classical
  by_contra hn
  have hHigh : HighRank4 D := by
    intro z hz
    have hnot : ¬D.wt1 (vec 8 z)≤6 := by intro he;exact hn ⟨z,hz,he⟩
    omega
  exact TriangleFreeEquivalence.impossible_of_unsat hcap hlifts tau_isSymm tau_alt D hD
    rank_contract_ge_four (tight_six_rank D hHigh) (factors_nonzero D hLower hD)
    (minimum_six D hD hHigh) (no_six_triple D hD hHigh)

/-- Each ordinary trace factor family separately has a physical rank-four
input of weight at most six. No common input across modes is asserted. -/
theorem every_mode_low (hcap : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(Sat.toCNF (Sat.TriangleFreeLifts.encode k)).Unsat)
    (hLower : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (m : Fin 3) : ∃ z∈rank4,Sat.SharedCounters.rawWeight D m z≤6 := by
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  fin_cases m
  · change ∃ z∈rank4,D.wt1 (vec 8 z)≤6
    exact first_mode_low hcap hlifts hLower D hD
  · change ∃ z∈rank4,D.wt2 (vec 8 z)≤6
    exact first_mode_low hcap hlifts hLower D.swap12 hD12
  · change ∃ z∈rank4,D.wt3 (vec 8 z)≤6
    exact first_mode_low hcap hlifts hLower D.swap23.swap12 hD312

theorem first_mode_low_le18 (hcap : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(Sat.toCNF (Sat.TriangleFreeLifts.encode k)).Unsat)
    (hLower : 18≤tau.rank) {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    ∃ z∈rank4,D.wt1 (vec 8 z)≤6 := by
  have he : r+(18-r)=18 := by omega
  let E : Decomp (Fin 8) (Fin 8) (Fin 8) 18 := (D.pad (18-r)).castLength he
  have hE : E.eval=tau := (Decomp.eval_castLength he _).trans ((D.eval_pad _).trans hD)
  obtain ⟨z,hz,hw⟩ := first_mode_low hcap hlifts hLower E hE
  refine ⟨z,hz,?_⟩
  change ((D.pad (18-r)).castLength he).wt1 (vec 8 z)≤6 at hw
  rwa [Decomp.wt1_castLength,Decomp.wt1_pad] at hw

/-- Padding extends the necessary condition uniformly through length eighteen. -/
theorem every_mode_low_le18 (hcap : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(Sat.toCNF (Sat.TriangleFreeLifts.encode k)).Unsat)
    (hLower : 18≤tau.rank) {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (m : Fin 3) :
    ∃ z∈rank4,Sat.SharedCounters.rawWeight D m z≤6 := by
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  fin_cases m
  · change ∃ z∈rank4,D.wt1 (vec 8 z)≤6
    exact first_mode_low_le18 hcap hlifts hLower hr D hD
  · change ∃ z∈rank4,D.wt2 (vec 8 z)≤6
    exact first_mode_low_le18 hcap hlifts hLower hr D.swap12 hD12
  · change ∃ z∈rank4,D.wt3 (vec 8 z)≤6
    exact first_mode_low_le18 hcap hlifts hLower hr D.swap23.swap12 hD312

end Sl3Rank.Sl3.Rank4LowDirection
#print axioms Sl3Rank.Sl3.Rank4LowDirection.first_mode_low
#print axioms Sl3Rank.Sl3.Rank4LowDirection.every_mode_low
