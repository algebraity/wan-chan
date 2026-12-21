import sl3_F_2.alternating_three_rankone_superspaces_F2.Classification
import sl3_F_2.alternating_three_rankone_superspace_sizes_F2.Basic

namespace Sl3Rank.AltThree.Superspaces
open Matrix Bits Finset Module
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- A record covering all product generators contains their entire span. -/
theorem productSpan_le_record {r : ℕ} (a c : Fin r → V3) (p : SpaceRec)
    (hcover : ∀ t,∃ m∈p.points,productVector (a t) (c t)=vec 9 m) :
    productSpan a c≤spanL 9 p.points := by
  apply Submodule.span_le.2
  rintro v ⟨t,rfl⟩
  obtain ⟨m,hm,he⟩ := hcover t
  change productVector (a t) (c t)∈spanL 9 p.points
  rw [he]
  exact vec_mem_spanL hm

/-- Nine distinct supplied products require at least nine record entries. -/
theorem nine_le_points (a c : Fin 9 → V3) (p : SpaceRec)
    (hinj : Function.Injective fun t => productVector (a t) (c t))
    (hcover : ∀ t,∃ m∈p.points,productVector (a t) (c t)=vec 9 m) :
    9≤p.points.length := by
  classical
  let f : Fin 9 → ℕ := fun t => Classical.choose (hcover t)
  have hf (t : Fin 9) : f t∈p.points ∧ productVector (a t) (c t)=vec 9 (f t) :=
    Classical.choose_spec (hcover t)
  have hi : Function.Injective f := by
    intro t u h
    apply hinj
    change productVector (a t) (c t)=productVector (a u) (c u)
    rw [(hf t).2,(hf u).2,h]
  have hsub : univ.image f⊆p.points.toFinset := by
    intro m hm
    obtain ⟨t,_,rfl⟩ := mem_image.1 hm
    exact List.mem_toFinset.2 (hf t).1
  have hcard := card_le_card hsub
  rw [card_image_of_injective _ hi,card_univ,Fintype.card_fin] at hcard
  exact hcard.trans (List.toFinset_card_le _)

/-- Small-span quotient records cannot contain the actual rank-six generators. -/
theorem record_size_nine_or_twelve (a c : Fin 9 → V3) (p : SpaceRec)
    (hsize : admissibleSize p=true)
    (hrank : Module.finrank F2 (productSpan a c)=6)
    (hinj : Function.Injective fun t => productVector (a t) (c t))
    (hcover : ∀ t,∃ m∈p.points,productVector (a t) (c t)=vec 9 m) :
    p.points.length=9 ∨ p.points.length=12 := by
  have hlen := nine_le_points a c p hinj hcover
  have hr := Submodule.finrank_mono (productSpan_le_record a c p hcover)
  rw [hrank,← rankRows_eq] at hr
  have hd : p.points.length≤8 ∨ p.points.length=9 ∨ p.points.length=12 ∨ rankRows 9 p.points<6 :=
    of_decide_eq_true hsize
  omega

end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.record_size_nine_or_twelve
