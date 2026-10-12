import P_6_2.output_graph_branch_cover_verification.PayloadRows

namespace TanukiP62.OutputGraphBranchCover.RecursiveSpanEvaluator
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def spanCore : Nat → Nat → Nat → Nat
  | _, 0, _ => 0
  | p, d+1, q =>
      (if Nat.testBit q 0=true then p%2048 else 0) ^^^ spanCore (p >>> 11) d (q >>> 1)

def spanEarly : Nat → Nat → Nat → Nat
  | _, 0, _ => 0
  | p, d+1, q =>
      if q=0 then 0 else
        (if Nat.testBit q 0=true then p%2048 else 0) ^^^ spanEarly (p >>> 11) d (q >>> 1)

def prefixSpanFast (p d q : Nat) : Nat := spanEarly p (min d 8) q

theorem span_core_zero (p d : Nat) : spanCore p d 0=0 := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih => simp [spanCore, ih]

theorem early_eq_core (p d q : Nat) : spanEarly p d q=spanCore p d q := by
  induction d generalizing p q with
  | zero => rfl
  | succ d ih =>
      by_cases hq : q=0
      · subst q
        simp [spanEarly, span_core_zero]
      · simp only [spanEarly, ite_eq_right hq, spanCore, ih]

theorem prefix_span_cap (p d q : Nat) :
    prefixSpanNat p d q=prefixSpanNat p (min d 8) q := by
  unfold prefixSpanNat
  congr 1
  apply congrArg List.ofFn
  funext i
  have h : i.val<d ↔ i.val<min d 8 := by
    have := i.isLt
    omega
  simp only [←h]

theorem core_bounded (p n q : Nat) (hn : n≤8) :
    spanCore p n q=prefixSpanNat p n q := by
  interval_cases n <;>
    simp [prefixSpanNat, spanCore, List.ofFn_succ, prefixImageNat,
      ←Nat.shiftRight_add, Nat.xor_assoc]

theorem prefix_span_fast_eq (p d q : Nat) :
    prefixSpanFast p d q=prefixSpanNat p d q := by
  rw [prefixSpanFast, early_eq_core]
  exact (core_bounded p (min d 8) q (Nat.min_le_right d 8)).trans
    (prefix_span_cap p d q).symm

def fastQueries (c : BranchLookup) (n : RawBranchNode) : Array (Nat × Nat) :=
  n.selectedTests.map (fun q => (prefixSpanFast n.packedPrefix n.depth q,c.weight (2^n.depth+q)))

theorem fast_queries_eq (c : BranchLookup) (n : RawBranchNode) :
    fastQueries c n=rowQueries c n := by
  simp only [fastQueries, rowQueries, prefix_span_fast_eq]

def fastPayloadRowCheck (c : BranchLookup) (i : Nat) (r : RawCachedBranchRow) : Bool :=
  let n:=r.node
  let d:=c.descriptor r.descriptorRef
  decide (n.depth<8) && decide (n.packedPrefix<2^(11*n.depth)) &&
    decide (r.spanIndex<c.spanCount) && decide (r.stabilizerMask<64) &&
    decide (r.descriptorRef<c.descriptorCount) &&
    (d.spanIndex==r.spanIndex) && (d.stabilizerMask==r.stabilizerMask) &&
    (d.basisBound==c.weight (2^n.depth)) &&
    n.selectedTests.toList.all (fun q => decide (q<2^n.depth)) &&
    (d.queries==fastQueries c n) &&
    (d.childCandidates==n.children.map Prod.fst) &&
    (r.transitionRefs.size==n.children.size) &&
    n.children.toList.zipIdx.all (fun edge => PayloadRows.payloadEdgeCheck c i edge.2 r edge.1)

theorem fast_payload_eq (c : BranchLookup) (i : Nat) (r : RawCachedBranchRow) :
    fastPayloadRowCheck c i r=PayloadRows.payloadRowCheck c i r := by
  simp only [fastPayloadRowCheck, PayloadRows.payloadRowCheck, fast_queries_eq]

def fastBlockCheck (c : BranchLookup) (start : Nat) (a : Array RawCachedBranchRow) : Bool :=
  a.toList.zipIdx.all (fun t => fastPayloadRowCheck c (start+t.2) t.1)

theorem fast_block_eq (c : BranchLookup) (start : Nat) (a : Array RawCachedBranchRow) :
    fastBlockCheck c start a=PayloadRows.blockCheck c start a := by
  simp only [fastBlockCheck, PayloadRows.blockCheck, fast_payload_eq]

theorem original_block_of_fast (c : BranchLookup) (start : Nat)
    (a : Array RawCachedBranchRow) (h : fastBlockCheck c start a=true) :
    PayloadRows.blockCheck c start a=true := by
  rw [←fast_block_eq]
  exact h

#print axioms span_core_zero
#print axioms early_eq_core
#print axioms prefix_span_cap
#print axioms core_bounded
#print axioms prefix_span_fast_eq
#print axioms fast_queries_eq
#print axioms fast_payload_eq
#print axioms fast_block_eq
#print axioms original_block_of_fast
end TanukiP62.OutputGraphBranchCover.RecursiveSpanEvaluator
