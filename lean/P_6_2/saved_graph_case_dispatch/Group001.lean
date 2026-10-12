import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows001
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group001 : SavedGraphsExcludedOn 64 128 := by
  intro j hlo hhi
  by_cases h96 : j<96
  ·
    by_cases h80 : j<80
    ·
      by_cases h72 : j<72
      ·
        by_cases h68 : j<68
        ·
          by_cases h66 : j<66
          ·
            by_cases h65 : j<65
            ·
              have he : j=64 := by omega
              subst j
              apply representative_graph_transport 64 (by decide)
              exact GroupedCase0064.no_ordered_weight_graph
            ·
              have he : j=65 := by omega
              subst j
              apply representative_graph_transport 65 (by decide)
              exact GroupedCase0065.no_ordered_weight_graph
          ·
            by_cases h67 : j<67
            ·
              have he : j=66 := by omega
              subst j
              apply representative_graph_transport 66 (by decide)
              exact GroupedCase0066.no_ordered_weight_graph
            ·
              have he : j=67 := by omega
              subst j
              apply representative_graph_transport 67 (by decide)
              exact GroupedCase0067.no_ordered_weight_graph
        ·
          by_cases h70 : j<70
          ·
            by_cases h69 : j<69
            ·
              have he : j=68 := by omega
              subst j
              apply representative_graph_transport 68 (by decide)
              exact GroupedCase0068.no_ordered_weight_graph
            ·
              have he : j=69 := by omega
              subst j
              apply representative_graph_transport 69 (by decide)
              exact GroupedCase0069.no_ordered_weight_graph
          ·
            by_cases h71 : j<71
            ·
              have he : j=70 := by omega
              subst j
              apply representative_graph_transport 70 (by decide)
              exact GroupedCase0070.no_ordered_weight_graph
            ·
              have he : j=71 := by omega
              subst j
              apply representative_graph_transport 71 (by decide)
              exact GroupedCase0071.no_ordered_weight_graph
      ·
        by_cases h76 : j<76
        ·
          by_cases h74 : j<74
          ·
            by_cases h73 : j<73
            ·
              have he : j=72 := by omega
              subst j
              apply representative_graph_transport 72 (by decide)
              exact GroupedCase0072.no_ordered_weight_graph
            ·
              have he : j=73 := by omega
              subst j
              apply representative_graph_transport 73 (by decide)
              exact GroupedCase0073.no_ordered_weight_graph
          ·
            by_cases h75 : j<75
            ·
              have he : j=74 := by omega
              subst j
              apply representative_graph_transport 74 (by decide)
              exact GroupedCase0074.no_ordered_weight_graph
            ·
              have he : j=75 := by omega
              subst j
              apply representative_graph_transport 75 (by decide)
              exact GroupedCase0075.no_ordered_weight_graph
        ·
          by_cases h78 : j<78
          ·
            by_cases h77 : j<77
            ·
              have he : j=76 := by omega
              subst j
              apply representative_graph_transport 76 (by decide)
              exact GroupedCase0076.no_ordered_weight_graph
            ·
              have he : j=77 := by omega
              subst j
              apply representative_graph_transport 77 (by decide)
              exact GroupedCase0077.no_ordered_weight_graph
          ·
            by_cases h79 : j<79
            ·
              have he : j=78 := by omega
              subst j
              apply representative_graph_transport 78 (by decide)
              exact GroupedCase0078.no_ordered_weight_graph
            ·
              have he : j=79 := by omega
              subst j
              apply representative_graph_transport 79 (by decide)
              exact GroupedCase0079.no_ordered_weight_graph
    ·
      by_cases h88 : j<88
      ·
        by_cases h84 : j<84
        ·
          by_cases h82 : j<82
          ·
            by_cases h81 : j<81
            ·
              have he : j=80 := by omega
              subst j
              apply representative_graph_transport 80 (by decide)
              exact GroupedCase0080.no_ordered_weight_graph
            ·
              have he : j=81 := by omega
              subst j
              apply representative_graph_transport 81 (by decide)
              exact GroupedCase0081.no_ordered_weight_graph
          ·
            by_cases h83 : j<83
            ·
              have he : j=82 := by omega
              subst j
              apply representative_graph_transport 82 (by decide)
              exact GroupedCase0082.no_ordered_weight_graph
            ·
              have he : j=83 := by omega
              subst j
              apply representative_graph_transport 83 (by decide)
              exact GroupedCase0083.no_ordered_weight_graph
        ·
          by_cases h86 : j<86
          ·
            by_cases h85 : j<85
            ·
              have he : j=84 := by omega
              subst j
              apply representative_graph_transport 84 (by decide)
              exact GroupedCase0084.no_ordered_weight_graph
            ·
              have he : j=85 := by omega
              subst j
              apply representative_graph_transport 85 (by decide)
              exact GroupedCase0085.no_ordered_weight_graph
          ·
            by_cases h87 : j<87
            ·
              have he : j=86 := by omega
              subst j
              apply representative_graph_transport 86 (by decide)
              exact GroupedCase0086.no_ordered_weight_graph
            ·
              have he : j=87 := by omega
              subst j
              apply representative_graph_transport 87 (by decide)
              exact GroupedCase0087.no_ordered_weight_graph
      ·
        by_cases h92 : j<92
        ·
          by_cases h90 : j<90
          ·
            by_cases h89 : j<89
            ·
              have he : j=88 := by omega
              subst j
              apply representative_graph_transport 88 (by decide)
              exact GroupedCase0088.no_ordered_weight_graph
            ·
              have he : j=89 := by omega
              subst j
              apply representative_graph_transport 89 (by decide)
              exact GroupedCase0089.no_ordered_weight_graph
          ·
            by_cases h91 : j<91
            ·
              have he : j=90 := by omega
              subst j
              apply representative_graph_transport 90 (by decide)
              exact GroupedCase0090.no_ordered_weight_graph
            ·
              have he : j=91 := by omega
              subst j
              apply representative_graph_transport 91 (by decide)
              exact GroupedCase0091.no_ordered_weight_graph
        ·
          by_cases h94 : j<94
          ·
            by_cases h93 : j<93
            ·
              have he : j=92 := by omega
              subst j
              apply representative_graph_transport 92 (by decide)
              exact GroupedCase0092.no_ordered_weight_graph
            ·
              have he : j=93 := by omega
              subst j
              apply representative_graph_transport 93 (by decide)
              exact GroupedCase0093.no_ordered_weight_graph
          ·
            by_cases h95 : j<95
            ·
              have he : j=94 := by omega
              subst j
              apply representative_graph_transport 94 (by decide)
              exact GroupedCase0094.no_ordered_weight_graph
            ·
              have he : j=95 := by omega
              subst j
              apply representative_graph_transport 95 (by decide)
              exact GroupedCase0095.no_ordered_weight_graph
  ·
    by_cases h112 : j<112
    ·
      by_cases h104 : j<104
      ·
        by_cases h100 : j<100
        ·
          by_cases h98 : j<98
          ·
            by_cases h97 : j<97
            ·
              have he : j=96 := by omega
              subst j
              apply representative_graph_transport 96 (by decide)
              exact GroupedCase0096.no_ordered_weight_graph
            ·
              have he : j=97 := by omega
              subst j
              apply representative_graph_transport 97 (by decide)
              exact GroupedCase0097.no_ordered_weight_graph
          ·
            by_cases h99 : j<99
            ·
              have he : j=98 := by omega
              subst j
              apply representative_graph_transport 98 (by decide)
              exact GroupedCase0098.no_ordered_weight_graph
            ·
              have he : j=99 := by omega
              subst j
              apply representative_graph_transport 99 (by decide)
              exact GroupedCase0099.no_ordered_weight_graph
        ·
          by_cases h102 : j<102
          ·
            by_cases h101 : j<101
            ·
              have he : j=100 := by omega
              subst j
              apply representative_graph_transport 100 (by decide)
              exact GroupedCase0100.no_ordered_weight_graph
            ·
              have he : j=101 := by omega
              subst j
              apply representative_graph_transport 101 (by decide)
              exact GroupedCase0101.no_ordered_weight_graph
          ·
            by_cases h103 : j<103
            ·
              have he : j=102 := by omega
              subst j
              apply representative_graph_transport 102 (by decide)
              exact GroupedCase0102.no_ordered_weight_graph
            ·
              have he : j=103 := by omega
              subst j
              apply representative_graph_transport 103 (by decide)
              exact GroupedCase0103.no_ordered_weight_graph
      ·
        by_cases h108 : j<108
        ·
          by_cases h106 : j<106
          ·
            by_cases h105 : j<105
            ·
              have he : j=104 := by omega
              subst j
              apply representative_graph_transport 104 (by decide)
              exact GroupedCase0104.no_ordered_weight_graph
            ·
              have he : j=105 := by omega
              subst j
              apply representative_graph_transport 105 (by decide)
              exact GroupedCase0105.no_ordered_weight_graph
          ·
            by_cases h107 : j<107
            ·
              have he : j=106 := by omega
              subst j
              apply representative_graph_transport 106 (by decide)
              exact GroupedCase0106.no_ordered_weight_graph
            ·
              have he : j=107 := by omega
              subst j
              apply representative_graph_transport 107 (by decide)
              exact GroupedCase0107.no_ordered_weight_graph
        ·
          by_cases h110 : j<110
          ·
            by_cases h109 : j<109
            ·
              have he : j=108 := by omega
              subst j
              apply representative_graph_transport 108 (by decide)
              exact GroupedCase0108.no_ordered_weight_graph
            ·
              have he : j=109 := by omega
              subst j
              apply representative_graph_transport 109 (by decide)
              exact GroupedCase0109.no_ordered_weight_graph
          ·
            by_cases h111 : j<111
            ·
              have he : j=110 := by omega
              subst j
              apply representative_graph_transport 110 (by decide)
              exact GroupedCase0110.no_ordered_weight_graph
            ·
              have he : j=111 := by omega
              subst j
              apply representative_graph_transport 111 (by decide)
              exact GroupedCase0111.no_ordered_weight_graph
    ·
      by_cases h120 : j<120
      ·
        by_cases h116 : j<116
        ·
          by_cases h114 : j<114
          ·
            by_cases h113 : j<113
            ·
              have he : j=112 := by omega
              subst j
              apply representative_graph_transport 112 (by decide)
              exact GroupedCase0112.no_ordered_weight_graph
            ·
              have he : j=113 := by omega
              subst j
              apply representative_graph_transport 113 (by decide)
              exact GroupedCase0113.no_ordered_weight_graph
          ·
            by_cases h115 : j<115
            ·
              have he : j=114 := by omega
              subst j
              apply representative_graph_transport 114 (by decide)
              exact GroupedCase0114.no_ordered_weight_graph
            ·
              have he : j=115 := by omega
              subst j
              apply representative_graph_transport 115 (by decide)
              exact GroupedCase0115.no_ordered_weight_graph
        ·
          by_cases h118 : j<118
          ·
            by_cases h117 : j<117
            ·
              have he : j=116 := by omega
              subst j
              apply representative_graph_transport 116 (by decide)
              exact GroupedCase0116.no_ordered_weight_graph
            ·
              have he : j=117 := by omega
              subst j
              apply representative_graph_transport 117 (by decide)
              exact GroupedCase0117.no_ordered_weight_graph
          ·
            by_cases h119 : j<119
            ·
              have he : j=118 := by omega
              subst j
              apply representative_graph_transport 118 (by decide)
              exact GroupedCase0118.no_ordered_weight_graph
            ·
              have he : j=119 := by omega
              subst j
              apply representative_graph_transport 119 (by decide)
              exact GroupedCase0119.no_ordered_weight_graph
      ·
        by_cases h124 : j<124
        ·
          by_cases h122 : j<122
          ·
            by_cases h121 : j<121
            ·
              have he : j=120 := by omega
              subst j
              apply representative_graph_transport 120 (by decide)
              exact GroupedCase0120.no_ordered_weight_graph
            ·
              have he : j=121 := by omega
              subst j
              apply representative_graph_transport 121 (by decide)
              exact GroupedCase0121.no_ordered_weight_graph
          ·
            by_cases h123 : j<123
            ·
              have he : j=122 := by omega
              subst j
              apply representative_graph_transport 122 (by decide)
              exact GroupedCase0122.no_ordered_weight_graph
            ·
              have he : j=123 := by omega
              subst j
              apply representative_graph_transport 123 (by decide)
              exact GroupedCase0123.no_ordered_weight_graph
        ·
          by_cases h126 : j<126
          ·
            by_cases h125 : j<125
            ·
              have he : j=124 := by omega
              subst j
              apply representative_graph_transport 124 (by decide)
              exact GroupedCase0124.no_ordered_weight_graph
            ·
              have he : j=125 := by omega
              subst j
              apply representative_graph_transport 125 (by decide)
              exact GroupedCase0125.no_ordered_weight_graph
          ·
            by_cases h127 : j<127
            ·
              have he : j=126 := by omega
              subst j
              apply representative_graph_transport 126 (by decide)
              exact GroupedCase0126.no_ordered_weight_graph
            ·
              have he : j=127 := by omega
              subst j
              apply representative_graph_transport 127 (by decide)
              exact GroupedCase0127.no_ordered_weight_graph
#print axioms no_saved_graphs_group001
end TanukiP62.SavedGraphCaseDispatch
