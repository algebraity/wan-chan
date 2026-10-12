import P_6_2.heavy_syndrome_shape_cover.Frame09Part015
import P_6_2.heavy_syndrome_shape_cover.Checks
import P_6_2.heavy_syndrome_shape_cover.Frame09Part014

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem heavyFrame09Block0480_checked : blockCheck true 4 heavyFrame09Block0480=true := by decide +kernel
theorem heavyFrame09Block0480_size_checked : (heavyFrame09Block0480.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0480_boundary_checked : decide (recordKey true heavyFrame09Block0479[heavyFrame09Block0479.size-1]! < recordKey true heavyFrame09Block0480[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0480_checked

theorem heavyFrame09Block0481_checked : blockCheck true 4 heavyFrame09Block0481=true := by decide +kernel
theorem heavyFrame09Block0481_size_checked : (heavyFrame09Block0481.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0481_boundary_checked : decide (recordKey true heavyFrame09Block0480[heavyFrame09Block0480.size-1]! < recordKey true heavyFrame09Block0481[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0481_checked

theorem heavyFrame09Block0482_checked : blockCheck true 4 heavyFrame09Block0482=true := by decide +kernel
theorem heavyFrame09Block0482_size_checked : (heavyFrame09Block0482.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0482_boundary_checked : decide (recordKey true heavyFrame09Block0481[heavyFrame09Block0481.size-1]! < recordKey true heavyFrame09Block0482[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0482_checked

theorem heavyFrame09Block0483_checked : blockCheck true 4 heavyFrame09Block0483=true := by decide +kernel
theorem heavyFrame09Block0483_size_checked : (heavyFrame09Block0483.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0483_boundary_checked : decide (recordKey true heavyFrame09Block0482[heavyFrame09Block0482.size-1]! < recordKey true heavyFrame09Block0483[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0483_checked

theorem heavyFrame09Block0484_checked : blockCheck true 4 heavyFrame09Block0484=true := by decide +kernel
theorem heavyFrame09Block0484_size_checked : (heavyFrame09Block0484.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0484_boundary_checked : decide (recordKey true heavyFrame09Block0483[heavyFrame09Block0483.size-1]! < recordKey true heavyFrame09Block0484[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0484_checked

theorem heavyFrame09Block0485_checked : blockCheck true 4 heavyFrame09Block0485=true := by decide +kernel
theorem heavyFrame09Block0485_size_checked : (heavyFrame09Block0485.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0485_boundary_checked : decide (recordKey true heavyFrame09Block0484[heavyFrame09Block0484.size-1]! < recordKey true heavyFrame09Block0485[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0485_checked

theorem heavyFrame09Block0486_checked : blockCheck true 4 heavyFrame09Block0486=true := by decide +kernel
theorem heavyFrame09Block0486_size_checked : (heavyFrame09Block0486.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0486_boundary_checked : decide (recordKey true heavyFrame09Block0485[heavyFrame09Block0485.size-1]! < recordKey true heavyFrame09Block0486[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0486_checked

theorem heavyFrame09Block0487_checked : blockCheck true 4 heavyFrame09Block0487=true := by decide +kernel
theorem heavyFrame09Block0487_size_checked : (heavyFrame09Block0487.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0487_boundary_checked : decide (recordKey true heavyFrame09Block0486[heavyFrame09Block0486.size-1]! < recordKey true heavyFrame09Block0487[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0487_checked

theorem heavyFrame09Block0488_checked : blockCheck true 4 heavyFrame09Block0488=true := by decide +kernel
theorem heavyFrame09Block0488_size_checked : (heavyFrame09Block0488.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0488_boundary_checked : decide (recordKey true heavyFrame09Block0487[heavyFrame09Block0487.size-1]! < recordKey true heavyFrame09Block0488[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0488_checked

theorem heavyFrame09Block0489_checked : blockCheck true 4 heavyFrame09Block0489=true := by decide +kernel
theorem heavyFrame09Block0489_size_checked : (heavyFrame09Block0489.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0489_boundary_checked : decide (recordKey true heavyFrame09Block0488[heavyFrame09Block0488.size-1]! < recordKey true heavyFrame09Block0489[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0489_checked

theorem heavyFrame09Block0490_checked : blockCheck true 4 heavyFrame09Block0490=true := by decide +kernel
theorem heavyFrame09Block0490_size_checked : (heavyFrame09Block0490.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0490_boundary_checked : decide (recordKey true heavyFrame09Block0489[heavyFrame09Block0489.size-1]! < recordKey true heavyFrame09Block0490[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0490_checked

theorem heavyFrame09Block0491_checked : blockCheck true 4 heavyFrame09Block0491=true := by decide +kernel
theorem heavyFrame09Block0491_size_checked : (heavyFrame09Block0491.size == 164)=true := by decide +kernel
theorem heavyFrame09Block0491_boundary_checked : decide (recordKey true heavyFrame09Block0490[heavyFrame09Block0490.size-1]! < recordKey true heavyFrame09Block0491[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0491_checked

end TanukiP62.HeavyShapeCover.CertificateData
