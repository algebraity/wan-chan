import sl3_F_2.regular_two_eights18.Blocks

namespace Sl3Rank.RegularTwoEights
open Matrix Finset
set_option maxHeartbeats 1200000

theorem kernel_index_zero (u : Color) : binaryPointEval u (kernelIndex u)=0 := by
  exact (by decide +kernel : ∀ u : Color,binaryPointEval u (kernelIndex u)=0) u

theorem other_kernel_one (u v : Color) (hu : u≠0) (hv : v≠0) (hne : u≠v) :
    binaryPointEval u (kernelIndex v)=1 := by
  revert hu hv hne
  exact (by decide +kernel : ∀ u v : Color,u≠0 → v≠0 → u≠v → binaryPointEval u (kernelIndex v)=1) u v

theorem family_three_each (a g : Fin 18 → Color) (u v : Color)
    (hX : ∀ t,binaryPointEval (a t) 0=1 → g t=0 ∨ g t=u)
    (hY : ∀ t,binaryPointEval (a t) 1=1 → g t=0 ∨ g t=v)
    (hH : ∀ t,a t=![1,1] → g t=0)
    (hO : (colorGroup a 0).card=5) (hf : ∀ i,8≤binaryWeight g i) :
    3≤((colorGroup a ![1,0]).filter fun t => g t≠0).card ∧
      3≤((colorGroup a ![0,1]).filter fun t => g t≠0).card := by
  classical
  have htypes : ∀ w : Color,w=0 ∨ w=![1,0] ∨ w=![0,1] ∨ w=![1,1] := by decide +kernel
  have hE : binaryActive g (kernelIndex v)⊆
      ((colorGroup a ![1,0]).filter fun t => g t≠0)∪colorGroup a 0 := by
    intro t ht
    have hgt := (mem_filter.1 ht).2
    have hgn := binary_eval_nonzero (g t) _ hgt
    rcases htypes (a t) with ha | ha | ha | ha
    · exact mem_union_right _ (mem_filter.2 ⟨mem_univ t,ha⟩)
    · exact mem_union_left _ (mem_filter.2 ⟨mem_filter.2 ⟨mem_univ t,ha⟩,hgn⟩)
    · have hh := hY t (by simp [ha,binaryPointEval])
      rcases hh with hg | hg
      · exact False.elim (hgn hg)
      · rw [hg,kernel_index_zero] at hgt
        exact False.elim (zero_ne_one hgt)
    · exact False.elim (hgn (hH t ha))
  have hF : binaryActive g (kernelIndex u)⊆
      ((colorGroup a ![0,1]).filter fun t => g t≠0)∪colorGroup a 0 := by
    intro t ht
    have hgt := (mem_filter.1 ht).2
    have hgn := binary_eval_nonzero (g t) _ hgt
    rcases htypes (a t) with ha | ha | ha | ha
    · exact mem_union_right _ (mem_filter.2 ⟨mem_univ t,ha⟩)
    · have hh := hX t (by simp [ha,binaryPointEval])
      rcases hh with hg | hg
      · exact False.elim (hgn hg)
      · rw [hg,kernel_index_zero] at hgt
        exact False.elim (zero_ne_one hgt)
    · exact mem_union_left _ (mem_filter.2 ⟨mem_filter.2 ⟨mem_univ t,ha⟩,hgn⟩)
    · exact False.elim (hgn (hH t ha))
  have he := (card_le_card hE).trans (card_union_le _ _)
  have hf' := (card_le_card hF).trans (card_union_le _ _)
  change binaryWeight g (kernelIndex v)≤_ at he
  change binaryWeight g (kernelIndex u)≤_ at hf'
  have he8 := hf (kernelIndex v)
  have hf8 := hf (kernelIndex u)
  omega

theorem joint_of_three (S : Finset (Fin 18)) (b c : Fin 18 → Color) (hS : S.card=5)
    (hB : 3≤(S.filter fun t => b t≠0).card) (hC : 3≤(S.filter fun t => c t≠0).card) :
    ∃ t∈S,b t≠0 ∧ c t≠0 := by
  classical
  by_contra hn
  push Not at hn
  have hd : Disjoint (S.filter fun t => b t≠0) (S.filter fun t => c t≠0) := by
    rw [disjoint_left]
    intro t hb hc
    exact (mem_filter.1 hc).2 (hn t (mem_filter.1 hb).1 (mem_filter.1 hb).2)
  have hs : (S.filter fun t => b t≠0)∪(S.filter fun t => c t≠0)⊆S :=
    union_subset (filter_subset _ _) (filter_subset _ _)
  have hh := card_le_card hs
  rw [card_union_of_disjoint hd,hS] at hh
  omega

namespace BlockLines
variable {a b c : Fin 18 → Color} (L : BlockLines a b c)
include L

theorem joint_blocks (hO : (colorGroup a 0).card=5)
    (hE : (colorGroup a ![1,0]).card=5) (hF : (colorGroup a ![0,1]).card=5)
    (hfB : ∀ i,8≤binaryWeight b i) (hfC : ∀ i,8≤binaryWeight c i) :
    (∃ t∈colorGroup a ![1,0],b t≠0 ∧ c t≠0) ∧
      (∃ t∈colorGroup a ![0,1],b t≠0 ∧ c t≠0) := by
  obtain ⟨heB,hfB'⟩ := family_three_each a b L.uE L.uF L.bX L.bY
    (fun t ht => (L.h_zero t ht).1) hO hfB
  obtain ⟨heC,hfC'⟩ := family_three_each a c L.vE L.vF L.cX L.cY
    (fun t ht => (L.h_zero t ht).2) hO hfC
  exact ⟨joint_of_three _ b c hE heB heC,joint_of_three _ b c hF hfB' hfC'⟩

theorem joint_e_colors {t : Fin 18} (ht : t∈colorGroup a ![1,0]) (hb : b t≠0) (hc : c t≠0) :
    b t=L.uE ∧ c t=L.vE := by
  have ha := (mem_filter.1 ht).2
  have h0 : binaryPointEval (a t) 0=1 := by simp [ha,binaryPointEval]
  exact ⟨(L.bX t h0).resolve_left hb,(L.cX t h0).resolve_left hc⟩

theorem joint_f_colors {t : Fin 18} (ht : t∈colorGroup a ![0,1]) (hb : b t≠0) (hc : c t≠0) :
    b t=L.uF ∧ c t=L.vF := by
  have ha := (mem_filter.1 ht).2
  have h1 : binaryPointEval (a t) 1=1 := by simp [ha,binaryPointEval]
  exact ⟨(L.bY t h1).resolve_left hb,(L.cY t h1).resolve_left hc⟩

end BlockLines
end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.BlockLines.joint_blocks
