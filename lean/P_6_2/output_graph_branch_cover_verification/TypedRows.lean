import P_6_2.output_graph_branch_cover_verification.NatRows
import P_6_2.output_graph_branch_cover_verification.CacheSteps
import P_6_2.output_graph_branch_cover_verification.PackedExtension
import P_6_2.output_graph_branch_cover_verification.Complete

namespace TanukiP62.OutputGraphBranchCover
open BooleanField DistinctOutputProfile OutputGraphSymmetry BitMasks
noncomputable section
set_option maxHeartbeats 0

def CheckedRows (c : BranchLookup) : Prop := ∀ i : Fin c.nodeCount,rowCheck c i.val=true

def checkedNode (c : BranchLookup) (hc : CheckedRows c) (i : Fin c.nodeCount) : Node where
  depth := ⟨(c.node i.val).depth,(row_basic c i.val (hc i)).1⟩
  images := prefixImages (c.node i.val).packedPrefix
  tests := (c.node i.val).selectedTests.toList.toFinset.image
    (fun q => (⟨q%256,Nat.mod_lt _ (by decide)⟩ : Fin 256))

def caseWeights (c : BranchLookup) : Fin 256 → Nat := fun q => c.weight q.val

def caseValid (c : BranchLookup) (hc : CheckedRows c) (e : MaskSystem)
    (i : Fin c.nodeCount) : Prop :=
  CacheValid e (checkedNode c hc i) (c.spanIndex i.val) (c.stabilizerMask i.val)

structure BranchSemantics (c : BranchLookup) (e : MaskSystem) : Prop where
  actual : ActualMaskSystem e
  descriptors : ∀ i : Nat,i<c.descriptorCount → descriptorCover e (c.descriptor i)=true
  transitions : ∀ t : Nat,t<c.transitionCount → ∀ v : Word,
    v.val/8=(c.transition t).2.1 →
    SpanTransition e (c.transition t).1 (c.transition t).2.2 v
  fixed_meaning : ∀ (v : Word) (g : Fin 6),
    mem (c.fixedMask v.val) g.val ↔ wordAction g v=v

theorem checked_queries_bound (c : BranchLookup) (hc : CheckedRows c) (i : Fin c.nodeCount) :
    QueriesBound (checkedNode c hc i) (c.node i.val).packedPrefix (caseWeights c)
      (c.descriptor (c.descriptorRef i.val)) := by
  obtain ⟨hd,_,_,_,_,_,_,_,htest,hqueries,_,_,_⟩ := row_basic c i.val (hc i)
  intro t ht
  rw [hqueries,rowQueries,Array.toList_map] at ht
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ht
  have hlo := htest q hq
  have hpow : 2^(c.node i.val).depth≤256 := by
    change 2^(c.node i.val).depth≤2^8
    exact Nat.pow_le_pow_right (by decide) hd.le
  have hq256 : q<256 := hlo.trans_le hpow
  let qword : Fin 256 := ⟨q%256,Nat.mod_lt _ (by decide)⟩
  have hval : qword.val=q := Nat.mod_eq_of_lt hq256
  have hlow : Low (checkedNode c hc i).depth qword := by
    change qword.val<2^(c.node i.val).depth
    rw [hval]
    exact hlo
  refine ⟨qword,hlow,?_,?_,?_⟩
  · exact Finset.mem_image.mpr ⟨q,List.mem_toFinset.mpr hq,rfl⟩
  · change prefixSpanNat _ _ q=prefixSpanNat _ _ qword.val
    rw [hval]
    rfl
  · change c.weight (2^(c.node i.val).depth+q)=c.weight (2^(c.node i.val).depth+qword.val)
    rw [hval]

private theorem child_has_index {α : Type*} (xs : List α) (a : α) (ha : a ∈ xs) :
    ∃ k : Nat,(a,k) ∈ xs.zipIdx := by
  obtain ⟨k,hk,he⟩ := List.mem_iff_getElem.mp ha
  refine ⟨k,List.mk_mem_zipIdx_iff_getElem?.mpr ?_⟩
  exact List.getElem?_eq_some_iff.mpr ⟨hk,he⟩

/-- Every accepted Nat row gives the exact typed conditional local cover.
Only the parent's carried cache meanings are used; the checked edge supplies
and propagates the child meanings. -/
theorem checked_rows_conditional_cover (c : BranchLookup) (hc : CheckedRows c)
    (e : MaskSystem) (he : BranchSemantics c e) :
    ConditionalLocalCover (checkedNode c hc) lower (caseWeights c) (caseValid c hc e) := by
  intro i hvalid v hv
  obtain ⟨hd,hp,_,_,hdref,hdspan,hdstab,hdbasis,_,_,hdchildren,_,hedges⟩ :=
    row_basic c i.val (hc i)
  let d := c.descriptor (c.descriptorRef i.val)
  let vw := encode v
  have hvs : Survives lower (caseWeights c) (checkedNode c hc i) (decode vw) := by
    rw [OutputGraphSymmetry.decode_encode]
    exact hv
  have hdvalid : CacheValid e (checkedNode c hc i) d.spanIndex d.stabilizerMask := by
    rw [show d.spanIndex=c.spanIndex i.val from hdspan,
      show d.stabilizerMask=c.stabilizerMask i.val from hdstab]
    exact hvalid
  have hdb : d.basisBound=caseWeights c (unitWord (checkedNode c hc i).depth) := hdbasis
  have hcandidate := checked_descriptor_covers_typed e he.actual (checkedNode c hc i)
    (c.node i.val).packedPrefix (caseWeights c) d rfl hdb hdvalid
    (checked_queries_bound c hc i) (he.descriptors _ hdref) vw hvs
  change vw.val ∈ (c.descriptor (c.descriptorRef i.val)).childCandidates.toList at hcandidate
  rw [hdchildren,Array.toList_map] at hcandidate
  obtain ⟨edge,hedge,hvalue⟩ := List.mem_map.mp hcandidate
  obtain ⟨k,hk⟩ := child_has_index _ edge hedge
  have hecheck := hedges (edge,k) hk
  obtain ⟨hvc,hbefore,hjcount,hdepth,hpacked,htcount,htparent,htcandidate,htchild,hstab⟩ :=
    edge_basic c i.val k edge hecheck
  let j : Fin c.nodeCount := ⟨edge.2,hjcount⟩
  let ev : Word := ⟨edge.1,hvc⟩
  have hev : ev=vw := Fin.ext hvalue
  have binding : ChildBinding (checkedNode c hc i) (checkedNode c hc j) (decode ev) :=
    packed_extension _ _ (c.node i.val).packedPrefix (c.node j.val).packedPrefix ev hp rfl rfl hpacked hdepth
  have hspan : SpanTransition e (c.spanIndex i.val) (c.spanIndex j.val) ev := by
    rw [← htparent,← htchild]
    apply he.transitions _ htcount ev
    exact htcandidate.symm
  have hvj : caseValid c hc e j := cache_valid_extension e _ _ ev binding _ _ _ _ _
    hvalid hspan hstab (he.fixed_meaning ev)
  refine ⟨j,hbefore,?_,hvj⟩
  rw [hev,OutputGraphSymmetry.decode_encode] at binding
  exact binding

/-- Checked finite case data and a checked depth-zero cache root exclude the
actual saved-color embedding predicate. This theorem accepts no native flag. -/
theorem checked_case_no_embedding (c : BranchLookup) (hc : CheckedRows c)
    (e : MaskSystem) (he : BranchSemantics c e) (root : Fin c.nodeCount)
    (hr : (c.node root.val).depth=0) (hs : e.spans (c.spanIndex root.val)=1)
    (hst : c.stabilizerMask root.val=63) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights c) F := by
  apply no_necessary_embedding (checkedNode c hc) (caseWeights c) (caseValid c hc e)
    (checked_rows_conditional_cover c hc e he) root
  · exact cache_valid_root e _ hr _ _ hs hst
  · exact hr

#print axioms checked_queries_bound
#print axioms checked_rows_conditional_cover
#print axioms checked_case_no_embedding
end
end TanukiP62.OutputGraphBranchCover
