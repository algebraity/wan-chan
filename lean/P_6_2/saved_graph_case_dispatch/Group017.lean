import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows017
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group017 : SavedGraphsExcludedOn 1088 1152 := by
  intro j hlo hhi
  by_cases h1120 : j<1120
  ·
    by_cases h1104 : j<1104
    ·
      by_cases h1096 : j<1096
      ·
        by_cases h1092 : j<1092
        ·
          by_cases h1090 : j<1090
          ·
            by_cases h1089 : j<1089
            ·
              have he : j=1088 := by omega
              subst j
              apply representative_graph_transport 1088 (by decide)
              exact GroupedCase1088.no_ordered_weight_graph
            ·
              have he : j=1089 := by omega
              subst j
              apply representative_graph_transport 1089 (by decide)
              exact GroupedCase1089.no_ordered_weight_graph
          ·
            by_cases h1091 : j<1091
            ·
              have he : j=1090 := by omega
              subst j
              apply representative_graph_transport 1090 (by decide)
              exact GroupedCase1090.no_ordered_weight_graph
            ·
              have he : j=1091 := by omega
              subst j
              apply representative_graph_transport 1091 (by decide)
              exact GroupedCase1091.no_ordered_weight_graph
        ·
          by_cases h1094 : j<1094
          ·
            by_cases h1093 : j<1093
            ·
              have he : j=1092 := by omega
              subst j
              apply representative_graph_transport 1092 (by decide)
              exact GroupedCase1092.no_ordered_weight_graph
            ·
              have he : j=1093 := by omega
              subst j
              apply representative_graph_transport 1093 (by decide)
              exact GroupedCase1093.no_ordered_weight_graph
          ·
            by_cases h1095 : j<1095
            ·
              have he : j=1094 := by omega
              subst j
              apply representative_graph_transport 1094 (by decide)
              exact GroupedCase1094.no_ordered_weight_graph
            ·
              have he : j=1095 := by omega
              subst j
              apply representative_graph_transport 1095 (by decide)
              exact GroupedCase1095.no_ordered_weight_graph
      ·
        by_cases h1100 : j<1100
        ·
          by_cases h1098 : j<1098
          ·
            by_cases h1097 : j<1097
            ·
              have he : j=1096 := by omega
              subst j
              apply representative_graph_transport 1096 (by decide)
              exact GroupedCase1096.no_ordered_weight_graph
            ·
              have he : j=1097 := by omega
              subst j
              apply representative_graph_transport 1097 (by decide)
              exact GroupedCase1097.no_ordered_weight_graph
          ·
            by_cases h1099 : j<1099
            ·
              have he : j=1098 := by omega
              subst j
              apply representative_graph_transport 1098 (by decide)
              exact GroupedCase1098.no_ordered_weight_graph
            ·
              have he : j=1099 := by omega
              subst j
              apply representative_graph_transport 1099 (by decide)
              exact GroupedCase1099.no_ordered_weight_graph
        ·
          by_cases h1102 : j<1102
          ·
            by_cases h1101 : j<1101
            ·
              have he : j=1100 := by omega
              subst j
              apply representative_graph_transport 1100 (by decide)
              exact GroupedCase1100.no_ordered_weight_graph
            ·
              have he : j=1101 := by omega
              subst j
              apply representative_graph_transport 1101 (by decide)
              exact GroupedCase1101.no_ordered_weight_graph
          ·
            by_cases h1103 : j<1103
            ·
              have he : j=1102 := by omega
              subst j
              apply representative_graph_transport 1102 (by decide)
              exact GroupedCase1102.no_ordered_weight_graph
            ·
              have he : j=1103 := by omega
              subst j
              apply representative_graph_transport 1103 (by decide)
              exact GroupedCase1103.no_ordered_weight_graph
    ·
      by_cases h1112 : j<1112
      ·
        by_cases h1108 : j<1108
        ·
          by_cases h1106 : j<1106
          ·
            by_cases h1105 : j<1105
            ·
              have he : j=1104 := by omega
              subst j
              apply representative_graph_transport 1104 (by decide)
              exact GroupedCase1104.no_ordered_weight_graph
            ·
              have he : j=1105 := by omega
              subst j
              apply representative_graph_transport 1105 (by decide)
              exact GroupedCase1105.no_ordered_weight_graph
          ·
            by_cases h1107 : j<1107
            ·
              have he : j=1106 := by omega
              subst j
              apply representative_graph_transport 1106 (by decide)
              exact GroupedCase1106.no_ordered_weight_graph
            ·
              have he : j=1107 := by omega
              subst j
              apply representative_graph_transport 1107 (by decide)
              exact GroupedCase1107.no_ordered_weight_graph
        ·
          by_cases h1110 : j<1110
          ·
            by_cases h1109 : j<1109
            ·
              have he : j=1108 := by omega
              subst j
              apply representative_graph_transport 1108 (by decide)
              exact GroupedCase1108.no_ordered_weight_graph
            ·
              have he : j=1109 := by omega
              subst j
              apply representative_graph_transport 1109 (by decide)
              exact GroupedCase1109.no_ordered_weight_graph
          ·
            by_cases h1111 : j<1111
            ·
              have he : j=1110 := by omega
              subst j
              apply representative_graph_transport 1110 (by decide)
              exact GroupedCase1110.no_ordered_weight_graph
            ·
              have he : j=1111 := by omega
              subst j
              apply representative_graph_transport 1111 (by decide)
              exact GroupedCase1111.no_ordered_weight_graph
      ·
        by_cases h1116 : j<1116
        ·
          by_cases h1114 : j<1114
          ·
            by_cases h1113 : j<1113
            ·
              have he : j=1112 := by omega
              subst j
              apply representative_graph_transport 1112 (by decide)
              exact GroupedCase1112.no_ordered_weight_graph
            ·
              have he : j=1113 := by omega
              subst j
              apply representative_graph_transport 1113 (by decide)
              exact GroupedCase1113.no_ordered_weight_graph
          ·
            by_cases h1115 : j<1115
            ·
              have he : j=1114 := by omega
              subst j
              apply representative_graph_transport 1114 (by decide)
              exact GroupedCase1114.no_ordered_weight_graph
            ·
              have he : j=1115 := by omega
              subst j
              apply representative_graph_transport 1115 (by decide)
              exact GroupedCase1115.no_ordered_weight_graph
        ·
          by_cases h1118 : j<1118
          ·
            by_cases h1117 : j<1117
            ·
              have he : j=1116 := by omega
              subst j
              apply representative_graph_transport 1116 (by decide)
              exact GroupedCase1116.no_ordered_weight_graph
            ·
              have he : j=1117 := by omega
              subst j
              apply representative_graph_transport 1117 (by decide)
              exact GroupedCase1117.no_ordered_weight_graph
          ·
            by_cases h1119 : j<1119
            ·
              have he : j=1118 := by omega
              subst j
              apply representative_graph_transport 1118 (by decide)
              exact GroupedCase1118.no_ordered_weight_graph
            ·
              have he : j=1119 := by omega
              subst j
              apply representative_graph_transport 1119 (by decide)
              exact GroupedCase1119.no_ordered_weight_graph
  ·
    by_cases h1136 : j<1136
    ·
      by_cases h1128 : j<1128
      ·
        by_cases h1124 : j<1124
        ·
          by_cases h1122 : j<1122
          ·
            by_cases h1121 : j<1121
            ·
              have he : j=1120 := by omega
              subst j
              apply representative_graph_transport 1120 (by decide)
              exact GroupedCase1120.no_ordered_weight_graph
            ·
              have he : j=1121 := by omega
              subst j
              apply representative_graph_transport 1121 (by decide)
              exact GroupedCase1121.no_ordered_weight_graph
          ·
            by_cases h1123 : j<1123
            ·
              have he : j=1122 := by omega
              subst j
              apply representative_graph_transport 1122 (by decide)
              exact GroupedCase1122.no_ordered_weight_graph
            ·
              have he : j=1123 := by omega
              subst j
              apply representative_graph_transport 1123 (by decide)
              exact GroupedCase1123.no_ordered_weight_graph
        ·
          by_cases h1126 : j<1126
          ·
            by_cases h1125 : j<1125
            ·
              have he : j=1124 := by omega
              subst j
              apply representative_graph_transport 1124 (by decide)
              exact GroupedCase1124.no_ordered_weight_graph
            ·
              have he : j=1125 := by omega
              subst j
              apply representative_graph_transport 1125 (by decide)
              exact GroupedCase1125.no_ordered_weight_graph
          ·
            by_cases h1127 : j<1127
            ·
              have he : j=1126 := by omega
              subst j
              apply representative_graph_transport 1126 (by decide)
              exact GroupedCase1126.no_ordered_weight_graph
            ·
              have he : j=1127 := by omega
              subst j
              apply representative_graph_transport 1127 (by decide)
              exact GroupedCase1127.no_ordered_weight_graph
      ·
        by_cases h1132 : j<1132
        ·
          by_cases h1130 : j<1130
          ·
            by_cases h1129 : j<1129
            ·
              have he : j=1128 := by omega
              subst j
              apply representative_graph_transport 1128 (by decide)
              exact GroupedCase1128.no_ordered_weight_graph
            ·
              have he : j=1129 := by omega
              subst j
              apply representative_graph_transport 1129 (by decide)
              exact GroupedCase1129.no_ordered_weight_graph
          ·
            by_cases h1131 : j<1131
            ·
              have he : j=1130 := by omega
              subst j
              apply representative_graph_transport 1130 (by decide)
              exact GroupedCase1130.no_ordered_weight_graph
            ·
              have he : j=1131 := by omega
              subst j
              apply representative_graph_transport 1131 (by decide)
              exact GroupedCase1131.no_ordered_weight_graph
        ·
          by_cases h1134 : j<1134
          ·
            by_cases h1133 : j<1133
            ·
              have he : j=1132 := by omega
              subst j
              apply representative_graph_transport 1132 (by decide)
              exact GroupedCase1132.no_ordered_weight_graph
            ·
              have he : j=1133 := by omega
              subst j
              apply representative_graph_transport 1133 (by decide)
              exact GroupedCase1133.no_ordered_weight_graph
          ·
            by_cases h1135 : j<1135
            ·
              have he : j=1134 := by omega
              subst j
              apply representative_graph_transport 1134 (by decide)
              exact GroupedCase1134.no_ordered_weight_graph
            ·
              have he : j=1135 := by omega
              subst j
              apply representative_graph_transport 1135 (by decide)
              exact GroupedCase1135.no_ordered_weight_graph
    ·
      by_cases h1144 : j<1144
      ·
        by_cases h1140 : j<1140
        ·
          by_cases h1138 : j<1138
          ·
            by_cases h1137 : j<1137
            ·
              have he : j=1136 := by omega
              subst j
              apply representative_graph_transport 1136 (by decide)
              exact GroupedCase1136.no_ordered_weight_graph
            ·
              have he : j=1137 := by omega
              subst j
              apply representative_graph_transport 1137 (by decide)
              exact GroupedCase1137.no_ordered_weight_graph
          ·
            by_cases h1139 : j<1139
            ·
              have he : j=1138 := by omega
              subst j
              apply representative_graph_transport 1138 (by decide)
              exact GroupedCase1138.no_ordered_weight_graph
            ·
              have he : j=1139 := by omega
              subst j
              apply representative_graph_transport 1139 (by decide)
              exact GroupedCase1139.no_ordered_weight_graph
        ·
          by_cases h1142 : j<1142
          ·
            by_cases h1141 : j<1141
            ·
              have he : j=1140 := by omega
              subst j
              apply representative_graph_transport 1140 (by decide)
              exact GroupedCase1140.no_ordered_weight_graph
            ·
              have he : j=1141 := by omega
              subst j
              apply representative_graph_transport 1141 (by decide)
              exact GroupedCase1141.no_ordered_weight_graph
          ·
            by_cases h1143 : j<1143
            ·
              have he : j=1142 := by omega
              subst j
              apply representative_graph_transport 1142 (by decide)
              exact GroupedCase1142.no_ordered_weight_graph
            ·
              have he : j=1143 := by omega
              subst j
              apply representative_graph_transport 1143 (by decide)
              exact GroupedCase1143.no_ordered_weight_graph
      ·
        by_cases h1148 : j<1148
        ·
          by_cases h1146 : j<1146
          ·
            by_cases h1145 : j<1145
            ·
              have he : j=1144 := by omega
              subst j
              apply representative_graph_transport 1144 (by decide)
              exact GroupedCase1144.no_ordered_weight_graph
            ·
              have he : j=1145 := by omega
              subst j
              apply representative_graph_transport 1145 (by decide)
              exact GroupedCase1145.no_ordered_weight_graph
          ·
            by_cases h1147 : j<1147
            ·
              have he : j=1146 := by omega
              subst j
              apply representative_graph_transport 1146 (by decide)
              exact GroupedCase1146.no_ordered_weight_graph
            ·
              have he : j=1147 := by omega
              subst j
              apply representative_graph_transport 1147 (by decide)
              exact GroupedCase1147.no_ordered_weight_graph
        ·
          by_cases h1150 : j<1150
          ·
            by_cases h1149 : j<1149
            ·
              have he : j=1148 := by omega
              subst j
              apply representative_graph_transport 1148 (by decide)
              exact GroupedCase1148.no_ordered_weight_graph
            ·
              have he : j=1149 := by omega
              subst j
              apply representative_graph_transport 1149 (by decide)
              exact GroupedCase1149.no_ordered_weight_graph
          ·
            by_cases h1151 : j<1151
            ·
              have he : j=1150 := by omega
              subst j
              apply representative_graph_transport 1150 (by decide)
              exact GroupedCase1150.no_ordered_weight_graph
            ·
              have he : j=1151 := by omega
              subst j
              apply representative_graph_transport 1151 (by decide)
              exact GroupedCase1151.no_ordered_weight_graph
#print axioms no_saved_graphs_group017
end TanukiP62.SavedGraphCaseDispatch
