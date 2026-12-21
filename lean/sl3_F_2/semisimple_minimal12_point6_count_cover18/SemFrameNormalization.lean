import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalSelection

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

def semFramePoint : Fin 28 → ℕ := ![63,64,66,72,74,80,92,96,99,112,128,129,130,131,132,142,144,148,177,192,193,196,200,203,204,224,225,244]

def semFrameImages : Fin 28 → List ℕ := ![[69,79,168,188,171,117,63,203],[1,2,4,8,16,32,64,128],[1,2,12,8,210,33,66,130],[3,2,4,8,20,168,72,128],[3,2,12,8,222,171,74,130],[4,12,33,210,32,16,80,192],[4,12,171,222,168,20,92,200],[1,3,20,168,16,32,96,128],[1,3,188,168,243,33,99,131],[20,16,33,32,243,188,112,144],[8,2,32,1,16,4,128,64],[10,2,32,1,48,69,129,64],[8,2,33,1,210,12,130,66],[10,2,33,1,243,79,131,66],[8,4,48,16,69,10,132,196],[8,10,117,69,222,12,142,74],[12,4,32,16,33,210,144,192],[12,4,48,16,117,222,148,196],[32,33,79,243,69,48,177,193],[2,1,16,32,4,8,192,128],[2,1,48,32,69,10,193,129],[10,8,16,4,48,69,196,64],[2,3,20,168,4,8,200,128],[2,3,117,171,69,10,203,129],[10,8,20,4,188,79,204,72],[3,1,16,32,20,168,224,128],[3,1,48,32,117,171,225,129],[16,20,79,188,69,48,244,132]]

def semFrameInverseImages : Fin 28 → List ℕ := ![[188,168,222,171,210,243,99,92],[1,2,4,8,16,32,64,128],[1,2,12,8,210,33,66,130],[3,2,4,8,20,168,72,128],[3,2,12,8,222,171,74,130],[20,168,1,3,32,16,96,224],[188,168,1,3,33,243,99,224],[1,3,20,168,16,32,96,128],[1,3,222,171,210,33,99,130],[12,222,3,171,2,8,74,130],[8,2,32,1,16,4,128,64],[8,2,168,3,20,4,128,72],[8,2,33,1,210,12,130,66],[8,2,171,3,222,12,130,74],[210,33,2,1,8,12,192,66],[171,3,33,1,210,222,130,99],[20,168,2,3,8,4,200,72],[222,171,2,3,8,12,200,74],[3,168,243,188,33,1,224,99],[2,1,16,32,4,8,192,128],[2,1,210,33,12,8,192,130],[168,3,8,2,4,20,128,200],[3,1,16,32,20,168,224,128],[3,1,243,33,188,168,224,131],[171,3,8,2,12,222,130,200],[2,3,20,168,4,8,200,128],[2,3,222,171,12,8,200,130],[243,188,3,168,1,33,224,131]]

def semFrameMatrix (i : Fin 28) : Matrix (Fin 8) (Fin 8) F2 := autMat (semFrameImages i)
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
