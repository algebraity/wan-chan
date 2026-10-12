import P_6_2.output_graph_branch_cover_verification.NatRows
import P_6_2.output_graph_branch_cover_verification.CachedRowDataTypes
namespace TanukiP62.OutputGraphBranchCover.PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure ParentBinding (c : BranchLookup) (i : Nat) (r : RawCachedBranchRow) : Prop where
  node : c.node i=r.node
  span : c.spanIndex i=r.spanIndex
  stabilizer : c.stabilizerMask i=r.stabilizerMask
  descriptor : c.descriptorRef i=r.descriptorRef
  transitions : c.transitionRefs i=r.transitionRefs

def payloadEdgeCheck (c : BranchLookup) (i k : Nat) (r : RawCachedBranchRow)
    (edge : Nat × Nat) : Bool :=
  let n:=r.node
  let m:=c.node edge.2
  let tIndex:=r.transitionRefs[k]!
  let t:=c.transition tIndex
  decide (edge.1<2048) && decide (edge.2 < i) && decide (edge.2<c.nodeCount) &&
    (m.depth==n.depth+1) &&
    (m.packedPrefix==(n.packedPrefix ||| (edge.1 <<< (11*n.depth)))) &&
    decide (tIndex<c.transitionCount) &&
    (t.1==r.spanIndex) && (t.2.1==edge.1/8) && (t.2.2==c.spanIndex edge.2) &&
    (c.stabilizerMask edge.2==(r.stabilizerMask &&& c.fixedMask edge.1))

def payloadRowCheck (c : BranchLookup) (i : Nat) (r : RawCachedBranchRow) : Bool :=
  let n:=r.node
  let d:=c.descriptor r.descriptorRef
  decide (n.depth<8) && decide (n.packedPrefix<2^(11*n.depth)) &&
    decide (r.spanIndex<c.spanCount) && decide (r.stabilizerMask<64) &&
    decide (r.descriptorRef<c.descriptorCount) &&
    (d.spanIndex==r.spanIndex) && (d.stabilizerMask==r.stabilizerMask) &&
    (d.basisBound==c.weight (2^n.depth)) &&
    n.selectedTests.toList.all (fun q => decide (q<2^n.depth)) &&
    (d.queries==rowQueries c n) &&
    (d.childCandidates==n.children.map Prod.fst) &&
    (r.transitionRefs.size==n.children.size) &&
    n.children.toList.zipIdx.all (fun edge => payloadEdgeCheck c i edge.2 r edge.1)

theorem payload_edge_eq (c : BranchLookup) (i k : Nat) (r : RawCachedBranchRow)
    (h : ParentBinding c i r) (edge : Nat × Nat) :
    edgeCheck c i k edge=payloadEdgeCheck c i k r edge := by
  simp only [edgeCheck,payloadEdgeCheck,h.node,h.span,h.stabilizer,h.transitions]

theorem payload_row_eq (c : BranchLookup) (i : Nat) (r : RawCachedBranchRow)
    (h : ParentBinding c i r) : rowCheck c i=payloadRowCheck c i r := by
  simp only [rowCheck,payloadRowCheck,h.node,h.span,h.stabilizer,h.descriptor,h.transitions,
    payload_edge_eq c i _ r h]

def blockCheck (c : BranchLookup) (start : Nat) (a : Array RawCachedBranchRow) : Bool :=
  a.toList.zipIdx.all (fun t => payloadRowCheck c (start+t.2) t.1)

theorem checked_block_payload (c : BranchLookup) (start : Nat) (a : Array RawCachedBranchRow)
    (h : blockCheck c start a=true) (k : Nat) (hk : k<a.size) :
    payloadRowCheck c (start+k) a[k]=true := by
  have hm : (a[k],k) ∈ a.toList.zipIdx := by
    apply List.mk_mem_zipIdx_iff_getElem?.mpr
    apply List.getElem?_eq_some_iff.mpr
    exact ⟨by simpa using hk,by simp⟩
  exact (List.all_eq_true.mp h) _ hm

theorem checked_block_rows (c : BranchLookup) (start : Nat) (a : Array RawCachedBranchRow)
    (h : blockCheck c start a=true)
    (hb : ∀ k : Nat,∀ hk : k<a.size,ParentBinding c (start+k) a[k])
    (k : Nat) (hk : k<a.size) : rowCheck c (start+k)=true := by
  rw [payload_row_eq _ _ _ (hb k hk)]
  exact checked_block_payload c start a h k hk

def getRowFromBlocks (blocks : Nat → Array RawCachedBranchRow) (i : Nat) : RawCachedBranchRow :=
  (blocks (i/64)).getD (i%64) default

theorem get_row_block (blocks : Nat → Array RawCachedBranchRow) (b k : Nat)
    (hk64 : k<64) (hk : k<(blocks b).size) :
    getRowFromBlocks blocks (64*b+k)=(blocks b)[k] := by
  have hd : (64*b+k)/64=b := by omega
  have hm : (64*b+k)%64=k := by omega
  simp only [getRowFromBlocks,hd,hm]
  exact (Array.getElem_eq_getD (h:=hk) default).symm

theorem all_rows_of_blocks (c : BranchLookup) (blocks : Nat → Array RawCachedBranchRow)
    (hb : ∀ b : Nat,b<(c.nodeCount+63)/64 → blockCheck c (64*b) (blocks b)=true)
    (hs : ∀ i : Nat,i<c.nodeCount → i%64<(blocks (i/64)).size)
    (hp : ∀ i : Nat,ParentBinding c i (getRowFromBlocks blocks i))
    (i : Nat) (hi : i<c.nodeCount) : rowCheck c i=true := by
  have hk64 : i%64<64 := Nat.mod_lt _ (by decide)
  have hbi : i/64<(c.nodeCount+63)/64 := by omega
  have he : 64*(i/64)+i%64=i := by omega
  have hh := checked_block_payload c (64*(i/64)) (blocks (i/64))
    (hb (i/64) hbi) (i%64) (hs i hi)
  rw [←get_row_block blocks (i/64) (i%64) hk64 (hs i hi),he] at hh
  rw [payload_row_eq c i _ (hp i)]
  exact hh

def blockSizesCheck (count : Nat) (blocks : Nat → Array RawCachedBranchRow) : Bool :=
  (List.range ((count+63)/64)).all (fun b =>
    (blocks b).size==min 64 (count-64*b))

theorem checked_block_sizes (count : Nat) (blocks : Nat → Array RawCachedBranchRow)
    (h : blockSizesCheck count blocks=true) (i : Nat) (hi : i<count) :
    i%64<(blocks (i/64)).size := by
  have hb : i/64<(count+63)/64 := by omega
  have he := (List.all_eq_true.mp h) (i/64) (List.mem_range.mpr hb)
  have hs : (blocks (i/64)).size=min 64 (count-64*(i/64)) := beq_iff_eq.mp he
  rw [hs]
  omega

#print axioms payload_edge_eq
#print axioms payload_row_eq
#print axioms checked_block_payload
#print axioms checked_block_rows
#print axioms get_row_block
#print axioms all_rows_of_blocks
#print axioms checked_block_sizes
end TanukiP62.OutputGraphBranchCover.PayloadRows
