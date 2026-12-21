import T_7_2.odd_output_rank_10.Lower
import T_7_2.odd_output_rank_10.Witness
import T_7_2.alternating_output_coupling.Counting

namespace TanukiT72.OddOutputRankTen
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def projectOutput (c : Vec) : Output := fun k => c (outputIndex k)
theorem residual_projects {r : Nat} (u v : Fin r → Input) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) : CoefficientExact u v (fun s => projectOutput (w s)) := by
  intro i j k
  exact h i j (outputIndex k)
theorem odd_nonzero_exact : ∀ c : Vec,
    projectOutput c≠0 ↔ AlternatingOutputCoupling.oddOutput c=true := by
  decide +kernel
theorem residual_odd_support {r : Nat} (u v : Fin r → Input) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    10≤(SubsetCardinality.trueSet (fun s => AlternatingOutputCoupling.oddOutput (w s))).card := by
  classical
  have hs := standalone_support_lower u v (fun s => projectOutput (w s)) (residual_projects u v w h)
  have he : Fintype.card (Nonzero (fun s => projectOutput (w s)))=
      (SubsetCardinality.trueSet (fun s => AlternatingOutputCoupling.oddOutput (w s))).card := by
    let e : Nonzero (fun s => projectOutput (w s)) ≃
        {s : Fin r // AlternatingOutputCoupling.oddOutput (w s)=true} :=
      { toFun := fun s => ⟨s.val,(odd_nonzero_exact (w s.val)).mp s.property⟩
        invFun := fun s => ⟨s.val,(odd_nonzero_exact (w s.val)).mpr s.property⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    exact (Fintype.card_congr e).trans (SubsetCardinality.true_card_subtype _)
  rwa [he] at hs
theorem ordinary_rank_exactly_ten :
    (∀ r : Nat, ∀ u v : Fin r → Input, ∀ w : Fin r → Output, CoefficientExact u v w → 10 ≤ r) ∧
    (∃ u v : Fin 10 → Input, ∃ w : Fin 10 → Output, CoefficientExact u v w) :=
  ⟨fun _ u v w h => standalone_length_lower u v w h,
    witnessFirst,witnessSecond,witnessOutput,witness_coefficient_exact⟩

#print axioms residual_projects
#print axioms residual_odd_support
#print axioms ordinary_rank_exactly_ten
end
end TanukiT72.OddOutputRankTen
