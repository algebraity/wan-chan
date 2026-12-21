import sl3_F_2.regular_two_eights18.Blocks
import sl3_F_2.regular_two_eights18.Histogram

namespace Sl3Rank.RegularTwoEights
open Matrix Finset
set_option maxHeartbeats 1200000
set_option maxRecDepth 10000
set_option synthInstance.maxSize 4096

def canonicalCode (u : Color) : Fin 4 := colorCode ![1,0] ![0,1] u

theorem canonical_facts (u : Color) :
    (canonicalCode u=0 ↔ u=0) ∧ (canonicalCode u=1 ↔ u=![1,0]) ∧
      (canonicalCode u=2 ↔ u=![0,1]) ∧ (canonicalCode u=3 ↔ u=![1,1]) := by
  exact (by decide +kernel : ∀ u : Color,
    (canonicalCode u=0 ↔ u=0) ∧ (canonicalCode u=1 ↔ u=![1,0]) ∧
      (canonicalCode u=2 ↔ u=![0,1]) ∧ (canonicalCode u=3 ↔ u=![1,1])) u

namespace BlockLines
variable {a b c : Fin 18 → Color} (L : BlockLines a b c)
include L

def aCode (_L : BlockLines a b c) (t : Fin 18) : Fin 4 := canonicalCode (a t)
def bCode (t : Fin 18) : Fin 4 := colorCode L.uE L.uF (b t)
def cCode (t : Fin 18) : Fin 4 := colorCode L.vE L.vF (c t)
noncomputable def counts : Counts := histogram L.aCode L.bCode L.cCode

theorem b_zero (t : Fin 18) : L.bCode t=0 ↔ b t=0 := by
  obtain ⟨_,_,_,_,_,_,hz,_,_,_,_,_⟩ := color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  exact hz (b t)

theorem c_zero (t : Fin 18) : L.cCode t=0 ↔ c t=0 := by
  obtain ⟨_,_,_,_,_,_,hz,_,_,_,_,_⟩ := color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  exact hz (c t)

theorem code_valid (t : Fin 18) : BlockValid (L.aCode t) (L.bCode t) (L.cCode t) := by
  obtain ⟨_,_,_,_,hu,hv,_,_,_,_,_,_⟩ := color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  obtain ⟨_,_,_,_,hve,hvf,_,_,_,_,_,_⟩ := color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  refine ⟨?_,?_,?_⟩
  · intro hA
    have ha := (canonical_facts (a t)).2.1.1 hA
    have h0 : binaryPointEval (a t) 0=1 := by simp [ha,binaryPointEval]
    constructor
    · rcases L.bX t h0 with hb | hb
      · exact Or.inl ((L.b_zero t).2 hb)
      · exact Or.inr (by change colorCode L.uE L.uF (b t)=1;rw [hb,hu])
    · rcases L.cX t h0 with hc | hc
      · exact Or.inl ((L.c_zero t).2 hc)
      · exact Or.inr (by change colorCode L.vE L.vF (c t)=1;rw [hc,hve])
  · intro hA
    have ha := (canonical_facts (a t)).2.2.1.1 hA
    have h1 : binaryPointEval (a t) 1=1 := by simp [ha,binaryPointEval]
    constructor
    · rcases L.bY t h1 with hb | hb
      · exact Or.inl ((L.b_zero t).2 hb)
      · exact Or.inr (by change colorCode L.uE L.uF (b t)=2;rw [hb,hv])
    · rcases L.cY t h1 with hc | hc
      · exact Or.inl ((L.c_zero t).2 hc)
      · exact Or.inr (by change colorCode L.vE L.vF (c t)=2;rw [hc,hvf])
  · intro hA
    have ha := (canonical_facts (a t)).2.2.2.1 hA
    obtain ⟨hb,hc⟩ := L.h_zero t ha
    exact ⟨(L.b_zero t).2 hb,(L.c_zero t).2 hc⟩

theorem counts_sizes (hA : binaryLive a=13) (hx : binaryWeight a 0=8) (hy : binaryWeight a 1=8) :
    L.counts.eTotal=5 ∧ L.counts.fTotal=5 ∧ L.counts.oTotal=5 := by
  obtain ⟨hO,hH,hE,hF⟩ := block_sizes a hA hx hy
  have he := histogram_eTotal L.aCode L.bCode L.cCode L.code_valid
  have hf := histogram_fTotal L.aCode L.bCode L.cCode L.code_valid
  have ho := histogram_oTotal L.aCode L.bCode L.cCode L.code_valid
  have hEq : (univ.filter fun t => L.aCode t=1)=colorGroup a ![1,0] := by
    ext t
    simp only [colorGroup,mem_filter,mem_univ,true_and]
    exact (canonical_facts (a t)).2.1
  have hFq : (univ.filter fun t => L.aCode t=2)=colorGroup a ![0,1] := by
    ext t
    simp only [colorGroup,mem_filter,mem_univ,true_and]
    exact (canonical_facts (a t)).2.2.1
  have hOq : (univ.filter fun t => L.aCode t=0)=colorGroup a 0 := by
    ext t
    simp only [colorGroup,mem_filter,mem_univ,true_and]
    exact (canonical_facts (a t)).1
  exact ⟨he.trans ((congrArg Finset.card hEq).trans hE),hf.trans ((congrArg Finset.card hFq).trans hF),ho.trans ((congrArg Finset.card hOq).trans hO)⟩

theorem counts_live : L.counts.liveB=binaryLive b ∧ L.counts.liveC=binaryLive c := by
  have hb := histogram_liveB L.aCode L.bCode L.cCode L.code_valid
  have hc := histogram_liveC L.aCode L.bCode L.cCode L.code_valid
  have hbq : (univ.filter fun t => L.bCode t≠0)=(univ.filter fun t => b t≠0) := by
    ext t
    simp only [mem_filter,mem_univ,true_and,ne_eq]
    exact not_congr (L.b_zero t)
  have hcq : (univ.filter fun t => L.cCode t≠0)=(univ.filter fun t => c t≠0) := by
    ext t
    simp only [mem_filter,mem_univ,true_and,ne_eq]
    exact not_congr (L.c_zero t)
  exact ⟨hb.trans (congrArg Finset.card hbq),hc.trans (congrArg Finset.card hcq)⟩

theorem counts_weights :
    L.counts.bX=binaryWeight b (kernelIndex L.uF) ∧
    L.counts.bY=binaryWeight b (kernelIndex L.uE) ∧
    L.counts.bZ=binaryWeight b (sharedIndex L.uE L.uF) ∧
    L.counts.cX=binaryWeight c (kernelIndex L.vF) ∧
    L.counts.cY=binaryWeight c (kernelIndex L.vE) ∧
    L.counts.cZ=binaryWeight c (sharedIndex L.vE L.vF) := by
  obtain ⟨_,_,_,_,_,_,_,hbx,hby,hbz,_,_⟩ := color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  obtain ⟨_,_,_,_,_,_,_,hcx,hcy,hcz,_,_⟩ := color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hBX := histogram_bX L.aCode L.bCode L.cCode L.code_valid
  have hBY := histogram_bY L.aCode L.bCode L.cCode L.code_valid
  have hBZ := histogram_bZ L.aCode L.bCode L.cCode L.code_valid
  have hCX := histogram_cX L.aCode L.bCode L.cCode L.code_valid
  have hCY := histogram_cY L.aCode L.bCode L.cCode L.code_valid
  have hCZ := histogram_cZ L.aCode L.bCode L.cCode L.code_valid
  dsimp only [counts]
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · rw [hBX]
    unfold binaryWeight binaryActive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact (hbx (b t)).symm
  · rw [hBY]
    unfold binaryWeight binaryActive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact (hby (b t)).symm
  · rw [hBZ]
    unfold binaryWeight binaryActive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact (hbz (b t)).symm
  · rw [hCX]
    unfold binaryWeight binaryActive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact (hcx (c t)).symm
  · rw [hCY]
    unfold binaryWeight binaryActive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact (hcy (c t)).symm
  · rw [hCZ]
    unfold binaryWeight binaryActive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact (hcz (c t)).symm

end BlockLines
end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.BlockLines.code_valid
