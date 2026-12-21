import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainData
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.OrbitTarget
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
def literalTarget196 := smallTarget
def canonicalChoices : Fin 10 → Fin 2 → Fin 343 := ![![1,1],![2,141],![5,5],![6,145],![40,54],![40,55],![40,96],![40,97],![41,55],![41,96]]
def canonicalMode (k : Fin 10) (side : Fin 2) : Fin 13 → List ℕ := fun t => modeBasis ⟨(canonicalChoices k side).val/49,by have := (canonicalChoices k side).isLt;omega⟩ ⟨((canonicalChoices k side).val/7)%7,by omega⟩ ⟨(canonicalChoices k side).val%7,by omega⟩ t
def canonicalU (k : Fin 10) := canonicalMode k 0
def canonicalV (k : Fin 10) := canonicalMode k 1
end Sl3Rank.BinaryMinor.Rep26
