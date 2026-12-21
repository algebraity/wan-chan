import sl3_F_2.flag_near5_commuting_strict_live16_18.Paired

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- An actual factor-map preserves live counts under the dual input image. -/
theorem live_mulVec {r : ℕ} (f : Fin r → V8) (A : Matrix (Fin 8) (Fin 8) F2)
    (W : Submodule F2 V8) :
    subspaceLive (fun t => A*ᵥ f t) W=subspaceLive f (W.map (vecMulLin A)) := by
  classical
  have he (v w : V8) : (A*ᵥ v) ⬝ᵥ w=v ⬝ᵥ (w ᵥ* A) := by
    rw [dotProduct_comm,Matrix.dotProduct_mulVec,dotProduct_comm]
  unfold subspaceLive
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  apply not_congr
  constructor
  · intro h w hw
    obtain ⟨v,hv,rfl⟩ := Submodule.mem_map.1 hw
    change f t ⬝ᵥ (v ᵥ* A)=0
    rw [← he]
    exact h v hv
  · intro h w hw
    rw [he]
    exact h _ (Submodule.mem_map.2 ⟨w,hw,rfl⟩)

theorem two_fives_own_live_sixteen (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    16≤subspaceLive D.a (radical tau (vec 8 x)) := by
  obtain ⟨w,hw,heq,h1⟩ := flags_conj_E12 x hx
  obtain ⟨hw4,hgh,hhg,hvec⟩ := orbit_facts w hw
  let A := conjMat w.2.2.1 w.2.2.2
  let B := conjMat w.2.2.2 w.2.2.1
  have hmap : vec 8 1 ᵥ* A=vec 8 x := by
    change vec 8 1 ᵥ* conjMat w.2.2.1 w.2.2.2=vec 8 x
    rw [vecMul_conjMat,← h1,← hvec,heq]
  let E := D.map A A A
  have hE : E.eval=tau := by rw [Decomp.eval_map,hD,tau_map_conj _ _ hhg]
  have hweights := FlagNine.map_weights D A (vec 8 1)
  rw [hmap] at hweights
  have hcBound := canonical_own_live_sixteen E hE (hweights.1.trans ha) (hweights.2.2.trans hc)
  have hrad : radical tau (vec 8 x)=(radical tau (vec 8 1)).map (vecMulLin A) := by
    rw [← hmap]
    exact radical_vecMul A B (conjMat_mul _ _ hgh hhg) (conjMat_mul _ _ hhg hgh)
      (tau_map_conj _ _ hhg) _
  change 16≤subspaceLive (fun t => A*ᵥ D.a t) (radical tau (vec 8 1)) at hcBound
  rw [live_mulVec,← hrad] at hcBound
  exact hcBound

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.live_mulVec
#print axioms Sl3Rank.Sl3.FlagStrict.two_fives_own_live_sixteen
