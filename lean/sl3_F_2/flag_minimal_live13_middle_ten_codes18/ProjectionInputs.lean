import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Coordinates
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem projected_input_checked : ∀ z : Fin 256,Lᵀ*ᵥ vec 8 z.val=vec 7 (z.val/2) := by
  decide +kernel

theorem projected_input_dot (v : Fin 7 → F2) (z : ℕ) (hz : z<256) :
    (L*ᵥ v) ⬝ᵥ vec 8 z=vec 7 (z/2) ⬝ᵥ v := by
  calc
    _ = vec 8 z ⬝ᵥ (L*ᵥ v) := dotProduct_comm _ _
    _ = (vec 8 z ᵥ* L) ⬝ᵥ v := dotProduct_mulVec _ _ _
    _ = (Lᵀ*ᵥ vec 8 z) ⬝ᵥ v := by rw [mulVec_transpose]
    _ = _ := congrArg (fun w => w ⬝ᵥ v) (projected_input_checked ⟨z,hz⟩)

/-- A common projected line vanishes on each checked row combination in
its kernel, retaining arbitrary full covector lifts. -/
theorem common_line_kernel_vanish (N : Matrix (Fin 4) (Fin 8) F2)
    (v : Fin 8 → F2) (a q : Fin 4 → F2) (hq : a ⬝ᵥ q=0)
    (hv : N*ᵥ v=0 ∨ N*ᵥ v=a) : v ⬝ᵥ (q ᵥ* N)=0 := by
  have he : v ⬝ᵥ(q ᵥ* N)=(N*ᵥ v) ⬝ᵥ q := by
    calc
      _ = (q ᵥ* N) ⬝ᵥ v := dotProduct_comm _ _
      _ = q ⬝ᵥ(N*ᵥ v) := (dotProduct_mulVec _ _ _).symm
      _ = _ := dotProduct_comm _ _
  rw [he]
  rcases hv with h | h
  · rw [h,zero_dotProduct]
  · rw [h,hq]
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.projected_input_dot
#print axioms Sl3Rank.Sl3.FlagTenCodes.common_line_kernel_vanish
