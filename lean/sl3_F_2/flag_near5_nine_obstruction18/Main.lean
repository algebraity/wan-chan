import sl3_F_2.flag_near5_nine_obstruction18.Canonical
import sl3_F_2.flag_near5_nine_obstruction18.HighRanks

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

theorem map_weights {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (A : Matrix (Fin 8) (Fin 8) F2) (x : V8) :
    (D.map A A A).wt1 x=D.wt1 (x ᵥ* A) ∧
    (D.map A A A).wt2 x=D.wt2 (x ᵥ* A) ∧
    (D.map A A A).wt3 x=D.wt3 (x ᵥ* A) := by
  have he (v : V8) : (A*ᵥ v) ⬝ᵥ x=v ⬝ᵥ (x ᵥ* A) := by
    rw [dotProduct_comm,Matrix.dotProduct_mulVec,dotProduct_comm]
  simp only [Decomp.wt1,Decomp.wt2,Decomp.wt3,Decomp.map,he,and_self]

theorem flag_impossible_eighteen (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (hb : D.wt2 (vec 8 x)=9) (hc : D.wt3 (vec 8 x)=5) : False := by
  obtain ⟨w,hw,heq,h1⟩ := flags_conj_E12 x hx
  obtain ⟨hw4,hgh,hhg,hvec⟩ := orbit_facts w hw
  have hmap : vec 8 1 ᵥ* conjMat w.2.2.1 w.2.2.2=vec 8 x := by
    rw [vecMul_conjMat,← h1,← hvec,heq]
  let E := D.map (conjMat w.2.2.1 w.2.2.2) (conjMat w.2.2.1 w.2.2.2) (conjMat w.2.2.1 w.2.2.2)
  have hE : E.eval=tau := by rw [Decomp.eval_map,hD,tau_map_conj _ _ hhg]
  have hweights := map_weights D (conjMat w.2.2.1 w.2.2.2) (vec 8 1)
  rw [hmap] at hweights
  exact canonical_impossible E hE (hweights.1.trans ha) (hweights.2.1.trans hb) (hweights.2.2.trans hc)

/-- No actual ordinary decomposition with at most eighteen terms has the
FLAG point-weight profile (5,9,5). Zero and repeated factors are permitted. -/
theorem flag_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (hb : D.wt2 (vec 8 x)=9) (hc : D.wt3 (vec 8 x)=5) : False := by
  have hl := middle_live_thirteen hr D hD x hx ha hc
  have he := length_eighteen hr D hD x hx ha hl
  subst r
  exact flag_impossible_eighteen D hD x hx ha hb hc

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.flag_impossible
