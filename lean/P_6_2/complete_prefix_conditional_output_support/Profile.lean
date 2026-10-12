import P_6_2.complete_prefix_conditional_output_support.Complete
import P_6_2.prefix_refined_output_profile_projection.Complete

namespace TanukiP62.CompletePrefixConditional
open ThreeEvaluation Binary
noncomputable section
set_option maxHeartbeats 0

abbrev PrefixRows := PrefixRefinedProfile.PrefixRows

def profileGuard (y : PrefixRows) (ps : PrefixStates) (i : Fin 2040) (a : Fin 3) : Bool :=
  if expected i a then !PrefixRefinedProfile.prefixAtom y ps a (label i)
  else PrefixRefinedProfile.prefixAtom y ps a (label i)

def ProfileCardinal (y : PrefixRows) (x : OutputProfile.Rows) (qs : OutputProfile.States)
    (ps : PrefixStates) : Prop := ∀ i : Fin 2040,∀ positions : Finset (Fin 13),
  positions.card=14-(record i).lower →
  (∃ a : Fin 3,profileGuard y ps i a=true) ∨ ∃ s ∈ positions,OutputProfile.atom x qs s (label i)=true

structure ProfilePacket (y : PrefixRows) (x : OutputProfile.Rows) (qs : OutputProfile.States)
    (ps : PrefixStates) : Prop where
  prefix_gates : PrefixRefinedProfile.PrefixDAG y ps
  cardinal : ProfileCardinal y x qs ps

theorem packet_project (w : OutputBits) (qs : OutputProfile.States) (ps : PrefixStates)
    (hp : Packet w qs ps) :
    ProfilePacket (PrefixRefinedProfile.projectPrefix w) (OutputProfile.project w) qs ps := by
  constructor
  · intro a g
    have h := hp.prefix_gates a g
    simpa only [AllPrefixConditionalOutput.PrefixDAG,PrefixRefinedProfile.prefix_atom_project,
      OutputProfile.singleton_coordinate,PrefixRefinedProfile.projectPrefix] using h
  · intro i positions hn
    have h := hp.cardinal i positions hn
    have ha : ∀ s q,OutputProfile.atom (OutputProfile.project w) qs s q=OutputQuotientSupport.atom w qs s q := by
      intro s q
      rw [← OutputProfile.atom_lift,OutputProfile.atom_project]
    simpa only [guardLiteral,PrefixRefinedProfile.prefix_atom_project,profileGuard,ha] using h

theorem profile_permutation (e : Equiv.Perm (Fin 13))
    (y : PrefixRows) (x : OutputProfile.Rows) (qs : OutputProfile.States) (ps : PrefixStates)
    (hp : ProfilePacket y x qs ps) :
    ProfilePacket y (OutputProfileSorting.permuteRows e x) (OutputProfileSorting.permuteStates e qs) ps := by
  refine ⟨hp.prefix_gates,?_⟩
  intro i positions hn
  have hcard : (positions.map e.toEmbedding).card=14-(record i).lower := by rw [Finset.card_map,hn]
  rcases hp.cardinal i (positions.map e.toEmbedding) hcard with hg|⟨t,ht,ha⟩
  · exact Or.inl hg
  · obtain ⟨s,hs,hst⟩ := Finset.mem_map.mp ht
    change e s=t at hst
    refine Or.inr ⟨s,hs,?_⟩
    rw [OutputProfileSorting.atom_permutation,hst]
    exact ha

theorem normalized_formula_projects (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev) :
    ∃ e : Equiv.Perm (Fin 13),∃ lex,∃ ps,
      OutputProfileSorting.SortedPacket
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) lex ∧
      OutputParityLines.ProfilePacket
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) ∧
      ProfilePacket (PrefixRefinedProfile.projectPrefix w)
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) ps := by
  have hold := OutputProfile.normalized_formula_projects u v w pairs terms states ev hc hp
  have hnew := packet_project w (OutputQuotientSupport.actualStates w) _
    (same_assignment_extension u v w pairs terms states ev hc hp _ (OutputQuotientSupport.dag_extension w))
  obtain ⟨e,lex,hsorted⟩ := OutputProfileSorting.profile_model_can_be_sorted _ _ hold
  exact ⟨e,lex,AllPrefixConditionalOutput.canonical w,hsorted,
    OutputParityLines.profile_same_assignment _ _ hsorted.1,profile_permutation e _ _ _ _ hnew⟩

theorem ordinary_bound_implies_sorted_profile (h : OutputProfile.OrdinaryBound) :
    ∃ y x qs lex ps,OutputProfileSorting.SortedPacket x qs lex ∧
      OutputParityLines.ProfilePacket x qs ∧ ProfilePacket y x qs ps := by
  obtain ⟨u,v,w,p,t,st,ev,hc,hp⟩ := ThreeEvaluation.ordinary_polynomial_bound_iff_joint.mp h
  obtain ⟨e,lex,ps,hs,hpar,hnew⟩ := normalized_formula_projects u v w p t st ev hc hp
  exact ⟨PrefixRefinedProfile.projectPrefix w,OutputProfileSorting.permuteRows e (OutputProfile.project w),
    OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w),lex,ps,hs,hpar,hnew⟩

theorem no_profile_implies_no_ordinary_bound
    (h : ¬ ∃ y x qs lex ps,OutputProfileSorting.SortedPacket x qs lex ∧
      OutputParityLines.ProfilePacket x qs ∧ ProfilePacket y x qs ps) : ¬ OutputProfile.OrdinaryBound :=
  fun ho => h (ordinary_bound_implies_sorted_profile ho)

/-- Extend the already allocated standalone prefix DAGs and preserve the
342 one-bit scopes; the complete family adds no variables. -/
theorem normalized_formula_projects_joint (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev) :
    ∃ e : Equiv.Perm (Fin 13),∃ lex,∃ ps,
      OutputProfileSorting.SortedPacket
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) lex ∧
      OutputParityLines.ProfilePacket
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) ∧
      PrefixRefinedProfile.Packet (PrefixRefinedProfile.projectPrefix w)
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) ps ∧
      ProfilePacket (PrefixRefinedProfile.projectPrefix w)
        (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) ps := by
  obtain ⟨e,lex,ps,hs,hpar,hwide⟩ := PrefixRefinedProfile.normalized_formula_projects u v w pairs terms states ev hc hp
  have hd : AllPrefixConditionalOutput.PrefixDAG w ps := by
    intro a g
    have h := hwide.prefix_gates a g
    simpa only [AllPrefixConditionalOutput.PrefixDAG,PrefixRefinedProfile.prefix_atom_project,
      OutputProfile.singleton_coordinate,PrefixRefinedProfile.projectPrefix] using h
  have hfull := packet_project w (OutputQuotientSupport.actualStates w) ps
    (same_assignment_necessity u v w pairs terms states ev hc hp _ (OutputQuotientSupport.dag_extension w) ps hd)
  exact ⟨e,lex,ps,hs,hpar,hwide,profile_permutation e _ _ _ _ hfull⟩

theorem ordinary_bound_implies_joint_profile (h : OutputProfile.OrdinaryBound) :
    ∃ y x qs lex ps,OutputProfileSorting.SortedPacket x qs lex ∧
      OutputParityLines.ProfilePacket x qs ∧ PrefixRefinedProfile.Packet y x qs ps ∧ ProfilePacket y x qs ps := by
  obtain ⟨u,v,w,p,t,st,ev,hc,hp⟩ := ThreeEvaluation.ordinary_polynomial_bound_iff_joint.mp h
  obtain ⟨e,lex,ps,hs,hpar,hwide,hfull⟩ := normalized_formula_projects_joint u v w p t st ev hc hp
  exact ⟨PrefixRefinedProfile.projectPrefix w,OutputProfileSorting.permuteRows e (OutputProfile.project w),
    OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w),lex,ps,hs,hpar,hwide,hfull⟩

theorem no_joint_profile_implies_no_ordinary_bound
    (h : ¬ ∃ y x qs lex ps,OutputProfileSorting.SortedPacket x qs lex ∧
      OutputParityLines.ProfilePacket x qs ∧ PrefixRefinedProfile.Packet y x qs ps ∧ ProfilePacket y x qs ps) :
    ¬ OutputProfile.OrdinaryBound := fun ho => h (ordinary_bound_implies_joint_profile ho)

theorem augmented_profile_counts : 4236+0=4236 ∧
    430961+1925703=2356664 ∧ 3760452+21853143=25613595 := by decide

theorem profile_counts : 3471+24+741=4236 ∧ 24+104=128 ∧
    183584+1928667=2112251 ∧ 1363005+21862035=23225040 := by decide

#print axioms packet_project
#print axioms profile_permutation
#print axioms normalized_formula_projects
#print axioms ordinary_bound_implies_sorted_profile
#print axioms no_profile_implies_no_ordinary_bound
#print axioms normalized_formula_projects_joint
#print axioms ordinary_bound_implies_joint_profile
#print axioms no_joint_profile_implies_no_ordinary_bound
#print axioms augmented_profile_counts
#print axioms profile_counts
end
end TanukiP62.CompletePrefixConditional
