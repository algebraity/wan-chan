import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows018
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group018 : SavedGraphsExcludedOn 1152 1216 := by
  intro j hlo hhi
  by_cases h1184 : j<1184
  ·
    by_cases h1168 : j<1168
    ·
      by_cases h1160 : j<1160
      ·
        by_cases h1156 : j<1156
        ·
          by_cases h1154 : j<1154
          ·
            by_cases h1153 : j<1153
            ·
              have he : j=1152 := by omega
              subst j
              apply representative_graph_transport 1152 (by decide)
              exact GroupedCase1152.no_ordered_weight_graph
            ·
              have he : j=1153 := by omega
              subst j
              apply representative_graph_transport 1153 (by decide)
              exact GroupedCase1153.no_ordered_weight_graph
          ·
            by_cases h1155 : j<1155
            ·
              have he : j=1154 := by omega
              subst j
              apply representative_graph_transport 1154 (by decide)
              exact GroupedCase1154.no_ordered_weight_graph
            ·
              have he : j=1155 := by omega
              subst j
              apply representative_graph_transport 1155 (by decide)
              exact GroupedCase1155.no_ordered_weight_graph
        ·
          by_cases h1158 : j<1158
          ·
            by_cases h1157 : j<1157
            ·
              have he : j=1156 := by omega
              subst j
              apply representative_graph_transport 1156 (by decide)
              exact GroupedCase1156.no_ordered_weight_graph
            ·
              have he : j=1157 := by omega
              subst j
              apply representative_graph_transport 1157 (by decide)
              exact GroupedCase1157.no_ordered_weight_graph
          ·
            by_cases h1159 : j<1159
            ·
              have he : j=1158 := by omega
              subst j
              apply representative_graph_transport 1158 (by decide)
              exact GroupedCase1158.no_ordered_weight_graph
            ·
              have he : j=1159 := by omega
              subst j
              apply representative_graph_transport 1159 (by decide)
              exact GroupedCase1159.no_ordered_weight_graph
      ·
        by_cases h1164 : j<1164
        ·
          by_cases h1162 : j<1162
          ·
            by_cases h1161 : j<1161
            ·
              have he : j=1160 := by omega
              subst j
              apply representative_graph_transport 1160 (by decide)
              exact GroupedCase1160.no_ordered_weight_graph
            ·
              have he : j=1161 := by omega
              subst j
              apply representative_graph_transport 1161 (by decide)
              exact GroupedCase1161.no_ordered_weight_graph
          ·
            by_cases h1163 : j<1163
            ·
              have he : j=1162 := by omega
              subst j
              apply representative_graph_transport 1162 (by decide)
              exact GroupedCase1162.no_ordered_weight_graph
            ·
              have he : j=1163 := by omega
              subst j
              apply representative_graph_transport 1163 (by decide)
              exact GroupedCase1163.no_ordered_weight_graph
        ·
          by_cases h1166 : j<1166
          ·
            by_cases h1165 : j<1165
            ·
              have he : j=1164 := by omega
              subst j
              apply representative_graph_transport 1164 (by decide)
              exact GroupedCase1164.no_ordered_weight_graph
            ·
              have he : j=1165 := by omega
              subst j
              apply representative_graph_transport 1165 (by decide)
              exact GroupedCase1165.no_ordered_weight_graph
          ·
            by_cases h1167 : j<1167
            ·
              have he : j=1166 := by omega
              subst j
              apply representative_graph_transport 1166 (by decide)
              exact GroupedCase1166.no_ordered_weight_graph
            ·
              have he : j=1167 := by omega
              subst j
              apply representative_graph_transport 1167 (by decide)
              exact GroupedCase1167.no_ordered_weight_graph
    ·
      by_cases h1176 : j<1176
      ·
        by_cases h1172 : j<1172
        ·
          by_cases h1170 : j<1170
          ·
            by_cases h1169 : j<1169
            ·
              have he : j=1168 := by omega
              subst j
              apply representative_graph_transport 1168 (by decide)
              exact GroupedCase1168.no_ordered_weight_graph
            ·
              have he : j=1169 := by omega
              subst j
              apply representative_graph_transport 1169 (by decide)
              exact GroupedCase1169.no_ordered_weight_graph
          ·
            by_cases h1171 : j<1171
            ·
              have he : j=1170 := by omega
              subst j
              apply representative_graph_transport 1170 (by decide)
              exact GroupedCase1170.no_ordered_weight_graph
            ·
              have he : j=1171 := by omega
              subst j
              apply representative_graph_transport 1171 (by decide)
              exact GroupedCase1171.no_ordered_weight_graph
        ·
          by_cases h1174 : j<1174
          ·
            by_cases h1173 : j<1173
            ·
              have he : j=1172 := by omega
              subst j
              apply representative_graph_transport 1172 (by decide)
              exact GroupedCase1172.no_ordered_weight_graph
            ·
              have he : j=1173 := by omega
              subst j
              apply representative_graph_transport 1173 (by decide)
              exact GroupedCase1173.no_ordered_weight_graph
          ·
            by_cases h1175 : j<1175
            ·
              have he : j=1174 := by omega
              subst j
              apply representative_graph_transport 1174 (by decide)
              exact GroupedCase1174.no_ordered_weight_graph
            ·
              have he : j=1175 := by omega
              subst j
              apply representative_graph_transport 1175 (by decide)
              exact GroupedCase1175.no_ordered_weight_graph
      ·
        by_cases h1180 : j<1180
        ·
          by_cases h1178 : j<1178
          ·
            by_cases h1177 : j<1177
            ·
              have he : j=1176 := by omega
              subst j
              apply representative_graph_transport 1176 (by decide)
              exact GroupedCase1176.no_ordered_weight_graph
            ·
              have he : j=1177 := by omega
              subst j
              apply representative_graph_transport 1177 (by decide)
              exact GroupedCase1177.no_ordered_weight_graph
          ·
            by_cases h1179 : j<1179
            ·
              have he : j=1178 := by omega
              subst j
              apply representative_graph_transport 1178 (by decide)
              exact GroupedCase1178.no_ordered_weight_graph
            ·
              have he : j=1179 := by omega
              subst j
              apply representative_graph_transport 1179 (by decide)
              exact GroupedCase1179.no_ordered_weight_graph
        ·
          by_cases h1182 : j<1182
          ·
            by_cases h1181 : j<1181
            ·
              have he : j=1180 := by omega
              subst j
              apply representative_graph_transport 1180 (by decide)
              exact GroupedCase1180.no_ordered_weight_graph
            ·
              have he : j=1181 := by omega
              subst j
              apply representative_graph_transport 1181 (by decide)
              exact GroupedCase1181.no_ordered_weight_graph
          ·
            by_cases h1183 : j<1183
            ·
              have he : j=1182 := by omega
              subst j
              apply representative_graph_transport 1182 (by decide)
              exact GroupedCase1182.no_ordered_weight_graph
            ·
              have he : j=1183 := by omega
              subst j
              apply representative_graph_transport 1183 (by decide)
              exact GroupedCase1183.no_ordered_weight_graph
  ·
    by_cases h1200 : j<1200
    ·
      by_cases h1192 : j<1192
      ·
        by_cases h1188 : j<1188
        ·
          by_cases h1186 : j<1186
          ·
            by_cases h1185 : j<1185
            ·
              have he : j=1184 := by omega
              subst j
              apply representative_graph_transport 1184 (by decide)
              exact GroupedCase1184.no_ordered_weight_graph
            ·
              have he : j=1185 := by omega
              subst j
              apply representative_graph_transport 1185 (by decide)
              exact GroupedCase1185.no_ordered_weight_graph
          ·
            by_cases h1187 : j<1187
            ·
              have he : j=1186 := by omega
              subst j
              apply representative_graph_transport 1186 (by decide)
              exact GroupedCase1186.no_ordered_weight_graph
            ·
              have he : j=1187 := by omega
              subst j
              apply representative_graph_transport 1187 (by decide)
              exact GroupedCase1187.no_ordered_weight_graph
        ·
          by_cases h1190 : j<1190
          ·
            by_cases h1189 : j<1189
            ·
              have he : j=1188 := by omega
              subst j
              apply representative_graph_transport 1188 (by decide)
              exact GroupedCase1188.no_ordered_weight_graph
            ·
              have he : j=1189 := by omega
              subst j
              apply representative_graph_transport 1189 (by decide)
              exact GroupedCase1189.no_ordered_weight_graph
          ·
            by_cases h1191 : j<1191
            ·
              have he : j=1190 := by omega
              subst j
              apply representative_graph_transport 1190 (by decide)
              exact GroupedCase1190.no_ordered_weight_graph
            ·
              have he : j=1191 := by omega
              subst j
              apply representative_graph_transport 1191 (by decide)
              exact GroupedCase1191.no_ordered_weight_graph
      ·
        by_cases h1196 : j<1196
        ·
          by_cases h1194 : j<1194
          ·
            by_cases h1193 : j<1193
            ·
              have he : j=1192 := by omega
              subst j
              apply representative_graph_transport 1192 (by decide)
              exact GroupedCase1192.no_ordered_weight_graph
            ·
              have he : j=1193 := by omega
              subst j
              apply representative_graph_transport 1193 (by decide)
              exact GroupedCase1193.no_ordered_weight_graph
          ·
            by_cases h1195 : j<1195
            ·
              have he : j=1194 := by omega
              subst j
              apply representative_graph_transport 1194 (by decide)
              exact GroupedCase1194.no_ordered_weight_graph
            ·
              have he : j=1195 := by omega
              subst j
              apply representative_graph_transport 1195 (by decide)
              exact GroupedCase1195.no_ordered_weight_graph
        ·
          by_cases h1198 : j<1198
          ·
            by_cases h1197 : j<1197
            ·
              have he : j=1196 := by omega
              subst j
              apply representative_graph_transport 1196 (by decide)
              exact GroupedCase1196.no_ordered_weight_graph
            ·
              have he : j=1197 := by omega
              subst j
              apply representative_graph_transport 1197 (by decide)
              exact GroupedCase1197.no_ordered_weight_graph
          ·
            by_cases h1199 : j<1199
            ·
              have he : j=1198 := by omega
              subst j
              apply representative_graph_transport 1198 (by decide)
              exact GroupedCase1198.no_ordered_weight_graph
            ·
              have he : j=1199 := by omega
              subst j
              apply representative_graph_transport 1199 (by decide)
              exact GroupedCase1199.no_ordered_weight_graph
    ·
      by_cases h1208 : j<1208
      ·
        by_cases h1204 : j<1204
        ·
          by_cases h1202 : j<1202
          ·
            by_cases h1201 : j<1201
            ·
              have he : j=1200 := by omega
              subst j
              apply representative_graph_transport 1200 (by decide)
              exact GroupedCase1200.no_ordered_weight_graph
            ·
              have he : j=1201 := by omega
              subst j
              apply representative_graph_transport 1201 (by decide)
              exact GroupedCase1201.no_ordered_weight_graph
          ·
            by_cases h1203 : j<1203
            ·
              have he : j=1202 := by omega
              subst j
              apply representative_graph_transport 1202 (by decide)
              exact GroupedCase1202.no_ordered_weight_graph
            ·
              have he : j=1203 := by omega
              subst j
              apply representative_graph_transport 1203 (by decide)
              exact GroupedCase1203.no_ordered_weight_graph
        ·
          by_cases h1206 : j<1206
          ·
            by_cases h1205 : j<1205
            ·
              have he : j=1204 := by omega
              subst j
              apply representative_graph_transport 1204 (by decide)
              exact GroupedCase1204.no_ordered_weight_graph
            ·
              have he : j=1205 := by omega
              subst j
              apply representative_graph_transport 1205 (by decide)
              exact GroupedCase1205.no_ordered_weight_graph
          ·
            by_cases h1207 : j<1207
            ·
              have he : j=1206 := by omega
              subst j
              apply representative_graph_transport 1206 (by decide)
              exact GroupedCase1206.no_ordered_weight_graph
            ·
              have he : j=1207 := by omega
              subst j
              apply representative_graph_transport 1207 (by decide)
              exact GroupedCase1207.no_ordered_weight_graph
      ·
        by_cases h1212 : j<1212
        ·
          by_cases h1210 : j<1210
          ·
            by_cases h1209 : j<1209
            ·
              have he : j=1208 := by omega
              subst j
              apply representative_graph_transport 1208 (by decide)
              exact GroupedCase1208.no_ordered_weight_graph
            ·
              have he : j=1209 := by omega
              subst j
              apply representative_graph_transport 1209 (by decide)
              exact GroupedCase1209.no_ordered_weight_graph
          ·
            by_cases h1211 : j<1211
            ·
              have he : j=1210 := by omega
              subst j
              apply representative_graph_transport 1210 (by decide)
              exact GroupedCase1210.no_ordered_weight_graph
            ·
              have he : j=1211 := by omega
              subst j
              apply representative_graph_transport 1211 (by decide)
              exact GroupedCase1211.no_ordered_weight_graph
        ·
          by_cases h1214 : j<1214
          ·
            by_cases h1213 : j<1213
            ·
              have he : j=1212 := by omega
              subst j
              apply representative_graph_transport 1212 (by decide)
              exact GroupedCase1212.no_ordered_weight_graph
            ·
              have he : j=1213 := by omega
              subst j
              apply representative_graph_transport 1213 (by decide)
              exact GroupedCase1213.no_ordered_weight_graph
          ·
            by_cases h1215 : j<1215
            ·
              have he : j=1214 := by omega
              subst j
              apply representative_graph_transport 1214 (by decide)
              exact GroupedCase1214.no_ordered_weight_graph
            ·
              have he : j=1215 := by omega
              subst j
              apply representative_graph_transport 1215 (by decide)
              exact GroupedCase1215.no_ordered_weight_graph
#print axioms no_saved_graphs_group018
end TanukiP62.SavedGraphCaseDispatch
