import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame00
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot00_0000
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilotBoundaries00

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame00_blocks_checked (b : Nat) : blockCheck false 0 (heavyFrame00Block b)=true := by
  by_cases hb : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck false 0 heavyFrame00Block0000=true
    exact Agent4Pilot.frame00_block0000
  ·
    rw [heavyFrame00Block,if_neg hb]
    rfl

theorem frame00_blocks_size (b : Nat) (hb : 256*b<1) : (heavyFrame00Block b).size=min 256 (1-256*b) := by
  have bound : b<1 := by omega
  have he : b=0 := by omega
  subst b
  change heavyFrame00Block0000.size=1
  exact Agent4Pilot.frame00_size0000

theorem frame00_blocks_boundary (b : Nat) (hb : 256*(b+1)<1) :
    recordKey false (heavyFrame00Block b)[255]!<recordKey false (heavyFrame00Block (b+1))[0]! := by
  omega

theorem frame00_stream : FiniteCertificateBlocks.CheckedStream 1 heavyFrame00Block (recordCheck false 0) (recordKey false) := by
  refine ⟨frame00_blocks_size,?_,?_,frame00_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame00_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame00_blocks_checked b) i hi

theorem frame00_accepted : AcceptedFrame false 0 1 (fun i => FiniteCertificateBlocks.get heavyFrame00Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame00_stream
  decide +kernel

#print axioms frame00_stream
#print axioms frame00_accepted

end TanukiP62.HeavyShapeCover.CertificateData
