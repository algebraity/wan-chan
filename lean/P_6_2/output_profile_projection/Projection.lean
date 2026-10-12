import P_6_2.output_quotient_tail_support.Packet
import P_6_2.three_evaluation_product_normalization.Complete

namespace TanukiP62.OutputProfile
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev Rows := Fin 13 → Fin 8 → Bool
abbrev States := OutputQuotientSupport.States

def coordinate (j : Fin 8) : Fin 11 := ⟨j.val+1,by omega⟩

/-- Actual tail output coordinates one through eight. -/
def project (w : OutputBits) : Rows := fun s j => w (InputContraction.tail s) (coordinate j)

/-- An auxiliary embedding used only to reuse the exact profile packet.
The packet reads just these 104 entries; other entries have no constraints. -/
def lift (x : Rows) : OutputBits := fun s k =>
  if hs : 3 ≤ s.val then
    if hk : 1 ≤ k.val ∧ k.val ≤ 8 then x ⟨s.val-3,by omega⟩ ⟨k.val-1,by omega⟩
    else false
  else false

theorem lift_middle (x : Rows) (s : Fin 13) (j : Fin 8) :
    lift x (InputContraction.tail s) (coordinate j) = x s j := by
  simp [lift,InputContraction.tail,coordinate]

theorem project_lift (x : Rows) : project (lift x) = x := by
  funext s j
  exact lift_middle x s j

theorem singleton_coordinate (a : Fin 255) :
    OutputQuotientSupport.singletonCoordinate a = coordinate (OutputQuotientSupport.lowIndex a) := rfl

theorem lift_project_primary (w : OutputBits) (s : Fin 13) (a : Fin 255) :
    lift (project w) (InputContraction.tail s) (OutputQuotientSupport.singletonCoordinate a) =
      w (InputContraction.tail s) (OutputQuotientSupport.singletonCoordinate a) := by
  rw [singleton_coordinate,lift_middle]
  rfl

theorem atom_project (w : OutputBits) (states : States) (s : Fin 13) (a : Fin 255) :
    OutputQuotientSupport.atom (lift (project w)) states s a = OutputQuotientSupport.atom w states s a := by
  unfold OutputQuotientSupport.atom
  rw [lift_project_primary]

theorem dag_project (w : OutputBits) (states : States) :
    OutputQuotientSupport.DAG (lift (project w)) states ↔ OutputQuotientSupport.DAG w states := by
  unfold OutputQuotientSupport.DAG
  simp_rw [atom_project,lift_project_primary]

theorem cardinal_project (w : OutputBits) (states : States) :
    OutputQuotientSupport.CardinalClauses (lift (project w)) states ↔ OutputQuotientSupport.CardinalClauses w states := by
  unfold OutputQuotientSupport.CardinalClauses
  simp_rw [atom_project]

/-- Standalone unsorted output-profile CNF semantics: only 104 primary
bits and 247 exact XOR states per row occur. -/
def Packet (x : Rows) (states : States) : Prop := OutputQuotientSupport.Packet (lift x) states

def atom (x : Rows) (states : States) (s : Fin 13) (a : Fin 255) : Bool :=
  if OutputQuotientSupport.singleton a then x s (OutputQuotientSupport.lowIndex a)
  else states s (OutputQuotientSupport.auxiliaryIndex a)

def DAG (x : Rows) (states : States) : Prop :=
  ∀ s : Fin 13, ∀ g : Fin 247,
    XorCNF (atom x states s (OutputQuotientSupport.previous (OutputQuotientSupport.nonsingleton g)))
      (x s (OutputQuotientSupport.lowIndex (OutputQuotientSupport.nonsingleton g))) (states s g) = true

def CardinalClauses (x : Rows) (states : States) : Prop :=
  ∀ a : Fin 255, ∀ positions : Finset (Fin 13),
    positions.card = 14-(OutputQuotientSupport.bound a).lower →
      ∃ s ∈ positions, atom x states s a = true

theorem atom_lift (x : Rows) (states : States) (s : Fin 13) (a : Fin 255) :
    OutputQuotientSupport.atom (lift x) states s a = atom x states s a := by
  unfold OutputQuotientSupport.atom atom
  rw [singleton_coordinate,lift_middle]

/-- Explicit row-only semantics, with no full-tensor equations or other
primary coordinates hidden in the auxiliary embedding. -/
theorem packet_exact (x : Rows) (states : States) :
    Packet x states ↔ DAG x states ∧ CardinalClauses x states := by
  have hd : OutputQuotientSupport.DAG (lift x) states ↔ DAG x states := by
    unfold OutputQuotientSupport.DAG DAG
    simp_rw [atom_lift,singleton_coordinate,lift_middle]
  have hc : OutputQuotientSupport.CardinalClauses (lift x) states ↔ CardinalClauses x states := by
    unfold OutputQuotientSupport.CardinalClauses CardinalClauses
    simp_rw [atom_lift]
  constructor
  · intro h
    exact ⟨hd.mp h.evaluation_gates,hc.mp h.cardinal_clauses⟩
  · rintro ⟨hg,hc'⟩
    exact ⟨hd.mpr hg,hc.mpr hc'⟩

theorem packet_project (w : OutputBits) (states : States) :
    Packet (project w) states ↔ OutputQuotientSupport.Packet w states := by
  constructor
  · intro h
    exact ⟨(dag_project w states).mp h.evaluation_gates,
      (cardinal_project w states).mp h.cardinal_clauses⟩
  · intro h
    exact ⟨(dag_project w states).mpr h.evaluation_gates,
      (cardinal_project w states).mpr h.cardinal_clauses⟩

theorem normalized_formula_projects (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev) :
    Packet (project w) (OutputQuotientSupport.actualStates w) := by
  exact (packet_project w _).mpr (OutputQuotientSupport.same_assignment_extension u v w pairs terms oldStates ev hc hp)

def OrdinaryBound : Prop :=
  ∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
    ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b

theorem ordinary_bound_implies_profile (h : OrdinaryBound) : ∃ x states, Packet x states := by
  obtain ⟨u,v,w,p,t,st,ev,hc,hp⟩ :=
    ThreeEvaluation.ordinary_polynomial_bound_iff_joint.mp h
  exact ⟨project w,OutputQuotientSupport.actualStates w,normalized_formula_projects u v w p t st ev hc hp⟩

theorem no_profile_implies_no_ordinary_bound
    (h : ¬ ∃ x states, Packet x states) : ¬ OrdinaryBound := by
  exact fun ho => h (ordinary_bound_implies_profile ho)

#print axioms project_lift
#print axioms packet_exact
#print axioms packet_project
#print axioms normalized_formula_projects
#print axioms ordinary_bound_implies_profile
#print axioms no_profile_implies_no_ordinary_bound
end
end TanukiP62.OutputProfile
