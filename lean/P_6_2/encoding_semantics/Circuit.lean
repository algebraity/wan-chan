import P_6_2.encoding_semantics.BooleanField
import P_6_2.encoding_semantics.Parity

open scoped BigOperators
namespace TanukiP62.Binary
open BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev InputBits := Fin 16 → Fin 6 → Bool
abbrev OutputBits := Fin 16 → Fin 11 → Bool
abbrev PairBits := Fin 16 → Fin 6 → Fin 6 → Bool
abbrev TermBits := Fin 16 → Fin 6 → Fin 6 → Fin 11 → Bool
abbrev SumStates := Fin 6 → Fin 6 → Fin 11 → List Bool

def targetBit (i j : Fin 6) (k : Fin 11) : Bool := decide (i.val + j.val = k.val)

theorem target_value (i j : Fin 6) (k : Fin 11) :
    value (targetBit i j k) = tensor i j k := by
  unfold targetBit tensor value
  by_cases h : i.val + j.val = k.val <;> simp [h]

/-- Start at term0, use fourteen XOR states for terms1..14, and compare
the last state XOR term15 with the target through exactly two clauses. -/
theorem sixteen_chain_sum (terms : Fin 16 → Bool) (states : List Bool)
    (hc : Parity.Chain (terms 0)
      (List.ofFn (fun s : Fin 14 => terms s.succ.castSucc)) states) :
    value (Bool.xor (Parity.lastState (terms 0) states) (terms (Fin.last 15))) =
      ∑ s : Fin 16, value (terms s) := by
  rw [xor_is_addition,Parity.chain_sound _ _ _ hc,fold_is_sum,
    Fin.sum_univ_castSucc,Fin.sum_univ_succ]
  simp only [List.map_ofFn,Fin.sum_ofFn,Function.comp_apply,Fin.castSucc_zero]

/-- Indexed clauses of the unrestricted ordinary sixteen-slot binary
circuit. All output coordinates0..10 and independent input bits are retained.
Integer variable allocation and ordered literals are reviewed separately. -/
structure Circuit (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (states : SumStates) : Prop where
  pair_gates : ∀ s i j, AndCNF (u s i) (v s j) (pairs s i j) = true
  term_gates : ∀ s i j k, AndCNF (pairs s i j) (w s k) (terms s i j k) = true
  state_lengths : ∀ i j k, (states i j k).length = 14
  chains : ∀ i j k, Parity.Chain (terms 0 i j k)
    (List.ofFn (fun s : Fin 14 => terms s.succ.castSucc i j k)) (states i j k)
  final_parities : ∀ i j k, Parity.FinalCNF
    (Parity.lastState (terms 0 i j k) (states i j k))
    (terms (Fin.last 15) i j k) (targetBit i j k) = true

theorem circuit_sound (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (states : SumStates) (h : Circuit u v w pairs terms states) :
    coefficientExact (fun s i => value (u s i)) (fun s j => value (v s j))
      (fun s k => value (w s k)) := by
  intro i j k
  have ht : ∀ s, value (terms s i j k) =
      value (u s i) * value (v s j) * value (w s k) := by
    intro s
    have hp := triple_product_exact (u s i) (v s j) (w s k)
      (pairs s i j) (terms s i j k) (h.pair_gates s i j) (h.term_gates s i j k)
    rw [hp,triple_is_product]
  have hc := sixteen_chain_sum (fun s => terms s i j k) (states i j k) (h.chains i j k)
  have hf := (Parity.final_exact _ _ _).mp (h.final_parities i j k)
  calc
    _ = ∑ s : Fin 16, value (terms s i j k) := by simp_rw [ht]
    _ = value (Bool.xor (Parity.lastState (terms 0 i j k) (states i j k))
        (terms (Fin.last 15) i j k)) := hc.symm
    _ = value (targetBit i j k) := congrArg value hf
    _ = tensor i j k := target_value i j k

theorem circuit_extension (u v : InputBits) (w : OutputBits)
    (he : coefficientExact (fun s i => value (u s i)) (fun s j => value (v s j))
      (fun s k => value (w s k))) :
    ∃ pairs terms states, Circuit u v w pairs terms states := by
  let pairs : PairBits := fun s i j => u s i && v s j
  let terms : TermBits := fun s i j k => u s i && v s j && w s k
  have hex : ∀ i j k, ∃ zs, Parity.Chain (terms 0 i j k)
      (List.ofFn (fun s : Fin 14 => terms s.succ.castSucc i j k)) zs := by
    intro i j k
    exact Parity.chain_exists _ _
  let states : SumStates := fun i j k => Classical.choose (hex i j k)
  have hs : ∀ i j k, Parity.Chain (terms 0 i j k)
      (List.ofFn (fun s : Fin 14 => terms s.succ.castSucc i j k)) (states i j k) :=
    fun i j k => Classical.choose_spec (hex i j k)
  refine ⟨pairs,terms,states,⟨?_,?_,?_,hs,?_⟩⟩
  · intro s i j
    exact (and_cnf_exact _ _ _).mpr rfl
  · intro s i j k
    exact (and_cnf_exact _ _ _).mpr rfl
  · intro i j k
    simpa only [List.length_ofFn] using Parity.chain_length _ _ _ (hs i j k)
  · intro i j k
    apply (Parity.final_exact _ _ _).mpr
    apply value_injective
    rw [sixteen_chain_sum (fun s => terms s i j k) (states i j k) (hs i j k),target_value]
    simpa only [terms,triple_is_product] using he i j k

theorem circuit_iff (u v : InputBits) (w : OutputBits) :
    (∃ pairs terms states, Circuit u v w pairs terms states) ↔
      coefficientExact (fun s i => value (u s i)) (fun s j => value (v s j))
        (fun s k => value (w s k)) := by
  constructor
  · rintro ⟨pairs,terms,states,h⟩
    exact circuit_sound u v w pairs terms states h
  · exact circuit_extension u v w

theorem field_formula_extension (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) :
    ∃ pairs terms states, Circuit (fun s i => encode (u s i))
      (fun s j => encode (v s j)) (fun s k => encode (w s k)) pairs terms states := by
  apply circuit_extension
  simpa only [value_encode] using he

#print axioms sixteen_chain_sum
#print axioms circuit_sound
#print axioms circuit_extension
#print axioms circuit_iff
#print axioms field_formula_extension
end
end TanukiP62.Binary
