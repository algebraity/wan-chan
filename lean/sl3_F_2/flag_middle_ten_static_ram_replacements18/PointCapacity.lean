import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainNecessities
import sl3_F_2.flag_near5_exclusion18.SpanCapacity
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def failedPointChoices14 : List (Fin 343) := [7,9,21,23,35,37,105,107,119,121,133,135]

theorem failedPointCapacity14 : ∀ c : Fin 343,c∈failedPointChoices14 →
    basisCapacity7 (fun t => (domains14 (slotDomain14 c t)).basisMasks) (vec 7 1)=5 := by
  decide +kernel

theorem failed_point_choice_B_impossible14 (C : CompletionAt 14) (c : Fin 343)
    (hc : c∈failedPointChoices14)
    (hmem : ∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 c t)).basisMasks) : False := by
  have hu := opposite_weight_le_basis_capacity C.E _ hmem (vec 7 1)
  rw [failedPointCapacity14 c hc] at hu
  have hl := C.insideB_ge_six
  omega

theorem failed_point_choice_C_impossible14 (C : CompletionAt 14) (c : Fin 343)
    (hc : c∈failedPointChoices14)
    (hmem : ∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 c t)).basisMasks) : False := by
  have hu := third_weight_le_basis_capacity C.E _ hmem (vec 7 1)
  rw [failedPointCapacity14 c hc] at hu
  have hl := C.insideC_ge_six
  omega
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.failed_point_choice_B_impossible14
