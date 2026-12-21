import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CommonPoint

namespace Sl3Rank.Sl3.Sem12CommonPoint
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def profileR (q : Fin 12 → ℕ) : Finset (Fin 12) :=
  univ.filter fun t => bitF (q t) 2=0

def representedR {r : ℕ} (e : Fin 12 ↪ Fin r) (q : Fin 12 → ℕ) : Finset (Fin r) :=
  (profileR q).image e

def profileParity (q : Fin 12 → ℕ) (h : Fin 4) : F2 :=
  ∑ t∈profileR q,bitF (q t) h.val

theorem representedR_card {r : ℕ} (e : Fin 12 ↪ Fin r) (q : Fin 12 → ℕ) :
    (representedR e q).card=(profileR q).card :=
  Finset.card_image_iff.2 (fun _ _ _ _ h => e.injective h)

/-- Full middle-column parity descends to the literal profiles of the same
original six slots, for any physical middle basis and any ordinary length. -/
theorem original_common_point_profile_zero
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → ℕ) (hR : (profileR q).card=6)
    (W : Fin 4 → Fin 8 → F2)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF (q t) h.val)
    (y : Fin 8 → F2) (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆representedR e q)
    (hC : thirdSupport D y⊆representedR e q)
    (hB : 2≤(middleRSupport D (representedR e q) y).card) :
    ∀ h : Fin 4,profileParity q h=0 := by
  have hcard : (representedR e q).card=6 := (representedR_card e q).trans hR
  have hz := original_common_point_full_middle_sum_zero D hD (representedR e q) hcard y
    hyRank hA hC hB
  intro h
  have hh := congrArg (fun v : Fin 8 → F2 => v ⬝ᵥ W h) hz
  have he : (∑ t∈representedR e q,D.b t) ⬝ᵥ W h=profileParity q h := by
    rw [sum_dotProduct]
    unfold representedR profileParity
    rw [Finset.sum_image]
    · exact Finset.sum_congr rfl (fun t _ => hq t h)
    · intro t ht u hu he
      exact e.injective he
  rw [he] at hh
  simpa only [zero_dotProduct] using hh

structure CommonPointProfileLeaf where
  profiles : Fin 12 → ℕ
  witness : Fin 4

def CommonPointProfileLeaf.good (s : CommonPointProfileLeaf) : Prop :=
  (profileR s.profiles).card=6 ∧ profileParity s.profiles s.witness=1

instance (s : CommonPointProfileLeaf) : Decidable s.good := by
  unfold CommonPointProfileLeaf.good
  infer_instance

theorem CommonPointProfileLeaf.original_impossible (s : CommonPointProfileLeaf) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (W : Fin 4 → Fin 8 → F2)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF (s.profiles t) h.val)
    (y : Fin 8 → F2) (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆representedR e s.profiles)
    (hC : thirdSupport D y⊆representedR e s.profiles)
    (hB : 2≤(middleRSupport D (representedR e s.profiles) y).card) : False := by
  have hh := original_common_point_profile_zero D hD e s.profiles hg.1 W hq y hyRank hA hC hB
    s.witness
  exact one_ne_zero (hg.2.symm.trans hh)

def profileMiddleSupport (q : Fin 12 → ℕ) (z : ℕ) : Finset (Fin 12) :=
  (profileR q).filter fun t => vec 4 (q t) ⬝ᵥ vec 4 z=1

theorem original_middle_point_eval {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → ℕ) (W : Fin 4 → Fin 8 → F2)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF (q t) h.val)
    (z : ℕ) (y : Fin 8 → F2) (hy : y=∑ h : Fin 4,(vec 4 z h) • W h)
    (t : Fin 12) : D.b (e t) ⬝ᵥ y=vec 4 (q t) ⬝ᵥ vec 4 z := by
  rw [hy,dotProduct_sum]
  simp only [dotProduct_smul,smul_eq_mul,hq]
  unfold dotProduct vec
  exact Finset.sum_congr rfl (fun h _ => mul_comm _ _)

theorem original_middle_point_support_card {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → ℕ) (W : Fin 4 → Fin 8 → F2)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF (q t) h.val)
    (z : ℕ) (y : Fin 8 → F2) (hy : y=∑ h : Fin 4,(vec 4 z h) • W h) :
    (middleRSupport D (representedR e q) y).card=(profileMiddleSupport q z).card := by
  have he : middleRSupport D (representedR e q) y=(profileMiddleSupport q z).image e := by
    ext j
    simp only [middleRSupport,representedR,profileMiddleSupport,Finset.mem_filter,Finset.mem_image]
    constructor
    · rintro ⟨⟨t,ht,rfl⟩,hb⟩
      exact ⟨t,⟨ht,(original_middle_point_eval D e q W hq z y hy t) ▸ hb⟩,rfl⟩
    · rintro ⟨t,⟨ht,hb⟩,rfl⟩
      exact ⟨⟨t,ht,rfl⟩,(original_middle_point_eval D e q W hq z y hy t).symm ▸ hb⟩
  rw [he]
  exact Finset.card_image_iff.2 (fun _ _ _ _ h => e.injective h)

structure CountedCommonPointProfileLeaf extends CommonPointProfileLeaf where
  pointCoordinates : ℕ

def CountedCommonPointProfileLeaf.good (s : CountedCommonPointProfileLeaf) : Prop :=
  s.toCommonPointProfileLeaf.good ∧ 2≤(profileMiddleSupport s.profiles s.pointCoordinates).card

instance (s : CountedCommonPointProfileLeaf) : Decidable s.good := by
  unfold CountedCommonPointProfileLeaf.good
  infer_instance

theorem CountedCommonPointProfileLeaf.original_impossible
    (s : CountedCommonPointProfileLeaf) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (W : Fin 4 → Fin 8 → F2)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF (s.profiles t) h.val)
    (y : Fin 8 → F2) (hy : y=∑ h : Fin 4,(vec 4 s.pointCoordinates h) • W h)
    (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆representedR e s.profiles)
    (hC : thirdSupport D y⊆representedR e s.profiles) : False := by
  apply s.toCommonPointProfileLeaf.original_impossible hg.1 D hD e W hq y hyRank hA hC
  rw [original_middle_point_support_card D e s.profiles W hq s.pointCoordinates y hy]
  exact hg.2

end Sl3Rank.Sl3.Sem12CommonPoint
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.representedR_card
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.original_common_point_profile_zero
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.CommonPointProfileLeaf.original_impossible
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.original_middle_point_eval
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.original_middle_point_support_card
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.CountedCommonPointProfileLeaf.original_impossible
