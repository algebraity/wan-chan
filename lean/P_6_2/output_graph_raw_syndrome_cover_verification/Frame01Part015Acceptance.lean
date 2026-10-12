import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part015
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part014
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0480_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0480=true := by decide +kernel
theorem rawFrame01Block0480_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0480=true := adjacent_block_sound 1 (by decide) rawFrame01Block0480 rawFrame01Block0480_adjacent_checked
theorem rawFrame01Block0480_size_checked : (rawFrame01Block0480.size==256)=true := by decide +kernel
theorem rawFrame01Block0480_boundary_checked : decide (rawFrame01Block0479[rawFrame01Block0479.size-1]!.singletonWord < rawFrame01Block0480[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0480_checked

theorem rawFrame01Block0481_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0481=true := by decide +kernel
theorem rawFrame01Block0481_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0481=true := adjacent_block_sound 1 (by decide) rawFrame01Block0481 rawFrame01Block0481_adjacent_checked
theorem rawFrame01Block0481_size_checked : (rawFrame01Block0481.size==256)=true := by decide +kernel
theorem rawFrame01Block0481_boundary_checked : decide (rawFrame01Block0480[rawFrame01Block0480.size-1]!.singletonWord < rawFrame01Block0481[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0481_checked

theorem rawFrame01Block0482_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0482=true := by decide +kernel
theorem rawFrame01Block0482_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0482=true := adjacent_block_sound 1 (by decide) rawFrame01Block0482 rawFrame01Block0482_adjacent_checked
theorem rawFrame01Block0482_size_checked : (rawFrame01Block0482.size==256)=true := by decide +kernel
theorem rawFrame01Block0482_boundary_checked : decide (rawFrame01Block0481[rawFrame01Block0481.size-1]!.singletonWord < rawFrame01Block0482[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0482_checked

theorem rawFrame01Block0483_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0483=true := by decide +kernel
theorem rawFrame01Block0483_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0483=true := adjacent_block_sound 1 (by decide) rawFrame01Block0483 rawFrame01Block0483_adjacent_checked
theorem rawFrame01Block0483_size_checked : (rawFrame01Block0483.size==256)=true := by decide +kernel
theorem rawFrame01Block0483_boundary_checked : decide (rawFrame01Block0482[rawFrame01Block0482.size-1]!.singletonWord < rawFrame01Block0483[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0483_checked

theorem rawFrame01Block0484_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0484=true := by decide +kernel
theorem rawFrame01Block0484_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0484=true := adjacent_block_sound 1 (by decide) rawFrame01Block0484 rawFrame01Block0484_adjacent_checked
theorem rawFrame01Block0484_size_checked : (rawFrame01Block0484.size==256)=true := by decide +kernel
theorem rawFrame01Block0484_boundary_checked : decide (rawFrame01Block0483[rawFrame01Block0483.size-1]!.singletonWord < rawFrame01Block0484[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0484_checked

theorem rawFrame01Block0485_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0485=true := by decide +kernel
theorem rawFrame01Block0485_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0485=true := adjacent_block_sound 1 (by decide) rawFrame01Block0485 rawFrame01Block0485_adjacent_checked
theorem rawFrame01Block0485_size_checked : (rawFrame01Block0485.size==256)=true := by decide +kernel
theorem rawFrame01Block0485_boundary_checked : decide (rawFrame01Block0484[rawFrame01Block0484.size-1]!.singletonWord < rawFrame01Block0485[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0485_checked

theorem rawFrame01Block0486_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0486=true := by decide +kernel
theorem rawFrame01Block0486_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0486=true := adjacent_block_sound 1 (by decide) rawFrame01Block0486 rawFrame01Block0486_adjacent_checked
theorem rawFrame01Block0486_size_checked : (rawFrame01Block0486.size==256)=true := by decide +kernel
theorem rawFrame01Block0486_boundary_checked : decide (rawFrame01Block0485[rawFrame01Block0485.size-1]!.singletonWord < rawFrame01Block0486[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0486_checked

theorem rawFrame01Block0487_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0487=true := by decide +kernel
theorem rawFrame01Block0487_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0487=true := adjacent_block_sound 1 (by decide) rawFrame01Block0487 rawFrame01Block0487_adjacent_checked
theorem rawFrame01Block0487_size_checked : (rawFrame01Block0487.size==256)=true := by decide +kernel
theorem rawFrame01Block0487_boundary_checked : decide (rawFrame01Block0486[rawFrame01Block0486.size-1]!.singletonWord < rawFrame01Block0487[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0487_checked

theorem rawFrame01Block0488_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0488=true := by decide +kernel
theorem rawFrame01Block0488_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0488=true := adjacent_block_sound 1 (by decide) rawFrame01Block0488 rawFrame01Block0488_adjacent_checked
theorem rawFrame01Block0488_size_checked : (rawFrame01Block0488.size==256)=true := by decide +kernel
theorem rawFrame01Block0488_boundary_checked : decide (rawFrame01Block0487[rawFrame01Block0487.size-1]!.singletonWord < rawFrame01Block0488[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0488_checked

theorem rawFrame01Block0489_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0489=true := by decide +kernel
theorem rawFrame01Block0489_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0489=true := adjacent_block_sound 1 (by decide) rawFrame01Block0489 rawFrame01Block0489_adjacent_checked
theorem rawFrame01Block0489_size_checked : (rawFrame01Block0489.size==256)=true := by decide +kernel
theorem rawFrame01Block0489_boundary_checked : decide (rawFrame01Block0488[rawFrame01Block0488.size-1]!.singletonWord < rawFrame01Block0489[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0489_checked

theorem rawFrame01Block0490_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0490=true := by decide +kernel
theorem rawFrame01Block0490_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0490=true := adjacent_block_sound 1 (by decide) rawFrame01Block0490 rawFrame01Block0490_adjacent_checked
theorem rawFrame01Block0490_size_checked : (rawFrame01Block0490.size==256)=true := by decide +kernel
theorem rawFrame01Block0490_boundary_checked : decide (rawFrame01Block0489[rawFrame01Block0489.size-1]!.singletonWord < rawFrame01Block0490[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0490_checked

theorem rawFrame01Block0491_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0491=true := by decide +kernel
theorem rawFrame01Block0491_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0491=true := adjacent_block_sound 1 (by decide) rawFrame01Block0491 rawFrame01Block0491_adjacent_checked
theorem rawFrame01Block0491_size_checked : (rawFrame01Block0491.size==256)=true := by decide +kernel
theorem rawFrame01Block0491_boundary_checked : decide (rawFrame01Block0490[rawFrame01Block0490.size-1]!.singletonWord < rawFrame01Block0491[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0491_checked

theorem rawFrame01Block0492_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0492=true := by decide +kernel
theorem rawFrame01Block0492_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0492=true := adjacent_block_sound 1 (by decide) rawFrame01Block0492 rawFrame01Block0492_adjacent_checked
theorem rawFrame01Block0492_size_checked : (rawFrame01Block0492.size==256)=true := by decide +kernel
theorem rawFrame01Block0492_boundary_checked : decide (rawFrame01Block0491[rawFrame01Block0491.size-1]!.singletonWord < rawFrame01Block0492[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0492_checked

theorem rawFrame01Block0493_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0493=true := by decide +kernel
theorem rawFrame01Block0493_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0493=true := adjacent_block_sound 1 (by decide) rawFrame01Block0493 rawFrame01Block0493_adjacent_checked
theorem rawFrame01Block0493_size_checked : (rawFrame01Block0493.size==256)=true := by decide +kernel
theorem rawFrame01Block0493_boundary_checked : decide (rawFrame01Block0492[rawFrame01Block0492.size-1]!.singletonWord < rawFrame01Block0493[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0493_checked

theorem rawFrame01Block0494_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0494=true := by decide +kernel
theorem rawFrame01Block0494_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0494=true := adjacent_block_sound 1 (by decide) rawFrame01Block0494 rawFrame01Block0494_adjacent_checked
theorem rawFrame01Block0494_size_checked : (rawFrame01Block0494.size==256)=true := by decide +kernel
theorem rawFrame01Block0494_boundary_checked : decide (rawFrame01Block0493[rawFrame01Block0493.size-1]!.singletonWord < rawFrame01Block0494[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0494_checked

theorem rawFrame01Block0495_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0495=true := by decide +kernel
theorem rawFrame01Block0495_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0495=true := adjacent_block_sound 1 (by decide) rawFrame01Block0495 rawFrame01Block0495_adjacent_checked
theorem rawFrame01Block0495_size_checked : (rawFrame01Block0495.size==256)=true := by decide +kernel
theorem rawFrame01Block0495_boundary_checked : decide (rawFrame01Block0494[rawFrame01Block0494.size-1]!.singletonWord < rawFrame01Block0495[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0495_checked

theorem rawFrame01Block0496_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0496=true := by decide +kernel
theorem rawFrame01Block0496_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0496=true := adjacent_block_sound 1 (by decide) rawFrame01Block0496 rawFrame01Block0496_adjacent_checked
theorem rawFrame01Block0496_size_checked : (rawFrame01Block0496.size==256)=true := by decide +kernel
theorem rawFrame01Block0496_boundary_checked : decide (rawFrame01Block0495[rawFrame01Block0495.size-1]!.singletonWord < rawFrame01Block0496[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0496_checked

theorem rawFrame01Block0497_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0497=true := by decide +kernel
theorem rawFrame01Block0497_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0497=true := adjacent_block_sound 1 (by decide) rawFrame01Block0497 rawFrame01Block0497_adjacent_checked
theorem rawFrame01Block0497_size_checked : (rawFrame01Block0497.size==256)=true := by decide +kernel
theorem rawFrame01Block0497_boundary_checked : decide (rawFrame01Block0496[rawFrame01Block0496.size-1]!.singletonWord < rawFrame01Block0497[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0497_checked

theorem rawFrame01Block0498_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0498=true := by decide +kernel
theorem rawFrame01Block0498_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0498=true := adjacent_block_sound 1 (by decide) rawFrame01Block0498 rawFrame01Block0498_adjacent_checked
theorem rawFrame01Block0498_size_checked : (rawFrame01Block0498.size==256)=true := by decide +kernel
theorem rawFrame01Block0498_boundary_checked : decide (rawFrame01Block0497[rawFrame01Block0497.size-1]!.singletonWord < rawFrame01Block0498[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0498_checked

theorem rawFrame01Block0499_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0499=true := by decide +kernel
theorem rawFrame01Block0499_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0499=true := adjacent_block_sound 1 (by decide) rawFrame01Block0499 rawFrame01Block0499_adjacent_checked
theorem rawFrame01Block0499_size_checked : (rawFrame01Block0499.size==256)=true := by decide +kernel
theorem rawFrame01Block0499_boundary_checked : decide (rawFrame01Block0498[rawFrame01Block0498.size-1]!.singletonWord < rawFrame01Block0499[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0499_checked

theorem rawFrame01Block0500_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0500=true := by decide +kernel
theorem rawFrame01Block0500_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0500=true := adjacent_block_sound 1 (by decide) rawFrame01Block0500 rawFrame01Block0500_adjacent_checked
theorem rawFrame01Block0500_size_checked : (rawFrame01Block0500.size==256)=true := by decide +kernel
theorem rawFrame01Block0500_boundary_checked : decide (rawFrame01Block0499[rawFrame01Block0499.size-1]!.singletonWord < rawFrame01Block0500[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0500_checked

theorem rawFrame01Block0501_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0501=true := by decide +kernel
theorem rawFrame01Block0501_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0501=true := adjacent_block_sound 1 (by decide) rawFrame01Block0501 rawFrame01Block0501_adjacent_checked
theorem rawFrame01Block0501_size_checked : (rawFrame01Block0501.size==256)=true := by decide +kernel
theorem rawFrame01Block0501_boundary_checked : decide (rawFrame01Block0500[rawFrame01Block0500.size-1]!.singletonWord < rawFrame01Block0501[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0501_checked

theorem rawFrame01Block0502_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0502=true := by decide +kernel
theorem rawFrame01Block0502_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0502=true := adjacent_block_sound 1 (by decide) rawFrame01Block0502 rawFrame01Block0502_adjacent_checked
theorem rawFrame01Block0502_size_checked : (rawFrame01Block0502.size==256)=true := by decide +kernel
theorem rawFrame01Block0502_boundary_checked : decide (rawFrame01Block0501[rawFrame01Block0501.size-1]!.singletonWord < rawFrame01Block0502[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0502_checked

theorem rawFrame01Block0503_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0503=true := by decide +kernel
theorem rawFrame01Block0503_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0503=true := adjacent_block_sound 1 (by decide) rawFrame01Block0503 rawFrame01Block0503_adjacent_checked
theorem rawFrame01Block0503_size_checked : (rawFrame01Block0503.size==256)=true := by decide +kernel
theorem rawFrame01Block0503_boundary_checked : decide (rawFrame01Block0502[rawFrame01Block0502.size-1]!.singletonWord < rawFrame01Block0503[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0503_checked

theorem rawFrame01Block0504_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0504=true := by decide +kernel
theorem rawFrame01Block0504_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0504=true := adjacent_block_sound 1 (by decide) rawFrame01Block0504 rawFrame01Block0504_adjacent_checked
theorem rawFrame01Block0504_size_checked : (rawFrame01Block0504.size==256)=true := by decide +kernel
theorem rawFrame01Block0504_boundary_checked : decide (rawFrame01Block0503[rawFrame01Block0503.size-1]!.singletonWord < rawFrame01Block0504[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0504_checked

theorem rawFrame01Block0505_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0505=true := by decide +kernel
theorem rawFrame01Block0505_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0505=true := adjacent_block_sound 1 (by decide) rawFrame01Block0505 rawFrame01Block0505_adjacent_checked
theorem rawFrame01Block0505_size_checked : (rawFrame01Block0505.size==256)=true := by decide +kernel
theorem rawFrame01Block0505_boundary_checked : decide (rawFrame01Block0504[rawFrame01Block0504.size-1]!.singletonWord < rawFrame01Block0505[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0505_checked

theorem rawFrame01Block0506_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0506=true := by decide +kernel
theorem rawFrame01Block0506_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0506=true := adjacent_block_sound 1 (by decide) rawFrame01Block0506 rawFrame01Block0506_adjacent_checked
theorem rawFrame01Block0506_size_checked : (rawFrame01Block0506.size==256)=true := by decide +kernel
theorem rawFrame01Block0506_boundary_checked : decide (rawFrame01Block0505[rawFrame01Block0505.size-1]!.singletonWord < rawFrame01Block0506[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0506_checked

theorem rawFrame01Block0507_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0507=true := by decide +kernel
theorem rawFrame01Block0507_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0507=true := adjacent_block_sound 1 (by decide) rawFrame01Block0507 rawFrame01Block0507_adjacent_checked
theorem rawFrame01Block0507_size_checked : (rawFrame01Block0507.size==256)=true := by decide +kernel
theorem rawFrame01Block0507_boundary_checked : decide (rawFrame01Block0506[rawFrame01Block0506.size-1]!.singletonWord < rawFrame01Block0507[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0507_checked

theorem rawFrame01Block0508_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0508=true := by decide +kernel
theorem rawFrame01Block0508_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0508=true := adjacent_block_sound 1 (by decide) rawFrame01Block0508 rawFrame01Block0508_adjacent_checked
theorem rawFrame01Block0508_size_checked : (rawFrame01Block0508.size==256)=true := by decide +kernel
theorem rawFrame01Block0508_boundary_checked : decide (rawFrame01Block0507[rawFrame01Block0507.size-1]!.singletonWord < rawFrame01Block0508[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0508_checked

theorem rawFrame01Block0509_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0509=true := by decide +kernel
theorem rawFrame01Block0509_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0509=true := adjacent_block_sound 1 (by decide) rawFrame01Block0509 rawFrame01Block0509_adjacent_checked
theorem rawFrame01Block0509_size_checked : (rawFrame01Block0509.size==256)=true := by decide +kernel
theorem rawFrame01Block0509_boundary_checked : decide (rawFrame01Block0508[rawFrame01Block0508.size-1]!.singletonWord < rawFrame01Block0509[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0509_checked

theorem rawFrame01Block0510_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0510=true := by decide +kernel
theorem rawFrame01Block0510_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0510=true := adjacent_block_sound 1 (by decide) rawFrame01Block0510 rawFrame01Block0510_adjacent_checked
theorem rawFrame01Block0510_size_checked : (rawFrame01Block0510.size==256)=true := by decide +kernel
theorem rawFrame01Block0510_boundary_checked : decide (rawFrame01Block0509[rawFrame01Block0509.size-1]!.singletonWord < rawFrame01Block0510[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0510_checked

theorem rawFrame01Block0511_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0511=true := by decide +kernel
theorem rawFrame01Block0511_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0511=true := adjacent_block_sound 1 (by decide) rawFrame01Block0511 rawFrame01Block0511_adjacent_checked
theorem rawFrame01Block0511_size_checked : (rawFrame01Block0511.size==256)=true := by decide +kernel
theorem rawFrame01Block0511_boundary_checked : decide (rawFrame01Block0510[rawFrame01Block0510.size-1]!.singletonWord < rawFrame01Block0511[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0511_checked

end TanukiP62.RawSyndromeCover.CertificateData
