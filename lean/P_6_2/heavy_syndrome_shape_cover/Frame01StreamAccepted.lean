import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame01
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot01_0000
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilotBoundaries01

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame01_blocks_checked (b : Nat) : blockCheck false 1 (heavyFrame01Block b)=true := by
  by_cases hb : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck false 1 heavyFrame01Block0000=true
    exact Agent4Pilot.frame01_block0000
  ·
    rw [heavyFrame01Block,if_neg hb]
    rfl

theorem frame01_blocks_size (b : Nat) (hb : 256*b<31) : (heavyFrame01Block b).size=min 256 (31-256*b) := by
  have bound : b<1 := by omega
  have he : b=0 := by omega
  subst b
  change heavyFrame01Block0000.size=31
  exact Agent4Pilot.frame01_size0000

theorem frame01_blocks_boundary (b : Nat) (hb : 256*(b+1)<31) :
    recordKey false (heavyFrame01Block b)[255]!<recordKey false (heavyFrame01Block (b+1))[0]! := by
  omega

theorem frame01_stream : FiniteCertificateBlocks.CheckedStream 31 heavyFrame01Block (recordCheck false 1) (recordKey false) := by
  refine ⟨frame01_blocks_size,?_,?_,frame01_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame01_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame01_blocks_checked b) i hi

theorem frame01_accepted : AcceptedFrame false 1 31 (fun i => FiniteCertificateBlocks.get heavyFrame01Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame01_stream
  decide +kernel

#print axioms frame01_stream
#print axioms frame01_accepted

end TanukiP62.HeavyShapeCover.CertificateData
