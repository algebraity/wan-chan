import sl3_F_2.flag_minimal_live13_middle_ten_codes18.OrbitData
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def stabilizerG (s : Fin 16) : Matrix (Fin 8) (Fin 8) F2 := autMat (autImgs.getD s.val [])
def stabilizerInverse : Fin 16 → Fin 16 := ![0,1,2,3,4,5,7,6,8,12,10,13,9,11,14,15]

theorem stabilizer_origins_checked : ∀ s : Fin 16,
    R*stabilizerG s=(stabilizerMaps s).A*R ∧
    Q*stabilizerG s*L=(stabilizerMaps s).B ∧
    vec 8 1 ᵥ* stabilizerG s=vec 8 1 ∧
    (stabilizerMaps (stabilizerInverse s)).A*(stabilizerMaps s).A=1 := by
  decide +kernel

theorem stabilizerG_target (s : Fin 16) :
    tau.map (stabilizerG s) (stabilizerG s) (stabilizerG s)=tau := by
  apply autMat_inv
  have h : s.val<autImgs.length := by
    have hl : autImgs.length=336 := by decide +kernel
    rw [hl]
    exact s.isLt.trans (by omega)
  exact getD_mem_of_lt _ h

theorem stabilizer_first_origin (s : Fin 16) (v : Fin 8 → F2) :
    R*ᵥ(stabilizerG s*ᵥ v)=(stabilizerMaps s).A*ᵥ(R*ᵥ v) := by
  simp only [mulVec_mulVec,(stabilizer_origins_checked s).1]

theorem stabilizer_other_origin (s : Fin 16) (v : Fin 8 → F2) (hv : v ⬝ᵥ vec 8 1=0) :
    Q*ᵥ(stabilizerG s*ᵥ v)=(stabilizerMaps s).B*ᵥ(Q*ᵥ v) := by
  have hh := congrArg (fun M : Matrix (Fin 7) (Fin 7) F2 => M*ᵥ(Q*ᵥ v))
    (stabilizer_origins_checked s).2.1
  simp only [← mulVec_mulVec,coordinates_recover v hv] at hh
  exact hh

theorem stabilizer_annihilate (s : Fin 16) (v : Fin 8 → F2) (hv : v ⬝ᵥ vec 8 1=0) :
    (stabilizerG s*ᵥ v) ⬝ᵥ vec 8 1=0 := by
  rw [dotProduct_comm,dotProduct_mulVec,(stabilizer_origins_checked s).2.2.1,dotProduct_comm]
  exact hv

theorem stabilizer_selected_eq (s : Fin 16) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) :
    selected (D.map (stabilizerG s) (stabilizerG s) (stabilizerG s))=selected D := by
  classical
  have hzero (v : Fin 4 → F2) : (stabilizerMaps s).A*ᵥ v=0 ↔ v=0 := by
    constructor
    · intro hz
      have hh := congrArg (fun w => (stabilizerMaps (stabilizerInverse s)).A*ᵥ w) hz
      simpa only [mulVec_mulVec,(stabilizer_origins_checked s).2.2.2,one_mulVec,mulVec_zero] using hh
    · rintro rfl
      exact mulVec_zero _
  ext t
  have hmem (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) : t∈selected T ↔ R*ᵥ T.b t≠0 := by
    simp only [selected,mem_filter,mem_univ,true_and]
  rw [hmem,hmem]
  change (R*ᵥ(stabilizerG s*ᵥ D.b t)≠0) ↔ R*ᵥ D.b t≠0
  rw [stabilizer_first_origin]
  exact not_congr (hzero _)
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.stabilizerG_target
#print axioms Sl3Rank.Sl3.FlagTenCodes.stabilizer_selected_eq
