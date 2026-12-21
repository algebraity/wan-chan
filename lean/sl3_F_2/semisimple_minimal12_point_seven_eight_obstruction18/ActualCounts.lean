import sl3_F_2.semisimple_minimal12_point6_count_cover18.ActualCountCover
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.CountBounds
import sl3_F_2.semisimple_minimal12_point_upper8_18.CountSumReorder

namespace Sl3Rank.Sl3.Sem12SevenEightActualCounts
open Matrix Finset Bits Sem12ProfileCounts
open Sl3Rank.Sem12CountCover Sl3Rank.Sem12SevenEightArithmetic
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

/-- Same original selected histogram; no own-six or bounded-count premise. -/
theorem original_canonical_seven_eight_counts {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : 7≤D.wt2 (canonicalPoint 4) ∧ D.wt2 (canonicalPoint 4)≤8) :
    SevenEightCounts (Sem12ProfileCounts.multiplicity q) := by
  have ho := original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    4 (canonicalPoint 4) rfl
  rw [ho,canonical_own_count] at hown
  have ht := total_multiplicity q
  rw [canonical_count_total] at ht
  have ht0 := Sl3Rank.Sem12Upper8Arithmetic.count_total_reordered (Sem12ProfileCounts.multiplicity q) ht
  have hp0 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 2 8 (canonicalPoint 1) (canonicalPoint 2) rfl rfl
    (by rw [hD]; exact pencil_lower_00)
  rw [canonical_zero_count_00] at hp0
  have hp1 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 4 8 (canonicalPoint 1) (canonicalPoint 4) rfl rfl
    (by rw [hD]; exact pencil_lower_01)
  rw [canonical_zero_count_01] at hp1
  have hp2 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 6 8 (canonicalPoint 1) (canonicalPoint 6) rfl rfl
    (by rw [hD]; exact pencil_lower_02)
  rw [canonical_zero_count_02] at hp2
  have hp3 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 8 8 (canonicalPoint 1) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_03)
  rw [canonical_zero_count_03] at hp3
  have hp4 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 10 8 (canonicalPoint 1) (canonicalPoint 10) rfl rfl
    (by rw [hD]; exact pencil_lower_04)
  rw [canonical_zero_count_04] at hp4
  have hp5 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 12 8 (canonicalPoint 1) (canonicalPoint 12) rfl rfl
    (by rw [hD]; exact pencil_lower_05)
  rw [canonical_zero_count_05] at hp5
  have hp6 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    1 14 8 (canonicalPoint 1) (canonicalPoint 14) rfl rfl
    (by rw [hD]; exact pencil_lower_06)
  rw [canonical_zero_count_06] at hp6
  have hp7 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    2 4 8 (canonicalPoint 2) (canonicalPoint 4) rfl rfl
    (by rw [hD]; exact pencil_lower_07)
  rw [canonical_zero_count_07] at hp7
  have hp8 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    2 5 8 (canonicalPoint 2) (canonicalPoint 5) rfl rfl
    (by rw [hD]; exact pencil_lower_08)
  rw [canonical_zero_count_08] at hp8
  have hp9 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    2 8 8 (canonicalPoint 2) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_09)
  rw [canonical_zero_count_09] at hp9
  have hp10 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    2 9 8 (canonicalPoint 2) (canonicalPoint 9) rfl rfl
    (by rw [hD]; exact pencil_lower_10)
  rw [canonical_zero_count_10] at hp10
  have hp11 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    2 12 8 (canonicalPoint 2) (canonicalPoint 12) rfl rfl
    (by rw [hD]; exact pencil_lower_11)
  rw [canonical_zero_count_11] at hp11
  have hp12 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    2 13 8 (canonicalPoint 2) (canonicalPoint 13) rfl rfl
    (by rw [hD]; exact pencil_lower_12)
  rw [canonical_zero_count_12] at hp12
  have hp13 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    3 4 8 (canonicalPoint 3) (canonicalPoint 4) rfl rfl
    (by rw [hD]; exact pencil_lower_13)
  rw [canonical_zero_count_13] at hp13
  have hp14 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    3 5 10 (canonicalPoint 3) (canonicalPoint 5) rfl rfl
    (by rw [hD]; exact pencil_lower_14)
  rw [canonical_zero_count_14] at hp14
  have hp15 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    3 8 10 (canonicalPoint 3) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_15)
  rw [canonical_zero_count_15] at hp15
  have hp16 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    3 9 8 (canonicalPoint 3) (canonicalPoint 9) rfl rfl
    (by rw [hD]; exact pencil_lower_16)
  rw [canonical_zero_count_16] at hp16
  have hp17 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    3 12 10 (canonicalPoint 3) (canonicalPoint 12) rfl rfl
    (by rw [hD]; exact pencil_lower_17)
  rw [canonical_zero_count_17] at hp17
  have hp18 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    3 13 8 (canonicalPoint 3) (canonicalPoint 13) rfl rfl
    (by rw [hD]; exact pencil_lower_18)
  rw [canonical_zero_count_18] at hp18
  have hp19 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    4 8 6 (canonicalPoint 4) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_19)
  rw [canonical_zero_count_19] at hp19
  have hp20 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    4 9 6 (canonicalPoint 4) (canonicalPoint 9) rfl rfl
    (by rw [hD]; exact pencil_lower_20)
  rw [canonical_zero_count_20] at hp20
  have hp21 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    4 10 6 (canonicalPoint 4) (canonicalPoint 10) rfl rfl
    (by rw [hD]; exact pencil_lower_21)
  rw [canonical_zero_count_21] at hp21
  have hp22 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    4 11 8 (canonicalPoint 4) (canonicalPoint 11) rfl rfl
    (by rw [hD]; exact pencil_lower_22)
  rw [canonical_zero_count_22] at hp22
  have hp23 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    5 8 8 (canonicalPoint 5) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_23)
  rw [canonical_zero_count_23] at hp23
  have hp24 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    5 9 8 (canonicalPoint 5) (canonicalPoint 9) rfl rfl
    (by rw [hD]; exact pencil_lower_24)
  rw [canonical_zero_count_24] at hp24
  have hp25 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    5 10 10 (canonicalPoint 5) (canonicalPoint 10) rfl rfl
    (by rw [hD]; exact pencil_lower_25)
  rw [canonical_zero_count_25] at hp25
  have hp26 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    5 11 10 (canonicalPoint 5) (canonicalPoint 11) rfl rfl
    (by rw [hD]; exact pencil_lower_26)
  rw [canonical_zero_count_26] at hp26
  have hp27 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    6 8 8 (canonicalPoint 6) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_27)
  rw [canonical_zero_count_27] at hp27
  have hp28 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    6 9 10 (canonicalPoint 6) (canonicalPoint 9) rfl rfl
    (by rw [hD]; exact pencil_lower_28)
  rw [canonical_zero_count_28] at hp28
  have hp29 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    6 10 8 (canonicalPoint 6) (canonicalPoint 10) rfl rfl
    (by rw [hD]; exact pencil_lower_29)
  rw [canonical_zero_count_29] at hp29
  have hp30 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    6 11 10 (canonicalPoint 6) (canonicalPoint 11) rfl rfl
    (by rw [hD]; exact pencil_lower_30)
  rw [canonical_zero_count_30] at hp30
  have hp31 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    7 8 8 (canonicalPoint 7) (canonicalPoint 8) rfl rfl
    (by rw [hD]; exact pencil_lower_31)
  rw [canonical_zero_count_31] at hp31
  have hp32 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    7 9 8 (canonicalPoint 7) (canonicalPoint 9) rfl rfl
    (by rw [hD]; exact pencil_lower_32)
  rw [canonical_zero_count_32] at hp32
  have hp33 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    7 10 8 (canonicalPoint 7) (canonicalPoint 10) rfl rfl
    (by rw [hD]; exact pencil_lower_33)
  rw [canonical_zero_count_33] at hp33
  have hp34 := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    7 11 8 (canonicalPoint 7) (canonicalPoint 11) rfl rfl
    (by rw [hD]; exact pencil_lower_34)
  rw [canonical_zero_count_34] at hp34
  have hf2 := original_canonical_point_floor D hD e q hq hout 1 4 point_lower_00
  rw [canonical_weight_00] at hf2
  have hf3 := original_canonical_point_floor D hD e q hq hout 2 4 point_lower_01
  rw [canonical_weight_01] at hf3
  have hf4 := original_canonical_point_floor D hD e q hq hout 3 6 point_lower_02
  rw [canonical_weight_02] at hf4
  have hf5 := original_canonical_point_floor D hD e q hq hout 4 4 point_lower_03
  rw [canonical_weight_03] at hf5
  have hf6 := original_canonical_point_floor D hD e q hq hout 5 6 point_lower_04
  rw [canonical_weight_04] at hf6
  have hf7 := original_canonical_point_floor D hD e q hq hout 6 6 point_lower_05
  rw [canonical_weight_05] at hf7
  have hf8 := original_canonical_point_floor D hD e q hq hout 7 4 point_lower_06
  rw [canonical_weight_06] at hf8
  have hf9 := original_canonical_point_floor D hD e q hq hout 8 4 point_lower_07
  rw [canonical_weight_07] at hf9
  have hf10 := original_canonical_point_floor D hD e q hq hout 9 4 point_lower_08
  rw [canonical_weight_08] at hf10
  have hf11 := original_canonical_point_floor D hD e q hq hout 10 4 point_lower_09
  rw [canonical_weight_09] at hf11
  have hf12 := original_canonical_point_floor D hD e q hq hout 11 6 point_lower_10
  rw [canonical_weight_10] at hf12
  have hf13 := original_canonical_point_floor D hD e q hq hout 12 4 point_lower_11
  rw [canonical_weight_11] at hf13
  have hf14 := original_canonical_point_floor D hD e q hq hout 13 4 point_lower_12
  rw [canonical_weight_12] at hf14
  have hf15 := original_canonical_point_floor D hD e q hq hout 14 4 point_lower_13
  rw [canonical_weight_13] at hf15
  have hf16 := original_canonical_point_floor D hD e q hq hout 15 6 point_lower_14
  rw [canonical_weight_14] at hf16
  obtain ⟨hn0,hn1,hn2⟩ := original_canonical_noFlag_counts hr D hD e q hq hout
  exact ⟨ht0,hown.1,hown.2,hf2,hf3,hf4,hf5,hf6,hf7,hf8,hf9,hf10,hf11,hf12,hf13,hf14,hf15,hf16,hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,hp10,hp11,hp12,hp13,hp14,hp15,hp16,hp17,hp18,hp19,hp20,hp21,hp22,hp23,hp24,hp25,hp26,hp27,hp28,hp29,hp30,hp31,hp32,hp33,hp34,hn0,hn1,hn2⟩

end Sl3Rank.Sl3.Sem12SevenEightActualCounts
#print axioms Sl3Rank.Sl3.Sem12SevenEightActualCounts.original_canonical_seven_eight_counts
