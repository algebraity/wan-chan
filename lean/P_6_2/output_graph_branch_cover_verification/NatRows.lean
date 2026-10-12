import P_6_2.output_graph_branch_cover_verification.RawDataTypes
import P_6_2.output_graph_branch_cover_verification.DescriptorDataTypes
import P_6_2.output_graph_branch_cover_verification.PackedPrefix
namespace TanukiP62.OutputGraphBranchCover
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure BranchLookup where
  nodeCount : Nat
  spanCount : Nat
  descriptorCount : Nat
  transitionCount : Nat
  node : Nat → RawBranchNode
  spanIndex : Nat → Nat
  stabilizerMask : Nat → Nat
  descriptorRef : Nat → Nat
  transitionRefs : Nat → Array Nat
  weight : Nat → Nat
  descriptor : Nat → RawBranchDescriptor
  transition : Nat → Nat × Nat × Nat
  fixedMask : Nat → Nat

def rowQueries (c : BranchLookup) (n : RawBranchNode) : Array (Nat × Nat) :=
  n.selectedTests.map (fun q => (prefixSpanNat n.packedPrefix n.depth q,c.weight (2^n.depth+q)))

def edgeCheck (c : BranchLookup) (i k : Nat) (edge : Nat × Nat) : Bool :=
  let n:=c.node i
  let m:=c.node edge.2
  let tIndex:=(c.transitionRefs i)[k]!
  let t:=c.transition tIndex
  decide (edge.1<2048) && decide (edge.2 < i) && decide (edge.2<c.nodeCount) &&
    (m.depth==n.depth+1) &&
    (m.packedPrefix==(n.packedPrefix ||| (edge.1 <<< (11*n.depth)))) &&
    decide (tIndex<c.transitionCount) &&
    (t.1==c.spanIndex i) && (t.2.1==edge.1/8) && (t.2.2==c.spanIndex edge.2) &&
    (c.stabilizerMask edge.2==(c.stabilizerMask i &&& c.fixedMask edge.1))

def rowCheck (c : BranchLookup) (i : Nat) : Bool :=
  let n:=c.node i
  let d:=c.descriptor (c.descriptorRef i)
  decide (n.depth<8) && decide (n.packedPrefix<2^(11*n.depth)) &&
    decide (c.spanIndex i<c.spanCount) && decide (c.stabilizerMask i<64) &&
    decide (c.descriptorRef i<c.descriptorCount) &&
    (d.spanIndex==c.spanIndex i) && (d.stabilizerMask==c.stabilizerMask i) &&
    (d.basisBound==c.weight (2^n.depth)) &&
    n.selectedTests.toList.all (fun q => decide (q<2^n.depth)) &&
    (d.queries==rowQueries c n) &&
    (d.childCandidates==n.children.map Prod.fst) &&
    ((c.transitionRefs i).size==n.children.size) &&
    n.children.toList.zipIdx.all (fun edge => edgeCheck c i edge.2 edge.1)

theorem row_basic (c : BranchLookup) (i : Nat) (h : rowCheck c i=true) :
    (c.node i).depth<8 ∧ (c.node i).packedPrefix<2^(11*(c.node i).depth) ∧
    c.spanIndex i<c.spanCount ∧ c.stabilizerMask i<64 ∧
    c.descriptorRef i<c.descriptorCount ∧
    (c.descriptor (c.descriptorRef i)).spanIndex=c.spanIndex i ∧
    (c.descriptor (c.descriptorRef i)).stabilizerMask=c.stabilizerMask i ∧
    (c.descriptor (c.descriptorRef i)).basisBound=c.weight (2^(c.node i).depth) ∧
    (∀ q ∈ (c.node i).selectedTests.toList,q<2^(c.node i).depth) ∧
    (c.descriptor (c.descriptorRef i)).queries=rowQueries c (c.node i) ∧
    (c.descriptor (c.descriptorRef i)).childCandidates=(c.node i).children.map Prod.fst ∧
    (c.transitionRefs i).size=(c.node i).children.size ∧
    ∀ edge ∈ (c.node i).children.toList.zipIdx,edgeCheck c i edge.2 edge.1=true := by
  simpa only [rowCheck,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,List.all_eq_true,and_assoc] using h

theorem edge_basic (c : BranchLookup) (i k : Nat) (edge : Nat × Nat)
    (h : edgeCheck c i k edge=true) :
    edge.1<2048 ∧ edge.2 < i ∧ edge.2<c.nodeCount ∧
    (c.node edge.2).depth=(c.node i).depth+1 ∧
    (c.node edge.2).packedPrefix=((c.node i).packedPrefix ||| (edge.1 <<< (11*(c.node i).depth))) ∧
    (c.transitionRefs i)[k]!<c.transitionCount ∧
    (c.transition ((c.transitionRefs i)[k]!)).1=c.spanIndex i ∧
    (c.transition ((c.transitionRefs i)[k]!)).2.1=edge.1/8 ∧
    (c.transition ((c.transitionRefs i)[k]!)).2.2=c.spanIndex edge.2 ∧
    c.stabilizerMask edge.2=(c.stabilizerMask i &&& c.fixedMask edge.1) := by
  simpa only [edgeCheck,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc] using h

#print axioms row_basic
#print axioms edge_basic
end TanukiP62.OutputGraphBranchCover
