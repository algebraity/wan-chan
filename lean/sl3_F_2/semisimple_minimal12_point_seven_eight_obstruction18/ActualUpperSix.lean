import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualLineCoverClosed
import sl3_F_2.semisimple_minimal12_point_upper8_18.ActualUpperEight

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits PC MinimalLive Sem12Actual

/-- The7/8 exclusion and earlier upper8 bound give this narrow conditional
completion bound, independently of point6/tight4 completion. -/
theorem actual_sem_live12_own_point_le_six {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    D.wt2 (vec 8 x)≤6 := by
  have h8:=Sem12HighPoint.actual_sem_live12_own_point_le_eight hr D hD x hx hs hl
  by_contra hn
  have h7 : 7≤D.wt2 (vec 8 x) := by omega
  exact actual_all_SEM_point7_8_impossible hr D hD x hx hs hl ⟨h7,h8⟩

theorem actual_sem_all_modes_live12_own_point_le_six {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    (subspaceLive D.a (radical tau (vec 8 x))=12 → D.wt1 (vec 8 x)≤6) ∧
    (subspaceLive D.b (radical tau (vec 8 x))=12 → D.wt2 (vec 8 x)≤6) ∧
    (subspaceLive D.c (radical tau (vec 8 x))=12 → D.wt3 (vec 8 x)≤6) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨actual_sem_live12_own_point_le_six hr D.swap12 h12 x hx hs,
    actual_sem_live12_own_point_le_six hr D hD x hx hs,
    actual_sem_live12_own_point_le_six hr D.swap23 h23 x hx hs⟩

/-- A full-completion live floor, with own weight at least7 explicit. -/
theorem actual_sem_own_point_ge_seven_live_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) (hw : 7≤D.wt2 (vec 8 x)) :
    13≤subspaceLive D.b (radical tau (vec 8 x)) := by
  have h12:=actual_rank4_live_ge_twelve D hD x hx
  by_contra hn
  have hl : subspaceLive D.b (radical tau (vec 8 x))=12 := by omega
  have h6:=actual_sem_live12_own_point_le_six hr D hD x hx hs hl
  omega

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_sem_live12_own_point_le_six
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_sem_all_modes_live12_own_point_le_six
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_sem_own_point_ge_seven_live_ge_thirteen
