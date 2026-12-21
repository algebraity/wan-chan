import sl3_F_2.flag_near5_six_double_quotient18.AugmentGroups
import sl3_F_2.flag_near5_six_double_quotient18.GroupedQuotient

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset Bits FiveSpaces GroupProjection
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

abbrev Other (e : Fin 6) := {g : Fin 6 // g≠e}

def restrictLabels (e : Fin 6) (labels : Fin 7 → Option (Fin 6)) (t : Fin 7) : Option (Other e) :=
  match labels t with
  | none => none
  | some g => if hg : g≠e then some ⟨g,hg⟩ else none

theorem restrictLabels_eq (e : Fin 6) (labels : Fin 7 → Option (Fin 6)) (g : Other e) (t : Fin 7) :
    restrictLabels e labels t=some g ↔ labels t=some g.val := by
  classical
  cases ht : labels t with
  | none => simp [restrictLabels,ht]
  | some k =>
    by_cases hk : k≠e
    · simp only [restrictLabels,ht,dif_pos hk,Option.some.injEq]
      change (⟨k,hk⟩ : Other e)=g ↔ k=g.val
      exact Subtype.ext_iff
    · have hne : k≠g.val := by intro h;exact g.property (h ▸ not_not.1 hk)
      simp [restrictLabels,ht,hk,hne]

theorem other_card : ∀ e : Fin 6,Fintype.card (Other e)=5 := by decide +kernel

theorem nonzero_vec_three (v : V3) (hv : v≠0) : ∃ k : Fin 7,vec 3 (k.val+1)=v := by
  obtain ⟨n,hn,he⟩ := Sl3.exists_vec 3 v
  have hn0 : n≠0 := by
    intro h
    subst n
    exact hv (by simpa only [vec_zero] using he.symm)
  refine ⟨⟨n-1,by omega⟩,?_⟩
  simpa only [Nat.sub_add_cancel (by omega : 1≤n)] using he

/-- Remove the distinguished type. The five other types are all present,
retain their common nonzero group sum, and have fixed ordered factors. -/
theorem restricted_groups (m : Fin 7) (e : Fin 6)
    (labels : Fin 7 → Option (Fin 6)) (a b c : Fin 7 → V3) (h : V3) (hn : h≠0)
    (hp : ∀ t,productVector (a t) (c t)=typeOrZero m (labels t))
    (hs : ∀ g,g≠e → (∑ t∈univ.filter (fun t => labels t=some g),b t)=h) :
    (∀ g : Other e,∃ t,restrictLabels e labels t=some g) ∧
    (∀ g : Other e,∑ t∈univ.filter (fun t => restrictLabels e labels t=some g),b t=h) ∧
    ∃ A C : Other e → V3,∀ g t,restrictLabels e labels t=some g → a t=A g ∧ c t=C g := by
  classical
  have hf (g : Other e) : ∃ t,labels t=some g.val := by
    by_contra hn'
    have hz : univ.filter (fun t => labels t=some g.val)=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.2
      intro t ht
      exact hn' ⟨t,(mem_filter.1 ht).2⟩
    have hh := hs g.val g.property
    rw [hz,sum_empty] at hh
    exact hn hh.symm
  choose pick hpick using hf
  refine ⟨?_,?_,fun g => a (pick g),fun g => c (pick g),?_⟩
  · intro g
    exact ⟨pick g,(restrictLabels_eq e labels g _).2 (hpick g)⟩
  · intro g
    simpa only [restrictLabels_eq] using hs g.val g.property
  · intro g t ht
    have ht' := (restrictLabels_eq e labels g t).1 ht
    have he : productVector (a t) (c t)=productVector (a (pick g)) (c (pick g)) := by
      rw [hp t,hp (pick g),ht',hpick]
    have hnz : productVector (a t) (c t)≠0 := by
      rw [hp t,ht']
      exact type_nonzero_checked m g.val
    exact product_factors_unique hnz he

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.restricted_groups
