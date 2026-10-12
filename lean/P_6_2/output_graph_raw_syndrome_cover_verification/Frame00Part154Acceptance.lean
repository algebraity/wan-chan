import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part154
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part153
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4928_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4928=true := by decide +kernel
theorem rawFrame00Block4928_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4928=true := adjacent_block_sound 0 (by decide) rawFrame00Block4928 rawFrame00Block4928_adjacent_checked
theorem rawFrame00Block4928_size_checked : (rawFrame00Block4928.size==256)=true := by decide +kernel
theorem rawFrame00Block4928_boundary_checked : decide (rawFrame00Block4927[rawFrame00Block4927.size-1]!.singletonWord < rawFrame00Block4928[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4928_checked

theorem rawFrame00Block4929_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4929=true := by decide +kernel
theorem rawFrame00Block4929_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4929=true := adjacent_block_sound 0 (by decide) rawFrame00Block4929 rawFrame00Block4929_adjacent_checked
theorem rawFrame00Block4929_size_checked : (rawFrame00Block4929.size==256)=true := by decide +kernel
theorem rawFrame00Block4929_boundary_checked : decide (rawFrame00Block4928[rawFrame00Block4928.size-1]!.singletonWord < rawFrame00Block4929[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4929_checked

theorem rawFrame00Block4930_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4930=true := by decide +kernel
theorem rawFrame00Block4930_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4930=true := adjacent_block_sound 0 (by decide) rawFrame00Block4930 rawFrame00Block4930_adjacent_checked
theorem rawFrame00Block4930_size_checked : (rawFrame00Block4930.size==256)=true := by decide +kernel
theorem rawFrame00Block4930_boundary_checked : decide (rawFrame00Block4929[rawFrame00Block4929.size-1]!.singletonWord < rawFrame00Block4930[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4930_checked

theorem rawFrame00Block4931_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4931=true := by decide +kernel
theorem rawFrame00Block4931_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4931=true := adjacent_block_sound 0 (by decide) rawFrame00Block4931 rawFrame00Block4931_adjacent_checked
theorem rawFrame00Block4931_size_checked : (rawFrame00Block4931.size==256)=true := by decide +kernel
theorem rawFrame00Block4931_boundary_checked : decide (rawFrame00Block4930[rawFrame00Block4930.size-1]!.singletonWord < rawFrame00Block4931[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4931_checked

theorem rawFrame00Block4932_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4932=true := by decide +kernel
theorem rawFrame00Block4932_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4932=true := adjacent_block_sound 0 (by decide) rawFrame00Block4932 rawFrame00Block4932_adjacent_checked
theorem rawFrame00Block4932_size_checked : (rawFrame00Block4932.size==256)=true := by decide +kernel
theorem rawFrame00Block4932_boundary_checked : decide (rawFrame00Block4931[rawFrame00Block4931.size-1]!.singletonWord < rawFrame00Block4932[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4932_checked

theorem rawFrame00Block4933_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4933=true := by decide +kernel
theorem rawFrame00Block4933_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4933=true := adjacent_block_sound 0 (by decide) rawFrame00Block4933 rawFrame00Block4933_adjacent_checked
theorem rawFrame00Block4933_size_checked : (rawFrame00Block4933.size==256)=true := by decide +kernel
theorem rawFrame00Block4933_boundary_checked : decide (rawFrame00Block4932[rawFrame00Block4932.size-1]!.singletonWord < rawFrame00Block4933[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4933_checked

theorem rawFrame00Block4934_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4934=true := by decide +kernel
theorem rawFrame00Block4934_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4934=true := adjacent_block_sound 0 (by decide) rawFrame00Block4934 rawFrame00Block4934_adjacent_checked
theorem rawFrame00Block4934_size_checked : (rawFrame00Block4934.size==256)=true := by decide +kernel
theorem rawFrame00Block4934_boundary_checked : decide (rawFrame00Block4933[rawFrame00Block4933.size-1]!.singletonWord < rawFrame00Block4934[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4934_checked

theorem rawFrame00Block4935_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4935=true := by decide +kernel
theorem rawFrame00Block4935_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4935=true := adjacent_block_sound 0 (by decide) rawFrame00Block4935 rawFrame00Block4935_adjacent_checked
theorem rawFrame00Block4935_size_checked : (rawFrame00Block4935.size==256)=true := by decide +kernel
theorem rawFrame00Block4935_boundary_checked : decide (rawFrame00Block4934[rawFrame00Block4934.size-1]!.singletonWord < rawFrame00Block4935[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4935_checked

theorem rawFrame00Block4936_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4936=true := by decide +kernel
theorem rawFrame00Block4936_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4936=true := adjacent_block_sound 0 (by decide) rawFrame00Block4936 rawFrame00Block4936_adjacent_checked
theorem rawFrame00Block4936_size_checked : (rawFrame00Block4936.size==256)=true := by decide +kernel
theorem rawFrame00Block4936_boundary_checked : decide (rawFrame00Block4935[rawFrame00Block4935.size-1]!.singletonWord < rawFrame00Block4936[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4936_checked

theorem rawFrame00Block4937_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4937=true := by decide +kernel
theorem rawFrame00Block4937_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4937=true := adjacent_block_sound 0 (by decide) rawFrame00Block4937 rawFrame00Block4937_adjacent_checked
theorem rawFrame00Block4937_size_checked : (rawFrame00Block4937.size==256)=true := by decide +kernel
theorem rawFrame00Block4937_boundary_checked : decide (rawFrame00Block4936[rawFrame00Block4936.size-1]!.singletonWord < rawFrame00Block4937[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4937_checked

theorem rawFrame00Block4938_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4938=true := by decide +kernel
theorem rawFrame00Block4938_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4938=true := adjacent_block_sound 0 (by decide) rawFrame00Block4938 rawFrame00Block4938_adjacent_checked
theorem rawFrame00Block4938_size_checked : (rawFrame00Block4938.size==256)=true := by decide +kernel
theorem rawFrame00Block4938_boundary_checked : decide (rawFrame00Block4937[rawFrame00Block4937.size-1]!.singletonWord < rawFrame00Block4938[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4938_checked

theorem rawFrame00Block4939_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4939=true := by decide +kernel
theorem rawFrame00Block4939_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4939=true := adjacent_block_sound 0 (by decide) rawFrame00Block4939 rawFrame00Block4939_adjacent_checked
theorem rawFrame00Block4939_size_checked : (rawFrame00Block4939.size==256)=true := by decide +kernel
theorem rawFrame00Block4939_boundary_checked : decide (rawFrame00Block4938[rawFrame00Block4938.size-1]!.singletonWord < rawFrame00Block4939[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4939_checked

theorem rawFrame00Block4940_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4940=true := by decide +kernel
theorem rawFrame00Block4940_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4940=true := adjacent_block_sound 0 (by decide) rawFrame00Block4940 rawFrame00Block4940_adjacent_checked
theorem rawFrame00Block4940_size_checked : (rawFrame00Block4940.size==256)=true := by decide +kernel
theorem rawFrame00Block4940_boundary_checked : decide (rawFrame00Block4939[rawFrame00Block4939.size-1]!.singletonWord < rawFrame00Block4940[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4940_checked

theorem rawFrame00Block4941_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4941=true := by decide +kernel
theorem rawFrame00Block4941_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4941=true := adjacent_block_sound 0 (by decide) rawFrame00Block4941 rawFrame00Block4941_adjacent_checked
theorem rawFrame00Block4941_size_checked : (rawFrame00Block4941.size==256)=true := by decide +kernel
theorem rawFrame00Block4941_boundary_checked : decide (rawFrame00Block4940[rawFrame00Block4940.size-1]!.singletonWord < rawFrame00Block4941[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4941_checked

theorem rawFrame00Block4942_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4942=true := by decide +kernel
theorem rawFrame00Block4942_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4942=true := adjacent_block_sound 0 (by decide) rawFrame00Block4942 rawFrame00Block4942_adjacent_checked
theorem rawFrame00Block4942_size_checked : (rawFrame00Block4942.size==256)=true := by decide +kernel
theorem rawFrame00Block4942_boundary_checked : decide (rawFrame00Block4941[rawFrame00Block4941.size-1]!.singletonWord < rawFrame00Block4942[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4942_checked

theorem rawFrame00Block4943_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4943=true := by decide +kernel
theorem rawFrame00Block4943_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4943=true := adjacent_block_sound 0 (by decide) rawFrame00Block4943 rawFrame00Block4943_adjacent_checked
theorem rawFrame00Block4943_size_checked : (rawFrame00Block4943.size==256)=true := by decide +kernel
theorem rawFrame00Block4943_boundary_checked : decide (rawFrame00Block4942[rawFrame00Block4942.size-1]!.singletonWord < rawFrame00Block4943[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4943_checked

theorem rawFrame00Block4944_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4944=true := by decide +kernel
theorem rawFrame00Block4944_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4944=true := adjacent_block_sound 0 (by decide) rawFrame00Block4944 rawFrame00Block4944_adjacent_checked
theorem rawFrame00Block4944_size_checked : (rawFrame00Block4944.size==256)=true := by decide +kernel
theorem rawFrame00Block4944_boundary_checked : decide (rawFrame00Block4943[rawFrame00Block4943.size-1]!.singletonWord < rawFrame00Block4944[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4944_checked

theorem rawFrame00Block4945_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4945=true := by decide +kernel
theorem rawFrame00Block4945_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4945=true := adjacent_block_sound 0 (by decide) rawFrame00Block4945 rawFrame00Block4945_adjacent_checked
theorem rawFrame00Block4945_size_checked : (rawFrame00Block4945.size==256)=true := by decide +kernel
theorem rawFrame00Block4945_boundary_checked : decide (rawFrame00Block4944[rawFrame00Block4944.size-1]!.singletonWord < rawFrame00Block4945[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4945_checked

theorem rawFrame00Block4946_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4946=true := by decide +kernel
theorem rawFrame00Block4946_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4946=true := adjacent_block_sound 0 (by decide) rawFrame00Block4946 rawFrame00Block4946_adjacent_checked
theorem rawFrame00Block4946_size_checked : (rawFrame00Block4946.size==256)=true := by decide +kernel
theorem rawFrame00Block4946_boundary_checked : decide (rawFrame00Block4945[rawFrame00Block4945.size-1]!.singletonWord < rawFrame00Block4946[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4946_checked

theorem rawFrame00Block4947_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4947=true := by decide +kernel
theorem rawFrame00Block4947_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4947=true := adjacent_block_sound 0 (by decide) rawFrame00Block4947 rawFrame00Block4947_adjacent_checked
theorem rawFrame00Block4947_size_checked : (rawFrame00Block4947.size==256)=true := by decide +kernel
theorem rawFrame00Block4947_boundary_checked : decide (rawFrame00Block4946[rawFrame00Block4946.size-1]!.singletonWord < rawFrame00Block4947[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4947_checked

theorem rawFrame00Block4948_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4948=true := by decide +kernel
theorem rawFrame00Block4948_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4948=true := adjacent_block_sound 0 (by decide) rawFrame00Block4948 rawFrame00Block4948_adjacent_checked
theorem rawFrame00Block4948_size_checked : (rawFrame00Block4948.size==256)=true := by decide +kernel
theorem rawFrame00Block4948_boundary_checked : decide (rawFrame00Block4947[rawFrame00Block4947.size-1]!.singletonWord < rawFrame00Block4948[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4948_checked

theorem rawFrame00Block4949_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4949=true := by decide +kernel
theorem rawFrame00Block4949_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4949=true := adjacent_block_sound 0 (by decide) rawFrame00Block4949 rawFrame00Block4949_adjacent_checked
theorem rawFrame00Block4949_size_checked : (rawFrame00Block4949.size==256)=true := by decide +kernel
theorem rawFrame00Block4949_boundary_checked : decide (rawFrame00Block4948[rawFrame00Block4948.size-1]!.singletonWord < rawFrame00Block4949[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4949_checked

theorem rawFrame00Block4950_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4950=true := by decide +kernel
theorem rawFrame00Block4950_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4950=true := adjacent_block_sound 0 (by decide) rawFrame00Block4950 rawFrame00Block4950_adjacent_checked
theorem rawFrame00Block4950_size_checked : (rawFrame00Block4950.size==256)=true := by decide +kernel
theorem rawFrame00Block4950_boundary_checked : decide (rawFrame00Block4949[rawFrame00Block4949.size-1]!.singletonWord < rawFrame00Block4950[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4950_checked

theorem rawFrame00Block4951_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4951=true := by decide +kernel
theorem rawFrame00Block4951_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4951=true := adjacent_block_sound 0 (by decide) rawFrame00Block4951 rawFrame00Block4951_adjacent_checked
theorem rawFrame00Block4951_size_checked : (rawFrame00Block4951.size==256)=true := by decide +kernel
theorem rawFrame00Block4951_boundary_checked : decide (rawFrame00Block4950[rawFrame00Block4950.size-1]!.singletonWord < rawFrame00Block4951[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4951_checked

theorem rawFrame00Block4952_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4952=true := by decide +kernel
theorem rawFrame00Block4952_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4952=true := adjacent_block_sound 0 (by decide) rawFrame00Block4952 rawFrame00Block4952_adjacent_checked
theorem rawFrame00Block4952_size_checked : (rawFrame00Block4952.size==256)=true := by decide +kernel
theorem rawFrame00Block4952_boundary_checked : decide (rawFrame00Block4951[rawFrame00Block4951.size-1]!.singletonWord < rawFrame00Block4952[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4952_checked

theorem rawFrame00Block4953_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4953=true := by decide +kernel
theorem rawFrame00Block4953_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4953=true := adjacent_block_sound 0 (by decide) rawFrame00Block4953 rawFrame00Block4953_adjacent_checked
theorem rawFrame00Block4953_size_checked : (rawFrame00Block4953.size==256)=true := by decide +kernel
theorem rawFrame00Block4953_boundary_checked : decide (rawFrame00Block4952[rawFrame00Block4952.size-1]!.singletonWord < rawFrame00Block4953[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4953_checked

theorem rawFrame00Block4954_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4954=true := by decide +kernel
theorem rawFrame00Block4954_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4954=true := adjacent_block_sound 0 (by decide) rawFrame00Block4954 rawFrame00Block4954_adjacent_checked
theorem rawFrame00Block4954_size_checked : (rawFrame00Block4954.size==256)=true := by decide +kernel
theorem rawFrame00Block4954_boundary_checked : decide (rawFrame00Block4953[rawFrame00Block4953.size-1]!.singletonWord < rawFrame00Block4954[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4954_checked

theorem rawFrame00Block4955_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4955=true := by decide +kernel
theorem rawFrame00Block4955_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4955=true := adjacent_block_sound 0 (by decide) rawFrame00Block4955 rawFrame00Block4955_adjacent_checked
theorem rawFrame00Block4955_size_checked : (rawFrame00Block4955.size==256)=true := by decide +kernel
theorem rawFrame00Block4955_boundary_checked : decide (rawFrame00Block4954[rawFrame00Block4954.size-1]!.singletonWord < rawFrame00Block4955[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4955_checked

theorem rawFrame00Block4956_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4956=true := by decide +kernel
theorem rawFrame00Block4956_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4956=true := adjacent_block_sound 0 (by decide) rawFrame00Block4956 rawFrame00Block4956_adjacent_checked
theorem rawFrame00Block4956_size_checked : (rawFrame00Block4956.size==256)=true := by decide +kernel
theorem rawFrame00Block4956_boundary_checked : decide (rawFrame00Block4955[rawFrame00Block4955.size-1]!.singletonWord < rawFrame00Block4956[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4956_checked

theorem rawFrame00Block4957_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4957=true := by decide +kernel
theorem rawFrame00Block4957_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4957=true := adjacent_block_sound 0 (by decide) rawFrame00Block4957 rawFrame00Block4957_adjacent_checked
theorem rawFrame00Block4957_size_checked : (rawFrame00Block4957.size==256)=true := by decide +kernel
theorem rawFrame00Block4957_boundary_checked : decide (rawFrame00Block4956[rawFrame00Block4956.size-1]!.singletonWord < rawFrame00Block4957[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4957_checked

theorem rawFrame00Block4958_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4958=true := by decide +kernel
theorem rawFrame00Block4958_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4958=true := adjacent_block_sound 0 (by decide) rawFrame00Block4958 rawFrame00Block4958_adjacent_checked
theorem rawFrame00Block4958_size_checked : (rawFrame00Block4958.size==256)=true := by decide +kernel
theorem rawFrame00Block4958_boundary_checked : decide (rawFrame00Block4957[rawFrame00Block4957.size-1]!.singletonWord < rawFrame00Block4958[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4958_checked

theorem rawFrame00Block4959_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4959=true := by decide +kernel
theorem rawFrame00Block4959_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4959=true := adjacent_block_sound 0 (by decide) rawFrame00Block4959 rawFrame00Block4959_adjacent_checked
theorem rawFrame00Block4959_size_checked : (rawFrame00Block4959.size==256)=true := by decide +kernel
theorem rawFrame00Block4959_boundary_checked : decide (rawFrame00Block4958[rawFrame00Block4958.size-1]!.singletonWord < rawFrame00Block4959[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4959_checked

end TanukiP62.RawSyndromeCover.CertificateData
