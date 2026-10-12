import P_6_2.output_graph_raw_syndrome_cover_verification.FrameSemantics

namespace TanukiP62.RawSyndromeCover
open HeavyShapeCover CertificateData
noncomputable section
set_option maxHeartbeats 0

/-- The exact finite table proves the required/available split and the
binomial cardinality used by complete raw-stream acceptance. -/
theorem family_frame_domain (family : Nat) (hf : family<14) : FrameDomain (getRawFrame family) := by
  classical
  have h := family_frame_fields family hf
  constructor
  · apply Finset.disjoint_left.mpr
    intro p hp ha
    have hr := (mem_pointSet _ _).mp hp
    have hav := h.available p |>.mp ((mem_pointSet _ _).mp ha)
    exact Bool.noConfusion (hr.symm.trans hav.2.1)
  · have hc := h.singletonCard
    have he : FrameFacts.countBits32 (getRawFrame family).requiredWord=
        (pointSet (getRawFrame family).requiredWord).card := point_list_card _
    rw [he] at hc
    exact hc

theorem family_expected_cardinality (family : Nat) (hf : family<14) :
    (getRawFrame family).expectedLength=(pointSet (getRawFrame family).availableWord).card.choose
      (getRawFrame family).optionalCount := by
  have h := (family_frame_fields family hf).expected
  have he : FrameFacts.countBits32 (getRawFrame family).availableWord=
      (pointSet (getRawFrame family).availableWord).card := point_list_card _
  rwa [he] at h

#print axioms family_frame_domain
#print axioms family_expected_cardinality
end
end TanukiP62.RawSyndromeCover
