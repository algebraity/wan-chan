import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part029
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part028
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0928_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0928=true := by decide +kernel
theorem rawFrame01Block0928_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0928=true := adjacent_block_sound 1 (by decide) rawFrame01Block0928 rawFrame01Block0928_adjacent_checked
theorem rawFrame01Block0928_size_checked : (rawFrame01Block0928.size==256)=true := by decide +kernel
theorem rawFrame01Block0928_boundary_checked : decide (rawFrame01Block0927[rawFrame01Block0927.size-1]!.singletonWord < rawFrame01Block0928[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0928_checked

theorem rawFrame01Block0929_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0929=true := by decide +kernel
theorem rawFrame01Block0929_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0929=true := adjacent_block_sound 1 (by decide) rawFrame01Block0929 rawFrame01Block0929_adjacent_checked
theorem rawFrame01Block0929_size_checked : (rawFrame01Block0929.size==256)=true := by decide +kernel
theorem rawFrame01Block0929_boundary_checked : decide (rawFrame01Block0928[rawFrame01Block0928.size-1]!.singletonWord < rawFrame01Block0929[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0929_checked

theorem rawFrame01Block0930_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0930=true := by decide +kernel
theorem rawFrame01Block0930_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0930=true := adjacent_block_sound 1 (by decide) rawFrame01Block0930 rawFrame01Block0930_adjacent_checked
theorem rawFrame01Block0930_size_checked : (rawFrame01Block0930.size==256)=true := by decide +kernel
theorem rawFrame01Block0930_boundary_checked : decide (rawFrame01Block0929[rawFrame01Block0929.size-1]!.singletonWord < rawFrame01Block0930[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0930_checked

theorem rawFrame01Block0931_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0931=true := by decide +kernel
theorem rawFrame01Block0931_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0931=true := adjacent_block_sound 1 (by decide) rawFrame01Block0931 rawFrame01Block0931_adjacent_checked
theorem rawFrame01Block0931_size_checked : (rawFrame01Block0931.size==256)=true := by decide +kernel
theorem rawFrame01Block0931_boundary_checked : decide (rawFrame01Block0930[rawFrame01Block0930.size-1]!.singletonWord < rawFrame01Block0931[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0931_checked

theorem rawFrame01Block0932_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0932=true := by decide +kernel
theorem rawFrame01Block0932_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0932=true := adjacent_block_sound 1 (by decide) rawFrame01Block0932 rawFrame01Block0932_adjacent_checked
theorem rawFrame01Block0932_size_checked : (rawFrame01Block0932.size==256)=true := by decide +kernel
theorem rawFrame01Block0932_boundary_checked : decide (rawFrame01Block0931[rawFrame01Block0931.size-1]!.singletonWord < rawFrame01Block0932[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0932_checked

theorem rawFrame01Block0933_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0933=true := by decide +kernel
theorem rawFrame01Block0933_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0933=true := adjacent_block_sound 1 (by decide) rawFrame01Block0933 rawFrame01Block0933_adjacent_checked
theorem rawFrame01Block0933_size_checked : (rawFrame01Block0933.size==256)=true := by decide +kernel
theorem rawFrame01Block0933_boundary_checked : decide (rawFrame01Block0932[rawFrame01Block0932.size-1]!.singletonWord < rawFrame01Block0933[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0933_checked

theorem rawFrame01Block0934_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0934=true := by decide +kernel
theorem rawFrame01Block0934_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0934=true := adjacent_block_sound 1 (by decide) rawFrame01Block0934 rawFrame01Block0934_adjacent_checked
theorem rawFrame01Block0934_size_checked : (rawFrame01Block0934.size==256)=true := by decide +kernel
theorem rawFrame01Block0934_boundary_checked : decide (rawFrame01Block0933[rawFrame01Block0933.size-1]!.singletonWord < rawFrame01Block0934[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0934_checked

theorem rawFrame01Block0935_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0935=true := by decide +kernel
theorem rawFrame01Block0935_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0935=true := adjacent_block_sound 1 (by decide) rawFrame01Block0935 rawFrame01Block0935_adjacent_checked
theorem rawFrame01Block0935_size_checked : (rawFrame01Block0935.size==256)=true := by decide +kernel
theorem rawFrame01Block0935_boundary_checked : decide (rawFrame01Block0934[rawFrame01Block0934.size-1]!.singletonWord < rawFrame01Block0935[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0935_checked

theorem rawFrame01Block0936_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0936=true := by decide +kernel
theorem rawFrame01Block0936_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0936=true := adjacent_block_sound 1 (by decide) rawFrame01Block0936 rawFrame01Block0936_adjacent_checked
theorem rawFrame01Block0936_size_checked : (rawFrame01Block0936.size==256)=true := by decide +kernel
theorem rawFrame01Block0936_boundary_checked : decide (rawFrame01Block0935[rawFrame01Block0935.size-1]!.singletonWord < rawFrame01Block0936[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0936_checked

theorem rawFrame01Block0937_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0937=true := by decide +kernel
theorem rawFrame01Block0937_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0937=true := adjacent_block_sound 1 (by decide) rawFrame01Block0937 rawFrame01Block0937_adjacent_checked
theorem rawFrame01Block0937_size_checked : (rawFrame01Block0937.size==256)=true := by decide +kernel
theorem rawFrame01Block0937_boundary_checked : decide (rawFrame01Block0936[rawFrame01Block0936.size-1]!.singletonWord < rawFrame01Block0937[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0937_checked

theorem rawFrame01Block0938_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0938=true := by decide +kernel
theorem rawFrame01Block0938_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0938=true := adjacent_block_sound 1 (by decide) rawFrame01Block0938 rawFrame01Block0938_adjacent_checked
theorem rawFrame01Block0938_size_checked : (rawFrame01Block0938.size==256)=true := by decide +kernel
theorem rawFrame01Block0938_boundary_checked : decide (rawFrame01Block0937[rawFrame01Block0937.size-1]!.singletonWord < rawFrame01Block0938[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0938_checked

theorem rawFrame01Block0939_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0939=true := by decide +kernel
theorem rawFrame01Block0939_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0939=true := adjacent_block_sound 1 (by decide) rawFrame01Block0939 rawFrame01Block0939_adjacent_checked
theorem rawFrame01Block0939_size_checked : (rawFrame01Block0939.size==256)=true := by decide +kernel
theorem rawFrame01Block0939_boundary_checked : decide (rawFrame01Block0938[rawFrame01Block0938.size-1]!.singletonWord < rawFrame01Block0939[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0939_checked

theorem rawFrame01Block0940_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0940=true := by decide +kernel
theorem rawFrame01Block0940_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0940=true := adjacent_block_sound 1 (by decide) rawFrame01Block0940 rawFrame01Block0940_adjacent_checked
theorem rawFrame01Block0940_size_checked : (rawFrame01Block0940.size==256)=true := by decide +kernel
theorem rawFrame01Block0940_boundary_checked : decide (rawFrame01Block0939[rawFrame01Block0939.size-1]!.singletonWord < rawFrame01Block0940[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0940_checked

theorem rawFrame01Block0941_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0941=true := by decide +kernel
theorem rawFrame01Block0941_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0941=true := adjacent_block_sound 1 (by decide) rawFrame01Block0941 rawFrame01Block0941_adjacent_checked
theorem rawFrame01Block0941_size_checked : (rawFrame01Block0941.size==256)=true := by decide +kernel
theorem rawFrame01Block0941_boundary_checked : decide (rawFrame01Block0940[rawFrame01Block0940.size-1]!.singletonWord < rawFrame01Block0941[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0941_checked

theorem rawFrame01Block0942_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0942=true := by decide +kernel
theorem rawFrame01Block0942_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0942=true := adjacent_block_sound 1 (by decide) rawFrame01Block0942 rawFrame01Block0942_adjacent_checked
theorem rawFrame01Block0942_size_checked : (rawFrame01Block0942.size==256)=true := by decide +kernel
theorem rawFrame01Block0942_boundary_checked : decide (rawFrame01Block0941[rawFrame01Block0941.size-1]!.singletonWord < rawFrame01Block0942[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0942_checked

theorem rawFrame01Block0943_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0943=true := by decide +kernel
theorem rawFrame01Block0943_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0943=true := adjacent_block_sound 1 (by decide) rawFrame01Block0943 rawFrame01Block0943_adjacent_checked
theorem rawFrame01Block0943_size_checked : (rawFrame01Block0943.size==256)=true := by decide +kernel
theorem rawFrame01Block0943_boundary_checked : decide (rawFrame01Block0942[rawFrame01Block0942.size-1]!.singletonWord < rawFrame01Block0943[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0943_checked

theorem rawFrame01Block0944_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0944=true := by decide +kernel
theorem rawFrame01Block0944_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0944=true := adjacent_block_sound 1 (by decide) rawFrame01Block0944 rawFrame01Block0944_adjacent_checked
theorem rawFrame01Block0944_size_checked : (rawFrame01Block0944.size==256)=true := by decide +kernel
theorem rawFrame01Block0944_boundary_checked : decide (rawFrame01Block0943[rawFrame01Block0943.size-1]!.singletonWord < rawFrame01Block0944[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0944_checked

theorem rawFrame01Block0945_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0945=true := by decide +kernel
theorem rawFrame01Block0945_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0945=true := adjacent_block_sound 1 (by decide) rawFrame01Block0945 rawFrame01Block0945_adjacent_checked
theorem rawFrame01Block0945_size_checked : (rawFrame01Block0945.size==256)=true := by decide +kernel
theorem rawFrame01Block0945_boundary_checked : decide (rawFrame01Block0944[rawFrame01Block0944.size-1]!.singletonWord < rawFrame01Block0945[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0945_checked

theorem rawFrame01Block0946_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0946=true := by decide +kernel
theorem rawFrame01Block0946_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0946=true := adjacent_block_sound 1 (by decide) rawFrame01Block0946 rawFrame01Block0946_adjacent_checked
theorem rawFrame01Block0946_size_checked : (rawFrame01Block0946.size==256)=true := by decide +kernel
theorem rawFrame01Block0946_boundary_checked : decide (rawFrame01Block0945[rawFrame01Block0945.size-1]!.singletonWord < rawFrame01Block0946[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0946_checked

theorem rawFrame01Block0947_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0947=true := by decide +kernel
theorem rawFrame01Block0947_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0947=true := adjacent_block_sound 1 (by decide) rawFrame01Block0947 rawFrame01Block0947_adjacent_checked
theorem rawFrame01Block0947_size_checked : (rawFrame01Block0947.size==256)=true := by decide +kernel
theorem rawFrame01Block0947_boundary_checked : decide (rawFrame01Block0946[rawFrame01Block0946.size-1]!.singletonWord < rawFrame01Block0947[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0947_checked

theorem rawFrame01Block0948_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0948=true := by decide +kernel
theorem rawFrame01Block0948_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0948=true := adjacent_block_sound 1 (by decide) rawFrame01Block0948 rawFrame01Block0948_adjacent_checked
theorem rawFrame01Block0948_size_checked : (rawFrame01Block0948.size==256)=true := by decide +kernel
theorem rawFrame01Block0948_boundary_checked : decide (rawFrame01Block0947[rawFrame01Block0947.size-1]!.singletonWord < rawFrame01Block0948[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0948_checked

theorem rawFrame01Block0949_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0949=true := by decide +kernel
theorem rawFrame01Block0949_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0949=true := adjacent_block_sound 1 (by decide) rawFrame01Block0949 rawFrame01Block0949_adjacent_checked
theorem rawFrame01Block0949_size_checked : (rawFrame01Block0949.size==256)=true := by decide +kernel
theorem rawFrame01Block0949_boundary_checked : decide (rawFrame01Block0948[rawFrame01Block0948.size-1]!.singletonWord < rawFrame01Block0949[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0949_checked

theorem rawFrame01Block0950_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0950=true := by decide +kernel
theorem rawFrame01Block0950_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0950=true := adjacent_block_sound 1 (by decide) rawFrame01Block0950 rawFrame01Block0950_adjacent_checked
theorem rawFrame01Block0950_size_checked : (rawFrame01Block0950.size==256)=true := by decide +kernel
theorem rawFrame01Block0950_boundary_checked : decide (rawFrame01Block0949[rawFrame01Block0949.size-1]!.singletonWord < rawFrame01Block0950[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0950_checked

theorem rawFrame01Block0951_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0951=true := by decide +kernel
theorem rawFrame01Block0951_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0951=true := adjacent_block_sound 1 (by decide) rawFrame01Block0951 rawFrame01Block0951_adjacent_checked
theorem rawFrame01Block0951_size_checked : (rawFrame01Block0951.size==256)=true := by decide +kernel
theorem rawFrame01Block0951_boundary_checked : decide (rawFrame01Block0950[rawFrame01Block0950.size-1]!.singletonWord < rawFrame01Block0951[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0951_checked

theorem rawFrame01Block0952_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0952=true := by decide +kernel
theorem rawFrame01Block0952_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0952=true := adjacent_block_sound 1 (by decide) rawFrame01Block0952 rawFrame01Block0952_adjacent_checked
theorem rawFrame01Block0952_size_checked : (rawFrame01Block0952.size==256)=true := by decide +kernel
theorem rawFrame01Block0952_boundary_checked : decide (rawFrame01Block0951[rawFrame01Block0951.size-1]!.singletonWord < rawFrame01Block0952[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0952_checked

theorem rawFrame01Block0953_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0953=true := by decide +kernel
theorem rawFrame01Block0953_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0953=true := adjacent_block_sound 1 (by decide) rawFrame01Block0953 rawFrame01Block0953_adjacent_checked
theorem rawFrame01Block0953_size_checked : (rawFrame01Block0953.size==256)=true := by decide +kernel
theorem rawFrame01Block0953_boundary_checked : decide (rawFrame01Block0952[rawFrame01Block0952.size-1]!.singletonWord < rawFrame01Block0953[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0953_checked

theorem rawFrame01Block0954_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0954=true := by decide +kernel
theorem rawFrame01Block0954_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0954=true := adjacent_block_sound 1 (by decide) rawFrame01Block0954 rawFrame01Block0954_adjacent_checked
theorem rawFrame01Block0954_size_checked : (rawFrame01Block0954.size==256)=true := by decide +kernel
theorem rawFrame01Block0954_boundary_checked : decide (rawFrame01Block0953[rawFrame01Block0953.size-1]!.singletonWord < rawFrame01Block0954[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0954_checked

theorem rawFrame01Block0955_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0955=true := by decide +kernel
theorem rawFrame01Block0955_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0955=true := adjacent_block_sound 1 (by decide) rawFrame01Block0955 rawFrame01Block0955_adjacent_checked
theorem rawFrame01Block0955_size_checked : (rawFrame01Block0955.size==256)=true := by decide +kernel
theorem rawFrame01Block0955_boundary_checked : decide (rawFrame01Block0954[rawFrame01Block0954.size-1]!.singletonWord < rawFrame01Block0955[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0955_checked

theorem rawFrame01Block0956_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0956=true := by decide +kernel
theorem rawFrame01Block0956_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0956=true := adjacent_block_sound 1 (by decide) rawFrame01Block0956 rawFrame01Block0956_adjacent_checked
theorem rawFrame01Block0956_size_checked : (rawFrame01Block0956.size==256)=true := by decide +kernel
theorem rawFrame01Block0956_boundary_checked : decide (rawFrame01Block0955[rawFrame01Block0955.size-1]!.singletonWord < rawFrame01Block0956[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0956_checked

theorem rawFrame01Block0957_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0957=true := by decide +kernel
theorem rawFrame01Block0957_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0957=true := adjacent_block_sound 1 (by decide) rawFrame01Block0957 rawFrame01Block0957_adjacent_checked
theorem rawFrame01Block0957_size_checked : (rawFrame01Block0957.size==256)=true := by decide +kernel
theorem rawFrame01Block0957_boundary_checked : decide (rawFrame01Block0956[rawFrame01Block0956.size-1]!.singletonWord < rawFrame01Block0957[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0957_checked

theorem rawFrame01Block0958_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0958=true := by decide +kernel
theorem rawFrame01Block0958_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0958=true := adjacent_block_sound 1 (by decide) rawFrame01Block0958 rawFrame01Block0958_adjacent_checked
theorem rawFrame01Block0958_size_checked : (rawFrame01Block0958.size==256)=true := by decide +kernel
theorem rawFrame01Block0958_boundary_checked : decide (rawFrame01Block0957[rawFrame01Block0957.size-1]!.singletonWord < rawFrame01Block0958[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0958_checked

theorem rawFrame01Block0959_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0959=true := by decide +kernel
theorem rawFrame01Block0959_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0959=true := adjacent_block_sound 1 (by decide) rawFrame01Block0959 rawFrame01Block0959_adjacent_checked
theorem rawFrame01Block0959_size_checked : (rawFrame01Block0959.size==256)=true := by decide +kernel
theorem rawFrame01Block0959_boundary_checked : decide (rawFrame01Block0958[rawFrame01Block0958.size-1]!.singletonWord < rawFrame01Block0959[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0959_checked

end TanukiP62.RawSyndromeCover.CertificateData
