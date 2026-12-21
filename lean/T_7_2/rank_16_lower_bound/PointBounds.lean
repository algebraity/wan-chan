import T_7_2.rank_16_lower_bound.Planes
import T_7_2.rank_16_lower_bound.Words
import T_7_2.rank_16_lower_bound.Induction

namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem bit_value_xor : ∀ a b : Bool, bitValue (Bool.xor a b) = bitValue a + bitValue b := by decide
theorem mask_xor (a b : Nat) : Contraction.mask (a ^^^ b) = Contraction.mask a + Contraction.mask b := by
  ext i
  change bitValue ((a ^^^ b).testBit i.val) = bitValue (a.testBit i.val) + bitValue (b.testBit i.val)
  rw [Nat.testBit_xor]
  exact bit_value_xor _ _
theorem mask_mod (m : Nat) : Contraction.mask (m % 128) = Contraction.mask m := by
  ext i
  change bitValue ((m % 2 ^ 7).testBit i.val) = bitValue (m.testBit i.val)
  simp only [Nat.testBit_mod_two_pow, i.isLt, decide_true, Bool.true_and]

def xorWord (a b : Fin 128) : Fin 128 := ⟨(a.val ^^^ b.val) % 128, Nat.mod_lt _ (by decide)⟩
def pointLower (m : Fin 128) : Nat := if m.val = 0 then 0 else 7 - Contraction.leastSet m.val

theorem xor_word_mask (a b : Fin 128) :
    Contraction.mask (xorWord a b).val = Contraction.mask a.val + Contraction.mask b.val := by
  exact (mask_mod _).trans (mask_xor _ _)

theorem one_iff_nonzero : ∀ a : F2, a = 1 ↔ a ≠ 0 := by decide

theorem point_support {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w)
    (m : Fin 128) : pointLower m ≤
      Fintype.card {s : Fin r // linearEval (u s) (Contraction.mask m.val) ≠ 0} := by
  by_cases hz : m.val = 0
  · simp only [pointLower, hz, ↓reduceIte]
    exact Nat.zero_le _
  · let q : Fin 127 := ⟨m.val - 1, by have hm := m.isLt; omega⟩
    have hq : q.val + 1 = m.val := by simp only [q]; omega
    have hs := Contraction.first_support u v w h q
    simpa only [pointLower, hz, ↓reduceIte, hq, one_iff_nonzero] using hs

theorem point_plane_proven (a b : Fin 128) (bound : Nat)
    (hb : 2 * (bound - 1) < pointLower a + pointLower b + pointLower (xorWord a b)) :
    Proven ⟨2, ![Contraction.mask a.val, Contraction.mask b.val], bound⟩ := by
  intro r u v w he
  apply plane_point_average ![Contraction.mask a.val, Contraction.mask b.val] u
    ![pointLower a, pointLower b, pointLower (xorWord a b)]
  · exact point_support u v w he a
  · exact point_support u v w he b
  · have hs := point_support u v w he (xorWord a b)
    rw [xor_word_mask] at hs
    exact hs
  · exact hb

#print axioms mask_xor
#print axioms mask_mod
#print axioms point_support
#print axioms point_plane_proven
end
end TanukiT72.InternalRank16
