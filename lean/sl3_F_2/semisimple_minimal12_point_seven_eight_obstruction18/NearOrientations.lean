import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.SelectedBaseDomains
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.Finite14Normalization

namespace Sl3Rank.Sl3.Sem12SevenEightPointDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

def nearPoints14 (i : Fin 14) : List (Fin 15) := ![[⟨12,by decide⟩,⟨13,by decide⟩,⟨14,by decide⟩],[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨14,by decide⟩],[⟨2,by decide⟩,⟨4,by decide⟩,⟨14,by decide⟩],[],[],[],[],[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨14,by decide⟩],[⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩],[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩],[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩],[⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩],[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩],[⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]] i

def nearPoint14 (i : Fin 14) (j : Fin (nearPoints14 i).length) : Fin 15 :=
  (nearPoints14 i).get j

theorem all14_near_weights : ∀ (i : Fin 14) (j : Fin (nearPoints14 i).length),
    countWeight (multiplicity (representativeProfiles14 i)) ((nearPoint14 i j).val+1)=
      pointFloor (nearPoint14 i j)+1 := by decide +kernel

theorem near_orientation_count : ∑ i : Fin 14,2^(nearPoints14 i).length=276 := by
  decide +kernel

theorem encode_bool_orientation (n : ℕ) (side : Fin n → Bool) :
    ∃ ch : Fin (2^n),∀ j : Fin n,bitF ch.val j.val=1 ↔ side j=true := by
  obtain ⟨code,hlt,hvec⟩:=exists_vec n (fun j=>if side j then (1 : F2) else 0)
  refine ⟨⟨code,hlt⟩,?_⟩
  intro j
  have he : bitF code j.val=(if side j then (1 : F2) else 0) := congrFun hvec j
  cases hs : side j <;>simp only [hs,Bool.false_eq_true,ite_false,ite_true] at he ⊢
  · rw [he]
    simp
  · exact ⟨fun _=>True.intro,fun _=>he⟩

/-- One encoded near choice is shared by all active original slots at
its point; no slot-by-slot orientation choice is introduced. -/
theorem original_profile14_near_orientation {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),
      ∀ (j : Fin (nearPoints14 i).length) (t : Fin 12),
        vec 4 ((representativeProfiles14 i t).val+1) ⬝ᵥ vec 4 ((nearPoint14 i j).val+1)=1 →
          ∀ z∈radical tau (canonicalPoint ((nearPoint14 i j).val+1)),
            (if bitF ch.val j.val=1 then D.a (e t) else D.c (e t)) ⬝ᵥ z=0 := by
  classical
  obtain ⟨side,hs⟩:=(original_selected_base_conditions D hD e
    (representativeProfiles14 i) hq hout).near
  obtain ⟨ch,hch⟩:=encode_bool_orientation (nearPoints14 i).length
    (fun j=>side (nearPoint14 i j))
  refine ⟨ch,?_⟩
  intro j t ht z hz
  have hh := hs (nearPoint14 i j) (all14_near_weights i j).le t ht z hz
  by_cases hb : bitF ch.val j.val=1
  · have hv := (hch j).1 hb
    simpa [hb,hv] using hh
  · have hv : side (nearPoint14 i j)=false := by
      cases h : side (nearPoint14 i j)
      · rfl
      · exact False.elim (hb ((hch j).2 h))
    simpa [hb,hv] using hh

end Sl3Rank.Sl3.Sem12SevenEightPointDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.all14_near_weights
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.near_orientation_count
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.encode_bool_orientation
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_profile14_near_orientation
