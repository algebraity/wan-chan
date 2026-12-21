import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainBasics
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

theorem actual_tight_constraints14 (C : CompletionAt 14) :
    ∀ p∈tightInputs14,∀ t : Fin 13,incidenceFlags p.input (firstCodes 14 t)=true →
      ∀ z∈p.kernelInputs,(L*ᵥ C.E.b t) ⬝ᵥ vec 8 z=0 ∧ (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z=0 := by
  intro p hp t ht z hz
  have hg := tightGeometry14 p hp
  have hw : codeWeight 14 p.input≤(tau.contract1 (vec 8 (physical p.input))).rank := by
    rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
  have hmem : vec 8 z∈radical tau (vec 8 (physical p.input)) := by
    rw [← hg.1]
    exact kernel8_sound p.physical z (hg.2.2.2 z hz).2
  exact tight_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms C.originA C.originB
    C.originC C.annihilate 14 C.prescribed p.input hw t
    ((incidenceFlags_checked p.input (firstCodes 14 t)).1 ht) (vec 8 z) hmem

theorem actual_line_choices14 (C : CompletionAt 14) :
    ∃ a b : Fin 3 → Fin 7,
      (∀ f t,incidenceFlags (flagInputs14 f) (firstCodes 14 t)=true →
        rows (flagRecords14 f)*ᵥ(L*ᵥ C.E.b t)=0 ∨
        rows (flagRecords14 f)*ᵥ(L*ᵥ C.E.b t)=vec 4 (sevenLineMasks (a f))) ∧
      (∀ f t,incidenceFlags (flagInputs14 f) (firstCodes 14 t)=true →
        rows (flagRecords14 f)*ᵥ(L*ᵥ C.E.c t)=0 ∨
        rows (flagRecords14 f)*ᵥ(L*ᵥ C.E.c t)=vec 4 (sevenLineMasks (b f))) := by
  classical
  have H (f : Fin 3) := six_opposite_seven_line_domains C.T C.actual C.E C.liveSet C.liveSet_eq
    C.terms C.originA C.originB C.originC C.annihilate 14 C.prescribed (flagInputs14 f) (flagRecords14 f)
    (flagGeometry14 f).1 (flagGeometry14 f).2.1 (flagGeometry14 f).2.2.1 (flagGeometry14 f).2.2.2
  choose a b hA hB hac hbc using H
  refine ⟨a,b,?_,?_⟩
  · intro f t ht
    exact hA f t ((incidenceFlags_checked (flagInputs14 f) (firstCodes 14 t)).1 ht)
  · intro f t ht
    exact hB f t ((incidenceFlags_checked (flagInputs14 f) (firstCodes 14 t)).1 ht)

theorem raw_constraints_vanish14 (g : Fin 13 → Fin 7 → F2) (ch : Fin 3 → Fin 7)
    (htight : ∀ p∈tightInputs14,∀ t : Fin 13,incidenceFlags p.input (firstCodes 14 t)=true →
      ∀ z∈p.kernelInputs,(L*ᵥ g t) ⬝ᵥ vec 8 z=0)
    (hline : ∀ f t,incidenceFlags (flagInputs14 f) (firstCodes 14 t)=true →
      rows (flagRecords14 f)*ᵥ(L*ᵥ g t)=0 ∨
      rows (flagRecords14 f)*ᵥ(L*ᵥ g t)=vec 4 (sevenLineMasks (ch f))) :
    ∀ t z,z∈rawConstraints14 ch t → (L*ᵥ g t) ⬝ᵥ vec 8 z=0 := by
  intro t z hz
  unfold rawConstraints14 at hz
  rcases List.mem_append.1 hz with hz | hz
  · obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
    split_ifs at hz with hact
    · exact htight p hp t hact z hz
    · simp at hz
  · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
    split_ifs at hz with hact
    · obtain ⟨hlt,q,heq,hzero⟩ := lineKernelGeometry14 f (ch f) z hz
      rw [heq]
      exact common_line_kernel_vanish (rows (flagRecords14 f)) (L*ᵥ g t)
        (vec 4 (sevenLineMasks (ch f))) (vec 4 q.val) hzero (hline f t hact)
    · simp at hz

/-- Every actual case14 completion belongs to one of all343 displayed full
opposite domains in each mode. Basis membership is derived, not assumed. -/
theorem actual_domain_memberships14 (C : CompletionAt 14) :
    ∃ a b : Fin 3 → Fin 7,
      (∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 (choiceIndex14 (a 0) (a 1) (a 2)) t)).basisMasks) ∧
      (∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 (choiceIndex14 (b 0) (b 1) (b 2)) t)).basisMasks) := by
  obtain ⟨a,b,hA,hB⟩ := actual_line_choices14 C
  have ht := actual_tight_constraints14 C
  have hu := raw_constraints_vanish14 C.E.b a (fun p hp t hact z hz => (ht p hp t hact z hz).1) hA
  have hv := raw_constraints_vanish14 C.E.c b (fun p hp t hact z hz => (ht p hp t hact z hz).2) hB
  have ha : choiceVector14 (a 0) (a 1) (a 2)=a := by ext f;fin_cases f <;> rfl
  have hb : choiceVector14 (b 0) (b 1) (b 2)=b := by ext f;fin_cases f <;> rfl
  refine ⟨a,b,?_,?_⟩
  · intro t
    apply domain_member_of_raw_constraints
    rw [ha]
    exact hu t
  · intro t
    apply domain_member_of_raw_constraints
    rw [hb]
    exact hv t
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.actual_domain_memberships14
