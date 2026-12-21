import sl3_F_2.flag_near5_tight_four_obstruction18.Canonical

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

/-- A rank-four five-column frame with sum zero has only constant kernel
coefficients. This is a generic linear-algebra statement. -/
theorem uniform_kernel {ι n : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] [Fintype n]
    (B : Matrix n ι F2) (hcard : Fintype.card ι=5) (hB : B.rank=4)
    (hone : B *ᵥ (fun _ => 1)=0) (v : ι → F2) (hv : B *ᵥ v=0) :
    ∃ c : F2,∀ i,v i=c := by
  classical
  let K := LinearMap.ker B.mulVecLin
  let one : ι → F2 := fun _ => 1
  have hK : Module.finrank F2 K=1 := by
    have hh := LinearMap.finrank_range_add_finrank_ker B.mulVecLin
    rw [Module.finrank_fintype_fun_eq_card,hcard] at hh
    change B.rank+Module.finrank F2 K=5 at hh
    omega
  have h10 : one≠0 := by
    intro he
    have hh := congrFun he (Classical.arbitrary ι)
    exact one_ne_zero hh
  have hline : Submodule.span F2 ({one} : Set (ι → F2))=K := by
    apply Submodule.eq_of_le_of_finrank_le
    · apply Submodule.span_le.2
      intro w hw
      obtain rfl := Set.mem_singleton_iff.1 hw
      exact hone
    · rw [hK,finrank_span_singleton h10]
  have hv' : v∈Submodule.span F2 ({one} : Set (ι → F2)) := by rw [hline];exact hv
  obtain ⟨c,hc⟩ := Submodule.mem_span_singleton.1 hv'
  exact ⟨c,fun i => by simpa only [Pi.smul_apply,one,smul_eq_mul,mul_one] using (congrFun hc i).symm⟩

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.uniform_kernel
