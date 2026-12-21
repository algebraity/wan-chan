import sl3_F_2.regular_two_eights18.Histogram
namespace Sl3Rank.RegularTwoEights
open Finset
set_option maxHeartbeats 1000000

theorem histCell_zero (a b c : Fin 18 → Fin 4) (i j k : Fin 4)
    (h : ∀ t,a t=i → b t=j → c t=k → False) : histCell a b c i j k=0 := by
  classical
  apply card_eq_zero.2
  apply Finset.eq_empty_of_forall_notMem
  intro t ht
  obtain ⟨ha,hb,hc⟩ := (mem_filter.1 ht).2
  exact h t ha hb hc

theorem histogram_lineBX (a b c : Fin 18 → Fin 4)
    (h : ∀ t,(b t=1 ∨ b t=3) → c t=0 ∨ c t=1) :
    (histogram a b c).o12+(histogram a b c).o13+(histogram a b c).o32+(histogram a b c).o33=0 := by
  have h0 := histCell_zero a b c 0 1 2 (by
    intro t _ hb hc
    have hh := h t (Or.inl hb)
    exact (by decide : ¬((2 : Fin 4)=0 ∨ (2 : Fin 4)=1))
      (by simpa only [hc] using hh))
  have h1 := histCell_zero a b c 0 1 3 (by
    intro t _ hb hc
    have hh := h t (Or.inl hb)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=1))
      (by simpa only [hc] using hh))
  have h2 := histCell_zero a b c 0 3 2 (by
    intro t _ hb hc
    have hh := h t (Or.inr hb)
    exact (by decide : ¬((2 : Fin 4)=0 ∨ (2 : Fin 4)=1))
      (by simpa only [hc] using hh))
  have h3 := histCell_zero a b c 0 3 3 (by
    intro t _ hb hc
    have hh := h t (Or.inr hb)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=1))
      (by simpa only [hc] using hh))
  change histCell a b c 0 1 2+histCell a b c 0 1 3+histCell a b c 0 3 2+histCell a b c 0 3 3=0
  rw [h0,h1,h2,h3]

theorem histogram_lineBY (a b c : Fin 18 → Fin 4)
    (h : ∀ t,(b t=2 ∨ b t=3) → c t=0 ∨ c t=2) :
    (histogram a b c).o21+(histogram a b c).o23+(histogram a b c).o31+(histogram a b c).o33=0 := by
  have h0 := histCell_zero a b c 0 2 1 (by
    intro t _ hb hc
    have hh := h t (Or.inl hb)
    exact (by decide : ¬((1 : Fin 4)=0 ∨ (1 : Fin 4)=2))
      (by simpa only [hc] using hh))
  have h1 := histCell_zero a b c 0 2 3 (by
    intro t _ hb hc
    have hh := h t (Or.inl hb)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=2))
      (by simpa only [hc] using hh))
  have h2 := histCell_zero a b c 0 3 1 (by
    intro t _ hb hc
    have hh := h t (Or.inr hb)
    exact (by decide : ¬((1 : Fin 4)=0 ∨ (1 : Fin 4)=2))
      (by simpa only [hc] using hh))
  have h3 := histCell_zero a b c 0 3 3 (by
    intro t _ hb hc
    have hh := h t (Or.inr hb)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=2))
      (by simpa only [hc] using hh))
  change histCell a b c 0 2 1+histCell a b c 0 2 3+histCell a b c 0 3 1+histCell a b c 0 3 3=0
  rw [h0,h1,h2,h3]

theorem histogram_lineCX (a b c : Fin 18 → Fin 4)
    (h : ∀ t,(c t=1 ∨ c t=3) → b t=0 ∨ b t=1) :
    (histogram a b c).o21+(histogram a b c).o31+(histogram a b c).o23+(histogram a b c).o33=0 := by
  have h0 := histCell_zero a b c 0 2 1 (by
    intro t _ hb hc
    have hh := h t (Or.inl hc)
    exact (by decide : ¬((2 : Fin 4)=0 ∨ (2 : Fin 4)=1))
      (by simpa only [hb] using hh))
  have h1 := histCell_zero a b c 0 3 1 (by
    intro t _ hb hc
    have hh := h t (Or.inl hc)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=1))
      (by simpa only [hb] using hh))
  have h2 := histCell_zero a b c 0 2 3 (by
    intro t _ hb hc
    have hh := h t (Or.inr hc)
    exact (by decide : ¬((2 : Fin 4)=0 ∨ (2 : Fin 4)=1))
      (by simpa only [hb] using hh))
  have h3 := histCell_zero a b c 0 3 3 (by
    intro t _ hb hc
    have hh := h t (Or.inr hc)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=1))
      (by simpa only [hb] using hh))
  change histCell a b c 0 2 1+histCell a b c 0 3 1+histCell a b c 0 2 3+histCell a b c 0 3 3=0
  rw [h0,h1,h2,h3]

theorem histogram_lineCY (a b c : Fin 18 → Fin 4)
    (h : ∀ t,(c t=2 ∨ c t=3) → b t=0 ∨ b t=2) :
    (histogram a b c).o12+(histogram a b c).o32+(histogram a b c).o13+(histogram a b c).o33=0 := by
  have h0 := histCell_zero a b c 0 1 2 (by
    intro t _ hb hc
    have hh := h t (Or.inl hc)
    exact (by decide : ¬((1 : Fin 4)=0 ∨ (1 : Fin 4)=2))
      (by simpa only [hb] using hh))
  have h1 := histCell_zero a b c 0 3 2 (by
    intro t _ hb hc
    have hh := h t (Or.inl hc)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=2))
      (by simpa only [hb] using hh))
  have h2 := histCell_zero a b c 0 1 3 (by
    intro t _ hb hc
    have hh := h t (Or.inr hc)
    exact (by decide : ¬((1 : Fin 4)=0 ∨ (1 : Fin 4)=2))
      (by simpa only [hb] using hh))
  have h3 := histCell_zero a b c 0 3 3 (by
    intro t _ hb hc
    have hh := h t (Or.inr hc)
    exact (by decide : ¬((3 : Fin 4)=0 ∨ (3 : Fin 4)=2))
      (by simpa only [hb] using hh))
  change histCell a b c 0 1 2+histCell a b c 0 3 2+histCell a b c 0 1 3+histCell a b c 0 3 3=0
  rw [h0,h1,h2,h3]

end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.histogram_lineBX
