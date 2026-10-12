import P_6_2.output_graph_branch_cover_verification.Case0213Rows000
import P_6_2.output_graph_branch_cover_verification.Case0213Rows001
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0213
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0213.rowBlock b)=true := by
  change b<62 at hb
  by_cases h31 : b<31
  ·
    by_cases h15 : b<15
    ·
      by_cases h7 : b<7
      ·
        by_cases h3 : b<3
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck caseLookup (64*0) Case0213.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case0213.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case0213.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case0213.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case0213.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case0213.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case0213.rowBlock00006=true
              exact block_00006
      ·
        by_cases h11 : b<11
        ·
          by_cases h9 : b<9
          ·
            by_cases h8 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case0213.rowBlock00007=true
              exact block_00007
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case0213.rowBlock00008=true
              exact block_00008
          ·
            by_cases h10 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case0213.rowBlock00009=true
              exact block_00009
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case0213.rowBlock00010=true
              exact block_00010
        ·
          by_cases h13 : b<13
          ·
            by_cases h12 : b<12
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case0213.rowBlock00011=true
              exact block_00011
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case0213.rowBlock00012=true
              exact block_00012
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case0213.rowBlock00013=true
              exact block_00013
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case0213.rowBlock00014=true
              exact block_00014
    ·
      by_cases h23 : b<23
      ·
        by_cases h19 : b<19
        ·
          by_cases h17 : b<17
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case0213.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case0213.rowBlock00016=true
              exact block_00016
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case0213.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case0213.rowBlock00018=true
              exact block_00018
        ·
          by_cases h21 : b<21
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case0213.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case0213.rowBlock00020=true
              exact block_00020
          ·
            by_cases h22 : b<22
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case0213.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case0213.rowBlock00022=true
              exact block_00022
      ·
        by_cases h27 : b<27
        ·
          by_cases h25 : b<25
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case0213.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case0213.rowBlock00024=true
              exact block_00024
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case0213.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case0213.rowBlock00026=true
              exact block_00026
        ·
          by_cases h29 : b<29
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case0213.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case0213.rowBlock00028=true
              exact block_00028
          ·
            by_cases h30 : b<30
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case0213.rowBlock00029=true
              exact block_00029
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case0213.rowBlock00030=true
              exact block_00030
  ·
    by_cases h46 : b<46
    ·
      by_cases h38 : b<38
      ·
        by_cases h34 : b<34
        ·
          by_cases h32 : b<32
          ·
            have he : b=31 := by omega
            subst b
            change blockCheck caseLookup (64*31) Case0213.rowBlock00031=true
            exact block_00031
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case0213.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case0213.rowBlock00033=true
              exact block_00033
        ·
          by_cases h36 : b<36
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case0213.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case0213.rowBlock00035=true
              exact block_00035
          ·
            by_cases h37 : b<37
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case0213.rowBlock00036=true
              exact block_00036
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case0213.rowBlock00037=true
              exact block_00037
      ·
        by_cases h42 : b<42
        ·
          by_cases h40 : b<40
          ·
            by_cases h39 : b<39
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case0213.rowBlock00038=true
              exact block_00038
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case0213.rowBlock00039=true
              exact block_00039
          ·
            by_cases h41 : b<41
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case0213.rowBlock00040=true
              exact block_00040
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case0213.rowBlock00041=true
              exact block_00041
        ·
          by_cases h44 : b<44
          ·
            by_cases h43 : b<43
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case0213.rowBlock00042=true
              exact block_00042
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case0213.rowBlock00043=true
              exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case0213.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case0213.rowBlock00045=true
              exact block_00045
    ·
      by_cases h54 : b<54
      ·
        by_cases h50 : b<50
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case0213.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case0213.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case0213.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case0213.rowBlock00049=true
              exact block_00049
        ·
          by_cases h52 : b<52
          ·
            by_cases h51 : b<51
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case0213.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case0213.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case0213.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case0213.rowBlock00053=true
              exact block_00053
      ·
        by_cases h58 : b<58
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case0213.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case0213.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case0213.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case0213.rowBlock00057=true
              exact block_00057
        ·
          by_cases h60 : b<60
          ·
            by_cases h59 : b<59
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case0213.rowBlock00058=true
              exact block_00058
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case0213.rowBlock00059=true
              exact block_00059
          ·
            by_cases h61 : b<61
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case0213.rowBlock00060=true
              exact block_00060
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case0213.rowBlock00061=true
              exact block_00061
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0213.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0213
