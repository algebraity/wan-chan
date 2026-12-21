import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.ActiveCovector

namespace Sl3Rank.Sl3.Sem12RemainderActual
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sat Sat.SharedCounters
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def bitDot (a b : ℕ) : Bool :=
  xorList (((List.range 8).filter (fun j => b.testBit j)).map (fun j => a.testBit j))

theorem bitDot_correct (a b : ℕ) : bF (bitDot a b)=vec 8 a ⬝ᵥ vec 8 b := by
  rw [bitDot,xorList_select]
  change (∑ i : Fin 8,bitF b i*bitF a i)=∑ i : Fin 8,bitF a i*bitF b i
  exact Finset.sum_congr rfl (fun _ _ => mul_comm _ _)

theorem bitDot_false_iff (a b : ℕ) : bitDot a b=false ↔ vec 8 a ⬝ᵥ vec 8 b=0 := by
  calc
    bitDot a b=false ↔ bF (bitDot a b)=0 := by cases bitDot a b <;> decide +kernel
    _ ↔ vec 8 a ⬝ᵥ vec 8 b=0 := by rw [bitDot_correct]

theorem bitDot_true_iff (a b : ℕ) : bitDot a b=true ↔ vec 8 a ⬝ᵥ vec 8 b=1 := by
  calc
    bitDot a b=true ↔ bF (bitDot a b)=1 := by cases bitDot a b <;> decide +kernel
    _ ↔ vec 8 a ⬝ᵥ vec 8 b=1 := by rw [bitDot_correct]

structure Triple where
  u : ℕ
  v : ℕ
  w : ℕ

def PhysicalWitnessCover (x : ℕ) : Prop := ∀ a : Fin 256,
  vec 8 a.val ⬝ᵥ vec 8 x=0 →
  (∃ z∈radical tau (vec 8 x),vec 8 a.val ⬝ᵥ z≠0) →
  ∃ u∈radical tau (vec 8 x),∃ v∈radical tau (vec 8 x),∃ w,
    vec 8 a.val ⬝ᵥ u=0 ∧ vec 8 a.val ⬝ᵥ v=0 ∧ tau.form u v w≠0

def Triple.eligible (a : ℕ) (p : Triple) : Prop := bitDot a p.u=false ∧ bitDot a p.v=false

def Triple.positive (x : ℕ) (p : Triple) : Prop :=
  kernel8 x p.u=true ∧ kernel8 x p.v=true ∧ kernel8 x p.w=true ∧
    tau.form (vec 8 p.u) (vec 8 p.v) (vec 8 p.w)=1

/-- This finite cover is about every encoded full original covector,
not a catalogue-selected quotient covector or prescribed lift. -/
theorem physical_witness_cover_from_complete_checks (i : Fin 28) (triples : Fin 7 → Triple)
    (hcover : ∀ a : Fin 256,bitDot a.val (semContexts i).x=false →
      (∃ j : Fin 16,bitDot a.val ((semContexts i).codes j)=true) →
      ∃ t : Fin 7,(triples t).eligible a.val)
    (hpositive : ∀ t : Fin 7,(triples t).positive (semContexts i).x) :
    PhysicalWitnessCover (semContexts i).x := by
  intro a ha hn
  obtain ⟨z,hz,haz⟩ := hn
  obtain ⟨j,hj⟩ := (semContexts i).actual_radical_cover (sem_contexts_ready i) z hz
  have hbit : bitDot a.val ((semContexts i).codes j)=true := by
    apply (bitDot_true_iff _ _).2
    apply (F2.eq_zero_or_eq_one _).resolve_left
    simpa only [← hj] using haz
  obtain ⟨t,ht⟩ := hcover a ((bitDot_false_iff _ _).2 ha) ⟨j,hbit⟩
  have hp := hpositive t
  refine ⟨vec 8 (triples t).u,kernel8_sound _ _ hp.1,
    vec 8 (triples t).v,kernel8_sound _ _ hp.2.1,vec 8 (triples t).w,
    (bitDot_false_iff _ _).1 ht.1,(bitDot_false_iff _ _).1 ht.2,?_⟩
  intro hz0
  have hh := hp.2.2.2.symm.trans hz0
  exact one_ne_zero hh

/-- The actual original active covector gives the physical common
annihilator H. Only its complete actual nonzero witness cover is supplied. -/
theorem actual_sem_point6_third_remainder_span_le_five_of_physical_witness_cover
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6)
    (hWitness : PhysicalWitnessCover x) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t))≤5 := by
  classical
  obtain ⟨t0,hx0,hn,hAnn⟩ := actual_sem_point6_original_active_covector hr D hD x hx hs hl hk
  obtain ⟨a,ha,hae⟩ := exists_vec 8 (D.a t0)
  have ha256 : a<256 := by norm_num at ha;exact ha
  obtain ⟨u,hu,v,hv,w,hau,hav,hτ⟩ := hWitness ⟨a,ha256⟩ (by simpa only [hae] using hx0)
    (by simpa only [hae] using hn)
  have hau0 : D.a t0 ⬝ᵥ u=0 := by simpa only [hae] using hau
  have hav0 : D.a t0 ⬝ᵥ v=0 := by simpa only [hae] using hav
  let H := radical tau (vec 8 x)⊓LinearMap.ker (Sem12Remainder.dotForm (D.a t0))
  have hHW : H≤radical tau (vec 8 x) := inf_le_left
  have huH : u∈H := ⟨hu,hau0⟩
  have hvH : v∈H := ⟨hv,hav0⟩
  have hcard : (selected D x\pointActive D x).card=6 := by
    rw [Finset.card_sdiff_of_subset (pointActive_subset_selected D x)]
    have hJ : (selected D x).card=12 := hl
    have hK : (pointActive D x).card=6 := hk
    omega
  apply Sem12Remainder.original_six_remainder_span_le_five D (selected D x) (pointActive D x)
    hcard H (radical tau (vec 8 x)) hHW
  · intro t ht z hz
    exact outside_middle_vanishes D x t (Finset.mem_sdiff.2 ⟨mem_univ _,ht⟩) z hz
  · intro t ht z hz
    exact hAnn ⟨t,ht⟩ z hz.1 hz.2
  · intro z hz w
    rw [hD]
    exact tau_alt z w
  · refine ⟨u,huH,v,hvH,w,?_⟩
    rwa [hD]

end Sl3Rank.Sl3.Sem12RemainderActual
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.bitDot_correct
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.physical_witness_cover_from_complete_checks
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_sem_point6_third_remainder_span_le_five_of_physical_witness_cover
