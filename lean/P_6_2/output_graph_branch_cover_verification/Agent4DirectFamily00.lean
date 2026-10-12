import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0003
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0004
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0005
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0006
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0007
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0008
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0009
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0010
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0011
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0012
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0013
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch00_0014
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_00 (b : Nat) (hb : b<235) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h0_15 : b<112
  ·
    by_cases h0_7 : b<48
    ·
      by_cases h0_3 : b<16
      ·
        exact direct_dispatch_00_0000 b (by omega) (by omega)
      ·
        by_cases h1_3 : b<32
        ·
          exact direct_dispatch_00_0001 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0002 b (by omega) (by omega)
    ·
      by_cases h3_7 : b<80
      ·
        by_cases h3_5 : b<64
        ·
          exact direct_dispatch_00_0003 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0004 b (by omega) (by omega)
      ·
        by_cases h5_7 : b<96
        ·
          exact direct_dispatch_00_0005 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0006 b (by omega) (by omega)
  ·
    by_cases h7_15 : b<176
    ·
      by_cases h7_11 : b<144
      ·
        by_cases h7_9 : b<128
        ·
          exact direct_dispatch_00_0007 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0008 b (by omega) (by omega)
      ·
        by_cases h9_11 : b<160
        ·
          exact direct_dispatch_00_0009 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0010 b (by omega) (by omega)
    ·
      by_cases h11_15 : b<208
      ·
        by_cases h11_13 : b<192
        ·
          exact direct_dispatch_00_0011 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0012 b (by omega) (by omega)
      ·
        by_cases h13_15 : b<224
        ·
          exact direct_dispatch_00_0013 b (by omega) (by omega)
        ·
          exact direct_dispatch_00_0014 b (by omega) (by omega)
theorem direct_family_00 (i : Nat) (hi : i<15031) : directRecordCheck 0 i=true :=
  family_all_of_blocks 0 15031 (by simpa only using direct_blocks_00) i hi
#print axioms direct_blocks_00
#print axioms direct_family_00
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
