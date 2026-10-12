import P_6_2.output_graph_branch_cover_verification.DirectForwardData
import P_6_2.output_graph_branch_cover_verification.DirectInverseDataCorrected
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressData
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_branch_cover_verification.DirectTransportChecks
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
open OutputGraphVerification RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def directRecordCheck (family localIndex : Nat) : Bool :=
  let vertex:=familyOffsets[family]!+localIndex
  let forward:=getDirectTransport vertex
  directTransportCheck family vertex (getRawFrame family) (getNormalizedTarget family localIndex)
    forward (DirectInverseData.getDirectInverse vertex)
    (OutputGraphObstruction.CertificateData.getCodeAddress forward.representative)
def directBlockCheck (family start count : Nat) : Bool :=
  (List.range count).all (fun k => directRecordCheck family (start+k))
theorem checked_direct_block (family start count : Nat)
    (h : directBlockCheck family start count=true) (k : Nat) (hk : k<count) :
    directRecordCheck family (start+k)=true :=
  (List.all_eq_true.mp h) k (List.mem_range.mpr hk)
theorem family_all_of_blocks (family count : Nat)
    (h : ∀ b : Nat,b<(count+63)/64 →
      directBlockCheck family (64*b) (min 64 (count-64*b))=true)
    (i : Nat) (hi : i<count) : directRecordCheck family i=true := by
  have hb : i/64<(count+63)/64 := by omega
  have hk : i%64<min 64 (count-64*(i/64)) := by omega
  have he : 64*(i/64)+i%64=i := by omega
  simpa only [he] using checked_direct_block family (64*(i/64)) _ (h (i/64) hb) (i%64) hk
theorem family_lengths_check : (List.range 14).all
    (fun family => targetLengths[family]! == familyCounts[family]!)=true := by decide +kernel
#print axioms checked_direct_block
#print axioms family_all_of_blocks
#print axioms family_lengths_check
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
