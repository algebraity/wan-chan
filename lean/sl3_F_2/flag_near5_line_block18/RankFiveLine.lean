import sl3_F_2.flag_near5_six_double_quotient18.P5Factors

namespace Sl3Rank.AltThree.FlagLine
open Matrix Finset Bits FiveSpaces Superspaces
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem same_left_checked : ∀ m : Fin 7,∀ a b c : Fin 8,0<a.val → 0<b.val → 0<c.val →
    productCode a.val b.val∈typePoints (m.val+1) →
    productCode a.val c.val∈typePoints (m.val+1) → b=c := by decide +kernel

theorem supplied_product_code {r : ℕ} (a c : Fin r → V3) (m : Fin 7)
    (hm : ∀ t,productVector (a t) (c t)=0 ∨ ∃ v∈typePoints (m.val+1),productVector (a t) (c t)=vec 9 v)
    (t : Fin r) (u v : Fin 8) (ha : a t=vec 3 u.val) (hc : c t=vec 3 v.val)
    (hu : 0<u.val) (hv : 0<v.val) : productCode u.val v.val∈typePoints (m.val+1) := by
  rcases hm t with hz | ⟨n,hn,he⟩
  · have hu0 : a t≠0 := by rw [ha];exact Sl3.vec_ne_zero u.isLt (by omega)
    have hv0 : c t≠0 := by rw [hc];exact Sl3.vec_ne_zero v.isLt (by omega)
    exact False.elim (product_ne_zero hu0 hv0 hz)
  · have hn512 : n<512 := of_decide_eq_true (List.all_eq_true.1 (type_bounds m) n hn)
    have he' : productCode u.val v.val=n := by
      rw [ha,hc] at he
      exact Sl3.vec_injective_lt (productCode_bound u v) hn512 ((product_code_checked u v).trans he)
    exact he' ▸ hn

/-- A rank-five rank-one-spanned superspace of Alt3 cannot contain two
supplied nonzero products with one common left factor and distinct right factors. -/
theorem rank_five_common_left {r : ℕ} (a c : Fin r → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=5)
    (t u : Fin r) (ha : a t≠0) (hc : c t≠0) (hd : c u≠0)
    (he : a t=a u) : c t=c u := by
  obtain ⟨m,hm⟩ := rank_five_cover a c hAlt hP
  obtain ⟨i,hi,hei⟩ := Sl3.exists_vec 3 (a t)
  obtain ⟨j,hj,hej⟩ := Sl3.exists_vec 3 (c t)
  obtain ⟨k,hk,hek⟩ := Sl3.exists_vec 3 (c u)
  have hi0 : 0 < i := by
    by_contra hn
    have hh : i=0 := by omega
    rw [hh] at hei
    exact ha (by simpa only [vec_zero] using hei.symm)
  have hj0 : 0 < j := by
    by_contra hn
    have hh : j=0 := by omega
    rw [hh] at hej
    exact hc (by simpa only [vec_zero] using hej.symm)
  have hk0 : 0 < k := by
    by_contra hn
    have hh : k=0 := by omega
    rw [hh] at hek
    exact hd (by simpa only [vec_zero] using hek.symm)
  have hp := supplied_product_code a c m hm t ⟨i,hi⟩ ⟨j,hj⟩ hei.symm hej.symm hi0 hj0
  have hq := supplied_product_code a c m hm u ⟨i,hi⟩ ⟨k,hk⟩ (he.symm.trans hei.symm) hek.symm hi0 hk0
  have hjk := same_left_checked m ⟨i,hi⟩ ⟨j,hj⟩ ⟨k,hk⟩ hi0 hj0 hk0 hp hq
  rw [← hej,← hek,show j=k from congrArg Fin.val hjk]

end Sl3Rank.AltThree.FlagLine
#print axioms Sl3Rank.AltThree.FlagLine.rank_five_common_left
