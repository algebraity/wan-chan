import P_6_2.output_graph_six_symmetry_normalization.Finite0
import P_6_2.output_graph_six_symmetry_normalization.Finite32
import P_6_2.output_graph_six_symmetry_normalization.Finite64
import P_6_2.output_graph_six_symmetry_normalization.Finite96
import P_6_2.output_graph_six_symmetry_normalization.Finite128
import P_6_2.output_graph_six_symmetry_normalization.Finite160
import P_6_2.output_graph_six_symmetry_normalization.Finite192
import P_6_2.output_graph_six_symmetry_normalization.Finite224
import P_6_2.output_graph_six_symmetry_normalization.Finite256
import P_6_2.output_graph_six_symmetry_normalization.Finite288
import P_6_2.output_graph_six_symmetry_normalization.Finite320
import P_6_2.output_graph_six_symmetry_normalization.Finite352
import P_6_2.output_graph_six_symmetry_normalization.Finite384
import P_6_2.output_graph_six_symmetry_normalization.Finite416
import P_6_2.output_graph_six_symmetry_normalization.Finite448
import P_6_2.output_graph_six_symmetry_normalization.Finite480
import P_6_2.output_graph_six_symmetry_normalization.Finite512
import P_6_2.output_graph_six_symmetry_normalization.Finite544
import P_6_2.output_graph_six_symmetry_normalization.Finite576
import P_6_2.output_graph_six_symmetry_normalization.Finite608
import P_6_2.output_graph_six_symmetry_normalization.Finite640
import P_6_2.output_graph_six_symmetry_normalization.Finite672
import P_6_2.output_graph_six_symmetry_normalization.Finite704
import P_6_2.output_graph_six_symmetry_normalization.Finite736
import P_6_2.output_graph_six_symmetry_normalization.Finite768
import P_6_2.output_graph_six_symmetry_normalization.Finite800
import P_6_2.output_graph_six_symmetry_normalization.Finite832
import P_6_2.output_graph_six_symmetry_normalization.Finite864
import P_6_2.output_graph_six_symmetry_normalization.Finite896
import P_6_2.output_graph_six_symmetry_normalization.Finite928
import P_6_2.output_graph_six_symmetry_normalization.Finite960
import P_6_2.output_graph_six_symmetry_normalization.Finite992
import P_6_2.output_graph_six_symmetry_normalization.Finite1024
import P_6_2.output_graph_six_symmetry_normalization.Finite1056
import P_6_2.output_graph_six_symmetry_normalization.Finite1088
import P_6_2.output_graph_six_symmetry_normalization.Finite1120
import P_6_2.output_graph_six_symmetry_normalization.Finite1152
import P_6_2.output_graph_six_symmetry_normalization.Finite1184
import P_6_2.output_graph_six_symmetry_normalization.Finite1216
import P_6_2.output_graph_six_symmetry_normalization.Finite1248
import P_6_2.output_graph_six_symmetry_normalization.Finite1280
import P_6_2.output_graph_six_symmetry_normalization.Finite1312
import P_6_2.output_graph_six_symmetry_normalization.Finite1344
import P_6_2.output_graph_six_symmetry_normalization.Finite1376
import P_6_2.output_graph_six_symmetry_normalization.Finite1408
import P_6_2.output_graph_six_symmetry_normalization.Finite1440
import P_6_2.output_graph_six_symmetry_normalization.Finite1472
import P_6_2.output_graph_six_symmetry_normalization.Finite1504
import P_6_2.output_graph_six_symmetry_normalization.Finite1536
import P_6_2.output_graph_six_symmetry_normalization.Finite1568
import P_6_2.output_graph_six_symmetry_normalization.Finite1600
import P_6_2.output_graph_six_symmetry_normalization.Finite1632
import P_6_2.output_graph_six_symmetry_normalization.Finite1664
import P_6_2.output_graph_six_symmetry_normalization.Finite1696
import P_6_2.output_graph_six_symmetry_normalization.Finite1728
import P_6_2.output_graph_six_symmetry_normalization.Finite1760
import P_6_2.output_graph_six_symmetry_normalization.Finite1792
import P_6_2.output_graph_six_symmetry_normalization.Finite1824
import P_6_2.output_graph_six_symmetry_normalization.Finite1856
import P_6_2.output_graph_six_symmetry_normalization.Finite1888
import P_6_2.output_graph_six_symmetry_normalization.Finite1920
import P_6_2.output_graph_six_symmetry_normalization.Finite1952
import P_6_2.output_graph_six_symmetry_normalization.Finite1984
import P_6_2.output_graph_six_symmetry_normalization.Finite2016

namespace TanukiP62.OutputGraphSymmetry
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_word_facts (v : Word) : WordValid v := by
  have hv := v.isLt
  by_cases h0 : v.val<32
  · let i : Fin 32 := ⟨v.val-0,by omega⟩
    have he : (⟨i.val+0,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_0 i
    rw [he] at h
    exact h
  by_cases h32 : v.val<64
  · let i : Fin 32 := ⟨v.val-32,by omega⟩
    have he : (⟨i.val+32,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_32 i
    rw [he] at h
    exact h
  by_cases h64 : v.val<96
  · let i : Fin 32 := ⟨v.val-64,by omega⟩
    have he : (⟨i.val+64,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_64 i
    rw [he] at h
    exact h
  by_cases h96 : v.val<128
  · let i : Fin 32 := ⟨v.val-96,by omega⟩
    have he : (⟨i.val+96,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_96 i
    rw [he] at h
    exact h
  by_cases h128 : v.val<160
  · let i : Fin 32 := ⟨v.val-128,by omega⟩
    have he : (⟨i.val+128,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_128 i
    rw [he] at h
    exact h
  by_cases h160 : v.val<192
  · let i : Fin 32 := ⟨v.val-160,by omega⟩
    have he : (⟨i.val+160,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_160 i
    rw [he] at h
    exact h
  by_cases h192 : v.val<224
  · let i : Fin 32 := ⟨v.val-192,by omega⟩
    have he : (⟨i.val+192,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_192 i
    rw [he] at h
    exact h
  by_cases h224 : v.val<256
  · let i : Fin 32 := ⟨v.val-224,by omega⟩
    have he : (⟨i.val+224,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_224 i
    rw [he] at h
    exact h
  by_cases h256 : v.val<288
  · let i : Fin 32 := ⟨v.val-256,by omega⟩
    have he : (⟨i.val+256,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_256 i
    rw [he] at h
    exact h
  by_cases h288 : v.val<320
  · let i : Fin 32 := ⟨v.val-288,by omega⟩
    have he : (⟨i.val+288,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_288 i
    rw [he] at h
    exact h
  by_cases h320 : v.val<352
  · let i : Fin 32 := ⟨v.val-320,by omega⟩
    have he : (⟨i.val+320,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_320 i
    rw [he] at h
    exact h
  by_cases h352 : v.val<384
  · let i : Fin 32 := ⟨v.val-352,by omega⟩
    have he : (⟨i.val+352,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_352 i
    rw [he] at h
    exact h
  by_cases h384 : v.val<416
  · let i : Fin 32 := ⟨v.val-384,by omega⟩
    have he : (⟨i.val+384,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_384 i
    rw [he] at h
    exact h
  by_cases h416 : v.val<448
  · let i : Fin 32 := ⟨v.val-416,by omega⟩
    have he : (⟨i.val+416,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_416 i
    rw [he] at h
    exact h
  by_cases h448 : v.val<480
  · let i : Fin 32 := ⟨v.val-448,by omega⟩
    have he : (⟨i.val+448,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_448 i
    rw [he] at h
    exact h
  by_cases h480 : v.val<512
  · let i : Fin 32 := ⟨v.val-480,by omega⟩
    have he : (⟨i.val+480,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_480 i
    rw [he] at h
    exact h
  by_cases h512 : v.val<544
  · let i : Fin 32 := ⟨v.val-512,by omega⟩
    have he : (⟨i.val+512,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_512 i
    rw [he] at h
    exact h
  by_cases h544 : v.val<576
  · let i : Fin 32 := ⟨v.val-544,by omega⟩
    have he : (⟨i.val+544,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_544 i
    rw [he] at h
    exact h
  by_cases h576 : v.val<608
  · let i : Fin 32 := ⟨v.val-576,by omega⟩
    have he : (⟨i.val+576,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_576 i
    rw [he] at h
    exact h
  by_cases h608 : v.val<640
  · let i : Fin 32 := ⟨v.val-608,by omega⟩
    have he : (⟨i.val+608,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_608 i
    rw [he] at h
    exact h
  by_cases h640 : v.val<672
  · let i : Fin 32 := ⟨v.val-640,by omega⟩
    have he : (⟨i.val+640,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_640 i
    rw [he] at h
    exact h
  by_cases h672 : v.val<704
  · let i : Fin 32 := ⟨v.val-672,by omega⟩
    have he : (⟨i.val+672,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_672 i
    rw [he] at h
    exact h
  by_cases h704 : v.val<736
  · let i : Fin 32 := ⟨v.val-704,by omega⟩
    have he : (⟨i.val+704,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_704 i
    rw [he] at h
    exact h
  by_cases h736 : v.val<768
  · let i : Fin 32 := ⟨v.val-736,by omega⟩
    have he : (⟨i.val+736,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_736 i
    rw [he] at h
    exact h
  by_cases h768 : v.val<800
  · let i : Fin 32 := ⟨v.val-768,by omega⟩
    have he : (⟨i.val+768,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_768 i
    rw [he] at h
    exact h
  by_cases h800 : v.val<832
  · let i : Fin 32 := ⟨v.val-800,by omega⟩
    have he : (⟨i.val+800,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_800 i
    rw [he] at h
    exact h
  by_cases h832 : v.val<864
  · let i : Fin 32 := ⟨v.val-832,by omega⟩
    have he : (⟨i.val+832,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_832 i
    rw [he] at h
    exact h
  by_cases h864 : v.val<896
  · let i : Fin 32 := ⟨v.val-864,by omega⟩
    have he : (⟨i.val+864,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_864 i
    rw [he] at h
    exact h
  by_cases h896 : v.val<928
  · let i : Fin 32 := ⟨v.val-896,by omega⟩
    have he : (⟨i.val+896,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_896 i
    rw [he] at h
    exact h
  by_cases h928 : v.val<960
  · let i : Fin 32 := ⟨v.val-928,by omega⟩
    have he : (⟨i.val+928,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_928 i
    rw [he] at h
    exact h
  by_cases h960 : v.val<992
  · let i : Fin 32 := ⟨v.val-960,by omega⟩
    have he : (⟨i.val+960,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_960 i
    rw [he] at h
    exact h
  by_cases h992 : v.val<1024
  · let i : Fin 32 := ⟨v.val-992,by omega⟩
    have he : (⟨i.val+992,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_992 i
    rw [he] at h
    exact h
  by_cases h1024 : v.val<1056
  · let i : Fin 32 := ⟨v.val-1024,by omega⟩
    have he : (⟨i.val+1024,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1024 i
    rw [he] at h
    exact h
  by_cases h1056 : v.val<1088
  · let i : Fin 32 := ⟨v.val-1056,by omega⟩
    have he : (⟨i.val+1056,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1056 i
    rw [he] at h
    exact h
  by_cases h1088 : v.val<1120
  · let i : Fin 32 := ⟨v.val-1088,by omega⟩
    have he : (⟨i.val+1088,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1088 i
    rw [he] at h
    exact h
  by_cases h1120 : v.val<1152
  · let i : Fin 32 := ⟨v.val-1120,by omega⟩
    have he : (⟨i.val+1120,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1120 i
    rw [he] at h
    exact h
  by_cases h1152 : v.val<1184
  · let i : Fin 32 := ⟨v.val-1152,by omega⟩
    have he : (⟨i.val+1152,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1152 i
    rw [he] at h
    exact h
  by_cases h1184 : v.val<1216
  · let i : Fin 32 := ⟨v.val-1184,by omega⟩
    have he : (⟨i.val+1184,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1184 i
    rw [he] at h
    exact h
  by_cases h1216 : v.val<1248
  · let i : Fin 32 := ⟨v.val-1216,by omega⟩
    have he : (⟨i.val+1216,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1216 i
    rw [he] at h
    exact h
  by_cases h1248 : v.val<1280
  · let i : Fin 32 := ⟨v.val-1248,by omega⟩
    have he : (⟨i.val+1248,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1248 i
    rw [he] at h
    exact h
  by_cases h1280 : v.val<1312
  · let i : Fin 32 := ⟨v.val-1280,by omega⟩
    have he : (⟨i.val+1280,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1280 i
    rw [he] at h
    exact h
  by_cases h1312 : v.val<1344
  · let i : Fin 32 := ⟨v.val-1312,by omega⟩
    have he : (⟨i.val+1312,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1312 i
    rw [he] at h
    exact h
  by_cases h1344 : v.val<1376
  · let i : Fin 32 := ⟨v.val-1344,by omega⟩
    have he : (⟨i.val+1344,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1344 i
    rw [he] at h
    exact h
  by_cases h1376 : v.val<1408
  · let i : Fin 32 := ⟨v.val-1376,by omega⟩
    have he : (⟨i.val+1376,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1376 i
    rw [he] at h
    exact h
  by_cases h1408 : v.val<1440
  · let i : Fin 32 := ⟨v.val-1408,by omega⟩
    have he : (⟨i.val+1408,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1408 i
    rw [he] at h
    exact h
  by_cases h1440 : v.val<1472
  · let i : Fin 32 := ⟨v.val-1440,by omega⟩
    have he : (⟨i.val+1440,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1440 i
    rw [he] at h
    exact h
  by_cases h1472 : v.val<1504
  · let i : Fin 32 := ⟨v.val-1472,by omega⟩
    have he : (⟨i.val+1472,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1472 i
    rw [he] at h
    exact h
  by_cases h1504 : v.val<1536
  · let i : Fin 32 := ⟨v.val-1504,by omega⟩
    have he : (⟨i.val+1504,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1504 i
    rw [he] at h
    exact h
  by_cases h1536 : v.val<1568
  · let i : Fin 32 := ⟨v.val-1536,by omega⟩
    have he : (⟨i.val+1536,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1536 i
    rw [he] at h
    exact h
  by_cases h1568 : v.val<1600
  · let i : Fin 32 := ⟨v.val-1568,by omega⟩
    have he : (⟨i.val+1568,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1568 i
    rw [he] at h
    exact h
  by_cases h1600 : v.val<1632
  · let i : Fin 32 := ⟨v.val-1600,by omega⟩
    have he : (⟨i.val+1600,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1600 i
    rw [he] at h
    exact h
  by_cases h1632 : v.val<1664
  · let i : Fin 32 := ⟨v.val-1632,by omega⟩
    have he : (⟨i.val+1632,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1632 i
    rw [he] at h
    exact h
  by_cases h1664 : v.val<1696
  · let i : Fin 32 := ⟨v.val-1664,by omega⟩
    have he : (⟨i.val+1664,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1664 i
    rw [he] at h
    exact h
  by_cases h1696 : v.val<1728
  · let i : Fin 32 := ⟨v.val-1696,by omega⟩
    have he : (⟨i.val+1696,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1696 i
    rw [he] at h
    exact h
  by_cases h1728 : v.val<1760
  · let i : Fin 32 := ⟨v.val-1728,by omega⟩
    have he : (⟨i.val+1728,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1728 i
    rw [he] at h
    exact h
  by_cases h1760 : v.val<1792
  · let i : Fin 32 := ⟨v.val-1760,by omega⟩
    have he : (⟨i.val+1760,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1760 i
    rw [he] at h
    exact h
  by_cases h1792 : v.val<1824
  · let i : Fin 32 := ⟨v.val-1792,by omega⟩
    have he : (⟨i.val+1792,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1792 i
    rw [he] at h
    exact h
  by_cases h1824 : v.val<1856
  · let i : Fin 32 := ⟨v.val-1824,by omega⟩
    have he : (⟨i.val+1824,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1824 i
    rw [he] at h
    exact h
  by_cases h1856 : v.val<1888
  · let i : Fin 32 := ⟨v.val-1856,by omega⟩
    have he : (⟨i.val+1856,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1856 i
    rw [he] at h
    exact h
  by_cases h1888 : v.val<1920
  · let i : Fin 32 := ⟨v.val-1888,by omega⟩
    have he : (⟨i.val+1888,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1888 i
    rw [he] at h
    exact h
  by_cases h1920 : v.val<1952
  · let i : Fin 32 := ⟨v.val-1920,by omega⟩
    have he : (⟨i.val+1920,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1920 i
    rw [he] at h
    exact h
  by_cases h1952 : v.val<1984
  · let i : Fin 32 := ⟨v.val-1952,by omega⟩
    have he : (⟨i.val+1952,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1952 i
    rw [he] at h
    exact h
  by_cases h1984 : v.val<2016
  · let i : Fin 32 := ⟨v.val-1984,by omega⟩
    have he : (⟨i.val+1984,by omega⟩ : Word)=v := by
      apply Fin.ext
      dsimp [i] <;> omega
    have h := finite_1984 i
    rw [he] at h
    exact h
  let i : Fin 32 := ⟨v.val-2016,by omega⟩
  have he : (⟨i.val+2016,by omega⟩ : Word)=v := by
    apply Fin.ext
    dsimp [i] <;> omega
  have h := finite_2016 i
  rw [he] at h
  exact h

#print axioms all_word_facts
end TanukiP62.OutputGraphSymmetry
