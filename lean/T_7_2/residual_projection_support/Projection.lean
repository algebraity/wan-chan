import T_7_2.normalized_residual_support.Core
import T_7_2.bilateral_socle_normalization.ClauseMeanings
import T_7_2.contraction_support.SubsetCardinality
import T_6_2.ker_a2_exclusion_packet.Exclusions

open scoped BigOperators
namespace TanukiT72.ResidualProjection
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem projected_output_support {r : Nat}
    (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    13 ≤ Fintype.card {s : Fin r // Residual.projected (w s) ≠ 0} := by
  classical
  let p : Fin r → Prop := fun s => Residual.projected (w s) ≠ 0
  let S := {s : Fin r // p s}
  let e := Fintype.equivFin S
  have hs (i j k : Fin 6) :
      (∑ s : S, u s.val i * v s.val j * Residual.projected (w s.val) k) =
        TanukiT62.tensor i j k := by
    rw [← Finset.sum_subtype (Finset.univ.filter p) (by simp)
      (fun s => u s i * v s j * Residual.projected (w s) k), Finset.sum_filter]
    calc
      _ = ∑ s : Fin r, u s i * v s j * Residual.projected (w s) k := by
        apply Finset.sum_congr rfl
        intro s _
        by_cases hp : p s
        · change Residual.projected (w s) ≠ 0 at hp
          simp [hp]
        · have hz : Residual.projected (w s) = 0 := not_ne_iff.mp hp
          simp [hp, hz]
      _ = TanukiT62.tensor i j k := by
        simpa only [Residual.projected, Residual.tensor, TanukiT62.tensor,
          Fin.val_castSucc] using h i j k.castSucc
  have he : TanukiT62.coefficientExact (fun a => u (e.symm a).val)
      (fun a => v (e.symm a).val) (fun a => Residual.projected (w (e.symm a).val)) := by
    intro i j k
    exact (Equiv.sum_comp e.symm
      (fun s : S => u s.val i * v s.val j * Residual.projected (w s.val) k)).trans (hs i j k)
  exact TanukiT62.KerA2Exclusions.ordinary_length_at_least_thirteen _ _ _ he

theorem flag_exact : ∀ m : Fin 128,
    BilateralSocle.positiveLow m = true ↔ Residual.projected (Masks.mask m) ≠ 0 := by
  decide +kernel

theorem positive_low_iff_bit : ∀ m : Fin 128,
    BilateralSocle.positiveLow m = true ↔ ∃ i : Fin 6, m.val.testBit i.val = true := by
  decide +kernel

theorem normalized_triplet_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) :
    ∀ positions : Finset (Fin 15), positions.card = 3 →
      ∃ s ∈ positions, ∃ i : Fin 6, (c s.succ.succ).val.testBit i.val = true := by
  have hr := Residual.normalized_residual a b c h hn
  have hs := projected_output_support _ _ _ hr
  let flags : Fin 15 → Bool := fun s => BilateralSocle.positiveLow (c s.succ.succ)
  have hb : 13 ≤ Fintype.card {s : Fin 15 // flags s = true} := by
    simpa only [flags, flag_exact] using hs
  have hc : SubsetCardinality.allSubsetClauses flags 3 := by
    apply (SubsetCardinality.clauses_iff_true_card flags (show 13 ≤ 15 by decide)).mpr
    simpa only [SubsetCardinality.true_card_subtype] using hb
  intro positions hp
  obtain ⟨s, hmem, hflag⟩ := hc positions hp
  exact ⟨s, hmem, (positive_low_iff_bit _).mp hflag⟩

#print axioms projected_output_support
#print axioms flag_exact
#print axioms positive_low_iff_bit
#print axioms normalized_triplet_clauses
end
end TanukiT72.ResidualProjection
