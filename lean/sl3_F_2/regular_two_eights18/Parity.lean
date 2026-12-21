import sl3_F_2.regular_two_eights18.Blocks

namespace Sl3Rank.RegularTwoEights
open Matrix Finset
set_option maxHeartbeats 1200000

namespace BlockLines
variable {a b c : Fin 18 → Color} (L : BlockLines a b c)
include L

theorem block_outer_zero
    (hx : (∑ t∈binaryActive a 0,vecMulVec (b t) (c t))=0)
    (hy : (∑ t∈binaryActive a 1,vecMulVec (b t) (c t))=0) :
    (∑ t∈colorGroup a ![1,0],vecMulVec (b t) (c t))=0 ∧
      (∑ t∈colorGroup a ![0,1],vecMulVec (b t) (c t))=0 := by
  classical
  have he : colorGroup a ![1,0]⊆binaryActive a 0 := by
    intro t ht
    have ha := (mem_filter.1 ht).2
    exact mem_filter.2 ⟨mem_univ t,by simp [ha,binaryPointEval]⟩
  have hf : colorGroup a ![0,1]⊆binaryActive a 1 := by
    intro t ht
    have ha := (mem_filter.1 ht).2
    exact mem_filter.2 ⟨mem_univ t,by simp [ha,binaryPointEval]⟩
  have hse : (∑ t∈colorGroup a ![1,0],vecMulVec (b t) (c t))=
      ∑ t∈binaryActive a 0,vecMulVec (b t) (c t) := by
    apply sum_subset he
    intro t ht hn
    have ha : a t≠![1,0] := by
      intro ha;exact hn (mem_filter.2 ⟨mem_univ t,ha⟩)
    have hh : a t=![1,1] := (by decide +kernel : ∀ u : Color,
      binaryPointEval u 0=1 → u≠![1,0] → u=![1,1]) (a t) (mem_filter.1 ht).2 ha
    obtain ⟨hb,hc⟩ := L.h_zero t hh
    ext i j
    simp [hb,hc,Matrix.vecMulVec]
  have hsf : (∑ t∈colorGroup a ![0,1],vecMulVec (b t) (c t))=
      ∑ t∈binaryActive a 1,vecMulVec (b t) (c t) := by
    apply sum_subset hf
    intro t ht hn
    have ha : a t≠![0,1] := by
      intro ha;exact hn (mem_filter.2 ⟨mem_univ t,ha⟩)
    have hh : a t=![1,1] := (by decide +kernel : ∀ u : Color,
      binaryPointEval u 1=1 → u≠![0,1] → u=![1,1]) (a t) (mem_filter.1 ht).2 ha
    obtain ⟨hb,hc⟩ := L.h_zero t hh
    ext i j
    simp [hb,hc,Matrix.vecMulVec]
  exact ⟨hse.trans hx,hsf.trans hy⟩

end BlockLines

theorem outer_nsmul_zero_even (n : ℕ) (u v : Color) (hu : u≠0) (hv : v≠0)
    (h : n • vecMulVec u v=0) : n%2=0 := by
  obtain ⟨i,hi⟩ := (by decide +kernel : ∀ u : Color,u≠0 → ∃ i : Fin 2,u i=1) u hu
  obtain ⟨j,hj⟩ := (by decide +kernel : ∀ v : Color,v≠0 → ∃ j : Fin 2,v j=1) v hv
  have hh := congrArg (fun M : Matrix (Fin 2) (Fin 2) F2 => M i j) h
  have hc : (n : F2)=0 := by simpa [Matrix.vecMulVec,hi,hj,nsmul_eq_mul] using hh
  exact Nat.mod_eq_zero_of_dvd ((ZMod.natCast_eq_zero_iff n 2).1 hc)

theorem line_block_even (S : Finset (Fin 18)) (b c : Fin 18 → Color) (u v : Color)
    (hu : u≠0) (hv : v≠0) (hB : ∀ t∈S,b t=0 ∨ b t=u)
    (hC : ∀ t∈S,c t=0 ∨ c t=v)
    (hS : (∑ t∈S,vecMulVec (b t) (c t))=0) :
    (S.filter fun t => b t≠0 ∧ c t≠0).card%2=0 := by
  classical
  have he : (∑ t∈S,vecMulVec (b t) (c t))=
      ∑ t∈S.filter (fun t => b t≠0 ∧ c t≠0),vecMulVec u v := by
    rw [sum_filter]
    apply sum_congr rfl
    intro t ht
    by_cases hb : b t=0
    · ext i j
      simp [hb,Matrix.vecMulVec]
    by_cases hc : c t=0
    · ext i j
      simp [hc,Matrix.vecMulVec]
    have hbe := (hB t ht).resolve_left hb
    have hce := (hC t ht).resolve_left hc
    rw [if_pos (show b t≠0 ∧ c t≠0 from ⟨hb,hc⟩),hbe,hce]
  rw [sum_const] at he
  exact outer_nsmul_zero_even _ u v hu hv (he.symm.trans hS)

namespace BlockLines
variable {a b c : Fin 18 → Color} (L : BlockLines a b c)
include L

theorem joint_parity
    (hx : (∑ t∈binaryActive a 0,vecMulVec (b t) (c t))=0)
    (hy : (∑ t∈binaryActive a 1,vecMulVec (b t) (c t))=0) :
    ((colorGroup a ![1,0]).filter fun t => b t≠0 ∧ c t≠0).card%2=0 ∧
      ((colorGroup a ![0,1]).filter fun t => b t≠0 ∧ c t≠0).card%2=0 := by
  obtain ⟨he,hf⟩ := L.block_outer_zero hx hy
  refine ⟨line_block_even _ b c L.uE L.vE L.uE_ne L.vE_ne ?_ ?_ he,
    line_block_even _ b c L.uF L.vF L.uF_ne L.vF_ne ?_ ?_ hf⟩
  · intro t ht;exact L.bX t (by have ha := (mem_filter.1 ht).2;simp [ha,binaryPointEval])
  · intro t ht;exact L.cX t (by have ha := (mem_filter.1 ht).2;simp [ha,binaryPointEval])
  · intro t ht;exact L.bY t (by have ha := (mem_filter.1 ht).2;simp [ha,binaryPointEval])
  · intro t ht;exact L.cY t (by have ha := (mem_filter.1 ht).2;simp [ha,binaryPointEval])

end BlockLines
end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.BlockLines.joint_parity
