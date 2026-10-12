import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame07
import P_6_2.heavy_syndrome_shape_cover.Frame07Part000Acceptance

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame07_blocks_checked (b : Nat) : blockCheck true 2 (heavyFrame07Block b)=true := by
  by_cases hb : b<4
  ·
    by_cases h0_4 : b<2
    ·
      by_cases h0_2 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck true 2 heavyFrame07Block0000=true
        exact heavyFrame07Block0000_checked
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck true 2 heavyFrame07Block0001=true
        exact heavyFrame07Block0001_checked
    ·
      by_cases h2_4 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck true 2 heavyFrame07Block0002=true
        exact heavyFrame07Block0002_checked
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck true 2 heavyFrame07Block0003=true
        exact heavyFrame07Block0003_checked
  ·
    rw [heavyFrame07Block,if_neg hb]
    rfl

theorem frame07_blocks_size (b : Nat) (hb : 256*b<930) : (heavyFrame07Block b).size=min 256 (930-256*b) := by
  have bound : b<4 := by omega
  by_cases h0_4 : b<2
  ·
    by_cases h0_2 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change heavyFrame07Block0000.size=256
      exact (beq_iff_eq.mp heavyFrame07Block0000_size_checked)
    ·
      have he : b=1 := by omega
      subst b
      change heavyFrame07Block0001.size=256
      exact (beq_iff_eq.mp heavyFrame07Block0001_size_checked)
  ·
    by_cases h2_4 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change heavyFrame07Block0002.size=256
      exact (beq_iff_eq.mp heavyFrame07Block0002_size_checked)
    ·
      have he : b=3 := by omega
      subst b
      change heavyFrame07Block0003.size=162
      exact (beq_iff_eq.mp heavyFrame07Block0003_size_checked)

theorem frame07_blocks_boundary (b : Nat) (hb : 256*(b+1)<930) :
    recordKey true (heavyFrame07Block b)[255]!<recordKey true (heavyFrame07Block (b+1))[0]! := by
  have bound : b<3 := by omega
  by_cases h0_3 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change recordKey true heavyFrame07Block0000[255]!<recordKey true heavyFrame07Block0001[0]!
    have h := of_decide_eq_true heavyFrame07Block0001_boundary_checked
    rw [(beq_iff_eq.mp heavyFrame07Block0000_size_checked)] at h
    exact h
  ·
    by_cases h1_3 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change recordKey true heavyFrame07Block0001[255]!<recordKey true heavyFrame07Block0002[0]!
      have h := of_decide_eq_true heavyFrame07Block0002_boundary_checked
      rw [(beq_iff_eq.mp heavyFrame07Block0001_size_checked)] at h
      exact h
    ·
      have he : b=2 := by omega
      subst b
      change recordKey true heavyFrame07Block0002[255]!<recordKey true heavyFrame07Block0003[0]!
      have h := of_decide_eq_true heavyFrame07Block0003_boundary_checked
      rw [(beq_iff_eq.mp heavyFrame07Block0002_size_checked)] at h
      exact h

theorem frame07_stream : FiniteCertificateBlocks.CheckedStream 930 heavyFrame07Block (recordCheck true 2) (recordKey true) := by
  refine ⟨frame07_blocks_size,?_,?_,frame07_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame07_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame07_blocks_checked b) i hi

theorem frame07_accepted : AcceptedFrame true 2 930 (fun i => FiniteCertificateBlocks.get heavyFrame07Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame07_stream
  decide +kernel

#print axioms frame07_stream
#print axioms frame07_accepted

end TanukiP62.HeavyShapeCover.CertificateData
