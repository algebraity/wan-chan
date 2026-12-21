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
d=json.loads(QUERY.read_text());idx=[0,2,6,7]
vec=lambda xs:'!['+','.join(map(str,xs))+']'
mat=lambda xs:'!['+','.join(vec(x)for x in xs)+']'
loc=[[sum(((a['images'][j]>>k)&1)<<l for l,k in enumerate(idx))for j in idx]for a in d['actual_stabilizers12']]
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfileNormalization
import sl3_F_2.semisimple_minimal12_point6_count_cover18.ActualCountCover

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

'''
s+='def stabilizerImages : Fin 12 → List ℕ := '+vec(str(a['images']).replace(' ','')for a in d['actual_stabilizers12'])+'\n\n'
s+='def stabilizerInverseImages : Fin 12 → List ℕ := '+vec(str(a['inverse_images']).replace(' ','')for a in d['actual_stabilizers12'])+'\n\n'
s+='def stabilizerLocalCodes : Fin 12 → Fin 4 → ℕ := '+mat(loc)+'\n\n'
s+='''def stabilizerMatrix (a : Fin 12) : Matrix (Fin 8) (Fin 8) F2 := autMat (stabilizerImages a)
def stabilizerInverseMatrix (a : Fin 12) : Matrix (Fin 8) (Fin 8) F2 := autMat (stabilizerInverseImages a)

theorem stabilizers_autOK : ∀ a : Fin 12,autOK (stabilizerImages a)=true := by decide +kernel

theorem stabilizers_inverse : ∀ a : Fin 12,
    stabilizerMatrix a*stabilizerInverseMatrix a=1 ∧
    stabilizerInverseMatrix a*stabilizerMatrix a=1 := by decide +kernel

theorem stabilizers_basis_action : ∀ a : Fin 12,∀ h : Fin 4,
    Sem12SlotMinors.canonicalW h ᵥ* stabilizerMatrix a=
      ∑ l : Fin 4,vec 4 (stabilizerLocalCodes a h) l • Sem12SlotMinors.canonicalW l := by
  decide +kernel

theorem stabilizers_profile_bits : ∀ a : Fin 12,∀ q : Fin 15,∀ h : Fin 4,
    (∑ l : Fin 4,vec 4 (stabilizerLocalCodes a h) l*bitF (q.val+1) l.val)=
      bitF ((profileAction a q).val+1) h.val := by decide +kernel

theorem stabilizer_covector_restriction (a : Fin 12) (b : Fin 8 → F2) (h : Fin 4) :
    (stabilizerMatrix a*ᵥ b) ⬝ᵥ Sem12SlotMinors.canonicalW h=
      ∑ l : Fin 4,vec 4 (stabilizerLocalCodes a h) l*(b ⬝ᵥ Sem12SlotMinors.canonicalW l) := by
  rw [dotProduct_comm,dotProduct_mulVec,stabilizers_basis_action,sum_dotProduct]
  simp only [smul_dotProduct,smul_eq_mul]
  exact Finset.sum_congr rfl (fun l hl => by rw [dotProduct_comm])

def stabilizerMap {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (a : Fin 12) :=
  D.map (stabilizerMatrix a) (stabilizerMatrix a) (stabilizerMatrix a)

theorem stabilizerMap_actual {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hD : D.eval=tau) (a : Fin 12) : (stabilizerMap D a).eval=tau := by
  rw [stabilizerMap,Decomp.eval_map,hD]
  exact map_autMat _ (stabilizers_autOK a)

theorem stabilizerMap_profiles {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (a : Fin 12) : ∀ t h,(stabilizerMap D a).b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
      bitF ((profileAction a (q t)).val+1) h.val := by
  intro t h
  change (stabilizerMatrix a*ᵥ D.b (e t)) ⬝ᵥ Sem12SlotMinors.canonicalW h=_
  rw [stabilizer_covector_restriction]
  simp only [hq]
  exact stabilizers_profile_bits a (q t) h

theorem stabilizerMap_outside {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (a : Fin 12) : ∀ j,j∉Set.range e → ∀ h,
      (stabilizerMap D a).b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0 := by
  intro j hj h
  change (stabilizerMatrix a*ᵥ D.b j) ⬝ᵥ Sem12SlotMinors.canonicalW h=0
  rw [stabilizer_covector_restriction]
  simp only [hout j hj,mul_zero,Finset.sum_const_zero]

/-- One actual full tensor automorphism and one permutation of whole original
slots put the selected profile family in one of the40 literal ordered forms. -/
theorem original_canonical_profile40_normalization {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hlive : ∀ t,(fun h => D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h)≠0)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : D.wt2 (canonicalPoint 4)=6) :
    ∃ (a : Fin 12) (i : Fin 40) (ρ : Equiv.Perm (Fin r)),
      ((stabilizerMap D a).reindex ρ).eval=tau ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap D a).reindex ρ).b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) ∧
      ∀ t h,((stabilizerMap D a).reindex ρ).b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles i t).val+1) h.val := by
  classical
  obtain ⟨q,hq,hcounts⟩ := exists_original_canonical_count_cover268 hr D hD e hlive hout hown
  obtain ⟨a,i,σ,hσ⟩ := finite_profile40_normalization q hcounts
  let ρ := σ.viaFintypeEmbedding e
  have he (t : Fin 12) : ρ (e t)=e (σ t) :=
    Equiv.Perm.viaFintypeEmbedding_apply_image σ e t
  have ho (j : Fin r) (hj : j∉Set.range e) : ρ j=j :=
    Equiv.Perm.viaFintypeEmbedding_apply_notMem_range σ e hj
  refine ⟨a,i,ρ,?_,ho,?_,?_⟩
  · rw [Decomp.eval_reindex]
    exact stabilizerMap_actual D hD a
  · intro j hj h
    change (stabilizerMap D a).b (ρ j) ⬝ᵥ Sem12SlotMinors.canonicalW h=0
    rw [ho j hj]
    exact stabilizerMap_outside D e hout a j hj h
  · intro t h
    change (stabilizerMap D a).b (ρ (e t)) ⬝ᵥ Sem12SlotMinors.canonicalW h=_
    rw [he,stabilizerMap_profiles D e q hq,hσ]

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizers_autOK
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizers_inverse
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizers_basis_action
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizers_profile_bits
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizer_covector_restriction
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizerMap_actual
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizerMap_profiles
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizerMap_outside
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_profile40_normalization
'''
def export():
 assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
 assert hashlib.sha256(QUERY.read_bytes()).hexdigest()==QUERY_SHA
 return {'PhysicalProfileNormalization.lean':s}

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
