import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part105
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part104
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3360_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3360=true := by decide +kernel
theorem rawFrame00Block3360_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3360=true := adjacent_block_sound 0 (by decide) rawFrame00Block3360 rawFrame00Block3360_adjacent_checked
theorem rawFrame00Block3360_size_checked : (rawFrame00Block3360.size==256)=true := by decide +kernel
theorem rawFrame00Block3360_boundary_checked : decide (rawFrame00Block3359[rawFrame00Block3359.size-1]!.singletonWord < rawFrame00Block3360[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3360_checked

theorem rawFrame00Block3361_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3361=true := by decide +kernel
theorem rawFrame00Block3361_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3361=true := adjacent_block_sound 0 (by decide) rawFrame00Block3361 rawFrame00Block3361_adjacent_checked
theorem rawFrame00Block3361_size_checked : (rawFrame00Block3361.size==256)=true := by decide +kernel
theorem rawFrame00Block3361_boundary_checked : decide (rawFrame00Block3360[rawFrame00Block3360.size-1]!.singletonWord < rawFrame00Block3361[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3361_checked

theorem rawFrame00Block3362_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3362=true := by decide +kernel
theorem rawFrame00Block3362_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3362=true := adjacent_block_sound 0 (by decide) rawFrame00Block3362 rawFrame00Block3362_adjacent_checked
theorem rawFrame00Block3362_size_checked : (rawFrame00Block3362.size==256)=true := by decide +kernel
theorem rawFrame00Block3362_boundary_checked : decide (rawFrame00Block3361[rawFrame00Block3361.size-1]!.singletonWord < rawFrame00Block3362[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3362_checked

theorem rawFrame00Block3363_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3363=true := by decide +kernel
theorem rawFrame00Block3363_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3363=true := adjacent_block_sound 0 (by decide) rawFrame00Block3363 rawFrame00Block3363_adjacent_checked
theorem rawFrame00Block3363_size_checked : (rawFrame00Block3363.size==256)=true := by decide +kernel
theorem rawFrame00Block3363_boundary_checked : decide (rawFrame00Block3362[rawFrame00Block3362.size-1]!.singletonWord < rawFrame00Block3363[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3363_checked

theorem rawFrame00Block3364_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3364=true := by decide +kernel
theorem rawFrame00Block3364_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3364=true := adjacent_block_sound 0 (by decide) rawFrame00Block3364 rawFrame00Block3364_adjacent_checked
theorem rawFrame00Block3364_size_checked : (rawFrame00Block3364.size==256)=true := by decide +kernel
theorem rawFrame00Block3364_boundary_checked : decide (rawFrame00Block3363[rawFrame00Block3363.size-1]!.singletonWord < rawFrame00Block3364[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3364_checked

theorem rawFrame00Block3365_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3365=true := by decide +kernel
theorem rawFrame00Block3365_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3365=true := adjacent_block_sound 0 (by decide) rawFrame00Block3365 rawFrame00Block3365_adjacent_checked
theorem rawFrame00Block3365_size_checked : (rawFrame00Block3365.size==256)=true := by decide +kernel
theorem rawFrame00Block3365_boundary_checked : decide (rawFrame00Block3364[rawFrame00Block3364.size-1]!.singletonWord < rawFrame00Block3365[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3365_checked

theorem rawFrame00Block3366_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3366=true := by decide +kernel
theorem rawFrame00Block3366_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3366=true := adjacent_block_sound 0 (by decide) rawFrame00Block3366 rawFrame00Block3366_adjacent_checked
theorem rawFrame00Block3366_size_checked : (rawFrame00Block3366.size==256)=true := by decide +kernel
theorem rawFrame00Block3366_boundary_checked : decide (rawFrame00Block3365[rawFrame00Block3365.size-1]!.singletonWord < rawFrame00Block3366[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3366_checked

theorem rawFrame00Block3367_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3367=true := by decide +kernel
theorem rawFrame00Block3367_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3367=true := adjacent_block_sound 0 (by decide) rawFrame00Block3367 rawFrame00Block3367_adjacent_checked
theorem rawFrame00Block3367_size_checked : (rawFrame00Block3367.size==256)=true := by decide +kernel
theorem rawFrame00Block3367_boundary_checked : decide (rawFrame00Block3366[rawFrame00Block3366.size-1]!.singletonWord < rawFrame00Block3367[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3367_checked

theorem rawFrame00Block3368_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3368=true := by decide +kernel
theorem rawFrame00Block3368_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3368=true := adjacent_block_sound 0 (by decide) rawFrame00Block3368 rawFrame00Block3368_adjacent_checked
theorem rawFrame00Block3368_size_checked : (rawFrame00Block3368.size==256)=true := by decide +kernel
theorem rawFrame00Block3368_boundary_checked : decide (rawFrame00Block3367[rawFrame00Block3367.size-1]!.singletonWord < rawFrame00Block3368[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3368_checked

theorem rawFrame00Block3369_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3369=true := by decide +kernel
theorem rawFrame00Block3369_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3369=true := adjacent_block_sound 0 (by decide) rawFrame00Block3369 rawFrame00Block3369_adjacent_checked
theorem rawFrame00Block3369_size_checked : (rawFrame00Block3369.size==256)=true := by decide +kernel
theorem rawFrame00Block3369_boundary_checked : decide (rawFrame00Block3368[rawFrame00Block3368.size-1]!.singletonWord < rawFrame00Block3369[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3369_checked

theorem rawFrame00Block3370_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3370=true := by decide +kernel
theorem rawFrame00Block3370_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3370=true := adjacent_block_sound 0 (by decide) rawFrame00Block3370 rawFrame00Block3370_adjacent_checked
theorem rawFrame00Block3370_size_checked : (rawFrame00Block3370.size==256)=true := by decide +kernel
theorem rawFrame00Block3370_boundary_checked : decide (rawFrame00Block3369[rawFrame00Block3369.size-1]!.singletonWord < rawFrame00Block3370[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3370_checked

theorem rawFrame00Block3371_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3371=true := by decide +kernel
theorem rawFrame00Block3371_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3371=true := adjacent_block_sound 0 (by decide) rawFrame00Block3371 rawFrame00Block3371_adjacent_checked
theorem rawFrame00Block3371_size_checked : (rawFrame00Block3371.size==256)=true := by decide +kernel
theorem rawFrame00Block3371_boundary_checked : decide (rawFrame00Block3370[rawFrame00Block3370.size-1]!.singletonWord < rawFrame00Block3371[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3371_checked

theorem rawFrame00Block3372_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3372=true := by decide +kernel
theorem rawFrame00Block3372_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3372=true := adjacent_block_sound 0 (by decide) rawFrame00Block3372 rawFrame00Block3372_adjacent_checked
theorem rawFrame00Block3372_size_checked : (rawFrame00Block3372.size==256)=true := by decide +kernel
theorem rawFrame00Block3372_boundary_checked : decide (rawFrame00Block3371[rawFrame00Block3371.size-1]!.singletonWord < rawFrame00Block3372[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3372_checked

theorem rawFrame00Block3373_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3373=true := by decide +kernel
theorem rawFrame00Block3373_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3373=true := adjacent_block_sound 0 (by decide) rawFrame00Block3373 rawFrame00Block3373_adjacent_checked
theorem rawFrame00Block3373_size_checked : (rawFrame00Block3373.size==256)=true := by decide +kernel
theorem rawFrame00Block3373_boundary_checked : decide (rawFrame00Block3372[rawFrame00Block3372.size-1]!.singletonWord < rawFrame00Block3373[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3373_checked

theorem rawFrame00Block3374_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3374=true := by decide +kernel
theorem rawFrame00Block3374_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3374=true := adjacent_block_sound 0 (by decide) rawFrame00Block3374 rawFrame00Block3374_adjacent_checked
theorem rawFrame00Block3374_size_checked : (rawFrame00Block3374.size==256)=true := by decide +kernel
theorem rawFrame00Block3374_boundary_checked : decide (rawFrame00Block3373[rawFrame00Block3373.size-1]!.singletonWord < rawFrame00Block3374[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3374_checked

theorem rawFrame00Block3375_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3375=true := by decide +kernel
theorem rawFrame00Block3375_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3375=true := adjacent_block_sound 0 (by decide) rawFrame00Block3375 rawFrame00Block3375_adjacent_checked
theorem rawFrame00Block3375_size_checked : (rawFrame00Block3375.size==256)=true := by decide +kernel
theorem rawFrame00Block3375_boundary_checked : decide (rawFrame00Block3374[rawFrame00Block3374.size-1]!.singletonWord < rawFrame00Block3375[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3375_checked

theorem rawFrame00Block3376_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3376=true := by decide +kernel
theorem rawFrame00Block3376_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3376=true := adjacent_block_sound 0 (by decide) rawFrame00Block3376 rawFrame00Block3376_adjacent_checked
theorem rawFrame00Block3376_size_checked : (rawFrame00Block3376.size==256)=true := by decide +kernel
theorem rawFrame00Block3376_boundary_checked : decide (rawFrame00Block3375[rawFrame00Block3375.size-1]!.singletonWord < rawFrame00Block3376[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3376_checked

theorem rawFrame00Block3377_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3377=true := by decide +kernel
theorem rawFrame00Block3377_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3377=true := adjacent_block_sound 0 (by decide) rawFrame00Block3377 rawFrame00Block3377_adjacent_checked
theorem rawFrame00Block3377_size_checked : (rawFrame00Block3377.size==256)=true := by decide +kernel
theorem rawFrame00Block3377_boundary_checked : decide (rawFrame00Block3376[rawFrame00Block3376.size-1]!.singletonWord < rawFrame00Block3377[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3377_checked

theorem rawFrame00Block3378_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3378=true := by decide +kernel
theorem rawFrame00Block3378_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3378=true := adjacent_block_sound 0 (by decide) rawFrame00Block3378 rawFrame00Block3378_adjacent_checked
theorem rawFrame00Block3378_size_checked : (rawFrame00Block3378.size==256)=true := by decide +kernel
theorem rawFrame00Block3378_boundary_checked : decide (rawFrame00Block3377[rawFrame00Block3377.size-1]!.singletonWord < rawFrame00Block3378[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3378_checked

theorem rawFrame00Block3379_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3379=true := by decide +kernel
theorem rawFrame00Block3379_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3379=true := adjacent_block_sound 0 (by decide) rawFrame00Block3379 rawFrame00Block3379_adjacent_checked
theorem rawFrame00Block3379_size_checked : (rawFrame00Block3379.size==256)=true := by decide +kernel
theorem rawFrame00Block3379_boundary_checked : decide (rawFrame00Block3378[rawFrame00Block3378.size-1]!.singletonWord < rawFrame00Block3379[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3379_checked

theorem rawFrame00Block3380_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3380=true := by decide +kernel
theorem rawFrame00Block3380_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3380=true := adjacent_block_sound 0 (by decide) rawFrame00Block3380 rawFrame00Block3380_adjacent_checked
theorem rawFrame00Block3380_size_checked : (rawFrame00Block3380.size==256)=true := by decide +kernel
theorem rawFrame00Block3380_boundary_checked : decide (rawFrame00Block3379[rawFrame00Block3379.size-1]!.singletonWord < rawFrame00Block3380[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3380_checked

theorem rawFrame00Block3381_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3381=true := by decide +kernel
theorem rawFrame00Block3381_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3381=true := adjacent_block_sound 0 (by decide) rawFrame00Block3381 rawFrame00Block3381_adjacent_checked
theorem rawFrame00Block3381_size_checked : (rawFrame00Block3381.size==256)=true := by decide +kernel
theorem rawFrame00Block3381_boundary_checked : decide (rawFrame00Block3380[rawFrame00Block3380.size-1]!.singletonWord < rawFrame00Block3381[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3381_checked

theorem rawFrame00Block3382_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3382=true := by decide +kernel
theorem rawFrame00Block3382_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3382=true := adjacent_block_sound 0 (by decide) rawFrame00Block3382 rawFrame00Block3382_adjacent_checked
theorem rawFrame00Block3382_size_checked : (rawFrame00Block3382.size==256)=true := by decide +kernel
theorem rawFrame00Block3382_boundary_checked : decide (rawFrame00Block3381[rawFrame00Block3381.size-1]!.singletonWord < rawFrame00Block3382[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3382_checked

theorem rawFrame00Block3383_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3383=true := by decide +kernel
theorem rawFrame00Block3383_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3383=true := adjacent_block_sound 0 (by decide) rawFrame00Block3383 rawFrame00Block3383_adjacent_checked
theorem rawFrame00Block3383_size_checked : (rawFrame00Block3383.size==256)=true := by decide +kernel
theorem rawFrame00Block3383_boundary_checked : decide (rawFrame00Block3382[rawFrame00Block3382.size-1]!.singletonWord < rawFrame00Block3383[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3383_checked

theorem rawFrame00Block3384_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3384=true := by decide +kernel
theorem rawFrame00Block3384_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3384=true := adjacent_block_sound 0 (by decide) rawFrame00Block3384 rawFrame00Block3384_adjacent_checked
theorem rawFrame00Block3384_size_checked : (rawFrame00Block3384.size==256)=true := by decide +kernel
theorem rawFrame00Block3384_boundary_checked : decide (rawFrame00Block3383[rawFrame00Block3383.size-1]!.singletonWord < rawFrame00Block3384[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3384_checked

theorem rawFrame00Block3385_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3385=true := by decide +kernel
theorem rawFrame00Block3385_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3385=true := adjacent_block_sound 0 (by decide) rawFrame00Block3385 rawFrame00Block3385_adjacent_checked
theorem rawFrame00Block3385_size_checked : (rawFrame00Block3385.size==256)=true := by decide +kernel
theorem rawFrame00Block3385_boundary_checked : decide (rawFrame00Block3384[rawFrame00Block3384.size-1]!.singletonWord < rawFrame00Block3385[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3385_checked

theorem rawFrame00Block3386_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3386=true := by decide +kernel
theorem rawFrame00Block3386_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3386=true := adjacent_block_sound 0 (by decide) rawFrame00Block3386 rawFrame00Block3386_adjacent_checked
theorem rawFrame00Block3386_size_checked : (rawFrame00Block3386.size==256)=true := by decide +kernel
theorem rawFrame00Block3386_boundary_checked : decide (rawFrame00Block3385[rawFrame00Block3385.size-1]!.singletonWord < rawFrame00Block3386[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3386_checked

theorem rawFrame00Block3387_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3387=true := by decide +kernel
theorem rawFrame00Block3387_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3387=true := adjacent_block_sound 0 (by decide) rawFrame00Block3387 rawFrame00Block3387_adjacent_checked
theorem rawFrame00Block3387_size_checked : (rawFrame00Block3387.size==256)=true := by decide +kernel
theorem rawFrame00Block3387_boundary_checked : decide (rawFrame00Block3386[rawFrame00Block3386.size-1]!.singletonWord < rawFrame00Block3387[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3387_checked

theorem rawFrame00Block3388_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3388=true := by decide +kernel
theorem rawFrame00Block3388_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3388=true := adjacent_block_sound 0 (by decide) rawFrame00Block3388 rawFrame00Block3388_adjacent_checked
theorem rawFrame00Block3388_size_checked : (rawFrame00Block3388.size==256)=true := by decide +kernel
theorem rawFrame00Block3388_boundary_checked : decide (rawFrame00Block3387[rawFrame00Block3387.size-1]!.singletonWord < rawFrame00Block3388[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3388_checked

theorem rawFrame00Block3389_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3389=true := by decide +kernel
theorem rawFrame00Block3389_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3389=true := adjacent_block_sound 0 (by decide) rawFrame00Block3389 rawFrame00Block3389_adjacent_checked
theorem rawFrame00Block3389_size_checked : (rawFrame00Block3389.size==256)=true := by decide +kernel
theorem rawFrame00Block3389_boundary_checked : decide (rawFrame00Block3388[rawFrame00Block3388.size-1]!.singletonWord < rawFrame00Block3389[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3389_checked

theorem rawFrame00Block3390_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3390=true := by decide +kernel
theorem rawFrame00Block3390_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3390=true := adjacent_block_sound 0 (by decide) rawFrame00Block3390 rawFrame00Block3390_adjacent_checked
theorem rawFrame00Block3390_size_checked : (rawFrame00Block3390.size==256)=true := by decide +kernel
theorem rawFrame00Block3390_boundary_checked : decide (rawFrame00Block3389[rawFrame00Block3389.size-1]!.singletonWord < rawFrame00Block3390[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3390_checked

theorem rawFrame00Block3391_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3391=true := by decide +kernel
theorem rawFrame00Block3391_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3391=true := adjacent_block_sound 0 (by decide) rawFrame00Block3391 rawFrame00Block3391_adjacent_checked
theorem rawFrame00Block3391_size_checked : (rawFrame00Block3391.size==256)=true := by decide +kernel
theorem rawFrame00Block3391_boundary_checked : decide (rawFrame00Block3390[rawFrame00Block3390.size-1]!.singletonWord < rawFrame00Block3391[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3391_checked

end TanukiP62.RawSyndromeCover.CertificateData
