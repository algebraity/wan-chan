import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part171
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part170
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5472_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5472=true := by decide +kernel
theorem rawFrame00Block5472_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5472=true := adjacent_block_sound 0 (by decide) rawFrame00Block5472 rawFrame00Block5472_adjacent_checked
theorem rawFrame00Block5472_size_checked : (rawFrame00Block5472.size==256)=true := by decide +kernel
theorem rawFrame00Block5472_boundary_checked : decide (rawFrame00Block5471[rawFrame00Block5471.size-1]!.singletonWord < rawFrame00Block5472[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5472_checked

theorem rawFrame00Block5473_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5473=true := by decide +kernel
theorem rawFrame00Block5473_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5473=true := adjacent_block_sound 0 (by decide) rawFrame00Block5473 rawFrame00Block5473_adjacent_checked
theorem rawFrame00Block5473_size_checked : (rawFrame00Block5473.size==256)=true := by decide +kernel
theorem rawFrame00Block5473_boundary_checked : decide (rawFrame00Block5472[rawFrame00Block5472.size-1]!.singletonWord < rawFrame00Block5473[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5473_checked

theorem rawFrame00Block5474_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5474=true := by decide +kernel
theorem rawFrame00Block5474_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5474=true := adjacent_block_sound 0 (by decide) rawFrame00Block5474 rawFrame00Block5474_adjacent_checked
theorem rawFrame00Block5474_size_checked : (rawFrame00Block5474.size==256)=true := by decide +kernel
theorem rawFrame00Block5474_boundary_checked : decide (rawFrame00Block5473[rawFrame00Block5473.size-1]!.singletonWord < rawFrame00Block5474[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5474_checked

theorem rawFrame00Block5475_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5475=true := by decide +kernel
theorem rawFrame00Block5475_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5475=true := adjacent_block_sound 0 (by decide) rawFrame00Block5475 rawFrame00Block5475_adjacent_checked
theorem rawFrame00Block5475_size_checked : (rawFrame00Block5475.size==256)=true := by decide +kernel
theorem rawFrame00Block5475_boundary_checked : decide (rawFrame00Block5474[rawFrame00Block5474.size-1]!.singletonWord < rawFrame00Block5475[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5475_checked

theorem rawFrame00Block5476_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5476=true := by decide +kernel
theorem rawFrame00Block5476_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5476=true := adjacent_block_sound 0 (by decide) rawFrame00Block5476 rawFrame00Block5476_adjacent_checked
theorem rawFrame00Block5476_size_checked : (rawFrame00Block5476.size==256)=true := by decide +kernel
theorem rawFrame00Block5476_boundary_checked : decide (rawFrame00Block5475[rawFrame00Block5475.size-1]!.singletonWord < rawFrame00Block5476[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5476_checked

theorem rawFrame00Block5477_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5477=true := by decide +kernel
theorem rawFrame00Block5477_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5477=true := adjacent_block_sound 0 (by decide) rawFrame00Block5477 rawFrame00Block5477_adjacent_checked
theorem rawFrame00Block5477_size_checked : (rawFrame00Block5477.size==256)=true := by decide +kernel
theorem rawFrame00Block5477_boundary_checked : decide (rawFrame00Block5476[rawFrame00Block5476.size-1]!.singletonWord < rawFrame00Block5477[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5477_checked

theorem rawFrame00Block5478_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5478=true := by decide +kernel
theorem rawFrame00Block5478_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5478=true := adjacent_block_sound 0 (by decide) rawFrame00Block5478 rawFrame00Block5478_adjacent_checked
theorem rawFrame00Block5478_size_checked : (rawFrame00Block5478.size==256)=true := by decide +kernel
theorem rawFrame00Block5478_boundary_checked : decide (rawFrame00Block5477[rawFrame00Block5477.size-1]!.singletonWord < rawFrame00Block5478[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5478_checked

theorem rawFrame00Block5479_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5479=true := by decide +kernel
theorem rawFrame00Block5479_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5479=true := adjacent_block_sound 0 (by decide) rawFrame00Block5479 rawFrame00Block5479_adjacent_checked
theorem rawFrame00Block5479_size_checked : (rawFrame00Block5479.size==256)=true := by decide +kernel
theorem rawFrame00Block5479_boundary_checked : decide (rawFrame00Block5478[rawFrame00Block5478.size-1]!.singletonWord < rawFrame00Block5479[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5479_checked

theorem rawFrame00Block5480_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5480=true := by decide +kernel
theorem rawFrame00Block5480_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5480=true := adjacent_block_sound 0 (by decide) rawFrame00Block5480 rawFrame00Block5480_adjacent_checked
theorem rawFrame00Block5480_size_checked : (rawFrame00Block5480.size==256)=true := by decide +kernel
theorem rawFrame00Block5480_boundary_checked : decide (rawFrame00Block5479[rawFrame00Block5479.size-1]!.singletonWord < rawFrame00Block5480[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5480_checked

theorem rawFrame00Block5481_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5481=true := by decide +kernel
theorem rawFrame00Block5481_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5481=true := adjacent_block_sound 0 (by decide) rawFrame00Block5481 rawFrame00Block5481_adjacent_checked
theorem rawFrame00Block5481_size_checked : (rawFrame00Block5481.size==256)=true := by decide +kernel
theorem rawFrame00Block5481_boundary_checked : decide (rawFrame00Block5480[rawFrame00Block5480.size-1]!.singletonWord < rawFrame00Block5481[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5481_checked

theorem rawFrame00Block5482_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5482=true := by decide +kernel
theorem rawFrame00Block5482_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5482=true := adjacent_block_sound 0 (by decide) rawFrame00Block5482 rawFrame00Block5482_adjacent_checked
theorem rawFrame00Block5482_size_checked : (rawFrame00Block5482.size==256)=true := by decide +kernel
theorem rawFrame00Block5482_boundary_checked : decide (rawFrame00Block5481[rawFrame00Block5481.size-1]!.singletonWord < rawFrame00Block5482[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5482_checked

theorem rawFrame00Block5483_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5483=true := by decide +kernel
theorem rawFrame00Block5483_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5483=true := adjacent_block_sound 0 (by decide) rawFrame00Block5483 rawFrame00Block5483_adjacent_checked
theorem rawFrame00Block5483_size_checked : (rawFrame00Block5483.size==256)=true := by decide +kernel
theorem rawFrame00Block5483_boundary_checked : decide (rawFrame00Block5482[rawFrame00Block5482.size-1]!.singletonWord < rawFrame00Block5483[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5483_checked

theorem rawFrame00Block5484_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5484=true := by decide +kernel
theorem rawFrame00Block5484_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5484=true := adjacent_block_sound 0 (by decide) rawFrame00Block5484 rawFrame00Block5484_adjacent_checked
theorem rawFrame00Block5484_size_checked : (rawFrame00Block5484.size==256)=true := by decide +kernel
theorem rawFrame00Block5484_boundary_checked : decide (rawFrame00Block5483[rawFrame00Block5483.size-1]!.singletonWord < rawFrame00Block5484[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5484_checked

theorem rawFrame00Block5485_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5485=true := by decide +kernel
theorem rawFrame00Block5485_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5485=true := adjacent_block_sound 0 (by decide) rawFrame00Block5485 rawFrame00Block5485_adjacent_checked
theorem rawFrame00Block5485_size_checked : (rawFrame00Block5485.size==256)=true := by decide +kernel
theorem rawFrame00Block5485_boundary_checked : decide (rawFrame00Block5484[rawFrame00Block5484.size-1]!.singletonWord < rawFrame00Block5485[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5485_checked

theorem rawFrame00Block5486_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5486=true := by decide +kernel
theorem rawFrame00Block5486_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5486=true := adjacent_block_sound 0 (by decide) rawFrame00Block5486 rawFrame00Block5486_adjacent_checked
theorem rawFrame00Block5486_size_checked : (rawFrame00Block5486.size==256)=true := by decide +kernel
theorem rawFrame00Block5486_boundary_checked : decide (rawFrame00Block5485[rawFrame00Block5485.size-1]!.singletonWord < rawFrame00Block5486[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5486_checked

theorem rawFrame00Block5487_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5487=true := by decide +kernel
theorem rawFrame00Block5487_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5487=true := adjacent_block_sound 0 (by decide) rawFrame00Block5487 rawFrame00Block5487_adjacent_checked
theorem rawFrame00Block5487_size_checked : (rawFrame00Block5487.size==256)=true := by decide +kernel
theorem rawFrame00Block5487_boundary_checked : decide (rawFrame00Block5486[rawFrame00Block5486.size-1]!.singletonWord < rawFrame00Block5487[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5487_checked

theorem rawFrame00Block5488_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5488=true := by decide +kernel
theorem rawFrame00Block5488_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5488=true := adjacent_block_sound 0 (by decide) rawFrame00Block5488 rawFrame00Block5488_adjacent_checked
theorem rawFrame00Block5488_size_checked : (rawFrame00Block5488.size==256)=true := by decide +kernel
theorem rawFrame00Block5488_boundary_checked : decide (rawFrame00Block5487[rawFrame00Block5487.size-1]!.singletonWord < rawFrame00Block5488[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5488_checked

theorem rawFrame00Block5489_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5489=true := by decide +kernel
theorem rawFrame00Block5489_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5489=true := adjacent_block_sound 0 (by decide) rawFrame00Block5489 rawFrame00Block5489_adjacent_checked
theorem rawFrame00Block5489_size_checked : (rawFrame00Block5489.size==256)=true := by decide +kernel
theorem rawFrame00Block5489_boundary_checked : decide (rawFrame00Block5488[rawFrame00Block5488.size-1]!.singletonWord < rawFrame00Block5489[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5489_checked

theorem rawFrame00Block5490_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5490=true := by decide +kernel
theorem rawFrame00Block5490_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5490=true := adjacent_block_sound 0 (by decide) rawFrame00Block5490 rawFrame00Block5490_adjacent_checked
theorem rawFrame00Block5490_size_checked : (rawFrame00Block5490.size==256)=true := by decide +kernel
theorem rawFrame00Block5490_boundary_checked : decide (rawFrame00Block5489[rawFrame00Block5489.size-1]!.singletonWord < rawFrame00Block5490[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5490_checked

theorem rawFrame00Block5491_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5491=true := by decide +kernel
theorem rawFrame00Block5491_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5491=true := adjacent_block_sound 0 (by decide) rawFrame00Block5491 rawFrame00Block5491_adjacent_checked
theorem rawFrame00Block5491_size_checked : (rawFrame00Block5491.size==256)=true := by decide +kernel
theorem rawFrame00Block5491_boundary_checked : decide (rawFrame00Block5490[rawFrame00Block5490.size-1]!.singletonWord < rawFrame00Block5491[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5491_checked

theorem rawFrame00Block5492_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5492=true := by decide +kernel
theorem rawFrame00Block5492_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5492=true := adjacent_block_sound 0 (by decide) rawFrame00Block5492 rawFrame00Block5492_adjacent_checked
theorem rawFrame00Block5492_size_checked : (rawFrame00Block5492.size==256)=true := by decide +kernel
theorem rawFrame00Block5492_boundary_checked : decide (rawFrame00Block5491[rawFrame00Block5491.size-1]!.singletonWord < rawFrame00Block5492[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5492_checked

theorem rawFrame00Block5493_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5493=true := by decide +kernel
theorem rawFrame00Block5493_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5493=true := adjacent_block_sound 0 (by decide) rawFrame00Block5493 rawFrame00Block5493_adjacent_checked
theorem rawFrame00Block5493_size_checked : (rawFrame00Block5493.size==256)=true := by decide +kernel
theorem rawFrame00Block5493_boundary_checked : decide (rawFrame00Block5492[rawFrame00Block5492.size-1]!.singletonWord < rawFrame00Block5493[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5493_checked

theorem rawFrame00Block5494_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5494=true := by decide +kernel
theorem rawFrame00Block5494_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5494=true := adjacent_block_sound 0 (by decide) rawFrame00Block5494 rawFrame00Block5494_adjacent_checked
theorem rawFrame00Block5494_size_checked : (rawFrame00Block5494.size==256)=true := by decide +kernel
theorem rawFrame00Block5494_boundary_checked : decide (rawFrame00Block5493[rawFrame00Block5493.size-1]!.singletonWord < rawFrame00Block5494[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5494_checked

theorem rawFrame00Block5495_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5495=true := by decide +kernel
theorem rawFrame00Block5495_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5495=true := adjacent_block_sound 0 (by decide) rawFrame00Block5495 rawFrame00Block5495_adjacent_checked
theorem rawFrame00Block5495_size_checked : (rawFrame00Block5495.size==256)=true := by decide +kernel
theorem rawFrame00Block5495_boundary_checked : decide (rawFrame00Block5494[rawFrame00Block5494.size-1]!.singletonWord < rawFrame00Block5495[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5495_checked

theorem rawFrame00Block5496_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5496=true := by decide +kernel
theorem rawFrame00Block5496_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5496=true := adjacent_block_sound 0 (by decide) rawFrame00Block5496 rawFrame00Block5496_adjacent_checked
theorem rawFrame00Block5496_size_checked : (rawFrame00Block5496.size==256)=true := by decide +kernel
theorem rawFrame00Block5496_boundary_checked : decide (rawFrame00Block5495[rawFrame00Block5495.size-1]!.singletonWord < rawFrame00Block5496[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5496_checked

theorem rawFrame00Block5497_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5497=true := by decide +kernel
theorem rawFrame00Block5497_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5497=true := adjacent_block_sound 0 (by decide) rawFrame00Block5497 rawFrame00Block5497_adjacent_checked
theorem rawFrame00Block5497_size_checked : (rawFrame00Block5497.size==256)=true := by decide +kernel
theorem rawFrame00Block5497_boundary_checked : decide (rawFrame00Block5496[rawFrame00Block5496.size-1]!.singletonWord < rawFrame00Block5497[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5497_checked

theorem rawFrame00Block5498_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5498=true := by decide +kernel
theorem rawFrame00Block5498_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5498=true := adjacent_block_sound 0 (by decide) rawFrame00Block5498 rawFrame00Block5498_adjacent_checked
theorem rawFrame00Block5498_size_checked : (rawFrame00Block5498.size==256)=true := by decide +kernel
theorem rawFrame00Block5498_boundary_checked : decide (rawFrame00Block5497[rawFrame00Block5497.size-1]!.singletonWord < rawFrame00Block5498[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5498_checked

theorem rawFrame00Block5499_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5499=true := by decide +kernel
theorem rawFrame00Block5499_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5499=true := adjacent_block_sound 0 (by decide) rawFrame00Block5499 rawFrame00Block5499_adjacent_checked
theorem rawFrame00Block5499_size_checked : (rawFrame00Block5499.size==256)=true := by decide +kernel
theorem rawFrame00Block5499_boundary_checked : decide (rawFrame00Block5498[rawFrame00Block5498.size-1]!.singletonWord < rawFrame00Block5499[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5499_checked

theorem rawFrame00Block5500_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5500=true := by decide +kernel
theorem rawFrame00Block5500_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5500=true := adjacent_block_sound 0 (by decide) rawFrame00Block5500 rawFrame00Block5500_adjacent_checked
theorem rawFrame00Block5500_size_checked : (rawFrame00Block5500.size==256)=true := by decide +kernel
theorem rawFrame00Block5500_boundary_checked : decide (rawFrame00Block5499[rawFrame00Block5499.size-1]!.singletonWord < rawFrame00Block5500[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5500_checked

theorem rawFrame00Block5501_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5501=true := by decide +kernel
theorem rawFrame00Block5501_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5501=true := adjacent_block_sound 0 (by decide) rawFrame00Block5501 rawFrame00Block5501_adjacent_checked
theorem rawFrame00Block5501_size_checked : (rawFrame00Block5501.size==256)=true := by decide +kernel
theorem rawFrame00Block5501_boundary_checked : decide (rawFrame00Block5500[rawFrame00Block5500.size-1]!.singletonWord < rawFrame00Block5501[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5501_checked

theorem rawFrame00Block5502_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5502=true := by decide +kernel
theorem rawFrame00Block5502_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5502=true := adjacent_block_sound 0 (by decide) rawFrame00Block5502 rawFrame00Block5502_adjacent_checked
theorem rawFrame00Block5502_size_checked : (rawFrame00Block5502.size==256)=true := by decide +kernel
theorem rawFrame00Block5502_boundary_checked : decide (rawFrame00Block5501[rawFrame00Block5501.size-1]!.singletonWord < rawFrame00Block5502[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5502_checked

theorem rawFrame00Block5503_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5503=true := by decide +kernel
theorem rawFrame00Block5503_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5503=true := adjacent_block_sound 0 (by decide) rawFrame00Block5503 rawFrame00Block5503_adjacent_checked
theorem rawFrame00Block5503_size_checked : (rawFrame00Block5503.size==256)=true := by decide +kernel
theorem rawFrame00Block5503_boundary_checked : decide (rawFrame00Block5502[rawFrame00Block5502.size-1]!.singletonWord < rawFrame00Block5503[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5503_checked

end TanukiP62.RawSyndromeCover.CertificateData
