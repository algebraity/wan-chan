import sl3_F_2.flag_near5_exclusion18.Cases
import sl3_F_2.flag_near5_commuting_strict_live16_18.Transport

namespace Sl3Rank.Sl3.FlagNoFive
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

theorem second_live_ne_thirteen_eighteen
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) : subspaceLive D.b (radical tau (vec 8 x))≠13 := by
  intro hl
  obtain ⟨w,hw,heq,h1⟩ := flags_conj_E12 x hx
  obtain ⟨hw4,hgh,hhg,hvec⟩ := orbit_facts w hw
  let A := conjMat w.2.2.1 w.2.2.2
  let B := conjMat w.2.2.2 w.2.2.1
  have hmap : vec 8 1 ᵥ* A=vec 8 x := by
    change vec 8 1 ᵥ* conjMat w.2.2.1 w.2.2.2=vec 8 x
    rw [vecMul_conjMat,← h1,← hvec,heq]
  let E := D.map A A A
  have hE : E.eval=tau := by rw [Decomp.eval_map,hD,tau_map_conj _ _ hhg]
  have hrad : radical tau (vec 8 x)=(radical tau (vec 8 1)).map (vecMulLin A) := by
    rw [← hmap]
    exact radical_vecMul A B (conjMat_mul _ _ hgh hhg) (conjMat_mul _ _ hhg hgh)
      (tau_map_conj _ _ hhg) _
  apply canonical_second_live_ne_thirteen E hE
  change subspaceLive (fun t => A*ᵥ D.b t) (radical tau (vec 8 1))=13
  rw [FlagStrict.live_mulVec,← hrad]
  exact hl

/-- The support/minimality argument forces length exactly eighteen if a
thirteen-live FLAG family existed. No global lower-eighteen premise is used. -/
theorem second_live_ne_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) : subspaceLive D.b (radical tau (vec 8 x))≠13 := by
  intro hl
  have ha := (FlagFive.minimal_second_weights D x hr hD hx hl).1
  have he := FlagFour.length_eighteen hr D hD x hx ha hl
  subst r
  exact second_live_ne_thirteen_eighteen D hD x hx hl
end Sl3Rank.Sl3.FlagNoFive
#print axioms Sl3Rank.Sl3.FlagNoFive.second_live_ne_thirteen
