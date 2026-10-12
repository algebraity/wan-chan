import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows019
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group019 : SavedGraphsExcludedOn 1216 1280 := by
  intro j hlo hhi
  by_cases h1248 : j<1248
  ·
    by_cases h1232 : j<1232
    ·
      by_cases h1224 : j<1224
      ·
        by_cases h1220 : j<1220
        ·
          by_cases h1218 : j<1218
          ·
            by_cases h1217 : j<1217
            ·
              have he : j=1216 := by omega
              subst j
              apply representative_graph_transport 1216 (by decide)
              exact GroupedCase1216.no_ordered_weight_graph
            ·
              have he : j=1217 := by omega
              subst j
              apply representative_graph_transport 1217 (by decide)
              exact GroupedCase1217.no_ordered_weight_graph
          ·
            by_cases h1219 : j<1219
            ·
              have he : j=1218 := by omega
              subst j
              apply representative_graph_transport 1218 (by decide)
              exact GroupedCase1218.no_ordered_weight_graph
            ·
              have he : j=1219 := by omega
              subst j
              apply representative_graph_transport 1219 (by decide)
              exact GroupedCase1219.no_ordered_weight_graph
        ·
          by_cases h1222 : j<1222
          ·
            by_cases h1221 : j<1221
            ·
              have he : j=1220 := by omega
              subst j
              apply representative_graph_transport 1220 (by decide)
              exact GroupedCase1220.no_ordered_weight_graph
            ·
              have he : j=1221 := by omega
              subst j
              apply representative_graph_transport 1221 (by decide)
              exact GroupedCase1221.no_ordered_weight_graph
          ·
            by_cases h1223 : j<1223
            ·
              have he : j=1222 := by omega
              subst j
              apply representative_graph_transport 1222 (by decide)
              exact GroupedCase1222.no_ordered_weight_graph
            ·
              have he : j=1223 := by omega
              subst j
              apply representative_graph_transport 1223 (by decide)
              exact GroupedCase1223.no_ordered_weight_graph
      ·
        by_cases h1228 : j<1228
        ·
          by_cases h1226 : j<1226
          ·
            by_cases h1225 : j<1225
            ·
              have he : j=1224 := by omega
              subst j
              apply representative_graph_transport 1224 (by decide)
              exact GroupedCase1224.no_ordered_weight_graph
            ·
              have he : j=1225 := by omega
              subst j
              apply representative_graph_transport 1225 (by decide)
              exact GroupedCase1225.no_ordered_weight_graph
          ·
            by_cases h1227 : j<1227
            ·
              have he : j=1226 := by omega
              subst j
              apply representative_graph_transport 1226 (by decide)
              exact GroupedCase1226.no_ordered_weight_graph
            ·
              have he : j=1227 := by omega
              subst j
              apply representative_graph_transport 1227 (by decide)
              exact GroupedCase1227.no_ordered_weight_graph
        ·
          by_cases h1230 : j<1230
          ·
            by_cases h1229 : j<1229
            ·
              have he : j=1228 := by omega
              subst j
              apply representative_graph_transport 1228 (by decide)
              exact GroupedCase1228.no_ordered_weight_graph
            ·
              have he : j=1229 := by omega
              subst j
              apply representative_graph_transport 1229 (by decide)
              exact GroupedCase1229.no_ordered_weight_graph
          ·
            by_cases h1231 : j<1231
            ·
              have he : j=1230 := by omega
              subst j
              apply representative_graph_transport 1230 (by decide)
              exact GroupedCase1230.no_ordered_weight_graph
            ·
              have he : j=1231 := by omega
              subst j
              apply representative_graph_transport 1231 (by decide)
              exact GroupedCase1231.no_ordered_weight_graph
    ·
      by_cases h1240 : j<1240
      ·
        by_cases h1236 : j<1236
        ·
          by_cases h1234 : j<1234
          ·
            by_cases h1233 : j<1233
            ·
              have he : j=1232 := by omega
              subst j
              apply representative_graph_transport 1232 (by decide)
              exact GroupedCase1232.no_ordered_weight_graph
            ·
              have he : j=1233 := by omega
              subst j
              apply representative_graph_transport 1233 (by decide)
              exact GroupedCase1233.no_ordered_weight_graph
          ·
            by_cases h1235 : j<1235
            ·
              have he : j=1234 := by omega
              subst j
              apply representative_graph_transport 1234 (by decide)
              exact GroupedCase1234.no_ordered_weight_graph
            ·
              have he : j=1235 := by omega
              subst j
              apply representative_graph_transport 1235 (by decide)
              exact GroupedCase1235.no_ordered_weight_graph
        ·
          by_cases h1238 : j<1238
          ·
            by_cases h1237 : j<1237
            ·
              have he : j=1236 := by omega
              subst j
              apply representative_graph_transport 1236 (by decide)
              exact GroupedCase1236.no_ordered_weight_graph
            ·
              have he : j=1237 := by omega
              subst j
              apply representative_graph_transport 1237 (by decide)
              exact GroupedCase1237.no_ordered_weight_graph
          ·
            by_cases h1239 : j<1239
            ·
              have he : j=1238 := by omega
              subst j
              apply representative_graph_transport 1238 (by decide)
              exact GroupedCase1238.no_ordered_weight_graph
            ·
              have he : j=1239 := by omega
              subst j
              apply representative_graph_transport 1239 (by decide)
              exact GroupedCase1239.no_ordered_weight_graph
      ·
        by_cases h1244 : j<1244
        ·
          by_cases h1242 : j<1242
          ·
            by_cases h1241 : j<1241
            ·
              have he : j=1240 := by omega
              subst j
              apply representative_graph_transport 1240 (by decide)
              exact GroupedCase1240.no_ordered_weight_graph
            ·
              have he : j=1241 := by omega
              subst j
              apply representative_graph_transport 1241 (by decide)
              exact GroupedCase1241.no_ordered_weight_graph
          ·
            by_cases h1243 : j<1243
            ·
              have he : j=1242 := by omega
              subst j
              apply representative_graph_transport 1242 (by decide)
              exact GroupedCase1242.no_ordered_weight_graph
            ·
              have he : j=1243 := by omega
              subst j
              apply representative_graph_transport 1243 (by decide)
              exact GroupedCase1243.no_ordered_weight_graph
        ·
          by_cases h1246 : j<1246
          ·
            by_cases h1245 : j<1245
            ·
              have he : j=1244 := by omega
              subst j
              apply representative_graph_transport 1244 (by decide)
              exact GroupedCase1244.no_ordered_weight_graph
            ·
              have he : j=1245 := by omega
              subst j
              apply representative_graph_transport 1245 (by decide)
              exact GroupedCase1245.no_ordered_weight_graph
          ·
            by_cases h1247 : j<1247
            ·
              have he : j=1246 := by omega
              subst j
              apply representative_graph_transport 1246 (by decide)
              exact GroupedCase1246.no_ordered_weight_graph
            ·
              have he : j=1247 := by omega
              subst j
              apply representative_graph_transport 1247 (by decide)
              exact GroupedCase1247.no_ordered_weight_graph
  ·
    by_cases h1264 : j<1264
    ·
      by_cases h1256 : j<1256
      ·
        by_cases h1252 : j<1252
        ·
          by_cases h1250 : j<1250
          ·
            by_cases h1249 : j<1249
            ·
              have he : j=1248 := by omega
              subst j
              apply representative_graph_transport 1248 (by decide)
              exact GroupedCase1248.no_ordered_weight_graph
            ·
              have he : j=1249 := by omega
              subst j
              apply representative_graph_transport 1249 (by decide)
              exact GroupedCase1249.no_ordered_weight_graph
          ·
            by_cases h1251 : j<1251
            ·
              have he : j=1250 := by omega
              subst j
              apply representative_graph_transport 1250 (by decide)
              exact GroupedCase1250.no_ordered_weight_graph
            ·
              have he : j=1251 := by omega
              subst j
              apply representative_graph_transport 1251 (by decide)
              exact GroupedCase1251.no_ordered_weight_graph
        ·
          by_cases h1254 : j<1254
          ·
            by_cases h1253 : j<1253
            ·
              have he : j=1252 := by omega
              subst j
              apply representative_graph_transport 1252 (by decide)
              exact GroupedCase1252.no_ordered_weight_graph
            ·
              have he : j=1253 := by omega
              subst j
              apply representative_graph_transport 1253 (by decide)
              exact GroupedCase1253.no_ordered_weight_graph
          ·
            by_cases h1255 : j<1255
            ·
              have he : j=1254 := by omega
              subst j
              apply representative_graph_transport 1254 (by decide)
              exact GroupedCase1254.no_ordered_weight_graph
            ·
              have he : j=1255 := by omega
              subst j
              apply representative_graph_transport 1255 (by decide)
              exact GroupedCase1255.no_ordered_weight_graph
      ·
        by_cases h1260 : j<1260
        ·
          by_cases h1258 : j<1258
          ·
            by_cases h1257 : j<1257
            ·
              have he : j=1256 := by omega
              subst j
              apply representative_graph_transport 1256 (by decide)
              exact GroupedCase1256.no_ordered_weight_graph
            ·
              have he : j=1257 := by omega
              subst j
              apply representative_graph_transport 1257 (by decide)
              exact GroupedCase1257.no_ordered_weight_graph
          ·
            by_cases h1259 : j<1259
            ·
              have he : j=1258 := by omega
              subst j
              apply representative_graph_transport 1258 (by decide)
              exact GroupedCase1258.no_ordered_weight_graph
            ·
              have he : j=1259 := by omega
              subst j
              apply representative_graph_transport 1259 (by decide)
              exact GroupedCase1259.no_ordered_weight_graph
        ·
          by_cases h1262 : j<1262
          ·
            by_cases h1261 : j<1261
            ·
              have he : j=1260 := by omega
              subst j
              apply representative_graph_transport 1260 (by decide)
              exact GroupedCase1260.no_ordered_weight_graph
            ·
              have he : j=1261 := by omega
              subst j
              apply representative_graph_transport 1261 (by decide)
              exact GroupedCase1261.no_ordered_weight_graph
          ·
            by_cases h1263 : j<1263
            ·
              have he : j=1262 := by omega
              subst j
              apply representative_graph_transport 1262 (by decide)
              exact GroupedCase1262.no_ordered_weight_graph
            ·
              have he : j=1263 := by omega
              subst j
              apply representative_graph_transport 1263 (by decide)
              exact GroupedCase1263.no_ordered_weight_graph
    ·
      by_cases h1272 : j<1272
      ·
        by_cases h1268 : j<1268
        ·
          by_cases h1266 : j<1266
          ·
            by_cases h1265 : j<1265
            ·
              have he : j=1264 := by omega
              subst j
              apply representative_graph_transport 1264 (by decide)
              exact GroupedCase1264.no_ordered_weight_graph
            ·
              have he : j=1265 := by omega
              subst j
              apply representative_graph_transport 1265 (by decide)
              exact GroupedCase1265.no_ordered_weight_graph
          ·
            by_cases h1267 : j<1267
            ·
              have he : j=1266 := by omega
              subst j
              apply representative_graph_transport 1266 (by decide)
              exact GroupedCase1266.no_ordered_weight_graph
            ·
              have he : j=1267 := by omega
              subst j
              apply representative_graph_transport 1267 (by decide)
              exact GroupedCase1267.no_ordered_weight_graph
        ·
          by_cases h1270 : j<1270
          ·
            by_cases h1269 : j<1269
            ·
              have he : j=1268 := by omega
              subst j
              apply representative_graph_transport 1268 (by decide)
              exact GroupedCase1268.no_ordered_weight_graph
            ·
              have he : j=1269 := by omega
              subst j
              apply representative_graph_transport 1269 (by decide)
              exact GroupedCase1269.no_ordered_weight_graph
          ·
            by_cases h1271 : j<1271
            ·
              have he : j=1270 := by omega
              subst j
              apply representative_graph_transport 1270 (by decide)
              exact GroupedCase1270.no_ordered_weight_graph
            ·
              have he : j=1271 := by omega
              subst j
              apply representative_graph_transport 1271 (by decide)
              exact GroupedCase1271.no_ordered_weight_graph
      ·
        by_cases h1276 : j<1276
        ·
          by_cases h1274 : j<1274
          ·
            by_cases h1273 : j<1273
            ·
              have he : j=1272 := by omega
              subst j
              apply representative_graph_transport 1272 (by decide)
              exact GroupedCase1272.no_ordered_weight_graph
            ·
              have he : j=1273 := by omega
              subst j
              apply representative_graph_transport 1273 (by decide)
              exact GroupedCase1273.no_ordered_weight_graph
          ·
            by_cases h1275 : j<1275
            ·
              have he : j=1274 := by omega
              subst j
              apply representative_graph_transport 1274 (by decide)
              exact GroupedCase1274.no_ordered_weight_graph
            ·
              have he : j=1275 := by omega
              subst j
              apply representative_graph_transport 1275 (by decide)
              exact GroupedCase1275.no_ordered_weight_graph
        ·
          by_cases h1278 : j<1278
          ·
            by_cases h1277 : j<1277
            ·
              have he : j=1276 := by omega
              subst j
              apply representative_graph_transport 1276 (by decide)
              exact GroupedCase1276.no_ordered_weight_graph
            ·
              have he : j=1277 := by omega
              subst j
              apply representative_graph_transport 1277 (by decide)
              exact GroupedCase1277.no_ordered_weight_graph
          ·
            by_cases h1279 : j<1279
            ·
              have he : j=1278 := by omega
              subst j
              apply representative_graph_transport 1278 (by decide)
              exact GroupedCase1278.no_ordered_weight_graph
            ·
              have he : j=1279 := by omega
              subst j
              apply representative_graph_transport 1279 (by decide)
              exact GroupedCase1279.no_ordered_weight_graph
#print axioms no_saved_graphs_group019
end TanukiP62.SavedGraphCaseDispatch
