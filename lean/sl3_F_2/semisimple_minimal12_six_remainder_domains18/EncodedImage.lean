import sl3_F_2.semisimple_minimal12_six_remainder_domains18.GenericImage
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Main
import sl3_F_2.multiset_floor_chain.SpanChecks

namespace Sl3Rank.Sl3.Sem12RemainderDomains
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderImage
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- The eight actual output coefficients, with both full inputs retained. -/
def packedOutput (a b : ℕ) : ℕ :=
  xorSel b (fun j => xorSel a (fun i => tauTab i j) 8) 8

theorem packedOutput_correct (a b : ℕ) :
    vec 8 (packedOutput a b)=fullOutput tau (vec 8 a) (vec 8 b) := by
  rw [fullOutput_eq_vecMul,contract1_vec]
  ext k
  change bitF (packedOutput a b) k=
    ∑ j : Fin 8,bitF b j*bitF (contrRows a j) k
  exact bitF_xorSel b (fun j => xorSel a (fun i => tauTab i j) 8) k 8

def outputRows (H W : List ℕ) : List ℕ :=
  H.flatMap (fun u => W.map (packedOutput u))

structure ImageContext where
  basis3 : List ℕ
  Wbasis : List ℕ
  Hbasis : Fin 7 → List ℕ

def ImageContext.cover (c : ImageContext) (i : Fin 28) : Prop :=
  ∀ a : Fin 256,bitDot a.val (semContexts i).x=false →
    (∃ j : Fin 16,bitDot a.val ((semContexts i).codes j)=true) →
    ∃ k : Fin 7,∀ u∈c.Hbasis k,bitDot a.val u=false

def ImageContext.geometry (c : ImageContext) (x : ℕ) : Prop :=
  (∀ v∈c.Wbasis,kernel8 x v=true) ∧
  (∀ k : Fin 7,∀ u∈c.Hbasis k,kernel8 x u=true) ∧
  (∀ k : Fin 7,∀ d∈c.basis3,
    reduce (echelon 8 (outputRows (c.Hbasis k) c.Wbasis)) d=0)

/-- A canonical physical space, independent of the seven active lines or
any choice of full original factor lift. -/
def actualImageSpace (x : ℕ) : Submodule F2 (Fin 8 → F2) :=
  Submodule.span F2 {q | ∃ u∈radical tau (vec 8 x),
    ∃ v∈radical tau (vec 8 x),q=fullOutput tau u v}

theorem context_space_eq_actual_image (i : Fin 28) (c : ImageContext)
    (hgeometry : c.geometry (semContexts i).x)
    (hfull : ∀ j l : Fin 16,reduce (echelon 8 c.basis3)
      (packedOutput ((semContexts i).codes j) ((semContexts i).codes l))=0) :
    spanL 8 c.basis3=actualImageSpace (semContexts i).x := by
  apply le_antisymm
  · apply le_trans (spanL_le_iff.2 ?_)
      (show spanL 8 (outputRows (c.Hbasis 0) c.Wbasis)≤actualImageSpace (semContexts i).x from ?_)
    · intro d hd
      exact vec_mem_spanL_of_reduce_zero _ d (hgeometry.2.2 0 d hd)
    · apply spanL_le_iff.2
      intro q hq
      obtain ⟨u,hu,hq⟩ := List.mem_flatMap.1 hq
      obtain ⟨v,hv,rfl⟩ := List.mem_map.1 hq
      rw [packedOutput_correct]
      exact Submodule.subset_span ⟨vec 8 u,kernel8_sound _ _ (hgeometry.2.1 0 u hu),
        vec 8 v,kernel8_sound _ _ (hgeometry.1 v hv),rfl⟩
  · apply Submodule.span_le.2
    rintro q ⟨u,hu,v,hv,rfl⟩
    obtain ⟨j,hj⟩ := (semContexts i).actual_radical_cover (sem_contexts_ready i) u hu
    obtain ⟨l,hl⟩ := (semContexts i).actual_radical_cover (sem_contexts_ready i) v hv
    rw [hj,hl,← packedOutput_correct]
    exact vec_mem_spanL_of_reduce_zero _ _ (hfull j l)

theorem context_common_kernel_on_radical (i : Fin 28) (c : ImageContext)
    (hcommon : ∀ a : Fin 256,kernel8 (semContexts i).x a.val=true →
      (∀ d∈c.basis3,bitDot d a.val=false) → a.val=0 ∨ a.val=(semContexts i).x) :
    ∀ y∈radical tau (vec 8 (semContexts i).x),
      (∀ d∈spanL 8 c.basis3,d ⬝ᵥ y=0) → y=0 ∨ y=vec 8 (semContexts i).x := by
  intro y hy hAnn
  obtain ⟨a,ha,rfl⟩ := exists_vec 8 y
  have ha256 : a<256 := by norm_num at ha;exact ha
  have hbits : ∀ d∈c.basis3,bitDot d a=false := by
    intro d hd
    exact (bitDot_false_iff _ _).2 (hAnn _ (vec_mem_spanL hd))
  rcases hcommon ⟨a,ha256⟩ (kernel8_complete _ _ hy) hbits with h | h
  · change a=0 at h
    left;rw [h,vec_zero]
  · change a=(semContexts i).x at h
    right;rw [h]

/-- Complete full-covector coverage supplies a physical active-annihilator
input basis. The resulting containment is in full original columns. -/
theorem original_third_remainder_contains_context
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 28) (hs : (semContexts i).x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12)
    (hk : D.wt2 (vec 8 (semContexts i).x)=6)
    (c : ImageContext) (hcover : c.cover i) (hgeometry : c.geometry (semContexts i).x) :
    spanL 8 c.basis3≤Submodule.span F2
      (Set.range fun t : ↥(selected D (semContexts i).x\pointActive D (semContexts i).x) => D.c t) := by
  classical
  let x := (semContexts i).x
  have hx : x∈rank4 := (sem_contexts_ready i).1.1
  obtain ⟨t0,hx0,hn,hAnn⟩ := actual_sem_point6_original_active_covector hr D hD x hx hs hl hk
  obtain ⟨a,ha,hae⟩ := exists_vec 8 (D.a t0)
  have ha256 : a<256 := by norm_num at ha;exact ha
  obtain ⟨z,hz,haz⟩ := hn
  obtain ⟨j,hj⟩ := (semContexts i).actual_radical_cover (sem_contexts_ready i) z hz
  have haj : bitDot a ((semContexts i).codes j)=true := by
    apply (bitDot_true_iff _ _).2
    apply (F2.eq_zero_or_eq_one _).resolve_left
    simpa only [hae,← hj] using haz
  obtain ⟨k,hkAnn⟩ := hcover ⟨a,ha256⟩
    ((bitDot_false_iff _ _).2 (by simpa only [hae] using hx0)) ⟨j,haj⟩
  have hout : spanL 8 (outputRows (c.Hbasis k) c.Wbasis)≤Submodule.span F2
      (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t) := by
    apply spanL_le_iff.2
    intro q hq
    obtain ⟨u,hu,hq⟩ := List.mem_flatMap.1 hq
    obtain ⟨v,hv,rfl⟩ := List.mem_map.1 hq
    rw [packedOutput_correct,← hD]
    apply original_output_mem_remainder D (selected D x) (pointActive D x)
    · intro t ht
      exact outside_middle_vanishes D x t (Finset.mem_sdiff.2 ⟨mem_univ _,ht⟩)
        (vec 8 v) (kernel8_sound _ _ (hgeometry.1 v hv))
    · intro t ht
      apply hAnn ⟨t,ht⟩ (vec 8 u) (kernel8_sound _ _ (hgeometry.2.1 k u hu))
      have hh := (bitDot_false_iff _ _).1 (hkAnn u hu)
      simpa only [hae] using hh
  apply le_trans (spanL_le_iff.2 ?_) hout
  intro d hd
  exact vec_mem_spanL_of_reduce_zero _ d (hgeometry.2.2 k d hd)

end Sl3Rank.Sl3.Sem12RemainderDomains
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.packedOutput_correct
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.context_space_eq_actual_image
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.context_common_kernel_on_radical
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.original_third_remainder_contains_context
