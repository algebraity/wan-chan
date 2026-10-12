import P_6_2.heavy_syndrome_shape_cover.Frame03Part000
import P_6_2.heavy_syndrome_shape_cover.Checks
namespace TanukiP62.HeavyShapeCover.Agent4Pilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem frame03_size0000 : CertificateData.heavyFrame03Block0000.size = 256 := by decide +kernel
#print axioms frame03_size0000
theorem frame03_size0001 : CertificateData.heavyFrame03Block0001.size = 256 := by decide +kernel
#print axioms frame03_size0001
theorem frame03_size0002 : CertificateData.heavyFrame03Block0002.size = 256 := by decide +kernel
#print axioms frame03_size0002
theorem frame03_size0003 : CertificateData.heavyFrame03Block0003.size = 256 := by decide +kernel
#print axioms frame03_size0003
theorem frame03_size0004 : CertificateData.heavyFrame03Block0004.size = 256 := by decide +kernel
#print axioms frame03_size0004
theorem frame03_size0005 : CertificateData.heavyFrame03Block0005.size = 256 := by decide +kernel
#print axioms frame03_size0005
theorem frame03_size0006 : CertificateData.heavyFrame03Block0006.size = 256 := by decide +kernel
#print axioms frame03_size0006
theorem frame03_size0007 : CertificateData.heavyFrame03Block0007.size = 256 := by decide +kernel
#print axioms frame03_size0007
theorem frame03_size0008 : CertificateData.heavyFrame03Block0008.size = 256 := by decide +kernel
#print axioms frame03_size0008
theorem frame03_size0009 : CertificateData.heavyFrame03Block0009.size = 256 := by decide +kernel
#print axioms frame03_size0009
theorem frame03_size0010 : CertificateData.heavyFrame03Block0010.size = 256 := by decide +kernel
#print axioms frame03_size0010
theorem frame03_size0011 : CertificateData.heavyFrame03Block0011.size = 256 := by decide +kernel
#print axioms frame03_size0011
theorem frame03_size0012 : CertificateData.heavyFrame03Block0012.size = 256 := by decide +kernel
#print axioms frame03_size0012
theorem frame03_size0013 : CertificateData.heavyFrame03Block0013.size = 256 := by decide +kernel
#print axioms frame03_size0013
theorem frame03_size0014 : CertificateData.heavyFrame03Block0014.size = 256 := by decide +kernel
#print axioms frame03_size0014
theorem frame03_size0015 : CertificateData.heavyFrame03Block0015.size = 256 := by decide +kernel
#print axioms frame03_size0015
theorem frame03_size0016 : CertificateData.heavyFrame03Block0016.size = 256 := by decide +kernel
#print axioms frame03_size0016
theorem frame03_size0017 : CertificateData.heavyFrame03Block0017.size = 143 := by decide +kernel
#print axioms frame03_size0017
theorem frame03_boundary0000 : decide (recordKey false CertificateData.heavyFrame03Block0000[CertificateData.heavyFrame03Block0000.size-1]! < recordKey false CertificateData.heavyFrame03Block0001[0]!) = true := by decide +kernel
#print axioms frame03_boundary0000
theorem frame03_boundary0001 : decide (recordKey false CertificateData.heavyFrame03Block0001[CertificateData.heavyFrame03Block0001.size-1]! < recordKey false CertificateData.heavyFrame03Block0002[0]!) = true := by decide +kernel
#print axioms frame03_boundary0001
theorem frame03_boundary0002 : decide (recordKey false CertificateData.heavyFrame03Block0002[CertificateData.heavyFrame03Block0002.size-1]! < recordKey false CertificateData.heavyFrame03Block0003[0]!) = true := by decide +kernel
#print axioms frame03_boundary0002
theorem frame03_boundary0003 : decide (recordKey false CertificateData.heavyFrame03Block0003[CertificateData.heavyFrame03Block0003.size-1]! < recordKey false CertificateData.heavyFrame03Block0004[0]!) = true := by decide +kernel
#print axioms frame03_boundary0003
theorem frame03_boundary0004 : decide (recordKey false CertificateData.heavyFrame03Block0004[CertificateData.heavyFrame03Block0004.size-1]! < recordKey false CertificateData.heavyFrame03Block0005[0]!) = true := by decide +kernel
#print axioms frame03_boundary0004
theorem frame03_boundary0005 : decide (recordKey false CertificateData.heavyFrame03Block0005[CertificateData.heavyFrame03Block0005.size-1]! < recordKey false CertificateData.heavyFrame03Block0006[0]!) = true := by decide +kernel
#print axioms frame03_boundary0005
theorem frame03_boundary0006 : decide (recordKey false CertificateData.heavyFrame03Block0006[CertificateData.heavyFrame03Block0006.size-1]! < recordKey false CertificateData.heavyFrame03Block0007[0]!) = true := by decide +kernel
#print axioms frame03_boundary0006
theorem frame03_boundary0007 : decide (recordKey false CertificateData.heavyFrame03Block0007[CertificateData.heavyFrame03Block0007.size-1]! < recordKey false CertificateData.heavyFrame03Block0008[0]!) = true := by decide +kernel
#print axioms frame03_boundary0007
theorem frame03_boundary0008 : decide (recordKey false CertificateData.heavyFrame03Block0008[CertificateData.heavyFrame03Block0008.size-1]! < recordKey false CertificateData.heavyFrame03Block0009[0]!) = true := by decide +kernel
#print axioms frame03_boundary0008
theorem frame03_boundary0009 : decide (recordKey false CertificateData.heavyFrame03Block0009[CertificateData.heavyFrame03Block0009.size-1]! < recordKey false CertificateData.heavyFrame03Block0010[0]!) = true := by decide +kernel
#print axioms frame03_boundary0009
theorem frame03_boundary0010 : decide (recordKey false CertificateData.heavyFrame03Block0010[CertificateData.heavyFrame03Block0010.size-1]! < recordKey false CertificateData.heavyFrame03Block0011[0]!) = true := by decide +kernel
#print axioms frame03_boundary0010
theorem frame03_boundary0011 : decide (recordKey false CertificateData.heavyFrame03Block0011[CertificateData.heavyFrame03Block0011.size-1]! < recordKey false CertificateData.heavyFrame03Block0012[0]!) = true := by decide +kernel
#print axioms frame03_boundary0011
theorem frame03_boundary0012 : decide (recordKey false CertificateData.heavyFrame03Block0012[CertificateData.heavyFrame03Block0012.size-1]! < recordKey false CertificateData.heavyFrame03Block0013[0]!) = true := by decide +kernel
#print axioms frame03_boundary0012
theorem frame03_boundary0013 : decide (recordKey false CertificateData.heavyFrame03Block0013[CertificateData.heavyFrame03Block0013.size-1]! < recordKey false CertificateData.heavyFrame03Block0014[0]!) = true := by decide +kernel
#print axioms frame03_boundary0013
theorem frame03_boundary0014 : decide (recordKey false CertificateData.heavyFrame03Block0014[CertificateData.heavyFrame03Block0014.size-1]! < recordKey false CertificateData.heavyFrame03Block0015[0]!) = true := by decide +kernel
#print axioms frame03_boundary0014
theorem frame03_boundary0015 : decide (recordKey false CertificateData.heavyFrame03Block0015[CertificateData.heavyFrame03Block0015.size-1]! < recordKey false CertificateData.heavyFrame03Block0016[0]!) = true := by decide +kernel
#print axioms frame03_boundary0015
theorem frame03_boundary0016 : decide (recordKey false CertificateData.heavyFrame03Block0016[CertificateData.heavyFrame03Block0016.size-1]! < recordKey false CertificateData.heavyFrame03Block0017[0]!) = true := by decide +kernel
#print axioms frame03_boundary0016
end TanukiP62.HeavyShapeCover.Agent4Pilot
