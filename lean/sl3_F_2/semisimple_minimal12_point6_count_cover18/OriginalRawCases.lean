import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalLayout

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

/-- The literal raw case concerns the full original selected factors. Its
middle profiles determine only restrictions to W; all full middle lifts remain.
The two five-space choices are separate and oppositely coupled on the remainder. -/
def CanonicalOriginalRawCase {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (i : Fin 40) (a c : Fin 27) : Prop :=
  (∀ t h,D.b (e t) ⬝ᵥ canonicalW h=bitF (canonicalProfile i t) h.val) ∧
  (∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ canonicalW h=0) ∧
  (∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 5 =>
    vec 8 (canonicalLayoutLeft i a c t j))) ∧
  (∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 5 =>
    vec 8 (canonicalLayoutRight i a c t j))) ∧
  (∀ t,D.a (e t)≠0 ∧ D.b (e t)≠0 ∧ D.c (e t)≠0) ∧
  ∀ h j k,∑ t,vec 4 (canonicalProfile i t) h*(D.a (e t) j*D.c (e t) k)=
    literalTarget256 canonicalTargetCode h j k

/-- Every raw actual case supplies one unchanged original300 product vector,
with all256 packed source equations and the full-coordinate expansions. -/
theorem CanonicalOriginalRawCase.original_products {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (i : Fin 40) (a c : Fin 27) (hc : CanonicalOriginalRawCase D e i a c) :
    ∃ u v : Fin 12 → Fin 5 → F2,
      (∀ t,∑ j,u t j • vec 8 (canonicalLayoutLeft i a c t j)=D.a (e t)) ∧
      (∀ t,∑ j,v t j • vec 8 (canonicalLayoutRight i a c t j)=D.c (e t)) ∧
      BinaryMinor.SourceHolds (originalProducts u v)
        (packedSourceRows (canonicalProfile i) (canonicalLayoutLeft i a c) (canonicalLayoutRight i a c))
        (packedSourceRhs canonicalTargetCode) := by
  classical
  choose u hu using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hc.2.2.1 t)
  choose v hv using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hc.2.2.2.1 t)
  refine ⟨u,v,hu,hv,?_⟩
  exact original_full_factors_source_holds (fun t => vec 4 (canonicalProfile i t))
    (fun t => D.a (e t)) (fun t => D.c (e t)) (literalTarget256 canonicalTargetCode)
    hc.2.2.2.2.2 (fun t j => vec 8 (canonicalLayoutLeft i a c t j))
    (fun t j => vec 8 (canonicalLayoutRight i a c t j)) u v hu hv
    (packedSourceRows (canonicalProfile i) (canonicalLayoutLeft i a c) (canonicalLayoutRight i a c))
    (packedSourceRhs canonicalTargetCode)
    (packed_full_rows_good (canonicalProfile i) (canonicalLayoutLeft i a c)
      (canonicalLayoutRight i a c) canonicalTargetCode)

/-- All actual SEM own-six/live-twelve completions are covered by40×27×27
literal raw cases, obtained using full invertible tensor maps and one whole
original-slot permutation. The finite obstruction and pair-orbit reduction are
separate obligations. -/
theorem original_any_SEM_point6_raw29160_cover {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ (f : Fin 28) (s : Fin 12) (i : Fin 40) (e : Fin 12 ↪ Fin r)
      (ρ : Equiv.Perm (Fin r)) (a c : Fin 27),
      semFramePoint f=x ∧
      ((stabilizerMap (semFrameMap D f) s).reindex ρ).eval=tau ∧
      subspaceLive ((stabilizerMap (semFrameMap D f) s).reindex ρ).b (radical tau (vec 8 64))=12 ∧
      ((stabilizerMap (semFrameMap D f) s).reindex ρ).wt2 (vec 8 64)=6 ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      CanonicalOriginalRawCase ((stabilizerMap (semFrameMap D f) s).reindex ρ) e i a c := by
  obtain ⟨f,s,i,e,ρ,hf,hE,hlE,hkE,hρ,hout,hq⟩ :=
    original_any_SEM_point6_profile40_normalization hr D hD x hx hs hl hk
  let E := (stabilizerMap (semFrameMap D f) s).reindex ρ
  obtain ⟨a,c,hA,hC,hn⟩ := canonical_original_factor_domains hr E hE e i hq hout
  have hT := canonical_original_coefficient_equations E hE e i hq hout
  rw [canonical_target_eq] at hT
  exact ⟨f,s,i,e,ρ,a,c,hf,hE,hlE,hkE,hρ,hq,hout,hA,hC,hn,hT⟩

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.CanonicalOriginalRawCase.original_products
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_any_SEM_point6_raw29160_cover
