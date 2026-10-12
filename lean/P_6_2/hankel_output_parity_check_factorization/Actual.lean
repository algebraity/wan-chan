import P_6_2.hankel_output_parity_check_factorization.Systematic

open scoped BigOperators
namespace TanukiP62.HankelOutputParity
open Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

def actualX (w : OutputBits) : Matrix (Fin 13) (Fin 8) F2 := OutputProfileCode.matrix (OutputProfile.project w)
def actualD (u v : InputBits) : Matrix (Fin 25) (Fin 13) F2 :=
  HankelTail.D (fun s i => value (u s i)) (fun s j => value (v s j))

theorem actual_output_rank (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : ThreeEvaluation.MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev) :
    (actualX w).rank=8 :=
  OutputProfileCode.profile_rank _ _ (OutputProfile.normalized_formula_projects u v w p terms oldStates ev hc hp)

theorem actual_annihilation (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : ThreeEvaluation.MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev) :
    actualD u v*actualX w=0 := by
  have he := circuit_sound u v w p terms oldStates hc
  have hi := HankelTail.selected_inputs_of_packet u v w ev hp
  have hz := HankelTail.annihilation _ _ _ he hi
  ext r j
  have hh := congrFun (congrFun hz r) (OutputProfile.coordinate j)
  change (∑ s : Fin 13, actualD u v r s *
    value (w (InputContraction.tail s) (OutputProfile.coordinate j)))=0
  exact hh

theorem actual_systematic_factorization (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : ThreeEvaluation.MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev) :
    ∃ indices : Fin 5 → Fin 13, ∃ B : Matrix (Fin 25) (Fin 5) F2,
      ∃ Z : Matrix (Fin 5) (Fin 13) F2,
      StrictMono indices ∧ actualD u v=B*Z ∧ Z.rank=5 ∧
      Z.mulVecLin.ker=(actualX w).mulVecLin.range ∧ Z*actualX w=0 ∧
      (∀ r d, B r d=actualD u v r (indices d)) ∧
      (∀ j d, Z j (indices d)=if j=d then 1 else 0) :=
  systematic_factorization _ _ (actual_output_rank u v w p terms oldStates ev hc hp)
    (actual_annihilation u v w p terms oldStates ev hc hp)

#print axioms actual_output_rank
#print axioms actual_annihilation
#print axioms actual_systematic_factorization
end
end TanukiP62.HankelOutputParity
