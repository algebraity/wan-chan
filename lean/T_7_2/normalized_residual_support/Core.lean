import T_7_2.bilateral_socle_normalization.Packet

open scoped BigOperators
namespace TanukiT72.Residual
noncomputable section
set_option maxHeartbeats 0

abbrev SmallVec := Fin 6 → F2
def tensor (i j : Fin 6) (k : Fin 7) : F2 := if i.val + j.val = k.val then 1 else 0
def coefficientExact {r : Nat} (u v : Fin r → SmallVec) (w : Fin r → Vec) : Prop :=
  ∀ i j : Fin 6, ∀ k : Fin 7, (∑ s : Fin r, u s i * v s j * w s k) = tensor i j k
def linearEval (u a : SmallVec) : F2 := ∑ i : Fin 6, u i * a i
def projected (w : Vec) : SmallVec := fun i => w i.castSucc

theorem normalized_residual (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) :
    coefficientExact (fun s : Fin 15 => projected (Masks.mask (a s.succ.succ)))
      (fun s : Fin 15 => projected (Masks.mask (b s.succ.succ)))
      (fun s : Fin 15 => Masks.mask (c s.succ.succ)) := by
  intro i j k
  have hh := h i.castSucc j.castSucc k
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ] at hh
  have ha : Masks.mask (a 0) i.castSucc = 0 := by
    rw [hn.a0]
    exact CanonicalSocle.mask64_low i.castSucc (by intro hi; have ht := congrArg Fin.val hi; simp at ht; omega)
  have hb : Masks.mask (b 1) j.castSucc = 0 := by
    rw [hn.b1]
    exact CanonicalSocle.mask64_low j.castSucc (by intro hj; have ht := congrArg Fin.val hj; simp at ht; omega)
  have hb' : Masks.mask (b (0 : Fin 16).succ) j.castSucc = 0 := hb
  simpa only [ha, hb', zero_mul, mul_zero, zero_add, projected, tensor,
    TanukiT72.tensor, Fin.val_castSucc] using hh

theorem swap_inputs {r : Nat} (u v : Fin r → SmallVec) (w : Fin r → Vec)
    (h : coefficientExact u v w) : coefficientExact v u w := by
  intro i j k
  calc
    _ = ∑ s : Fin r, u s j * v s i * w s k := by
      apply Finset.sum_congr rfl
      intro s _
      rw [mul_comm (v s i) (u s j)]
    _ = tensor j i k := h j i k
    _ = tensor i j k := by simp only [tensor, Nat.add_comm]

#print axioms normalized_residual
#print axioms swap_inputs
end
end TanukiT72.Residual
