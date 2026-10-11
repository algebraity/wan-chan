import P_6_3.three_support_orbit_cover.ThreeCoverData
import P_6_3.plane_support_transport_cover.NatListInclusion
import P_6_3.same_color_support_rank_15.SameColorAveraging

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

def threeCoverRepresentative (cw : ThreeCoverData.CoverWitness) :
    SameColorSupportData.ThreeWitness :=
  SameColorSupportData.threes (ThreeCoverData.representatives cw.representative)

def threeCoverTransport (cw : ThreeCoverData.CoverWitness) : CompactSupportData.TransportWitness :=
  CompactSupportData.transports cw.transport

def ThreeCoverNatValid (target : SameColorSupportData.ThreeWitness)
    (cw : ThreeCoverData.CoverWitness) : Prop :=
  NatProductsEqual
    (natMatrix 3 6 (threeCoverRepresentative cw).basis)
    (natMatrix 6 6 (Matrix.of (threeCoverTransport cw).input).transpose)
    (natMatrix 3 3 (Matrix.of cw.embedding)) (natMatrix 3 6 target.basis) ∧
  target.lower ≤ (threeCoverRepresentative cw).lower

instance (target : SameColorSupportData.ThreeWitness) (cw : ThreeCoverData.CoverWitness) :
    Decidable (ThreeCoverNatValid target cw) := by
  unfold ThreeCoverNatValid
  infer_instance

theorem three_cover_target_support (target : SameColorSupportData.ThreeWitness)
    (cw : ThreeCoverData.CoverWitness)
    (ht : ProductTransport (Matrix.of (threeCoverTransport cw).input)
      (Matrix.of (threeCoverTransport cw).output))
    (hi : Matrix.of (threeCoverTransport cw).outputInverse *
      Matrix.of (threeCoverTransport cw).output = 1)
    (hc : ThreeCoverNatValid target cw)
    (hr : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      (threeCoverRepresentative cw).lower ≤ count u (threeCoverRepresentative cw).basis)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    target.lower ≤ count u target.basis :=
  nat_included_transport_lower
    (Matrix.of (threeCoverTransport cw).input) (Matrix.of (threeCoverTransport cw).output)
    (Matrix.of (threeCoverTransport cw).outputInverse) ht hi
    (threeCoverRepresentative cw).basis target.basis (Matrix.of cw.embedding) hc.1
    (threeCoverRepresentative cw).lower target.lower hc.2 hr u v w he

/-- Only the selected1510 sources require direct averaging premises.
All13800 targets then inherit their support from the actual cover records. -/
theorem all_same_color_three_support
    (hplanes : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i : Fin 10706, max 8 (SameColorSupportData.planes i).q ≤
        count u (sameColorPair (SameColorSupportData.planes i)))
    (hemb : ∀ a : Fin 1510,
      SameColorThreeEmbeddingNatValid (SameColorSupportData.threes (ThreeCoverData.representatives a)))
    (hcap : ∀ a : Fin 1510,
      ActivityCap (SameColorSupportData.threes (ThreeCoverData.representatives a)).embeddings 12)
    (hthreshold : ∀ a : Fin 1510,
      SameColorThreeThreshold (SameColorSupportData.threes (ThreeCoverData.representatives a)))
    (ht : ∀ g : Fin 48, ProductTransport (Matrix.of (CompactSupportData.transports g).input)
      (Matrix.of (CompactSupportData.transports g).output))
    (hi : ∀ g : Fin 48, Matrix.of (CompactSupportData.transports g).outputInverse *
      Matrix.of (CompactSupportData.transports g).output = 1)
    (hc : ∀ i : Fin 13800,
      ThreeCoverNatValid (SameColorSupportData.threes i) (ThreeCoverData.cover i))
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 13800, (SameColorSupportData.threes i).lower ≤
      count u (SameColorSupportData.threes i).basis := by
  intro i
  apply three_cover_target_support _ (ThreeCoverData.cover i)
    (ht (ThreeCoverData.cover i).transport) (hi (ThreeCoverData.cover i).transport) (hc i)
    ?_ u v w he
  intro u' v' w' he'
  exact same_color_three_bound_of_nat_check u'
    (SameColorSupportData.threes (ThreeCoverData.representatives (ThreeCoverData.cover i).representative))
    (hemb (ThreeCoverData.cover i).representative) (hcap (ThreeCoverData.cover i).representative)
    (hthreshold (ThreeCoverData.cover i).representative)
    (fun k => hplanes u' v' w' he' (sameColorThreePlaneIndex _ k))

/-- Final492 four-vector source support assembly, still conditional on every
actual embedding, activity cap and threshold. -/
theorem all_same_color_seed_support
    (hthrees : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i : Fin 13800, (SameColorSupportData.threes i).lower ≤
        count u (SameColorSupportData.threes i).basis)
    (hemb : ∀ a : Fin 492, SameColorSeedEmbeddingNatValid (SameColorSupportData.seeds a))
    (hcap : ∀ a : Fin 492, ActivityCap (SameColorSupportData.seeds a).embeddings 39)
    (hthreshold : ∀ a : Fin 492, SameColorSeedThreshold (SameColorSupportData.seeds a))
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ a : Fin 492, (SameColorSupportData.seeds a).lower ≤ count u (SameColorSupportData.seeds a).basis := by
  intro a
  exact same_color_seed_bound_of_nat_check u (SameColorSupportData.seeds a)
    (hemb a) (hcap a) (hthreshold a)
    (fun k => hthrees u v w he (sameColorSeedThreeIndex _ k))

#print axioms three_cover_target_support
#print axioms all_same_color_three_support
#print axioms all_same_color_seed_support
end
end TanukiP63.Support
