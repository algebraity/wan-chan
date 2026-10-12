import P_6_2.complete_prefix_conditional_output_support.Finite0
import P_6_2.complete_prefix_conditional_output_support.Finite32
import P_6_2.complete_prefix_conditional_output_support.Finite64
import P_6_2.complete_prefix_conditional_output_support.Finite96
import P_6_2.complete_prefix_conditional_output_support.Finite128
import P_6_2.complete_prefix_conditional_output_support.Finite160
import P_6_2.complete_prefix_conditional_output_support.Finite192
import P_6_2.complete_prefix_conditional_output_support.Finite224
import P_6_2.complete_prefix_conditional_output_support.Finite256
import P_6_2.complete_prefix_conditional_output_support.Finite288
import P_6_2.complete_prefix_conditional_output_support.Finite320
import P_6_2.complete_prefix_conditional_output_support.Finite352
import P_6_2.complete_prefix_conditional_output_support.Finite384
import P_6_2.complete_prefix_conditional_output_support.Finite416
import P_6_2.complete_prefix_conditional_output_support.Finite448
import P_6_2.complete_prefix_conditional_output_support.Finite480
import P_6_2.complete_prefix_conditional_output_support.Finite512
import P_6_2.complete_prefix_conditional_output_support.Finite544
import P_6_2.complete_prefix_conditional_output_support.Finite576
import P_6_2.complete_prefix_conditional_output_support.Finite608
import P_6_2.complete_prefix_conditional_output_support.Finite640
import P_6_2.complete_prefix_conditional_output_support.Finite672
import P_6_2.complete_prefix_conditional_output_support.Finite704
import P_6_2.complete_prefix_conditional_output_support.Finite736
import P_6_2.complete_prefix_conditional_output_support.Finite768
import P_6_2.complete_prefix_conditional_output_support.Finite800
import P_6_2.complete_prefix_conditional_output_support.Finite832
import P_6_2.complete_prefix_conditional_output_support.Finite864
import P_6_2.complete_prefix_conditional_output_support.Finite896
import P_6_2.complete_prefix_conditional_output_support.Finite928
import P_6_2.complete_prefix_conditional_output_support.Finite960
import P_6_2.complete_prefix_conditional_output_support.Finite992
import P_6_2.complete_prefix_conditional_output_support.Finite1024
import P_6_2.complete_prefix_conditional_output_support.Finite1056
import P_6_2.complete_prefix_conditional_output_support.Finite1088
import P_6_2.complete_prefix_conditional_output_support.Finite1120
import P_6_2.complete_prefix_conditional_output_support.Finite1152
import P_6_2.complete_prefix_conditional_output_support.Finite1184
import P_6_2.complete_prefix_conditional_output_support.Finite1216
import P_6_2.complete_prefix_conditional_output_support.Finite1248
import P_6_2.complete_prefix_conditional_output_support.Finite1280
import P_6_2.complete_prefix_conditional_output_support.Finite1312
import P_6_2.complete_prefix_conditional_output_support.Finite1344
import P_6_2.complete_prefix_conditional_output_support.Finite1376
import P_6_2.complete_prefix_conditional_output_support.Finite1408
import P_6_2.complete_prefix_conditional_output_support.Finite1440
import P_6_2.complete_prefix_conditional_output_support.Finite1472
import P_6_2.complete_prefix_conditional_output_support.Finite1504
import P_6_2.complete_prefix_conditional_output_support.Finite1536
import P_6_2.complete_prefix_conditional_output_support.Finite1568
import P_6_2.complete_prefix_conditional_output_support.Finite1600
import P_6_2.complete_prefix_conditional_output_support.Finite1632
import P_6_2.complete_prefix_conditional_output_support.Finite1664
import P_6_2.complete_prefix_conditional_output_support.Finite1696
import P_6_2.complete_prefix_conditional_output_support.Finite1728
import P_6_2.complete_prefix_conditional_output_support.Finite1760
import P_6_2.complete_prefix_conditional_output_support.Finite1792
import P_6_2.complete_prefix_conditional_output_support.Finite1824
import P_6_2.complete_prefix_conditional_output_support.Finite1856
import P_6_2.complete_prefix_conditional_output_support.Finite1888
import P_6_2.complete_prefix_conditional_output_support.Finite1920
import P_6_2.complete_prefix_conditional_output_support.Finite1952
import P_6_2.complete_prefix_conditional_output_support.Finite1984
import P_6_2.complete_prefix_conditional_output_support.Finite2016

namespace TanukiP62.CompletePrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_certificates : ∀ i : Fin 2040,NatValid i ∧ MaskValid i ∧ ScopeValid i := by
  intro i
  by_cases h0 : i.val<32
  · let j : Fin 32 := ⟨i.val-0,by omega⟩
    have he : (⟨j.val+0,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_0 j
    rw [he] at h
    exact h
  by_cases h32 : i.val<64
  · let j : Fin 32 := ⟨i.val-32,by omega⟩
    have he : (⟨j.val+32,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_32 j
    rw [he] at h
    exact h
  by_cases h64 : i.val<96
  · let j : Fin 32 := ⟨i.val-64,by omega⟩
    have he : (⟨j.val+64,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_64 j
    rw [he] at h
    exact h
  by_cases h96 : i.val<128
  · let j : Fin 32 := ⟨i.val-96,by omega⟩
    have he : (⟨j.val+96,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_96 j
    rw [he] at h
    exact h
  by_cases h128 : i.val<160
  · let j : Fin 32 := ⟨i.val-128,by omega⟩
    have he : (⟨j.val+128,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_128 j
    rw [he] at h
    exact h
  by_cases h160 : i.val<192
  · let j : Fin 32 := ⟨i.val-160,by omega⟩
    have he : (⟨j.val+160,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_160 j
    rw [he] at h
    exact h
  by_cases h192 : i.val<224
  · let j : Fin 32 := ⟨i.val-192,by omega⟩
    have he : (⟨j.val+192,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_192 j
    rw [he] at h
    exact h
  by_cases h224 : i.val<256
  · let j : Fin 32 := ⟨i.val-224,by omega⟩
    have he : (⟨j.val+224,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_224 j
    rw [he] at h
    exact h
  by_cases h256 : i.val<288
  · let j : Fin 32 := ⟨i.val-256,by omega⟩
    have he : (⟨j.val+256,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_256 j
    rw [he] at h
    exact h
  by_cases h288 : i.val<320
  · let j : Fin 32 := ⟨i.val-288,by omega⟩
    have he : (⟨j.val+288,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_288 j
    rw [he] at h
    exact h
  by_cases h320 : i.val<352
  · let j : Fin 32 := ⟨i.val-320,by omega⟩
    have he : (⟨j.val+320,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_320 j
    rw [he] at h
    exact h
  by_cases h352 : i.val<384
  · let j : Fin 32 := ⟨i.val-352,by omega⟩
    have he : (⟨j.val+352,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_352 j
    rw [he] at h
    exact h
  by_cases h384 : i.val<416
  · let j : Fin 32 := ⟨i.val-384,by omega⟩
    have he : (⟨j.val+384,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_384 j
    rw [he] at h
    exact h
  by_cases h416 : i.val<448
  · let j : Fin 32 := ⟨i.val-416,by omega⟩
    have he : (⟨j.val+416,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_416 j
    rw [he] at h
    exact h
  by_cases h448 : i.val<480
  · let j : Fin 32 := ⟨i.val-448,by omega⟩
    have he : (⟨j.val+448,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_448 j
    rw [he] at h
    exact h
  by_cases h480 : i.val<512
  · let j : Fin 32 := ⟨i.val-480,by omega⟩
    have he : (⟨j.val+480,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_480 j
    rw [he] at h
    exact h
  by_cases h512 : i.val<544
  · let j : Fin 32 := ⟨i.val-512,by omega⟩
    have he : (⟨j.val+512,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_512 j
    rw [he] at h
    exact h
  by_cases h544 : i.val<576
  · let j : Fin 32 := ⟨i.val-544,by omega⟩
    have he : (⟨j.val+544,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_544 j
    rw [he] at h
    exact h
  by_cases h576 : i.val<608
  · let j : Fin 32 := ⟨i.val-576,by omega⟩
    have he : (⟨j.val+576,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_576 j
    rw [he] at h
    exact h
  by_cases h608 : i.val<640
  · let j : Fin 32 := ⟨i.val-608,by omega⟩
    have he : (⟨j.val+608,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_608 j
    rw [he] at h
    exact h
  by_cases h640 : i.val<672
  · let j : Fin 32 := ⟨i.val-640,by omega⟩
    have he : (⟨j.val+640,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_640 j
    rw [he] at h
    exact h
  by_cases h672 : i.val<704
  · let j : Fin 32 := ⟨i.val-672,by omega⟩
    have he : (⟨j.val+672,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_672 j
    rw [he] at h
    exact h
  by_cases h704 : i.val<736
  · let j : Fin 32 := ⟨i.val-704,by omega⟩
    have he : (⟨j.val+704,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_704 j
    rw [he] at h
    exact h
  by_cases h736 : i.val<768
  · let j : Fin 32 := ⟨i.val-736,by omega⟩
    have he : (⟨j.val+736,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_736 j
    rw [he] at h
    exact h
  by_cases h768 : i.val<800
  · let j : Fin 32 := ⟨i.val-768,by omega⟩
    have he : (⟨j.val+768,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_768 j
    rw [he] at h
    exact h
  by_cases h800 : i.val<832
  · let j : Fin 32 := ⟨i.val-800,by omega⟩
    have he : (⟨j.val+800,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_800 j
    rw [he] at h
    exact h
  by_cases h832 : i.val<864
  · let j : Fin 32 := ⟨i.val-832,by omega⟩
    have he : (⟨j.val+832,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_832 j
    rw [he] at h
    exact h
  by_cases h864 : i.val<896
  · let j : Fin 32 := ⟨i.val-864,by omega⟩
    have he : (⟨j.val+864,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_864 j
    rw [he] at h
    exact h
  by_cases h896 : i.val<928
  · let j : Fin 32 := ⟨i.val-896,by omega⟩
    have he : (⟨j.val+896,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_896 j
    rw [he] at h
    exact h
  by_cases h928 : i.val<960
  · let j : Fin 32 := ⟨i.val-928,by omega⟩
    have he : (⟨j.val+928,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_928 j
    rw [he] at h
    exact h
  by_cases h960 : i.val<992
  · let j : Fin 32 := ⟨i.val-960,by omega⟩
    have he : (⟨j.val+960,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_960 j
    rw [he] at h
    exact h
  by_cases h992 : i.val<1024
  · let j : Fin 32 := ⟨i.val-992,by omega⟩
    have he : (⟨j.val+992,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_992 j
    rw [he] at h
    exact h
  by_cases h1024 : i.val<1056
  · let j : Fin 32 := ⟨i.val-1024,by omega⟩
    have he : (⟨j.val+1024,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1024 j
    rw [he] at h
    exact h
  by_cases h1056 : i.val<1088
  · let j : Fin 32 := ⟨i.val-1056,by omega⟩
    have he : (⟨j.val+1056,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1056 j
    rw [he] at h
    exact h
  by_cases h1088 : i.val<1120
  · let j : Fin 32 := ⟨i.val-1088,by omega⟩
    have he : (⟨j.val+1088,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1088 j
    rw [he] at h
    exact h
  by_cases h1120 : i.val<1152
  · let j : Fin 32 := ⟨i.val-1120,by omega⟩
    have he : (⟨j.val+1120,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1120 j
    rw [he] at h
    exact h
  by_cases h1152 : i.val<1184
  · let j : Fin 32 := ⟨i.val-1152,by omega⟩
    have he : (⟨j.val+1152,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1152 j
    rw [he] at h
    exact h
  by_cases h1184 : i.val<1216
  · let j : Fin 32 := ⟨i.val-1184,by omega⟩
    have he : (⟨j.val+1184,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1184 j
    rw [he] at h
    exact h
  by_cases h1216 : i.val<1248
  · let j : Fin 32 := ⟨i.val-1216,by omega⟩
    have he : (⟨j.val+1216,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1216 j
    rw [he] at h
    exact h
  by_cases h1248 : i.val<1280
  · let j : Fin 32 := ⟨i.val-1248,by omega⟩
    have he : (⟨j.val+1248,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1248 j
    rw [he] at h
    exact h
  by_cases h1280 : i.val<1312
  · let j : Fin 32 := ⟨i.val-1280,by omega⟩
    have he : (⟨j.val+1280,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1280 j
    rw [he] at h
    exact h
  by_cases h1312 : i.val<1344
  · let j : Fin 32 := ⟨i.val-1312,by omega⟩
    have he : (⟨j.val+1312,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1312 j
    rw [he] at h
    exact h
  by_cases h1344 : i.val<1376
  · let j : Fin 32 := ⟨i.val-1344,by omega⟩
    have he : (⟨j.val+1344,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1344 j
    rw [he] at h
    exact h
  by_cases h1376 : i.val<1408
  · let j : Fin 32 := ⟨i.val-1376,by omega⟩
    have he : (⟨j.val+1376,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1376 j
    rw [he] at h
    exact h
  by_cases h1408 : i.val<1440
  · let j : Fin 32 := ⟨i.val-1408,by omega⟩
    have he : (⟨j.val+1408,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1408 j
    rw [he] at h
    exact h
  by_cases h1440 : i.val<1472
  · let j : Fin 32 := ⟨i.val-1440,by omega⟩
    have he : (⟨j.val+1440,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1440 j
    rw [he] at h
    exact h
  by_cases h1472 : i.val<1504
  · let j : Fin 32 := ⟨i.val-1472,by omega⟩
    have he : (⟨j.val+1472,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1472 j
    rw [he] at h
    exact h
  by_cases h1504 : i.val<1536
  · let j : Fin 32 := ⟨i.val-1504,by omega⟩
    have he : (⟨j.val+1504,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1504 j
    rw [he] at h
    exact h
  by_cases h1536 : i.val<1568
  · let j : Fin 32 := ⟨i.val-1536,by omega⟩
    have he : (⟨j.val+1536,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1536 j
    rw [he] at h
    exact h
  by_cases h1568 : i.val<1600
  · let j : Fin 32 := ⟨i.val-1568,by omega⟩
    have he : (⟨j.val+1568,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1568 j
    rw [he] at h
    exact h
  by_cases h1600 : i.val<1632
  · let j : Fin 32 := ⟨i.val-1600,by omega⟩
    have he : (⟨j.val+1600,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1600 j
    rw [he] at h
    exact h
  by_cases h1632 : i.val<1664
  · let j : Fin 32 := ⟨i.val-1632,by omega⟩
    have he : (⟨j.val+1632,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1632 j
    rw [he] at h
    exact h
  by_cases h1664 : i.val<1696
  · let j : Fin 32 := ⟨i.val-1664,by omega⟩
    have he : (⟨j.val+1664,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1664 j
    rw [he] at h
    exact h
  by_cases h1696 : i.val<1728
  · let j : Fin 32 := ⟨i.val-1696,by omega⟩
    have he : (⟨j.val+1696,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1696 j
    rw [he] at h
    exact h
  by_cases h1728 : i.val<1760
  · let j : Fin 32 := ⟨i.val-1728,by omega⟩
    have he : (⟨j.val+1728,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1728 j
    rw [he] at h
    exact h
  by_cases h1760 : i.val<1792
  · let j : Fin 32 := ⟨i.val-1760,by omega⟩
    have he : (⟨j.val+1760,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1760 j
    rw [he] at h
    exact h
  by_cases h1792 : i.val<1824
  · let j : Fin 32 := ⟨i.val-1792,by omega⟩
    have he : (⟨j.val+1792,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1792 j
    rw [he] at h
    exact h
  by_cases h1824 : i.val<1856
  · let j : Fin 32 := ⟨i.val-1824,by omega⟩
    have he : (⟨j.val+1824,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1824 j
    rw [he] at h
    exact h
  by_cases h1856 : i.val<1888
  · let j : Fin 32 := ⟨i.val-1856,by omega⟩
    have he : (⟨j.val+1856,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1856 j
    rw [he] at h
    exact h
  by_cases h1888 : i.val<1920
  · let j : Fin 32 := ⟨i.val-1888,by omega⟩
    have he : (⟨j.val+1888,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1888 j
    rw [he] at h
    exact h
  by_cases h1920 : i.val<1952
  · let j : Fin 32 := ⟨i.val-1920,by omega⟩
    have he : (⟨j.val+1920,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1920 j
    rw [he] at h
    exact h
  by_cases h1952 : i.val<1984
  · let j : Fin 32 := ⟨i.val-1952,by omega⟩
    have he : (⟨j.val+1952,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1952 j
    rw [he] at h
    exact h
  by_cases h1984 : i.val<2016
  · let j : Fin 32 := ⟨i.val-1984,by omega⟩
    have he : (⟨j.val+1984,by omega⟩ : Fin 2040)=i := by
      apply Fin.ext
      dsimp [j] <;> omega
    have h := finite_1984 j
    rw [he] at h
    exact h
  let j : Fin 24 := ⟨i.val-2016,by omega⟩
  have he : (⟨j.val+2016,by omega⟩ : Fin 2040)=i := by
    apply Fin.ext
    dsimp [j] <;> omega
  have h := finite_2016 j
  rw [he] at h
  exact h

#print axioms all_certificates
end TanukiP62.CompletePrefixConditional
