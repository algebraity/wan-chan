import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame03
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0000
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0001
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0002
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0003
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0004
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0005
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0006
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0007
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0008
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0009
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0010
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0011
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0012
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0013
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0014
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0015
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0016
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilot03_0017
import P_6_2.heavy_syndrome_shape_cover.Agent4HeavyPilotBoundaries03

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame03_blocks_checked (b : Nat) : blockCheck false 3 (heavyFrame03Block b)=true := by
  by_cases hb : b<18
  ·
    by_cases h0_18 : b<9
    ·
      by_cases h0_9 : b<4
      ·
        by_cases h0_4 : b<2
        ·
          by_cases h0_2 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0000=true
            exact Agent4Pilot.frame03_block0000
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0001=true
            exact Agent4Pilot.frame03_block0001
        ·
          by_cases h2_4 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0002=true
            exact Agent4Pilot.frame03_block0002
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0003=true
            exact Agent4Pilot.frame03_block0003
      ·
        by_cases h4_9 : b<6
        ·
          by_cases h4_6 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0004=true
            exact Agent4Pilot.frame03_block0004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0005=true
            exact Agent4Pilot.frame03_block0005
        ·
          by_cases h6_9 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0006=true
            exact Agent4Pilot.frame03_block0006
          ·
            by_cases h7_9 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck false 3 heavyFrame03Block0007=true
              exact Agent4Pilot.frame03_block0007
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck false 3 heavyFrame03Block0008=true
              exact Agent4Pilot.frame03_block0008
    ·
      by_cases h9_18 : b<13
      ·
        by_cases h9_13 : b<11
        ·
          by_cases h9_11 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0009=true
            exact Agent4Pilot.frame03_block0009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0010=true
            exact Agent4Pilot.frame03_block0010
        ·
          by_cases h11_13 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0011=true
            exact Agent4Pilot.frame03_block0011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0012=true
            exact Agent4Pilot.frame03_block0012
      ·
        by_cases h13_18 : b<15
        ·
          by_cases h13_15 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0013=true
            exact Agent4Pilot.frame03_block0013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0014=true
            exact Agent4Pilot.frame03_block0014
        ·
          by_cases h15_18 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck false 3 heavyFrame03Block0015=true
            exact Agent4Pilot.frame03_block0015
          ·
            by_cases h16_18 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck false 3 heavyFrame03Block0016=true
              exact Agent4Pilot.frame03_block0016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck false 3 heavyFrame03Block0017=true
              exact Agent4Pilot.frame03_block0017
  ·
    rw [heavyFrame03Block,if_neg hb]
    rfl

theorem frame03_blocks_size (b : Nat) (hb : 256*b<4495) : (heavyFrame03Block b).size=min 256 (4495-256*b) := by
  have bound : b<18 := by omega
  by_cases h0_18 : b<9
  ·
    by_cases h0_9 : b<4
    ·
      by_cases h0_4 : b<2
      ·
        by_cases h0_2 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change heavyFrame03Block0000.size=256
          exact Agent4Pilot.frame03_size0000
        ·
          have he : b=1 := by omega
          subst b
          change heavyFrame03Block0001.size=256
          exact Agent4Pilot.frame03_size0001
      ·
        by_cases h2_4 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change heavyFrame03Block0002.size=256
          exact Agent4Pilot.frame03_size0002
        ·
          have he : b=3 := by omega
          subst b
          change heavyFrame03Block0003.size=256
          exact Agent4Pilot.frame03_size0003
    ·
      by_cases h4_9 : b<6
      ·
        by_cases h4_6 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change heavyFrame03Block0004.size=256
          exact Agent4Pilot.frame03_size0004
        ·
          have he : b=5 := by omega
          subst b
          change heavyFrame03Block0005.size=256
          exact Agent4Pilot.frame03_size0005
      ·
        by_cases h6_9 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change heavyFrame03Block0006.size=256
          exact Agent4Pilot.frame03_size0006
        ·
          by_cases h7_9 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change heavyFrame03Block0007.size=256
            exact Agent4Pilot.frame03_size0007
          ·
            have he : b=8 := by omega
            subst b
            change heavyFrame03Block0008.size=256
            exact Agent4Pilot.frame03_size0008
  ·
    by_cases h9_18 : b<13
    ·
      by_cases h9_13 : b<11
      ·
        by_cases h9_11 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change heavyFrame03Block0009.size=256
          exact Agent4Pilot.frame03_size0009
        ·
          have he : b=10 := by omega
          subst b
          change heavyFrame03Block0010.size=256
          exact Agent4Pilot.frame03_size0010
      ·
        by_cases h11_13 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change heavyFrame03Block0011.size=256
          exact Agent4Pilot.frame03_size0011
        ·
          have he : b=12 := by omega
          subst b
          change heavyFrame03Block0012.size=256
          exact Agent4Pilot.frame03_size0012
    ·
      by_cases h13_18 : b<15
      ·
        by_cases h13_15 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change heavyFrame03Block0013.size=256
          exact Agent4Pilot.frame03_size0013
        ·
          have he : b=14 := by omega
          subst b
          change heavyFrame03Block0014.size=256
          exact Agent4Pilot.frame03_size0014
      ·
        by_cases h15_18 : b<16
        ·
          have he : b=15 := by omega
          subst b
          change heavyFrame03Block0015.size=256
          exact Agent4Pilot.frame03_size0015
        ·
          by_cases h16_18 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change heavyFrame03Block0016.size=256
            exact Agent4Pilot.frame03_size0016
          ·
            have he : b=17 := by omega
            subst b
            change heavyFrame03Block0017.size=143
            exact Agent4Pilot.frame03_size0017

theorem frame03_blocks_boundary (b : Nat) (hb : 256*(b+1)<4495) :
    recordKey false (heavyFrame03Block b)[255]!<recordKey false (heavyFrame03Block (b+1))[0]! := by
  have bound : b<17 := by omega
  by_cases h0_17 : b<8
  ·
    by_cases h0_8 : b<4
    ·
      by_cases h0_4 : b<2
      ·
        by_cases h0_2 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change recordKey false heavyFrame03Block0000[255]!<recordKey false heavyFrame03Block0001[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0000
          rw [Agent4Pilot.frame03_size0000] at h
          exact h
        ·
          have he : b=1 := by omega
          subst b
          change recordKey false heavyFrame03Block0001[255]!<recordKey false heavyFrame03Block0002[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0001
          rw [Agent4Pilot.frame03_size0001] at h
          exact h
      ·
        by_cases h2_4 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change recordKey false heavyFrame03Block0002[255]!<recordKey false heavyFrame03Block0003[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0002
          rw [Agent4Pilot.frame03_size0002] at h
          exact h
        ·
          have he : b=3 := by omega
          subst b
          change recordKey false heavyFrame03Block0003[255]!<recordKey false heavyFrame03Block0004[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0003
          rw [Agent4Pilot.frame03_size0003] at h
          exact h
    ·
      by_cases h4_8 : b<6
      ·
        by_cases h4_6 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change recordKey false heavyFrame03Block0004[255]!<recordKey false heavyFrame03Block0005[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0004
          rw [Agent4Pilot.frame03_size0004] at h
          exact h
        ·
          have he : b=5 := by omega
          subst b
          change recordKey false heavyFrame03Block0005[255]!<recordKey false heavyFrame03Block0006[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0005
          rw [Agent4Pilot.frame03_size0005] at h
          exact h
      ·
        by_cases h6_8 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change recordKey false heavyFrame03Block0006[255]!<recordKey false heavyFrame03Block0007[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0006
          rw [Agent4Pilot.frame03_size0006] at h
          exact h
        ·
          have he : b=7 := by omega
          subst b
          change recordKey false heavyFrame03Block0007[255]!<recordKey false heavyFrame03Block0008[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0007
          rw [Agent4Pilot.frame03_size0007] at h
          exact h
  ·
    by_cases h8_17 : b<12
    ·
      by_cases h8_12 : b<10
      ·
        by_cases h8_10 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change recordKey false heavyFrame03Block0008[255]!<recordKey false heavyFrame03Block0009[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0008
          rw [Agent4Pilot.frame03_size0008] at h
          exact h
        ·
          have he : b=9 := by omega
          subst b
          change recordKey false heavyFrame03Block0009[255]!<recordKey false heavyFrame03Block0010[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0009
          rw [Agent4Pilot.frame03_size0009] at h
          exact h
      ·
        by_cases h10_12 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change recordKey false heavyFrame03Block0010[255]!<recordKey false heavyFrame03Block0011[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0010
          rw [Agent4Pilot.frame03_size0010] at h
          exact h
        ·
          have he : b=11 := by omega
          subst b
          change recordKey false heavyFrame03Block0011[255]!<recordKey false heavyFrame03Block0012[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0011
          rw [Agent4Pilot.frame03_size0011] at h
          exact h
    ·
      by_cases h12_17 : b<14
      ·
        by_cases h12_14 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change recordKey false heavyFrame03Block0012[255]!<recordKey false heavyFrame03Block0013[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0012
          rw [Agent4Pilot.frame03_size0012] at h
          exact h
        ·
          have he : b=13 := by omega
          subst b
          change recordKey false heavyFrame03Block0013[255]!<recordKey false heavyFrame03Block0014[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0013
          rw [Agent4Pilot.frame03_size0013] at h
          exact h
      ·
        by_cases h14_17 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change recordKey false heavyFrame03Block0014[255]!<recordKey false heavyFrame03Block0015[0]!
          have h := of_decide_eq_true Agent4Pilot.frame03_boundary0014
          rw [Agent4Pilot.frame03_size0014] at h
          exact h
        ·
          by_cases h15_17 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change recordKey false heavyFrame03Block0015[255]!<recordKey false heavyFrame03Block0016[0]!
            have h := of_decide_eq_true Agent4Pilot.frame03_boundary0015
            rw [Agent4Pilot.frame03_size0015] at h
            exact h
          ·
            have he : b=16 := by omega
            subst b
            change recordKey false heavyFrame03Block0016[255]!<recordKey false heavyFrame03Block0017[0]!
            have h := of_decide_eq_true Agent4Pilot.frame03_boundary0016
            rw [Agent4Pilot.frame03_size0016] at h
            exact h

theorem frame03_stream : FiniteCertificateBlocks.CheckedStream 4495 heavyFrame03Block (recordCheck false 3) (recordKey false) := by
  refine ⟨frame03_blocks_size,?_,?_,frame03_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame03_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame03_blocks_checked b) i hi

theorem frame03_accepted : AcceptedFrame false 3 4495 (fun i => FiniteCertificateBlocks.get heavyFrame03Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame03_stream
  decide +kernel

#print axioms frame03_stream
#print axioms frame03_accepted

end TanukiP62.HeavyShapeCover.CertificateData
