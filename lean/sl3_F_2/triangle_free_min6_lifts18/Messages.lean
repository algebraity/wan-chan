import sl3_F_2.triangle_free_min6_lifts18.Weights
import Sl3Rank.Finite

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual Bits
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

noncomputable def split8 : (Fin 8 → F2) ≃ₗ[F2] (F2 × (Fin 7 → F2)) where
  toFun x := (x 0,fun j => x j.succ)
  invFun p := Fin.cases p.1 p.2
  left_inv x := by funext j;exact Fin.cases rfl (fun _ => rfl) j
  right_inv p := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

noncomputable def input8 (z : ℕ) : F2 × (Fin 7 → F2) := split8 (vec 8 z)

theorem input8_xor (x y : ℕ) : input8 (x ^^^ y)=input8 x+input8 y := by
  exact congrArg split8 (vec_xor 8 x y) |>.trans (split8.map_add _ _)

theorem input8_zero : input8 0=0 := by rw [input8,vec_zero,map_zero]

theorem input8_injective {x y : ℕ} (hx : x<256) (hy : y<256) (he : input8 x=input8 y) : x=y :=
  Sl3.vec_injective_lt hx hy (split8.injective he)

theorem input8_nonzero {z : ℕ} (hz : z<256) (h0 : z≠0) : input8 z≠0 := by
  intro he
  apply h0
  exact input8_injective hz (by omega) (he.trans input8_zero.symm)

theorem input8_pairs : ∀ x : Fin 128,input8 (2*x.val)=(0,vec 7 x.val) ∧
    input8 (2*x.val+1)=(1,vec 7 x.val) := by decide +kernel

variable {f : Fin 18 → Fin 8 → F2}

noncomputable def Frame.messageWeight (F : Frame f) (z : ℕ) : ℕ := weight f (F.basis (input8 z))

theorem Frame.message_minimum (F : Frame f)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) {z : ℕ} (hz : z<256) (h0 : z≠0) :
    6≤F.messageWeight z := by
  apply hmin
  intro he
  exact input8_nonzero hz h0 (F.basis.injective (he.trans F.basis.map_zero.symm))

theorem Frame.message_no_triple (F : Frame f) (hno : NoSixTriple f)
    {x y : ℕ} (hx : x<256) (hy : y<256) (hne : x≠y)
    (hwx : F.messageWeight x=6) (hwy : F.messageWeight y=6) : F.messageWeight (x ^^^ y)≠6 := by
  have hneq : F.basis (input8 x)≠F.basis (input8 y) := by
    intro he
    exact hne (input8_injective hx hy (F.basis.injective he))
  have hn := hno (F.basis (input8 x)) (F.basis (input8 y)) hneq hwx hwy
  unfold Frame.messageWeight
  rw [input8_xor,F.basis.map_add]
  exact hn

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.Frame.message_no_triple
