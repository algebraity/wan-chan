import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalPoints

namespace Sl3Rank.Sl3.Sem12HighPoint
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

abbrev V := Fin 8 → F2

def exceptionalCounts : Fin 15 → ℕ := ![0,0,0,2,2,2,0,0,0,0,0,2,2,2,0]

theorem original_profile_evaluation {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (t : Fin 12) (z : ℕ) :
    D.b (e t) ⬝ᵥ canonicalPoint z=vec 4 ((q t).val+1) ⬝ᵥ vec 4 z := by
  rw [canonicalPoint,dotProduct_sum]
  simp only [dotProduct_smul,smul_eq_mul,hq]
  unfold dotProduct vec
  exact Finset.sum_congr rfl (fun h _ => mul_comm _ _)

theorem original_tight_middle_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (y : ℕ) (hk : D.wt2 (vec 8 y)=4)
    (hd : (tau.contract1 (vec 8 y)).rank=4)
    (t : Fin r) (ht : D.b t ⬝ᵥ vec 8 y=1) (w : V)
    (hw : (tau.contract1 (vec 8 y))*ᵥ w=0) :
    D.a t ⬝ᵥ w=0 ∧ D.c t ⬝ᵥ w=0 := by
  have hE : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  exact D.swap12.tight_slice (vec 8 y)
    (by rw [hE];exact tau_isSymm.contract1_symm _)
    (by change D.wt2 (vec 8 y)≤_;rw [hE,hk,hd]) t ht w (by rw [hE];exact hw)

theorem scalar_pair_identity (a b c d : F2) (ha : a+b=0) (hc : c+d=0) :
    a*c+b*d=0 := by
  rcases F2.eq_zero_or_eq_one a with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one b with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one c with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one d with rfl | rfl <;>
    simp_all [F2.add_self]

theorem physical_coordinate_identities : ∀ a : V,
    a ⬝ᵥ vec 8 48=(a ⬝ᵥ vec 8 16)+(a ⬝ᵥ vec 8 32) ∧
    a ⬝ᵥ vec 8 10=(a ⬝ᵥ vec 8 2)+(a ⬝ᵥ vec 8 8) := by
  intro a
  have h48 : vec 8 48=vec 8 16+vec 8 32 := by decide +kernel
  have h10 : vec 8 10=vec 8 2+vec 8 8 := by decide +kernel
  constructor
  · rw [h48,dotProduct_add]
  · rw [h10,dotProduct_add]

theorem exceptional_counts_support : ∀ j : Fin 15,0<exceptionalCounts j →
    j.val+1=4 ∨ j.val+1=5 ∨ j.val+1=6 ∨ j.val+1=12 ∨ j.val+1=13 ∨ j.val+1=14 := by
  decide +kernel

/-- Full original factors at the unique high-point count profile contradict
an explicit sum of two actual tensor coefficients. No outside rank, factor
nonzero, intrinsic SEM floor, or global length premise is used. -/
theorem actual_exceptional_histogram_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hm : Sem12ProfileCounts.multiplicity q=exceptionalCounts) : False := by
  classical
  have hweight (z : ℕ) : D.wt2 (canonicalPoint z)=countWeight exceptionalCounts z := by
    rw [original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout z
      (canonicalPoint z) rfl,hm]
  have hw1 : D.wt2 (vec 8 1)=4 := by
    have he : canonicalPoint 1=vec 8 1 := canonical_point_eq ⟨1,by decide⟩
    rw [← he,hweight]
    decide +kernel
  have hw4 : D.wt2 (vec 8 4)=4 := by
    have he : canonicalPoint 2=vec 8 4 := canonical_point_eq ⟨2,by decide⟩
    rw [← he,hweight]
    decide +kernel
  have hw69 : D.wt2 (vec 8 69)=4 := by
    have he : canonicalPoint 7=vec 8 69 := canonical_point_eq ⟨7,by decide⟩
    rw [← he,hweight]
    decide +kernel
  have hd1 : (tau.contract1 (vec 8 1)).rank=4 := by rw [rank_contract1_vec];decide +kernel
  have hd4 : (tau.contract1 (vec 8 4)).rank=4 := by rw [rank_contract1_vec];decide +kernel
  have hd69 : (tau.contract1 (vec 8 69)).rank=4 := by rw [rank_contract1_vec];decide +kernel
  have hact (t : Fin 12) (z y : ℕ) (hy : canonicalPoint z=vec 8 y)
      (hh : vec 4 ((q t).val+1) ⬝ᵥ vec 4 z=1) : D.b (e t) ⬝ᵥ vec 8 y=1 := by
    rw [← hy,original_profile_evaluation D e q hq t z]
    exact hh
  have hterm (t : Fin r) :
      (D.a t ⬝ᵥ vec 8 16)*(D.b t ⬝ᵥ vec 8 128)*(D.c t ⬝ᵥ vec 8 2)+
      (D.a t ⬝ᵥ vec 8 32)*(D.b t ⬝ᵥ vec 8 128)*(D.c t ⬝ᵥ vec 8 8)=0 := by
    by_cases ht : t∈Set.range e
    · obtain ⟨s,rfl⟩:=ht
      have hp : 0<Sem12ProfileCounts.multiplicity q (q s) := by
        apply Finset.card_pos.2
        exact ⟨s,by simp [Sem12ProfileCounts.multiplicity]⟩
      rw [hm] at hp
      rcases exceptional_counts_support (q s) hp with h4 | h5 | h6 | h12 | h13 | h14
      · have hb : D.b (e s) ⬝ᵥ vec 8 128=0 := by
          have hh:=hq s 3
          change D.b (e s) ⬝ᵥ vec 8 128=bitF ((q s).val+1) 3 at hh
          rw [h4] at hh
          exact hh.trans (by decide +kernel)
        simp [hb]
      · have hb : D.b (e s) ⬝ᵥ vec 8 128=0 := by
          have hh:=hq s 3
          change D.b (e s) ⬝ᵥ vec 8 128=bitF ((q s).val+1) 3 at hh
          rw [h5] at hh
          exact hh.trans (by decide +kernel)
        simp [hb]
      · have hb : D.b (e s) ⬝ᵥ vec 8 128=0 := by
          have hh:=hq s 3
          change D.b (e s) ⬝ᵥ vec 8 128=bitF ((q s).val+1) 3 at hh
          rw [h6] at hh
          exact hh.trans (by decide +kernel)
        simp [hb]
      · have hb : D.b (e s) ⬝ᵥ vec 8 69=1 := hact s 7 69 (canonical_point_eq ⟨7,by decide⟩) (by rw [h12];decide +kernel)
        have ha:= (original_tight_middle_domains D hD 69 hw69 hd69 (e s) hb (vec 8 48) (by decide +kernel)).1
        have hc:= (original_tight_middle_domains D hD 69 hw69 hd69 (e s) hb (vec 8 10) (by decide +kernel)).2
        rw [(physical_coordinate_identities (D.a (e s))).1] at ha
        rw [(physical_coordinate_identities (D.c (e s))).2] at hc
        have hh:=scalar_pair_identity _ _ _ _ ha hc
        calc
          _=(D.b (e s) ⬝ᵥ vec 8 128)*((D.a (e s) ⬝ᵥ vec 8 16)*(D.c (e s) ⬝ᵥ vec 8 2)+
            (D.a (e s) ⬝ᵥ vec 8 32)*(D.c (e s) ⬝ᵥ vec 8 8)) := by ring
          _=0 := by rw [hh,mul_zero]
      · have hb : D.b (e s) ⬝ᵥ vec 8 1=1 := hact s 1 1 (canonical_point_eq ⟨1,by decide⟩) (by rw [h13];decide +kernel)
        have ha:= (original_tight_middle_domains D hD 1 hw1 hd1 (e s) hb (vec 8 32) (by decide +kernel)).1
        have hc:= (original_tight_middle_domains D hD 1 hw1 hd1 (e s) hb (vec 8 2) (by decide +kernel)).2
        simp [ha,hc]
      · have hb : D.b (e s) ⬝ᵥ vec 8 4=1 := hact s 2 4 (canonical_point_eq ⟨2,by decide⟩) (by rw [h14];decide +kernel)
        have ha:= (original_tight_middle_domains D hD 4 hw4 hd4 (e s) hb (vec 8 16) (by decide +kernel)).1
        have hc:= (original_tight_middle_domains D hD 4 hw4 hd4 (e s) hb (vec 8 8) (by decide +kernel)).2
        simp [ha,hc]
    · have hb : D.b t ⬝ᵥ vec 8 128=0 := hout t ht 3
      simp [hb]
  have hf1:=D.form_eval (vec 8 16) (vec 8 128) (vec 8 2)
  have hf2:=D.form_eval (vec 8 32) (vec 8 128) (vec 8 8)
  rw [hD] at hf1 hf2
  have hval : tau.form (vec 8 16) (vec 8 128) (vec 8 2)+
      tau.form (vec 8 32) (vec 8 128) (vec 8 8)=1 := by decide +kernel
  have hzero : tau.form (vec 8 16) (vec 8 128) (vec 8 2)+
      tau.form (vec 8 32) (vec 8 128) (vec 8 8)=0 := by
    rw [hf1,hf2,← Finset.sum_add_distrib]
    exact Finset.sum_eq_zero (fun t _ => hterm t)
  exact one_ne_zero (hval.symm.trans hzero)

end Sl3Rank.Sl3.Sem12HighPoint
#print axioms Sl3Rank.Sl3.Sem12HighPoint.original_profile_evaluation
#print axioms Sl3Rank.Sl3.Sem12HighPoint.original_tight_middle_domains
#print axioms Sl3Rank.Sl3.Sem12HighPoint.scalar_pair_identity
#print axioms Sl3Rank.Sl3.Sem12HighPoint.physical_coordinate_identities
#print axioms Sl3Rank.Sl3.Sem12HighPoint.exceptional_counts_support
#print axioms Sl3Rank.Sl3.Sem12HighPoint.actual_exceptional_histogram_impossible
