import P_6_2.heavy_syndrome_shape_cover.Frame09Part000
import P_6_2.heavy_syndrome_shape_cover.Checks

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem heavyFrame09Block0000_checked : blockCheck true 4 heavyFrame09Block0000=true := by decide +kernel
theorem heavyFrame09Block0000_size_checked : (heavyFrame09Block0000.size == 256)=true := by decide +kernel
#print axioms heavyFrame09Block0000_checked

theorem heavyFrame09Block0001_checked : blockCheck true 4 heavyFrame09Block0001=true := by decide +kernel
theorem heavyFrame09Block0001_size_checked : (heavyFrame09Block0001.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0001_boundary_checked : decide (recordKey true heavyFrame09Block0000[heavyFrame09Block0000.size-1]! < recordKey true heavyFrame09Block0001[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0001_checked

theorem heavyFrame09Block0002_checked : blockCheck true 4 heavyFrame09Block0002=true := by decide +kernel
theorem heavyFrame09Block0002_size_checked : (heavyFrame09Block0002.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0002_boundary_checked : decide (recordKey true heavyFrame09Block0001[heavyFrame09Block0001.size-1]! < recordKey true heavyFrame09Block0002[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0002_checked

theorem heavyFrame09Block0003_checked : blockCheck true 4 heavyFrame09Block0003=true := by decide +kernel
theorem heavyFrame09Block0003_size_checked : (heavyFrame09Block0003.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0003_boundary_checked : decide (recordKey true heavyFrame09Block0002[heavyFrame09Block0002.size-1]! < recordKey true heavyFrame09Block0003[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0003_checked

theorem heavyFrame09Block0004_checked : blockCheck true 4 heavyFrame09Block0004=true := by decide +kernel
theorem heavyFrame09Block0004_size_checked : (heavyFrame09Block0004.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0004_boundary_checked : decide (recordKey true heavyFrame09Block0003[heavyFrame09Block0003.size-1]! < recordKey true heavyFrame09Block0004[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0004_checked

theorem heavyFrame09Block0005_checked : blockCheck true 4 heavyFrame09Block0005=true := by decide +kernel
theorem heavyFrame09Block0005_size_checked : (heavyFrame09Block0005.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0005_boundary_checked : decide (recordKey true heavyFrame09Block0004[heavyFrame09Block0004.size-1]! < recordKey true heavyFrame09Block0005[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0005_checked

theorem heavyFrame09Block0006_checked : blockCheck true 4 heavyFrame09Block0006=true := by decide +kernel
theorem heavyFrame09Block0006_size_checked : (heavyFrame09Block0006.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0006_boundary_checked : decide (recordKey true heavyFrame09Block0005[heavyFrame09Block0005.size-1]! < recordKey true heavyFrame09Block0006[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0006_checked

theorem heavyFrame09Block0007_checked : blockCheck true 4 heavyFrame09Block0007=true := by decide +kernel
theorem heavyFrame09Block0007_size_checked : (heavyFrame09Block0007.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0007_boundary_checked : decide (recordKey true heavyFrame09Block0006[heavyFrame09Block0006.size-1]! < recordKey true heavyFrame09Block0007[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0007_checked

theorem heavyFrame09Block0008_checked : blockCheck true 4 heavyFrame09Block0008=true := by decide +kernel
theorem heavyFrame09Block0008_size_checked : (heavyFrame09Block0008.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0008_boundary_checked : decide (recordKey true heavyFrame09Block0007[heavyFrame09Block0007.size-1]! < recordKey true heavyFrame09Block0008[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0008_checked

theorem heavyFrame09Block0009_checked : blockCheck true 4 heavyFrame09Block0009=true := by decide +kernel
theorem heavyFrame09Block0009_size_checked : (heavyFrame09Block0009.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0009_boundary_checked : decide (recordKey true heavyFrame09Block0008[heavyFrame09Block0008.size-1]! < recordKey true heavyFrame09Block0009[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0009_checked

theorem heavyFrame09Block0010_checked : blockCheck true 4 heavyFrame09Block0010=true := by decide +kernel
theorem heavyFrame09Block0010_size_checked : (heavyFrame09Block0010.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0010_boundary_checked : decide (recordKey true heavyFrame09Block0009[heavyFrame09Block0009.size-1]! < recordKey true heavyFrame09Block0010[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0010_checked

theorem heavyFrame09Block0011_checked : blockCheck true 4 heavyFrame09Block0011=true := by decide +kernel
theorem heavyFrame09Block0011_size_checked : (heavyFrame09Block0011.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0011_boundary_checked : decide (recordKey true heavyFrame09Block0010[heavyFrame09Block0010.size-1]! < recordKey true heavyFrame09Block0011[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0011_checked

theorem heavyFrame09Block0012_checked : blockCheck true 4 heavyFrame09Block0012=true := by decide +kernel
theorem heavyFrame09Block0012_size_checked : (heavyFrame09Block0012.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0012_boundary_checked : decide (recordKey true heavyFrame09Block0011[heavyFrame09Block0011.size-1]! < recordKey true heavyFrame09Block0012[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0012_checked

theorem heavyFrame09Block0013_checked : blockCheck true 4 heavyFrame09Block0013=true := by decide +kernel
theorem heavyFrame09Block0013_size_checked : (heavyFrame09Block0013.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0013_boundary_checked : decide (recordKey true heavyFrame09Block0012[heavyFrame09Block0012.size-1]! < recordKey true heavyFrame09Block0013[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0013_checked

theorem heavyFrame09Block0014_checked : blockCheck true 4 heavyFrame09Block0014=true := by decide +kernel
theorem heavyFrame09Block0014_size_checked : (heavyFrame09Block0014.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0014_boundary_checked : decide (recordKey true heavyFrame09Block0013[heavyFrame09Block0013.size-1]! < recordKey true heavyFrame09Block0014[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0014_checked

theorem heavyFrame09Block0015_checked : blockCheck true 4 heavyFrame09Block0015=true := by decide +kernel
theorem heavyFrame09Block0015_size_checked : (heavyFrame09Block0015.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0015_boundary_checked : decide (recordKey true heavyFrame09Block0014[heavyFrame09Block0014.size-1]! < recordKey true heavyFrame09Block0015[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0015_checked

theorem heavyFrame09Block0016_checked : blockCheck true 4 heavyFrame09Block0016=true := by decide +kernel
theorem heavyFrame09Block0016_size_checked : (heavyFrame09Block0016.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0016_boundary_checked : decide (recordKey true heavyFrame09Block0015[heavyFrame09Block0015.size-1]! < recordKey true heavyFrame09Block0016[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0016_checked

theorem heavyFrame09Block0017_checked : blockCheck true 4 heavyFrame09Block0017=true := by decide +kernel
theorem heavyFrame09Block0017_size_checked : (heavyFrame09Block0017.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0017_boundary_checked : decide (recordKey true heavyFrame09Block0016[heavyFrame09Block0016.size-1]! < recordKey true heavyFrame09Block0017[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0017_checked

theorem heavyFrame09Block0018_checked : blockCheck true 4 heavyFrame09Block0018=true := by decide +kernel
theorem heavyFrame09Block0018_size_checked : (heavyFrame09Block0018.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0018_boundary_checked : decide (recordKey true heavyFrame09Block0017[heavyFrame09Block0017.size-1]! < recordKey true heavyFrame09Block0018[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0018_checked

theorem heavyFrame09Block0019_checked : blockCheck true 4 heavyFrame09Block0019=true := by decide +kernel
theorem heavyFrame09Block0019_size_checked : (heavyFrame09Block0019.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0019_boundary_checked : decide (recordKey true heavyFrame09Block0018[heavyFrame09Block0018.size-1]! < recordKey true heavyFrame09Block0019[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0019_checked

theorem heavyFrame09Block0020_checked : blockCheck true 4 heavyFrame09Block0020=true := by decide +kernel
theorem heavyFrame09Block0020_size_checked : (heavyFrame09Block0020.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0020_boundary_checked : decide (recordKey true heavyFrame09Block0019[heavyFrame09Block0019.size-1]! < recordKey true heavyFrame09Block0020[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0020_checked

theorem heavyFrame09Block0021_checked : blockCheck true 4 heavyFrame09Block0021=true := by decide +kernel
theorem heavyFrame09Block0021_size_checked : (heavyFrame09Block0021.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0021_boundary_checked : decide (recordKey true heavyFrame09Block0020[heavyFrame09Block0020.size-1]! < recordKey true heavyFrame09Block0021[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0021_checked

theorem heavyFrame09Block0022_checked : blockCheck true 4 heavyFrame09Block0022=true := by decide +kernel
theorem heavyFrame09Block0022_size_checked : (heavyFrame09Block0022.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0022_boundary_checked : decide (recordKey true heavyFrame09Block0021[heavyFrame09Block0021.size-1]! < recordKey true heavyFrame09Block0022[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0022_checked

theorem heavyFrame09Block0023_checked : blockCheck true 4 heavyFrame09Block0023=true := by decide +kernel
theorem heavyFrame09Block0023_size_checked : (heavyFrame09Block0023.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0023_boundary_checked : decide (recordKey true heavyFrame09Block0022[heavyFrame09Block0022.size-1]! < recordKey true heavyFrame09Block0023[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0023_checked

theorem heavyFrame09Block0024_checked : blockCheck true 4 heavyFrame09Block0024=true := by decide +kernel
theorem heavyFrame09Block0024_size_checked : (heavyFrame09Block0024.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0024_boundary_checked : decide (recordKey true heavyFrame09Block0023[heavyFrame09Block0023.size-1]! < recordKey true heavyFrame09Block0024[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0024_checked

theorem heavyFrame09Block0025_checked : blockCheck true 4 heavyFrame09Block0025=true := by decide +kernel
theorem heavyFrame09Block0025_size_checked : (heavyFrame09Block0025.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0025_boundary_checked : decide (recordKey true heavyFrame09Block0024[heavyFrame09Block0024.size-1]! < recordKey true heavyFrame09Block0025[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0025_checked

theorem heavyFrame09Block0026_checked : blockCheck true 4 heavyFrame09Block0026=true := by decide +kernel
theorem heavyFrame09Block0026_size_checked : (heavyFrame09Block0026.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0026_boundary_checked : decide (recordKey true heavyFrame09Block0025[heavyFrame09Block0025.size-1]! < recordKey true heavyFrame09Block0026[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0026_checked

theorem heavyFrame09Block0027_checked : blockCheck true 4 heavyFrame09Block0027=true := by decide +kernel
theorem heavyFrame09Block0027_size_checked : (heavyFrame09Block0027.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0027_boundary_checked : decide (recordKey true heavyFrame09Block0026[heavyFrame09Block0026.size-1]! < recordKey true heavyFrame09Block0027[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0027_checked

theorem heavyFrame09Block0028_checked : blockCheck true 4 heavyFrame09Block0028=true := by decide +kernel
theorem heavyFrame09Block0028_size_checked : (heavyFrame09Block0028.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0028_boundary_checked : decide (recordKey true heavyFrame09Block0027[heavyFrame09Block0027.size-1]! < recordKey true heavyFrame09Block0028[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0028_checked

theorem heavyFrame09Block0029_checked : blockCheck true 4 heavyFrame09Block0029=true := by decide +kernel
theorem heavyFrame09Block0029_size_checked : (heavyFrame09Block0029.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0029_boundary_checked : decide (recordKey true heavyFrame09Block0028[heavyFrame09Block0028.size-1]! < recordKey true heavyFrame09Block0029[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0029_checked

theorem heavyFrame09Block0030_checked : blockCheck true 4 heavyFrame09Block0030=true := by decide +kernel
theorem heavyFrame09Block0030_size_checked : (heavyFrame09Block0030.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0030_boundary_checked : decide (recordKey true heavyFrame09Block0029[heavyFrame09Block0029.size-1]! < recordKey true heavyFrame09Block0030[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0030_checked

theorem heavyFrame09Block0031_checked : blockCheck true 4 heavyFrame09Block0031=true := by decide +kernel
theorem heavyFrame09Block0031_size_checked : (heavyFrame09Block0031.size == 256)=true := by decide +kernel
theorem heavyFrame09Block0031_boundary_checked : decide (recordKey true heavyFrame09Block0030[heavyFrame09Block0030.size-1]! < recordKey true heavyFrame09Block0031[0]!)=true := by decide +kernel
#print axioms heavyFrame09Block0031_checked

end TanukiP62.HeavyShapeCover.CertificateData
