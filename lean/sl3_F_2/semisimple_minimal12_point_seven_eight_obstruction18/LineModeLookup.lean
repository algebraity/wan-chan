import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeData

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

abbrev SingleCodeAdmissible (k : Fin 15) (codes : Fin 3 → Fin 8) : Prop :=
  ∀ j,(triggerWeight k j=0 → codes j=0) ∧
    (triggerWeight k j=6 → codes j≠0)
def triggerRadix (k : Fin 15) (j : Fin 3) : ℕ :=
  if triggerWeight k j=0 then 1 else if triggerWeight k j=6 then 7 else 8
def triggerDigit (k : Fin 15) (j : Fin 3) (code : Fin 8) : ℕ :=
  if triggerWeight k j=0 then 0 else if code=0 then 7 else code.val-1
def localModeNumber (k : Fin 15) (codes : Fin 3 → Fin 8) : ℕ :=
  (triggerDigit k 0 (codes 0)*triggerRadix k 1+triggerDigit k 1 (codes 1))*
    triggerRadix k 2+triggerDigit k 2 (codes 2)
def originalModeIndex (k : Fin 15) (side : Bool) (codes : Fin 3 → Fin 8) : Fin 5670 :=
  ⟨(modeOffset k+(if side then 0 else modeCount k)+localModeNumber k codes)%5670,by omega⟩
abbrev ModeAddressing (k : Fin 15) (side : Bool) (codes : Fin 3 → Fin 8) : Prop :=
  modeCase (originalModeIndex k side codes)=k ∧
    modeSide (originalModeIndex k side codes)=side ∧
    ∀ j,modeCode (originalModeIndex k side codes) j=codes j

theorem side_mode_addressing_00 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 0 codes → ModeAddressing 0 side codes := by decide +kernel

theorem side_mode_addressing_01 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 1 codes → ModeAddressing 1 side codes := by decide +kernel

theorem side_mode_addressing_02 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 2 codes → ModeAddressing 2 side codes := by decide +kernel

theorem side_mode_addressing_03 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 3 codes → ModeAddressing 3 side codes := by decide +kernel

theorem side_mode_addressing_04 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 4 codes → ModeAddressing 4 side codes := by decide +kernel

theorem side_mode_addressing_05 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 5 codes → ModeAddressing 5 side codes := by decide +kernel

theorem side_mode_addressing_06 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 6 codes → ModeAddressing 6 side codes := by decide +kernel

theorem side_mode_addressing_07 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 7 codes → ModeAddressing 7 side codes := by decide +kernel

theorem side_mode_addressing_08 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 8 codes → ModeAddressing 8 side codes := by decide +kernel

theorem side_mode_addressing_09 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 9 codes → ModeAddressing 9 side codes := by decide +kernel

theorem side_mode_addressing_10 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 10 codes → ModeAddressing 10 side codes := by decide +kernel

theorem side_mode_addressing_11 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 11 codes → ModeAddressing 11 side codes := by decide +kernel

theorem side_mode_addressing_12 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 12 codes → ModeAddressing 12 side codes := by decide +kernel

theorem side_mode_addressing_13 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 13 codes → ModeAddressing 13 side codes := by decide +kernel

theorem side_mode_addressing_14 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 14 codes → ModeAddressing 14 side codes := by decide +kernel

theorem all15_side_mode_addressing (k : Fin 15) (side : Bool) (codes : Fin 3 → Fin 8)
    (hc : SingleCodeAdmissible k codes) : ModeAddressing k side codes := by
  fin_cases k
  · exact side_mode_addressing_00 side codes hc
  · exact side_mode_addressing_01 side codes hc
  · exact side_mode_addressing_02 side codes hc
  · exact side_mode_addressing_03 side codes hc
  · exact side_mode_addressing_04 side codes hc
  · exact side_mode_addressing_05 side codes hc
  · exact side_mode_addressing_06 side codes hc
  · exact side_mode_addressing_07 side codes hc
  · exact side_mode_addressing_08 side codes hc
  · exact side_mode_addressing_09 side codes hc
  · exact side_mode_addressing_10 side codes hc
  · exact side_mode_addressing_11 side codes hc
  · exact side_mode_addressing_12 side codes hc
  · exact side_mode_addressing_13 side codes hc
  · exact side_mode_addressing_14 side codes hc

theorem all5670_mode_kind_bounded : ∀ n : Fin 5670,modeKind n≤2 := by decide +kernel

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_00
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_01
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_02
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_03
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_04
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_05
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_06
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_07
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_08
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_09
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_10
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_11
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_12
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_13
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_14
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all15_side_mode_addressing
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all5670_mode_kind_bounded
