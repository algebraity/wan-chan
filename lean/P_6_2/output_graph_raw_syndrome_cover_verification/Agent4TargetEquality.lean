import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.RawSyndromeCover.TargetLookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def blockEqualityCheck (fast : Nat → Nat) (base : Nat) (a : Array Nat) : Bool :=
  a.toList.zipIdx.all (fun t => fast (base+t.2)==t.1)

theorem checked_block_equality (fast : Nat → Nat) (base : Nat) (a : Array Nat)
    (h : blockEqualityCheck fast base a=true) (k : Nat) (hk : k<a.size) :
    fast (base+k)=a[k] := by
  have hm : (a[k],k) ∈ a.toList.zipIdx := by
    apply List.mk_mem_zipIdx_iff_getElem?.mpr
    apply List.getElem?_eq_some_iff.mpr
    exact ⟨by simpa using hk,by simp⟩
  exact beq_iff_eq.mp ((List.all_eq_true.mp h) _ hm)

def originalSizesCheck (N : Nat) (blocks : Nat → Array Nat) : Bool :=
  (List.range ((N+255)/256)).all (fun b => (blocks b).size==min 256 (N-256*b))

theorem checked_original_sizes (N : Nat) (blocks : Nat → Array Nat)
    (h : originalSizesCheck N blocks=true) (i : Nat) (hi : i<N) :
    i%256<(blocks (i/256)).size := by
  have hb : i/256<(N+255)/256 := by omega
  have he := (List.all_eq_true.mp h) (i/256) (List.mem_range.mpr hb)
  have hs : (blocks (i/256)).size=min 256 (N-256*(i/256)) := beq_iff_eq.mp he
  rw [hs]
  omega

theorem bounded_getter_equality (fast : Nat → Nat) (blocks : Nat → Array Nat) (N : Nat)
    (hb : ∀ b,b<(N+255)/256 → blockEqualityCheck fast (256*b) (blocks b)=true)
    (hs : ∀ i,i<N → i%256<(blocks (i/256)).size)
    (i : Nat) (hi : i<N) :
    fast i=(blocks (i/256)).getD (i%256) 0 := by
  have hbi : i/256<(N+255)/256 := by omega
  have hk := hs i hi
  have he : 256*(i/256)+i%256=i := by omega
  have hh := checked_block_equality fast (256*(i/256)) (blocks (i/256))
    (hb (i/256) hbi) (i%256) hk
  rw [he] at hh
  exact hh.trans (Array.getElem_eq_getD (h:=hk) 0)

#print axioms checked_block_equality
#print axioms checked_original_sizes
#print axioms bounded_getter_equality
end TanukiP62.RawSyndromeCover.TargetLookup
