import sl3_F_2.flag_near5_exclusion18.FlagTransport

namespace Sl3Rank.Sl3.FlagNoFive
open Matrix Finset Bits PC
set_option maxHeartbeats 1600000

/-- Every actual FLAG point avoids weight five in the first factor family.
Zero factors, repetitions and decompositions shorter than eighteen are allowed. -/
theorem first_weight_ne_five {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) : D.wt1 (vec 8 x)≠5 := by
  intro hw
  have hf := FlagFive.opposite_live_floors D x hD hx
  rcases FlagFive.five_opposite_live_le D x hr hD hx hw with hb | hc
  · exact second_live_ne_thirteen hr D hD x hx (by omega)
  · have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    apply second_live_ne_thirteen hr D.swap23 h23 x hx
    change subspaceLive D.c (radical tau (vec 8 x))=13
    omega

/-- Universal no-FLAG-five result in all three factor modes. -/
theorem all_weights_ne_five {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) :
    D.wt1 (vec 8 x)≠5 ∧ D.wt2 (vec 8 x)≠5 ∧ D.wt3 (vec 8 x)≠5 := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h2312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨first_weight_ne_five hr D hD x hx,first_weight_ne_five hr D.swap12 h12 x hx,
    first_weight_ne_five hr D.swap23.swap12 h2312 x hx⟩

theorem second_live_ge_fourteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) : 14≤subspaceLive D.b (radical tau (vec 8 x)) := by
  have hf := (FlagFive.opposite_live_floors D x hD hx).1
  have hn := second_live_ne_thirteen hr D hD x hx
  omega

/-- Every full-decomposition factor family is at least fourteen-live on every
FLAG radical. This is a capacity statement, not an intrinsic restriction rank. -/
theorem all_radical_lives_ge_fourteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) :
    14≤subspaceLive D.a (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨second_live_ge_fourteen hr D.swap12 h12 x hx,second_live_ge_fourteen hr D hD x hx,
    second_live_ge_fourteen hr D.swap23 h23 x hx⟩
end Sl3Rank.Sl3.FlagNoFive
#print axioms Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five
#print axioms Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen
