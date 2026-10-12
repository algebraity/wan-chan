import P_6_2.output_graph_branch_cover_verification.FiberMasks
import P_6_2.output_graph_branch_cover_verification.SpanPoolChunks
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fiberPairCheck (p d : Nat) : Bool :=
  decide (p < 2^256) && (d==FiberMasks.fiberMask p)
def fiberBlockCheck (ps ds : Array Nat) : Bool :=
  (ps.size==ds.size) && (ps.toList.zip ds.toList).all (fun pair => fiberPairCheck pair.1 pair.2)

theorem fiber_block_checks (ps ds : Array Nat) (h : fiberBlockCheck ps ds=true) :
    ps.size=ds.size ∧ ∀ pair ∈ ps.toList.zip ds.toList,fiberPairCheck pair.1 pair.2=true := by
  simpa only [fiberBlockCheck,Bool.and_eq_true,beq_iff_eq,List.all_eq_true] using h
#print axioms fiber_block_checks
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
