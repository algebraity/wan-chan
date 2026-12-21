import sl3_F_2.regular_two_eights18.Normalize

namespace Sl3Rank.RegularTwoEights.BlockLines
open Matrix Finset
set_option maxHeartbeats 1200000
variable {a b c : Fin 18 → Color} (L : BlockLines a b c)
include L

theorem b_first (t : Fin 18) : L.bCode t=1 ↔ b t=L.uE := by
  obtain ⟨_,_,_,_,hu,_,_,_,_,_,hinj,_⟩ := color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  have hh := hinj (b t) L.uE
  rwa [hu] at hh

theorem b_second (t : Fin 18) : L.bCode t=2 ↔ b t=L.uF := by
  obtain ⟨_,_,_,_,_,hv,_,_,_,_,hinj,_⟩ := color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  have hh := hinj (b t) L.uF
  rwa [hv] at hh

theorem c_first (t : Fin 18) : L.cCode t=1 ↔ c t=L.vE := by
  obtain ⟨_,_,_,_,hu,_,_,_,_,_,hinj,_⟩ := color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hh := hinj (c t) L.vE
  rwa [hu] at hh

theorem c_second (t : Fin 18) : L.cCode t=2 ↔ c t=L.vF := by
  obtain ⟨_,_,_,_,_,hv,_,_,_,_,hinj,_⟩ := color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hh := hinj (c t) L.vF
  rwa [hv] at hh

theorem counts_joint :
    L.counts.e11=((colorGroup a ![1,0]).filter fun t => b t≠0 ∧ c t≠0).card ∧
      L.counts.f11=((colorGroup a ![0,1]).filter fun t => b t≠0 ∧ c t≠0).card := by
  classical
  constructor
  · change (univ.filter fun t => L.aCode t=1 ∧ L.bCode t=1 ∧ L.cCode t=1).card=_
    congr 1
    ext t
    simp only [colorGroup,mem_filter,mem_univ,true_and]
    change (canonicalCode (a t)=1 ∧ L.bCode t=1 ∧ L.cCode t=1) ↔
      a t=![1,0] ∧ b t≠0 ∧ c t≠0
    rw [(canonical_facts (a t)).2.1,L.b_first t,L.c_first t]
    constructor
    · rintro ⟨ha,hb,hc⟩
      exact ⟨ha,by rw [hb];exact L.uE_ne,by rw [hc];exact L.vE_ne⟩
    · rintro ⟨ha,hb,hc⟩
      have h0 : binaryPointEval (a t) 0=1 := by simp [ha,binaryPointEval]
      exact ⟨ha,(L.bX t h0).resolve_left hb,(L.cX t h0).resolve_left hc⟩
  · change (univ.filter fun t => L.aCode t=2 ∧ L.bCode t=2 ∧ L.cCode t=2).card=_
    congr 1
    ext t
    simp only [colorGroup,mem_filter,mem_univ,true_and]
    change (canonicalCode (a t)=2 ∧ L.bCode t=2 ∧ L.cCode t=2) ↔
      a t=![0,1] ∧ b t≠0 ∧ c t≠0
    rw [(canonical_facts (a t)).2.2.1,L.b_second t,L.c_second t]
    constructor
    · rintro ⟨ha,hb,hc⟩
      exact ⟨ha,by rw [hb];exact L.uF_ne,by rw [hc];exact L.vF_ne⟩
    · rintro ⟨ha,hb,hc⟩
      have h1 : binaryPointEval (a t) 1=1 := by simp [ha,binaryPointEval]
      exact ⟨ha,(L.bY t h1).resolve_left hb,(L.cY t h1).resolve_left hc⟩

end Sl3Rank.RegularTwoEights.BlockLines
#print axioms Sl3Rank.RegularTwoEights.BlockLines.counts_joint
