import P_6_2.output_graph_branch_cover_verification.Case0078Rows000
import P_6_2.output_graph_branch_cover_verification.Case0078Rows001
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0078
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0078.rowBlock b)=true := by
  change b<38 at hb
  by_cases h19 : b<19
  ·
    by_cases h9 : b<9
    ·
      by_cases h4 : b<4
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck caseLookup (64*0) Case0078.rowBlock00000=true
            exact block_00000
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case0078.rowBlock00001=true
            exact block_00001
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case0078.rowBlock00002=true
            exact block_00002
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case0078.rowBlock00003=true
            exact block_00003
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case0078.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case0078.rowBlock00005=true
            exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case0078.rowBlock00006=true
            exact block_00006
          ·
            by_cases h8 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case0078.rowBlock00007=true
              exact block_00007
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case0078.rowBlock00008=true
              exact block_00008
    ·
      by_cases h14 : b<14
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case0078.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case0078.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case0078.rowBlock00011=true
            exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case0078.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case0078.rowBlock00013=true
              exact block_00013
      ·
        by_cases h16 : b<16
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case0078.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case0078.rowBlock00015=true
            exact block_00015
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case0078.rowBlock00016=true
            exact block_00016
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case0078.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case0078.rowBlock00018=true
              exact block_00018
  ·
    by_cases h28 : b<28
    ·
      by_cases h23 : b<23
      ·
        by_cases h21 : b<21
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case0078.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case0078.rowBlock00020=true
            exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case0078.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case0078.rowBlock00022=true
            exact block_00022
      ·
        by_cases h25 : b<25
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case0078.rowBlock00023=true
            exact block_00023
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case0078.rowBlock00024=true
            exact block_00024
        ·
          by_cases h26 : b<26
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case0078.rowBlock00025=true
            exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case0078.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case0078.rowBlock00027=true
              exact block_00027
    ·
      by_cases h33 : b<33
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case0078.rowBlock00028=true
            exact block_00028
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case0078.rowBlock00029=true
            exact block_00029
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case0078.rowBlock00030=true
            exact block_00030
          ·
            by_cases h32 : b<32
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case0078.rowBlock00031=true
              exact block_00031
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case0078.rowBlock00032=true
              exact block_00032
      ·
        by_cases h35 : b<35
        ·
          by_cases h34 : b<34
          ·
            have he : b=33 := by omega
            subst b
            change blockCheck caseLookup (64*33) Case0078.rowBlock00033=true
            exact block_00033
          ·
            have he : b=34 := by omega
            subst b
            change blockCheck caseLookup (64*34) Case0078.rowBlock00034=true
            exact block_00034
        ·
          by_cases h36 : b<36
          ·
            have he : b=35 := by omega
            subst b
            change blockCheck caseLookup (64*35) Case0078.rowBlock00035=true
            exact block_00035
          ·
            by_cases h37 : b<37
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case0078.rowBlock00036=true
              exact block_00036
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case0078.rowBlock00037=true
              exact block_00037
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0078.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0078
