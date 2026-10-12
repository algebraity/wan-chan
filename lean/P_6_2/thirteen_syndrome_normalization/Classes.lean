import P_6_2.thirteen_syndrome_normalization.Triangles
import Mathlib.Data.Fintype.EquivFin

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

def positions (m : Model) (p : Syndrome) : Finset (Fin 13) := by
  classical
  exact Finset.univ.filter (fun i => column m i=p)

def occupied (m : Model) : Finset Syndrome := Finset.univ.image (column m)

def heavy (m : Model) : Finset Syndrome := by
  classical
  exact (occupied m).filter (fun p => 2≤(positions m p).card)

@[simp] theorem mem_positions (m : Model) (p : Syndrome) (i : Fin 13) :
    i ∈ positions m p ↔ column m i=p := by
  classical
  simp [positions]

@[simp] theorem mem_occupied (m : Model) (p : Syndrome) :
    p ∈ occupied m ↔ ∃ i,column m i=p := by
  classical
  simp [occupied]

@[simp] theorem mem_heavy (m : Model) (p : Syndrome) :
    p ∈ heavy m ↔ p ∈ occupied m ∧ 2≤(positions m p).card := by
  classical
  simp [heavy]

theorem occupied_nonzero (m : Model) (p : Syndrome) (hp : p ∈ occupied m) : p≠0 := by
  obtain ⟨i,hi⟩ := (mem_occupied m p).mp hp
  rw [← hi]
  exact columns_nonzero m i

theorem positions_embedding (m : Model) (p : Syndrome) (n : Nat)
    (h : n≤(positions m p).card) :
    ∃ f : Fin n ↪ Fin 13,∀ i,column m (f i)=p := by
  classical
  obtain ⟨f,hf⟩ := Function.Embedding.exists_of_card_le_finset
    (α := Fin n) (by simpa using h : Fintype.card (Fin n)≤(positions m p).card)
  refine ⟨f,?_⟩
  intro i
  exact (mem_positions m p (f i)).mp (hf (by exact ⟨i,rfl⟩))

theorem multiplicity_at_most_three (m : Model) (p : Syndrome) : (positions m p).card≤3 := by
  by_contra h
  obtain ⟨f,hf⟩ := positions_embedding m p 4 (by omega)
  exact no_four_equal_columns m (f 0) (f 1) (f 2) (f 3)
    (by exact f.injective.ne (by decide)) (by exact f.injective.ne (by decide))
    (by exact f.injective.ne (by decide)) (by exact f.injective.ne (by decide))
    (by exact f.injective.ne (by decide)) (by exact f.injective.ne (by decide))
    ((hf 0).trans (hf 1).symm) ((hf 0).trans (hf 2).symm) ((hf 0).trans (hf 3).symm)

theorem unique_triple_point (m : Model) (p q : Syndrome)
    (hp : (positions m p).card=3) (hq : (positions m q).card=3) : p=q := by
  by_contra hn
  obtain ⟨f,hf⟩ := positions_embedding m p 3 hp.ge
  obtain ⟨g,hg⟩ := positions_embedding m q 3 hq.ge
  exact no_two_triple_classes m (f 0) (f 1) (f 2) (g 0) (g 1) (g 2)
    (f.injective.ne (by decide)) (f.injective.ne (by decide)) (f.injective.ne (by decide))
    (g.injective.ne (by decide)) (g.injective.ne (by decide)) (g.injective.ne (by decide))
    ((hf 0).trans (hf 1).symm) ((hf 0).trans (hf 2).symm)
    ((hg 0).trans (hg 1).symm) ((hg 0).trans (hg 2).symm)
    (by rw [hf 0,hg 0];exact hn)

def heavyPair (m : Model) (p : heavy m) : Fin 2 ↪ Fin 13 :=
  Classical.choose (positions_embedding m p 2 ((mem_heavy m p).mp p.property).2)

theorem heavyPair_columns (m : Model) (p : heavy m) (i : Fin 2) :
    column m (heavyPair m p i)=p :=
  Classical.choose_spec (positions_embedding m p 2 ((mem_heavy m p).mp p.property).2) i

theorem at_most_five_heavy (m : Model) : (heavy m).card≤5 := by
  classical
  by_contra hn
  obtain ⟨f,hf⟩ := Function.Embedding.exists_of_card_le_finset
    (α := Fin 6) (by simpa using (show 6≤(heavy m).card by omega))
  let p (a : Fin 6) : heavy m := ⟨f a,hf ⟨a,rfl⟩⟩
  let u (a : Fin 6) := heavyPair m (p a) 0
  let v (a : Fin 6) := heavyPair m (p a) 1
  apply no_six_disjoint_pairs m u v
  · intro a
    exact (heavyPair m (p a)).injective.ne (by decide)
  · intro a
    exact (heavyPair_columns m (p a) 0).trans (heavyPair_columns m (p a) 1).symm
  · intro a b hab
    have hneq : (p a : Syndrome)≠p b := f.injective.ne hab
    constructor <;> intro he <;> apply hneq
    · exact (heavyPair_columns m (p a) 0).symm.trans
        ((congrArg (column m) he).trans (heavyPair_columns m (p b) 0))
    · exact (heavyPair_columns m (p a) 0).symm.trans
        ((congrArg (column m) he).trans (heavyPair_columns m (p b) 1))

#print axioms multiplicity_at_most_three
#print axioms unique_triple_point
#print axioms at_most_five_heavy
end
end TanukiP62.ThirteenSyndrome
