import P_6_2.heavy_syndrome_shape_cover.Coverage
import P_6_2.thirteen_syndrome_normalization.Transports

namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

def modelPoints (m : Model) : Finset Point := (heavy m).image encode

theorem model_points_image (m : Model) : (modelPoints m).image decode=heavy m := by
  classical
  ext x
  constructor
  · intro hx
    obtain ⟨p,hp,he⟩ := Finset.mem_image.mp hx
    change p ∈ (heavy m).image encode at hp
    obtain ⟨y,hy,hyenc⟩ := Finset.mem_image.mp hp
    have hxy : y=x :=
      (decode_encode y).symm.trans ((congrArg decode hyenc).trans he)
    exact hxy ▸ hy
  · intro hx
    apply Finset.mem_image.mpr
    refine ⟨encode x,?_,decode_encode x⟩
    exact Finset.mem_image.mpr ⟨x,hx,rfl⟩

#print axioms model_points_image

theorem model_points_card (m : Model) : (modelPoints m).card=(heavy m).card := by
  classical
  change ((heavy m).image encode).card=(heavy m).card
  have hi : Function.Injective (encode : Syndrome → Point) := by
    intro p q he
    exact (decode_encode p).symm.trans ((congrArg decode he).trans (decode_encode q))
  exact Finset.card_image_of_injective (heavy m) hi

#print axioms model_points_card

theorem model_points_nonzero (m : Model) : (0 : Point) ∉ modelPoints m := by
  classical
  intro hz
  obtain ⟨p,hp,he⟩ := Finset.mem_image.mp hz
  have hp0 : p=0 := by
    have h := congrArg decode he
    rw [decode_encode] at h
    have hz : decode (0 : Point)=0 := by
      funext i
      change value (Nat.testBit 0 i.val)=0
      simp [value]
    exact h.trans hz
  exact occupied_nonzero m p ((mem_heavy m p).mp hp).1 hp0

#print axioms model_points_nonzero


end
end TanukiP62.HeavyShapeCover
