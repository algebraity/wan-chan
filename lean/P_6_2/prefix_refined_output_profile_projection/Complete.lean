import P_6_2.prefix_refined_output_profile_projection.Projection

namespace TanukiP62.PrefixRefinedProfile
open ThreeEvaluation Binary
noncomputable section
set_option maxHeartbeats 0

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
      Packet (projectPrefix w) (OutputProfileSorting.permuteRows e (OutputProfile.project w))
        (OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w)) ps := by
  have hold := OutputProfile.normalized_formula_projects u v w pairs terms states ev hc hp
  have hnew := packet_project w (OutputQuotientSupport.actualStates w) _
    (AllPrefixConditionalOutput.same_assignment_extension u v w pairs terms states ev hc hp _
      (OutputQuotientSupport.dag_extension w))
  obtain ⟨e,lex,hsorted⟩ := OutputProfileSorting.profile_model_can_be_sorted _ _ hold
  exact ⟨e,lex,AllPrefixConditionalOutput.canonical w,hsorted,
    OutputParityLines.profile_same_assignment _ _ hsorted.1,packet_permutation e _ _ _ _ hnew⟩

theorem ordinary_bound_implies_sorted_profile (h : OutputProfile.OrdinaryBound) :
    ∃ y x qs lex ps,OutputProfileSorting.SortedPacket x qs lex ∧
      OutputParityLines.ProfilePacket x qs ∧ Packet y x qs ps := by
  obtain ⟨u,v,w,p,t,st,ev,hc,hp⟩ := ThreeEvaluation.ordinary_polynomial_bound_iff_joint.mp h
  obtain ⟨e,lex,ps,hs,hpar,hnew⟩ := normalized_formula_projects u v w p t st ev hc hp
  exact ⟨projectPrefix w,OutputProfileSorting.permuteRows e (OutputProfile.project w),
    OutputProfileSorting.permuteStates e (OutputQuotientSupport.actualStates w),lex,ps,hs,hpar,hnew⟩

theorem no_profile_implies_no_ordinary_bound
    (h : ¬ ∃ y x qs lex ps,OutputProfileSorting.SortedPacket x qs lex ∧
      OutputParityLines.ProfilePacket x qs ∧ Packet y x qs ps) : ¬ OutputProfile.OrdinaryBound :=
  fun ho => h (ordinary_bound_implies_sorted_profile ho)

/-- The positive variable index and sign are separate mathematical data.
The encoder's signed integer is the positive index or its negation. -/
abbrev Literal := Nat × Bool
def literalValue (a : Nat → Bool) (l : Literal) : Bool := if l.2 then a l.1 else !(a l.1)
def shiftLiteral (l : Literal) : Literal := (l.1+24,l.2)
def shiftedAssignment (old prefixBits : Nat → Bool) (n : Nat) : Bool :=
  if n≤24 then prefixBits n else old (n-24)

theorem shifted_literal_value (old prefixBits : Nat → Bool) (l : Literal) (hl : 0<l.1) :
    literalValue (shiftedAssignment old prefixBits) (shiftLiteral l)=literalValue old l := by
  have hn : ¬ l.1+24≤24 := by omega
  simp [literalValue,shiftLiteral,shiftedAssignment,hn]

theorem shifted_clause_value (old prefixBits : Nat → Bool) (ls : List Literal)
    (hl : ∀ l ∈ ls,0<l.1) :
    ((ls.map shiftLiteral).any (literalValue (shiftedAssignment old prefixBits)))=
      ls.any (literalValue old) := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    simp only [List.map_cons,List.any_cons]
    rw [shifted_literal_value old prefixBits l (hl l (by simp)),ih (by intro k hk;exact hl k (by simp [hk]))]

theorem packet_counts : 3471+24+741=4236 ∧ 24+104=128 ∧
    183584+247377=430961 ∧ 1363005+2397447=3760452 ∧
    3471+24+1=3496 ∧ 3496+741-1=4236 := by decide

#print axioms normalized_formula_projects
#print axioms ordinary_bound_implies_sorted_profile
#print axioms no_profile_implies_no_ordinary_bound
#print axioms shifted_literal_value
#print axioms shifted_clause_value
#print axioms packet_counts
end
end TanukiP62.PrefixRefinedProfile
