import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part107
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part106
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3424_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3424=true := by decide +kernel
theorem rawFrame00Block3424_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3424=true := adjacent_block_sound 0 (by decide) rawFrame00Block3424 rawFrame00Block3424_adjacent_checked
theorem rawFrame00Block3424_size_checked : (rawFrame00Block3424.size==256)=true := by decide +kernel
theorem rawFrame00Block3424_boundary_checked : decide (rawFrame00Block3423[rawFrame00Block3423.size-1]!.singletonWord < rawFrame00Block3424[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3424_checked

theorem rawFrame00Block3425_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3425=true := by decide +kernel
theorem rawFrame00Block3425_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3425=true := adjacent_block_sound 0 (by decide) rawFrame00Block3425 rawFrame00Block3425_adjacent_checked
theorem rawFrame00Block3425_size_checked : (rawFrame00Block3425.size==256)=true := by decide +kernel
theorem rawFrame00Block3425_boundary_checked : decide (rawFrame00Block3424[rawFrame00Block3424.size-1]!.singletonWord < rawFrame00Block3425[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3425_checked

theorem rawFrame00Block3426_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3426=true := by decide +kernel
theorem rawFrame00Block3426_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3426=true := adjacent_block_sound 0 (by decide) rawFrame00Block3426 rawFrame00Block3426_adjacent_checked
theorem rawFrame00Block3426_size_checked : (rawFrame00Block3426.size==256)=true := by decide +kernel
theorem rawFrame00Block3426_boundary_checked : decide (rawFrame00Block3425[rawFrame00Block3425.size-1]!.singletonWord < rawFrame00Block3426[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3426_checked

theorem rawFrame00Block3427_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3427=true := by decide +kernel
theorem rawFrame00Block3427_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3427=true := adjacent_block_sound 0 (by decide) rawFrame00Block3427 rawFrame00Block3427_adjacent_checked
theorem rawFrame00Block3427_size_checked : (rawFrame00Block3427.size==256)=true := by decide +kernel
theorem rawFrame00Block3427_boundary_checked : decide (rawFrame00Block3426[rawFrame00Block3426.size-1]!.singletonWord < rawFrame00Block3427[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3427_checked

theorem rawFrame00Block3428_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3428=true := by decide +kernel
theorem rawFrame00Block3428_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3428=true := adjacent_block_sound 0 (by decide) rawFrame00Block3428 rawFrame00Block3428_adjacent_checked
theorem rawFrame00Block3428_size_checked : (rawFrame00Block3428.size==256)=true := by decide +kernel
theorem rawFrame00Block3428_boundary_checked : decide (rawFrame00Block3427[rawFrame00Block3427.size-1]!.singletonWord < rawFrame00Block3428[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3428_checked

theorem rawFrame00Block3429_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3429=true := by decide +kernel
theorem rawFrame00Block3429_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3429=true := adjacent_block_sound 0 (by decide) rawFrame00Block3429 rawFrame00Block3429_adjacent_checked
theorem rawFrame00Block3429_size_checked : (rawFrame00Block3429.size==256)=true := by decide +kernel
theorem rawFrame00Block3429_boundary_checked : decide (rawFrame00Block3428[rawFrame00Block3428.size-1]!.singletonWord < rawFrame00Block3429[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3429_checked

theorem rawFrame00Block3430_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3430=true := by decide +kernel
theorem rawFrame00Block3430_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3430=true := adjacent_block_sound 0 (by decide) rawFrame00Block3430 rawFrame00Block3430_adjacent_checked
theorem rawFrame00Block3430_size_checked : (rawFrame00Block3430.size==256)=true := by decide +kernel
theorem rawFrame00Block3430_boundary_checked : decide (rawFrame00Block3429[rawFrame00Block3429.size-1]!.singletonWord < rawFrame00Block3430[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3430_checked

theorem rawFrame00Block3431_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3431=true := by decide +kernel
theorem rawFrame00Block3431_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3431=true := adjacent_block_sound 0 (by decide) rawFrame00Block3431 rawFrame00Block3431_adjacent_checked
theorem rawFrame00Block3431_size_checked : (rawFrame00Block3431.size==256)=true := by decide +kernel
theorem rawFrame00Block3431_boundary_checked : decide (rawFrame00Block3430[rawFrame00Block3430.size-1]!.singletonWord < rawFrame00Block3431[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3431_checked

theorem rawFrame00Block3432_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3432=true := by decide +kernel
theorem rawFrame00Block3432_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3432=true := adjacent_block_sound 0 (by decide) rawFrame00Block3432 rawFrame00Block3432_adjacent_checked
theorem rawFrame00Block3432_size_checked : (rawFrame00Block3432.size==256)=true := by decide +kernel
theorem rawFrame00Block3432_boundary_checked : decide (rawFrame00Block3431[rawFrame00Block3431.size-1]!.singletonWord < rawFrame00Block3432[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3432_checked

theorem rawFrame00Block3433_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3433=true := by decide +kernel
theorem rawFrame00Block3433_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3433=true := adjacent_block_sound 0 (by decide) rawFrame00Block3433 rawFrame00Block3433_adjacent_checked
theorem rawFrame00Block3433_size_checked : (rawFrame00Block3433.size==256)=true := by decide +kernel
theorem rawFrame00Block3433_boundary_checked : decide (rawFrame00Block3432[rawFrame00Block3432.size-1]!.singletonWord < rawFrame00Block3433[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3433_checked

theorem rawFrame00Block3434_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3434=true := by decide +kernel
theorem rawFrame00Block3434_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3434=true := adjacent_block_sound 0 (by decide) rawFrame00Block3434 rawFrame00Block3434_adjacent_checked
theorem rawFrame00Block3434_size_checked : (rawFrame00Block3434.size==256)=true := by decide +kernel
theorem rawFrame00Block3434_boundary_checked : decide (rawFrame00Block3433[rawFrame00Block3433.size-1]!.singletonWord < rawFrame00Block3434[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3434_checked

theorem rawFrame00Block3435_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3435=true := by decide +kernel
theorem rawFrame00Block3435_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3435=true := adjacent_block_sound 0 (by decide) rawFrame00Block3435 rawFrame00Block3435_adjacent_checked
theorem rawFrame00Block3435_size_checked : (rawFrame00Block3435.size==256)=true := by decide +kernel
theorem rawFrame00Block3435_boundary_checked : decide (rawFrame00Block3434[rawFrame00Block3434.size-1]!.singletonWord < rawFrame00Block3435[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3435_checked

theorem rawFrame00Block3436_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3436=true := by decide +kernel
theorem rawFrame00Block3436_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3436=true := adjacent_block_sound 0 (by decide) rawFrame00Block3436 rawFrame00Block3436_adjacent_checked
theorem rawFrame00Block3436_size_checked : (rawFrame00Block3436.size==256)=true := by decide +kernel
theorem rawFrame00Block3436_boundary_checked : decide (rawFrame00Block3435[rawFrame00Block3435.size-1]!.singletonWord < rawFrame00Block3436[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3436_checked

theorem rawFrame00Block3437_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3437=true := by decide +kernel
theorem rawFrame00Block3437_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3437=true := adjacent_block_sound 0 (by decide) rawFrame00Block3437 rawFrame00Block3437_adjacent_checked
theorem rawFrame00Block3437_size_checked : (rawFrame00Block3437.size==256)=true := by decide +kernel
theorem rawFrame00Block3437_boundary_checked : decide (rawFrame00Block3436[rawFrame00Block3436.size-1]!.singletonWord < rawFrame00Block3437[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3437_checked

theorem rawFrame00Block3438_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3438=true := by decide +kernel
theorem rawFrame00Block3438_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3438=true := adjacent_block_sound 0 (by decide) rawFrame00Block3438 rawFrame00Block3438_adjacent_checked
theorem rawFrame00Block3438_size_checked : (rawFrame00Block3438.size==256)=true := by decide +kernel
theorem rawFrame00Block3438_boundary_checked : decide (rawFrame00Block3437[rawFrame00Block3437.size-1]!.singletonWord < rawFrame00Block3438[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3438_checked

theorem rawFrame00Block3439_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3439=true := by decide +kernel
theorem rawFrame00Block3439_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3439=true := adjacent_block_sound 0 (by decide) rawFrame00Block3439 rawFrame00Block3439_adjacent_checked
theorem rawFrame00Block3439_size_checked : (rawFrame00Block3439.size==256)=true := by decide +kernel
theorem rawFrame00Block3439_boundary_checked : decide (rawFrame00Block3438[rawFrame00Block3438.size-1]!.singletonWord < rawFrame00Block3439[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3439_checked

theorem rawFrame00Block3440_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3440=true := by decide +kernel
theorem rawFrame00Block3440_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3440=true := adjacent_block_sound 0 (by decide) rawFrame00Block3440 rawFrame00Block3440_adjacent_checked
theorem rawFrame00Block3440_size_checked : (rawFrame00Block3440.size==256)=true := by decide +kernel
theorem rawFrame00Block3440_boundary_checked : decide (rawFrame00Block3439[rawFrame00Block3439.size-1]!.singletonWord < rawFrame00Block3440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3440_checked

theorem rawFrame00Block3441_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3441=true := by decide +kernel
theorem rawFrame00Block3441_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3441=true := adjacent_block_sound 0 (by decide) rawFrame00Block3441 rawFrame00Block3441_adjacent_checked
theorem rawFrame00Block3441_size_checked : (rawFrame00Block3441.size==256)=true := by decide +kernel
theorem rawFrame00Block3441_boundary_checked : decide (rawFrame00Block3440[rawFrame00Block3440.size-1]!.singletonWord < rawFrame00Block3441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3441_checked

theorem rawFrame00Block3442_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3442=true := by decide +kernel
theorem rawFrame00Block3442_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3442=true := adjacent_block_sound 0 (by decide) rawFrame00Block3442 rawFrame00Block3442_adjacent_checked
theorem rawFrame00Block3442_size_checked : (rawFrame00Block3442.size==256)=true := by decide +kernel
theorem rawFrame00Block3442_boundary_checked : decide (rawFrame00Block3441[rawFrame00Block3441.size-1]!.singletonWord < rawFrame00Block3442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3442_checked

theorem rawFrame00Block3443_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3443=true := by decide +kernel
theorem rawFrame00Block3443_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3443=true := adjacent_block_sound 0 (by decide) rawFrame00Block3443 rawFrame00Block3443_adjacent_checked
theorem rawFrame00Block3443_size_checked : (rawFrame00Block3443.size==256)=true := by decide +kernel
theorem rawFrame00Block3443_boundary_checked : decide (rawFrame00Block3442[rawFrame00Block3442.size-1]!.singletonWord < rawFrame00Block3443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3443_checked

theorem rawFrame00Block3444_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3444=true := by decide +kernel
theorem rawFrame00Block3444_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3444=true := adjacent_block_sound 0 (by decide) rawFrame00Block3444 rawFrame00Block3444_adjacent_checked
theorem rawFrame00Block3444_size_checked : (rawFrame00Block3444.size==256)=true := by decide +kernel
theorem rawFrame00Block3444_boundary_checked : decide (rawFrame00Block3443[rawFrame00Block3443.size-1]!.singletonWord < rawFrame00Block3444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3444_checked

theorem rawFrame00Block3445_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3445=true := by decide +kernel
theorem rawFrame00Block3445_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3445=true := adjacent_block_sound 0 (by decide) rawFrame00Block3445 rawFrame00Block3445_adjacent_checked
theorem rawFrame00Block3445_size_checked : (rawFrame00Block3445.size==256)=true := by decide +kernel
theorem rawFrame00Block3445_boundary_checked : decide (rawFrame00Block3444[rawFrame00Block3444.size-1]!.singletonWord < rawFrame00Block3445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3445_checked

theorem rawFrame00Block3446_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3446=true := by decide +kernel
theorem rawFrame00Block3446_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3446=true := adjacent_block_sound 0 (by decide) rawFrame00Block3446 rawFrame00Block3446_adjacent_checked
theorem rawFrame00Block3446_size_checked : (rawFrame00Block3446.size==256)=true := by decide +kernel
theorem rawFrame00Block3446_boundary_checked : decide (rawFrame00Block3445[rawFrame00Block3445.size-1]!.singletonWord < rawFrame00Block3446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3446_checked

theorem rawFrame00Block3447_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3447=true := by decide +kernel
theorem rawFrame00Block3447_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3447=true := adjacent_block_sound 0 (by decide) rawFrame00Block3447 rawFrame00Block3447_adjacent_checked
theorem rawFrame00Block3447_size_checked : (rawFrame00Block3447.size==256)=true := by decide +kernel
theorem rawFrame00Block3447_boundary_checked : decide (rawFrame00Block3446[rawFrame00Block3446.size-1]!.singletonWord < rawFrame00Block3447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3447_checked

theorem rawFrame00Block3448_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3448=true := by decide +kernel
theorem rawFrame00Block3448_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3448=true := adjacent_block_sound 0 (by decide) rawFrame00Block3448 rawFrame00Block3448_adjacent_checked
theorem rawFrame00Block3448_size_checked : (rawFrame00Block3448.size==256)=true := by decide +kernel
theorem rawFrame00Block3448_boundary_checked : decide (rawFrame00Block3447[rawFrame00Block3447.size-1]!.singletonWord < rawFrame00Block3448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3448_checked

theorem rawFrame00Block3449_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3449=true := by decide +kernel
theorem rawFrame00Block3449_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3449=true := adjacent_block_sound 0 (by decide) rawFrame00Block3449 rawFrame00Block3449_adjacent_checked
theorem rawFrame00Block3449_size_checked : (rawFrame00Block3449.size==256)=true := by decide +kernel
theorem rawFrame00Block3449_boundary_checked : decide (rawFrame00Block3448[rawFrame00Block3448.size-1]!.singletonWord < rawFrame00Block3449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3449_checked

theorem rawFrame00Block3450_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3450=true := by decide +kernel
theorem rawFrame00Block3450_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3450=true := adjacent_block_sound 0 (by decide) rawFrame00Block3450 rawFrame00Block3450_adjacent_checked
theorem rawFrame00Block3450_size_checked : (rawFrame00Block3450.size==256)=true := by decide +kernel
theorem rawFrame00Block3450_boundary_checked : decide (rawFrame00Block3449[rawFrame00Block3449.size-1]!.singletonWord < rawFrame00Block3450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3450_checked

theorem rawFrame00Block3451_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3451=true := by decide +kernel
theorem rawFrame00Block3451_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3451=true := adjacent_block_sound 0 (by decide) rawFrame00Block3451 rawFrame00Block3451_adjacent_checked
theorem rawFrame00Block3451_size_checked : (rawFrame00Block3451.size==256)=true := by decide +kernel
theorem rawFrame00Block3451_boundary_checked : decide (rawFrame00Block3450[rawFrame00Block3450.size-1]!.singletonWord < rawFrame00Block3451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3451_checked

theorem rawFrame00Block3452_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3452=true := by decide +kernel
theorem rawFrame00Block3452_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3452=true := adjacent_block_sound 0 (by decide) rawFrame00Block3452 rawFrame00Block3452_adjacent_checked
theorem rawFrame00Block3452_size_checked : (rawFrame00Block3452.size==256)=true := by decide +kernel
theorem rawFrame00Block3452_boundary_checked : decide (rawFrame00Block3451[rawFrame00Block3451.size-1]!.singletonWord < rawFrame00Block3452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3452_checked

theorem rawFrame00Block3453_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3453=true := by decide +kernel
theorem rawFrame00Block3453_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3453=true := adjacent_block_sound 0 (by decide) rawFrame00Block3453 rawFrame00Block3453_adjacent_checked
theorem rawFrame00Block3453_size_checked : (rawFrame00Block3453.size==256)=true := by decide +kernel
theorem rawFrame00Block3453_boundary_checked : decide (rawFrame00Block3452[rawFrame00Block3452.size-1]!.singletonWord < rawFrame00Block3453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3453_checked

theorem rawFrame00Block3454_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3454=true := by decide +kernel
theorem rawFrame00Block3454_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3454=true := adjacent_block_sound 0 (by decide) rawFrame00Block3454 rawFrame00Block3454_adjacent_checked
theorem rawFrame00Block3454_size_checked : (rawFrame00Block3454.size==256)=true := by decide +kernel
theorem rawFrame00Block3454_boundary_checked : decide (rawFrame00Block3453[rawFrame00Block3453.size-1]!.singletonWord < rawFrame00Block3454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3454_checked

theorem rawFrame00Block3455_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3455=true := by decide +kernel
theorem rawFrame00Block3455_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3455=true := adjacent_block_sound 0 (by decide) rawFrame00Block3455 rawFrame00Block3455_adjacent_checked
theorem rawFrame00Block3455_size_checked : (rawFrame00Block3455.size==256)=true := by decide +kernel
theorem rawFrame00Block3455_boundary_checked : decide (rawFrame00Block3454[rawFrame00Block3454.size-1]!.singletonWord < rawFrame00Block3455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3455_checked

end TanukiP62.RawSyndromeCover.CertificateData
