import sl3_F_2.semisimple_minimal12_point_upper8_18.ActualCounts
import sl3_F_2.semisimple_minimal12_point_upper8_18.ArithmeticMain
import sl3_F_2.semisimple_minimal12_high_point_exception18.Exception
import sl3_F_2.semisimple_minimal12_point6_count_cover18.SemFrameNormalization

namespace Sl3Rank.Sl3.Sem12HighPoint
open Matrix Finset Bits PC Sem12ProfileCounts
open Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

theorem actual_original_canonical_high_point_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : 9≤D.wt2 (canonicalPoint 4)) : False := by
  have hc:=original_canonical_high_weight_counts hr D hD e q hq hout hown
  have hm:=every_natural_high_count_is_unique (Sem12ProfileCounts.multiplicity q) hc
  apply actual_exceptional_histogram_impossible D hD e q hq hout
  exact hm

theorem actual_canonical_live12_own_point_le_eight {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) :
    D.wt2 (vec 8 64)≤8 := by
  classical
  by_contra hn
  have hw : 9≤D.wt2 (canonicalPoint 4) := by
    have he : canonicalPoint 4=vec 8 64 := canonical_point_eq ⟨4,by decide⟩
    rw [he]
    omega
  obtain ⟨e,hlive,hout⟩:=canonical_live12_selected_embedding D hl
  obtain ⟨q,hq⟩:=exists_original_profiles D e Sem12SlotMinors.canonicalW hlive
  exact actual_original_canonical_high_point_impossible hr D hD e q hq hout hw

/-- A conditional completion bound, never an intrinsic radical rank13 claim. -/
theorem actual_sem_live12_own_point_le_eight {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    D.wt2 (vec 8 x)≤8 := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide +kernel) y hy)
  obtain ⟨f,hf⟩:=sem_frame_cover ⟨x,hb x hx⟩ hx hs
  let E:=semFrameMap D f
  have hE : E.eval=tau:=semFrameMap_actual D hD f
  have hEl : subspaceLive E.b (radical tau (vec 8 64))=12 := by
    rw [semFrameMap_live,hf]
    exact hl
  have hu:=actual_canonical_live12_own_point_le_eight hr E hE hEl
  rw [semFrameMap_own_weight,hf] at hu
  exact hu

theorem actual_sem_all_modes_live12_own_point_le_eight {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    (subspaceLive D.a (radical tau (vec 8 x))=12 → D.wt1 (vec 8 x)≤8) ∧
    (subspaceLive D.b (radical tau (vec 8 x))=12 → D.wt2 (vec 8 x)≤8) ∧
    (subspaceLive D.c (radical tau (vec 8 x))=12 → D.wt3 (vec 8 x)≤8) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨actual_sem_live12_own_point_le_eight hr D.swap12 h12 x hx hs,
    actual_sem_live12_own_point_le_eight hr D hD x hx hs,
    actual_sem_live12_own_point_le_eight hr D.swap23 h23 x hx hs⟩

end Sl3Rank.Sl3.Sem12HighPoint
#print axioms Sl3Rank.Sl3.Sem12HighPoint.actual_original_canonical_high_point_impossible
#print axioms Sl3Rank.Sl3.Sem12HighPoint.actual_canonical_live12_own_point_le_eight
#print axioms Sl3Rank.Sl3.Sem12HighPoint.actual_sem_live12_own_point_le_eight
#print axioms Sl3Rank.Sl3.Sem12HighPoint.actual_sem_all_modes_live12_own_point_le_eight
