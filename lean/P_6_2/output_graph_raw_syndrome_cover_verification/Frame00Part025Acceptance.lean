import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part025
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part024
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0800_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0800=true := by decide +kernel
theorem rawFrame00Block0800_size_checked : (rawFrame00Block0800.size==256)=true := by decide +kernel
theorem rawFrame00Block0800_boundary_checked : decide (rawFrame00Block0799[rawFrame00Block0799.size-1]!.singletonWord < rawFrame00Block0800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0800_checked

theorem rawFrame00Block0801_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0801=true := by decide +kernel
theorem rawFrame00Block0801_size_checked : (rawFrame00Block0801.size==256)=true := by decide +kernel
theorem rawFrame00Block0801_boundary_checked : decide (rawFrame00Block0800[rawFrame00Block0800.size-1]!.singletonWord < rawFrame00Block0801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0801_checked

theorem rawFrame00Block0802_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0802=true := by decide +kernel
theorem rawFrame00Block0802_size_checked : (rawFrame00Block0802.size==256)=true := by decide +kernel
theorem rawFrame00Block0802_boundary_checked : decide (rawFrame00Block0801[rawFrame00Block0801.size-1]!.singletonWord < rawFrame00Block0802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0802_checked

theorem rawFrame00Block0803_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0803=true := by decide +kernel
theorem rawFrame00Block0803_size_checked : (rawFrame00Block0803.size==256)=true := by decide +kernel
theorem rawFrame00Block0803_boundary_checked : decide (rawFrame00Block0802[rawFrame00Block0802.size-1]!.singletonWord < rawFrame00Block0803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0803_checked

theorem rawFrame00Block0804_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0804=true := by decide +kernel
theorem rawFrame00Block0804_size_checked : (rawFrame00Block0804.size==256)=true := by decide +kernel
theorem rawFrame00Block0804_boundary_checked : decide (rawFrame00Block0803[rawFrame00Block0803.size-1]!.singletonWord < rawFrame00Block0804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0804_checked

theorem rawFrame00Block0805_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0805=true := by decide +kernel
theorem rawFrame00Block0805_size_checked : (rawFrame00Block0805.size==256)=true := by decide +kernel
theorem rawFrame00Block0805_boundary_checked : decide (rawFrame00Block0804[rawFrame00Block0804.size-1]!.singletonWord < rawFrame00Block0805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0805_checked

theorem rawFrame00Block0806_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0806=true := by decide +kernel
theorem rawFrame00Block0806_size_checked : (rawFrame00Block0806.size==256)=true := by decide +kernel
theorem rawFrame00Block0806_boundary_checked : decide (rawFrame00Block0805[rawFrame00Block0805.size-1]!.singletonWord < rawFrame00Block0806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0806_checked

theorem rawFrame00Block0807_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0807=true := by decide +kernel
theorem rawFrame00Block0807_size_checked : (rawFrame00Block0807.size==256)=true := by decide +kernel
theorem rawFrame00Block0807_boundary_checked : decide (rawFrame00Block0806[rawFrame00Block0806.size-1]!.singletonWord < rawFrame00Block0807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0807_checked

theorem rawFrame00Block0808_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0808=true := by decide +kernel
theorem rawFrame00Block0808_size_checked : (rawFrame00Block0808.size==256)=true := by decide +kernel
theorem rawFrame00Block0808_boundary_checked : decide (rawFrame00Block0807[rawFrame00Block0807.size-1]!.singletonWord < rawFrame00Block0808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0808_checked

theorem rawFrame00Block0809_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0809=true := by decide +kernel
theorem rawFrame00Block0809_size_checked : (rawFrame00Block0809.size==256)=true := by decide +kernel
theorem rawFrame00Block0809_boundary_checked : decide (rawFrame00Block0808[rawFrame00Block0808.size-1]!.singletonWord < rawFrame00Block0809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0809_checked

theorem rawFrame00Block0810_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0810=true := by decide +kernel
theorem rawFrame00Block0810_size_checked : (rawFrame00Block0810.size==256)=true := by decide +kernel
theorem rawFrame00Block0810_boundary_checked : decide (rawFrame00Block0809[rawFrame00Block0809.size-1]!.singletonWord < rawFrame00Block0810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0810_checked

theorem rawFrame00Block0811_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0811=true := by decide +kernel
theorem rawFrame00Block0811_size_checked : (rawFrame00Block0811.size==256)=true := by decide +kernel
theorem rawFrame00Block0811_boundary_checked : decide (rawFrame00Block0810[rawFrame00Block0810.size-1]!.singletonWord < rawFrame00Block0811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0811_checked

theorem rawFrame00Block0812_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0812=true := by decide +kernel
theorem rawFrame00Block0812_size_checked : (rawFrame00Block0812.size==256)=true := by decide +kernel
theorem rawFrame00Block0812_boundary_checked : decide (rawFrame00Block0811[rawFrame00Block0811.size-1]!.singletonWord < rawFrame00Block0812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0812_checked

theorem rawFrame00Block0813_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0813=true := by decide +kernel
theorem rawFrame00Block0813_size_checked : (rawFrame00Block0813.size==256)=true := by decide +kernel
theorem rawFrame00Block0813_boundary_checked : decide (rawFrame00Block0812[rawFrame00Block0812.size-1]!.singletonWord < rawFrame00Block0813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0813_checked

theorem rawFrame00Block0814_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0814=true := by decide +kernel
theorem rawFrame00Block0814_size_checked : (rawFrame00Block0814.size==256)=true := by decide +kernel
theorem rawFrame00Block0814_boundary_checked : decide (rawFrame00Block0813[rawFrame00Block0813.size-1]!.singletonWord < rawFrame00Block0814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0814_checked

theorem rawFrame00Block0815_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0815=true := by decide +kernel
theorem rawFrame00Block0815_size_checked : (rawFrame00Block0815.size==256)=true := by decide +kernel
theorem rawFrame00Block0815_boundary_checked : decide (rawFrame00Block0814[rawFrame00Block0814.size-1]!.singletonWord < rawFrame00Block0815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0815_checked

theorem rawFrame00Block0816_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0816=true := by decide +kernel
theorem rawFrame00Block0816_size_checked : (rawFrame00Block0816.size==256)=true := by decide +kernel
theorem rawFrame00Block0816_boundary_checked : decide (rawFrame00Block0815[rawFrame00Block0815.size-1]!.singletonWord < rawFrame00Block0816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0816_checked

theorem rawFrame00Block0817_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0817=true := by decide +kernel
theorem rawFrame00Block0817_size_checked : (rawFrame00Block0817.size==256)=true := by decide +kernel
theorem rawFrame00Block0817_boundary_checked : decide (rawFrame00Block0816[rawFrame00Block0816.size-1]!.singletonWord < rawFrame00Block0817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0817_checked

theorem rawFrame00Block0818_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0818=true := by decide +kernel
theorem rawFrame00Block0818_size_checked : (rawFrame00Block0818.size==256)=true := by decide +kernel
theorem rawFrame00Block0818_boundary_checked : decide (rawFrame00Block0817[rawFrame00Block0817.size-1]!.singletonWord < rawFrame00Block0818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0818_checked

theorem rawFrame00Block0819_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0819=true := by decide +kernel
theorem rawFrame00Block0819_size_checked : (rawFrame00Block0819.size==256)=true := by decide +kernel
theorem rawFrame00Block0819_boundary_checked : decide (rawFrame00Block0818[rawFrame00Block0818.size-1]!.singletonWord < rawFrame00Block0819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0819_checked

theorem rawFrame00Block0820_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0820=true := by decide +kernel
theorem rawFrame00Block0820_size_checked : (rawFrame00Block0820.size==256)=true := by decide +kernel
theorem rawFrame00Block0820_boundary_checked : decide (rawFrame00Block0819[rawFrame00Block0819.size-1]!.singletonWord < rawFrame00Block0820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0820_checked

theorem rawFrame00Block0821_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0821=true := by decide +kernel
theorem rawFrame00Block0821_size_checked : (rawFrame00Block0821.size==256)=true := by decide +kernel
theorem rawFrame00Block0821_boundary_checked : decide (rawFrame00Block0820[rawFrame00Block0820.size-1]!.singletonWord < rawFrame00Block0821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0821_checked

theorem rawFrame00Block0822_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0822=true := by decide +kernel
theorem rawFrame00Block0822_size_checked : (rawFrame00Block0822.size==256)=true := by decide +kernel
theorem rawFrame00Block0822_boundary_checked : decide (rawFrame00Block0821[rawFrame00Block0821.size-1]!.singletonWord < rawFrame00Block0822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0822_checked

theorem rawFrame00Block0823_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0823=true := by decide +kernel
theorem rawFrame00Block0823_size_checked : (rawFrame00Block0823.size==256)=true := by decide +kernel
theorem rawFrame00Block0823_boundary_checked : decide (rawFrame00Block0822[rawFrame00Block0822.size-1]!.singletonWord < rawFrame00Block0823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0823_checked

theorem rawFrame00Block0824_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0824=true := by decide +kernel
theorem rawFrame00Block0824_size_checked : (rawFrame00Block0824.size==256)=true := by decide +kernel
theorem rawFrame00Block0824_boundary_checked : decide (rawFrame00Block0823[rawFrame00Block0823.size-1]!.singletonWord < rawFrame00Block0824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0824_checked

theorem rawFrame00Block0825_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0825=true := by decide +kernel
theorem rawFrame00Block0825_size_checked : (rawFrame00Block0825.size==256)=true := by decide +kernel
theorem rawFrame00Block0825_boundary_checked : decide (rawFrame00Block0824[rawFrame00Block0824.size-1]!.singletonWord < rawFrame00Block0825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0825_checked

theorem rawFrame00Block0826_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0826=true := by decide +kernel
theorem rawFrame00Block0826_size_checked : (rawFrame00Block0826.size==256)=true := by decide +kernel
theorem rawFrame00Block0826_boundary_checked : decide (rawFrame00Block0825[rawFrame00Block0825.size-1]!.singletonWord < rawFrame00Block0826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0826_checked

theorem rawFrame00Block0827_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0827=true := by decide +kernel
theorem rawFrame00Block0827_size_checked : (rawFrame00Block0827.size==256)=true := by decide +kernel
theorem rawFrame00Block0827_boundary_checked : decide (rawFrame00Block0826[rawFrame00Block0826.size-1]!.singletonWord < rawFrame00Block0827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0827_checked

theorem rawFrame00Block0828_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0828=true := by decide +kernel
theorem rawFrame00Block0828_size_checked : (rawFrame00Block0828.size==256)=true := by decide +kernel
theorem rawFrame00Block0828_boundary_checked : decide (rawFrame00Block0827[rawFrame00Block0827.size-1]!.singletonWord < rawFrame00Block0828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0828_checked

theorem rawFrame00Block0829_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0829=true := by decide +kernel
theorem rawFrame00Block0829_size_checked : (rawFrame00Block0829.size==256)=true := by decide +kernel
theorem rawFrame00Block0829_boundary_checked : decide (rawFrame00Block0828[rawFrame00Block0828.size-1]!.singletonWord < rawFrame00Block0829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0829_checked

theorem rawFrame00Block0830_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0830=true := by decide +kernel
theorem rawFrame00Block0830_size_checked : (rawFrame00Block0830.size==256)=true := by decide +kernel
theorem rawFrame00Block0830_boundary_checked : decide (rawFrame00Block0829[rawFrame00Block0829.size-1]!.singletonWord < rawFrame00Block0830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0830_checked

theorem rawFrame00Block0831_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0831=true := by decide +kernel
theorem rawFrame00Block0831_size_checked : (rawFrame00Block0831.size==256)=true := by decide +kernel
theorem rawFrame00Block0831_boundary_checked : decide (rawFrame00Block0830[rawFrame00Block0830.size-1]!.singletonWord < rawFrame00Block0831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0831_checked

end TanukiP62.RawSyndromeCover.CertificateData
