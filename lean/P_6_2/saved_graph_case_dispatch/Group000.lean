import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows000
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group000 : SavedGraphsExcludedOn 0 64 := by
  intro j hlo hhi
  by_cases h32 : j<32
  ·
    by_cases h16 : j<16
    ·
      by_cases h8 : j<8
      ·
        by_cases h4 : j<4
        ·
          by_cases h2 : j<2
          ·
            by_cases h1 : j<1
            ·
              have he : j=0 := by omega
              subst j
              apply representative_graph_transport 0 (by decide)
              exact GroupedCase0000.no_ordered_weight_graph
            ·
              have he : j=1 := by omega
              subst j
              apply representative_graph_transport 1 (by decide)
              exact GroupedCase0001.no_ordered_weight_graph
          ·
            by_cases h3 : j<3
            ·
              have he : j=2 := by omega
              subst j
              apply representative_graph_transport 2 (by decide)
              exact GroupedCase0002.no_ordered_weight_graph
            ·
              have he : j=3 := by omega
              subst j
              apply representative_graph_transport 3 (by decide)
              exact GroupedCase0003.no_ordered_weight_graph
        ·
          by_cases h6 : j<6
          ·
            by_cases h5 : j<5
            ·
              have he : j=4 := by omega
              subst j
              apply representative_graph_transport 4 (by decide)
              exact GroupedCase0004.no_ordered_weight_graph
            ·
              have he : j=5 := by omega
              subst j
              apply representative_graph_transport 5 (by decide)
              exact GroupedCase0005.no_ordered_weight_graph
          ·
            by_cases h7 : j<7
            ·
              have he : j=6 := by omega
              subst j
              apply representative_graph_transport 6 (by decide)
              exact GroupedCase0006.no_ordered_weight_graph
            ·
              have he : j=7 := by omega
              subst j
              apply representative_graph_transport 7 (by decide)
              exact GroupedCase0007.no_ordered_weight_graph
      ·
        by_cases h12 : j<12
        ·
          by_cases h10 : j<10
          ·
            by_cases h9 : j<9
            ·
              have he : j=8 := by omega
              subst j
              apply representative_graph_transport 8 (by decide)
              exact GroupedCase0008.no_ordered_weight_graph
            ·
              have he : j=9 := by omega
              subst j
              apply representative_graph_transport 9 (by decide)
              exact GroupedCase0009.no_ordered_weight_graph
          ·
            by_cases h11 : j<11
            ·
              have he : j=10 := by omega
              subst j
              apply representative_graph_transport 10 (by decide)
              exact GroupedCase0010.no_ordered_weight_graph
            ·
              have he : j=11 := by omega
              subst j
              apply representative_graph_transport 11 (by decide)
              exact GroupedCase0011.no_ordered_weight_graph
        ·
          by_cases h14 : j<14
          ·
            by_cases h13 : j<13
            ·
              have he : j=12 := by omega
              subst j
              apply representative_graph_transport 12 (by decide)
              exact GroupedCase0012.no_ordered_weight_graph
            ·
              have he : j=13 := by omega
              subst j
              apply representative_graph_transport 13 (by decide)
              exact GroupedCase0013.no_ordered_weight_graph
          ·
            by_cases h15 : j<15
            ·
              have he : j=14 := by omega
              subst j
              apply representative_graph_transport 14 (by decide)
              exact GroupedCase0014.no_ordered_weight_graph
            ·
              have he : j=15 := by omega
              subst j
              apply representative_graph_transport 15 (by decide)
              exact GroupedCase0015.no_ordered_weight_graph
    ·
      by_cases h24 : j<24
      ·
        by_cases h20 : j<20
        ·
          by_cases h18 : j<18
          ·
            by_cases h17 : j<17
            ·
              have he : j=16 := by omega
              subst j
              apply representative_graph_transport 16 (by decide)
              exact GroupedCase0016.no_ordered_weight_graph
            ·
              have he : j=17 := by omega
              subst j
              apply representative_graph_transport 17 (by decide)
              exact GroupedCase0017.no_ordered_weight_graph
          ·
            by_cases h19 : j<19
            ·
              have he : j=18 := by omega
              subst j
              apply representative_graph_transport 18 (by decide)
              exact GroupedCase0018.no_ordered_weight_graph
            ·
              have he : j=19 := by omega
              subst j
              apply representative_graph_transport 19 (by decide)
              exact GroupedCase0019.no_ordered_weight_graph
        ·
          by_cases h22 : j<22
          ·
            by_cases h21 : j<21
            ·
              have he : j=20 := by omega
              subst j
              apply representative_graph_transport 20 (by decide)
              exact GroupedCase0020.no_ordered_weight_graph
            ·
              have he : j=21 := by omega
              subst j
              apply representative_graph_transport 21 (by decide)
              exact GroupedCase0021.no_ordered_weight_graph
          ·
            by_cases h23 : j<23
            ·
              have he : j=22 := by omega
              subst j
              apply representative_graph_transport 22 (by decide)
              exact GroupedCase0022.no_ordered_weight_graph
            ·
              have he : j=23 := by omega
              subst j
              apply representative_graph_transport 23 (by decide)
              exact GroupedCase0023.no_ordered_weight_graph
      ·
        by_cases h28 : j<28
        ·
          by_cases h26 : j<26
          ·
            by_cases h25 : j<25
            ·
              have he : j=24 := by omega
              subst j
              apply representative_graph_transport 24 (by decide)
              exact GroupedCase0024.no_ordered_weight_graph
            ·
              have he : j=25 := by omega
              subst j
              apply representative_graph_transport 25 (by decide)
              exact GroupedCase0025.no_ordered_weight_graph
          ·
            by_cases h27 : j<27
            ·
              have he : j=26 := by omega
              subst j
              apply representative_graph_transport 26 (by decide)
              exact GroupedCase0026.no_ordered_weight_graph
            ·
              have he : j=27 := by omega
              subst j
              apply representative_graph_transport 27 (by decide)
              exact GroupedCase0027.no_ordered_weight_graph
        ·
          by_cases h30 : j<30
          ·
            by_cases h29 : j<29
            ·
              have he : j=28 := by omega
              subst j
              apply representative_graph_transport 28 (by decide)
              exact GroupedCase0028.no_ordered_weight_graph
            ·
              have he : j=29 := by omega
              subst j
              apply representative_graph_transport 29 (by decide)
              exact GroupedCase0029.no_ordered_weight_graph
          ·
            by_cases h31 : j<31
            ·
              have he : j=30 := by omega
              subst j
              apply representative_graph_transport 30 (by decide)
              exact GroupedCase0030.no_ordered_weight_graph
            ·
              have he : j=31 := by omega
              subst j
              apply representative_graph_transport 31 (by decide)
              exact GroupedCase0031.no_ordered_weight_graph
  ·
    by_cases h48 : j<48
    ·
      by_cases h40 : j<40
      ·
        by_cases h36 : j<36
        ·
          by_cases h34 : j<34
          ·
            by_cases h33 : j<33
            ·
              have he : j=32 := by omega
              subst j
              apply representative_graph_transport 32 (by decide)
              exact GroupedCase0032.no_ordered_weight_graph
            ·
              have he : j=33 := by omega
              subst j
              apply representative_graph_transport 33 (by decide)
              exact GroupedCase0033.no_ordered_weight_graph
          ·
            by_cases h35 : j<35
            ·
              have he : j=34 := by omega
              subst j
              apply representative_graph_transport 34 (by decide)
              exact GroupedCase0034.no_ordered_weight_graph
            ·
              have he : j=35 := by omega
              subst j
              apply representative_graph_transport 35 (by decide)
              exact GroupedCase0035.no_ordered_weight_graph
        ·
          by_cases h38 : j<38
          ·
            by_cases h37 : j<37
            ·
              have he : j=36 := by omega
              subst j
              apply representative_graph_transport 36 (by decide)
              exact GroupedCase0036.no_ordered_weight_graph
            ·
              have he : j=37 := by omega
              subst j
              apply representative_graph_transport 37 (by decide)
              exact GroupedCase0037.no_ordered_weight_graph
          ·
            by_cases h39 : j<39
            ·
              have he : j=38 := by omega
              subst j
              apply representative_graph_transport 38 (by decide)
              exact GroupedCase0038.no_ordered_weight_graph
            ·
              have he : j=39 := by omega
              subst j
              apply representative_graph_transport 39 (by decide)
              exact GroupedCase0039.no_ordered_weight_graph
      ·
        by_cases h44 : j<44
        ·
          by_cases h42 : j<42
          ·
            by_cases h41 : j<41
            ·
              have he : j=40 := by omega
              subst j
              apply representative_graph_transport 40 (by decide)
              exact GroupedCase0040.no_ordered_weight_graph
            ·
              have he : j=41 := by omega
              subst j
              apply representative_graph_transport 41 (by decide)
              exact GroupedCase0041.no_ordered_weight_graph
          ·
            by_cases h43 : j<43
            ·
              have he : j=42 := by omega
              subst j
              apply representative_graph_transport 42 (by decide)
              exact GroupedCase0042.no_ordered_weight_graph
            ·
              have he : j=43 := by omega
              subst j
              apply representative_graph_transport 43 (by decide)
              exact GroupedCase0043.no_ordered_weight_graph
        ·
          by_cases h46 : j<46
          ·
            by_cases h45 : j<45
            ·
              have he : j=44 := by omega
              subst j
              apply representative_graph_transport 44 (by decide)
              exact GroupedCase0044.no_ordered_weight_graph
            ·
              have he : j=45 := by omega
              subst j
              apply representative_graph_transport 45 (by decide)
              exact GroupedCase0045.no_ordered_weight_graph
          ·
            by_cases h47 : j<47
            ·
              have he : j=46 := by omega
              subst j
              apply representative_graph_transport 46 (by decide)
              exact GroupedCase0046.no_ordered_weight_graph
            ·
              have he : j=47 := by omega
              subst j
              apply representative_graph_transport 47 (by decide)
              exact GroupedCase0047.no_ordered_weight_graph
    ·
      by_cases h56 : j<56
      ·
        by_cases h52 : j<52
        ·
          by_cases h50 : j<50
          ·
            by_cases h49 : j<49
            ·
              have he : j=48 := by omega
              subst j
              apply representative_graph_transport 48 (by decide)
              exact GroupedCase0048.no_ordered_weight_graph
            ·
              have he : j=49 := by omega
              subst j
              apply representative_graph_transport 49 (by decide)
              exact GroupedCase0049.no_ordered_weight_graph
          ·
            by_cases h51 : j<51
            ·
              have he : j=50 := by omega
              subst j
              apply representative_graph_transport 50 (by decide)
              exact GroupedCase0050.no_ordered_weight_graph
            ·
              have he : j=51 := by omega
              subst j
              apply representative_graph_transport 51 (by decide)
              exact GroupedCase0051.no_ordered_weight_graph
        ·
          by_cases h54 : j<54
          ·
            by_cases h53 : j<53
            ·
              have he : j=52 := by omega
              subst j
              apply representative_graph_transport 52 (by decide)
              exact GroupedCase0052.no_ordered_weight_graph
            ·
              have he : j=53 := by omega
              subst j
              apply representative_graph_transport 53 (by decide)
              exact GroupedCase0053.no_ordered_weight_graph
          ·
            by_cases h55 : j<55
            ·
              have he : j=54 := by omega
              subst j
              apply representative_graph_transport 54 (by decide)
              exact GroupedCase0054.no_ordered_weight_graph
            ·
              have he : j=55 := by omega
              subst j
              apply representative_graph_transport 55 (by decide)
              exact GroupedCase0055.no_ordered_weight_graph
      ·
        by_cases h60 : j<60
        ·
          by_cases h58 : j<58
          ·
            by_cases h57 : j<57
            ·
              have he : j=56 := by omega
              subst j
              apply representative_graph_transport 56 (by decide)
              exact GroupedCase0056.no_ordered_weight_graph
            ·
              have he : j=57 := by omega
              subst j
              apply representative_graph_transport 57 (by decide)
              exact GroupedCase0057.no_ordered_weight_graph
          ·
            by_cases h59 : j<59
            ·
              have he : j=58 := by omega
              subst j
              apply representative_graph_transport 58 (by decide)
              exact GroupedCase0058.no_ordered_weight_graph
            ·
              have he : j=59 := by omega
              subst j
              apply representative_graph_transport 59 (by decide)
              exact GroupedCase0059.no_ordered_weight_graph
        ·
          by_cases h62 : j<62
          ·
            by_cases h61 : j<61
            ·
              have he : j=60 := by omega
              subst j
              apply representative_graph_transport 60 (by decide)
              exact GroupedCase0060.no_ordered_weight_graph
            ·
              have he : j=61 := by omega
              subst j
              apply representative_graph_transport 61 (by decide)
              exact GroupedCase0061.no_ordered_weight_graph
          ·
            by_cases h63 : j<63
            ·
              have he : j=62 := by omega
              subst j
              apply representative_graph_transport 62 (by decide)
              exact GroupedCase0062.no_ordered_weight_graph
            ·
              have he : j=63 := by omega
              subst j
              apply representative_graph_transport 63 (by decide)
              exact GroupedCase0063.no_ordered_weight_graph
#print axioms no_saved_graphs_group000
end TanukiP62.SavedGraphCaseDispatch
