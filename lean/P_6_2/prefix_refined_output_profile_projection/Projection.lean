import P_6_2.all_prefix_conditional_output_support.Complete

namespace TanukiP62.PrefixRefinedProfile
open ThreeEvaluation OutputQuotientSupport Binary
noncomputable section
set_option maxHeartbeats 0

abbrev PrefixRows := Fin 3 → Fin 8 → Bool
abbrev PrefixStates := AllPrefixConditionalOutput.PrefixStates

def projectPrefix (w : OutputBits) : PrefixRows := fun a j => w (slot a) (OutputProfile.coordinate j)
def prefixAtom (y : PrefixRows) (ps : PrefixStates) (a : Fin 3) (q : Fin 255) : Bool :=
  if singleton q then y a (lowIndex q) else ps a (auxiliaryIndex q)
def PrefixDAG (y : PrefixRows) (ps : PrefixStates) : Prop := ∀ a : Fin 3, ∀ g : Fin 247,
  XorCNF (prefixAtom y ps a (previous (nonsingleton g)))
    (y a (lowIndex (nonsingleton g))) (ps a g)=true

def guard (y : PrefixRows) (ps : PrefixStates) (i : Fin 342) : Bool :=
  if (AllPrefixConditionalOutput.record i).prefixEvaluation=0 then
    prefixAtom y ps (AllPrefixConditionalOutput.prefixSlot i) (AllPrefixConditionalOutput.label i)
  else !prefixAtom y ps (AllPrefixConditionalOutput.prefixSlot i) (AllPrefixConditionalOutput.label i)

def CardinalClauses (y : PrefixRows) (x : OutputProfile.Rows) (qs : OutputProfile.States)
    (ps : PrefixStates) : Prop := ∀ i : Fin 342,∀ positions : Finset (Fin 13),
  positions.card=14-(AllPrefixConditionalOutput.record i).lower →
  guard y ps i=true ∨ ∃ s ∈ positions,OutputProfile.atom x qs s (AllPrefixConditionalOutput.label i)=true

structure Packet (y : PrefixRows) (x : OutputProfile.Rows) (qs : OutputProfile.States)
    (ps : PrefixStates) : Prop where
  prefix_gates : PrefixDAG y ps
  cardinal : CardinalClauses y x qs ps

theorem prefix_atom_project (w : OutputBits) (ps : PrefixStates) (a : Fin 3) (q : Fin 255) :
    AllPrefixConditionalOutput.prefixAtom w ps a q=prefixAtom (projectPrefix w) ps a q := by
  unfold AllPrefixConditionalOutput.prefixAtom OutputQuotientSupport.atom prefixAtom
  rw [OutputProfile.singleton_coordinate]
  rfl

theorem packet_project (w : OutputBits) (qs : OutputProfile.States) (ps : PrefixStates)
    (hp : AllPrefixConditionalOutput.Packet w qs ps) :
    Packet (projectPrefix w) (OutputProfile.project w) qs ps := by
  constructor
  · intro a g
    have h := hp.prefix_gates a g
    simpa only [AllPrefixConditionalOutput.PrefixDAG,prefix_atom_project,
      OutputProfile.singleton_coordinate,projectPrefix] using h
  · intro i positions hn
    have h := hp.cardinal i positions hn
    have ha : ∀ s q,OutputProfile.atom (OutputProfile.project w) qs s q=atom w qs s q := by
      intro s q
      rw [← OutputProfile.atom_lift,OutputProfile.atom_project]
    simpa only [AllPrefixConditionalOutput.guard,prefix_atom_project,guard,ha] using h

/-- All original tail primary coordinates and their complete old parity
state blocks move under one common permutation; the prefixes stay fixed. -/
theorem packet_permutation (e : Equiv.Perm (Fin 13))
    (y : PrefixRows) (x : OutputProfile.Rows) (qs : OutputProfile.States) (ps : PrefixStates)
    (hp : Packet y x qs ps) :
    Packet y (OutputProfileSorting.permuteRows e x) (OutputProfileSorting.permuteStates e qs) ps := by
  refine ⟨hp.prefix_gates,?_⟩
  intro i positions hn
  have hcard : (positions.map e.toEmbedding).card=14-(AllPrefixConditionalOutput.record i).lower := by
    rw [Finset.card_map,hn]
  rcases hp.cardinal i (positions.map e.toEmbedding) hcard with hg|⟨t,ht,ha⟩
  · exact Or.inl hg
  · obtain ⟨s,hs,hst⟩ := Finset.mem_map.mp ht
    refine Or.inr ⟨s,hs,?_⟩
    change e s=t at hst
    rw [OutputProfileSorting.atom_permutation,hst]
    exact ha

#print axioms prefix_atom_project
#print axioms packet_project
#print axioms packet_permutation
end
end TanukiP62.PrefixRefinedProfile
