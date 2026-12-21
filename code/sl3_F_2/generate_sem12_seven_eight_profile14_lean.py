"""Same original profiles and whole factors under the existing12 physical actions."""
import json,re,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
OLD='semisimple_minimal12_point6_count_cover18'
DATA=Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'
ACTION_SOURCE=Path('lean/sl3_F_2')/OLD/'ProfileNormalization.lean'
ACTION_SHA='0e7f1913c3b0d3c7ce4ba4edcb5aeaca645bcac07895d04c5ad5f1c035a8a08c'
HEAD='''
namespace Sl3Rank.Sl3.Sem12SevenEightProfiles
open Matrix Finset Bits Sem12ProfileCounts
open Sl3Rank.Sem12SevenEightArithmetic
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sl3.Sem12SevenEightProfiles\n'
PRE='Sl3Rank.Sl3.Sem12SevenEightProfiles.'
def vec(values):return '!['+','.join(map(str,values))+']'
def mat(values):return vec(map(vec,values))
def export():
 assert hashlib.sha256((ROOT/DATA).read_bytes()).hexdigest()==DATA_SHA
 assert hashlib.sha256((ROOT/ACTION_SOURCE).read_bytes()).hexdigest()==ACTION_SHA
 d=json.loads((ROOT/DATA).read_text());source=(ROOT/ACTION_SOURCE).read_text()
 action=source.split('def profileActionFn')[1].split('def profileActionInv')[0]
 old=[[int(x)for x in s.split(',')]for s in re.findall(r'!\[([\d,]+)\]',action)]
 assert old==[[v-1 for v in a[1:]]for a in d['W_covector_actions']]
 candidates=d['all96_candidates'];reps=d['all14_representative_counts'];assert len(candidates)==96 and len(reps)==14
 transports={tuple(r['counts']):r for r in d['all96_whole_term_transports']}
 actions=[transports[tuple(n)]['stabilizer_index']for n in candidates]
 indices=[reps.index(transports[tuple(n)]['representative_counts'])for n in candidates]
 profiles=[[q for q,n in enumerate(row)for _ in range(n)]for row in reps]
 assert all(len(q)==12 and min(q)>=0 and max(q)<15 for q in profiles)
 text=f'import sl3_F_2.{NAME}.CountCandidates\nimport sl3_F_2.{OLD}.ProfileNormalization\n'+HEAD
 text+='def normalizationAction96 : Fin 96 → Fin 12 := '+vec(actions)+'\n\n'
 text+='def normalizationRepresentative96 : Fin 96 → Fin 14 := '+vec(indices)+'\n\n'
 text+='def representativeCounts14 : Fin 14 → Fin 15 → ℕ := '+mat(reps)+'\n\n'
 text+='def representativeProfiles14 : Fin 14 → Fin 12 → Fin 15 := '+mat(profiles)+'\n\n'
 text+='''theorem normalization_count_witnesses96 : ∀ i : Fin 96,∀ j : Fin 15,
    candidateCounts i (profileActionInv (normalizationAction96 i) j)=
      representativeCounts14 (normalizationRepresentative96 i) j := by decide +kernel

theorem representative14_multiplicities : ∀ i : Fin 14,∀ j : Fin 15,
    representativeCounts14 i j=multiplicity (representativeProfiles14 i) j := by decide +kernel

theorem finite_profile14_normalization (q : Fin 12 → Fin 15)
    (hq : IsCountCandidate (multiplicity q)) :
    ∃ (a : Fin 12) (i : Fin 14) (σ : Equiv.Perm (Fin 12)),
      ∀ t,profileAction a (q (σ t))=representativeProfiles14 i t := by
  obtain ⟨j,hj⟩:= (countCandidate_spec (multiplicity q)).mp hq
  have hm (k : Fin 15) :
      multiplicity (fun t => profileAction (normalizationAction96 j) (q t)) k=
        multiplicity (representativeProfiles14 (normalizationRepresentative96 j)) k := by
    rw [multiplicity_profile_action,hj]
    exact (normalization_count_witnesses96 j k).trans
      (representative14_multiplicities (normalizationRepresentative96 j) k)
  obtain ⟨σ,hσ⟩:=exists_profile_permutation _ _ hm
  exact ⟨normalizationAction96 j,normalizationRepresentative96 j,σ,hσ⟩
'''+TAIL+''.join('#print axioms '+PRE+n+'\n'for n in ['normalization_count_witnesses96','representative14_multiplicities','finite_profile14_normalization'])
 physical=f'import sl3_F_2.{NAME}.Finite14Normalization\nimport sl3_F_2.{OLD}.PhysicalProfileNormalization\n'+HEAD+'''theorem original_candidate_profile14_normalization {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hcounts : IsCountCandidate (multiplicity q)) :
    ∃ (a : Fin 12) (i : Fin 14) (ρ : Equiv.Perm (Fin r)),
      ((stabilizerMap D a).reindex ρ).eval=tau ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap D a).reindex ρ).b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) ∧
      ∀ t h,((stabilizerMap D a).reindex ρ).b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles14 i t).val+1) h.val := by
  classical
  obtain ⟨a,i,σ,hσ⟩:=finite_profile14_normalization q hcounts
  let ρ:=σ.viaFintypeEmbedding e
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
'''+TAIL+'#print axioms '+PRE+'original_candidate_profile14_normalization\n'
 return {'Finite14Normalization.lean':text,'Physical14Normalization.lean':physical}
if __name__=='__main__':
 for name,body in export().items():
  p=ROOT/'lean/sl3_F_2'/NAME/name
  if p.exists():assert p.read_text()==body,p
  else:p.write_text(body)
