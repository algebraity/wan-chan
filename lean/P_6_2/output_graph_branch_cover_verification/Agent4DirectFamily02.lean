import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0003
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0004
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0005
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0006
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0007
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0008
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0009
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0010
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0011
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0012
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0013
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0014
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch02_0015
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_02 (b : Nat) (hb : b<254) :
    directBlockCheck 2 (64*b) (min 64 (16244-64*b))=true := by
  by_cases h0_16 : b<128
  ·
    by_cases h0_8 : b<64
    ·
      by_cases h0_4 : b<32
      ·
        by_cases h0_2 : b<16
        ·
          exact direct_dispatch_02_0000 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0001 b (by omega) (by omega)
      ·
        by_cases h2_4 : b<48
        ·
          exact direct_dispatch_02_0002 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0003 b (by omega) (by omega)
    ·
      by_cases h4_8 : b<96
      ·
        by_cases h4_6 : b<80
        ·
          exact direct_dispatch_02_0004 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0005 b (by omega) (by omega)
      ·
        by_cases h6_8 : b<112
        ·
          exact direct_dispatch_02_0006 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0007 b (by omega) (by omega)
  ·
    by_cases h8_16 : b<192
    ·
      by_cases h8_12 : b<160
      ·
        by_cases h8_10 : b<144
        ·
          exact direct_dispatch_02_0008 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0009 b (by omega) (by omega)
      ·
        by_cases h10_12 : b<176
        ·
          exact direct_dispatch_02_0010 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0011 b (by omega) (by omega)
    ·
      by_cases h12_16 : b<224
      ·
        by_cases h12_14 : b<208
        ·
          exact direct_dispatch_02_0012 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0013 b (by omega) (by omega)
      ·
        by_cases h14_16 : b<240
        ·
          exact direct_dispatch_02_0014 b (by omega) (by omega)
        ·
          exact direct_dispatch_02_0015 b (by omega) (by omega)
theorem direct_family_02 (i : Nat) (hi : i<16244) : directRecordCheck 2 i=true :=
  family_all_of_blocks 2 16244 (by simpa only using direct_blocks_02) i hi
#print axioms direct_blocks_02
#print axioms direct_family_02
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
