import T_7_2.odd_output_rank_10.Core

open scoped BigOperators
namespace TanukiT72.OddOutputRankTen
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def flagTable : Fin 7 → Fin 8 → Bool :=
  ![![false,true,false,true,false,true,false,true],
    ![false,false,true,true,false,false,true,true],
    ![false,true,true,false,false,true,true,false],
    ![false,false,false,false,true,true,true,true],
    ![false,true,false,true,true,false,true,false],
    ![false,false,true,true,true,true,false,false],
    ![false,true,true,false,true,false,false,true]]
theorem flag_actual : flag=flagTable := by decide +kernel
def counts {S : Type*} [Fintype S] (w : S → Output) (z : Fin 8) : Nat :=
  Fintype.card {s : S // word (w s)=z}
def weight (n : Fin 8 → Nat) (q : Fin 7) : Nat :=
  ∑ z : Fin 8, if flag q z=true then n z else 0
theorem card_as_sum {S : Type*} [Fintype S] (p : S → Prop) [DecidablePred p]
    [Fintype {s : S // p s}] : Fintype.card {s : S // p s}=∑ s : S, if p s then 1 else 0 := by
  rw [Fintype.card_subtype,Finset.card_eq_sum_ones,Finset.sum_filter]

theorem counts_sum {S : Type*} [Fintype S] (w : S → Output) :
    (∑ z : Fin 8, counts w z)=Fintype.card S := by
  classical
  simp only [counts,card_as_sum]
  rw [Finset.sum_comm]
  simp

theorem counts_zero {S : Type*} [Fintype S] (w : S → Output) (hn : ∀ s, w s≠0) :
    counts w 0=0 := by
  classical
  simp [counts,Fintype.card_subtype,word_zero_iff,hn]
theorem active_weight {S : Type*} [Fintype S] (w : S → Output) (q : Fin 7) :
    Fintype.card (Active q w)=weight (counts w) q := by
  classical
  change Fintype.card {s : S // eval q (w s)=1}=weight (counts w) q
  simp only [weight,counts,card_as_sum]
  have hs : ∀ z : Fin 8,
      (if flag q z=true then (∑ s : S, if word (w s)=z then 1 else 0) else 0)=
        ∑ s : S, if word (w s)=z then (if flag q z=true then 1 else 0) else 0 := by
    intro z
    by_cases hz : flag q z=true <;> simp [hz]
  simp_rw [hs]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  simp [flag,word_correct]

theorem weight_values (n : Fin 8 → Nat) :
    weight n 0=n 1+n 3+n 5+n 7 ∧
    weight n 1=n 2+n 3+n 6+n 7 ∧
    weight n 2=n 1+n 2+n 5+n 6 ∧
    weight n 3=n 4+n 5+n 6+n 7 ∧
    weight n 4=n 1+n 3+n 4+n 6 ∧
    weight n 5=n 2+n 3+n 4+n 5 ∧
    weight n 6=n 1+n 2+n 4+n 7 := by
  simp [weight,flag_actual,flagTable,Fin.sum_univ_succ,add_assoc]

def Profiles (n : Fin 8 → Nat) : Prop :=
  n=![0,0,1,0,4,1,2,1] ∨ n=![0,0,2,1,3,0,2,1] ∨
  n=![0,0,2,1,4,1,1,0] ∨ n=![0,1,1,1,3,1,1,1] ∨
  n=![0,1,1,1,4,0,2,0] ∨ n=![0,1,2,0,3,1,2,0] ∨
  n=![0,1,2,0,4,0,1,1]
theorem profiles_complete (n : Fin 8 → Nat) (hz : n 0=0)
    (ht : (∑ z : Fin 8, n z)≤9)
    (hr : ∀ q, AlternatingOutputCoupling.sliceBound q ≤ weight n q) : Profiles n := by
  have h0 := hr 0; have h1 := hr 1; have h2 := hr 2
  have h3 := hr 3; have h4 := hr 4; have h5 := hr 5; have h6 := hr 6
  obtain ⟨w0,w1,w2,w3,w4,w5,w6⟩ := weight_values n
  rw [w0] at h0; rw [w1] at h1; rw [w2] at h2
  rw [w3] at h3; rw [w4] at h4; rw [w5] at h5; rw [w6] at h6
  change 2≤n 1+n 3+n 5+n 7 at h0
  change 4≤n 2+n 3+n 6+n 7 at h1
  change 4≤n 1+n 2+n 5+n 6 at h2
  change 6≤n 4+n 5+n 6+n 7 at h3
  change 6≤n 1+n 3+n 4+n 6 at h4
  change 6≤n 2+n 3+n 4+n 5 at h5
  change 6≤n 1+n 2+n 4+n 7 at h6
  have htt : n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7≤9 := by
    simpa [Fin.sum_univ_succ,add_assoc] using ht
  clear ht hr w0 w1 w2 w3 w4 w5 w6
  have he : (n 1=0 ∧ n 2=1 ∧ n 3=0 ∧ n 4=4 ∧ n 5=1 ∧ n 6=2 ∧ n 7=1) ∨
      (n 1=0 ∧ n 2=2 ∧ n 3=1 ∧ n 4=3 ∧ n 5=0 ∧ n 6=2 ∧ n 7=1) ∨
      (n 1=0 ∧ n 2=2 ∧ n 3=1 ∧ n 4=4 ∧ n 5=1 ∧ n 6=1 ∧ n 7=0) ∨
      (n 1=1 ∧ n 2=1 ∧ n 3=1 ∧ n 4=3 ∧ n 5=1 ∧ n 6=1 ∧ n 7=1) ∨
      (n 1=1 ∧ n 2=1 ∧ n 3=1 ∧ n 4=4 ∧ n 5=0 ∧ n 6=2 ∧ n 7=0) ∨
      (n 1=1 ∧ n 2=2 ∧ n 3=0 ∧ n 4=3 ∧ n 5=1 ∧ n 6=2 ∧ n 7=0) ∨
      (n 1=1 ∧ n 2=2 ∧ n 3=0 ∧ n 4=4 ∧ n 5=0 ∧ n 6=1 ∧ n 7=1) := by
    have hn4 : n 4=3 ∨ n 4=4 := by omega
    rcases hn4 with hn4|hn4
    · have hpairs : n 5=n 1 ∧ n 6=n 2 ∧ n 7=n 3 := by omega
      obtain ⟨hp5,hp6,hp7⟩ := hpairs
      have hlo : (n 1=0 ∧ n 2=2 ∧ n 3=1) ∨ (n 1=1 ∧ n 2=1 ∧ n 3=1) ∨
          (n 1=1 ∧ n 2=2 ∧ n 3=0) := by omega
      rcases hlo with ⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩
      · right; left; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
      · right; right; right; left; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
      · right; right; right; right; right; left; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
    · have hpairs : n 1+n 5=1 ∧ n 2+n 6=3 ∧ n 3+n 7=1 := by omega
      obtain ⟨hp5,hp6,hp7⟩ := hpairs
      have hlo : (n 1=0 ∧ n 2=1 ∧ n 3=0) ∨ (n 1=0 ∧ n 2=2 ∧ n 3=1) ∨
          (n 1=1 ∧ n 2=1 ∧ n 3=1) ∨ (n 1=1 ∧ n 2=2 ∧ n 3=0) := by omega
      rcases hlo with ⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩
      · left; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
      · right; right; left; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
      · right; right; right; right; left; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
      · right; right; right; right; right; right; exact ⟨a,b,c,hn4,by omega,by omega,by omega⟩
  rcases he with he|he|he|he|he|he|he
  all_goals
    obtain ⟨a,b,c,d,e,f,g⟩ := he
    simp [Profiles,funext_iff,Fin.forall_fin_succ,hz,a,b,c,d,e,f,g]

def ThreeCase (n : Fin 8 → Nat) : Prop := n 4=3 ∧
  ∃ q₁ q₂ : Fin 7, q₁.val < 3 ∧ q₂.val < 3 ∧
    weight n q₁=AlternatingOutputCoupling.sliceBound q₁ ∧
    weight n q₂=AlternatingOutputCoupling.sliceBound q₂ ∧
    ∀ z : Fin 8, z≠0 → z≠4 → flag q₁ z=true ∨ flag q₂ z=true
def FourCase (n : Fin 8 → Nat) : Prop := n 4=4 ∧ weight n 0=2 ∧
  ∀ z : Fin 8, flag 0 z=true →
    ∃ q : Fin 7, 3 ≤ q.val ∧ weight n q=6 ∧ flag q z=true
theorem profiles_structure (n : Fin 8 → Nat) (hp : Profiles n) : ThreeCase n ∨ FourCase n := by
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · right; unfold FourCase; decide +kernel
  · left; exact ⟨rfl,0,2,by decide,by decide,by decide,by decide,by decide +kernel⟩
  · right; unfold FourCase; decide +kernel
  · left; exact ⟨rfl,1,2,by decide,by decide,by decide,by decide,by decide +kernel⟩
  · right; unfold FourCase; decide +kernel
  · left; exact ⟨rfl,0,1,by decide,by decide,by decide,by decide,by decide +kernel⟩
  · right; unfold FourCase; decide +kernel

#print axioms active_weight
#print axioms profiles_complete
#print axioms profiles_structure
end
end TanukiT72.OddOutputRankTen
