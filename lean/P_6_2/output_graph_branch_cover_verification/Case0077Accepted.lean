import P_6_2.output_graph_branch_cover_verification.Case0077Rows000
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0077
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0077.rowBlock b)=true := by
  change b<25 at hb
  by_cases h12 : b<12
  ·
    by_cases h6 : b<6
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case0077.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case0077.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case0077.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case0077.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case0077.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case0077.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case0077.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case0077.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case0077.rowBlock00008=true
            exact block_00008
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case0077.rowBlock00009=true
          exact block_00009
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case0077.rowBlock00010=true
            exact block_00010
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case0077.rowBlock00011=true
            exact block_00011
  ·
    by_cases h18 : b<18
    ·
      by_cases h15 : b<15
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case0077.rowBlock00012=true
          exact block_00012
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case0077.rowBlock00013=true
            exact block_00013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case0077.rowBlock00014=true
            exact block_00014
      ·
        by_cases h16 : b<16
        ·
          have he : b=15 := by omega
          subst b
          change blockCheck caseLookup (64*15) Case0077.rowBlock00015=true
          exact block_00015
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case0077.rowBlock00016=true
            exact block_00016
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case0077.rowBlock00017=true
            exact block_00017
    ·
      by_cases h21 : b<21
      ·
        by_cases h19 : b<19
        ·
          have he : b=18 := by omega
          subst b
          change blockCheck caseLookup (64*18) Case0077.rowBlock00018=true
          exact block_00018
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case0077.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case0077.rowBlock00020=true
            exact block_00020
      ·
        by_cases h23 : b<23
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case0077.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case0077.rowBlock00022=true
            exact block_00022
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case0077.rowBlock00023=true
            exact block_00023
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case0077.rowBlock00024=true
            exact block_00024
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0077.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0077
