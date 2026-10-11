import P_6_3.plane_support_orbit_cover.PlaneCoverData
import P_6_3.plane_support_transport_cover.PlaneTransportCover
import P_6_3.sparse_product_minor_check.NatMatrixEquality
import P_6_3.sparse_product_minor_check.SameColorPlaneNatCheck

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

def coverRepresentative (cw : PlaneCoverData.CoverWitness) : CompactSupportData.PlaneWitness :=
  PlaneCoverData.representatives cw.representative

def coverTransport (cw : PlaneCoverData.CoverWitness) : CompactSupportData.TransportWitness :=
  CompactSupportData.transports cw.transport

def coverInput (cw : PlaneCoverData.CoverWitness) : Matrix (Fin 6) (Fin 6) F3 :=
  Matrix.of (coverTransport cw).input

def coverOutput (cw : PlaneCoverData.CoverWitness) : Matrix (Fin 11) (Fin 11) F3 :=
  Matrix.of (coverTransport cw).output

def coverOutputInverse (cw : PlaneCoverData.CoverWitness) : Matrix (Fin 11) (Fin 11) F3 :=
  Matrix.of (coverTransport cw).outputInverse

def CompactTransportValid (t : CompactSupportData.TransportWitness) : Prop :=
  ProductTransport (Matrix.of t.input) (Matrix.of t.output) ∧
    Matrix.of t.outputInverse * Matrix.of t.output = 1

/-- Both products are checked on natural representatives. Source rows multiply
the transpose of P; the explicit embedding multiplies the target rows. -/
def PlaneCoverNatValid (target : CompactSupportData.PlaneWitness)
    (cw : PlaneCoverData.CoverWitness) : Prop :=
  NatProductsEqual
    (natMatrix 2 6 (compactPair (coverRepresentative cw)))
    (natMatrix 6 6 (coverInput cw).transpose)
    (natMatrix 2 2 (Matrix.of cw.embedding))
    (natMatrix 2 6 (compactPair target)) ∧
  max 8 target.q ≤ max 8 (coverRepresentative cw).q

instance (target : CompactSupportData.PlaneWitness) (cw : PlaneCoverData.CoverWitness) :
    Decidable (PlaneCoverNatValid target cw) := by
  unfold PlaneCoverNatValid
  infer_instance

def PlaneCoverValid (target : CompactSupportData.PlaneWitness)
    (cw : PlaneCoverData.CoverWitness) : Prop :=
  (∀ a : Fin 2,(coverInput cw).mulVec (compactPair (coverRepresentative cw) a) =
    combine (compactPair target) (cw.embedding a)) ∧
  max 8 target.q ≤ max 8 (coverRepresentative cw).q

theorem plane_cover_valid_of_nat_check (target : CompactSupportData.PlaneWitness)
    (cw : PlaneCoverData.CoverWitness) (hc : PlaneCoverNatValid target cw) :
    PlaneCoverValid target cw := by
  have hm := matrix_products_equal_of_nat_check
    (compactPair (coverRepresentative cw)) (coverInput cw).transpose
    (Matrix.of cw.embedding) (compactPair target) hc.1
  refine ⟨?_,hc.2⟩
  intro a
  funext i
  have he := congrFun (congrFun hm a) i
  change (∑ j : Fin 6,compactPair (coverRepresentative cw) a j * coverInput cw i j) =
    (∑ j : Fin 2,cw.embedding a j * compactPair target j i) at he
  calc
    ((coverInput cw).mulVec (compactPair (coverRepresentative cw) a)) i =
        ∑ j : Fin 6,compactPair (coverRepresentative cw) a j * coverInput cw i j := by
      unfold Matrix.mulVec dotProduct
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = ∑ j : Fin 2,cw.embedding a j * compactPair target j i := he
    _ = combine (compactPair target) (cw.embedding a) i := rfl

/-- One validated record transfers its representative's actual support bound
to the original target plane, leaving original target inverse fields unused. -/
theorem plane_cover_target_support (target : CompactSupportData.PlaneWitness)
    (cw : PlaneCoverData.CoverWitness)
    (hr : CompactPlaneNatValid (coverRepresentative cw))
    (ht : CompactTransportValid (coverTransport cw)) (hc : PlaneCoverNatValid target cw)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    max 8 target.q ≤ count u (compactPair target) := by
  have hv := plane_cover_valid_of_nat_check target cw hc
  apply transported_included_weaker_lower
    (coverInput cw) (coverOutput cw) (coverOutputInverse cw) ht.1 ht.2
    (compactPair (coverRepresentative cw)) (compactPair target) cw.embedding hv.1
    (max 8 (coverRepresentative cw).q) (max 8 target.q) hv.2
    (fun u v w he => compact_plane_bound u v w he (coverRepresentative cw)
      (compact_plane_valid_of_nat_check _ hr)) u v w he

theorem all_compact_plane_support
    (hr : ∀ a : Fin 526,CompactPlaneNatValid (PlaneCoverData.representatives a))
    (ht : ∀ g : Fin 48,CompactTransportValid (CompactSupportData.transports g))
    (hc : ∀ i : Fin 946,PlaneCoverNatValid (CompactSupportData.planes i) (PlaneCoverData.compactCover i))
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 946,max 8 (CompactSupportData.planes i).q ≤
      count u (compactPair (CompactSupportData.planes i)) := by
  intro i
  exact plane_cover_target_support _ _
    (hr (PlaneCoverData.compactCover i).representative)
    (ht (PlaneCoverData.compactCover i).transport) (hc i) u v w he

theorem all_same_color_plane_support
    (hr : ∀ a : Fin 526,CompactPlaneNatValid (PlaneCoverData.representatives a))
    (ht : ∀ g : Fin 48,CompactTransportValid (CompactSupportData.transports g))
    (hc : ∀ i : Fin 10706,PlaneCoverNatValid (sameColorCompactPlane (SameColorSupportData.planes i))
      (PlaneCoverData.sameColorCover i))
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 10706,max 8 (SameColorSupportData.planes i).q ≤
      count u (sameColorPair (SameColorSupportData.planes i)) := by
  intro i
  exact plane_cover_target_support _ _
    (hr (PlaneCoverData.sameColorCover i).representative)
    (ht (PlaneCoverData.sameColorCover i).transport) (hc i) u v w he

#print axioms plane_cover_valid_of_nat_check
#print axioms plane_cover_target_support
#print axioms all_compact_plane_support
#print axioms all_same_color_plane_support
end
end TanukiP63.Support
