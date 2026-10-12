import P_6_2.heavy_syndrome_shape_cover.Frame07Part000
import P_6_2.heavy_syndrome_shape_cover.Checks

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem heavyFrame07Block0000_checked : blockCheck true 2 heavyFrame07Block0000=true := by decide +kernel
theorem heavyFrame07Block0000_size_checked : (heavyFrame07Block0000.size == 256)=true := by decide +kernel
#print axioms heavyFrame07Block0000_checked

theorem heavyFrame07Block0001_checked : blockCheck true 2 heavyFrame07Block0001=true := by decide +kernel
theorem heavyFrame07Block0001_size_checked : (heavyFrame07Block0001.size == 256)=true := by decide +kernel
theorem heavyFrame07Block0001_boundary_checked : decide (recordKey true heavyFrame07Block0000[heavyFrame07Block0000.size-1]! < recordKey true heavyFrame07Block0001[0]!)=true := by decide +kernel
#print axioms heavyFrame07Block0001_checked

theorem heavyFrame07Block0002_checked : blockCheck true 2 heavyFrame07Block0002=true := by decide +kernel
theorem heavyFrame07Block0002_size_checked : (heavyFrame07Block0002.size == 256)=true := by decide +kernel
theorem heavyFrame07Block0002_boundary_checked : decide (recordKey true heavyFrame07Block0001[heavyFrame07Block0001.size-1]! < recordKey true heavyFrame07Block0002[0]!)=true := by decide +kernel
#print axioms heavyFrame07Block0002_checked

theorem heavyFrame07Block0003_checked : blockCheck true 2 heavyFrame07Block0003=true := by decide +kernel
theorem heavyFrame07Block0003_size_checked : (heavyFrame07Block0003.size == 162)=true := by decide +kernel
theorem heavyFrame07Block0003_boundary_checked : decide (recordKey true heavyFrame07Block0002[heavyFrame07Block0002.size-1]! < recordKey true heavyFrame07Block0003[0]!)=true := by decide +kernel
#print axioms heavyFrame07Block0003_checked

end TanukiP62.HeavyShapeCover.CertificateData
