import sl3_F_2.flag_near5_double_ten_residual18.ActualFrame
import sl3_F_2.flag_near5_double_ten_residual18.Family

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour DoubleTen
set_option maxHeartbeats 30000000
set_option maxRecDepth 100000

def K : Matrix (Fin 4) (Fin 8) F2 := ofRows 8 ![192,8,32,64]
def point : Fin 3 → ℕ := ![1,2,3]
def radicalBasis : Fin 3 → Matrix (Fin 4) (Fin 8) F2 :=
  ![ofRows 8 ![1,2,32,64],ofRows 8 ![1,2,8,192],ofRows 8 ![1,2,72,168]]
def projection : Fin 3 → Matrix (Fin 8) (Fin 8) F2 :=
  ![(ofRows 8 ![0,0,4,8,16,0,128,128])ᵀ,
    (ofRows 8 ![0,0,4,0,16,32,192,0])ᵀ,
    (ofRows 8 ![0,0,4,200,16,0,160,160])ᵀ]
def embedding : Fin 3 → Matrix (Fin 4) (Fin 2) F2 :=
  ![ofRows 2 ![1,2,0,0],ofRows 2 ![0,0,1,2],ofRows 2 ![1,2,1,2]]
def selector : Fin 3 → Matrix (Fin 2) (Fin 4) F2 :=
  ![ofRows 4 ![1,2],ofRows 4 ![4,8],ofRows 4 ![1,2]]
def radicalCorrection : Fin 3 → Matrix (Fin 4) (Fin 4) F2 :=
  ![ofRows 4 ![0,0,4,8],ofRows 4 ![8,4,0,0],ofRows 4 ![0,0,12,4]]

theorem point_flag_checked : ∀ m : Fin 3,point m∈flagsL := by decide +kernel

theorem radical_mem_checked : ∀ (m : Fin 3) (i : Fin 4),
    tau.contract1 (vec 8 (point m))*ᵥ radicalBasis m i=0 := by decide +kernel

theorem geometry_checked : ∀ m : Fin 3,
    projection m*tau.contract1 (vec 8 (point m))=tau.contract1 (vec 8 (point m)) ∧
    K*tau.contract1 (vec 8 (point m))*Kᵀ=0 ∧
    K*projection m=embedding m*selector m*K*projection m ∧
    K=embedding m*selector m*K+radicalCorrection m*radicalBasis m := by decide +kernel

theorem actual_K_tensor : tau.map K K K=DoubleTen.tensor 0 := by decide +kernel

/-- All projected full columns lie in the displayed two-plane on K. -/
theorem projected_in_plane (m : Fin 3) (v : V8) :
    K*ᵥ (projection m*ᵥ v)=embedding m*ᵥ (selector m*ᵥ (K*ᵥ (projection m*ᵥ v))) := by
  have hh := congrArg (fun M : Matrix (Fin 4) (Fin 8) F2 => M*ᵥ v) (geometry_checked m).2.2.1
  simpa only [← Matrix.mulVec_mulVec] using hh

/-- Every full frame column annihilating the actual radical has the same
K-plane form, without discarding any full factor lift. -/
theorem frame_in_plane (m : Fin 3) (v : V8)
    (hv : ∀ w∈radical tau (vec 8 (point m)),v ⬝ᵥ w=0) :
    K*ᵥ v=embedding m*ᵥ (selector m*ᵥ (K*ᵥ v)) := by
  have hz : radicalBasis m*ᵥ v=0 := by
    funext i
    change radicalBasis m i ⬝ᵥ v=0
    rw [dotProduct_comm]
    exact hv _ (mem_radical.2 (radical_mem_checked m i))
  have hh := congrArg (fun M : Matrix (Fin 4) (Fin 8) F2 => M*ᵥ v) (geometry_checked m).2.2.2
  simpa only [Matrix.add_mulVec,← Matrix.mulVec_mulVec,hz,Matrix.mulVec_zero,add_zero] using hh

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.actual_K_tensor
#print axioms Sl3Rank.Sl3.FlagDoubleTen.frame_in_plane
