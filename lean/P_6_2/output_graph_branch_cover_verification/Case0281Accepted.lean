import P_6_2.output_graph_branch_cover_verification.Case0281Rows000
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0281
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0281.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case0281.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case0281.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case0281.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case0281.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0281.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0281
