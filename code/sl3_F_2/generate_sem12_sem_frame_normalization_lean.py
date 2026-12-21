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
d=json.loads(QUERY.read_text());fs=d['all28_actual_SEM_normalizations']
def lin(bs,q):
 z=0
 for i,b in enumerate(bs):
  if q>>i&1:z^=b
 return z
invs=[[next(q for q in range(256)if lin(f['images'],q)==1<<i)for i in range(8)]for f in fs]
vec=lambda xs:'!['+','.join(map(str,xs))+']'
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalSelection

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

'''
s+='def semFramePoint : Fin 28 → ℕ := '+vec(f['point']for f in fs)+'\n\n'
s+='def semFrameImages : Fin 28 → List ℕ := '+vec(str(f['images']).replace(' ','')for f in fs)+'\n\n'
s+='def semFrameInverseImages : Fin 28 → List ℕ := '+vec(str(a).replace(' ','')for a in invs)+'\n\n'
s+='''def semFrameMatrix (i : Fin 28) : Matrix (Fin 8) (Fin 8) F2 := autMat (semFrameImages i)
def semFrameInverseMatrix (i : Fin 28) : Matrix (Fin 8) (Fin 8) F2 := autMat (semFrameInverseImages i)

theorem sem_frame_cover : ∀ x : Fin 256,x.val∈rank4 → x.val∉flagsL →
    ∃ i : Fin 28,semFramePoint i=x.val := by decide +kernel

theorem sem_frames_autOK : ∀ i : Fin 28,autOK (semFrameImages i)=true := by decide +kernel

theorem sem_frames_inverse : ∀ i : Fin 28,
    semFrameMatrix i*semFrameInverseMatrix i=1 ∧
    semFrameInverseMatrix i*semFrameMatrix i=1 := by decide +kernel

theorem sem_frames_point : ∀ i : Fin 28,
    vec 8 64 ᵥ* semFrameMatrix i=vec 8 (semFramePoint i) := by decide +kernel

def semFrameMap {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (i : Fin 28) :=
  D.map (semFrameMatrix i) (semFrameMatrix i) (semFrameMatrix i)

theorem semFrameMap_actual {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hD : D.eval=tau) (i : Fin 28) : (semFrameMap D i).eval=tau := by
  rw [semFrameMap,Decomp.eval_map,hD]
  exact map_autMat _ (sem_frames_autOK i)

theorem semFrameMap_live {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (i : Fin 28) :
    subspaceLive (semFrameMap D i).b (radical tau (vec 8 64))=
      subspaceLive D.b (radical tau (vec 8 (semFramePoint i))) := by
  change subspaceLive (fun t => semFrameMatrix i*ᵥ D.b t) (radical tau (vec 8 64))=_
  rw [FlagStrict.live_mulVec]
  have hr := radical_vecMul (semFrameMatrix i) (semFrameInverseMatrix i)
    (sem_frames_inverse i).1 (sem_frames_inverse i).2 (map_autMat _ (sem_frames_autOK i)) (vec 8 64)
  rw [sem_frames_point] at hr
  rw [hr]

theorem semFrameMap_own_weight {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (i : Fin 28) :
    (semFrameMap D i).wt2 (vec 8 64)=D.wt2 (vec 8 (semFramePoint i)) := by
  have hh := (FlagLine.map_weights D (semFrameMatrix i) (vec 8 64)).2.1
  rw [sem_frames_point] at hh
  exact hh

/-- Every actual SEM point-six/twelve-live completion maps by two full
invertible tensor automorphisms and one whole-slot permutation into the
canonical40 ordered profile forms, retaining exact live12/own6 support. -/
theorem original_any_SEM_point6_profile40_normalization {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ (f : Fin 28) (a : Fin 12) (i : Fin 40) (e : Fin 12 ↪ Fin r) (ρ : Equiv.Perm (Fin r)),
      semFramePoint f=x ∧
      ((stabilizerMap (semFrameMap D f) a).reindex ρ).eval=tau ∧
      subspaceLive ((stabilizerMap (semFrameMap D f) a).reindex ρ).b (radical tau (vec 8 64))=12 ∧
      ((stabilizerMap (semFrameMap D f) a).reindex ρ).wt2 (vec 8 64)=6 ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap (semFrameMap D f) a).reindex ρ).b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) ∧
      ∀ t h,((stabilizerMap (semFrameMap D f) a).reindex ρ).b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles i t).val+1) h.val := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide +kernel) y hy)
  obtain ⟨f,hf⟩ := sem_frame_cover ⟨x,hb x hx⟩ hx hs
  let E := semFrameMap D f
  have hE : E.eval=tau := semFrameMap_actual D hD f
  have hEl : subspaceLive E.b (radical tau (vec 8 64))=12 := by
    rw [semFrameMap_live,hf]
    exact hl
  have hEk : E.wt2 (canonicalPoint 4)=6 := by
    have he : canonicalPoint 4=vec 8 64 := canonical_point_eq ⟨4,by decide⟩
    rw [he,semFrameMap_own_weight,hf]
    exact hk
  obtain ⟨e,helive,heout⟩ := canonical_live12_selected_embedding E hEl
  obtain ⟨a,i,ρ,hF,hρ,hout,hprof⟩ :=
    original_canonical_profile40_normalization hr E hE e helive heout hEk
  refine ⟨f,a,i,e,ρ,hf,hF,?_,?_,hρ,hout,hprof⟩
  · exact canonical_profiles_live12 _ e (representativeProfiles i) hprof hout
  · exact canonical_representative_own_six _ e i hprof hout

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.sem_frame_cover
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.sem_frames_autOK
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.sem_frames_inverse
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.sem_frames_point
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.semFrameMap_actual
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.semFrameMap_live
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.semFrameMap_own_weight
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_any_SEM_point6_profile40_normalization
'''
def export():
 assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
 assert hashlib.sha256(QUERY.read_bytes()).hexdigest()==QUERY_SHA
 return {'SemFrameNormalization.lean':s}

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
