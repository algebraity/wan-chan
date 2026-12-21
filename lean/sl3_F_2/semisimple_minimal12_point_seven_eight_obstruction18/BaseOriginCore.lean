import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseDomainData

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 120000000
set_option maxRecDepth 200000

def OriginalZeroOrigin (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) (code : ℕ) : Prop :=
  code=0 ∨ code=64 ∨ ∃ (u : Fin 15) (k : Fin 4),
    code=actualRadicalBasis u k ∧
    vec 4 ((representativeProfiles14 i t).val+1) ⬝ᵥvec 4 (u.val+1)=1 ∧
    (countWeight (multiplicity (representativeProfiles14 i)) (u.val+1)≤pointFloor u ∨
      ∃ j : Fin (nearPoints14 i).length,
        nearPoint14 i j=u ∧ (bitF ch.val j.val=1 ↔ side=true))

def radicalCandidates : ℕ → List (Fin 15 × Fin 4)
  | 1 => [(0,0),(3,0),(4,0)]
  | 2 => [(0,1),(11,0),(12,0)]
  | 4 => [(1,0),(3,1),(5,0)]
  | 5 => [(2,0),(6,0)]
  | 8 => [(1,1),(7,0),(9,0)]
  | 10 => [(6,1),(8,0),(13,0)]
  | 16 => [(1,2),(11,1),(13,1)]
  | 32 => [(0,2),(7,1),(8,1)]
  | 48 => [(6,2),(9,1),(12,1)]
  | 128 => [(3,3),(7,3),(11,3)]
  | 129 => [(8,3),(12,3)]
  | 132 => [(9,3),(13,3)]
  | 133 => [(10,1),(14,1)]
  | _ => []

theorem radical_candidates_valid : ∀ (code : Fin 256) (p : Fin 15 × Fin 4),
    p∈radicalCandidates code.val → code.val=actualRadicalBasis p.1 p.2 := by
  decide +kernel

theorem all_constraint_codes_bounded : ∀ (d : Fin 150) (j : Fin 8),
    constraintsRows d j<256 := by decide +kernel

abbrev OriginEligible (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) (p : Fin 15 × Fin 4) : Prop :=
  vec 4 ((representativeProfiles14 i t).val+1) ⬝ᵥvec 4 (p.1.val+1)=1 ∧
    (countWeight (multiplicity (representativeProfiles14 i)) (p.1.val+1)≤pointFloor p.1 ∨
      ∃ j : Fin (nearPoints14 i).length,
        nearPoint14 i j=p.1 ∧ (bitF ch.val j.val=1 ↔ side=true))

def zeroOriginCheck (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) (code : ℕ) : Bool :=
  decide (code=0 ∨ code=64) ||
    (radicalCandidates code).any (fun p=>decide (OriginEligible i ch side t p))

theorem zero_origin_check_sound (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) (code : ℕ) (hlt : code<256)
    (h : zeroOriginCheck i ch side t code=true) : OriginalZeroOrigin i ch side t code := by
  have hh:=h
  unfold zeroOriginCheck at hh
  rw [Bool.or_eq_true] at hh
  rcases hh with hz | he
  · rcases of_decide_eq_true hz with h0 | h64
    · exact Or.inl h0
    · exact Or.inr (Or.inl h64)
  · obtain ⟨p,hp,hel⟩:=List.any_eq_true.1 he
    have hcode:=radical_candidates_valid ⟨code,hlt⟩ p hp
    have heligible : OriginEligible i ch side t p:=of_decide_eq_true hel
    exact Or.inr (Or.inr ⟨p.1,p.2,hcode,heligible.1,heligible.2⟩)

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.radical_candidates_valid
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_constraint_codes_bounded
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.zero_origin_check_sound
