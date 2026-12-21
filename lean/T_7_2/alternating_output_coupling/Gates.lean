import T_7_2.alternating_output_coupling.Counting
import T_7_2.alternating_output_coupling.PrimitiveGates

namespace TanukiT72.AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Aux where
  equalBits : Fin 15 → Fin 6 → Bool
  equalWords : Fin 15 → Bool
  parities : Fin 4 → Fin 15 → Bool
  equalActive : Fin 7 → Fin 15 → Bool
  triggers : Fin 7 → Bool
  odd : Fin 15 → Bool
  someTrigger : Bool

def bit (a : Fin 17 → Fin 128) (s : Fin 15) (i : Fin 7) : Bool := (a s.succ.succ).val.testBit i.val

def expectedEqualBit (a b : Fin 17 → Fin 128) (s : Fin 15) (i : Fin 6) : Bool :=
  decide (bit a s i.castSucc = bit b s i.castSucc)
def equalSix (a b : Fin 17 → Fin 128) (s : Fin 15) : Bool :=
  (List.ofFn (expectedEqualBit a b s)).all id

def oddParity (word : Fin 128) (j : Fin 4) : Bool :=
  match j.val with
  | 0 => Bool.xor (word.val.testBit 1) (word.val.testBit 3)
  | 1 => Bool.xor (word.val.testBit 1) (word.val.testBit 5)
  | 2 => Bool.xor (word.val.testBit 3) (word.val.testBit 5)
  | _ => Bool.xor (Bool.xor (word.val.testBit 1) (word.val.testBit 3)) (word.val.testBit 5)
def expectedQuery (word : Fin 128) (q : Fin 7) : Bool :=
  match q.val with
  | 0 => word.val.testBit 1
  | 1 => word.val.testBit 3
  | 2 => oddParity word 0
  | 3 => word.val.testBit 5
  | 4 => oddParity word 1
  | 5 => oddParity word 2
  | _ => oddParity word 3

def queryBit (c : Fin 17 → Fin 128) (x : Aux) (q : Fin 7) (s : Fin 15) : Bool :=
  match q.val with
  | 0 => bit c s 1
  | 1 => bit c s 3
  | 2 => x.parities 0 s
  | 3 => bit c s 5
  | 4 => x.parities 1 s
  | 5 => x.parities 2 s
  | _ => x.parities 3 s

def parityFirst (c : Fin 17 → Fin 128) (x : Aux) (j : Fin 4) (s : Fin 15) : Bool :=
  match j.val with
  | 0 | 1 => bit c s 1
  | 2 => bit c s 3
  | _ => x.parities 0 s
def paritySecond (c : Fin 17 → Fin 128) (j : Fin 4) (s : Fin 15) : Bool :=
  match j.val with
  | 0 => bit c s 3
  | _ => bit c s 5

def expectedActive (a b c : Fin 17 → Fin 128) (q : Fin 7) (s : Fin 15) : Bool :=
  equalSix a b s && expectedQuery (c s.succ.succ) q
def expectedTrigger (a b c : Fin 17 → Fin 128) (q : Fin 7) : Bool :=
  (List.ofFn (expectedActive a b c q)).any id

def expectedOdd (word : Fin 128) : Bool :=
  word.val.testBit 1 || word.val.testBit 3 || word.val.testBit 5

def expectedAux (a b c : Fin 17 → Fin 128) : Aux where
  equalBits := expectedEqualBit a b
  equalWords := equalSix a b
  parities := fun j s => oddParity (c s.succ.succ) j
  equalActive := expectedActive a b c
  triggers := expectedTrigger a b c
  odd := fun s => expectedOdd (c s.succ.succ)
  someTrigger := (List.ofFn (expectedTrigger a b c)).any id

structure Gates (a b c : Fin 17 → Fin 128) (x : Aux) : Prop where
  equality_bits : ∀ s i, EqCNF (bit a s i.castSucc) (bit b s i.castSucc) (x.equalBits s i) = true
  equality_words : ∀ s, ListAndCNF (List.ofFn (x.equalBits s)) (x.equalWords s) = true
  output_parities : ∀ j s, XorCNF (parityFirst c x j s) (paritySecond c j s) (x.parities j s) = true
  equality_active : ∀ q s, AndCNF (x.equalWords s) (queryBit c x q s) (x.equalActive q s) = true
  query_triggers : ∀ q, ListOrCNF (List.ofFn (x.equalActive q)) (x.triggers q) = true
  odd_outputs : ∀ s, ListOrCNF (List.ofFn (fun j : Fin 3 => bit c s (![1,3,5] j))) (x.odd s) = true
  some_trigger : ListOrCNF (List.ofFn x.triggers) x.someTrigger = true

theorem query_word_exact : ∀ q : Fin 7, ∀ word : Fin 128,
    expectedQuery word q = fieldFlag q (Masks.mask word) := by decide +kernel
theorem odd_word_exact : ∀ word : Fin 128, expectedOdd word = oddOutput (Masks.mask word) :=
  by decide +kernel

theorem equal_six_exact (a b : Fin 17 → Fin 128) (s : Fin 15) :
    equalSix a b s = true ↔
      Residual.projected (Masks.mask (a s.succ.succ)) =
        Residual.projected (Masks.mask (b s.succ.succ)) := by
  rw [equalSix, ofFn_all_true]
  constructor
  · intro h
    funext i
    have hi : bit a s i.castSucc = bit b s i.castSucc := of_decide_eq_true (h i)
    change BooleanField.value (bit a s i.castSucc) = BooleanField.value (bit b s i.castSucc)
    rw [hi]
  · intro h i
    apply decide_eq_true_iff.mpr
    apply BooleanField.value_injective
    exact congrFun h i

theorem gates_parities_exact (a b c : Fin 17 → Fin 128) (x : Aux) (h : Gates a b c x) :
    ∀ j s, x.parities j s = oddParity (c s.succ.succ) j := by
  have h0 (s : Fin 15) : x.parities 0 s = oddParity (c s.succ.succ) 0 :=
    (xor_cnf_exact _ _ _).mp (h.output_parities 0 s)
  intro j s
  fin_cases j
  · exact h0 s
  · exact (xor_cnf_exact _ _ _).mp (h.output_parities 1 s)
  · exact (xor_cnf_exact _ _ _).mp (h.output_parities 2 s)
  · have ht := (xor_cnf_exact _ _ _).mp (h.output_parities 3 s)
    change x.parities 3 s = Bool.xor (x.parities 0 s) ((c s.succ.succ).val.testBit 5) at ht
    rw [h0 s] at ht
    exact ht

theorem gates_query_exact (a b c : Fin 17 → Fin 128) (x : Aux) (h : Gates a b c x) :
    ∀ q s, queryBit c x q s = expectedQuery (c s.succ.succ) q := by
  intro q s
  fin_cases q <;> simp [queryBit, expectedQuery, bit, gates_parities_exact a b c x h]

theorem odd_list_exact (c : Fin 17 → Fin 128) (s : Fin 15) :
    (List.ofFn (fun j : Fin 3 => bit c s (![1,3,5] j))).any id =
      expectedOdd (c s.succ.succ) := by
  simp [List.ofFn_succ, bit, expectedOdd, Bool.or_assoc]

theorem gates_sound (a b c : Fin 17 → Fin 128) (x : Aux) (h : Gates a b c x) :
    x = expectedAux a b c := by
  have heb : ∀ s i, x.equalBits s i = expectedEqualBit a b s i :=
    fun s i => (eq_cnf_exact _ _ _).mp (h.equality_bits s i)
  have hew : ∀ s, x.equalWords s = equalSix a b s := by
    intro s
    have hh := (list_and_cnf_exact _ _).mp (h.equality_words s)
    have hx : x.equalBits s = expectedEqualBit a b s := funext (heb s)
    rw [hx] at hh
    exact hh
  have hea : ∀ q s, x.equalActive q s = expectedActive a b c q s := by
    intro q s
    have hh := (and_cnf_exact _ _ _).mp (h.equality_active q s)
    simpa only [hew, gates_query_exact a b c x h, expectedActive] using hh
  have het : ∀ q, x.triggers q = expectedTrigger a b c q := by
    intro q
    have hh := (list_or_cnf_exact _ _).mp (h.query_triggers q)
    have hx : x.equalActive q = expectedActive a b c q := funext (hea q)
    rw [hx] at hh
    exact hh
  have heo : ∀ s, x.odd s = expectedOdd (c s.succ.succ) := by
    intro s
    have hh := (list_or_cnf_exact _ _).mp (h.odd_outputs s)
    rw [odd_list_exact] at hh
    exact hh
  have hes : x.someTrigger = (List.ofFn (expectedTrigger a b c)).any id := by
    have hh := (list_or_cnf_exact _ _).mp h.some_trigger
    have hx : x.triggers = expectedTrigger a b c := funext het
    rw [hx] at hh
    exact hh
  cases x
  simp only [Aux.mk.injEq, expectedAux]
  exact ⟨funext (fun s => funext (heb s)), funext hew,
    funext (fun j => funext (gates_parities_exact a b c _ h j)),
    funext (fun q => funext (hea q)), funext het, funext heo, hes⟩

theorem gates_extension (a b c : Fin 17 → Fin 128) : Gates a b c (expectedAux a b c) := by
  constructor
  · intro s i
    exact (eq_cnf_exact _ _ _).mpr rfl
  · intro s
    exact (list_and_cnf_exact _ _).mpr rfl
  · intro j s
    apply (xor_cnf_exact _ _ _).mpr
    fin_cases j <;> rfl
  · intro q s
    apply (and_cnf_exact _ _ _).mpr
    fin_cases q <;> rfl
  · intro q
    exact (list_or_cnf_exact _ _).mpr rfl
  · intro s
    apply (list_or_cnf_exact _ _).mpr
    exact (odd_list_exact c s).symm
  · exact (list_or_cnf_exact _ _).mpr rfl

#print axioms query_word_exact
#print axioms equal_six_exact
#print axioms gates_parities_exact
#print axioms gates_sound
#print axioms gates_extension
end
end TanukiT72.AlternatingOutputCoupling
