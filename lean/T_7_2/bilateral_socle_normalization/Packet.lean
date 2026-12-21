import T_7_2.bilateral_socle_normalization.Existence
import T_7_2.bilateral_socle_normalization.Comparator
import T_7_2.encoding_semantics.Complete

namespace TanukiT72.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Normalized (a b c : Fin 17 → Fin 128) : Prop where
  a0 : a 0 = 64
  b0 : b 0 = 1
  c0 : c 0 = 64
  a1 : a 1 = 1
  b1 : b 1 = 64
  c1 : c 1 = 64
  first_range : ∀ s : Fin 15, 1 ≤ (a s.succ.succ).val ∧ (a s.succ.succ).val < 64
  second_range : ∀ s : Fin 15, 1 ≤ (b s.succ.succ).val ∧ (b s.succ.succ).val < 64
  sorted : ∀ i j : Fin 15, i.val < j.val → (a i.succ.succ).val ≤ (a j.succ.succ).val

theorem mask_tail_range : ∀ m : Fin 128,
    (mask m 6 = 0 ∧ mask m ≠ 0) ↔ (1 ≤ m.val ∧ m.val < 64) := by decide +kernel

theorem existence_masks (u v w : Fin 17 → Vec) (he : coefficientExact u v w) :
    ∃ a b c : Fin 17 → Fin 128,
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      Normalized a b c := by
  obtain ⟨us, vs, ws, hes, h0a, h0b, h0c, h1a, h1b, h1c, ht, ho⟩ := existence_sorted u v w he
  let a := fun s => chooseMask (us s)
  let b := fun s => chooseMask (vs s)
  let c := fun s => chooseMask (ws s)
  have ha : ∀ s, mask (a s) = us s := fun s => chooseMask_correct _
  have hb : ∀ s, mask (b s) = vs s := fun s => chooseMask_correct _
  have hc : ∀ s, mask (c s) = ws s := fun s => chooseMask_correct _
  refine ⟨a, b, c, ?_, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ho⟩⟩
  · simpa only [ha, hb, hc] using hes
  · change chooseMask (us 0) = 64
    rw [h0a, chooseMask_mask]
  · change chooseMask (vs 0) = 1
    rw [h0b, chooseMask_mask]
  · change chooseMask (ws 0) = 64
    rw [h0c, chooseMask_mask]
  · change chooseMask (us 1) = 1
    rw [h1a, chooseMask_mask]
  · change chooseMask (vs 1) = 64
    rw [h1b, chooseMask_mask]
  · change chooseMask (ws 1) = 64
    rw [h1c, chooseMask_mask]
  · intro s
    apply (mask_tail_range _).mp
    simpa only [ha] using And.intro (ht s).1 (ht s).2.2.1
  · intro s
    apply (mask_tail_range _).mp
    simpa only [hb] using And.intro (ht s).2.1 (ht s).2.2.2

def lowWord (m : Fin 128) : Comparator.Word := ⟨m.val % 64, Nat.mod_lt _ (by decide)⟩

theorem same_final_formula_extension (u v w : Fin 17 → Vec) (he : coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
      Normalized a b c ∧
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      (∀ i : Fin 14, Comparator.constraints (lowWord (a i.castSucc.succ.succ))
        (lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states := by
  obtain ⟨a, b, c, h, hn⟩ := existence_masks u v w he
  have hz : ∀ i : Fin 14, ∃ z : Comparator.Aux,
      Comparator.constraints (lowWord (a i.castSucc.succ.succ))
        (lowWord (a i.succ.succ.succ)) z := by
    intro i
    apply (Comparator.comparator_exact _ _).mpr
    simp only [lowWord, Fin.val_mk]
    rw [Nat.mod_eq_of_lt (hn.first_range i.castSucc).2,
      Nat.mod_eq_of_lt (hn.first_range i.succ).2]
    exact hn.sorted i.castSucc i.succ (by simp)
  choose comparators hcomp using hz
  have hc : coefficientExact
      (fun s i => BooleanField.value ((a s).val.testBit i.val))
      (fun s j => BooleanField.value ((b s).val.testBit j.val))
      (fun s k => BooleanField.value ((c s).val.testBit k.val)) := h
  obtain ⟨pairs, terms, states, hcircuit⟩ := BooleanCircuit.circuit_extension _ _ _ hc
  exact ⟨a, b, c, comparators, pairs, terms, states, hn, h, hcomp, hcircuit⟩

theorem ordinary_bound_iff_normalized_circuit :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
        Normalized a b c ∧
        (∀ i : Fin 14, Comparator.constraints (lowWord (a i.castSucc.succ.succ))
          (lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    obtain ⟨a, b, c, z, pairs, terms, states, hn, _, hz, hc⟩ :=
      same_final_formula_extension u' v' w' h'
    exact ⟨a, b, c, z, pairs, terms, states, hn, hz, hc⟩
  · rintro ⟨a, b, c, z, pairs, terms, states, _, _, hc⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms mask_tail_range
#print axioms existence_masks
#print axioms same_final_formula_extension
#print axioms ordinary_bound_iff_normalized_circuit
end
end TanukiT72.BilateralSocle
