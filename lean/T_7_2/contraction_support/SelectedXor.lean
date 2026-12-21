import T_7_2.encoding_semantics.Parity

namespace TanukiT72.SelectedXor
open TanukiT72 TanukiT72.Parity

/-- The first selected primary bit is the initial state; only later selected
bits create auxiliaries. An empty selection is intentionally excluded. -/
def SelectedChain (bits aux : List Bool) (out : Bool) : Prop :=
  match bits with
  | [] => False
  | b :: bs => Chain b bs aux ∧ out = lastState b aux

theorem fold_false_cons (b : Bool) (bs : List Bool) :
    (b :: bs).foldl Bool.xor false = bs.foldl Bool.xor b := by
  rw [List.foldl_cons]
  have hb : Bool.xor false b = b := by cases b <;> rfl
  rw [hb]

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
      rcases h with ⟨_,hs⟩
      simpa only [List.length_cons] using
        congrArg Nat.succ (ih (start := z) (aux := zs) hs)

/-- Every satisfying chain computes exactly the selected-bit parity. -/
theorem selected_sound (bits aux : List Bool) (out : Bool)
    (h : SelectedChain bits aux out) :
    out = bits.foldl Bool.xor false := by
  cases bits with
  | nil => exact False.elim h
  | cons b bs =>
    rcases h with ⟨hc,ho⟩
    exact ho.trans ((chain_sound bs aux b hc).trans (fold_false_cons b bs).symm)

/-- A k-bit nonempty selection uses exactly k-1 XOR auxiliaries. -/
theorem selected_length (bits aux : List Bool) (out : Bool)
    (h : SelectedChain bits aux out) : aux.length + 1 = bits.length := by
  cases bits with
  | nil => exact False.elim h
  | cons b bs =>
    have hh := chain_length bs aux b h.1
    simpa only [List.length_cons] using congrArg (fun n : Nat => n + 1) hh

/-- Any primary-bit assignment extends to all prefix states and its exact output. -/
theorem selected_extension (bits : List Bool) (hn : bits ≠ []) :
    ∃ aux, SelectedChain bits aux (bits.foldl Bool.xor false) ∧
      aux.length + 1 = bits.length := by
  cases bits with
  | nil => exact False.elim (hn rfl)
  | cons b bs =>
    obtain ⟨aux,hc⟩ := chain_exists bs b
    have ho : (b :: bs).foldl Bool.xor false = lastState b aux :=
      (fold_false_cons b bs).trans (chain_sound bs aux b hc).symm
    have hh : SelectedChain (b :: bs) aux ((b :: bs).foldl Bool.xor false) := ⟨hc,ho⟩
    exact ⟨aux,hh,selected_length _ _ _ hh⟩

/-- Soundness and complete auxiliary extension, without a tensor-specific premise. -/
theorem selected_exact (bits : List Bool) (hn : bits ≠ []) (out : Bool) :
    (∃ aux, SelectedChain bits aux out) ↔ out = bits.foldl Bool.xor false := by
  constructor
  · rintro ⟨aux,h⟩
    exact selected_sound bits aux out h
  · intro h
    obtain ⟨aux,hc,_⟩ := selected_extension bits hn
    rw [h]
    exact ⟨aux,hc⟩

/-- A singleton has no gate or auxiliary: the output is its primary bit. -/
theorem singleton_exact (b out : Bool) (aux : List Bool) :
    SelectedChain [b] aux out ↔ aux = [] ∧ out = b := by
  cases aux <;> simp [SelectedChain,Chain,lastState]

#print axioms selected_sound
#print axioms selected_length
#print axioms selected_extension
#print axioms selected_exact
#print axioms singleton_exact
end TanukiT72.SelectedXor
