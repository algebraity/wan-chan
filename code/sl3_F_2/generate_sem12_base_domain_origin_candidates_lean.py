"""Bounded actual-origin checks using short complete radical candidate lists."""
from pathlib import Path
import hashlib
import generate_sem12_base_domain_extraction_split_lean as old

OLD_SHA='d89cd35bf000a443de014ac74f87aaa8e0448eddcdc75102aa4d749c385c1eb1'
ROOT=old.ROOT
NAME=old.NAME

def export():
 assert hashlib.sha256(Path(old.__file__).read_bytes()).hexdigest()==OLD_SHA
 files,metadata=old.export();source=files['BaseDomainOrigins.lean']
 text=source[:source.index('theorem all6624_context_zero_origins')]
 candidates={}
 for u,row in enumerate(metadata['actual_radical_basis']):
  for k,code in enumerate(row):
   if code not in (0,64):candidates.setdefault(code,[]).append((u,k))
 assert len(candidates)==13
 text+='def radicalCandidates : ℕ → List (Fin 15 × Fin 4)\n'
 for code,ps in sorted(candidates.items()):
  text+='  | '+str(code)+' => ['+','.join('('+str(u)+','+str(k)+')'for u,k in ps)+']\n'
 text+='''  | _ => []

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

'''
 for i in range(14):
  text+=f'''theorem context_zero_origins_profile{i:02d} : ∀
    (ch : Fin (2^(nearPoints14 {i}).length)) (side : Bool) (t : Fin 12) (j : Fin 8),
    zeroOriginCheck {i} ch side t (constraintsRows (contextId {i} ch side t) j)=true := by
  decide +kernel

'''
 text+='''theorem all6624_context_zero_origins (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length)) (side : Bool) (t : Fin 12) (j : Fin 8) :
    OriginalZeroOrigin i ch side t (constraintsRows (contextId i ch side t) j) := by
  apply zero_origin_check_sound i ch side t _ (all_constraint_codes_bounded _ j)
  fin_cases i
'''
 for i in range(14):text+=f'  · exact context_zero_origins_profile{i:02d} ch side t j\n'
 text+='\nend Sl3Rank.Sl3.Sem12SevenEightBaseDomains\n'
 names=['radical_candidates_valid','all_constraint_codes_bounded','zero_origin_check_sound']+[f'context_zero_origins_profile{i:02d}'for i in range(14)]+['all6624_context_zero_origins']
 for name in names:text+='#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'+name+'\n'
 files['BaseDomainOrigins.lean']=text
 return files,metadata
