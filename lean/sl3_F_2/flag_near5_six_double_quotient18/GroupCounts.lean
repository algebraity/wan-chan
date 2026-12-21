import sl3_F_2.flag_near5_six_double_quotient18.GroupedRelations

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset FiveSpaces GroupProjection
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

def countGroup (labels : Fin 7 → Option (Fin 6)) (g : Fin 6) : ℕ :=
  (univ.filter fun t => labels t=some g).card

def presentNonE (labels : Fin 7 → Option (Fin 6)) (e : Fin 6) : Finset (Fin 6) :=
  univ.filter fun g => g≠e ∧ 0<countGroup labels g

theorem sum_counts_le (labels : Fin 7 → Option (Fin 6)) (N : Finset (Fin 6)) :
    (∑ g∈N,countGroup labels g)≤7 := by
  classical
  have hh : (∑ g : Option (Fin 6),(univ.filter fun t => labels t=g).card)=7 := by
    simp_rw [card_eq_sum_ones]
    rw [sum_fiberwise]
    simp
  rw [Fintype.sum_option] at hh
  have hfull : (∑ g : Fin 6,countGroup labels g)≤7 := by
    change (univ.filter fun t => labels t=none).card+(∑ g : Fin 6,countGroup labels g)=7 at hh
    omega
  have hs : (∑ g∈N,countGroup labels g)≤∑ g : Fin 6,countGroup labels g :=
    Finset.sum_le_sum_of_subset_of_nonneg (subset_univ N) (fun _ _ _ => Nat.zero_le _)
  exact hs.trans hfull

theorem covered_span_bound {ι κ : Type*} [Fintype ι] [DecidableEq κ]
    (p : ι → V9) (w : κ → V9) (G : Finset κ)
    (hp : ∀ t,p t=0 ∨ ∃ g∈G,p t=w g) :
    Module.finrank F2 (Submodule.span F2 (Set.range p))≤G.card := by
  classical
  have hs : Submodule.span F2 (Set.range p)≤Submodule.span F2 (Set.range fun g : G => w g) := by
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    rcases hp t with hz | ⟨g,hg,he⟩
    · rw [hz];exact Submodule.zero_mem _
    · rw [he];exact Submodule.subset_span ⟨⟨g,hg⟩,rfl⟩
  have hh := finrank_range_le_card (R := F2) (fun g : G => w g)
  change Module.finrank F2 (Submodule.span F2 (Set.range fun g : G => w g))≤Fintype.card G at hh
  rw [Fintype.card_coe] at hh
  exact (Submodule.finrank_mono hs).trans hh

def extendTypes (m : Fin 7) (e : Fin 6) (labels : Fin 7 → Option (Fin 6)) : Fin 8 → V9 :=
  Fin.lastCases (typeVector m e) (fun t => typeOrZero m (labels t))

theorem rank_requires_four_groups (m : Fin 7) (e : Fin 6) (labels : Fin 7 → Option (Fin 6))
    (hrank : Module.finrank F2 (Submodule.span F2 (Set.range (extendTypes m e labels)))=5) :
    4≤(presentNonE labels e).card := by
  classical
  let N := presentNonE labels e
  have hp (t : Fin 8) : extendTypes m e labels t=0 ∨
      ∃ g∈insert e N,extendTypes m e labels t=typeVector m g := by
    refine Fin.lastCases ?_ (fun u => ?_) t
    · exact Or.inr ⟨e,mem_insert_self e N,rfl⟩
    · cases hu : labels u with
      | none => exact Or.inl (by simp only [extendTypes,Fin.lastCases_castSucc,hu,typeOrZero])
      | some g =>
        have hg : g∈insert e N := by
          by_cases he : g=e
          · exact mem_insert.2 (Or.inl he)
          · apply mem_insert.2
            right
            apply mem_filter.2
            refine ⟨mem_univ _,he,?_⟩
            exact card_pos.2 ⟨u,mem_filter.2 ⟨mem_univ _,hu⟩⟩
        exact Or.inr ⟨g,hg,by simp only [extendTypes,Fin.lastCases_castSucc,hu,typeOrZero]⟩
  have hh := covered_span_bound (extendTypes m e labels) (typeVector m) (insert e N) hp
  rw [hrank] at hh
  have hc := card_insert_le e N
  change 4≤N.card
  omega

/-- Rank five requires four non-distinguished product types. A zero common
B-sum would require two nonzero B slots in each, exceeding the seven slots. -/
theorem common_sum_nonzero (labels : Fin 7 → Option (Fin 6)) (e : Fin 6) (v : Fin 7 → V3)
    (hnz : ∀ t,v t≠0) (h : V3)
    (hsum : ∀ g,g≠e → ∑ t∈univ.filter (fun t => labels t=some g),v t=h)
    (hrank : 4≤(presentNonE labels e).card) : h≠0 := by
  classical
  intro hzero
  have hcount (g) (hg : g∈presentNonE labels e) : 2≤countGroup labels g := by
    have hf := (mem_filter.1 hg).2
    have hn1 : countGroup labels g≠1 := by
      intro hone
      obtain ⟨t,ht⟩ := card_eq_one.1 hone
      have hh := hsum g hf.1
      rw [ht,sum_singleton,hzero] at hh
      exact hnz t hh
    omega
  have hlo : 2*(presentNonE labels e).card≤∑ g∈presentNonE labels e,countGroup labels g := by
    calc
      _ = ∑ _g∈presentNonE labels e,2 := by simp [Nat.mul_comm]
      _ ≤ _ := sum_le_sum hcount
  have hup := sum_counts_le labels (presentNonE labels e)
  omega

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.common_sum_nonzero
