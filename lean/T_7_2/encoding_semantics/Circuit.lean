import T_7_2.encoding_semantics.Parity
import T_7_2.encoding_semantics.BooleanField
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiT72.BooleanCircuit
noncomputable section
set_option maxHeartbeats 0

abbrev Factors := Fin 17 → Fin 7 → Bool
abbrev Pairs := Fin 17 → Fin 7 → Fin 7 → Bool
abbrev Terms := Fin 17 → Fin 7 → Fin 7 → Fin 7 → Bool
abbrev States := Fin 7 → Fin 7 → Fin 7 → List Bool

def targetBit (i j k : Fin 7) : Bool := decide (i.val + j.val = k.val)

theorem target_value (i j k : Fin 7) : BooleanField.value (targetBit i j k) = tensor i j k := by
  unfold targetBit tensor BooleanField.value
  split_ifs <;> simp_all

def middle (terms : Fin 17 → Bool) : List Bool :=
  List.ofFn (fun s : Fin 15 => terms s.succ.castSucc)

theorem seventeen_fold_sum (terms : Fin 17 → Bool) :
    BooleanField.value ((middle terms ++ [terms (Fin.last 16)]).foldl Bool.xor (terms 0)) =
      ∑ s : Fin 17, BooleanField.value (terms s) := by
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil,
    BooleanField.xor_is_addition, BooleanField.fold_is_sum]
  rw [Fin.sum_univ_castSucc, Fin.sum_univ_succ]
  simp only [middle, List.map_ofFn, Fin.sum_ofFn, Function.comp_apply, Fin.castSucc_zero]

theorem seventeen_parity_exact (terms : Fin 17 → Bool) (target : Bool) :
    (∃ states, Parity.Chain (terms 0) (middle terms) states ∧
      Parity.FinalCNF (Parity.lastState (terms 0) states) (terms (Fin.last 16)) target = true) ↔
      (∑ s : Fin 17, BooleanField.value (terms s)) = BooleanField.value target := by
  rw [Parity.parity_chain_exact]
  constructor
  · intro h
    rw [← seventeen_fold_sum, h]
  · intro h
    apply BooleanField.value_injective
    rw [seventeen_fold_sum, h]

/-- The exact indexed baseline clauses, with independent Boolean input families. -/
structure Circuit (u v w : Factors) (pairs : Pairs) (terms : Terms) (states : States) : Prop where
  pair_gates : ∀ s i j, AndCNF (u s i) (v s j) (pairs s i j) = true
  term_gates : ∀ s i j k, AndCNF (pairs s i j) (w s k) (terms s i j k) = true
  state_lengths : ∀ i j k, (states i j k).length = 15
  chains : ∀ i j k, Parity.Chain (terms 0 i j k) (middle (fun s => terms s i j k)) (states i j k)
  final_bits : ∀ i j k,
    Parity.FinalCNF (Parity.lastState (terms 0 i j k) (states i j k))
      (terms (Fin.last 16) i j k) (targetBit i j k) = true

theorem circuit_sound (u v w : Factors) (pairs : Pairs) (terms : Terms) (states : States)
    (h : Circuit u v w pairs terms states) :
    coefficientExact (fun s i => BooleanField.value (u s i))
      (fun s j => BooleanField.value (v s j)) (fun s k => BooleanField.value (w s k)) := by
  intro i j k
  have ht : ∀ s, terms s i j k = (u s i && v s j && w s k) := by
    intro s
    exact triple_product_exact _ _ _ _ _ (h.pair_gates s i j) (h.term_gates s i j k)
  have hp := (seventeen_parity_exact (fun s => terms s i j k) (targetBit i j k)).mp
    ⟨states i j k, h.chains i j k, h.final_bits i j k⟩
  simpa only [ht, BooleanField.triple_is_product, target_value] using hp

theorem circuit_extension (u v w : Factors)
    (he : coefficientExact (fun s i => BooleanField.value (u s i))
      (fun s j => BooleanField.value (v s j)) (fun s k => BooleanField.value (w s k))) :
    ∃ pairs terms states, Circuit u v w pairs terms states := by
  let pairs : Pairs := fun s i j => u s i && v s j
  let terms : Terms := fun s i j k => u s i && v s j && w s k
  have hex : ∀ i j k, ∃ zs, Parity.Chain (terms 0 i j k) (middle (fun s => terms s i j k)) zs ∧
      Parity.FinalCNF (Parity.lastState (terms 0 i j k) zs)
        (terms (Fin.last 16) i j k) (targetBit i j k) = true := by
    intro i j k
    apply (seventeen_parity_exact (fun s => terms s i j k) (targetBit i j k)).mpr
    simpa only [terms, BooleanField.triple_is_product, target_value] using he i j k
  let states : States := fun i j k => Classical.choose (hex i j k)
  have hs := fun i j k => Classical.choose_spec (hex i j k)
  refine ⟨pairs, terms, states, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · intro s i j
    exact (and_cnf_exact _ _ _).mpr rfl
  · intro s i j k
    exact (and_cnf_exact _ _ _).mpr rfl
  · intro i j k
    simpa only [states, middle, List.length_ofFn] using Parity.chain_length _ _ _ (hs i j k).1
  · exact fun i j k => (hs i j k).1
  · exact fun i j k => (hs i j k).2

theorem circuit_iff (u v w : Factors) :
    (∃ pairs terms states, Circuit u v w pairs terms states) ↔
      coefficientExact (fun s i => BooleanField.value (u s i))
        (fun s j => BooleanField.value (v s j)) (fun s k => BooleanField.value (w s k)) := by
  constructor
  · rintro ⟨pairs, terms, states, hc⟩
    exact circuit_sound _ _ _ _ _ _ hc
  · exact circuit_extension _ _ _

theorem field_formula_extension (u v w : Fin 17 → Vec) (he : coefficientExact u v w) :
    ∃ pairs terms states, Circuit (fun s i => BooleanField.encode (u s i))
      (fun s j => BooleanField.encode (v s j)) (fun s k => BooleanField.encode (w s k))
      pairs terms states := by
  apply circuit_extension
  simpa only [BooleanField.value_encode] using he

#print axioms seventeen_fold_sum
#print axioms seventeen_parity_exact
#print axioms circuit_sound
#print axioms circuit_extension
#print axioms circuit_iff
#print axioms field_formula_extension
end
end TanukiT72.BooleanCircuit
