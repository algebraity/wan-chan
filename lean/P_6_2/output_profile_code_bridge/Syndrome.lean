import P_6_2.output_profile_code_bridge.Weight
import Mathlib.LinearAlgebra.Dimension.RankNullity

open scoped BigOperators
namespace TanukiP62.OutputProfileCode
open BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev CodeSpace (x : OutputProfile.Rows) := RowType x → F2
def code (x : OutputProfile.Rows) : Submodule F2 (CodeSpace x) := (compressed x).mulVecLin.range
abbrev SyndromeSpace (x : OutputProfile.Rows) := Fin (Fintype.card (RowType x)-8) → F2

theorem code_dimension (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : Module.finrank F2 (code x)=8 := by
  change Module.finrank F2 (compressed x).mulVecLin.range=8
  rw [LinearMap.finrank_range_of_inj (compressed_injective x st hp)]
  simp

theorem quotient_dimension (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) :
    Module.finrank F2 (CodeSpace x ⧸ code x)=Fintype.card (RowType x)-8 := by
  rw [Submodule.finrank_quotient,code_dimension x st hp]
  simp

/-- The syndrome map is constructed from the actual code quotient, so its
kernel is exactly the code and its target has dimension m minus eight. -/
theorem exists_syndrome (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) :
    ∃ σ : CodeSpace x →ₗ[F2] SyndromeSpace x,
      Function.Surjective σ ∧ σ.ker=code x := by
  let e := (Module.finBasisOfFinrankEq F2 (CodeSpace x ⧸ code x)
    (quotient_dimension x st hp)).equivFun
  refine ⟨e.toLinearMap.comp (code x).mkQ,?_,?_⟩
  · exact e.surjective.comp (code x).mkQ_surjective
  · rw [LinearMap.ker_comp_of_ker_eq_bot _ e.ker,Submodule.ker_mkQ]

theorem unique_label (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (σ : CodeSpace x →ₗ[F2] SyndromeSpace x)
    (hk : σ.ker=code x) (y : CodeSpace x) :
    σ y=0 ↔ ∃! c : Coeff, (compressed x).mulVecLin c=y := by
  constructor
  · intro hy
    have hm : y ∈ code x := hk ▸ (LinearMap.mem_ker.mpr hy)
    obtain ⟨c,hc⟩ := hm
    refine ⟨c,hc,?_⟩
    intro d hd
    exact compressed_injective x st hp (hd.trans hc.symm)
  · rintro ⟨c,hc,_⟩
    apply LinearMap.mem_ker.mp
    rw [hk]
    exact ⟨c,hc⟩

theorem singleton_syndrome_nonzero (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (σ : CodeSpace x →ₗ[F2] SyndromeSpace x)
    (hk : σ.ker=code x) (r : RowType x) (hr : multiplicity x r.val=1) :
    σ (Pi.single r 1)≠0 := by
  classical
  intro hz
  obtain ⟨c,hc,_⟩ := (unique_label x st hp σ hk _).mp hz
  have hn : c≠0 := by
    intro hzero
    have he := congrFun hc r
    rw [hzero,LinearMap.map_zero,Pi.zero_apply,Pi.single_eq_same] at he
    exact zero_ne_one he
  have hb := weighted_minimum x st hp c hn
  rw [← code_weight_evaluation,hc,singleton_weight,hr] at hb
  omega

#print axioms code_dimension
#print axioms quotient_dimension
#print axioms exists_syndrome
#print axioms unique_label
#print axioms singleton_syndrome_nonzero
end
end TanukiP62.OutputProfileCode
