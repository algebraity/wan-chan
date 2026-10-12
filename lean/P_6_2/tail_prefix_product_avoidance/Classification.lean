import P_6_2.hankel_rank_five_tail_factorization.Matrices

namespace TanukiP62.TailPrefixAvoidance
open ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def dyad (u v : VecIn) : Matrix (Fin 6) (Fin 6) F2 := fun i j => u i*v j

def Good (u v : VecIn) : Prop := ∀ a : Fin 3, ¬(u=selected a ∧ v=selected a)

/-- Complete finite classification on both independent six-coordinate lists. -/
theorem rank_one_classification : ∀ u v : VecIn, u≠0 → v≠0 →
    HankelTail.quotient (dyad u v)=0 → ∃ a : Fin 3, u=selected a ∧ v=selected a := by
  unfold HankelTail.quotient dyad HankelTail.rowPair HankelTail.rowBase HankelTail.base HankelTail.degree selected
  decide +kernel

/-- Actual tail quotient columns cannot vanish after prefix avoidance. -/
theorem quotient_column_nonzero (u v : Rows) (w : Outputs) (hs : Shape u v w)
    (hg : ∀ s : Fin 13, Good (u (InputContraction.tail s)) (v (InputContraction.tail s))) :
    ∀ s : Fin 13, (fun r => HankelTail.D u v r s)≠0 := by
  intro s hz
  have hq : HankelTail.quotient (dyad (u (InputContraction.tail s)) (v (InputContraction.tail s)))=0 := hz
  obtain ⟨a,hu,hv⟩ := rank_one_classification _ _ (hs.2.1 _).1 (hs.2.1 _).2 hq
  exact hg s a ⟨hu,hv⟩

#print axioms rank_one_classification
#print axioms quotient_column_nonzero
end
end TanukiP62.TailPrefixAvoidance
