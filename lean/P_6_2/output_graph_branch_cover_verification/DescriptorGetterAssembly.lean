import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0000
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0001
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0002
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0003
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0004
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0005
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0006
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0007
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0008
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0009
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0010
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0011
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0012
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0013
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0014
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0015
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0016
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0017
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0018
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0019
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0020
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0021
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0022
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0023
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0024
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0025
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0026
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0027
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0028
import P_6_2.output_graph_branch_cover_verification.DescriptorDispatch0029
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_all (b : Nat) : descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases hb : b<480
  ·
    by_cases h0_30 : b<240
    ·
      by_cases h0_15 : b<112
      ·
        by_cases h0_7 : b<48
        ·
          by_cases h0_3 : b<16
          ·
            exact descriptor_dispatch_group_0000 b (by omega) (by omega)
          ·
            by_cases h1_3 : b<32
            ·
              exact descriptor_dispatch_group_0001 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0002 b (by omega) (by omega)
        ·
          by_cases h3_7 : b<80
          ·
            by_cases h3_5 : b<64
            ·
              exact descriptor_dispatch_group_0003 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0004 b (by omega) (by omega)
          ·
            by_cases h5_7 : b<96
            ·
              exact descriptor_dispatch_group_0005 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0006 b (by omega) (by omega)
      ·
        by_cases h7_15 : b<176
        ·
          by_cases h7_11 : b<144
          ·
            by_cases h7_9 : b<128
            ·
              exact descriptor_dispatch_group_0007 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0008 b (by omega) (by omega)
          ·
            by_cases h9_11 : b<160
            ·
              exact descriptor_dispatch_group_0009 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0010 b (by omega) (by omega)
        ·
          by_cases h11_15 : b<208
          ·
            by_cases h11_13 : b<192
            ·
              exact descriptor_dispatch_group_0011 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0012 b (by omega) (by omega)
          ·
            by_cases h13_15 : b<224
            ·
              exact descriptor_dispatch_group_0013 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0014 b (by omega) (by omega)
    ·
      by_cases h15_30 : b<352
      ·
        by_cases h15_22 : b<288
        ·
          by_cases h15_18 : b<256
          ·
            exact descriptor_dispatch_group_0015 b (by omega) (by omega)
          ·
            by_cases h16_18 : b<272
            ·
              exact descriptor_dispatch_group_0016 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0017 b (by omega) (by omega)
        ·
          by_cases h18_22 : b<320
          ·
            by_cases h18_20 : b<304
            ·
              exact descriptor_dispatch_group_0018 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0019 b (by omega) (by omega)
          ·
            by_cases h20_22 : b<336
            ·
              exact descriptor_dispatch_group_0020 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0021 b (by omega) (by omega)
      ·
        by_cases h22_30 : b<416
        ·
          by_cases h22_26 : b<384
          ·
            by_cases h22_24 : b<368
            ·
              exact descriptor_dispatch_group_0022 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0023 b (by omega) (by omega)
          ·
            by_cases h24_26 : b<400
            ·
              exact descriptor_dispatch_group_0024 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0025 b (by omega) (by omega)
        ·
          by_cases h26_30 : b<448
          ·
            by_cases h26_28 : b<432
            ·
              exact descriptor_dispatch_group_0026 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0027 b (by omega) (by omega)
          ·
            by_cases h28_30 : b<464
            ·
              exact descriptor_dispatch_group_0028 b (by omega) (by omega)
            ·
              exact descriptor_dispatch_group_0029 b (by omega) (by omega)
  · simp only [descriptorBlock,if_neg hb,descriptorBlockCheck,Array.toList_empty,List.all_nil]

theorem descriptor_getter_all (i : Nat) : descriptorCoverNat (getDescriptor i)=true := by
  exact descriptor_block_getter _ (descriptor_dispatch_all (i/256)) (i%256)

#print axioms descriptor_dispatch_all
#print axioms descriptor_getter_all
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
