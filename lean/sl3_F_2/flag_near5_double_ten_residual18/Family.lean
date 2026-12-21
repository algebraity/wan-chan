import sl3_F_2.flag_near5_double_ten_residual18.Residual

namespace Sl3Rank.DoubleTen
open Matrix Finset Bits
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

def qCodes : Fin 6 → ℕ := ![65538,1048608,288300744895889408,576601489791778816,99342593579610,6510516212833320960]
def qTensor (s : Fin 6) : T4 := fun i j k => bitF (qCodes s) (16*i.val+4*j.val+k.val)

def residualFamily (u : Fin 6 → F2) : T4 :=
  fun i j k => tensor 0 i j k+∑ s : Fin 6,u s*qTensor s i j k

theorem family_checked : ∀ q : Fin 64,residualFamily (vec 6 q.val)=tensor q := by
  decide +kernel

/-- The sixty-four literal tensors cover every actual six-coefficient choice.
No converse assertion that a coefficient vector lifts to frames is used. -/
theorem residual_family_no_three (u : Fin 6 → F2)
    (D : Decomp (Fin 4) (Fin 4) (Fin 4) 3) (hD : D.eval=residualFamily u) : False := by
  obtain ⟨q,hq,he⟩ := Sl3.exists_vec 6 u
  rw [← he,family_checked ⟨q,hq⟩] at hD
  exact residual_no_three ⟨q,hq⟩ D hD

end Sl3Rank.DoubleTen
#print axioms Sl3Rank.DoubleTen.residual_family_no_three
