import sl3_F_2.regular_two_eights18.Arithmetic
namespace Sl3Rank.RegularTwoEights
open Finset Matrix
set_option maxHeartbeats 800000
set_option linter.unusedSimpArgs false
set_option maxRecDepth 10000
set_option synthInstance.maxSize 8192

def BlockValid (a b c : Fin 4) : Prop :=
  (a=1 → (b=0 ∨ b=1) ∧ (c=0 ∨ c=1)) ∧
  (a=2 → (b=0 ∨ b=2) ∧ (c=0 ∨ c=2)) ∧
  (a=3 → b=0 ∧ c=0)
instance (a b c : Fin 4) : Decidable (BlockValid a b c) := by unfold BlockValid;infer_instance

noncomputable def histCell (a b c : Fin 18 → Fin 4) (i j k : Fin 4) : ℕ :=
  (univ.filter fun t => a t=i ∧ b t=j ∧ c t=k).card

noncomputable def histogram (a b c : Fin 18 → Fin 4) : Counts := {
  e00 := histCell a b c 1 0 0
  e01 := histCell a b c 1 0 1
  e10 := histCell a b c 1 1 0
  e11 := histCell a b c 1 1 1
  f00 := histCell a b c 2 0 0
  f01 := histCell a b c 2 0 2
  f10 := histCell a b c 2 2 0
  f11 := histCell a b c 2 2 2
  o00 := histCell a b c 0 0 0
  o01 := histCell a b c 0 0 1
  o02 := histCell a b c 0 0 2
  o03 := histCell a b c 0 0 3
  o10 := histCell a b c 0 1 0
  o11 := histCell a b c 0 1 1
  o12 := histCell a b c 0 1 2
  o13 := histCell a b c 0 1 3
  o20 := histCell a b c 0 2 0
  o21 := histCell a b c 0 2 1
  o22 := histCell a b c 0 2 2
  o23 := histCell a b c 0 2 3
  o30 := histCell a b c 0 3 0
  o31 := histCell a b c 0 3 1
  o32 := histCell a b c 0 3 2
  o33 := histCell a b c 0 3 3
}

theorem histogram_eTotal (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).eTotal=(univ.filter fun t => a t=1).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=0 ∧ c=0 then 1 else 0)+(if a=1 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)=(if a=1 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_fTotal (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).fTotal=(univ.filter fun t => a t=2).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=2 ∧ b=0 ∧ c=0 then 1 else 0)+(if a=2 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)=(if a=2 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_oTotal (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).oTotal=(univ.filter fun t => a t=0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=0 ∧ b=0 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if a=0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_eB (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).eB=(univ.filter fun t => a t=1 ∧ b t≠0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)=(if a=1 ∧ b≠0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_fB (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).fB=(univ.filter fun t => a t=2 ∧ b t≠0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=2 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)=(if a=2 ∧ b≠0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_eC (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).eC=(univ.filter fun t => a t=1 ∧ c t≠0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)=(if a=1 ∧ c≠0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_fC (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).fC=(univ.filter fun t => a t=2 ∧ c t≠0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=2 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)=(if a=2 ∧ c≠0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_liveB (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).liveB=(univ.filter fun t => b t≠0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if b≠0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_liveC (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).liveC=(univ.filter fun t => c t≠0).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=2 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if c≠0 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_bX (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).bX=(univ.filter fun t => b t=1 ∨ b t=3).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if b=1 ∨ b=3 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_bY (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).bY=(univ.filter fun t => b t=2 ∨ b t=3).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=2 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if b=2 ∨ b=3 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_bZ (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).bZ=(univ.filter fun t => b t=1 ∨ b t=2).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=0 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)=(if b=1 ∨ b=2 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_cX (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).cX=(univ.filter fun t => c t=1 ∨ c t=3).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if c=1 ∨ c=3 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_cY (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).cY=(univ.filter fun t => c t=2 ∨ c t=3).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=2 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=3 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=3 then 1 else 0)=(if c=2 ∨ c=3 then 1 else 0)) (a t) (b t) (c t) (hv t)

theorem histogram_cZ (a b c : Fin 18 → Fin 4) (hv : ∀ t,BlockValid (a t) (b t) (c t)) :
    (histogram a b c).cZ=(univ.filter fun t => c t=1 ∨ c t=2).card := by
  classical
  simp only [Counts.eTotal,Counts.fTotal,Counts.eB,Counts.fB,Counts.eC,Counts.fC,Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3,Counts.liveB,Counts.liveC,Counts.bX,Counts.bY,Counts.bZ,Counts.cX,Counts.cY,Counts.cZ,histogram,histCell,card_filter]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  simpa only [add_assoc] using (by decide +kernel : ∀ a b c : Fin 4,BlockValid a b c →
    (if a=1 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=1 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=2 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=2 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=1 then 1 else 0)+(if a=0 ∧ b=0 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=1 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=2 ∧ c=2 then 1 else 0)+(if a=0 ∧ b=3 ∧ c=2 then 1 else 0)=(if c=1 ∨ c=2 then 1 else 0)) (a t) (b t) (c t) (hv t)

end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.histogram_liveB
