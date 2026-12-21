import T_7_2.rank_16_lower_bound.Transport

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem product_one_right (a : Vec) : truncatedProduct a (Pi.single 0 1) = a := by
  ext k
  fin_cases k <;> simp [truncatedProduct, Pi.single_apply, tensor, Fin.sum_univ_succ]

theorem active_exists {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w)
    (a : Vec) (ha : a ≠ 0) : ∃ s : Fin r, linearEval (u s) a ≠ 0 := by
  by_contra hn
  push_neg at hn
  have hz : reconstructed u v w a (Pi.single 0 1) = 0 := by
    ext k
    simp [reconstructed, hn]
  have he := coefficient_sound u v w h a (Pi.single 0 1)
  rw [product_one_right] at he
  exact ha (he.symm.trans hz)

theorem own_kernel_support_increment {n r : Nat} (c : Fin r → Coordinates n)
    (s : Fin r) (hs : c s ≠ 0) :
    hyperplaneSupport c ⟨c s, hs⟩ + 1 ≤ coordinateSupport c := by
  classical
  let P := Finset.univ.filter (fun t : Fin r => c t ≠ 0)
  let Q := Finset.univ.filter (fun t : Fin r => KernelActive (c t) (c s))
  have hsub : Q ⊆ P := by
    intro t ht
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      ((kernel_active_exact (c t) (c s) hs).mp (Finset.mem_filter.mp ht).2).1⟩
  have hne : Q ≠ P := by
    intro hq
    have hp : s ∈ P := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hs⟩
    rw [← hq] at hp
    have hb := ((kernel_active_exact (c s) (c s) hs).mp (Finset.mem_filter.mp hp).2).2
    exact hb rfl
  have hcard := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hne⟩)
  change Fintype.card {t : Fin r // KernelActive (c t) (c s)} + 1 ≤
    Fintype.card {t : Fin r // c t ≠ 0}
  rw [Fintype.card_subtype, Fintype.card_subtype]
  change Q.card + 1 ≤ P.card
  omega

theorem injectivity_rule {n r bound : Nat} (B : Fin n → Vec) (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (z : Coordinates n) (hz : combination B z ≠ 0)
    (hl : ∀ h : NonzeroCoordinates n, dot h.val z = 1 →
      bound ≤ hyperplaneSupport (fun s => formCoordinates B (u s)) h) :
    bound + 1 ≤ basisSupport B u := by
  obtain ⟨s, hs⟩ := active_exists u v w h (combination B z) hz
  have hd : dot (formCoordinates B (u s)) z ≠ 0 := by
    rw [← evaluation_combination]
    exact hs
  have hc : formCoordinates B (u s) ≠ 0 := by
    intro he
    rw [he] at hd
    exact hd (by simp [dot])
  have ho : dot (formCoordinates B (u s)) z = 1 := (binary_values _).resolve_left hd
  have hlower := hl ⟨formCoordinates B (u s), hc⟩ ho
  have hincrement := own_kernel_support_increment (fun s => formCoordinates B (u s)) s hc
  change bound + 1 ≤ coordinateSupport (fun s => formCoordinates B (u s))
  omega

#print axioms product_one_right
#print axioms active_exists
#print axioms own_kernel_support_increment
#print axioms injectivity_rule
end
end TanukiT72.InternalRank16
