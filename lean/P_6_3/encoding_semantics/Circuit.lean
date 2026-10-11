import P_6_3.encoding_semantics.SumChain

open scoped BigOperators
namespace TanukiP63.Ternary
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev InputTrits := Fin 14 → Fin 6 → Trit
abbrev OutputTrits := Fin 14 → Fin 11 → Trit
abbrev PairTrits := Fin 14 → Fin 6 → Fin 6 → Trit
abbrev TermTrits := Fin 14 → Fin 6 → Fin 6 → Fin 11 → Trit
abbrev SumStates := Fin 6 → Fin 6 → Fin 11 → List Trit

def targetDigit (i j : Fin 6) (k : Fin 11) : Fin 3 :=
  if i.val+j.val=k.val then 1 else 0

theorem target_value (i j : Fin 6) (k : Fin 11) :
    ((targetDigit i j k).val : F3)=tensor i j k := by
  unfold targetDigit tensor
  split_ifs <;> rfl

theorem indicator_value_exact : ∀ x : Trit, Domain x → ∀ d : Fin 3,
    x d=true ↔ read x=(d.val : F3) := by
  unfold Domain read decode
  decide +kernel

theorem last_domain (start : Trit) (inputs states : List Trit)
    (hs : Domain start) (hc : AddChain start inputs states) : Domain (lastState start states) := by
  induction inputs generalizing start states with
  | nil =>
    cases states with
    | nil => exact hs
    | cons z zs => exact False.elim hc
  | cons x xs ih =>
    cases states with
    | nil => exact False.elim hc
    | cons z zs =>
      exact ih z zs hc.1 hc.2.2

def PrimaryDomains (u v : InputTrits) (w : OutputTrits) : Prop :=
  (∀ s i, Domain (u s i)) ∧ (∀ s j, Domain (v s j)) ∧ (∀ s k, Domain (w s k))

/-- Abstract indexed clauses of exactly the emitted rank14 arithmetic circuit.
The integer allocation is reviewed separately against code/P_6_3/encode.py. -/
structure Circuit (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates) : Prop where
  primary : PrimaryDomains u v w
  pair_domains : ∀ s i j, Domain (pairs s i j)
  pair_gates : ∀ s i j, TableCNF mulDigit (u s i) (v s j) (pairs s i j)
  term_domains : ∀ s i j k, Domain (terms s i j k)
  term_gates : ∀ s i j k, TableCNF mulDigit (pairs s i j) (w s k) (terms s i j k)
  state_lengths : ∀ i j k, (states i j k).length=13
  chains : ∀ i j k, AddChain (terms 0 i j k)
    (List.ofFn (fun s : Fin 13 => terms s.succ i j k)) (states i j k)
  final_units : ∀ i j k, (lastState (terms 0 i j k) (states i j k)) (targetDigit i j k)=true

theorem circuit_sound (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates) (h : Circuit u v w pairs terms states) :
    coefficientExact (fun s i => read (u s i)) (fun s j => read (v s j))
      (fun s k => read (w s k)) := by
  intro i j k
  have ht : ∀ s, read (terms s i j k)=read (u s i)*read (v s j)*read (w s k) := by
    intro s
    have hp := (mul_exact _ _ _ (h.primary.1 s i) (h.primary.2.1 s j)
      (h.pair_domains s i j)).mp (h.pair_gates s i j)
    have hm := (mul_exact _ _ _ (h.pair_domains s i j) (h.primary.2.2 s k)
      (h.term_domains s i j k)).mp (h.term_gates s i j k)
    exact hm.trans (congrArg (fun a => a*read (w s k)) hp)
  have hc := thirteen_chain_sound (fun s => terms s i j k) (states i j k)
    (fun s => h.term_domains s i j k) (h.chains i j k)
  have hd := last_domain _ _ _ (h.term_domains 0 i j k) (h.chains i j k)
  have hu := (indicator_value_exact _ hd (targetDigit i j k)).mp (h.final_units i j k)
  rw [target_value] at hu
  calc
    _ = ∑ s : Fin 14, read (terms s i j k) := by simp_rw [ht]
    _ = read (lastState (terms 0 i j k) (states i j k)) := hc.symm
    _ = tensor i j k := hu

theorem circuit_extension (u v : InputTrits) (w : OutputTrits)
    (hd : PrimaryDomains u v w)
    (he : coefficientExact (fun s i => read (u s i)) (fun s j => read (v s j))
      (fun s k => read (w s k))) :
    ∃ pairs terms states, Circuit u v w pairs terms states := by
  let pairs : PairTrits := fun s i j => encode (read (u s i)*read (v s j))
  let terms : TermTrits := fun s i j k => encode (read (u s i)*read (v s j)*read (w s k))
  have ht : ∀ s i j k, Domain (terms s i j k) := fun s i j k => encode_domain _
  have hex : ∀ i j k, ∃ zs, zs.length=13 ∧ AddChain (terms 0 i j k)
      (List.ofFn (fun s : Fin 13 => terms s.succ i j k)) zs := by
    intro i j k
    have hi : (List.ofFn (fun s : Fin 13 => terms s.succ i j k)).Forall Domain := by
      rw [List.forall_iff_forall_mem]
      intro x hx
      obtain ⟨s,hs⟩ := List.mem_ofFn.mp hx
      simpa only [← hs] using ht s.succ i j k
    simpa only [List.length_ofFn] using chain_extension _ _ (ht 0 i j k) hi
  let states : SumStates := fun i j k => Classical.choose (hex i j k)
  have hstates : ∀ i j k, (states i j k).length=13 ∧ AddChain (terms 0 i j k)
      (List.ofFn (fun s : Fin 13 => terms s.succ i j k)) (states i j k) :=
    fun i j k => Classical.choose_spec (hex i j k)
  refine ⟨pairs,terms,states,⟨hd,?_,?_,ht,?_,?_,?_,?_⟩⟩
  · intro s i j
    exact encode_domain _
  · intro s i j
    apply (mul_exact _ _ _ (hd.1 s i) (hd.2.1 s j) (encode_domain _)).mpr
    exact read_encode _
  · intro s i j k
    apply (mul_exact _ _ _ (encode_domain _) (hd.2.2 s k) (ht s i j k)).mpr
    simp only [pairs,terms,read_encode]
  · exact fun i j k => (hstates i j k).1
  · exact fun i j k => (hstates i j k).2
  · intro i j k
    have hlast := last_domain _ _ _ (ht 0 i j k) (hstates i j k).2
    apply (indicator_value_exact _ hlast (targetDigit i j k)).mpr
    rw [thirteen_chain_sound (fun s => terms s i j k) (states i j k)
      (fun s => ht s i j k) (hstates i j k).2,target_value]
    simpa only [terms,read_encode] using he i j k

theorem circuit_iff (u v : InputTrits) (w : OutputTrits) :
    (∃ pairs terms states, Circuit u v w pairs terms states) ↔
      PrimaryDomains u v w ∧ coefficientExact (fun s i => read (u s i))
        (fun s j => read (v s j)) (fun s k => read (w s k)) := by
  constructor
  · rintro ⟨pairs,terms,states,h⟩
    exact ⟨h.primary,circuit_sound u v w pairs terms states h⟩
  · rintro ⟨hd,he⟩
    exact circuit_extension u v w hd he

theorem field_formula_extension (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut)
    (he : coefficientExact u v w) :
    ∃ pairs terms states, Circuit (fun s i => encode (u s i)) (fun s j => encode (v s j))
      (fun s k => encode (w s k)) pairs terms states := by
  apply circuit_extension
  · exact ⟨fun s i => encode_domain _,fun s j => encode_domain _,fun s k => encode_domain _⟩
  · simpa only [read_encode] using he

#print axioms indicator_value_exact
#print axioms circuit_sound
#print axioms circuit_extension
#print axioms circuit_iff
#print axioms field_formula_extension
end
end TanukiP63.Ternary
