import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
root=ROOT
DATA=ROOT/'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
DATA_SHA='959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7'
import hashlib
assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
d=json.loads(DATA.read_text())
codes=[sum(b for i,b in enumerate(d['W_basis']) if z>>i&1)for z in range(16)]
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalPencils

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
open Sl3Rank.Sem12CountCover
set_option maxHeartbeats 10000000
set_option maxRecDepth 200000

'''
for i,k in enumerate(d['point_floors15']):
 v=i+1;z=codes[v]
 s+=f'''theorem point_lower_{i:02d} :
    {k}≤(tau.contract1 (canonicalPoint {v})).rank := by
  rw [canonical_point_eq ⟨{v},by decide⟩]
  change {k}≤(tau.contract1 (vec 8 {z})).rank
'''
 if k==4:s+=f'  exact rank_contract_ge_four (vec 8 {z}) (by decide +kernel)\n\n'
 else:s+=f'  exact rank_contract_ge_six {z} (by decide) (by decide) (by decide +kernel)\n\n'
 qs=[q for q in range(1,16)if(q&v).bit_count()%2]
 s+=f'''theorem canonical_weight_{i:02d} (n : Fin 15 → ℕ) :
    countWeight n {v}={'+'.join('n '+str(q-1)for q in qs)} := by
  have hs : typeSet {v}={{{','.join(str(q-1)for q in qs)}}} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

'''
s+='''theorem original_canonical_point_floor {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (z k : ℕ) (hk : k≤(tau.contract1 (canonicalPoint z)).rank) :
    k≤countWeight (multiplicity q) z := by
  have hh := D.rank_contract2_le_wt2 (canonicalPoint z)
  rw [hD,Tensor3.contract2,tau_isSymm.swap12_eq] at hh
  rw [original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    z (canonicalPoint z) rfl] at hh
  exact hk.trans hh

/-- Actual matrix point floors and all35 actual intrinsic pencils supply
all52 finite constraints for the same original twelve-factor histogram. -/
theorem original_canonical_necessary_counts {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : D.wt2 (canonicalPoint 4)=6) :
    NecessaryCounts (multiplicity q) := by
  obtain ⟨h0,h1,'''+','.join(f'h{i}'for i in range(17,52))+'''⟩ :=
    original_canonical_pencil_counts D hD e q hq hout hown
'''
for i,k in enumerate(d['point_floors15']):
 s+=f'''  have h{i+2} := original_canonical_point_floor D hD e q hq hout {i+1} {k} point_lower_{i:02d}
  rw [canonical_weight_{i:02d}] at h{i+2}
'''
s+='  exact ⟨'+','.join(f'h{i}'for i in range(52))+'⟩\n\nend Sl3Rank.Sl3.Sem12ProfileCounts\n'
s+='#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_point_floor\n#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_necessary_counts\n'
def export():
 assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
 return {'CanonicalPoints.lean':s}

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
