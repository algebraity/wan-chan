import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0003
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0004
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0005
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0006
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0007
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0008
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0009
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0010
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0011
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0012
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0013
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0014
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0015
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0016
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0017
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0018
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0019
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0020
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0021
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0022
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0023
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0024
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0025
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0026
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0027
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0028
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch01_0029
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_01 (b : Nat) (hb : b<477) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h0_30 : b<240
  ·
    by_cases h0_15 : b<112
    ·
      by_cases h0_7 : b<48
      ·
        by_cases h0_3 : b<16
        ·
          exact direct_dispatch_01_0000 b (by omega) (by omega)
        ·
          by_cases h1_3 : b<32
          ·
            exact direct_dispatch_01_0001 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0002 b (by omega) (by omega)
      ·
        by_cases h3_7 : b<80
        ·
          by_cases h3_5 : b<64
          ·
            exact direct_dispatch_01_0003 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0004 b (by omega) (by omega)
        ·
          by_cases h5_7 : b<96
          ·
            exact direct_dispatch_01_0005 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0006 b (by omega) (by omega)
    ·
      by_cases h7_15 : b<176
      ·
        by_cases h7_11 : b<144
        ·
          by_cases h7_9 : b<128
          ·
            exact direct_dispatch_01_0007 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0008 b (by omega) (by omega)
        ·
          by_cases h9_11 : b<160
          ·
            exact direct_dispatch_01_0009 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0010 b (by omega) (by omega)
      ·
        by_cases h11_15 : b<208
        ·
          by_cases h11_13 : b<192
          ·
            exact direct_dispatch_01_0011 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0012 b (by omega) (by omega)
        ·
          by_cases h13_15 : b<224
          ·
            exact direct_dispatch_01_0013 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0014 b (by omega) (by omega)
  ·
    by_cases h15_30 : b<352
    ·
      by_cases h15_22 : b<288
      ·
        by_cases h15_18 : b<256
        ·
          exact direct_dispatch_01_0015 b (by omega) (by omega)
        ·
          by_cases h16_18 : b<272
          ·
            exact direct_dispatch_01_0016 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0017 b (by omega) (by omega)
      ·
        by_cases h18_22 : b<320
        ·
          by_cases h18_20 : b<304
          ·
            exact direct_dispatch_01_0018 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0019 b (by omega) (by omega)
        ·
          by_cases h20_22 : b<336
          ·
            exact direct_dispatch_01_0020 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0021 b (by omega) (by omega)
    ·
      by_cases h22_30 : b<416
      ·
        by_cases h22_26 : b<384
        ·
          by_cases h22_24 : b<368
          ·
            exact direct_dispatch_01_0022 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0023 b (by omega) (by omega)
        ·
          by_cases h24_26 : b<400
          ·
            exact direct_dispatch_01_0024 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0025 b (by omega) (by omega)
      ·
        by_cases h26_30 : b<448
        ·
          by_cases h26_28 : b<432
          ·
            exact direct_dispatch_01_0026 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0027 b (by omega) (by omega)
        ·
          by_cases h28_30 : b<464
          ·
            exact direct_dispatch_01_0028 b (by omega) (by omega)
          ·
            exact direct_dispatch_01_0029 b (by omega) (by omega)
theorem direct_family_01 (i : Nat) (hi : i<30493) : directRecordCheck 1 i=true :=
  family_all_of_blocks 1 30493 (by simpa only using direct_blocks_01) i hi
#print axioms direct_blocks_01
#print axioms direct_family_01
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
