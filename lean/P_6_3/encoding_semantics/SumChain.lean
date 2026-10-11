import P_6_3.encoding_semantics.Gates

open scoped BigOperators
namespace TanukiP63.Ternary
noncomputable section
set_option maxHeartbeats 0

theorem forall_cons_parts {p : Trit → Prop} {x : Trit} {xs : List Trit}
    (h : (x::xs).Forall p) : p x ∧ xs.Forall p := by
  constructor
  · exact (List.forall_iff_forall_mem.mp h) x (by simp)
  · apply List.forall_iff_forall_mem.mpr
    intro y hy
    exact (List.forall_iff_forall_mem.mp h) y (List.mem_cons_of_mem _ hy)

/-- Every input after the first term creates one fresh one-hot addition state. -/
def AddChain (start : Trit) : List Trit → List Trit → Prop
  | [], [] => True
  | x::xs, z::zs => Domain z ∧ TableCNF addDigit start x z ∧ AddChain z xs zs
  | _, _ => False

def lastState (start : Trit) (states : List Trit) : Trit :=
  states.foldl (fun _ z => z) start

theorem chain_sound (inputs states : List Trit) (start : Trit)
    (hs : Domain start) (hi : inputs.Forall Domain) (hc : AddChain start inputs states) :
    read (lastState start states)=read start+(inputs.map read).sum := by
  induction inputs generalizing start states with
  | nil =>
    cases states with
    | nil => simp [lastState]
    | cons z zs => exact False.elim hc
  | cons x xs ih =>
    cases states with
    | nil => exact False.elim hc
    | cons z zs =>
      rcases hc with ⟨hz,hg,hrest⟩
      have hx := (forall_cons_parts hi).1
      have he := (add_exact start x z hs hx hz).mp hg
      have hh := ih zs z hz (forall_cons_parts hi).2 hrest
      simpa only [lastState,List.foldl_cons,List.map_cons,List.sum_cons,he,add_assoc] using hh

theorem chain_extension (inputs : List Trit) (start : Trit)
    (hs : Domain start) (hi : inputs.Forall Domain) :
    ∃ states, states.length=inputs.length ∧ AddChain start inputs states := by
  induction inputs generalizing start with
  | nil => exact ⟨[],rfl,True.intro⟩
  | cons x xs ih =>
    let z := encode (read start+read x)
    have hz : Domain z := encode_domain _
    have hg : TableCNF addDigit start x z :=
      (add_exact _ _ _ hs (forall_cons_parts hi).1 hz).mpr (read_encode _)
    obtain ⟨zs,hzs,hc⟩ := ih z hz (forall_cons_parts hi).2
    exact ⟨z::zs,by simpa using hzs, hz,hg,hc⟩

theorem thirteen_chain_sound (terms : Fin 14 → Trit) (states : List Trit)
    (hd : ∀ s, Domain (terms s))
    (hc : AddChain (terms 0) (List.ofFn (fun s : Fin 13 => terms s.succ)) states) :
    read (lastState (terms 0) states)=∑ s : Fin 14,read (terms s) := by
  have hi : (List.ofFn (fun s : Fin 13 => terms s.succ)).Forall Domain := by
    rw [List.forall_iff_forall_mem]
    intro x hx
    obtain ⟨s,hs⟩ := List.mem_ofFn.mp hx
    simpa only [← hs] using hd s.succ
  have hh := chain_sound _ _ _ (hd 0) hi hc
  rw [Fin.sum_univ_succ]
  simpa only [List.map_ofFn,Fin.sum_ofFn,Function.comp_apply] using hh

#print axioms chain_sound
#print axioms chain_extension
#print axioms thirteen_chain_sound
end
end TanukiP63.Ternary
