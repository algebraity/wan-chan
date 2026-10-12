import P_6_2.all_prefix_conditional_output_support.Interfaces

namespace TanukiP62.AllPrefixConditionalOutput
open ThreeEvaluation OutputQuotientSupport Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev PrefixStates := Fin 3 → Fin 247 → Bool

def repeated (w : OutputBits) (a : Fin 3) : OutputBits := fun _ k => w (slot a) k
def repeatedStates (ps : PrefixStates) (a : Fin 3) : OutputQuotientSupport.States := fun _ => ps a

def prefixAtom (w : OutputBits) (ps : PrefixStates) (a : Fin 3) (q : Fin 255) : Bool :=
  atom (repeated w a) (repeatedStates ps a) 0 q

def PrefixDAG (w : OutputBits) (ps : PrefixStates) : Prop := ∀ a : Fin 3, ∀ g : Fin 247,
  XorCNF (prefixAtom w ps a (previous (nonsingleton g)))
    (w (slot a) (singletonCoordinate (nonsingleton g))) (ps a g)=true

theorem repeated_dag (w : OutputBits) (ps : PrefixStates) (hd : PrefixDAG w ps) (a : Fin 3) :
    DAG (repeated w a) (repeatedStates ps a) := by
  intro s g
  exact hd a g

theorem prefix_atom_value (w : OutputBits) (ps : PrefixStates) (hd : PrefixDAG w ps)
    (a : Fin 3) (q : Fin 255) :
    value (prefixAtom w ps a q)=outputEvaluation q (fun k => value (w (slot a) k)) := by
  exact dag_sound (repeated w a) (repeatedStates ps a) (repeated_dag w ps hd a) 0 q

def canonical (w : OutputBits) : PrefixStates := fun a g =>
  encode (outputEvaluation (nonsingleton g) (fun k => value (w (slot a) k)))

theorem prefix_dag_extension (w : OutputBits) : PrefixDAG w (canonical w) := by
  intro a g
  exact (dag_extension (repeated w a)) 0 g

#print axioms repeated_dag
#print axioms prefix_atom_value
#print axioms prefix_dag_extension
end
end TanukiP62.AllPrefixConditionalOutput
