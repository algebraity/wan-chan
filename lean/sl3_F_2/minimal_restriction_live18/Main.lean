import sl3_F_2.minimal_restriction_live18.Active
import Sl3Rank.N13
import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3
open Matrix Bits PC
set_option maxHeartbeats 1200000

theorem flag_input_bounds : ∀ x∈flagsL,x<256 ∧ x≠0 := by decide +kernel
theorem rank4_input_bounds : ∀ x∈rank4,x<256 ∧ x≠0 := by decide +kernel

/-- Tight flag4 forces fourteen-live opposite restrictions on the actual
four-dimensional radical, uniformly for ordinary decompositions r≤19. -/
theorem flag_tight_live_fourteen {r : ℕ} (hr : r≤19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=4) :
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) := by
  have hf := flag_input_bounds x hx
  have hnz : vec 8 x≠0 := vec_ne_zero (by norm_num;omega) hf.2
  exact strict_tight_live tau_isSymm D hD (vec 8 x) (radical tau (vec 8 x)) le_rfl
    (self_mem_radical tau_isSymm tau_alt _) (rrank_radical_flag_ge_13 x hx)
    (rank_contract_ge_four _ hnz) hw (by omega)

/-- The same strict argument supplies opposite thirteen-live bounds for any
rank-four direction, using its existing centralizer twelve bound. -/
theorem rank4_tight_live_thirteen {r : ℕ} (hr : r≤19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hw : D.wt1 (vec 8 x)=4) :
    13≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    13≤subspaceLive D.c (radical tau (vec 8 x)) := by
  have hf := rank4_input_bounds x hx
  have hd : 4≤(tau.contract1 (vec 8 x)).rank :=
    rank_contract_ge_four _ (vec_ne_zero (by norm_num;omega) hf.2)
  exact strict_tight_live tau_isSymm D hD (vec 8 x) (radical tau (vec 8 x)) le_rfl
    (self_mem_radical tau_isSymm tau_alt _) (rrank_radical_ge_12 x hx) hd hw (by omega)

/-- A flag first-family weight at least six forces BOTH opposite radical
restrictions to be fourteen-live. This includes weights six and seven and
strengthens the proposed weight-seven disjunction. -/
theorem flag_weight_ge_six_live_fourteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : 6≤D.wt1 (vec 8 x)) :
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) :=
  active_weight_strict_live tau_isSymm D hD (vec 8 x) (radical tau (vec 8 x)) le_rfl
    (rrank_radical_flag_ge_13 x hx) (by omega)

theorem flag_weight_six_live_fourteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=6) :
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) :=
  flag_weight_ge_six_live_fourteen hr D hD x hx (by omega)

theorem flag_weight_seven_live_fourteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=7) :
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) :=
  flag_weight_ge_six_live_fourteen hr D hD x hx (by omega)

/-- At length eighteen, every slot outside a tight flag4 active set is live
in both opposite radical restrictions. -/
theorem flag_tight_four_slot_live
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=4)
    (t : Fin 18) (ht : D.a t ⬝ᵥ vec 8 x≠1) :
    (¬∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0) ∧
    (¬∀ w∈radical tau (vec 8 x),D.c t ⬝ᵥ w=0) := by
  classical
  obtain ⟨hB,hC⟩ := flag_tight_live_fourteen (by omega) D hD x hx hw
  have hf := flag_input_bounds x hx
  have hd := rank_contract_ge_four (vec 8 x) (vec_ne_zero (by norm_num;omega) hf.2)
  have hv : ∀ s,D.a s ⬝ᵥ vec 8 x=1 → ∀ w∈radical tau (vec 8 x),
      D.b s ⬝ᵥ w=0 ∧ D.c s ⬝ᵥ w=0 := by
    intro s hs w hwm
    exact D.tight_slice (vec 8 x) (hD ▸ tau_isSymm.contract1_symm _)
      (by rw [hD,hw];exact hd) s hs w (hD ▸ mem_radical.1 hwm)
  let I := Finset.univ.filter fun s => D.a s ⬝ᵥ vec 8 x=1
  have hI : I.card=4 := hw
  have hcompl : (Finset.univ\I).card=14 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ I),hI]
    simp
  have slot (f : Fin 18 → Fin 8 → F2) (hl : 14≤subspaceLive f (radical tau (vec 8 x)))
      (hz : ∀ s∈I,∀ w∈radical tau (vec 8 x),f s ⬝ᵥ w=0) :
      ¬∀ w∈radical tau (vec 8 x),f t ⬝ᵥ w=0 := by
    let U := Finset.univ.filter fun s => ¬∀ w∈radical tau (vec 8 x),f s ⬝ᵥ w=0
    have hsub : U⊆Finset.univ\I := by
      intro s hs
      exact Finset.mem_sdiff.2 ⟨Finset.mem_univ _,fun hi => (Finset.mem_filter.1 hs).2 (hz s hi)⟩
    have he : U=Finset.univ\I := Finset.eq_of_subset_of_card_le hsub (by
      change (Finset.univ\I).card≤subspaceLive f (radical tau (vec 8 x))
      rwa [hcompl])
    have hmem : t∈U := by rw [he];exact Finset.mem_sdiff.2 ⟨Finset.mem_univ _,by simpa [I] using ht⟩
    exact (Finset.mem_filter.1 hmem).2
  exact ⟨slot D.b hB (fun s hs w hwm => (hv s (Finset.mem_filter.1 hs).2 w hwm).1),
    slot D.c hC (fun s hs w hwm => (hv s (Finset.mem_filter.1 hs).2 w hwm).2)⟩

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.flag_tight_live_fourteen
#print axioms Sl3Rank.Sl3.rank4_tight_live_thirteen
#print axioms Sl3Rank.Sl3.flag_weight_ge_six_live_fourteen
#print axioms Sl3Rank.Sl3.flag_weight_seven_live_fourteen
#print axioms Sl3Rank.Sl3.flag_tight_four_slot_live
