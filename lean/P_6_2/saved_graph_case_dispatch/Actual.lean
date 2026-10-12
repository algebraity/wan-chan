import P_6_2.saved_graph_case_dispatch.Complete
import P_6_2.saved_graph_case_dispatch.Group000
import P_6_2.saved_graph_case_dispatch.Group001
import P_6_2.saved_graph_case_dispatch.Group002
import P_6_2.saved_graph_case_dispatch.Group003
import P_6_2.saved_graph_case_dispatch.Group004
import P_6_2.saved_graph_case_dispatch.Group005
import P_6_2.saved_graph_case_dispatch.Group006
import P_6_2.saved_graph_case_dispatch.Group007
import P_6_2.saved_graph_case_dispatch.Group008
import P_6_2.saved_graph_case_dispatch.Group009
import P_6_2.saved_graph_case_dispatch.Group010
import P_6_2.saved_graph_case_dispatch.Group011
import P_6_2.saved_graph_case_dispatch.Group012
import P_6_2.saved_graph_case_dispatch.Group013
import P_6_2.saved_graph_case_dispatch.Group014
import P_6_2.saved_graph_case_dispatch.Group015
import P_6_2.saved_graph_case_dispatch.Group016
import P_6_2.saved_graph_case_dispatch.Group017
import P_6_2.saved_graph_case_dispatch.Group018
import P_6_2.saved_graph_case_dispatch.Group019
import P_6_2.saved_graph_case_dispatch.Group020
import P_6_2.saved_graph_case_dispatch.Group021
import P_6_2.saved_graph_case_dispatch.Group022
import P_6_2.saved_graph_case_dispatch.Group023
import P_6_2.saved_graph_case_dispatch.Group024
import P_6_2.saved_graph_case_dispatch.Group025
import P_6_2.saved_graph_case_dispatch.Group026
import P_6_2.saved_graph_case_dispatch.Group027
import P_6_2.saved_graph_case_dispatch.Group028
import P_6_2.saved_graph_case_dispatch.Group029
import P_6_2.saved_graph_case_dispatch.Group030
import P_6_2.saved_graph_case_dispatch.Group031
import P_6_2.saved_graph_case_dispatch.Group032
import P_6_2.saved_graph_case_dispatch.Group033
import P_6_2.saved_graph_case_dispatch.Group034
import P_6_2.saved_graph_case_dispatch.Group035
import P_6_2.saved_graph_case_dispatch.Group036
import P_6_2.saved_graph_case_dispatch.Group037
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem saved_graphs_excluded : FinalCodeCover.SavedGraphsExcluded := by
  apply saved_graphs_excluded_of_groups
  intro g hg
  by_cases h19 : g<19
  ·
    by_cases h9 : g<9
    ·
      by_cases h4 : g<4
      ·
        by_cases h2 : g<2
        ·
          by_cases h1 : g<1
          ·
            have he : g=0 := by omega
            subst g
            exact no_saved_graphs_group000
          ·
            have he : g=1 := by omega
            subst g
            exact no_saved_graphs_group001
        ·
          by_cases h3 : g<3
          ·
            have he : g=2 := by omega
            subst g
            exact no_saved_graphs_group002
          ·
            have he : g=3 := by omega
            subst g
            exact no_saved_graphs_group003
      ·
        by_cases h6 : g<6
        ·
          by_cases h5 : g<5
          ·
            have he : g=4 := by omega
            subst g
            exact no_saved_graphs_group004
          ·
            have he : g=5 := by omega
            subst g
            exact no_saved_graphs_group005
        ·
          by_cases h7 : g<7
          ·
            have he : g=6 := by omega
            subst g
            exact no_saved_graphs_group006
          ·
            by_cases h8 : g<8
            ·
              have he : g=7 := by omega
              subst g
              exact no_saved_graphs_group007
            ·
              have he : g=8 := by omega
              subst g
              exact no_saved_graphs_group008
    ·
      by_cases h14 : g<14
      ·
        by_cases h11 : g<11
        ·
          by_cases h10 : g<10
          ·
            have he : g=9 := by omega
            subst g
            exact no_saved_graphs_group009
          ·
            have he : g=10 := by omega
            subst g
            exact no_saved_graphs_group010
        ·
          by_cases h12 : g<12
          ·
            have he : g=11 := by omega
            subst g
            exact no_saved_graphs_group011
          ·
            by_cases h13 : g<13
            ·
              have he : g=12 := by omega
              subst g
              exact no_saved_graphs_group012
            ·
              have he : g=13 := by omega
              subst g
              exact no_saved_graphs_group013
      ·
        by_cases h16 : g<16
        ·
          by_cases h15 : g<15
          ·
            have he : g=14 := by omega
            subst g
            exact no_saved_graphs_group014
          ·
            have he : g=15 := by omega
            subst g
            exact no_saved_graphs_group015
        ·
          by_cases h17 : g<17
          ·
            have he : g=16 := by omega
            subst g
            exact no_saved_graphs_group016
          ·
            by_cases h18 : g<18
            ·
              have he : g=17 := by omega
              subst g
              exact no_saved_graphs_group017
            ·
              have he : g=18 := by omega
              subst g
              exact no_saved_graphs_group018
  ·
    by_cases h28 : g<28
    ·
      by_cases h23 : g<23
      ·
        by_cases h21 : g<21
        ·
          by_cases h20 : g<20
          ·
            have he : g=19 := by omega
            subst g
            exact no_saved_graphs_group019
          ·
            have he : g=20 := by omega
            subst g
            exact no_saved_graphs_group020
        ·
          by_cases h22 : g<22
          ·
            have he : g=21 := by omega
            subst g
            exact no_saved_graphs_group021
          ·
            have he : g=22 := by omega
            subst g
            exact no_saved_graphs_group022
      ·
        by_cases h25 : g<25
        ·
          by_cases h24 : g<24
          ·
            have he : g=23 := by omega
            subst g
            exact no_saved_graphs_group023
          ·
            have he : g=24 := by omega
            subst g
            exact no_saved_graphs_group024
        ·
          by_cases h26 : g<26
          ·
            have he : g=25 := by omega
            subst g
            exact no_saved_graphs_group025
          ·
            by_cases h27 : g<27
            ·
              have he : g=26 := by omega
              subst g
              exact no_saved_graphs_group026
            ·
              have he : g=27 := by omega
              subst g
              exact no_saved_graphs_group027
    ·
      by_cases h33 : g<33
      ·
        by_cases h30 : g<30
        ·
          by_cases h29 : g<29
          ·
            have he : g=28 := by omega
            subst g
            exact no_saved_graphs_group028
          ·
            have he : g=29 := by omega
            subst g
            exact no_saved_graphs_group029
        ·
          by_cases h31 : g<31
          ·
            have he : g=30 := by omega
            subst g
            exact no_saved_graphs_group030
          ·
            by_cases h32 : g<32
            ·
              have he : g=31 := by omega
              subst g
              exact no_saved_graphs_group031
            ·
              have he : g=32 := by omega
              subst g
              exact no_saved_graphs_group032
      ·
        by_cases h35 : g<35
        ·
          by_cases h34 : g<34
          ·
            have he : g=33 := by omega
            subst g
            exact no_saved_graphs_group033
          ·
            have he : g=34 := by omega
            subst g
            exact no_saved_graphs_group034
        ·
          by_cases h36 : g<36
          ·
            have he : g=35 := by omega
            subst g
            exact no_saved_graphs_group035
          ·
            by_cases h37 : g<37
            ·
              have he : g=36 := by omega
              subst g
              exact no_saved_graphs_group036
            ·
              have he : g=37 := by omega
              subst g
              exact no_saved_graphs_group037
#print axioms saved_graphs_excluded
end TanukiP62.SavedGraphCaseDispatch
