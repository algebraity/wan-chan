import sl3_F_2.semisimple_minimal12_point6_count_cover18.NatBounds

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 6000000

def fitsBounds : List ℕ → List ℕ → Prop
  | [],[] => True
  | x::xs,c::cs => x≤c ∧ fitsBounds xs cs
  | _,_ => False

def boundedCompositions : List ℕ → ℕ → List (List ℕ)
  | [],n => if n=0 then [[]] else []
  | c::cs,n => (List.range (min c n+1)).flatMap fun x =>
      (boundedCompositions cs (n-x)).map (x::·)

/-- Every bounded natural tuple is enumerated at its exact total. There is
no assumed multiplicity cap or numerical enumeration oracle in this lemma. -/
theorem boundedCompositions_complete (cs xs : List ℕ) (hfit : fitsBounds xs cs) :
    xs∈boundedCompositions cs xs.sum := by
  induction cs generalizing xs with
  | nil =>
    cases xs with
    | nil => simp [boundedCompositions]
    | cons x xs => exact False.elim hfit
  | cons c cs ih =>
    cases xs with
    | nil => exact False.elim hfit
    | cons x xs =>
      change x≤c ∧ fitsBounds xs cs at hfit
      rw [boundedCompositions]
      apply List.mem_flatMap.2
      refine ⟨x,List.mem_range.2 ?_,?_⟩
      · simp only [List.sum_cons]
        omega
      · apply List.mem_map.2
        refine ⟨xs,?_,rfl⟩
        have hh : (x::xs).sum-x=xs.sum := by simp
        rw [hh]
        exact ih xs hfit.2

def oddCounts (n : Fin 15 → ℕ) : List ℕ :=
  [n 3,n 4,n 5,n 6,n 11,n 12,n 13,n 14]

def evenCounts (n : Fin 15 → ℕ) : List ℕ :=
  [n 0,n 1,n 2,n 7,n 8,n 9,n 10]

def oddCaps : List ℕ := [2,2,2,1,2,2,2,1]
def evenCaps : List ℕ := [2,2,1,2,1,1,2]

def joinCounts (a b : List ℕ) : Fin 15 → ℕ :=
  ![b.getD 0 0,b.getD 1 0,b.getD 2 0,a.getD 0 0,a.getD 1 0,a.getD 2 0,a.getD 3 0,
    b.getD 3 0,b.getD 4 0,b.getD 5 0,b.getD 6 0,a.getD 4 0,a.getD 5 0,a.getD 6 0,a.getD 7 0]

theorem join_odd_even (n : Fin 15 → ℕ) : joinCounts (oddCounts n) (evenCounts n)=n := by
  funext i
  fin_cases i <;> rfl

theorem necessary_counts_fit (n : Fin 15 → ℕ) (h : NecessaryCounts n) :
    fitsBounds (oddCounts n) oddCaps ∧ fitsBounds (evenCounts n) evenCaps := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14⟩ := necessary_counts_small n h
  constructor
  · exact ⟨h3,h4,h5,h6,h11,h12,h13,h14,True.intro⟩
  · exact ⟨h0,h1,h2,h7,h8,h9,h10,True.intro⟩

/-- The complete finite input cover for the later point/pencil count check.
The physical decomposition-to-count premises are a separate theorem. -/
theorem necessary_counts_bounded_cover (n : Fin 15 → ℕ) (h : NecessaryCounts n) :
    oddCounts n∈boundedCompositions oddCaps 6 ∧
    evenCounts n∈boundedCompositions evenCaps 6 ∧
    joinCounts (oddCounts n) (evenCounts n)=n := by
  have hfit := necessary_counts_fit n h
  have ho : (oddCounts n).sum=6 := by simpa [oddCounts,add_assoc] using h.1
  have he : (evenCounts n).sum=6 := by simpa [evenCounts,add_assoc] using h.2.1
  have hco := boundedCompositions_complete oddCaps (oddCounts n) hfit.1
  have hce := boundedCompositions_complete evenCaps (evenCounts n) hfit.2
  rw [ho] at hco
  rw [he] at hce
  exact ⟨hco,hce,join_odd_even n⟩

theorem bounded_composition_sizes :
    (boundedCompositions oddCaps 6).length=483 ∧
    (boundedCompositions evenCaps 6).length=131 := by decide +kernel

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.boundedCompositions_complete
#print axioms Sl3Rank.Sem12CountCover.join_odd_even
#print axioms Sl3Rank.Sem12CountCover.necessary_counts_fit
#print axioms Sl3Rank.Sem12CountCover.necessary_counts_bounded_cover
#print axioms Sl3Rank.Sem12CountCover.bounded_composition_sizes
