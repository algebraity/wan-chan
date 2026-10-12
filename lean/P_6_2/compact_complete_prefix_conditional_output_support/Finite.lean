import P_6_2.compact_complete_prefix_conditional_output_support.Finite0
import P_6_2.compact_complete_prefix_conditional_output_support.Finite16
import P_6_2.compact_complete_prefix_conditional_output_support.Finite32
import P_6_2.compact_complete_prefix_conditional_output_support.Finite48
import P_6_2.compact_complete_prefix_conditional_output_support.Finite64
import P_6_2.compact_complete_prefix_conditional_output_support.Finite80
import P_6_2.compact_complete_prefix_conditional_output_support.Finite96
import P_6_2.compact_complete_prefix_conditional_output_support.Finite112
import P_6_2.compact_complete_prefix_conditional_output_support.Finite128
import P_6_2.compact_complete_prefix_conditional_output_support.Finite144
import P_6_2.compact_complete_prefix_conditional_output_support.Finite160
import P_6_2.compact_complete_prefix_conditional_output_support.Finite176
import P_6_2.compact_complete_prefix_conditional_output_support.Finite192
import P_6_2.compact_complete_prefix_conditional_output_support.Finite208
import P_6_2.compact_complete_prefix_conditional_output_support.Finite224
import P_6_2.compact_complete_prefix_conditional_output_support.Finite240
import P_6_2.compact_complete_prefix_conditional_output_support.Finite256
import P_6_2.compact_complete_prefix_conditional_output_support.Finite272
import P_6_2.compact_complete_prefix_conditional_output_support.Finite288
import P_6_2.compact_complete_prefix_conditional_output_support.Finite304
import P_6_2.compact_complete_prefix_conditional_output_support.Finite320
import P_6_2.compact_complete_prefix_conditional_output_support.Finite336
import P_6_2.compact_complete_prefix_conditional_output_support.Finite352
import P_6_2.compact_complete_prefix_conditional_output_support.Finite368
import P_6_2.compact_complete_prefix_conditional_output_support.Finite384
import P_6_2.compact_complete_prefix_conditional_output_support.Finite400
import P_6_2.compact_complete_prefix_conditional_output_support.Finite416
import P_6_2.compact_complete_prefix_conditional_output_support.Finite432
import P_6_2.compact_complete_prefix_conditional_output_support.Finite448
import P_6_2.compact_complete_prefix_conditional_output_support.Finite464
import P_6_2.compact_complete_prefix_conditional_output_support.Finite480
import P_6_2.compact_complete_prefix_conditional_output_support.Finite496
import P_6_2.compact_complete_prefix_conditional_output_support.Finite512
import P_6_2.compact_complete_prefix_conditional_output_support.Finite528
import P_6_2.compact_complete_prefix_conditional_output_support.Finite544
import P_6_2.compact_complete_prefix_conditional_output_support.Finite560
import P_6_2.compact_complete_prefix_conditional_output_support.Finite576
import P_6_2.compact_complete_prefix_conditional_output_support.Finite592
import P_6_2.compact_complete_prefix_conditional_output_support.Finite608
import P_6_2.compact_complete_prefix_conditional_output_support.Finite624

namespace TanukiP62.CompactPrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem all_new_certificates : ∀ i : Fin 635,CoverValid (newScope i) ∧ ScopeValid (newScope i) ∧ 2≤arity (newScope i) := by
  intro i
  by_cases h0 : i.val<16
  · let j : Fin 16 := ⟨i.val-0,by omega⟩
    have he : (⟨j.val+0,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_0 j
    rw [he] at h
    exact h
  by_cases h16 : i.val<32
  · let j : Fin 16 := ⟨i.val-16,by omega⟩
    have he : (⟨j.val+16,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_16 j
    rw [he] at h
    exact h
  by_cases h32 : i.val<48
  · let j : Fin 16 := ⟨i.val-32,by omega⟩
    have he : (⟨j.val+32,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_32 j
    rw [he] at h
    exact h
  by_cases h48 : i.val<64
  · let j : Fin 16 := ⟨i.val-48,by omega⟩
    have he : (⟨j.val+48,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_48 j
    rw [he] at h
    exact h
  by_cases h64 : i.val<80
  · let j : Fin 16 := ⟨i.val-64,by omega⟩
    have he : (⟨j.val+64,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_64 j
    rw [he] at h
    exact h
  by_cases h80 : i.val<96
  · let j : Fin 16 := ⟨i.val-80,by omega⟩
    have he : (⟨j.val+80,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_80 j
    rw [he] at h
    exact h
  by_cases h96 : i.val<112
  · let j : Fin 16 := ⟨i.val-96,by omega⟩
    have he : (⟨j.val+96,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_96 j
    rw [he] at h
    exact h
  by_cases h112 : i.val<128
  · let j : Fin 16 := ⟨i.val-112,by omega⟩
    have he : (⟨j.val+112,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_112 j
    rw [he] at h
    exact h
  by_cases h128 : i.val<144
  · let j : Fin 16 := ⟨i.val-128,by omega⟩
    have he : (⟨j.val+128,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_128 j
    rw [he] at h
    exact h
  by_cases h144 : i.val<160
  · let j : Fin 16 := ⟨i.val-144,by omega⟩
    have he : (⟨j.val+144,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_144 j
    rw [he] at h
    exact h
  by_cases h160 : i.val<176
  · let j : Fin 16 := ⟨i.val-160,by omega⟩
    have he : (⟨j.val+160,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_160 j
    rw [he] at h
    exact h
  by_cases h176 : i.val<192
  · let j : Fin 16 := ⟨i.val-176,by omega⟩
    have he : (⟨j.val+176,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_176 j
    rw [he] at h
    exact h
  by_cases h192 : i.val<208
  · let j : Fin 16 := ⟨i.val-192,by omega⟩
    have he : (⟨j.val+192,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_192 j
    rw [he] at h
    exact h
  by_cases h208 : i.val<224
  · let j : Fin 16 := ⟨i.val-208,by omega⟩
    have he : (⟨j.val+208,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_208 j
    rw [he] at h
    exact h
  by_cases h224 : i.val<240
  · let j : Fin 16 := ⟨i.val-224,by omega⟩
    have he : (⟨j.val+224,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_224 j
    rw [he] at h
    exact h
  by_cases h240 : i.val<256
  · let j : Fin 16 := ⟨i.val-240,by omega⟩
    have he : (⟨j.val+240,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_240 j
    rw [he] at h
    exact h
  by_cases h256 : i.val<272
  · let j : Fin 16 := ⟨i.val-256,by omega⟩
    have he : (⟨j.val+256,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_256 j
    rw [he] at h
    exact h
  by_cases h272 : i.val<288
  · let j : Fin 16 := ⟨i.val-272,by omega⟩
    have he : (⟨j.val+272,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_272 j
    rw [he] at h
    exact h
  by_cases h288 : i.val<304
  · let j : Fin 16 := ⟨i.val-288,by omega⟩
    have he : (⟨j.val+288,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_288 j
    rw [he] at h
    exact h
  by_cases h304 : i.val<320
  · let j : Fin 16 := ⟨i.val-304,by omega⟩
    have he : (⟨j.val+304,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_304 j
    rw [he] at h
    exact h
  by_cases h320 : i.val<336
  · let j : Fin 16 := ⟨i.val-320,by omega⟩
    have he : (⟨j.val+320,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_320 j
    rw [he] at h
    exact h
  by_cases h336 : i.val<352
  · let j : Fin 16 := ⟨i.val-336,by omega⟩
    have he : (⟨j.val+336,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_336 j
    rw [he] at h
    exact h
  by_cases h352 : i.val<368
  · let j : Fin 16 := ⟨i.val-352,by omega⟩
    have he : (⟨j.val+352,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_352 j
    rw [he] at h
    exact h
  by_cases h368 : i.val<384
  · let j : Fin 16 := ⟨i.val-368,by omega⟩
    have he : (⟨j.val+368,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_368 j
    rw [he] at h
    exact h
  by_cases h384 : i.val<400
  · let j : Fin 16 := ⟨i.val-384,by omega⟩
    have he : (⟨j.val+384,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_384 j
    rw [he] at h
    exact h
  by_cases h400 : i.val<416
  · let j : Fin 16 := ⟨i.val-400,by omega⟩
    have he : (⟨j.val+400,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_400 j
    rw [he] at h
    exact h
  by_cases h416 : i.val<432
  · let j : Fin 16 := ⟨i.val-416,by omega⟩
    have he : (⟨j.val+416,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_416 j
    rw [he] at h
    exact h
  by_cases h432 : i.val<448
  · let j : Fin 16 := ⟨i.val-432,by omega⟩
    have he : (⟨j.val+432,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_432 j
    rw [he] at h
    exact h
  by_cases h448 : i.val<464
  · let j : Fin 16 := ⟨i.val-448,by omega⟩
    have he : (⟨j.val+448,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_448 j
    rw [he] at h
    exact h
  by_cases h464 : i.val<480
  · let j : Fin 16 := ⟨i.val-464,by omega⟩
    have he : (⟨j.val+464,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_464 j
    rw [he] at h
    exact h
  by_cases h480 : i.val<496
  · let j : Fin 16 := ⟨i.val-480,by omega⟩
    have he : (⟨j.val+480,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_480 j
    rw [he] at h
    exact h
  by_cases h496 : i.val<512
  · let j : Fin 16 := ⟨i.val-496,by omega⟩
    have he : (⟨j.val+496,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_496 j
    rw [he] at h
    exact h
  by_cases h512 : i.val<528
  · let j : Fin 16 := ⟨i.val-512,by omega⟩
    have he : (⟨j.val+512,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_512 j
    rw [he] at h
    exact h
  by_cases h528 : i.val<544
  · let j : Fin 16 := ⟨i.val-528,by omega⟩
    have he : (⟨j.val+528,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_528 j
    rw [he] at h
    exact h
  by_cases h544 : i.val<560
  · let j : Fin 16 := ⟨i.val-544,by omega⟩
    have he : (⟨j.val+544,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_544 j
    rw [he] at h
    exact h
  by_cases h560 : i.val<576
  · let j : Fin 16 := ⟨i.val-560,by omega⟩
    have he : (⟨j.val+560,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_560 j
    rw [he] at h
    exact h
  by_cases h576 : i.val<592
  · let j : Fin 16 := ⟨i.val-576,by omega⟩
    have he : (⟨j.val+576,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_576 j
    rw [he] at h
    exact h
  by_cases h592 : i.val<608
  · let j : Fin 16 := ⟨i.val-592,by omega⟩
    have he : (⟨j.val+592,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_592 j
    rw [he] at h
    exact h
  by_cases h608 : i.val<624
  · let j : Fin 16 := ⟨i.val-608,by omega⟩
    have he : (⟨j.val+608,by omega⟩ : Fin 635)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_608 j
    rw [he] at h
    exact h
  let j : Fin 11 := ⟨i.val-624,by omega⟩
  have he : (⟨j.val+624,by omega⟩ : Fin 635)=i := by
    apply Fin.ext
    dsimp [j] <;> omega
  have h := finite_624 j
  rw [he] at h
  exact h

#print axioms all_new_certificates
end TanukiP62.CompactPrefixConditional
