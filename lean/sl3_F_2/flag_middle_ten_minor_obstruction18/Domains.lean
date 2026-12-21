import sl3_F_2.flag_middle_ten_minor_obstruction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep3Chain
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem actual_tight_constraints3 (C : CompletionAt 3) :
    ∀ p∈tightInputs3,∀ t : Fin 13,incidenceFlags p.input (firstCodes 3 t)=true →
      ∀ z∈p.kernelInputs,(L*ᵥ C.E.b t) ⬝ᵥ vec 8 z=0 ∧ (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z=0 := by
  intro p hp t ht z hz
  have hg := tightGeometry3 p hp
  have hw : codeWeight 3 p.input≤(tau.contract1 (vec 8 (physical p.input))).rank := by
    rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
  have hmem : vec 8 z∈radical tau (vec 8 (physical p.input)) := by
    rw [← hg.1]
    exact kernel8_sound p.physical z (hg.2.2.2 z hz).2
  exact tight_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms C.originA C.originB
    C.originC C.annihilate 3 C.prescribed p.input hw t
    ((incidenceFlags_checked p.input (firstCodes 3 t)).1 ht) (vec 8 z) hmem

theorem domain_member3 (t : Fin 13) (v : Fin 7 → F2)
    (h : ∀ z∈rawConstraints3 t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) : v∈spanL 7 (basis3 t) := by
  apply LinearDomain7.mem_of_good _ (all_domains_good3 t) v
  intro e he
  have hm := of_decide_eq_true (List.all_eq_true.1 (all_domain_equations3 t) e he)
  obtain ⟨z,hz,rfl⟩ := List.mem_map.1 hm
  have hb := of_decide_eq_true (List.all_eq_true.1 (raw_constraints_bounded3 t) z hz)
  rw [← projected_input_dot v z hb]
  exact h z hz

/-- All full ordinary opposite factors satisfy the displayed domains,
using only actual tight slices and the exact selected whole terms. -/
theorem actual_domains3 (C : CompletionAt 3) :
    (∀ t,C.E.b t∈spanL 7 (basis3 t)) ∧ (∀ t,C.E.c t∈spanL 7 (basis3 t)) := by
  have H := actual_tight_constraints3 C
  have hv (t : Fin 13) (z : ℕ) (hz : z∈rawConstraints3 t) :
      (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z=0 ∧ (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z=0 := by
    obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
    split_ifs at hz with hact
    · exact H p hp t hact z hz
    · simp at hz
  exact ⟨fun t => domain_member3 t (C.E.b t) (fun z hz => (hv t z hz).1),
    fun t => domain_member3 t (C.E.c t) (fun z hz => (hv t z hz).2)⟩
end Sl3Rank.BinaryMinor.Rep3Chain
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.domain_member3
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.actual_domains3
