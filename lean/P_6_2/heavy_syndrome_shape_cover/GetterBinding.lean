import P_6_2.heavy_syndrome_shape_cover.DataChunks
import P_6_2.heavy_syndrome_shape_cover.StreamChecks

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem heavy_record_get_eq (frame i : Nat) :
    getHeavyRecord frame i=FiniteCertificateBlocks.get (heavyBlock frame) i := by
  simp only [getHeavyRecord,FiniteCertificateBlocks.get,Array.getElem!_eq_getD]

#print axioms heavy_record_get_eq
end TanukiP62.HeavyShapeCover.CertificateData
