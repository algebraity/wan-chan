import P_6_2.final_code_cover_composition.Complete
import P_6_2.heavy_syndrome_shape_cover.AcceptedShapes
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAccepted
import P_6_2.output_graph_branch_cover_verification.Agent4DirectGetterAssembly
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetterAssembly

namespace TanukiP62.FinalCodeCover
open BooleanField DistinctOutputProfile OutputGraphSymmetry OutputCodeObstruction
open RawSyndromeCover.CertificateData OutputGraphVerification
noncomputable section
set_option maxHeartbeats 0

abbrev RawStreamAccepted
    (get : (f : Nat) → Fin (getRawFrame f).expectedLength → RawSyndromeCover.RawChoiceRecord) : Prop :=
  ∀ f,f<14 → RawSyndromeCover.AcceptedFrame (getRawFrame f) targetLengths[f]!
    (getNormalizedTarget f) (getRawFrame f).expectedLength (get f)

abbrev SavedGraphsExcluded : Prop := ∀ j,j<2431 →
  ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
    (fun q => (OutputGraphObstruction.CertificateData.getRepresentative j).orderedWeights[q.val]!) F

def certificate_of_raw_and_saved_graphs
    (get : (f : Nat) → Fin (getRawFrame f).expectedLength → RawSyndromeCover.RawChoiceRecord)
    (hraw : RawStreamAccepted get) (hgraphs : SavedGraphsExcluded) : Certificate where
  shapes := HeavyShapeCover.CertificateData.acceptedShapes
  targetCount f := targetLengths[f]!
  target := getNormalizedTarget
  rawLength f := (getRawFrame f).expectedLength
  rawGet := get
  rawAccepted := hraw
  mapsAccepted := RawSyndromeCover.Agent4CoordinateCertificates.coordinate_getter_all
  offset f := familyOffsets[f]!
  forward := getDirectTransport
  inverse := OutputGraphBranchCover.DirectInverseData.getDirectInverse
  address := OutputGraphObstruction.CertificateData.getCodeAddress
  directAccepted := OutputGraphBranchCover.Agent4DirectCertificates.direct_getter_all
  representative := OutputGraphObstruction.CertificateData.getRepresentative
  domainInverse := OutputGraphObstruction.DomainInverseData.getDomainInverse
  representativeAccepted := OutputGraphObstruction.CertificateData.representative_check_all
  addressBound := OutputGraphObstruction.CertificateData.code_address_getter_all
  representativeAddress := OutputGraphObstruction.CertificateData.representative_address_all
  noTrueGraph j hj := OutputGraphObstruction.CertificateData.no_true_graph_getter j hj (hgraphs j hj)

#print axioms certificate_of_raw_and_saved_graphs
end
end TanukiP62.FinalCodeCover
