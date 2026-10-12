import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part004
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame10Block0160_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0160=true := by decide +kernel
theorem rawFrame10Block0160_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0160=true := adjacent_block_sound 10 (by decide) rawFrame10Block0160 rawFrame10Block0160_adjacent_checked
theorem rawFrame10Block0160_size_checked : (rawFrame10Block0160.size==256)=true := by decide +kernel
theorem rawFrame10Block0160_boundary_checked : decide (rawFrame10Block0159[rawFrame10Block0159.size-1]!.singletonWord < rawFrame10Block0160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0160_checked

theorem rawFrame10Block0161_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0161=true := by decide +kernel
theorem rawFrame10Block0161_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0161=true := adjacent_block_sound 10 (by decide) rawFrame10Block0161 rawFrame10Block0161_adjacent_checked
theorem rawFrame10Block0161_size_checked : (rawFrame10Block0161.size==256)=true := by decide +kernel
theorem rawFrame10Block0161_boundary_checked : decide (rawFrame10Block0160[rawFrame10Block0160.size-1]!.singletonWord < rawFrame10Block0161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0161_checked

theorem rawFrame10Block0162_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0162=true := by decide +kernel
theorem rawFrame10Block0162_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0162=true := adjacent_block_sound 10 (by decide) rawFrame10Block0162 rawFrame10Block0162_adjacent_checked
theorem rawFrame10Block0162_size_checked : (rawFrame10Block0162.size==256)=true := by decide +kernel
theorem rawFrame10Block0162_boundary_checked : decide (rawFrame10Block0161[rawFrame10Block0161.size-1]!.singletonWord < rawFrame10Block0162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0162_checked

theorem rawFrame10Block0163_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0163=true := by decide +kernel
theorem rawFrame10Block0163_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0163=true := adjacent_block_sound 10 (by decide) rawFrame10Block0163 rawFrame10Block0163_adjacent_checked
theorem rawFrame10Block0163_size_checked : (rawFrame10Block0163.size==256)=true := by decide +kernel
theorem rawFrame10Block0163_boundary_checked : decide (rawFrame10Block0162[rawFrame10Block0162.size-1]!.singletonWord < rawFrame10Block0163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0163_checked

theorem rawFrame10Block0164_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0164=true := by decide +kernel
theorem rawFrame10Block0164_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0164=true := adjacent_block_sound 10 (by decide) rawFrame10Block0164 rawFrame10Block0164_adjacent_checked
theorem rawFrame10Block0164_size_checked : (rawFrame10Block0164.size==256)=true := by decide +kernel
theorem rawFrame10Block0164_boundary_checked : decide (rawFrame10Block0163[rawFrame10Block0163.size-1]!.singletonWord < rawFrame10Block0164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0164_checked

theorem rawFrame10Block0165_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0165=true := by decide +kernel
theorem rawFrame10Block0165_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0165=true := adjacent_block_sound 10 (by decide) rawFrame10Block0165 rawFrame10Block0165_adjacent_checked
theorem rawFrame10Block0165_size_checked : (rawFrame10Block0165.size==256)=true := by decide +kernel
theorem rawFrame10Block0165_boundary_checked : decide (rawFrame10Block0164[rawFrame10Block0164.size-1]!.singletonWord < rawFrame10Block0165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0165_checked

theorem rawFrame10Block0166_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0166=true := by decide +kernel
theorem rawFrame10Block0166_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0166=true := adjacent_block_sound 10 (by decide) rawFrame10Block0166 rawFrame10Block0166_adjacent_checked
theorem rawFrame10Block0166_size_checked : (rawFrame10Block0166.size==256)=true := by decide +kernel
theorem rawFrame10Block0166_boundary_checked : decide (rawFrame10Block0165[rawFrame10Block0165.size-1]!.singletonWord < rawFrame10Block0166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0166_checked

theorem rawFrame10Block0167_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0167=true := by decide +kernel
theorem rawFrame10Block0167_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0167=true := adjacent_block_sound 10 (by decide) rawFrame10Block0167 rawFrame10Block0167_adjacent_checked
theorem rawFrame10Block0167_size_checked : (rawFrame10Block0167.size==256)=true := by decide +kernel
theorem rawFrame10Block0167_boundary_checked : decide (rawFrame10Block0166[rawFrame10Block0166.size-1]!.singletonWord < rawFrame10Block0167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0167_checked

theorem rawFrame10Block0168_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0168=true := by decide +kernel
theorem rawFrame10Block0168_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0168=true := adjacent_block_sound 10 (by decide) rawFrame10Block0168 rawFrame10Block0168_adjacent_checked
theorem rawFrame10Block0168_size_checked : (rawFrame10Block0168.size==256)=true := by decide +kernel
theorem rawFrame10Block0168_boundary_checked : decide (rawFrame10Block0167[rawFrame10Block0167.size-1]!.singletonWord < rawFrame10Block0168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0168_checked

theorem rawFrame10Block0169_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0169=true := by decide +kernel
theorem rawFrame10Block0169_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0169=true := adjacent_block_sound 10 (by decide) rawFrame10Block0169 rawFrame10Block0169_adjacent_checked
theorem rawFrame10Block0169_size_checked : (rawFrame10Block0169.size==256)=true := by decide +kernel
theorem rawFrame10Block0169_boundary_checked : decide (rawFrame10Block0168[rawFrame10Block0168.size-1]!.singletonWord < rawFrame10Block0169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0169_checked

theorem rawFrame10Block0170_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0170=true := by decide +kernel
theorem rawFrame10Block0170_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0170=true := adjacent_block_sound 10 (by decide) rawFrame10Block0170 rawFrame10Block0170_adjacent_checked
theorem rawFrame10Block0170_size_checked : (rawFrame10Block0170.size==256)=true := by decide +kernel
theorem rawFrame10Block0170_boundary_checked : decide (rawFrame10Block0169[rawFrame10Block0169.size-1]!.singletonWord < rawFrame10Block0170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0170_checked

theorem rawFrame10Block0171_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0171=true := by decide +kernel
theorem rawFrame10Block0171_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0171=true := adjacent_block_sound 10 (by decide) rawFrame10Block0171 rawFrame10Block0171_adjacent_checked
theorem rawFrame10Block0171_size_checked : (rawFrame10Block0171.size==256)=true := by decide +kernel
theorem rawFrame10Block0171_boundary_checked : decide (rawFrame10Block0170[rawFrame10Block0170.size-1]!.singletonWord < rawFrame10Block0171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0171_checked

theorem rawFrame10Block0172_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0172=true := by decide +kernel
theorem rawFrame10Block0172_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0172=true := adjacent_block_sound 10 (by decide) rawFrame10Block0172 rawFrame10Block0172_adjacent_checked
theorem rawFrame10Block0172_size_checked : (rawFrame10Block0172.size==256)=true := by decide +kernel
theorem rawFrame10Block0172_boundary_checked : decide (rawFrame10Block0171[rawFrame10Block0171.size-1]!.singletonWord < rawFrame10Block0172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0172_checked

theorem rawFrame10Block0173_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0173=true := by decide +kernel
theorem rawFrame10Block0173_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0173=true := adjacent_block_sound 10 (by decide) rawFrame10Block0173 rawFrame10Block0173_adjacent_checked
theorem rawFrame10Block0173_size_checked : (rawFrame10Block0173.size==256)=true := by decide +kernel
theorem rawFrame10Block0173_boundary_checked : decide (rawFrame10Block0172[rawFrame10Block0172.size-1]!.singletonWord < rawFrame10Block0173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0173_checked

theorem rawFrame10Block0174_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0174=true := by decide +kernel
theorem rawFrame10Block0174_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0174=true := adjacent_block_sound 10 (by decide) rawFrame10Block0174 rawFrame10Block0174_adjacent_checked
theorem rawFrame10Block0174_size_checked : (rawFrame10Block0174.size==256)=true := by decide +kernel
theorem rawFrame10Block0174_boundary_checked : decide (rawFrame10Block0173[rawFrame10Block0173.size-1]!.singletonWord < rawFrame10Block0174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0174_checked

theorem rawFrame10Block0175_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0175=true := by decide +kernel
theorem rawFrame10Block0175_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0175=true := adjacent_block_sound 10 (by decide) rawFrame10Block0175 rawFrame10Block0175_adjacent_checked
theorem rawFrame10Block0175_size_checked : (rawFrame10Block0175.size==256)=true := by decide +kernel
theorem rawFrame10Block0175_boundary_checked : decide (rawFrame10Block0174[rawFrame10Block0174.size-1]!.singletonWord < rawFrame10Block0175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0175_checked

theorem rawFrame10Block0176_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0176=true := by decide +kernel
theorem rawFrame10Block0176_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0176=true := adjacent_block_sound 10 (by decide) rawFrame10Block0176 rawFrame10Block0176_adjacent_checked
theorem rawFrame10Block0176_size_checked : (rawFrame10Block0176.size==256)=true := by decide +kernel
theorem rawFrame10Block0176_boundary_checked : decide (rawFrame10Block0175[rawFrame10Block0175.size-1]!.singletonWord < rawFrame10Block0176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0176_checked

theorem rawFrame10Block0177_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0177=true := by decide +kernel
theorem rawFrame10Block0177_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0177=true := adjacent_block_sound 10 (by decide) rawFrame10Block0177 rawFrame10Block0177_adjacent_checked
theorem rawFrame10Block0177_size_checked : (rawFrame10Block0177.size==256)=true := by decide +kernel
theorem rawFrame10Block0177_boundary_checked : decide (rawFrame10Block0176[rawFrame10Block0176.size-1]!.singletonWord < rawFrame10Block0177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0177_checked

theorem rawFrame10Block0178_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0178=true := by decide +kernel
theorem rawFrame10Block0178_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0178=true := adjacent_block_sound 10 (by decide) rawFrame10Block0178 rawFrame10Block0178_adjacent_checked
theorem rawFrame10Block0178_size_checked : (rawFrame10Block0178.size==256)=true := by decide +kernel
theorem rawFrame10Block0178_boundary_checked : decide (rawFrame10Block0177[rawFrame10Block0177.size-1]!.singletonWord < rawFrame10Block0178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0178_checked

theorem rawFrame10Block0179_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0179=true := by decide +kernel
theorem rawFrame10Block0179_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0179=true := adjacent_block_sound 10 (by decide) rawFrame10Block0179 rawFrame10Block0179_adjacent_checked
theorem rawFrame10Block0179_size_checked : (rawFrame10Block0179.size==256)=true := by decide +kernel
theorem rawFrame10Block0179_boundary_checked : decide (rawFrame10Block0178[rawFrame10Block0178.size-1]!.singletonWord < rawFrame10Block0179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0179_checked

theorem rawFrame10Block0180_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0180=true := by decide +kernel
theorem rawFrame10Block0180_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0180=true := adjacent_block_sound 10 (by decide) rawFrame10Block0180 rawFrame10Block0180_adjacent_checked
theorem rawFrame10Block0180_size_checked : (rawFrame10Block0180.size==256)=true := by decide +kernel
theorem rawFrame10Block0180_boundary_checked : decide (rawFrame10Block0179[rawFrame10Block0179.size-1]!.singletonWord < rawFrame10Block0180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0180_checked

theorem rawFrame10Block0181_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0181=true := by decide +kernel
theorem rawFrame10Block0181_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0181=true := adjacent_block_sound 10 (by decide) rawFrame10Block0181 rawFrame10Block0181_adjacent_checked
theorem rawFrame10Block0181_size_checked : (rawFrame10Block0181.size==256)=true := by decide +kernel
theorem rawFrame10Block0181_boundary_checked : decide (rawFrame10Block0180[rawFrame10Block0180.size-1]!.singletonWord < rawFrame10Block0181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0181_checked

theorem rawFrame10Block0182_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0182=true := by decide +kernel
theorem rawFrame10Block0182_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0182=true := adjacent_block_sound 10 (by decide) rawFrame10Block0182 rawFrame10Block0182_adjacent_checked
theorem rawFrame10Block0182_size_checked : (rawFrame10Block0182.size==256)=true := by decide +kernel
theorem rawFrame10Block0182_boundary_checked : decide (rawFrame10Block0181[rawFrame10Block0181.size-1]!.singletonWord < rawFrame10Block0182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0182_checked

theorem rawFrame10Block0183_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0183=true := by decide +kernel
theorem rawFrame10Block0183_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0183=true := adjacent_block_sound 10 (by decide) rawFrame10Block0183 rawFrame10Block0183_adjacent_checked
theorem rawFrame10Block0183_size_checked : (rawFrame10Block0183.size==256)=true := by decide +kernel
theorem rawFrame10Block0183_boundary_checked : decide (rawFrame10Block0182[rawFrame10Block0182.size-1]!.singletonWord < rawFrame10Block0183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0183_checked

theorem rawFrame10Block0184_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0184=true := by decide +kernel
theorem rawFrame10Block0184_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0184=true := adjacent_block_sound 10 (by decide) rawFrame10Block0184 rawFrame10Block0184_adjacent_checked
theorem rawFrame10Block0184_size_checked : (rawFrame10Block0184.size==256)=true := by decide +kernel
theorem rawFrame10Block0184_boundary_checked : decide (rawFrame10Block0183[rawFrame10Block0183.size-1]!.singletonWord < rawFrame10Block0184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0184_checked

theorem rawFrame10Block0185_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0185=true := by decide +kernel
theorem rawFrame10Block0185_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0185=true := adjacent_block_sound 10 (by decide) rawFrame10Block0185 rawFrame10Block0185_adjacent_checked
theorem rawFrame10Block0185_size_checked : (rawFrame10Block0185.size==256)=true := by decide +kernel
theorem rawFrame10Block0185_boundary_checked : decide (rawFrame10Block0184[rawFrame10Block0184.size-1]!.singletonWord < rawFrame10Block0185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0185_checked

theorem rawFrame10Block0186_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0186=true := by decide +kernel
theorem rawFrame10Block0186_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0186=true := adjacent_block_sound 10 (by decide) rawFrame10Block0186 rawFrame10Block0186_adjacent_checked
theorem rawFrame10Block0186_size_checked : (rawFrame10Block0186.size==256)=true := by decide +kernel
theorem rawFrame10Block0186_boundary_checked : decide (rawFrame10Block0185[rawFrame10Block0185.size-1]!.singletonWord < rawFrame10Block0186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0186_checked

theorem rawFrame10Block0187_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0187=true := by decide +kernel
theorem rawFrame10Block0187_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0187=true := adjacent_block_sound 10 (by decide) rawFrame10Block0187 rawFrame10Block0187_adjacent_checked
theorem rawFrame10Block0187_size_checked : (rawFrame10Block0187.size==256)=true := by decide +kernel
theorem rawFrame10Block0187_boundary_checked : decide (rawFrame10Block0186[rawFrame10Block0186.size-1]!.singletonWord < rawFrame10Block0187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0187_checked

theorem rawFrame10Block0188_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0188=true := by decide +kernel
theorem rawFrame10Block0188_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0188=true := adjacent_block_sound 10 (by decide) rawFrame10Block0188 rawFrame10Block0188_adjacent_checked
theorem rawFrame10Block0188_size_checked : (rawFrame10Block0188.size==256)=true := by decide +kernel
theorem rawFrame10Block0188_boundary_checked : decide (rawFrame10Block0187[rawFrame10Block0187.size-1]!.singletonWord < rawFrame10Block0188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0188_checked

theorem rawFrame10Block0189_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0189=true := by decide +kernel
theorem rawFrame10Block0189_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0189=true := adjacent_block_sound 10 (by decide) rawFrame10Block0189 rawFrame10Block0189_adjacent_checked
theorem rawFrame10Block0189_size_checked : (rawFrame10Block0189.size==256)=true := by decide +kernel
theorem rawFrame10Block0189_boundary_checked : decide (rawFrame10Block0188[rawFrame10Block0188.size-1]!.singletonWord < rawFrame10Block0189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0189_checked

theorem rawFrame10Block0190_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0190=true := by decide +kernel
theorem rawFrame10Block0190_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0190=true := adjacent_block_sound 10 (by decide) rawFrame10Block0190 rawFrame10Block0190_adjacent_checked
theorem rawFrame10Block0190_size_checked : (rawFrame10Block0190.size==256)=true := by decide +kernel
theorem rawFrame10Block0190_boundary_checked : decide (rawFrame10Block0189[rawFrame10Block0189.size-1]!.singletonWord < rawFrame10Block0190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0190_checked

theorem rawFrame10Block0191_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0191=true := by decide +kernel
theorem rawFrame10Block0191_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0191=true := adjacent_block_sound 10 (by decide) rawFrame10Block0191 rawFrame10Block0191_adjacent_checked
theorem rawFrame10Block0191_size_checked : (rawFrame10Block0191.size==256)=true := by decide +kernel
theorem rawFrame10Block0191_boundary_checked : decide (rawFrame10Block0190[rawFrame10Block0190.size-1]!.singletonWord < rawFrame10Block0191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0191_checked

end TanukiP62.RawSyndromeCover.CertificateData
