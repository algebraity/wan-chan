import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup022Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group022 : SavedGraphsExcludedOn 1408 1472 := by
  intro j hlo hhi
  by_cases h1440 : j<1440
  ·
    by_cases h1424 : j<1424
    ·
      by_cases h1416 : j<1416
      ·
        by_cases h1412 : j<1412
        ·
          by_cases h1410 : j<1410
          ·
            by_cases h1409 : j<1409
            ·
              have he : j=1408 := by omega
              subst j
              apply representative_graph_transport 1408 (by decide)
              exact SplitCase1408.no_ordered_weight_graph
            ·
              have he : j=1409 := by omega
              subst j
              apply representative_graph_transport 1409 (by decide)
              exact SplitCase1409.no_ordered_weight_graph
          ·
            by_cases h1411 : j<1411
            ·
              have he : j=1410 := by omega
              subst j
              apply representative_graph_transport 1410 (by decide)
              exact SplitCase1410.no_ordered_weight_graph
            ·
              have he : j=1411 := by omega
              subst j
              apply representative_graph_transport 1411 (by decide)
              exact SplitCase1411.no_ordered_weight_graph
        ·
          by_cases h1414 : j<1414
          ·
            by_cases h1413 : j<1413
            ·
              have he : j=1412 := by omega
              subst j
              apply representative_graph_transport 1412 (by decide)
              exact SplitCase1412.no_ordered_weight_graph
            ·
              have he : j=1413 := by omega
              subst j
              apply representative_graph_transport 1413 (by decide)
              exact SplitCase1413.no_ordered_weight_graph
          ·
            by_cases h1415 : j<1415
            ·
              have he : j=1414 := by omega
              subst j
              apply representative_graph_transport 1414 (by decide)
              exact SplitCase1414.no_ordered_weight_graph
            ·
              have he : j=1415 := by omega
              subst j
              apply representative_graph_transport 1415 (by decide)
              exact SplitCase1415.no_ordered_weight_graph
      ·
        by_cases h1420 : j<1420
        ·
          by_cases h1418 : j<1418
          ·
            by_cases h1417 : j<1417
            ·
              have he : j=1416 := by omega
              subst j
              apply representative_graph_transport 1416 (by decide)
              exact SplitCase1416.no_ordered_weight_graph
            ·
              have he : j=1417 := by omega
              subst j
              apply representative_graph_transport 1417 (by decide)
              exact SplitCase1417.no_ordered_weight_graph
          ·
            by_cases h1419 : j<1419
            ·
              have he : j=1418 := by omega
              subst j
              apply representative_graph_transport 1418 (by decide)
              exact SplitCase1418.no_ordered_weight_graph
            ·
              have he : j=1419 := by omega
              subst j
              apply representative_graph_transport 1419 (by decide)
              exact SplitCase1419.no_ordered_weight_graph
        ·
          by_cases h1422 : j<1422
          ·
            by_cases h1421 : j<1421
            ·
              have he : j=1420 := by omega
              subst j
              apply representative_graph_transport 1420 (by decide)
              exact SplitCase1420.no_ordered_weight_graph
            ·
              have he : j=1421 := by omega
              subst j
              apply representative_graph_transport 1421 (by decide)
              exact SplitCase1421.no_ordered_weight_graph
          ·
            by_cases h1423 : j<1423
            ·
              have he : j=1422 := by omega
              subst j
              apply representative_graph_transport 1422 (by decide)
              exact SplitCase1422.no_ordered_weight_graph
            ·
              have he : j=1423 := by omega
              subst j
              apply representative_graph_transport 1423 (by decide)
              exact SplitCase1423.no_ordered_weight_graph
    ·
      by_cases h1432 : j<1432
      ·
        by_cases h1428 : j<1428
        ·
          by_cases h1426 : j<1426
          ·
            by_cases h1425 : j<1425
            ·
              have he : j=1424 := by omega
              subst j
              apply representative_graph_transport 1424 (by decide)
              exact SplitCase1424.no_ordered_weight_graph
            ·
              have he : j=1425 := by omega
              subst j
              apply representative_graph_transport 1425 (by decide)
              exact SplitCase1425.no_ordered_weight_graph
          ·
            by_cases h1427 : j<1427
            ·
              have he : j=1426 := by omega
              subst j
              apply representative_graph_transport 1426 (by decide)
              exact SplitCase1426.no_ordered_weight_graph
            ·
              have he : j=1427 := by omega
              subst j
              apply representative_graph_transport 1427 (by decide)
              exact SplitCase1427.no_ordered_weight_graph
        ·
          by_cases h1430 : j<1430
          ·
            by_cases h1429 : j<1429
            ·
              have he : j=1428 := by omega
              subst j
              apply representative_graph_transport 1428 (by decide)
              exact SplitCase1428.no_ordered_weight_graph
            ·
              have he : j=1429 := by omega
              subst j
              apply representative_graph_transport 1429 (by decide)
              exact SplitCase1429.no_ordered_weight_graph
          ·
            by_cases h1431 : j<1431
            ·
              have he : j=1430 := by omega
              subst j
              apply representative_graph_transport 1430 (by decide)
              exact SplitCase1430.no_ordered_weight_graph
            ·
              have he : j=1431 := by omega
              subst j
              apply representative_graph_transport 1431 (by decide)
              exact SplitCase1431.no_ordered_weight_graph
      ·
        by_cases h1436 : j<1436
        ·
          by_cases h1434 : j<1434
          ·
            by_cases h1433 : j<1433
            ·
              have he : j=1432 := by omega
              subst j
              apply representative_graph_transport 1432 (by decide)
              exact SplitCase1432.no_ordered_weight_graph
            ·
              have he : j=1433 := by omega
              subst j
              apply representative_graph_transport 1433 (by decide)
              exact SplitCase1433.no_ordered_weight_graph
          ·
            by_cases h1435 : j<1435
            ·
              have he : j=1434 := by omega
              subst j
              apply representative_graph_transport 1434 (by decide)
              exact SplitCase1434.no_ordered_weight_graph
            ·
              have he : j=1435 := by omega
              subst j
              apply representative_graph_transport 1435 (by decide)
              exact SplitCase1435.no_ordered_weight_graph
        ·
          by_cases h1438 : j<1438
          ·
            by_cases h1437 : j<1437
            ·
              have he : j=1436 := by omega
              subst j
              apply representative_graph_transport 1436 (by decide)
              exact SplitCase1436.no_ordered_weight_graph
            ·
              have he : j=1437 := by omega
              subst j
              apply representative_graph_transport 1437 (by decide)
              exact SplitCase1437.no_ordered_weight_graph
          ·
            by_cases h1439 : j<1439
            ·
              have he : j=1438 := by omega
              subst j
              apply representative_graph_transport 1438 (by decide)
              exact SplitCase1438.no_ordered_weight_graph
            ·
              have he : j=1439 := by omega
              subst j
              apply representative_graph_transport 1439 (by decide)
              exact SplitCase1439.no_ordered_weight_graph
  ·
    by_cases h1456 : j<1456
    ·
      by_cases h1448 : j<1448
      ·
        by_cases h1444 : j<1444
        ·
          by_cases h1442 : j<1442
          ·
            by_cases h1441 : j<1441
            ·
              have he : j=1440 := by omega
              subst j
              apply representative_graph_transport 1440 (by decide)
              exact SplitCase1440.no_ordered_weight_graph
            ·
              have he : j=1441 := by omega
              subst j
              apply representative_graph_transport 1441 (by decide)
              exact SplitCase1441.no_ordered_weight_graph
          ·
            by_cases h1443 : j<1443
            ·
              have he : j=1442 := by omega
              subst j
              apply representative_graph_transport 1442 (by decide)
              exact SplitCase1442.no_ordered_weight_graph
            ·
              have he : j=1443 := by omega
              subst j
              apply representative_graph_transport 1443 (by decide)
              exact SplitCase1443.no_ordered_weight_graph
        ·
          by_cases h1446 : j<1446
          ·
            by_cases h1445 : j<1445
            ·
              have he : j=1444 := by omega
              subst j
              apply representative_graph_transport 1444 (by decide)
              exact SplitCase1444.no_ordered_weight_graph
            ·
              have he : j=1445 := by omega
              subst j
              apply representative_graph_transport 1445 (by decide)
              exact SplitCase1445.no_ordered_weight_graph
          ·
            by_cases h1447 : j<1447
            ·
              have he : j=1446 := by omega
              subst j
              apply representative_graph_transport 1446 (by decide)
              exact SplitCase1446.no_ordered_weight_graph
            ·
              have he : j=1447 := by omega
              subst j
              apply representative_graph_transport 1447 (by decide)
              exact SplitCase1447.no_ordered_weight_graph
      ·
        by_cases h1452 : j<1452
        ·
          by_cases h1450 : j<1450
          ·
            by_cases h1449 : j<1449
            ·
              have he : j=1448 := by omega
              subst j
              apply representative_graph_transport 1448 (by decide)
              exact SplitCase1448.no_ordered_weight_graph
            ·
              have he : j=1449 := by omega
              subst j
              apply representative_graph_transport 1449 (by decide)
              exact SplitCase1449.no_ordered_weight_graph
          ·
            by_cases h1451 : j<1451
            ·
              have he : j=1450 := by omega
              subst j
              apply representative_graph_transport 1450 (by decide)
              exact SplitCase1450.no_ordered_weight_graph
            ·
              have he : j=1451 := by omega
              subst j
              apply representative_graph_transport 1451 (by decide)
              exact SplitCase1451.no_ordered_weight_graph
        ·
          by_cases h1454 : j<1454
          ·
            by_cases h1453 : j<1453
            ·
              have he : j=1452 := by omega
              subst j
              apply representative_graph_transport 1452 (by decide)
              exact SplitCase1452.no_ordered_weight_graph
            ·
              have he : j=1453 := by omega
              subst j
              apply representative_graph_transport 1453 (by decide)
              exact SplitCase1453.no_ordered_weight_graph
          ·
            by_cases h1455 : j<1455
            ·
              have he : j=1454 := by omega
              subst j
              apply representative_graph_transport 1454 (by decide)
              exact SplitCase1454.no_ordered_weight_graph
            ·
              have he : j=1455 := by omega
              subst j
              apply representative_graph_transport 1455 (by decide)
              exact SplitCase1455.no_ordered_weight_graph
    ·
      by_cases h1464 : j<1464
      ·
        by_cases h1460 : j<1460
        ·
          by_cases h1458 : j<1458
          ·
            by_cases h1457 : j<1457
            ·
              have he : j=1456 := by omega
              subst j
              apply representative_graph_transport 1456 (by decide)
              exact SplitCase1456.no_ordered_weight_graph
            ·
              have he : j=1457 := by omega
              subst j
              apply representative_graph_transport 1457 (by decide)
              exact SplitCase1457.no_ordered_weight_graph
          ·
            by_cases h1459 : j<1459
            ·
              have he : j=1458 := by omega
              subst j
              apply representative_graph_transport 1458 (by decide)
              exact SplitCase1458.no_ordered_weight_graph
            ·
              have he : j=1459 := by omega
              subst j
              apply representative_graph_transport 1459 (by decide)
              exact SplitCase1459.no_ordered_weight_graph
        ·
          by_cases h1462 : j<1462
          ·
            by_cases h1461 : j<1461
            ·
              have he : j=1460 := by omega
              subst j
              apply representative_graph_transport 1460 (by decide)
              exact SplitCase1460.no_ordered_weight_graph
            ·
              have he : j=1461 := by omega
              subst j
              apply representative_graph_transport 1461 (by decide)
              exact SplitCase1461.no_ordered_weight_graph
          ·
            by_cases h1463 : j<1463
            ·
              have he : j=1462 := by omega
              subst j
              apply representative_graph_transport 1462 (by decide)
              exact SplitCase1462.no_ordered_weight_graph
            ·
              have he : j=1463 := by omega
              subst j
              apply representative_graph_transport 1463 (by decide)
              exact SplitCase1463.no_ordered_weight_graph
      ·
        by_cases h1468 : j<1468
        ·
          by_cases h1466 : j<1466
          ·
            by_cases h1465 : j<1465
            ·
              have he : j=1464 := by omega
              subst j
              apply representative_graph_transport 1464 (by decide)
              exact SplitCase1464.no_ordered_weight_graph
            ·
              have he : j=1465 := by omega
              subst j
              apply representative_graph_transport 1465 (by decide)
              exact SplitCase1465.no_ordered_weight_graph
          ·
            by_cases h1467 : j<1467
            ·
              have he : j=1466 := by omega
              subst j
              apply representative_graph_transport 1466 (by decide)
              exact SplitCase1466.no_ordered_weight_graph
            ·
              have he : j=1467 := by omega
              subst j
              apply representative_graph_transport 1467 (by decide)
              exact SplitCase1467.no_ordered_weight_graph
        ·
          by_cases h1470 : j<1470
          ·
            by_cases h1469 : j<1469
            ·
              have he : j=1468 := by omega
              subst j
              apply representative_graph_transport 1468 (by decide)
              exact SplitCase1468.no_ordered_weight_graph
            ·
              have he : j=1469 := by omega
              subst j
              apply representative_graph_transport 1469 (by decide)
              exact SplitCase1469.no_ordered_weight_graph
          ·
            by_cases h1471 : j<1471
            ·
              have he : j=1470 := by omega
              subst j
              apply representative_graph_transport 1470 (by decide)
              exact SplitCase1470.no_ordered_weight_graph
            ·
              have he : j=1471 := by omega
              subst j
              apply representative_graph_transport 1471 (by decide)
              exact SplitCase1471.no_ordered_weight_graph
#print axioms no_saved_graphs_group022
end TanukiP62.SavedGraphCaseDispatch
