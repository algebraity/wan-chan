import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part130
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part129
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4160_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4160=true := by decide +kernel
theorem rawFrame00Block4160_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4160=true := adjacent_block_sound 0 (by decide) rawFrame00Block4160 rawFrame00Block4160_adjacent_checked
theorem rawFrame00Block4160_size_checked : (rawFrame00Block4160.size==256)=true := by decide +kernel
theorem rawFrame00Block4160_boundary_checked : decide (rawFrame00Block4159[rawFrame00Block4159.size-1]!.singletonWord < rawFrame00Block4160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4160_checked

theorem rawFrame00Block4161_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4161=true := by decide +kernel
theorem rawFrame00Block4161_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4161=true := adjacent_block_sound 0 (by decide) rawFrame00Block4161 rawFrame00Block4161_adjacent_checked
theorem rawFrame00Block4161_size_checked : (rawFrame00Block4161.size==256)=true := by decide +kernel
theorem rawFrame00Block4161_boundary_checked : decide (rawFrame00Block4160[rawFrame00Block4160.size-1]!.singletonWord < rawFrame00Block4161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4161_checked

theorem rawFrame00Block4162_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4162=true := by decide +kernel
theorem rawFrame00Block4162_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4162=true := adjacent_block_sound 0 (by decide) rawFrame00Block4162 rawFrame00Block4162_adjacent_checked
theorem rawFrame00Block4162_size_checked : (rawFrame00Block4162.size==256)=true := by decide +kernel
theorem rawFrame00Block4162_boundary_checked : decide (rawFrame00Block4161[rawFrame00Block4161.size-1]!.singletonWord < rawFrame00Block4162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4162_checked

theorem rawFrame00Block4163_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4163=true := by decide +kernel
theorem rawFrame00Block4163_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4163=true := adjacent_block_sound 0 (by decide) rawFrame00Block4163 rawFrame00Block4163_adjacent_checked
theorem rawFrame00Block4163_size_checked : (rawFrame00Block4163.size==256)=true := by decide +kernel
theorem rawFrame00Block4163_boundary_checked : decide (rawFrame00Block4162[rawFrame00Block4162.size-1]!.singletonWord < rawFrame00Block4163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4163_checked

theorem rawFrame00Block4164_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4164=true := by decide +kernel
theorem rawFrame00Block4164_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4164=true := adjacent_block_sound 0 (by decide) rawFrame00Block4164 rawFrame00Block4164_adjacent_checked
theorem rawFrame00Block4164_size_checked : (rawFrame00Block4164.size==256)=true := by decide +kernel
theorem rawFrame00Block4164_boundary_checked : decide (rawFrame00Block4163[rawFrame00Block4163.size-1]!.singletonWord < rawFrame00Block4164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4164_checked

theorem rawFrame00Block4165_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4165=true := by decide +kernel
theorem rawFrame00Block4165_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4165=true := adjacent_block_sound 0 (by decide) rawFrame00Block4165 rawFrame00Block4165_adjacent_checked
theorem rawFrame00Block4165_size_checked : (rawFrame00Block4165.size==256)=true := by decide +kernel
theorem rawFrame00Block4165_boundary_checked : decide (rawFrame00Block4164[rawFrame00Block4164.size-1]!.singletonWord < rawFrame00Block4165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4165_checked

theorem rawFrame00Block4166_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4166=true := by decide +kernel
theorem rawFrame00Block4166_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4166=true := adjacent_block_sound 0 (by decide) rawFrame00Block4166 rawFrame00Block4166_adjacent_checked
theorem rawFrame00Block4166_size_checked : (rawFrame00Block4166.size==256)=true := by decide +kernel
theorem rawFrame00Block4166_boundary_checked : decide (rawFrame00Block4165[rawFrame00Block4165.size-1]!.singletonWord < rawFrame00Block4166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4166_checked

theorem rawFrame00Block4167_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4167=true := by decide +kernel
theorem rawFrame00Block4167_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4167=true := adjacent_block_sound 0 (by decide) rawFrame00Block4167 rawFrame00Block4167_adjacent_checked
theorem rawFrame00Block4167_size_checked : (rawFrame00Block4167.size==256)=true := by decide +kernel
theorem rawFrame00Block4167_boundary_checked : decide (rawFrame00Block4166[rawFrame00Block4166.size-1]!.singletonWord < rawFrame00Block4167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4167_checked

theorem rawFrame00Block4168_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4168=true := by decide +kernel
theorem rawFrame00Block4168_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4168=true := adjacent_block_sound 0 (by decide) rawFrame00Block4168 rawFrame00Block4168_adjacent_checked
theorem rawFrame00Block4168_size_checked : (rawFrame00Block4168.size==256)=true := by decide +kernel
theorem rawFrame00Block4168_boundary_checked : decide (rawFrame00Block4167[rawFrame00Block4167.size-1]!.singletonWord < rawFrame00Block4168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4168_checked

theorem rawFrame00Block4169_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4169=true := by decide +kernel
theorem rawFrame00Block4169_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4169=true := adjacent_block_sound 0 (by decide) rawFrame00Block4169 rawFrame00Block4169_adjacent_checked
theorem rawFrame00Block4169_size_checked : (rawFrame00Block4169.size==256)=true := by decide +kernel
theorem rawFrame00Block4169_boundary_checked : decide (rawFrame00Block4168[rawFrame00Block4168.size-1]!.singletonWord < rawFrame00Block4169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4169_checked

theorem rawFrame00Block4170_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4170=true := by decide +kernel
theorem rawFrame00Block4170_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4170=true := adjacent_block_sound 0 (by decide) rawFrame00Block4170 rawFrame00Block4170_adjacent_checked
theorem rawFrame00Block4170_size_checked : (rawFrame00Block4170.size==256)=true := by decide +kernel
theorem rawFrame00Block4170_boundary_checked : decide (rawFrame00Block4169[rawFrame00Block4169.size-1]!.singletonWord < rawFrame00Block4170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4170_checked

theorem rawFrame00Block4171_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4171=true := by decide +kernel
theorem rawFrame00Block4171_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4171=true := adjacent_block_sound 0 (by decide) rawFrame00Block4171 rawFrame00Block4171_adjacent_checked
theorem rawFrame00Block4171_size_checked : (rawFrame00Block4171.size==256)=true := by decide +kernel
theorem rawFrame00Block4171_boundary_checked : decide (rawFrame00Block4170[rawFrame00Block4170.size-1]!.singletonWord < rawFrame00Block4171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4171_checked

theorem rawFrame00Block4172_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4172=true := by decide +kernel
theorem rawFrame00Block4172_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4172=true := adjacent_block_sound 0 (by decide) rawFrame00Block4172 rawFrame00Block4172_adjacent_checked
theorem rawFrame00Block4172_size_checked : (rawFrame00Block4172.size==256)=true := by decide +kernel
theorem rawFrame00Block4172_boundary_checked : decide (rawFrame00Block4171[rawFrame00Block4171.size-1]!.singletonWord < rawFrame00Block4172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4172_checked

theorem rawFrame00Block4173_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4173=true := by decide +kernel
theorem rawFrame00Block4173_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4173=true := adjacent_block_sound 0 (by decide) rawFrame00Block4173 rawFrame00Block4173_adjacent_checked
theorem rawFrame00Block4173_size_checked : (rawFrame00Block4173.size==256)=true := by decide +kernel
theorem rawFrame00Block4173_boundary_checked : decide (rawFrame00Block4172[rawFrame00Block4172.size-1]!.singletonWord < rawFrame00Block4173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4173_checked

theorem rawFrame00Block4174_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4174=true := by decide +kernel
theorem rawFrame00Block4174_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4174=true := adjacent_block_sound 0 (by decide) rawFrame00Block4174 rawFrame00Block4174_adjacent_checked
theorem rawFrame00Block4174_size_checked : (rawFrame00Block4174.size==256)=true := by decide +kernel
theorem rawFrame00Block4174_boundary_checked : decide (rawFrame00Block4173[rawFrame00Block4173.size-1]!.singletonWord < rawFrame00Block4174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4174_checked

theorem rawFrame00Block4175_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4175=true := by decide +kernel
theorem rawFrame00Block4175_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4175=true := adjacent_block_sound 0 (by decide) rawFrame00Block4175 rawFrame00Block4175_adjacent_checked
theorem rawFrame00Block4175_size_checked : (rawFrame00Block4175.size==256)=true := by decide +kernel
theorem rawFrame00Block4175_boundary_checked : decide (rawFrame00Block4174[rawFrame00Block4174.size-1]!.singletonWord < rawFrame00Block4175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4175_checked

theorem rawFrame00Block4176_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4176=true := by decide +kernel
theorem rawFrame00Block4176_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4176=true := adjacent_block_sound 0 (by decide) rawFrame00Block4176 rawFrame00Block4176_adjacent_checked
theorem rawFrame00Block4176_size_checked : (rawFrame00Block4176.size==256)=true := by decide +kernel
theorem rawFrame00Block4176_boundary_checked : decide (rawFrame00Block4175[rawFrame00Block4175.size-1]!.singletonWord < rawFrame00Block4176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4176_checked

theorem rawFrame00Block4177_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4177=true := by decide +kernel
theorem rawFrame00Block4177_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4177=true := adjacent_block_sound 0 (by decide) rawFrame00Block4177 rawFrame00Block4177_adjacent_checked
theorem rawFrame00Block4177_size_checked : (rawFrame00Block4177.size==256)=true := by decide +kernel
theorem rawFrame00Block4177_boundary_checked : decide (rawFrame00Block4176[rawFrame00Block4176.size-1]!.singletonWord < rawFrame00Block4177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4177_checked

theorem rawFrame00Block4178_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4178=true := by decide +kernel
theorem rawFrame00Block4178_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4178=true := adjacent_block_sound 0 (by decide) rawFrame00Block4178 rawFrame00Block4178_adjacent_checked
theorem rawFrame00Block4178_size_checked : (rawFrame00Block4178.size==256)=true := by decide +kernel
theorem rawFrame00Block4178_boundary_checked : decide (rawFrame00Block4177[rawFrame00Block4177.size-1]!.singletonWord < rawFrame00Block4178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4178_checked

theorem rawFrame00Block4179_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4179=true := by decide +kernel
theorem rawFrame00Block4179_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4179=true := adjacent_block_sound 0 (by decide) rawFrame00Block4179 rawFrame00Block4179_adjacent_checked
theorem rawFrame00Block4179_size_checked : (rawFrame00Block4179.size==256)=true := by decide +kernel
theorem rawFrame00Block4179_boundary_checked : decide (rawFrame00Block4178[rawFrame00Block4178.size-1]!.singletonWord < rawFrame00Block4179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4179_checked

theorem rawFrame00Block4180_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4180=true := by decide +kernel
theorem rawFrame00Block4180_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4180=true := adjacent_block_sound 0 (by decide) rawFrame00Block4180 rawFrame00Block4180_adjacent_checked
theorem rawFrame00Block4180_size_checked : (rawFrame00Block4180.size==256)=true := by decide +kernel
theorem rawFrame00Block4180_boundary_checked : decide (rawFrame00Block4179[rawFrame00Block4179.size-1]!.singletonWord < rawFrame00Block4180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4180_checked

theorem rawFrame00Block4181_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4181=true := by decide +kernel
theorem rawFrame00Block4181_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4181=true := adjacent_block_sound 0 (by decide) rawFrame00Block4181 rawFrame00Block4181_adjacent_checked
theorem rawFrame00Block4181_size_checked : (rawFrame00Block4181.size==256)=true := by decide +kernel
theorem rawFrame00Block4181_boundary_checked : decide (rawFrame00Block4180[rawFrame00Block4180.size-1]!.singletonWord < rawFrame00Block4181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4181_checked

theorem rawFrame00Block4182_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4182=true := by decide +kernel
theorem rawFrame00Block4182_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4182=true := adjacent_block_sound 0 (by decide) rawFrame00Block4182 rawFrame00Block4182_adjacent_checked
theorem rawFrame00Block4182_size_checked : (rawFrame00Block4182.size==256)=true := by decide +kernel
theorem rawFrame00Block4182_boundary_checked : decide (rawFrame00Block4181[rawFrame00Block4181.size-1]!.singletonWord < rawFrame00Block4182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4182_checked

theorem rawFrame00Block4183_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4183=true := by decide +kernel
theorem rawFrame00Block4183_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4183=true := adjacent_block_sound 0 (by decide) rawFrame00Block4183 rawFrame00Block4183_adjacent_checked
theorem rawFrame00Block4183_size_checked : (rawFrame00Block4183.size==256)=true := by decide +kernel
theorem rawFrame00Block4183_boundary_checked : decide (rawFrame00Block4182[rawFrame00Block4182.size-1]!.singletonWord < rawFrame00Block4183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4183_checked

theorem rawFrame00Block4184_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4184=true := by decide +kernel
theorem rawFrame00Block4184_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4184=true := adjacent_block_sound 0 (by decide) rawFrame00Block4184 rawFrame00Block4184_adjacent_checked
theorem rawFrame00Block4184_size_checked : (rawFrame00Block4184.size==256)=true := by decide +kernel
theorem rawFrame00Block4184_boundary_checked : decide (rawFrame00Block4183[rawFrame00Block4183.size-1]!.singletonWord < rawFrame00Block4184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4184_checked

theorem rawFrame00Block4185_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4185=true := by decide +kernel
theorem rawFrame00Block4185_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4185=true := adjacent_block_sound 0 (by decide) rawFrame00Block4185 rawFrame00Block4185_adjacent_checked
theorem rawFrame00Block4185_size_checked : (rawFrame00Block4185.size==256)=true := by decide +kernel
theorem rawFrame00Block4185_boundary_checked : decide (rawFrame00Block4184[rawFrame00Block4184.size-1]!.singletonWord < rawFrame00Block4185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4185_checked

theorem rawFrame00Block4186_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4186=true := by decide +kernel
theorem rawFrame00Block4186_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4186=true := adjacent_block_sound 0 (by decide) rawFrame00Block4186 rawFrame00Block4186_adjacent_checked
theorem rawFrame00Block4186_size_checked : (rawFrame00Block4186.size==256)=true := by decide +kernel
theorem rawFrame00Block4186_boundary_checked : decide (rawFrame00Block4185[rawFrame00Block4185.size-1]!.singletonWord < rawFrame00Block4186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4186_checked

theorem rawFrame00Block4187_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4187=true := by decide +kernel
theorem rawFrame00Block4187_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4187=true := adjacent_block_sound 0 (by decide) rawFrame00Block4187 rawFrame00Block4187_adjacent_checked
theorem rawFrame00Block4187_size_checked : (rawFrame00Block4187.size==256)=true := by decide +kernel
theorem rawFrame00Block4187_boundary_checked : decide (rawFrame00Block4186[rawFrame00Block4186.size-1]!.singletonWord < rawFrame00Block4187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4187_checked

theorem rawFrame00Block4188_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4188=true := by decide +kernel
theorem rawFrame00Block4188_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4188=true := adjacent_block_sound 0 (by decide) rawFrame00Block4188 rawFrame00Block4188_adjacent_checked
theorem rawFrame00Block4188_size_checked : (rawFrame00Block4188.size==256)=true := by decide +kernel
theorem rawFrame00Block4188_boundary_checked : decide (rawFrame00Block4187[rawFrame00Block4187.size-1]!.singletonWord < rawFrame00Block4188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4188_checked

theorem rawFrame00Block4189_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4189=true := by decide +kernel
theorem rawFrame00Block4189_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4189=true := adjacent_block_sound 0 (by decide) rawFrame00Block4189 rawFrame00Block4189_adjacent_checked
theorem rawFrame00Block4189_size_checked : (rawFrame00Block4189.size==256)=true := by decide +kernel
theorem rawFrame00Block4189_boundary_checked : decide (rawFrame00Block4188[rawFrame00Block4188.size-1]!.singletonWord < rawFrame00Block4189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4189_checked

theorem rawFrame00Block4190_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4190=true := by decide +kernel
theorem rawFrame00Block4190_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4190=true := adjacent_block_sound 0 (by decide) rawFrame00Block4190 rawFrame00Block4190_adjacent_checked
theorem rawFrame00Block4190_size_checked : (rawFrame00Block4190.size==256)=true := by decide +kernel
theorem rawFrame00Block4190_boundary_checked : decide (rawFrame00Block4189[rawFrame00Block4189.size-1]!.singletonWord < rawFrame00Block4190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4190_checked

theorem rawFrame00Block4191_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4191=true := by decide +kernel
theorem rawFrame00Block4191_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4191=true := adjacent_block_sound 0 (by decide) rawFrame00Block4191 rawFrame00Block4191_adjacent_checked
theorem rawFrame00Block4191_size_checked : (rawFrame00Block4191.size==256)=true := by decide +kernel
theorem rawFrame00Block4191_boundary_checked : decide (rawFrame00Block4190[rawFrame00Block4190.size-1]!.singletonWord < rawFrame00Block4191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4191_checked

end TanukiP62.RawSyndromeCover.CertificateData
