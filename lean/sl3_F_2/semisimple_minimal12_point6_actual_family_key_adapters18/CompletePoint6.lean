import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.OneFamilyRemaining
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family4Adapter

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts

/-- All seven exact original raw-family gates are discharged. -/
theorem all_seven_actual_original_raw_families :
    ∀ family,FamilyOriginalRawObstructions family :=
  all_named_families_of_remaining_one actual_family4_original_raw_obstructions

/-- Actual all-center selected point6 completion obstruction, without a
caller-supplied family, count, normalization, support or coefficient premise. -/
theorem actual_sem_live12_point6_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : D.wt2 (vec 8 x)=6) : False :=
  actual_sem_live12_point6_impossible_of_one_remaining_family
    actual_family4_original_raw_obstructions hr D hD x hx hs hl hk

/-- A completion-level live floor; the intrinsic SEM rank remains twelve. -/
theorem actual_sem_own_point6_live_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL) (hw : D.wt2 (vec 8 x)=6) :
    13≤subspaceLive D.b (radical tau (vec 8 x)) := by
  have hlo:=Sem12Actual.actual_rank4_live_ge_twelve D hD x hx
  by_contra hn
  have he : subspaceLive D.b (radical tau (vec 8 x))=12 := by omega
  exact actual_sem_live12_point6_impossible hr D hD x hx hs he hw

theorem actual_sem_all_modes_point6_live_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL) :
    (D.wt1 (vec 8 x)=6 → 13≤subspaceLive D.a (radical tau (vec 8 x))) ∧
    (D.wt2 (vec 8 x)=6 → 13≤subspaceLive D.b (radical tau (vec 8 x))) ∧
    (D.wt3 (vec 8 x)=6 → 13≤subspaceLive D.c (radical tau (vec 8 x))) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨actual_sem_own_point6_live_ge_thirteen hr D.swap12 h12 x hx hs,
    actual_sem_own_point6_live_ge_thirteen hr D hD x hx hs,
    actual_sem_own_point6_live_ge_thirteen hr D.swap23 h23 x hx hs⟩

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_seven_actual_original_raw_families
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_sem_live12_point6_impossible
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_sem_own_point6_live_ge_thirteen
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_sem_all_modes_point6_live_ge_thirteen
