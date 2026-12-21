import T_7_2.rank_16_lower_bound.Planes
import T_7_2.rank_16_lower_bound.NumericMaps
import T_7_2.rank_16_lower_bound.Induction

namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def reducedToeplitz (n word : Nat) : Matrix (Fin n) (Fin n) F2 := fun i j =>
  if j.val ≤ i.val then (bitNat word (i.val - j.val) : F2) else 0
def inputInclusion (n : Nat) : Matrix (Fin 7) (Fin n) F2 := fun i j =>
  if i.val = j.val then 1 else 0
def outputReduction (n d inv : Nat) : Matrix (Fin n) (Fin 7) F2 := fun i k =>
  if d ≤ k.val ∧ k.val - d ≤ i.val then (bitNat inv (i.val - (k.val - d)) : F2) else 0
def minorColumns (t : Nat) (columns : Array Nat) : Matrix (Fin t) (Fin t) F2 :=
  fun i j => (bitNat (columns.getD j.val 0) i.val : F2)

theorem square_leaf_proven (a b : Vec) (bound n t : Nat)
    (R : Matrix (Fin n) (Fin 7) F2) (J : Matrix (Fin 7) (Fin n) F2)
    (N : Matrix (Fin n) (Fin n) F2) (rows cols : Fin t → Fin n)
    (inv : Matrix (Fin t) (Fin t) F2)
    (hN : N * N = 0)
    (h0 : R * Contraction.matrix a * J = 1)
    (h1 : R * Contraction.matrix b * J = N)
    (hi : N.submatrix rows cols * inv = 1) (hb : bound ≤ n + t) :
    Proven ⟨2, ![a, b], bound⟩ := by
  intro r u v w he
  exact (hb.trans (Nat.add_le_add_left (reduced_minor_lower N rows cols inv hi) n)).trans
    (square_zero_plane ![a, b] R J N hN h0 h1 u v w he)

#print axioms square_leaf_proven
end
end TanukiT72.InternalRank16
