import T_7_2.rank_tight_inverse_pairing_support.Core
import T_7_2.alternating_output_coupling.Gates

open scoped BigOperators
namespace TanukiT72.InversePairingSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def tail (s : Fin 15) : Fin 17 := s.succ.succ
def products5 (pairs : BooleanCircuit.Pairs) (s : Fin 15) : Fin 6 → Bool :=
  fun i => pairs (tail s) i.castSucc (OddOutputRankTen.reverse i).castSucc
def products7 (pairs : BooleanCircuit.Pairs) (s : Fin 15) : Fin 4 → Bool :=
  fun i => pairs (tail s) ⟨i.val+2,by omega⟩ ⟨5-i.val,by omega⟩
def products9 (pairs : BooleanCircuit.Pairs) (s : Fin 15) : Fin 2 → Bool :=
  fun i => pairs (tail s) ⟨i.val+4,by omega⟩ ⟨5-i.val,by omega⟩
def chainInputs {n : Nat} (products : Fin (n+1) → Bool) : List Bool :=
  List.ofFn (fun i : Fin n => products i.succ)
structure Aux where
  feature5 : Fin 15 → List Bool
  feature7 : Fin 15 → List Bool
  feature9 : Fin 15 → List Bool
  pairingFlags : Fin 3 → Fin 15 → Bool
  activeZeroPairing : Fin 4 → Fin 15 → Bool
  triggers : Fin 4 → Bool
def feature5Bit (pairs : BooleanCircuit.Pairs) (x : Aux) (s : Fin 15) : Bool :=
  Parity.lastState (products5 pairs s 0) (x.feature5 s)
def feature7Bit (pairs : BooleanCircuit.Pairs) (x : Aux) (s : Fin 15) : Bool :=
  Parity.lastState (products7 pairs s 0) (x.feature7 s)
def feature9Bit (pairs : BooleanCircuit.Pairs) (x : Aux) (s : Fin 15) : Bool :=
  Parity.lastState (products9 pairs s 0) (x.feature9 s)
def pairingBit (pairs : BooleanCircuit.Pairs) (x : Aux) (q : Fin 4) (s : Fin 15) : Bool :=
  match q.val with
  | 0 => feature5Bit pairs x s
  | 1 => x.pairingFlags 0 s
  | 2 => x.pairingFlags 2 s
  | _ => x.pairingFlags 1 s
def outputBit (c : Fin 17 → Fin 128) (old : AlternatingOutputCoupling.Aux)
    (q : Fin 4) (s : Fin 15) : Bool := AlternatingOutputCoupling.queryBit c old (queryIndex q) s
structure Gates (pairs : BooleanCircuit.Pairs) (c : Fin 17 → Fin 128)
    (old : AlternatingOutputCoupling.Aux) (x : Aux) : Prop where
  feature5 : ∀ s, Parity.Chain (products5 pairs s 0) (chainInputs (products5 pairs s)) (x.feature5 s)
  feature7 : ∀ s, Parity.Chain (products7 pairs s 0) (chainInputs (products7 pairs s)) (x.feature7 s)
  feature9 : ∀ s, Parity.Chain (products9 pairs s 0) (chainInputs (products9 pairs s)) (x.feature9 s)
  pairing34 : ∀ s, XorCNF (feature5Bit pairs x s) (feature9Bit pairs x s) (x.pairingFlags 0 s)=true
  pairing42 : ∀ s, XorCNF (feature5Bit pairs x s) (feature7Bit pairs x s) (x.pairingFlags 1 s)=true
  pairing40 : ∀ s, XorCNF (x.pairingFlags 1 s) (feature9Bit pairs x s) (x.pairingFlags 2 s)=true
  active_zero_pairing : ∀ q s, AndCNF (outputBit c old q s) (!(pairingBit pairs x q s))
    (x.activeZeroPairing q s)=true
  existence_triggers : ∀ q, AlternatingOutputCoupling.ListOrCNF
    (List.ofFn (x.activeZeroPairing q)) (x.triggers q)=true

def chainAux {n : Nat} (products : Fin (n+1) → Bool) : List Bool :=
  Classical.choose (Parity.chain_exists (chainInputs products) (products 0))
theorem chainAux_correct {n : Nat} (products : Fin (n+1) → Bool) :
    Parity.Chain (products 0) (chainInputs products) (chainAux products) :=
  Classical.choose_spec (Parity.chain_exists (chainInputs products) (products 0))
def expectedAux (pairs : BooleanCircuit.Pairs) (c : Fin 17 → Fin 128)
    (old : AlternatingOutputCoupling.Aux) : Aux :=
  let f5 := fun s => chainAux (products5 pairs s)
  let f7 := fun s => chainAux (products7 pairs s)
  let f9 := fun s => chainAux (products9 pairs s)
  let p5 := fun s => Parity.lastState (products5 pairs s 0) (f5 s)
  let p7 := fun s => Parity.lastState (products7 pairs s 0) (f7 s)
  let p9 := fun s => Parity.lastState (products9 pairs s 0) (f9 s)
  let combos : Fin 3 → Fin 15 → Bool :=
    ![fun s => Bool.xor (p5 s) (p9 s),fun s => Bool.xor (p5 s) (p7 s),
      fun s => Bool.xor (Bool.xor (p5 s) (p7 s)) (p9 s)]
  let pb : Fin 4 → Fin 15 → Bool := ![p5,combos 0,combos 2,combos 1]
  let active := fun q s => outputBit c old q s && !(pb q s)
  { feature5 := f5,feature7 := f7,feature9 := f9,pairingFlags := combos,
    activeZeroPairing := active,triggers := fun q => (List.ofFn (active q)).any id }
theorem gates_extension (pairs : BooleanCircuit.Pairs) (c : Fin 17 → Fin 128)
    (old : AlternatingOutputCoupling.Aux) : Gates pairs c old (expectedAux pairs c old) := by
  constructor
  · intro s; exact chainAux_correct _
  · intro s; exact chainAux_correct _
  · intro s; exact chainAux_correct _
  · intro s; exact (xor_cnf_exact _ _ _).mpr rfl
  · intro s; exact (xor_cnf_exact _ _ _).mpr rfl
  · intro s; exact (xor_cnf_exact _ _ _).mpr rfl
  · intro q s
    apply (and_cnf_exact _ _ _).mpr
    fin_cases q <;> rfl
  · intro q; exact (AlternatingOutputCoupling.list_or_cnf_exact _ _).mpr rfl
theorem actual_feature_lengths (pairs : BooleanCircuit.Pairs) (c : Fin 17 → Fin 128)
    (old : AlternatingOutputCoupling.Aux) (x : Aux) (h : Gates pairs c old x) :
    ∀ s, (x.feature5 s).length=5 ∧ (x.feature7 s).length=3 ∧ (x.feature9 s).length=1 := by
  intro s
  have h5 := Parity.chain_length _ _ _ (h.feature5 s)
  have h7 := Parity.chain_length _ _ _ (h.feature7 s)
  have h9 := Parity.chain_length _ _ _ (h.feature9 s)
  simpa only [chainInputs,List.length_ofFn] using And.intro h5 (And.intro h7 h9)
theorem fold_field_sum {n : Nat} (products : Fin (n+1) → Bool) :
    BooleanField.value ((chainInputs products).foldl Bool.xor (products 0))=
      ∑ i : Fin (n+1), BooleanField.value (products i) := by
  rw [BooleanField.fold_is_sum]
  simp only [chainInputs,List.map_ofFn,Fin.sum_ofFn,Function.comp_apply]
  rw [Fin.sum_univ_succ]
theorem actual_feature_field_values (pairs : BooleanCircuit.Pairs) (c : Fin 17 → Fin 128)
    (old : AlternatingOutputCoupling.Aux) (x : Aux) (h : Gates pairs c old x) (s : Fin 15) :
    BooleanField.value (feature5Bit pairs x s)=(∑ i : Fin 6,BooleanField.value (products5 pairs s i)) ∧
    BooleanField.value (feature7Bit pairs x s)=(∑ i : Fin 4,BooleanField.value (products7 pairs s i)) ∧
    BooleanField.value (feature9Bit pairs x s)=(∑ i : Fin 2,BooleanField.value (products9 pairs s i)) := by
  simp only [feature5Bit,feature7Bit,feature9Bit,
    Parity.chain_sound _ _ _ (h.feature5 s),Parity.chain_sound _ _ _ (h.feature7 s),
    Parity.chain_sound _ _ _ (h.feature9 s),fold_field_sum]
  trivial
theorem new_auxiliary_count : 15*(5+3+1)+3*15+4*15+4=244 := by decide
theorem definition_clause_count : (15*(5+3+1)+3*15)*4+4*15*3+4*16=964 := by decide
theorem definition_literal_count : (15*(5+3+1)+3*15)*12+4*15*7+4*46=2764 := by decide

#print axioms gates_extension
#print axioms actual_feature_lengths
#print axioms actual_feature_field_values
#print axioms new_auxiliary_count
#print axioms definition_clause_count
#print axioms definition_literal_count
end
end TanukiT72.InversePairingSupport
