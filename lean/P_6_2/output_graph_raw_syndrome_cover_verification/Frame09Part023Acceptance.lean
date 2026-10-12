import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part023
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part022
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0736_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0736=true := by decide +kernel
theorem rawFrame09Block0736_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0736=true := adjacent_block_sound 9 (by decide) rawFrame09Block0736 rawFrame09Block0736_adjacent_checked
theorem rawFrame09Block0736_size_checked : (rawFrame09Block0736.size==256)=true := by decide +kernel
theorem rawFrame09Block0736_boundary_checked : decide (rawFrame09Block0735[rawFrame09Block0735.size-1]!.singletonWord < rawFrame09Block0736[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0736_checked

theorem rawFrame09Block0737_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0737=true := by decide +kernel
theorem rawFrame09Block0737_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0737=true := adjacent_block_sound 9 (by decide) rawFrame09Block0737 rawFrame09Block0737_adjacent_checked
theorem rawFrame09Block0737_size_checked : (rawFrame09Block0737.size==256)=true := by decide +kernel
theorem rawFrame09Block0737_boundary_checked : decide (rawFrame09Block0736[rawFrame09Block0736.size-1]!.singletonWord < rawFrame09Block0737[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0737_checked

theorem rawFrame09Block0738_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0738=true := by decide +kernel
theorem rawFrame09Block0738_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0738=true := adjacent_block_sound 9 (by decide) rawFrame09Block0738 rawFrame09Block0738_adjacent_checked
theorem rawFrame09Block0738_size_checked : (rawFrame09Block0738.size==256)=true := by decide +kernel
theorem rawFrame09Block0738_boundary_checked : decide (rawFrame09Block0737[rawFrame09Block0737.size-1]!.singletonWord < rawFrame09Block0738[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0738_checked

theorem rawFrame09Block0739_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0739=true := by decide +kernel
theorem rawFrame09Block0739_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0739=true := adjacent_block_sound 9 (by decide) rawFrame09Block0739 rawFrame09Block0739_adjacent_checked
theorem rawFrame09Block0739_size_checked : (rawFrame09Block0739.size==256)=true := by decide +kernel
theorem rawFrame09Block0739_boundary_checked : decide (rawFrame09Block0738[rawFrame09Block0738.size-1]!.singletonWord < rawFrame09Block0739[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0739_checked

theorem rawFrame09Block0740_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0740=true := by decide +kernel
theorem rawFrame09Block0740_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0740=true := adjacent_block_sound 9 (by decide) rawFrame09Block0740 rawFrame09Block0740_adjacent_checked
theorem rawFrame09Block0740_size_checked : (rawFrame09Block0740.size==256)=true := by decide +kernel
theorem rawFrame09Block0740_boundary_checked : decide (rawFrame09Block0739[rawFrame09Block0739.size-1]!.singletonWord < rawFrame09Block0740[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0740_checked

theorem rawFrame09Block0741_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0741=true := by decide +kernel
theorem rawFrame09Block0741_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0741=true := adjacent_block_sound 9 (by decide) rawFrame09Block0741 rawFrame09Block0741_adjacent_checked
theorem rawFrame09Block0741_size_checked : (rawFrame09Block0741.size==256)=true := by decide +kernel
theorem rawFrame09Block0741_boundary_checked : decide (rawFrame09Block0740[rawFrame09Block0740.size-1]!.singletonWord < rawFrame09Block0741[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0741_checked

theorem rawFrame09Block0742_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0742=true := by decide +kernel
theorem rawFrame09Block0742_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0742=true := adjacent_block_sound 9 (by decide) rawFrame09Block0742 rawFrame09Block0742_adjacent_checked
theorem rawFrame09Block0742_size_checked : (rawFrame09Block0742.size==256)=true := by decide +kernel
theorem rawFrame09Block0742_boundary_checked : decide (rawFrame09Block0741[rawFrame09Block0741.size-1]!.singletonWord < rawFrame09Block0742[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0742_checked

theorem rawFrame09Block0743_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0743=true := by decide +kernel
theorem rawFrame09Block0743_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0743=true := adjacent_block_sound 9 (by decide) rawFrame09Block0743 rawFrame09Block0743_adjacent_checked
theorem rawFrame09Block0743_size_checked : (rawFrame09Block0743.size==256)=true := by decide +kernel
theorem rawFrame09Block0743_boundary_checked : decide (rawFrame09Block0742[rawFrame09Block0742.size-1]!.singletonWord < rawFrame09Block0743[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0743_checked

theorem rawFrame09Block0744_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0744=true := by decide +kernel
theorem rawFrame09Block0744_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0744=true := adjacent_block_sound 9 (by decide) rawFrame09Block0744 rawFrame09Block0744_adjacent_checked
theorem rawFrame09Block0744_size_checked : (rawFrame09Block0744.size==256)=true := by decide +kernel
theorem rawFrame09Block0744_boundary_checked : decide (rawFrame09Block0743[rawFrame09Block0743.size-1]!.singletonWord < rawFrame09Block0744[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0744_checked

theorem rawFrame09Block0745_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0745=true := by decide +kernel
theorem rawFrame09Block0745_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0745=true := adjacent_block_sound 9 (by decide) rawFrame09Block0745 rawFrame09Block0745_adjacent_checked
theorem rawFrame09Block0745_size_checked : (rawFrame09Block0745.size==256)=true := by decide +kernel
theorem rawFrame09Block0745_boundary_checked : decide (rawFrame09Block0744[rawFrame09Block0744.size-1]!.singletonWord < rawFrame09Block0745[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0745_checked

theorem rawFrame09Block0746_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0746=true := by decide +kernel
theorem rawFrame09Block0746_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0746=true := adjacent_block_sound 9 (by decide) rawFrame09Block0746 rawFrame09Block0746_adjacent_checked
theorem rawFrame09Block0746_size_checked : (rawFrame09Block0746.size==256)=true := by decide +kernel
theorem rawFrame09Block0746_boundary_checked : decide (rawFrame09Block0745[rawFrame09Block0745.size-1]!.singletonWord < rawFrame09Block0746[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0746_checked

theorem rawFrame09Block0747_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0747=true := by decide +kernel
theorem rawFrame09Block0747_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0747=true := adjacent_block_sound 9 (by decide) rawFrame09Block0747 rawFrame09Block0747_adjacent_checked
theorem rawFrame09Block0747_size_checked : (rawFrame09Block0747.size==256)=true := by decide +kernel
theorem rawFrame09Block0747_boundary_checked : decide (rawFrame09Block0746[rawFrame09Block0746.size-1]!.singletonWord < rawFrame09Block0747[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0747_checked

theorem rawFrame09Block0748_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0748=true := by decide +kernel
theorem rawFrame09Block0748_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0748=true := adjacent_block_sound 9 (by decide) rawFrame09Block0748 rawFrame09Block0748_adjacent_checked
theorem rawFrame09Block0748_size_checked : (rawFrame09Block0748.size==256)=true := by decide +kernel
theorem rawFrame09Block0748_boundary_checked : decide (rawFrame09Block0747[rawFrame09Block0747.size-1]!.singletonWord < rawFrame09Block0748[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0748_checked

theorem rawFrame09Block0749_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0749=true := by decide +kernel
theorem rawFrame09Block0749_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0749=true := adjacent_block_sound 9 (by decide) rawFrame09Block0749 rawFrame09Block0749_adjacent_checked
theorem rawFrame09Block0749_size_checked : (rawFrame09Block0749.size==256)=true := by decide +kernel
theorem rawFrame09Block0749_boundary_checked : decide (rawFrame09Block0748[rawFrame09Block0748.size-1]!.singletonWord < rawFrame09Block0749[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0749_checked

theorem rawFrame09Block0750_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0750=true := by decide +kernel
theorem rawFrame09Block0750_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0750=true := adjacent_block_sound 9 (by decide) rawFrame09Block0750 rawFrame09Block0750_adjacent_checked
theorem rawFrame09Block0750_size_checked : (rawFrame09Block0750.size==256)=true := by decide +kernel
theorem rawFrame09Block0750_boundary_checked : decide (rawFrame09Block0749[rawFrame09Block0749.size-1]!.singletonWord < rawFrame09Block0750[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0750_checked

theorem rawFrame09Block0751_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0751=true := by decide +kernel
theorem rawFrame09Block0751_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0751=true := adjacent_block_sound 9 (by decide) rawFrame09Block0751 rawFrame09Block0751_adjacent_checked
theorem rawFrame09Block0751_size_checked : (rawFrame09Block0751.size==256)=true := by decide +kernel
theorem rawFrame09Block0751_boundary_checked : decide (rawFrame09Block0750[rawFrame09Block0750.size-1]!.singletonWord < rawFrame09Block0751[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0751_checked

theorem rawFrame09Block0752_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0752=true := by decide +kernel
theorem rawFrame09Block0752_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0752=true := adjacent_block_sound 9 (by decide) rawFrame09Block0752 rawFrame09Block0752_adjacent_checked
theorem rawFrame09Block0752_size_checked : (rawFrame09Block0752.size==256)=true := by decide +kernel
theorem rawFrame09Block0752_boundary_checked : decide (rawFrame09Block0751[rawFrame09Block0751.size-1]!.singletonWord < rawFrame09Block0752[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0752_checked

theorem rawFrame09Block0753_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0753=true := by decide +kernel
theorem rawFrame09Block0753_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0753=true := adjacent_block_sound 9 (by decide) rawFrame09Block0753 rawFrame09Block0753_adjacent_checked
theorem rawFrame09Block0753_size_checked : (rawFrame09Block0753.size==256)=true := by decide +kernel
theorem rawFrame09Block0753_boundary_checked : decide (rawFrame09Block0752[rawFrame09Block0752.size-1]!.singletonWord < rawFrame09Block0753[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0753_checked

theorem rawFrame09Block0754_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0754=true := by decide +kernel
theorem rawFrame09Block0754_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0754=true := adjacent_block_sound 9 (by decide) rawFrame09Block0754 rawFrame09Block0754_adjacent_checked
theorem rawFrame09Block0754_size_checked : (rawFrame09Block0754.size==256)=true := by decide +kernel
theorem rawFrame09Block0754_boundary_checked : decide (rawFrame09Block0753[rawFrame09Block0753.size-1]!.singletonWord < rawFrame09Block0754[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0754_checked

theorem rawFrame09Block0755_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0755=true := by decide +kernel
theorem rawFrame09Block0755_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0755=true := adjacent_block_sound 9 (by decide) rawFrame09Block0755 rawFrame09Block0755_adjacent_checked
theorem rawFrame09Block0755_size_checked : (rawFrame09Block0755.size==256)=true := by decide +kernel
theorem rawFrame09Block0755_boundary_checked : decide (rawFrame09Block0754[rawFrame09Block0754.size-1]!.singletonWord < rawFrame09Block0755[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0755_checked

theorem rawFrame09Block0756_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0756=true := by decide +kernel
theorem rawFrame09Block0756_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0756=true := adjacent_block_sound 9 (by decide) rawFrame09Block0756 rawFrame09Block0756_adjacent_checked
theorem rawFrame09Block0756_size_checked : (rawFrame09Block0756.size==256)=true := by decide +kernel
theorem rawFrame09Block0756_boundary_checked : decide (rawFrame09Block0755[rawFrame09Block0755.size-1]!.singletonWord < rawFrame09Block0756[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0756_checked

theorem rawFrame09Block0757_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0757=true := by decide +kernel
theorem rawFrame09Block0757_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0757=true := adjacent_block_sound 9 (by decide) rawFrame09Block0757 rawFrame09Block0757_adjacent_checked
theorem rawFrame09Block0757_size_checked : (rawFrame09Block0757.size==256)=true := by decide +kernel
theorem rawFrame09Block0757_boundary_checked : decide (rawFrame09Block0756[rawFrame09Block0756.size-1]!.singletonWord < rawFrame09Block0757[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0757_checked

theorem rawFrame09Block0758_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0758=true := by decide +kernel
theorem rawFrame09Block0758_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0758=true := adjacent_block_sound 9 (by decide) rawFrame09Block0758 rawFrame09Block0758_adjacent_checked
theorem rawFrame09Block0758_size_checked : (rawFrame09Block0758.size==256)=true := by decide +kernel
theorem rawFrame09Block0758_boundary_checked : decide (rawFrame09Block0757[rawFrame09Block0757.size-1]!.singletonWord < rawFrame09Block0758[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0758_checked

theorem rawFrame09Block0759_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0759=true := by decide +kernel
theorem rawFrame09Block0759_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0759=true := adjacent_block_sound 9 (by decide) rawFrame09Block0759 rawFrame09Block0759_adjacent_checked
theorem rawFrame09Block0759_size_checked : (rawFrame09Block0759.size==256)=true := by decide +kernel
theorem rawFrame09Block0759_boundary_checked : decide (rawFrame09Block0758[rawFrame09Block0758.size-1]!.singletonWord < rawFrame09Block0759[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0759_checked

theorem rawFrame09Block0760_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0760=true := by decide +kernel
theorem rawFrame09Block0760_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0760=true := adjacent_block_sound 9 (by decide) rawFrame09Block0760 rawFrame09Block0760_adjacent_checked
theorem rawFrame09Block0760_size_checked : (rawFrame09Block0760.size==256)=true := by decide +kernel
theorem rawFrame09Block0760_boundary_checked : decide (rawFrame09Block0759[rawFrame09Block0759.size-1]!.singletonWord < rawFrame09Block0760[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0760_checked

theorem rawFrame09Block0761_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0761=true := by decide +kernel
theorem rawFrame09Block0761_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0761=true := adjacent_block_sound 9 (by decide) rawFrame09Block0761 rawFrame09Block0761_adjacent_checked
theorem rawFrame09Block0761_size_checked : (rawFrame09Block0761.size==256)=true := by decide +kernel
theorem rawFrame09Block0761_boundary_checked : decide (rawFrame09Block0760[rawFrame09Block0760.size-1]!.singletonWord < rawFrame09Block0761[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0761_checked

theorem rawFrame09Block0762_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0762=true := by decide +kernel
theorem rawFrame09Block0762_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0762=true := adjacent_block_sound 9 (by decide) rawFrame09Block0762 rawFrame09Block0762_adjacent_checked
theorem rawFrame09Block0762_size_checked : (rawFrame09Block0762.size==256)=true := by decide +kernel
theorem rawFrame09Block0762_boundary_checked : decide (rawFrame09Block0761[rawFrame09Block0761.size-1]!.singletonWord < rawFrame09Block0762[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0762_checked

theorem rawFrame09Block0763_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0763=true := by decide +kernel
theorem rawFrame09Block0763_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0763=true := adjacent_block_sound 9 (by decide) rawFrame09Block0763 rawFrame09Block0763_adjacent_checked
theorem rawFrame09Block0763_size_checked : (rawFrame09Block0763.size==256)=true := by decide +kernel
theorem rawFrame09Block0763_boundary_checked : decide (rawFrame09Block0762[rawFrame09Block0762.size-1]!.singletonWord < rawFrame09Block0763[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0763_checked

theorem rawFrame09Block0764_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0764=true := by decide +kernel
theorem rawFrame09Block0764_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0764=true := adjacent_block_sound 9 (by decide) rawFrame09Block0764 rawFrame09Block0764_adjacent_checked
theorem rawFrame09Block0764_size_checked : (rawFrame09Block0764.size==256)=true := by decide +kernel
theorem rawFrame09Block0764_boundary_checked : decide (rawFrame09Block0763[rawFrame09Block0763.size-1]!.singletonWord < rawFrame09Block0764[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0764_checked

theorem rawFrame09Block0765_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0765=true := by decide +kernel
theorem rawFrame09Block0765_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0765=true := adjacent_block_sound 9 (by decide) rawFrame09Block0765 rawFrame09Block0765_adjacent_checked
theorem rawFrame09Block0765_size_checked : (rawFrame09Block0765.size==256)=true := by decide +kernel
theorem rawFrame09Block0765_boundary_checked : decide (rawFrame09Block0764[rawFrame09Block0764.size-1]!.singletonWord < rawFrame09Block0765[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0765_checked

theorem rawFrame09Block0766_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0766=true := by decide +kernel
theorem rawFrame09Block0766_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0766=true := adjacent_block_sound 9 (by decide) rawFrame09Block0766 rawFrame09Block0766_adjacent_checked
theorem rawFrame09Block0766_size_checked : (rawFrame09Block0766.size==256)=true := by decide +kernel
theorem rawFrame09Block0766_boundary_checked : decide (rawFrame09Block0765[rawFrame09Block0765.size-1]!.singletonWord < rawFrame09Block0766[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0766_checked

theorem rawFrame09Block0767_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0767=true := by decide +kernel
theorem rawFrame09Block0767_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0767=true := adjacent_block_sound 9 (by decide) rawFrame09Block0767 rawFrame09Block0767_adjacent_checked
theorem rawFrame09Block0767_size_checked : (rawFrame09Block0767.size==256)=true := by decide +kernel
theorem rawFrame09Block0767_boundary_checked : decide (rawFrame09Block0766[rawFrame09Block0766.size-1]!.singletonWord < rawFrame09Block0767[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0767_checked

end TanukiP62.RawSyndromeCover.CertificateData
