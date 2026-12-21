import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
root=ROOT
DATA=ROOT/'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
DATA_SHA='959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7'
QUERY=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json'
QUERY_SHA='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
import hashlib
assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
assert hashlib.sha256(QUERY.read_bytes()).hexdigest()==QUERY_SHA
d=json.loads(QUERY.read_text());diag=json.loads(DATA.read_text())
rows=sorted(diag['all268_conditional_codes']);trans={tuple(r['source_counts15']):r for r in d['all268_profile_transports']};assert len(trans)==268
acts=[[x-1 for x in a['W_covector_action'][1:]]for a in d['actual_stabilizers12']];invs=[]
for a in acts:
 assert sorted(a)==list(range(15));inv=[None]*15
 for i,j in enumerate(a):inv[j]=i
 invs.append(inv)
vec=lambda xs:'!['+','.join(map(str,xs))+']'
mat=lambda xs:'!['+','.join(vec(x)for x in xs)+']'
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfilePermutation
import sl3_F_2.semisimple_minimal12_point6_count_cover18.FiniteData

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
open Sl3Rank.Sem12CountCover
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

'''
s+='def profileActionFn : Fin 12 → Fin 15 → Fin 15 := '+mat(acts)+'\n\n'
s+='def profileActionInv : Fin 12 → Fin 15 → Fin 15 := '+mat(invs)+'\n\n'
s+='''theorem profile_action_inverses : ∀ a : Fin 12,∀ j : Fin 15,
    profileActionInv a (profileActionFn a j)=j ∧
    profileActionFn a (profileActionInv a j)=j := by decide +kernel

def profileAction (a : Fin 12) : Equiv.Perm (Fin 15) where
  toFun:=profileActionFn a
  invFun:=profileActionInv a
  left_inv:=fun j => (profile_action_inverses a j).1
  right_inv:=fun j => (profile_action_inverses a j).2

'''
s+='def normalizationSourceCounts : Fin 268 → Fin 15 → ℕ := '+mat(rows)+'\n\n'
s+='def normalizationAction : Fin 268 → Fin 12 := '+vec(trans[tuple(r)]['actual_stabilizer_index']for r in rows)+'\n\n'
s+='def normalizationRepresentative : Fin 268 → Fin 40 := '+vec(trans[tuple(r)]['representative_index']for r in rows)+'\n\n'
s+='def representativeCounts : Fin 40 → Fin 15 → ℕ := '+mat(r['counts15']for r in d['representatives40'])+'\n\n'
s+='def representativeProfiles : Fin 40 → Fin 12 → Fin 15 := '+mat([x-1 for x in r['first_W12']]for r in d['representatives40'])+'\n\n'
s+='''theorem normalization_source_counts_cover :
    List.ofFn (fun i : Fin 268 => List.ofFn (normalizationSourceCounts i))=literalCountRows268 := by
  decide +kernel

theorem normalization_count_witnesses : ∀ i : Fin 268,∀ j : Fin 15,
    normalizationSourceCounts i (profileActionInv (normalizationAction i) j)=
      representativeCounts (normalizationRepresentative i) j := by decide +kernel

theorem representative_multiplicities : ∀ i : Fin 40,∀ j : Fin 15,
    representativeCounts i j=multiplicity (representativeProfiles i) j := by decide +kernel

theorem multiplicity_profile_action (a : Equiv.Perm (Fin 15))
    (q : Fin 12 → Fin 15) (j : Fin 15) :
    multiplicity (fun t => a (q t)) j=multiplicity q (a.symm j) := by
  unfold multiplicity
  congr 1
  ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and]
  exact a.apply_eq_iff_eq_symm_apply

/-- The complete268 histogram list maps to the40 exact ordered profile
representatives under the twelve literal profile actions and one slot permutation.
Their realization by a physical full tensor automorphism is a separate bridge. -/
theorem finite_profile40_normalization (q : Fin 12 → Fin 15)
    (hq : List.ofFn (multiplicity q)∈literalCountRows268) :
    ∃ (a : Fin 12) (i : Fin 40) (σ : Equiv.Perm (Fin 12)),
      ∀ t,profileAction a (q (σ t))=representativeProfiles i t := by
  rw [← normalization_source_counts_cover] at hq
  obtain ⟨j,hj⟩ := List.mem_ofFn.1 hq
  have hn : normalizationSourceCounts j=multiplicity q := List.ofFn_injective hj
  have hm (k : Fin 15) : multiplicity (fun t => profileAction (normalizationAction j) (q t)) k=
      multiplicity (representativeProfiles (normalizationRepresentative j)) k := by
    rw [multiplicity_profile_action,← hn]
    exact (normalization_count_witnesses j k).trans
      (representative_multiplicities (normalizationRepresentative j) k)
  obtain ⟨σ,hσ⟩ := exists_profile_permutation _ _ hm
  exact ⟨normalizationAction j,normalizationRepresentative j,σ,hσ⟩

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.profile_action_inverses
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.normalization_source_counts_cover
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.normalization_count_witnesses
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.representative_multiplicities
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.multiplicity_profile_action
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.finite_profile40_normalization
'''
def export():
 assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
 assert hashlib.sha256(QUERY.read_bytes()).hexdigest()==QUERY_SHA
 return {'ProfileNormalization.lean':s}

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
