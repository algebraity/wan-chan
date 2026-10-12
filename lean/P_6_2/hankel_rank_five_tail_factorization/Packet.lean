import P_6_2.hankel_rank_five_tail_factorization.Matrices
import P_6_2.hankel_rank_five_tail_factorization.Factorization
import P_6_2.hankel_rank_five_tail_factorization.TailSpan

open scoped BigOperators
namespace TanukiP62.HankelTail
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev FactorBits := Fin 25 → Fin 5 → Bool
abbrev CoordinateBits := Fin 5 → Fin 13 → Bool
abbrev ProductBits := Fin 25 → Fin 13 → Fin 5 → Bool
abbrev ChainStates := Fin 25 → Fin 13 → List Bool

def fieldFactor (B : FactorBits) : Matrix (Fin 25) (Fin 5) F2 := fun r d => value (B r d)
def fieldCoordinates (Z : CoordinateBits) : Matrix (Fin 5) (Fin 13) F2 := fun d s => value (Z d s)

def firstPair (p : PairBits) (r : Fin 25) (s : Fin 13) : Bool :=
  p (InputContraction.tail s) (rowPair r).1 (rowPair r).2
def basePair (p : PairBits) (r : Fin 25) (s : Fin 13) : Bool :=
  p (InputContraction.tail s) (rowBase r).1 (rowBase r).2
def chainInputs (p : PairBits) (products : ProductBits) (r : Fin 25) (s : Fin 13) : List Bool :=
  [basePair p r s,products r s 0,products r s 1,products r s 2,products r s 3]

/-- Reuse the two old exact pair products. Five XOR states combine these
with the first four factor products; the two constant-zero final clauses
compare the last XOR state to the fifth factor product. -/
structure Packet (p : PairBits) (B : FactorBits) (Z : CoordinateBits)
    (products : ProductBits) (states : ChainStates) : Prop where
  product_gates : ∀ r s d, AndCNF (B r d) (Z d s) (products r s d)=true
  state_lengths : ∀ r s, (states r s).length=5
  chains : ∀ r s, Parity.Chain (firstPair p r s) (chainInputs p products r s) (states r s)
  final_parities : ∀ r s, Parity.FinalCNF (Parity.lastState (firstPair p r s) (states r s))
    (products r s 4) false=true

theorem seven_fold_value (a b : Bool) (t : Fin 5 → Bool) :
    value ([b,t 0,t 1,t 2,t 3,t 4].foldl Bool.xor a)=
      (value a+value b)+(∑ d : Fin 5,value (t d)) := by
  rw [fold_is_sum]
  simp [Fin.sum_univ_succ]
  ring

theorem seven_parity_iff (a b : Bool) (t : Fin 5 → Bool) :
    [b,t 0,t 1,t 2,t 3,t 4].foldl Bool.xor a=false ↔
      value a+value b=∑ d : Fin 5,value (t d) := by
  constructor
  · intro h
    have hv := congrArg value h
    rw [seven_fold_value] at hv
    exact (add_eq_zero_iff_equal _ _).mp hv
  · intro h
    apply value_injective
    rw [seven_fold_value]
    exact (add_eq_zero_iff_equal _ _).mpr h

theorem pair_values (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (hc : Circuit u v w p terms oldStates) :
    ∀ s i j, value (p s i j)=value (u s i)*value (v s j) := by
  intro s i j
  rw [(and_cnf_exact _ _ _).mp (hc.pair_gates s i j),and_is_multiplication]

theorem packet_sound (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (hc : Circuit u v w p terms oldStates)
    (B : FactorBits) (Z : CoordinateBits) (products : ProductBits) (states : ChainStates)
    (hp : Packet p B Z products states) :
    D (fun s i => value (u s i)) (fun s j => value (v s j)) =
      fieldFactor B * fieldCoordinates Z := by
  ext r s
  have hf := (Parity.parity_chain_exact (firstPair p r s) (products r s 4) false
    (chainInputs p products r s)).mp ⟨states r s,hp.chains r s,hp.final_parities r s⟩
  change [basePair p r s,products r s 0,products r s 1,products r s 2,products r s 3,products r s 4].foldl
    Bool.xor (firstPair p r s)=false at hf
  have he := (seven_parity_iff _ _ _).mp hf
  have ht : ∀ d, value (products r s d)=value (B r d)*value (Z d s) := by
    intro d
    rw [(and_cnf_exact _ _ _).mp (hp.product_gates r s d),and_is_multiplication]
  simp only [firstPair,basePair,pair_values u v w p terms oldStates hc,ht] at he
  exact he

theorem selected_inputs_of_packet (u v : InputBits) (w : OutputBits) (ev : MiddleStates)
    (hp : ThreeEvaluation.Packet u v w ev) :
    SelectedInputs (fun s i => value (u s i)) (fun s j => value (v s j)) := by
  intro a
  constructor
  · funext i
    change value (u (slot a) i)=selected a i
    rw [hp.first_selected,value_encode]
  · funext i
    change value (v (slot a) i)=selected a i
    rw [hp.second_selected,value_encode]

theorem packet_extension_from_factorization (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (hc : Circuit u v w p terms oldStates)
    (B : Matrix (Fin 25) (Fin 5) F2) (Z : Matrix (Fin 5) (Fin 13) F2)
    (hfac : D (fun s i => value (u s i)) (fun s j => value (v s j)) = B*Z) :
    ∃ products states, Packet p (fun r d => encode (B r d)) (fun d s => encode (Z d s)) products states := by
  let bb : FactorBits := fun r d => encode (B r d)
  let zz : CoordinateBits := fun d s => encode (Z d s)
  let products : ProductBits := fun r s d => bb r d && zz d s
  have hex : ∀ r s, ∃ aux, Parity.Chain (firstPair p r s) (chainInputs p products r s) aux ∧
      Parity.FinalCNF (Parity.lastState (firstPair p r s) aux) (products r s 4) false=true := by
    intro r s
    apply (Parity.parity_chain_exact _ _ _ _).mpr
    change [basePair p r s,products r s 0,products r s 1,products r s 2,products r s 3,products r s 4].foldl
      Bool.xor (firstPair p r s)=false
    apply (seven_parity_iff _ _ _).mpr
    have he := congrFun (congrFun hfac r) s
    rw [Matrix.mul_apply] at he
    simpa only [D,difference,pairProduct,firstPair,basePair,
      pair_values u v w p terms oldStates hc,products,bb,zz,and_is_multiplication,value_encode] using he
  let states : ChainStates := fun r s => Classical.choose (hex r s)
  have hs : ∀ r s, Parity.Chain (firstPair p r s) (chainInputs p products r s) (states r s) ∧
      Parity.FinalCNF (Parity.lastState (firstPair p r s) (states r s)) (products r s 4) false=true :=
    fun r s => Classical.choose_spec (hex r s)
  refine ⟨products,states,⟨?_,?_,fun r s => (hs r s).1,fun r s => (hs r s).2⟩⟩
  · intro r s d
    exact (and_cnf_exact _ _ _).mpr rfl
  · intro r s
    simpa only [chainInputs,List.length_cons,List.length_nil] using
      Parity.chain_length _ _ _ (hs r s).1

/-- Supply only the 190 factor bits, 1625 product states and 1625 XOR
states. All original primary, pair, term, sum and shape states are parameters
and therefore remain unchanged; any further old predicates remain true. -/
theorem same_assignment_extension (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev) :
    ∃ B Z products states, Packet p B Z products states := by
  let uf : Fin 16 → VecIn := fun s i => value (u s i)
  let vf : Fin 16 → VecIn := fun s i => value (v s i)
  let wf : Fin 16 → VecOut := fun s i => value (w s i)
  have he := circuit_sound u v w p terms oldStates hc
  have hs := selected_inputs_of_packet u v w ev hp
  obtain ⟨B,Z,hfac⟩ := factorization_of_rank_le_five (D uf vf) (rank_at_most_five uf vf wf he hs)
  obtain ⟨products,states,h⟩ := packet_extension_from_factorization u v w p terms oldStates hc B Z hfac
  exact ⟨_,_,products,states,h⟩

#print axioms seven_parity_iff
#print axioms packet_sound
#print axioms packet_extension_from_factorization
#print axioms same_assignment_extension
end
end TanukiP62.HankelTail
