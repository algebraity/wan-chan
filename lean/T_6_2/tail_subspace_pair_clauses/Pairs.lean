import T_6_2.ker_a2_lower_bound.Induction

open scoped BigOperators
namespace TanukiT62.TailSubspacePairs
open KerA2 UnitFirstForm RestrictionSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def parent (p : Fin 2) : List Nat := parentBasis p.castSucc.castSucc

def tailCoordinate (p : Fin 2) (a : Vec) : F2 :=
  if p = 0 then a 3 else a 3 + a 4

def TailActive (p : Fin 2) (a : Vec) : Prop :=
  a 0 ≠ 0 ∨ a 1 ≠ 0 ∨ tailCoordinate p a ≠ 0

instance tailActiveDecidable (p : Fin 2) (a : Vec) : Decidable (TailActive p a) := by
  unfold TailActive
  infer_instance

theorem initial_active : ∀ p : Fin 2, active (mask 32) (parent p) := by
  decide +kernel

theorem tail_active_iff : ∀ (p : Fin 2) (a : Vec), a 5 = 0 →
    (active a (parent p) ↔ TailActive p a) := by
  intro p a
  obtain ⟨m,hm⟩ := masks_surjective a
  rw [← hm]
  clear hm a
  revert m
  fin_cases p <;> decide +kernel

theorem tail_count (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (h0 : u 0 = mask 32) (htop : ∀ s : Fin 12, u s.succ 5 = 0) (p : Fin 2) :
    11 ≤ Fintype.card {s : Fin 12 // TailActive p (u s.succ)} := by
  have hb := four_space_bound u v w he p.castSucc
  change 12 ≤ Fintype.card {s : Fin 13 // active (u s) (parent p)} at hb
  have hz : active (u 0) (parent p) := by
    rw [h0]
    exact initial_active p
  rw [card_as_sum,Fin.sum_univ_succ] at hb
  simp only [ite_eq_left hz] at hb
  have hs : (∑ s : Fin 12, if active (u s.succ) (parent p) then 1 else 0) =
      Fintype.card {s : Fin 12 // TailActive p (u s.succ)} := by
    rw [card_as_sum]
    apply Finset.sum_congr rfl
    intro s _
    simp only [tail_active_iff p (u s.succ) (htop s)]
  rw [hs] at hb
  omega

theorem omitted_one_card : ∀ i : Fin 12, Fintype.card {s : Fin 12 // s ≠ i} = 11 := by
  decide +kernel

/-- Eleven active positions among twelve force every distinct pair to contain one. -/
theorem pair_from_count (P : Fin 12 → Prop) [DecidablePred P]
    (hc : 11 ≤ Fintype.card {s : Fin 12 // P s}) (i j : Fin 12) (hij : i ≠ j) :
    P i ∨ P j := by
  by_contra h
  have hi : ¬ P i := fun hp => h (Or.inl hp)
  have hj : ¬ P j := fun hp => h (Or.inr hp)
  have hsub : ∀ s : Fin 12, P s → s ≠ i := by
    intro s hs hsi
    subst s
    exact hi hs
  have hh := strict_support_count (fun s : Fin 12 => s ≠ i) P hsub j hij.symm hj
  rw [omitted_one_card i] at hh
  omega

theorem tail_pair (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (h0 : u 0 = mask 32) (htop : ∀ s : Fin 12, u s.succ 5 = 0)
    (p : Fin 2) (i j : Fin 12) (hij : i ≠ j) :
    TailActive p (u i.succ) ∨ TailActive p (u j.succ) :=
  pair_from_count _ (tail_count u v w he h0 htop p) i j hij

def bit (a : Fin 64) (i : Nat) : Bool := a.val.testBit i

def clause69 (a b : Fin 64) : Bool :=
  [bit a 0,bit a 1,bit a 3,bit b 0,bit b 1,bit b 3].foldl Bool.or false

def diff (b e : Bool) : Bool := if e then !b else b

def clause70 (a b : Fin 64) (e f : Bool) : Bool :=
  [bit a 0,bit a 1,bit b 0,bit b 1,diff (bit a 3) e,diff (bit a 4) e,
    diff (bit b 3) f,diff (bit b 4) f].foldl Bool.or false

theorem clause69_exact : ∀ a b : Fin 64,
    clause69 a b = true ↔ TailActive 0 (mask a) ∨ TailActive 0 (mask b) := by
  decide +kernel

theorem clause70_exact : ∀ a b : Fin 64,
    (∀ e f : Bool, clause70 a b e f = true) ↔
      TailActive 1 (mask a) ∨ TailActive 1 (mask b) := by
  decide +kernel

theorem mask_top_false : ∀ m : Fin 64, m.val.testBit 5 = false → mask m 5 = 0 := by
  decide +kernel

/-- All66 six-literal clauses and264 eight-literal clauses use only primary bits. -/
theorem packet_sound (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (h0 : a 0 = 32) (htop : ∀ s : Fin 12, (a s.succ).val.testBit 5 = false) :
    ∀ i j : Fin 12, i ≠ j →
      clause69 (a i.succ) (a j.succ) = true ∧
        ∀ e f : Bool, clause70 (a i.succ) (a j.succ) e f = true := by
  intro i j hij
  have hu0 : mask (a 0) = mask 32 := congrArg mask h0
  have hutop : ∀ s : Fin 12, mask (a s.succ) 5 = 0 :=
    fun s => mask_top_false _ (htop s)
  refine ⟨(clause69_exact _ _).mpr ?_,(clause70_exact _ _).mpr ?_⟩
  · exact tail_pair _ _ _ he hu0 hutop 0 i j hij
  · exact tail_pair _ _ _ he hu0 hutop 1 i j hij

#print axioms tail_count
#print axioms tail_pair
#print axioms clause69_exact
#print axioms clause70_exact
#print axioms packet_sound
end
end TanukiT62.TailSubspacePairs
