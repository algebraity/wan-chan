import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
root=ROOT
DATA=ROOT/'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
DATA_SHA='959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7'
import hashlib
assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
d=json.loads((root/'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json').read_text())
rec=d['all35_actual_pencil_records']; codes=[sum(b for i,b in enumerate(d['W_basis']) if z>>i&1) for z in range(16)]
term=lambda qs: '+'.join('n '+str(q-1) for q in qs)
odd=term(q for q in range(1,16) if q&4);even=term(q for q in range(1,16) if not q&4)
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfilePencils
import sl3_F_2.semisimple_minimal12_point6_count_cover18.NatBounds
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CanonicalTarget
import Sl3Rank.Floor8

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
open Sl3Rank.Sem12CountCover
set_option maxHeartbeats 30000000
set_option maxRecDepth 200000

def canonicalPoint (z : ℕ) : Fin 8 → F2 :=
  ∑ h : Fin 4,vec 4 z h • Sem12SlotMinors.canonicalW h

def canonicalPointCode (z : ℕ) : ℕ := '''+str(codes).replace(' ','')+'''.getD z 0

theorem canonical_point_eq : ∀ z : Fin 16,
    canonicalPoint z.val=vec 8 (canonicalPointCode z.val) := by decide +kernel

'''
for i,r in enumerate(rec):
 v,w=r['local_points'][:2];a,b=r['physical_points'][:2];k=r['lower'];wi=r['witness']
 s+=f'''theorem pencil_lower_{i:02d} :
    {k}≤tau.rrank ⊤ (plane (canonicalPoint {v}) (canonicalPoint {w})) ⊤ := by
  rw [tau_isSymm.rrank_eq_12,canonical_point_eq ⟨{v},by decide⟩,
    canonical_point_eq ⟨{w},by decide⟩]
  have hh := rlow_le {a} {b} {wi}
  have he : rlow {a} {b} {wi}={k} := by decide +kernel
  simpa only [he,canonicalPointCode,List.getD_cons_zero,List.getD_cons_succ] using hh

'''
s+='theorem canonical_pencil_lowers :\n  '+' ∧\n  '.join(f"{r['lower']}≤tau.rrank ⊤ (plane (canonicalPoint {r['local_points'][0]}) (canonicalPoint {r['local_points'][1]})) ⊤" for r in rec)+' :=\n  ⟨'+','.join(f'pencil_lower_{i:02d}' for i in range(35))+'⟩\n\n'
s+=f'''theorem canonical_own_count (n : Fin 15 → ℕ) : countWeight n 4={odd} := by
  have hs : typeSet 4={{{','.join(str(q-1) for q in range(1,16) if q&4)}}} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem canonical_count_total (n : Fin 15 → ℕ) :
    (∑ j,n j)=({odd})+({even}) := by
  norm_num [Fin.sum_univ_succ]
  omega

'''
for i,r in enumerate(rec):
 v,w=r['local_points'][:2];tri=r['zero_covectors']
 s+=f'''theorem canonical_zero_count_{i:02d} (n : Fin 15 → ℕ) :
    zeroCount n {v} {w}={term(tri)} := by
  have hs : zeroTypeSet {v} {w}={{{','.join(str(q-1) for q in tri)}}} := by decide +kernel
  rw [zeroCount,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

'''
s+='''/-- All35 actual canonical pencil bounds apply to the same original selected
middle factors, giving precisely the finite count predicate used downstream. -/
theorem original_canonical_pencil_counts {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : D.wt2 (canonicalPoint 4)=6) :
    PencilCounts (multiplicity q) := by
  have ho := original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    4 (canonicalPoint 4) rfl
  rw [hown,canonical_own_count] at ho
  have ht := total_multiplicity q
  rw [canonical_count_total] at ht
  have he : '''+even.replace('n ','multiplicity q ')+'''=6 := by omega
'''
for i,r in enumerate(rec):
 v,w=r['local_points'][:2];k=r['lower']
 s+=f'''  have h{i} := original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout
    {v} {w} {k} (canonicalPoint {v}) (canonicalPoint {w}) rfl rfl
    (by rw [hD]; exact pencil_lower_{i:02d})
  rw [canonical_zero_count_{i:02d}] at h{i}
'''
s+='  exact ⟨ho.symm,he,'+','.join('h'+str(i) for i in range(35))+'⟩\n\n'
s+='''end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_point_eq
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_pencil_lowers
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_own_count
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_count_total
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_pencil_counts
'''
def export():
 assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
 return {'CanonicalPencils.lean':s}

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
