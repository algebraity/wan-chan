import Std

namespace TanukiC62.Rank12

/-- Coefficient i is integer bit i; each number encodes six F₂ coefficients. -/
def bit (n : Nat) (i : Fin 6) : Bool := n.testBit i.val

def alphaMasks : List Nat := [63, 42, 21, 45, 54, 27, 10, 40, 34, 39, 30, 57]
def betaMasks : List Nat := [63, 42, 21, 45, 54, 27, 10, 40, 34, 39, 30, 57]
def gammaMasks : List Nat := [42, 63, 63, 39, 57, 30, 54, 45, 27, 54, 45, 27]

def factor (masks : List Nat) (s : Fin 12) (i : Fin 6) : Bool :=
  bit (masks[s.val]?.getD 0) i

def parity (f : Fin 12 → Bool) : Bool :=
  (List.finRange 12).foldl (fun z s => Bool.xor z (f s)) false

def tensorEntry (i j k : Fin 6) : Bool :=
  decide ((i.val + j.val) % 6 = k.val)

def witnessEntry (i j k : Fin 6) : Bool := parity fun s =>
  factor alphaMasks s i && factor betaMasks s j && factor gammaMasks s k

/-- Exhaustive kernel evaluation proves all 216 coefficients simultaneously. -/
theorem all_coefficients_exact : ∀ i j k : Fin 6, witnessEntry i j k = tensorEntry i j k := by
  decide

/-- Ordinary rank-12 tensor identity: the two input factor families are independent. -/
theorem has_twelve_term_decomposition :
    ∃ a b c : Fin 12 → Fin 6 → Bool,
      ∀ i j k : Fin 6, parity (fun s => a s i && b s j && c s k) = tensorEntry i j k := by
  exact ⟨factor alphaMasks, factor betaMasks, factor gammaMasks, all_coefficients_exact⟩

#print axioms all_coefficients_exact
#print axioms has_twelve_term_decomposition

end TanukiC62.Rank12
