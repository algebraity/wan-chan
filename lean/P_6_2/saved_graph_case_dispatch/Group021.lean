import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows021
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group021 : SavedGraphsExcludedOn 1344 1408 := by
  intro j hlo hhi
  by_cases h1376 : j<1376
  ·
    by_cases h1360 : j<1360
    ·
      by_cases h1352 : j<1352
      ·
        by_cases h1348 : j<1348
        ·
          by_cases h1346 : j<1346
          ·
            by_cases h1345 : j<1345
            ·
              have he : j=1344 := by omega
              subst j
              apply representative_graph_transport 1344 (by decide)
              exact GroupedCase1344.no_ordered_weight_graph
            ·
              have he : j=1345 := by omega
              subst j
              apply representative_graph_transport 1345 (by decide)
              exact GroupedCase1345.no_ordered_weight_graph
          ·
            by_cases h1347 : j<1347
            ·
              have he : j=1346 := by omega
              subst j
              apply representative_graph_transport 1346 (by decide)
              exact GroupedCase1346.no_ordered_weight_graph
            ·
              have he : j=1347 := by omega
              subst j
              apply representative_graph_transport 1347 (by decide)
              exact GroupedCase1347.no_ordered_weight_graph
        ·
          by_cases h1350 : j<1350
          ·
            by_cases h1349 : j<1349
            ·
              have he : j=1348 := by omega
              subst j
              apply representative_graph_transport 1348 (by decide)
              exact GroupedCase1348.no_ordered_weight_graph
            ·
              have he : j=1349 := by omega
              subst j
              apply representative_graph_transport 1349 (by decide)
              exact GroupedCase1349.no_ordered_weight_graph
          ·
            by_cases h1351 : j<1351
            ·
              have he : j=1350 := by omega
              subst j
              apply representative_graph_transport 1350 (by decide)
              exact GroupedCase1350.no_ordered_weight_graph
            ·
              have he : j=1351 := by omega
              subst j
              apply representative_graph_transport 1351 (by decide)
              exact GroupedCase1351.no_ordered_weight_graph
      ·
        by_cases h1356 : j<1356
        ·
          by_cases h1354 : j<1354
          ·
            by_cases h1353 : j<1353
            ·
              have he : j=1352 := by omega
              subst j
              apply representative_graph_transport 1352 (by decide)
              exact GroupedCase1352.no_ordered_weight_graph
            ·
              have he : j=1353 := by omega
              subst j
              apply representative_graph_transport 1353 (by decide)
              exact GroupedCase1353.no_ordered_weight_graph
          ·
            by_cases h1355 : j<1355
            ·
              have he : j=1354 := by omega
              subst j
              apply representative_graph_transport 1354 (by decide)
              exact GroupedCase1354.no_ordered_weight_graph
            ·
              have he : j=1355 := by omega
              subst j
              apply representative_graph_transport 1355 (by decide)
              exact GroupedCase1355.no_ordered_weight_graph
        ·
          by_cases h1358 : j<1358
          ·
            by_cases h1357 : j<1357
            ·
              have he : j=1356 := by omega
              subst j
              apply representative_graph_transport 1356 (by decide)
              exact GroupedCase1356.no_ordered_weight_graph
            ·
              have he : j=1357 := by omega
              subst j
              apply representative_graph_transport 1357 (by decide)
              exact GroupedCase1357.no_ordered_weight_graph
          ·
            by_cases h1359 : j<1359
            ·
              have he : j=1358 := by omega
              subst j
              apply representative_graph_transport 1358 (by decide)
              exact GroupedCase1358.no_ordered_weight_graph
            ·
              have he : j=1359 := by omega
              subst j
              apply representative_graph_transport 1359 (by decide)
              exact GroupedCase1359.no_ordered_weight_graph
    ·
      by_cases h1368 : j<1368
      ·
        by_cases h1364 : j<1364
        ·
          by_cases h1362 : j<1362
          ·
            by_cases h1361 : j<1361
            ·
              have he : j=1360 := by omega
              subst j
              apply representative_graph_transport 1360 (by decide)
              exact GroupedCase1360.no_ordered_weight_graph
            ·
              have he : j=1361 := by omega
              subst j
              apply representative_graph_transport 1361 (by decide)
              exact GroupedCase1361.no_ordered_weight_graph
          ·
            by_cases h1363 : j<1363
            ·
              have he : j=1362 := by omega
              subst j
              apply representative_graph_transport 1362 (by decide)
              exact GroupedCase1362.no_ordered_weight_graph
            ·
              have he : j=1363 := by omega
              subst j
              apply representative_graph_transport 1363 (by decide)
              exact GroupedCase1363.no_ordered_weight_graph
        ·
          by_cases h1366 : j<1366
          ·
            by_cases h1365 : j<1365
            ·
              have he : j=1364 := by omega
              subst j
              apply representative_graph_transport 1364 (by decide)
              exact GroupedCase1364.no_ordered_weight_graph
            ·
              have he : j=1365 := by omega
              subst j
              apply representative_graph_transport 1365 (by decide)
              exact GroupedCase1365.no_ordered_weight_graph
          ·
            by_cases h1367 : j<1367
            ·
              have he : j=1366 := by omega
              subst j
              apply representative_graph_transport 1366 (by decide)
              exact GroupedCase1366.no_ordered_weight_graph
            ·
              have he : j=1367 := by omega
              subst j
              apply representative_graph_transport 1367 (by decide)
              exact GroupedCase1367.no_ordered_weight_graph
      ·
        by_cases h1372 : j<1372
        ·
          by_cases h1370 : j<1370
          ·
            by_cases h1369 : j<1369
            ·
              have he : j=1368 := by omega
              subst j
              apply representative_graph_transport 1368 (by decide)
              exact GroupedCase1368.no_ordered_weight_graph
            ·
              have he : j=1369 := by omega
              subst j
              apply representative_graph_transport 1369 (by decide)
              exact GroupedCase1369.no_ordered_weight_graph
          ·
            by_cases h1371 : j<1371
            ·
              have he : j=1370 := by omega
              subst j
              apply representative_graph_transport 1370 (by decide)
              exact GroupedCase1370.no_ordered_weight_graph
            ·
              have he : j=1371 := by omega
              subst j
              apply representative_graph_transport 1371 (by decide)
              exact GroupedCase1371.no_ordered_weight_graph
        ·
          by_cases h1374 : j<1374
          ·
            by_cases h1373 : j<1373
            ·
              have he : j=1372 := by omega
              subst j
              apply representative_graph_transport 1372 (by decide)
              exact GroupedCase1372.no_ordered_weight_graph
            ·
              have he : j=1373 := by omega
              subst j
              apply representative_graph_transport 1373 (by decide)
              exact GroupedCase1373.no_ordered_weight_graph
          ·
            by_cases h1375 : j<1375
            ·
              have he : j=1374 := by omega
              subst j
              apply representative_graph_transport 1374 (by decide)
              exact GroupedCase1374.no_ordered_weight_graph
            ·
              have he : j=1375 := by omega
              subst j
              apply representative_graph_transport 1375 (by decide)
              exact GroupedCase1375.no_ordered_weight_graph
  ·
    by_cases h1392 : j<1392
    ·
      by_cases h1384 : j<1384
      ·
        by_cases h1380 : j<1380
        ·
          by_cases h1378 : j<1378
          ·
            by_cases h1377 : j<1377
            ·
              have he : j=1376 := by omega
              subst j
              apply representative_graph_transport 1376 (by decide)
              exact GroupedCase1376.no_ordered_weight_graph
            ·
              have he : j=1377 := by omega
              subst j
              apply representative_graph_transport 1377 (by decide)
              exact GroupedCase1377.no_ordered_weight_graph
          ·
            by_cases h1379 : j<1379
            ·
              have he : j=1378 := by omega
              subst j
              apply representative_graph_transport 1378 (by decide)
              exact GroupedCase1378.no_ordered_weight_graph
            ·
              have he : j=1379 := by omega
              subst j
              apply representative_graph_transport 1379 (by decide)
              exact GroupedCase1379.no_ordered_weight_graph
        ·
          by_cases h1382 : j<1382
          ·
            by_cases h1381 : j<1381
            ·
              have he : j=1380 := by omega
              subst j
              apply representative_graph_transport 1380 (by decide)
              exact GroupedCase1380.no_ordered_weight_graph
            ·
              have he : j=1381 := by omega
              subst j
              apply representative_graph_transport 1381 (by decide)
              exact GroupedCase1381.no_ordered_weight_graph
          ·
            by_cases h1383 : j<1383
            ·
              have he : j=1382 := by omega
              subst j
              apply representative_graph_transport 1382 (by decide)
              exact GroupedCase1382.no_ordered_weight_graph
            ·
              have he : j=1383 := by omega
              subst j
              apply representative_graph_transport 1383 (by decide)
              exact GroupedCase1383.no_ordered_weight_graph
      ·
        by_cases h1388 : j<1388
        ·
          by_cases h1386 : j<1386
          ·
            by_cases h1385 : j<1385
            ·
              have he : j=1384 := by omega
              subst j
              apply representative_graph_transport 1384 (by decide)
              exact GroupedCase1384.no_ordered_weight_graph
            ·
              have he : j=1385 := by omega
              subst j
              apply representative_graph_transport 1385 (by decide)
              exact GroupedCase1385.no_ordered_weight_graph
          ·
            by_cases h1387 : j<1387
            ·
              have he : j=1386 := by omega
              subst j
              apply representative_graph_transport 1386 (by decide)
              exact GroupedCase1386.no_ordered_weight_graph
            ·
              have he : j=1387 := by omega
              subst j
              apply representative_graph_transport 1387 (by decide)
              exact GroupedCase1387.no_ordered_weight_graph
        ·
          by_cases h1390 : j<1390
          ·
            by_cases h1389 : j<1389
            ·
              have he : j=1388 := by omega
              subst j
              apply representative_graph_transport 1388 (by decide)
              exact GroupedCase1388.no_ordered_weight_graph
            ·
              have he : j=1389 := by omega
              subst j
              apply representative_graph_transport 1389 (by decide)
              exact GroupedCase1389.no_ordered_weight_graph
          ·
            by_cases h1391 : j<1391
            ·
              have he : j=1390 := by omega
              subst j
              apply representative_graph_transport 1390 (by decide)
              exact GroupedCase1390.no_ordered_weight_graph
            ·
              have he : j=1391 := by omega
              subst j
              apply representative_graph_transport 1391 (by decide)
              exact GroupedCase1391.no_ordered_weight_graph
    ·
      by_cases h1400 : j<1400
      ·
        by_cases h1396 : j<1396
        ·
          by_cases h1394 : j<1394
          ·
            by_cases h1393 : j<1393
            ·
              have he : j=1392 := by omega
              subst j
              apply representative_graph_transport 1392 (by decide)
              exact GroupedCase1392.no_ordered_weight_graph
            ·
              have he : j=1393 := by omega
              subst j
              apply representative_graph_transport 1393 (by decide)
              exact GroupedCase1393.no_ordered_weight_graph
          ·
            by_cases h1395 : j<1395
            ·
              have he : j=1394 := by omega
              subst j
              apply representative_graph_transport 1394 (by decide)
              exact GroupedCase1394.no_ordered_weight_graph
            ·
              have he : j=1395 := by omega
              subst j
              apply representative_graph_transport 1395 (by decide)
              exact GroupedCase1395.no_ordered_weight_graph
        ·
          by_cases h1398 : j<1398
          ·
            by_cases h1397 : j<1397
            ·
              have he : j=1396 := by omega
              subst j
              apply representative_graph_transport 1396 (by decide)
              exact GroupedCase1396.no_ordered_weight_graph
            ·
              have he : j=1397 := by omega
              subst j
              apply representative_graph_transport 1397 (by decide)
              exact GroupedCase1397.no_ordered_weight_graph
          ·
            by_cases h1399 : j<1399
            ·
              have he : j=1398 := by omega
              subst j
              apply representative_graph_transport 1398 (by decide)
              exact GroupedCase1398.no_ordered_weight_graph
            ·
              have he : j=1399 := by omega
              subst j
              apply representative_graph_transport 1399 (by decide)
              exact GroupedCase1399.no_ordered_weight_graph
      ·
        by_cases h1404 : j<1404
        ·
          by_cases h1402 : j<1402
          ·
            by_cases h1401 : j<1401
            ·
              have he : j=1400 := by omega
              subst j
              apply representative_graph_transport 1400 (by decide)
              exact GroupedCase1400.no_ordered_weight_graph
            ·
              have he : j=1401 := by omega
              subst j
              apply representative_graph_transport 1401 (by decide)
              exact GroupedCase1401.no_ordered_weight_graph
          ·
            by_cases h1403 : j<1403
            ·
              have he : j=1402 := by omega
              subst j
              apply representative_graph_transport 1402 (by decide)
              exact GroupedCase1402.no_ordered_weight_graph
            ·
              have he : j=1403 := by omega
              subst j
              apply representative_graph_transport 1403 (by decide)
              exact GroupedCase1403.no_ordered_weight_graph
        ·
          by_cases h1406 : j<1406
          ·
            by_cases h1405 : j<1405
            ·
              have he : j=1404 := by omega
              subst j
              apply representative_graph_transport 1404 (by decide)
              exact GroupedCase1404.no_ordered_weight_graph
            ·
              have he : j=1405 := by omega
              subst j
              apply representative_graph_transport 1405 (by decide)
              exact GroupedCase1405.no_ordered_weight_graph
          ·
            by_cases h1407 : j<1407
            ·
              have he : j=1406 := by omega
              subst j
              apply representative_graph_transport 1406 (by decide)
              exact GroupedCase1406.no_ordered_weight_graph
            ·
              have he : j=1407 := by omega
              subst j
              apply representative_graph_transport 1407 (by decide)
              exact GroupedCase1407.no_ordered_weight_graph
#print axioms no_saved_graphs_group021
end TanukiP62.SavedGraphCaseDispatch
