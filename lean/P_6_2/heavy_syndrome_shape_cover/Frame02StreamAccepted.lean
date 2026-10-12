import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame02
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot02_0000
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot02_0001
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilotBoundaries02

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame02_blocks_checked (b : Nat) : blockCheck false 2 (heavyFrame02Block b)=true := by
  by_cases hb : b<2
  ·
    by_cases h0_2 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck false 2 heavyFrame02Block0000=true
      exact Agent4Pilot.frame02_block0000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck false 2 heavyFrame02Block0001=true
      exact Agent4Pilot.frame02_block0001
  ·
    rw [heavyFrame02Block,if_neg hb]
    rfl

theorem frame02_blocks_size (b : Nat) (hb : 256*b<465) : (heavyFrame02Block b).size=min 256 (465-256*b) := by
  have bound : b<2 := by omega
  by_cases h0_2 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change heavyFrame02Block0000.size=256
    exact Agent4Pilot.frame02_size0000
  ·
    have he : b=1 := by omega
    subst b
    change heavyFrame02Block0001.size=209
    exact Agent4Pilot.frame02_size0001

theorem frame02_blocks_boundary (b : Nat) (hb : 256*(b+1)<465) :
    recordKey false (heavyFrame02Block b)[255]!<recordKey false (heavyFrame02Block (b+1))[0]! := by
  have bound : b<1 := by omega
  have he : b=0 := by omega
  subst b
  change recordKey false heavyFrame02Block0000[255]!<recordKey false heavyFrame02Block0001[0]!
  have h := of_decide_eq_true Agent4Pilot.frame02_boundary0000
  rw [Agent4Pilot.frame02_size0000] at h
  exact h

theorem frame02_stream : FiniteCertificateBlocks.CheckedStream 465 heavyFrame02Block (recordCheck false 2) (recordKey false) := by
  refine ⟨frame02_blocks_size,?_,?_,frame02_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame02_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame02_blocks_checked b) i hi

theorem frame02_accepted : AcceptedFrame false 2 465 (fun i => FiniteCertificateBlocks.get heavyFrame02Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame02_stream
  decide +kernel

#print axioms frame02_stream
#print axioms frame02_accepted

end TanukiP62.HeavyShapeCover.CertificateData
