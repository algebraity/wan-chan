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

end Sl3Rank.Sl3.Sem12SevenEightLineModes
