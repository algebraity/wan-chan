import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows020
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group020 : SavedGraphsExcludedOn 1280 1344 := by
  intro j hlo hhi
  by_cases h1312 : j<1312
  ·
    by_cases h1296 : j<1296
    ·
      by_cases h1288 : j<1288
      ·
        by_cases h1284 : j<1284
        ·
          by_cases h1282 : j<1282
          ·
            by_cases h1281 : j<1281
            ·
              have he : j=1280 := by omega
              subst j
              apply representative_graph_transport 1280 (by decide)
              exact GroupedCase1280.no_ordered_weight_graph
            ·
              have he : j=1281 := by omega
              subst j
              apply representative_graph_transport 1281 (by decide)
              exact GroupedCase1281.no_ordered_weight_graph
          ·
            by_cases h1283 : j<1283
            ·
              have he : j=1282 := by omega
              subst j
              apply representative_graph_transport 1282 (by decide)
              exact GroupedCase1282.no_ordered_weight_graph
            ·
              have he : j=1283 := by omega
              subst j
              apply representative_graph_transport 1283 (by decide)
              exact GroupedCase1283.no_ordered_weight_graph
        ·
          by_cases h1286 : j<1286
          ·
            by_cases h1285 : j<1285
            ·
              have he : j=1284 := by omega
              subst j
              apply representative_graph_transport 1284 (by decide)
              exact GroupedCase1284.no_ordered_weight_graph
            ·
              have he : j=1285 := by omega
              subst j
              apply representative_graph_transport 1285 (by decide)
              exact GroupedCase1285.no_ordered_weight_graph
          ·
            by_cases h1287 : j<1287
            ·
              have he : j=1286 := by omega
              subst j
              apply representative_graph_transport 1286 (by decide)
              exact GroupedCase1286.no_ordered_weight_graph
            ·
              have he : j=1287 := by omega
              subst j
              apply representative_graph_transport 1287 (by decide)
              exact GroupedCase1287.no_ordered_weight_graph
      ·
        by_cases h1292 : j<1292
        ·
          by_cases h1290 : j<1290
          ·
            by_cases h1289 : j<1289
            ·
              have he : j=1288 := by omega
              subst j
              apply representative_graph_transport 1288 (by decide)
              exact GroupedCase1288.no_ordered_weight_graph
            ·
              have he : j=1289 := by omega
              subst j
              apply representative_graph_transport 1289 (by decide)
              exact GroupedCase1289.no_ordered_weight_graph
          ·
            by_cases h1291 : j<1291
            ·
              have he : j=1290 := by omega
              subst j
              apply representative_graph_transport 1290 (by decide)
              exact GroupedCase1290.no_ordered_weight_graph
            ·
              have he : j=1291 := by omega
              subst j
              apply representative_graph_transport 1291 (by decide)
              exact GroupedCase1291.no_ordered_weight_graph
        ·
          by_cases h1294 : j<1294
          ·
            by_cases h1293 : j<1293
            ·
              have he : j=1292 := by omega
              subst j
              apply representative_graph_transport 1292 (by decide)
              exact GroupedCase1292.no_ordered_weight_graph
            ·
              have he : j=1293 := by omega
              subst j
              apply representative_graph_transport 1293 (by decide)
              exact GroupedCase1293.no_ordered_weight_graph
          ·
            by_cases h1295 : j<1295
            ·
              have he : j=1294 := by omega
              subst j
              apply representative_graph_transport 1294 (by decide)
              exact GroupedCase1294.no_ordered_weight_graph
            ·
              have he : j=1295 := by omega
              subst j
              apply representative_graph_transport 1295 (by decide)
              exact GroupedCase1295.no_ordered_weight_graph
    ·
      by_cases h1304 : j<1304
      ·
        by_cases h1300 : j<1300
        ·
          by_cases h1298 : j<1298
          ·
            by_cases h1297 : j<1297
            ·
              have he : j=1296 := by omega
              subst j
              apply representative_graph_transport 1296 (by decide)
              exact GroupedCase1296.no_ordered_weight_graph
            ·
              have he : j=1297 := by omega
              subst j
              apply representative_graph_transport 1297 (by decide)
              exact GroupedCase1297.no_ordered_weight_graph
          ·
            by_cases h1299 : j<1299
            ·
              have he : j=1298 := by omega
              subst j
              apply representative_graph_transport 1298 (by decide)
              exact GroupedCase1298.no_ordered_weight_graph
            ·
              have he : j=1299 := by omega
              subst j
              apply representative_graph_transport 1299 (by decide)
              exact GroupedCase1299.no_ordered_weight_graph
        ·
          by_cases h1302 : j<1302
          ·
            by_cases h1301 : j<1301
            ·
              have he : j=1300 := by omega
              subst j
              apply representative_graph_transport 1300 (by decide)
              exact GroupedCase1300.no_ordered_weight_graph
            ·
              have he : j=1301 := by omega
              subst j
              apply representative_graph_transport 1301 (by decide)
              exact GroupedCase1301.no_ordered_weight_graph
          ·
            by_cases h1303 : j<1303
            ·
              have he : j=1302 := by omega
              subst j
              apply representative_graph_transport 1302 (by decide)
              exact GroupedCase1302.no_ordered_weight_graph
            ·
              have he : j=1303 := by omega
              subst j
              apply representative_graph_transport 1303 (by decide)
              exact GroupedCase1303.no_ordered_weight_graph
      ·
        by_cases h1308 : j<1308
        ·
          by_cases h1306 : j<1306
          ·
            by_cases h1305 : j<1305
            ·
              have he : j=1304 := by omega
              subst j
              apply representative_graph_transport 1304 (by decide)
              exact GroupedCase1304.no_ordered_weight_graph
            ·
              have he : j=1305 := by omega
              subst j
              apply representative_graph_transport 1305 (by decide)
              exact GroupedCase1305.no_ordered_weight_graph
          ·
            by_cases h1307 : j<1307
            ·
              have he : j=1306 := by omega
              subst j
              apply representative_graph_transport 1306 (by decide)
              exact GroupedCase1306.no_ordered_weight_graph
            ·
              have he : j=1307 := by omega
              subst j
              apply representative_graph_transport 1307 (by decide)
              exact GroupedCase1307.no_ordered_weight_graph
        ·
          by_cases h1310 : j<1310
          ·
            by_cases h1309 : j<1309
            ·
              have he : j=1308 := by omega
              subst j
              apply representative_graph_transport 1308 (by decide)
              exact GroupedCase1308.no_ordered_weight_graph
            ·
              have he : j=1309 := by omega
              subst j
              apply representative_graph_transport 1309 (by decide)
              exact GroupedCase1309.no_ordered_weight_graph
          ·
            by_cases h1311 : j<1311
            ·
              have he : j=1310 := by omega
              subst j
              apply representative_graph_transport 1310 (by decide)
              exact GroupedCase1310.no_ordered_weight_graph
            ·
              have he : j=1311 := by omega
              subst j
              apply representative_graph_transport 1311 (by decide)
              exact GroupedCase1311.no_ordered_weight_graph
  ·
    by_cases h1328 : j<1328
    ·
      by_cases h1320 : j<1320
      ·
        by_cases h1316 : j<1316
        ·
          by_cases h1314 : j<1314
          ·
            by_cases h1313 : j<1313
            ·
              have he : j=1312 := by omega
              subst j
              apply representative_graph_transport 1312 (by decide)
              exact GroupedCase1312.no_ordered_weight_graph
            ·
              have he : j=1313 := by omega
              subst j
              apply representative_graph_transport 1313 (by decide)
              exact GroupedCase1313.no_ordered_weight_graph
          ·
            by_cases h1315 : j<1315
            ·
              have he : j=1314 := by omega
              subst j
              apply representative_graph_transport 1314 (by decide)
              exact GroupedCase1314.no_ordered_weight_graph
            ·
              have he : j=1315 := by omega
              subst j
              apply representative_graph_transport 1315 (by decide)
              exact GroupedCase1315.no_ordered_weight_graph
        ·
          by_cases h1318 : j<1318
          ·
            by_cases h1317 : j<1317
            ·
              have he : j=1316 := by omega
              subst j
              apply representative_graph_transport 1316 (by decide)
              exact GroupedCase1316.no_ordered_weight_graph
            ·
              have he : j=1317 := by omega
              subst j
              apply representative_graph_transport 1317 (by decide)
              exact GroupedCase1317.no_ordered_weight_graph
          ·
            by_cases h1319 : j<1319
            ·
              have he : j=1318 := by omega
              subst j
              apply representative_graph_transport 1318 (by decide)
              exact GroupedCase1318.no_ordered_weight_graph
            ·
              have he : j=1319 := by omega
              subst j
              apply representative_graph_transport 1319 (by decide)
              exact GroupedCase1319.no_ordered_weight_graph
      ·
        by_cases h1324 : j<1324
        ·
          by_cases h1322 : j<1322
          ·
            by_cases h1321 : j<1321
            ·
              have he : j=1320 := by omega
              subst j
              apply representative_graph_transport 1320 (by decide)
              exact GroupedCase1320.no_ordered_weight_graph
            ·
              have he : j=1321 := by omega
              subst j
              apply representative_graph_transport 1321 (by decide)
              exact GroupedCase1321.no_ordered_weight_graph
          ·
            by_cases h1323 : j<1323
            ·
              have he : j=1322 := by omega
              subst j
              apply representative_graph_transport 1322 (by decide)
              exact GroupedCase1322.no_ordered_weight_graph
            ·
              have he : j=1323 := by omega
              subst j
              apply representative_graph_transport 1323 (by decide)
              exact GroupedCase1323.no_ordered_weight_graph
        ·
          by_cases h1326 : j<1326
          ·
            by_cases h1325 : j<1325
            ·
              have he : j=1324 := by omega
              subst j
              apply representative_graph_transport 1324 (by decide)
              exact GroupedCase1324.no_ordered_weight_graph
            ·
              have he : j=1325 := by omega
              subst j
              apply representative_graph_transport 1325 (by decide)
              exact GroupedCase1325.no_ordered_weight_graph
          ·
            by_cases h1327 : j<1327
            ·
              have he : j=1326 := by omega
              subst j
              apply representative_graph_transport 1326 (by decide)
              exact GroupedCase1326.no_ordered_weight_graph
            ·
              have he : j=1327 := by omega
              subst j
              apply representative_graph_transport 1327 (by decide)
              exact GroupedCase1327.no_ordered_weight_graph
    ·
      by_cases h1336 : j<1336
      ·
        by_cases h1332 : j<1332
        ·
          by_cases h1330 : j<1330
          ·
            by_cases h1329 : j<1329
            ·
              have he : j=1328 := by omega
              subst j
              apply representative_graph_transport 1328 (by decide)
              exact GroupedCase1328.no_ordered_weight_graph
            ·
              have he : j=1329 := by omega
              subst j
              apply representative_graph_transport 1329 (by decide)
              exact GroupedCase1329.no_ordered_weight_graph
          ·
            by_cases h1331 : j<1331
            ·
              have he : j=1330 := by omega
              subst j
              apply representative_graph_transport 1330 (by decide)
              exact GroupedCase1330.no_ordered_weight_graph
            ·
              have he : j=1331 := by omega
              subst j
              apply representative_graph_transport 1331 (by decide)
              exact GroupedCase1331.no_ordered_weight_graph
        ·
          by_cases h1334 : j<1334
          ·
            by_cases h1333 : j<1333
            ·
              have he : j=1332 := by omega
              subst j
              apply representative_graph_transport 1332 (by decide)
              exact GroupedCase1332.no_ordered_weight_graph
            ·
              have he : j=1333 := by omega
              subst j
              apply representative_graph_transport 1333 (by decide)
              exact GroupedCase1333.no_ordered_weight_graph
          ·
            by_cases h1335 : j<1335
            ·
              have he : j=1334 := by omega
              subst j
              apply representative_graph_transport 1334 (by decide)
              exact GroupedCase1334.no_ordered_weight_graph
            ·
              have he : j=1335 := by omega
              subst j
              apply representative_graph_transport 1335 (by decide)
              exact GroupedCase1335.no_ordered_weight_graph
      ·
        by_cases h1340 : j<1340
        ·
          by_cases h1338 : j<1338
          ·
            by_cases h1337 : j<1337
            ·
              have he : j=1336 := by omega
              subst j
              apply representative_graph_transport 1336 (by decide)
              exact GroupedCase1336.no_ordered_weight_graph
            ·
              have he : j=1337 := by omega
              subst j
              apply representative_graph_transport 1337 (by decide)
              exact GroupedCase1337.no_ordered_weight_graph
          ·
            by_cases h1339 : j<1339
            ·
              have he : j=1338 := by omega
              subst j
              apply representative_graph_transport 1338 (by decide)
              exact GroupedCase1338.no_ordered_weight_graph
            ·
              have he : j=1339 := by omega
              subst j
              apply representative_graph_transport 1339 (by decide)
              exact GroupedCase1339.no_ordered_weight_graph
        ·
          by_cases h1342 : j<1342
          ·
            by_cases h1341 : j<1341
            ·
              have he : j=1340 := by omega
              subst j
              apply representative_graph_transport 1340 (by decide)
              exact GroupedCase1340.no_ordered_weight_graph
            ·
              have he : j=1341 := by omega
              subst j
              apply representative_graph_transport 1341 (by decide)
              exact GroupedCase1341.no_ordered_weight_graph
          ·
            by_cases h1343 : j<1343
            ·
              have he : j=1342 := by omega
              subst j
              apply representative_graph_transport 1342 (by decide)
              exact GroupedCase1342.no_ordered_weight_graph
            ·
              have he : j=1343 := by omega
              subst j
              apply representative_graph_transport 1343 (by decide)
              exact GroupedCase1343.no_ordered_weight_graph
#print axioms no_saved_graphs_group020
end TanukiP62.SavedGraphCaseDispatch
