import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame06
import P_6_2.heavy_syndrome_shape_cover.Frame06Part000Acceptance

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame06_blocks_checked (b : Nat) : blockCheck true 1 (heavyFrame06Block b)=true := by
  by_cases hb : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck true 1 heavyFrame06Block0000=true
    exact heavyFrame06Block0000_checked
  ·
    rw [heavyFrame06Block,if_neg hb]
    rfl

theorem frame06_blocks_size (b : Nat) (hb : 256*b<31) : (heavyFrame06Block b).size=min 256 (31-256*b) := by
  have bound : b<1 := by omega
  have he : b=0 := by omega
  subst b
  change heavyFrame06Block0000.size=31
  exact (beq_iff_eq.mp heavyFrame06Block0000_size_checked)

theorem frame06_blocks_boundary (b : Nat) (hb : 256*(b+1)<31) :
    recordKey true (heavyFrame06Block b)[255]!<recordKey true (heavyFrame06Block (b+1))[0]! := by
  omega

theorem frame06_stream : FiniteCertificateBlocks.CheckedStream 31 heavyFrame06Block (recordCheck true 1) (recordKey true) := by
  refine ⟨frame06_blocks_size,?_,?_,frame06_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame06_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame06_blocks_checked b) i hi

theorem frame06_accepted : AcceptedFrame true 1 31 (fun i => FiniteCertificateBlocks.get heavyFrame06Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame06_stream
  decide +kernel

#print axioms frame06_stream
#print axioms frame06_accepted

end TanukiP62.HeavyShapeCover.CertificateData
