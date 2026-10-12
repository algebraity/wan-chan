import P_6_2.output_quotient_tail_support.Finite0
import P_6_2.output_quotient_tail_support.Finite8
import P_6_2.output_quotient_tail_support.Finite16
import P_6_2.output_quotient_tail_support.Finite24
import P_6_2.output_quotient_tail_support.Finite32
import P_6_2.output_quotient_tail_support.Finite40
import P_6_2.output_quotient_tail_support.Finite48
import P_6_2.output_quotient_tail_support.Finite56
import P_6_2.output_quotient_tail_support.Finite64
import P_6_2.output_quotient_tail_support.Finite72
import P_6_2.output_quotient_tail_support.Finite80
import P_6_2.output_quotient_tail_support.Finite88
import P_6_2.output_quotient_tail_support.Finite96
import P_6_2.output_quotient_tail_support.Finite104
import P_6_2.output_quotient_tail_support.Finite112
import P_6_2.output_quotient_tail_support.Finite120
import P_6_2.output_quotient_tail_support.Finite128
import P_6_2.output_quotient_tail_support.Finite136
import P_6_2.output_quotient_tail_support.Finite144
import P_6_2.output_quotient_tail_support.Finite152
import P_6_2.output_quotient_tail_support.Finite160
import P_6_2.output_quotient_tail_support.Finite168
import P_6_2.output_quotient_tail_support.Finite176
import P_6_2.output_quotient_tail_support.Finite184
import P_6_2.output_quotient_tail_support.Finite192
import P_6_2.output_quotient_tail_support.Finite200
import P_6_2.output_quotient_tail_support.Finite208
import P_6_2.output_quotient_tail_support.Finite216
import P_6_2.output_quotient_tail_support.Finite224
import P_6_2.output_quotient_tail_support.Finite232
import P_6_2.output_quotient_tail_support.Finite240
import P_6_2.output_quotient_tail_support.Finite248
import P_6_2.output_quotient_tail_support.Support

namespace TanukiP62.OutputQuotientSupport
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_finite_valid : ∀ i : Fin 255, NatValid i ∧ MaskValid i := by
  intro i
  by_cases h0 : i.val < 8
  · have hl : 0 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-0,by omega⟩
    have hi : (⟨j.val+0,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_0 j
  by_cases h8 : i.val < 16
  · have hl : 8 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-8,by omega⟩
    have hi : (⟨j.val+8,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_8 j
  by_cases h16 : i.val < 24
  · have hl : 16 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-16,by omega⟩
    have hi : (⟨j.val+16,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_16 j
  by_cases h24 : i.val < 32
  · have hl : 24 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-24,by omega⟩
    have hi : (⟨j.val+24,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_24 j
  by_cases h32 : i.val < 40
  · have hl : 32 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-32,by omega⟩
    have hi : (⟨j.val+32,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_32 j
  by_cases h40 : i.val < 48
  · have hl : 40 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-40,by omega⟩
    have hi : (⟨j.val+40,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_40 j
  by_cases h48 : i.val < 56
  · have hl : 48 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-48,by omega⟩
    have hi : (⟨j.val+48,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_48 j
  by_cases h56 : i.val < 64
  · have hl : 56 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-56,by omega⟩
    have hi : (⟨j.val+56,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_56 j
  by_cases h64 : i.val < 72
  · have hl : 64 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-64,by omega⟩
    have hi : (⟨j.val+64,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_64 j
  by_cases h72 : i.val < 80
  · have hl : 72 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-72,by omega⟩
    have hi : (⟨j.val+72,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_72 j
  by_cases h80 : i.val < 88
  · have hl : 80 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-80,by omega⟩
    have hi : (⟨j.val+80,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_80 j
  by_cases h88 : i.val < 96
  · have hl : 88 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-88,by omega⟩
    have hi : (⟨j.val+88,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_88 j
  by_cases h96 : i.val < 104
  · have hl : 96 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-96,by omega⟩
    have hi : (⟨j.val+96,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_96 j
  by_cases h104 : i.val < 112
  · have hl : 104 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-104,by omega⟩
    have hi : (⟨j.val+104,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_104 j
  by_cases h112 : i.val < 120
  · have hl : 112 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-112,by omega⟩
    have hi : (⟨j.val+112,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_112 j
  by_cases h120 : i.val < 128
  · have hl : 120 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-120,by omega⟩
    have hi : (⟨j.val+120,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_120 j
  by_cases h128 : i.val < 136
  · have hl : 128 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-128,by omega⟩
    have hi : (⟨j.val+128,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_128 j
  by_cases h136 : i.val < 144
  · have hl : 136 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-136,by omega⟩
    have hi : (⟨j.val+136,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_136 j
  by_cases h144 : i.val < 152
  · have hl : 144 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-144,by omega⟩
    have hi : (⟨j.val+144,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_144 j
  by_cases h152 : i.val < 160
  · have hl : 152 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-152,by omega⟩
    have hi : (⟨j.val+152,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_152 j
  by_cases h160 : i.val < 168
  · have hl : 160 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-160,by omega⟩
    have hi : (⟨j.val+160,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_160 j
  by_cases h168 : i.val < 176
  · have hl : 168 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-168,by omega⟩
    have hi : (⟨j.val+168,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_168 j
  by_cases h176 : i.val < 184
  · have hl : 176 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-176,by omega⟩
    have hi : (⟨j.val+176,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_176 j
  by_cases h184 : i.val < 192
  · have hl : 184 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-184,by omega⟩
    have hi : (⟨j.val+184,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_184 j
  by_cases h192 : i.val < 200
  · have hl : 192 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-192,by omega⟩
    have hi : (⟨j.val+192,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_192 j
  by_cases h200 : i.val < 208
  · have hl : 200 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-200,by omega⟩
    have hi : (⟨j.val+200,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_200 j
  by_cases h208 : i.val < 216
  · have hl : 208 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-208,by omega⟩
    have hi : (⟨j.val+208,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_208 j
  by_cases h216 : i.val < 224
  · have hl : 216 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-216,by omega⟩
    have hi : (⟨j.val+216,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_216 j
  by_cases h224 : i.val < 232
  · have hl : 224 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-224,by omega⟩
    have hi : (⟨j.val+224,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_224 j
  by_cases h232 : i.val < 240
  · have hl : 232 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-232,by omega⟩
    have hi : (⟨j.val+232,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_232 j
  by_cases h240 : i.val < 248
  · have hl : 240 ≤ i.val := by omega
    let j : Fin 8 := ⟨i.val-240,by omega⟩
    have hi : (⟨j.val+240,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
    rw [← hi]
    exact finite_240 j
  have hl : 248 ≤ i.val := by omega
  let j : Fin 7 := ⟨i.val-248,by omega⟩
  have hi : (⟨j.val+248,by omega⟩ : Fin 255) = i := Fin.ext (by dsimp [j] <;> omega)
  rw [← hi]
  exact finite_248 j

theorem all_tail_support (i : Fin 255) (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, ThreeEvaluation.evaluation a (w s) =
      if s = ThreeEvaluation.slot a then 1 else 0) :
    (bound i).lower ≤ (activeTail i w).card :=
  tail_support i (all_finite_valid i).1 (all_finite_valid i).2 u v w he hs

#print axioms all_finite_valid
#print axioms all_tail_support
end TanukiP62.OutputQuotientSupport
