import sl3_F_2.regular_two_eights18.Labels

namespace Sl3Rank.RegularTwoEights
open Matrix Finset
set_option maxHeartbeats 1000000

noncomputable def colorGroup (a : Fin 18 → Color) (u : Color) : Finset (Fin 18) :=
  univ.filter fun t => a t=u

noncomputable def multiplicity (a : Fin 18 → Color) (u : Color) : ℕ := (colorGroup a u).card

theorem multiplicity_live (a : Fin 18 → Color) :
    binaryLive a=multiplicity a ![1,0]+multiplicity a ![0,1]+multiplicity a ![1,1] := by
  classical
  simp only [binaryLive,multiplicity,colorGroup,card_filter]
  rw [← sum_add_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  exact (by decide +kernel : ∀ u : Color,(if u≠0 then 1 else 0)=
    (if u=![1,0] then 1 else 0)+(if u=![0,1] then 1 else 0)+(if u=![1,1] then 1 else 0)) (a t)

theorem multiplicity_weight0 (a : Fin 18 → Color) :
    binaryWeight a 0=multiplicity a ![1,0]+multiplicity a ![1,1] := by
  classical
  simp only [binaryWeight,binaryActive,multiplicity,colorGroup,card_filter]
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  exact (by decide +kernel : ∀ u : Color,(if binaryPointEval u 0=1 then 1 else 0)=
    (if u=![1,0] then 1 else 0)+(if u=![1,1] then 1 else 0)) (a t)

theorem multiplicity_weight1 (a : Fin 18 → Color) :
    binaryWeight a 1=multiplicity a ![0,1]+multiplicity a ![1,1] := by
  classical
  simp only [binaryWeight,binaryActive,multiplicity,colorGroup,card_filter]
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  exact (by decide +kernel : ∀ u : Color,(if binaryPointEval u 1=1 then 1 else 0)=
    (if u=![0,1] then 1 else 0)+(if u=![1,1] then 1 else 0)) (a t)

theorem block_sizes (a : Fin 18 → Color) (hA : binaryLive a=13)
    (hx : binaryWeight a 0=8) (hy : binaryWeight a 1=8) :
    (colorGroup a 0).card=5 ∧ (colorGroup a ![1,1]).card=3 ∧
      (colorGroup a ![1,0]).card=5 ∧ (colorGroup a ![0,1]).card=5 := by
  have hz := binaryZero_card a
  have hl := multiplicity_live a
  have h0 := multiplicity_weight0 a
  have h1 := multiplicity_weight1 a
  change (colorGroup a 0).card+binaryLive a=18 at hz
  simp only [multiplicity] at hl h0 h1
  omega

theorem local_line_witness (a b : Fin 18 → Color) (i : Fin 3)
    (ha : binaryWeight a i=8) (hB : 13≤binaryLive b)
    (hl : ∀ s t,binaryPointEval (a s) i=1 → binaryPointEval (a t) i=1 →
      b s≠0 → b t≠0 → b s=b t) :
    ∃ u : Color,u≠0 ∧ ∀ t,binaryPointEval (a t) i=1 → b t=0 ∨ b t=u := by
  classical
  obtain ⟨q,hq,hbq⟩ := binary_group_nonzero b (binaryActive a i) (by
    change 7≤binaryWeight a i;omega) (by omega)
  have haq := (mem_filter.1 hq).2
  refine ⟨b q,hbq,?_⟩
  intro t ht
  by_cases hb : b t=0
  · exact Or.inl hb
  · exact Or.inr (hl t q ht haq hb hbq)

theorem two_lines_distinct (a b : Fin 18 → Color) (hA : binaryLive a=13)
    (hf : ∀ i,8≤binaryWeight b i) (u v : Color) (hu : u≠0)
    (h0 : ∀ t,binaryPointEval (a t) 0=1 → b t=0 ∨ b t=u)
    (h1 : ∀ t,binaryPointEval (a t) 1=1 → b t=0 ∨ b t=v) : u≠v := by
  classical
  intro he
  subst v
  obtain ⟨i,hi⟩ := binary_kernel_point u
  have hsub : binaryActive b i⊆binaryZero a := by
    intro t ht
    have hbt := (mem_filter.1 ht).2
    have hbne := binary_eval_nonzero (b t) i hbt
    have hh : a t=0 := by
      by_contra hat
      have ha : binaryPointEval (a t) 0=1 ∨ binaryPointEval (a t) 1=1 :=
        (by decide +kernel : ∀ w : Color,w≠0 → binaryPointEval w 0=1 ∨ binaryPointEval w 1=1) (a t) hat
      have hcolor : b t=u := by
        rcases ha with ha | ha
        · exact (h0 t ha).resolve_left hbne
        · exact (h1 t ha).resolve_left hbne
      rw [hcolor,hi] at hbt
      exact zero_ne_one hbt
    exact mem_filter.2 ⟨mem_univ t,hh⟩
  have hc := card_le_card hsub
  change binaryWeight b i≤_ at hc
  have hz := binaryZero_card a
  have hh := hf i
  omega

structure BlockLines (a b c : Fin 18 → Color) where
  uE : Color
  uF : Color
  vE : Color
  vF : Color
  uE_ne : uE≠0
  uF_ne : uF≠0
  vE_ne : vE≠0
  vF_ne : vF≠0
  uEF_ne : uE≠uF
  vEF_ne : vE≠vF
  bX : ∀ t,binaryPointEval (a t) 0=1 → b t=0 ∨ b t=uE
  bY : ∀ t,binaryPointEval (a t) 1=1 → b t=0 ∨ b t=uF
  cX : ∀ t,binaryPointEval (a t) 0=1 → c t=0 ∨ c t=vE
  cY : ∀ t,binaryPointEval (a t) 1=1 → c t=0 ∨ c t=vF

theorem make_block_lines (a b c : Fin 18 → Color) (hA : binaryLive a=13)
    (hx : binaryWeight a 0=8) (hy : binaryWeight a 1=8)
    (hB : 13≤binaryLive b) (hC : 13≤binaryLive c)
    (hfB : ∀ i,8≤binaryWeight b i) (hfC : ∀ i,8≤binaryWeight c i)
    (hlB : ∀ i,binaryWeight a i=8 → ∀ s t,
      binaryPointEval (a s) i=1 → binaryPointEval (a t) i=1 → b s≠0 → b t≠0 → b s=b t)
    (hlC : ∀ i,binaryWeight a i=8 → ∀ s t,
      binaryPointEval (a s) i=1 → binaryPointEval (a t) i=1 → c s≠0 → c t≠0 → c s=c t) :
    Nonempty (BlockLines a b c) := by
  obtain ⟨uE,huE,hbX⟩ := local_line_witness a b 0 hx hB (hlB 0 hx)
  obtain ⟨uF,huF,hbY⟩ := local_line_witness a b 1 hy hB (hlB 1 hy)
  obtain ⟨vE,hvE,hcX⟩ := local_line_witness a c 0 hx hC (hlC 0 hx)
  obtain ⟨vF,hvF,hcY⟩ := local_line_witness a c 1 hy hC (hlC 1 hy)
  exact ⟨⟨uE,uF,vE,vF,huE,huF,hvE,hvF,
    two_lines_distinct a b hA hfB uE uF huE hbX hbY,
    two_lines_distinct a c hA hfC vE vF hvE hcX hcY,hbX,hbY,hcX,hcY⟩⟩

namespace BlockLines
variable {a b c : Fin 18 → Color} (L : BlockLines a b c)
include L

theorem h_zero (t : Fin 18) (ht : a t=![1,1]) : b t=0 ∧ c t=0 := by
  have h0 : binaryPointEval (a t) 0=1 := by simp [ht,binaryPointEval]
  have h1 : binaryPointEval (a t) 1=1 := by simp [ht,binaryPointEval]
  constructor
  · rcases L.bX t h0 with hb | hb
    · exact hb
    · rcases L.bY t h1 with hc | hc
      · exact hc
      · exact False.elim (L.uEF_ne (hb.symm.trans hc))
  · rcases L.cX t h0 with hb | hb
    · exact hb
    · rcases L.cY t h1 with hc | hc
      · exact hc
      · exact False.elim (L.vEF_ne (hb.symm.trans hc))

end BlockLines
end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.make_block_lines
