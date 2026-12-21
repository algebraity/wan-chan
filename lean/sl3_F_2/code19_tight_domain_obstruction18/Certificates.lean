import sl3_F_2.code19_tight_domain_obstruction18.Data

namespace Sl3Rank.CodeTightDomains.Code19
open Bits Matrix
set_option maxHeartbeats 1400000

theorem delta_uniform (δ : Fin 18 → F2)
    (h : ∀ j,rowEquation δ (deltaRows.getD j 0) 0) : ∀ t,δ t=δ 0 := by
  have hzResults : ∀ i : Fin 17,deltaResults.getD i 0=0 := by decide +kernel
  have hi (i : Fin 17) : δ ⟨i.val+1,by omega⟩=δ 0 := by
    obtain ⟨hrow,hrhs,hmask⟩ := delta_certificates_checked i
    have hh := certificate_relation δ deltaRows (List.replicate 56 0)
      (deltaRefs.getD i []) _ _ hrow hrhs (fun j hj => by
        have hz : (List.replicate 56 0).getD j 0=0 := by
          simp only [List.getD_eq_getElem?_getD,List.getElem?_replicate]
          split_ifs <;> rfl
        rw [hz];exact h j)
    rw [hmask,hzResults i] at hh
    have hp := pair_relation_value δ i 0 hh
    simpa [bitF] using hp
  intro t
  refine Fin.cases rfl (fun i => ?_) t
  exact hi i

theorem delta_two_cases (δ : Fin 18 → F2)
    (h : ∀ j,rowEquation δ (deltaRows.getD j 0) 0) : δ=0 ∨ δ=1 := by
  have hu := delta_uniform δ h
  rcases F2.eq_zero_or_eq_one (δ 0) with hz | ho
  · left;funext t;rw [hu,hz];rfl
  · right;funext t;rw [hu,ho];rfl

def epsilonRelations (e : Fin 18 → F2) : Prop :=
  ∀ i : Fin 17,e ⟨i.val+1,by omega⟩=e 0+bitF (epsilonResults.getD i 0) 0

theorem epsilon_relation (e : Fin 18 → F2)
    (h : ∀ j,rowEquation e (epsilonRows.getD j 0) (epsilonRhs.getD j 0)) :
    epsilonRelations e := by
  intro i
  obtain ⟨hrow,hrhs,hmask⟩ := epsilon_certificates_checked i
  have hh := certificate_relation e epsilonRows epsilonRhs
    (epsilonRefs.getD i []) _ _ hrow hrhs (fun j hj => h j)
  rw [hmask] at hh
  exact pair_relation_value e i _ hh

theorem epsilon_two_cases (e : Fin 18 → F2)
    (h : ∀ j,rowEquation e (epsilonRows.getD j 0) (epsilonRhs.getD j 0)) :
    e=vec 18 49365 ∨ e=vec 18 212778 := by
  have hr := epsilon_relation e h
  rcases F2.eq_zero_or_eq_one (e 0) with hz | ho
  · right
    funext t
    refine Fin.cases (by simpa [vec,bitF] using hz) (fun i => ?_) t
    change e ⟨i.val+1,by omega⟩=vec 18 212778 ⟨i.val+1,by omega⟩
    rw [hr i,hz,zero_add]
    revert i;decide +kernel
  · left
    funext t
    refine Fin.cases (by simpa [vec,bitF] using ho) (fun i => ?_) t
    change e ⟨i.val+1,by omega⟩=vec 18 49365 ⟨i.val+1,by omega⟩
    rw [hr i,ho]
    revert i;decide +kernel

def epsilonUsed : List ℕ := [18,20,22,26,28,34,50,66,82,98,114,162,166,170,172,178,220]

theorem epsilon_refs_used : ∀ i : Fin 17,∀ j∈epsilonRefs.getD i [],j∈epsilonUsed := by decide +kernel

theorem epsilon_relation_from_used (e : Fin 18 → F2)
    (h : ∀ j∈epsilonUsed,rowEquation e (epsilonRows.getD j 0) (epsilonRhs.getD j 0)) :
    epsilonRelations e := by
  intro i
  obtain ⟨hrow,hrhs,hmask⟩ := epsilon_certificates_checked i
  have hh := certificate_relation e epsilonRows epsilonRhs
    (epsilonRefs.getD i []) _ _ hrow hrhs (fun j hj => h j (epsilon_refs_used i j hj))
  rw [hmask] at hh
  exact pair_relation_value e i _ hh

theorem epsilon_two_cases_from_used (e : Fin 18 → F2)
    (h : ∀ j∈epsilonUsed,rowEquation e (epsilonRows.getD j 0) (epsilonRhs.getD j 0)) :
    e=vec 18 49365 ∨ e=vec 18 212778 := by
  have hr := epsilon_relation_from_used e h
  rcases F2.eq_zero_or_eq_one (e 0) with hz | ho
  · right
    funext t
    refine Fin.cases (by simpa [vec,bitF] using hz) (fun i => ?_) t
    change e ⟨i.val+1,by omega⟩=vec 18 212778 ⟨i.val+1,by omega⟩
    rw [hr i,hz,zero_add]
    revert i;decide +kernel
  · left
    funext t
    refine Fin.cases (by simpa [vec,bitF] using ho) (fun i => ?_) t
    change e ⟨i.val+1,by omega⟩=vec 18 49365 ⟨i.val+1,by omega⟩
    rw [hr i,ho]
    revert i;decide +kernel

end Sl3Rank.CodeTightDomains.Code19
#print axioms Sl3Rank.CodeTightDomains.Code19.epsilon_two_cases
