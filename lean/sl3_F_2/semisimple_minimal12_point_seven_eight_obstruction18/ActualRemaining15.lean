import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseNineLinear
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualProfile14Entry

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits PC Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def remainingProfile : Fin 15 → Fin 14 := ![2,2,2,2,2,2,3,4,6,9,9,9,9,9,9]
def remainingNearValue : Fin 15 → ℕ := ![1,2,3,4,5,6,0,0,0,22,25,26,37,38,41]
def remainingNearChoice (k : Fin 15) : Fin (2^(nearPoints14 (remainingProfile k)).length) :=
  ⟨remainingNearValue k,by fin_cases k <;> decide⟩

theorem all_base_survivors_in_exact_remaining15 :
    ∀ (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)),
      baseChoiceZeroCode i ch=24 →
      baseLiveCode (baseLiveAddress i ch)=11 →
      baseLinearCode (baseLiveAddress i ch)=9 →
      ∃ k : Fin 15,remainingProfile k=i ∧ (remainingNearChoice k).val=ch.val := by
  decide +kernel

theorem actual_original_profile14_reaches_remaining15 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ k : Fin 15,remainingProfile k=i ∧
      ∀ t,D.a (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) true t ∧
        D.c (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) false t := by
  obtain ⟨ch,hm,hz,hl,hlin⟩:=actual_original_profile14_only_FLAG_line_cases hr D hD e i hq hout
  obtain ⟨k,hi,hc⟩:=all_base_survivors_in_exact_remaining15 i ch hz hl hlin
  subst i
  have he : remainingNearChoice k=ch := Fin.ext hc
  subst ch
  exact ⟨k,rfl,hm⟩

/-- No external count/profile/orientation/domain premise: the actual original
all-center branch reaches one of the exact15remaining full base records. -/
theorem actual_all_SEM_point7_8_reaches_remaining15 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hw : 7≤D.wt2 (vec 8 x) ∧ D.wt2 (vec 8 x)≤8) :
    ∃ (f : Fin 28) (a : Fin 12) (k : Fin 15) (e : Fin 12 ↪ Fin r)
      (rho : Equiv.Perm (Fin r)),
      semFramePoint f=x ∧
      ((stabilizerMap (semFrameMap D f) a).reindex rho).eval=tau ∧
      (∀ j,j∉Set.range e → rho j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap (semFrameMap D f) a).reindex rho).b j ⬝ᵥSem12SlotMinors.canonicalW h=0) ∧
      (∀ t h,((stabilizerMap (semFrameMap D f) a).reindex rho).b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles14 (remainingProfile k) t).val+1) h.val) ∧
      ∀ t,
        ((stabilizerMap (semFrameMap D f) a).reindex rho).a (e t)∈
          fullBaseSpan (remainingProfile k) (remainingNearChoice k) true t ∧
        ((stabilizerMap (semFrameMap D f) a).reindex rho).c (e t)∈
          fullBaseSpan (remainingProfile k) (remainingNearChoice k) false t := by
  obtain ⟨f,a,i,e,rho,hf,hE,hrho,hout,hprof⟩:=
    original_any_SEM_point7_8_profile14_normalization hr D hD x hx hs hl hw
  let E:=((stabilizerMap (semFrameMap D f) a).reindex rho)
  obtain ⟨k,hi,hm⟩:=actual_original_profile14_reaches_remaining15 hr E hE e i hprof hout
  refine ⟨f,a,k,e,rho,hf,hE,hrho,hout,?_,hm⟩
  intro t h
  rw [hi]
  exact hprof t h

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_base_survivors_in_exact_remaining15
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_profile14_reaches_remaining15
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_all_SEM_point7_8_reaches_remaining15
