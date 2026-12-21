from pathlib import Path
import argparse,hashlib,json
ROOT=Path(__file__).resolve().parents[2]
root=ROOT
QUERY=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json'
QUERY_SHA='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
assert hashlib.sha256(QUERY.read_bytes()).hexdigest()==QUERY_SHA
q=json.loads(QUERY.read_text())
pairs=q['coupled_line_opposite_span_choices27'];ix={(r['line_W4'],r['y']):i for i,r in enumerate(pairs)}
def lin(bs,x):
 y=0
 for i,b in enumerate(bs):
  if x>>i&1:y^=b
 return y
def cov(bs,x):return sum(((b&x).bit_count()%2)<<i for i,b in enumerate(bs))
act=[[ix[s['W_covector_action'][p['line_W4']],lin(s['inverse_images'],p['y'])]for p in pairs]for s in q['actual_stabilizers12']]
U=[q['AnnW_basis']+[lin(q['W_basis'],p['line_W4'])]for p in pairs];ds={r['y']:r['basis']for r in q['exact_remainder_spans9']};V=[ds[p['y']]for p in pairs]
def coefs(bases):
 return [[[next(u for u in range(32)if lin(bases[act[s][p]],u)==cov(q['actual_stabilizers12'][s]['images'],b))for b in bases[p]]for p in range(27)]for s in range(12)]
vec=lambda xs:'!['+','.join(map(str,xs))+']'
arr=lambda xs:vec(arr(x)if isinstance(x,list)else x for x in xs)
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.OriginalRawCases

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 100000000
set_option maxRecDepth 200000

'''
s+='def pairAction : Fin 12 → Fin 27 → Fin 27 := '+arr(act)+'\n\n'
s+='def activeBasisImageCoordinates : Fin 12 → Fin 27 → Fin 5 → ℕ := '+arr(coefs(U))+'\n\n'
s+='def remainderBasisImageCoordinates : Fin 12 → Fin 27 → Fin 5 → ℕ := '+arr(coefs(V))+'\n\n'
s+='''theorem pair_active_basis_images : ∀ s : Fin 12,∀ p : Fin 27,∀ j : Fin 5,
    stabilizerMatrix s*ᵥ vec 8 (canonicalActiveBasis p j)=
      ∑ k : Fin 5,vec 5 (activeBasisImageCoordinates s p j) k •
        vec 8 (canonicalActiveBasis (pairAction s p) k) := by decide +kernel

theorem pair_remainder_basis_images : ∀ s : Fin 12,∀ p : Fin 27,∀ j : Fin 5,
    stabilizerMatrix s*ᵥ vec 8 (canonicalRemainderBasis p j)=
      ∑ k : Fin 5,vec 5 (remainderBasisImageCoordinates s p j) k •
        vec 8 (canonicalRemainderBasis (pairAction s p) k) := by decide +kernel

theorem pair_action_own_bit : ∀ s : Fin 12,∀ q : Fin 15,
    bitF ((profileAction s q).val+1) 2=bitF (q.val+1) 2 := by decide +kernel

theorem mulVec_mem_span_of_basis_images (M : Matrix (Fin 8) (Fin 8) F2)
    (U V : Fin 5 → Fin 8 → F2)
    (h : ∀ j,M*ᵥ U j∈Submodule.span F2 (Set.range V))
    (v : Fin 8 → F2) (hv : v∈Submodule.span F2 (Set.range U)) :
    M*ᵥ v∈Submodule.span F2 (Set.range V) := by
  classical
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun F2).1 hv
  change M.mulVecLin v∈_
  rw [← hc,map_sum]
  apply Submodule.sum_mem
  intro j hj
  rw [map_smul]
  exact Submodule.smul_mem _ _ (h j)

theorem stabilizer_active_domain_image (s : Fin 12) (p : Fin 27)
    (v : Fin 8 → F2) (hv : v∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 (canonicalActiveBasis p j))) :
    stabilizerMatrix s*ᵥ v∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 (canonicalActiveBasis (pairAction s p) j)) := by
  apply mulVec_mem_span_of_basis_images _ _ _ _ v hv
  intro j
  rw [pair_active_basis_images]
  exact Submodule.sum_mem _ (fun k hk => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k,rfl⟩))

theorem stabilizer_remainder_domain_image (s : Fin 12) (p : Fin 27)
    (v : Fin 8 → F2) (hv : v∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 (canonicalRemainderBasis p j))) :
    stabilizerMatrix s*ᵥ v∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 (canonicalRemainderBasis (pairAction s p) j)) := by
  apply mulVec_mem_span_of_basis_images _ _ _ _ v hv
  intro j
  rw [pair_remainder_basis_images]
  exact Submodule.sum_mem _ (fun k hk => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k,rfl⟩))

theorem stabilizer_full_factor_nonzero (s : Fin 12) (v : Fin 8 → F2) (hv : v≠0) :
    stabilizerMatrix s*ᵥ v≠0 := by
  intro h
  apply hv
  have hh := congrArg (fun w => stabilizerInverseMatrix s*ᵥ w) h
  simpa only [mulVec_mulVec,(stabilizers_inverse s).2,one_mulVec,mulVec_zero] using hh

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pair_active_basis_images
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pair_remainder_basis_images
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pair_action_own_bit
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.mulVec_mem_span_of_basis_images
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizer_active_domain_image
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizer_remainder_domain_image
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.stabilizer_full_factor_nonzero
'''
def export():return {'PairGeometry.lean':s}
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
