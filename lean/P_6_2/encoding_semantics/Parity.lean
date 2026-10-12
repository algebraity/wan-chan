import P_6_2.encoding_semantics.Gates

namespace TanukiP62.Parity

/-- Exact two clauses used to enforce the final XOR against its target bit. -/
def FinalCNF (a b target : Bool) : Bool :=
  if target then (a || b) && (!a || !b) else (a || !b) && (!a || b)

theorem final_exact : ∀ a b target : Bool,
    FinalCNF a b target = true ↔ Bool.xor a b = target := by decide

/-- Each input bit creates one fully defined XOR auxiliary. -/
def Chain (start : Bool) : List Bool → List Bool → Prop
  | [], [] => True
  | b :: bs, z :: zs => XorCNF start b z = true ∧ Chain z bs zs
  | _, _ => False

def lastState (start : Bool) (aux : List Bool) : Bool :=
  aux.foldl (fun _ z => z) start

theorem chain_sound (inputs aux : List Bool) (start : Bool)
    (h : Chain start inputs aux) :
    lastState start aux = inputs.foldl Bool.xor start := by
  induction inputs generalizing start aux with
  | nil =>
    cases aux with
    | nil => rfl
    | cons z zs => exact False.elim h
  | cons b bs ih =>
    cases aux with
    | nil => exact False.elim h
    | cons z zs =>
      rcases h with ⟨hz,hs⟩
      have hgate := (xor_cnf_exact _ _ _).mp hz
      simpa only [lastState, List.foldl_cons, hgate] using ih zs z hs

theorem chain_exists (inputs : List Bool) (start : Bool) :
    ∃ aux, Chain start inputs aux := by
  induction inputs generalizing start with
  | nil => exact ⟨[], True.intro⟩
  | cons b bs ih =>
    obtain ⟨zs,hs⟩ := ih (Bool.xor start b)
    exact ⟨Bool.xor start b :: zs, (xor_cnf_exact _ _ _).mpr rfl, hs⟩

theorem chain_length (inputs aux : List Bool) (start : Bool)
    (h : Chain start inputs aux) : aux.length = inputs.length := by
  induction inputs generalizing start aux with
  | nil =>
    cases aux with
    | nil => rfl
    | cons z zs => exact False.elim h
  | cons b bs ih =>
    cases aux with
    | nil => exact False.elim h
    | cons z zs =>
      simpa only [List.length_cons] using congrArg Nat.succ (ih zs z h.2)

/-- Both directions for the complete compact parity chain, for every length. -/
theorem parity_chain_exact (start last target : Bool) (inputs : List Bool) :
    (∃ aux, Chain start inputs aux ∧ FinalCNF (lastState start aux) last target = true) ↔
      (inputs ++ [last]).foldl Bool.xor start = target := by
  constructor
  · rintro ⟨aux,hc,hf⟩
    have he := (final_exact _ _ _).mp hf
    rw [chain_sound inputs aux start hc] at he
    simpa only [List.foldl_append, List.foldl_cons, List.foldl_nil] using he
  · intro h
    obtain ⟨aux,hc⟩ := chain_exists inputs start
    refine ⟨aux,hc,(final_exact _ _ _).mpr ?_⟩
    rw [chain_sound inputs aux start hc]
    simpa only [List.foldl_append, List.foldl_cons, List.foldl_nil] using h

#print axioms final_exact
#print axioms chain_length
#print axioms parity_chain_exact

end TanukiP62.Parity
