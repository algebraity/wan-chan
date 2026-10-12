import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows023
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group023 : SavedGraphsExcludedOn 1472 1536 := by
  intro j hlo hhi
  by_cases h1504 : j<1504
  ·
    by_cases h1488 : j<1488
    ·
      by_cases h1480 : j<1480
      ·
        by_cases h1476 : j<1476
        ·
          by_cases h1474 : j<1474
          ·
            by_cases h1473 : j<1473
            ·
              have he : j=1472 := by omega
              subst j
              apply representative_graph_transport 1472 (by decide)
              exact GroupedCase1472.no_ordered_weight_graph
            ·
              have he : j=1473 := by omega
              subst j
              apply representative_graph_transport 1473 (by decide)
              exact GroupedCase1473.no_ordered_weight_graph
          ·
            by_cases h1475 : j<1475
            ·
              have he : j=1474 := by omega
              subst j
              apply representative_graph_transport 1474 (by decide)
              exact GroupedCase1474.no_ordered_weight_graph
            ·
              have he : j=1475 := by omega
              subst j
              apply representative_graph_transport 1475 (by decide)
              exact GroupedCase1475.no_ordered_weight_graph
        ·
          by_cases h1478 : j<1478
          ·
            by_cases h1477 : j<1477
            ·
              have he : j=1476 := by omega
              subst j
              apply representative_graph_transport 1476 (by decide)
              exact GroupedCase1476.no_ordered_weight_graph
            ·
              have he : j=1477 := by omega
              subst j
              apply representative_graph_transport 1477 (by decide)
              exact GroupedCase1477.no_ordered_weight_graph
          ·
            by_cases h1479 : j<1479
            ·
              have he : j=1478 := by omega
              subst j
              apply representative_graph_transport 1478 (by decide)
              exact GroupedCase1478.no_ordered_weight_graph
            ·
              have he : j=1479 := by omega
              subst j
              apply representative_graph_transport 1479 (by decide)
              exact GroupedCase1479.no_ordered_weight_graph
      ·
        by_cases h1484 : j<1484
        ·
          by_cases h1482 : j<1482
          ·
            by_cases h1481 : j<1481
            ·
              have he : j=1480 := by omega
              subst j
              apply representative_graph_transport 1480 (by decide)
              exact GroupedCase1480.no_ordered_weight_graph
            ·
              have he : j=1481 := by omega
              subst j
              apply representative_graph_transport 1481 (by decide)
              exact GroupedCase1481.no_ordered_weight_graph
          ·
            by_cases h1483 : j<1483
            ·
              have he : j=1482 := by omega
              subst j
              apply representative_graph_transport 1482 (by decide)
              exact GroupedCase1482.no_ordered_weight_graph
            ·
              have he : j=1483 := by omega
              subst j
              apply representative_graph_transport 1483 (by decide)
              exact GroupedCase1483.no_ordered_weight_graph
        ·
          by_cases h1486 : j<1486
          ·
            by_cases h1485 : j<1485
            ·
              have he : j=1484 := by omega
              subst j
              apply representative_graph_transport 1484 (by decide)
              exact GroupedCase1484.no_ordered_weight_graph
            ·
              have he : j=1485 := by omega
              subst j
              apply representative_graph_transport 1485 (by decide)
              exact GroupedCase1485.no_ordered_weight_graph
          ·
            by_cases h1487 : j<1487
            ·
              have he : j=1486 := by omega
              subst j
              apply representative_graph_transport 1486 (by decide)
              exact GroupedCase1486.no_ordered_weight_graph
            ·
              have he : j=1487 := by omega
              subst j
              apply representative_graph_transport 1487 (by decide)
              exact GroupedCase1487.no_ordered_weight_graph
    ·
      by_cases h1496 : j<1496
      ·
        by_cases h1492 : j<1492
        ·
          by_cases h1490 : j<1490
          ·
            by_cases h1489 : j<1489
            ·
              have he : j=1488 := by omega
              subst j
              apply representative_graph_transport 1488 (by decide)
              exact GroupedCase1488.no_ordered_weight_graph
            ·
              have he : j=1489 := by omega
              subst j
              apply representative_graph_transport 1489 (by decide)
              exact GroupedCase1489.no_ordered_weight_graph
          ·
            by_cases h1491 : j<1491
            ·
              have he : j=1490 := by omega
              subst j
              apply representative_graph_transport 1490 (by decide)
              exact GroupedCase1490.no_ordered_weight_graph
            ·
              have he : j=1491 := by omega
              subst j
              apply representative_graph_transport 1491 (by decide)
              exact GroupedCase1491.no_ordered_weight_graph
        ·
          by_cases h1494 : j<1494
          ·
            by_cases h1493 : j<1493
            ·
              have he : j=1492 := by omega
              subst j
              apply representative_graph_transport 1492 (by decide)
              exact GroupedCase1492.no_ordered_weight_graph
            ·
              have he : j=1493 := by omega
              subst j
              apply representative_graph_transport 1493 (by decide)
              exact GroupedCase1493.no_ordered_weight_graph
          ·
            by_cases h1495 : j<1495
            ·
              have he : j=1494 := by omega
              subst j
              apply representative_graph_transport 1494 (by decide)
              exact GroupedCase1494.no_ordered_weight_graph
            ·
              have he : j=1495 := by omega
              subst j
              apply representative_graph_transport 1495 (by decide)
              exact GroupedCase1495.no_ordered_weight_graph
      ·
        by_cases h1500 : j<1500
        ·
          by_cases h1498 : j<1498
          ·
            by_cases h1497 : j<1497
            ·
              have he : j=1496 := by omega
              subst j
              apply representative_graph_transport 1496 (by decide)
              exact GroupedCase1496.no_ordered_weight_graph
            ·
              have he : j=1497 := by omega
              subst j
              apply representative_graph_transport 1497 (by decide)
              exact GroupedCase1497.no_ordered_weight_graph
          ·
            by_cases h1499 : j<1499
            ·
              have he : j=1498 := by omega
              subst j
              apply representative_graph_transport 1498 (by decide)
              exact GroupedCase1498.no_ordered_weight_graph
            ·
              have he : j=1499 := by omega
              subst j
              apply representative_graph_transport 1499 (by decide)
              exact GroupedCase1499.no_ordered_weight_graph
        ·
          by_cases h1502 : j<1502
          ·
            by_cases h1501 : j<1501
            ·
              have he : j=1500 := by omega
              subst j
              apply representative_graph_transport 1500 (by decide)
              exact GroupedCase1500.no_ordered_weight_graph
            ·
              have he : j=1501 := by omega
              subst j
              apply representative_graph_transport 1501 (by decide)
              exact GroupedCase1501.no_ordered_weight_graph
          ·
            by_cases h1503 : j<1503
            ·
              have he : j=1502 := by omega
              subst j
              apply representative_graph_transport 1502 (by decide)
              exact GroupedCase1502.no_ordered_weight_graph
            ·
              have he : j=1503 := by omega
              subst j
              apply representative_graph_transport 1503 (by decide)
              exact GroupedCase1503.no_ordered_weight_graph
  ·
    by_cases h1520 : j<1520
    ·
      by_cases h1512 : j<1512
      ·
        by_cases h1508 : j<1508
        ·
          by_cases h1506 : j<1506
          ·
            by_cases h1505 : j<1505
            ·
              have he : j=1504 := by omega
              subst j
              apply representative_graph_transport 1504 (by decide)
              exact GroupedCase1504.no_ordered_weight_graph
            ·
              have he : j=1505 := by omega
              subst j
              apply representative_graph_transport 1505 (by decide)
              exact GroupedCase1505.no_ordered_weight_graph
          ·
            by_cases h1507 : j<1507
            ·
              have he : j=1506 := by omega
              subst j
              apply representative_graph_transport 1506 (by decide)
              exact GroupedCase1506.no_ordered_weight_graph
            ·
              have he : j=1507 := by omega
              subst j
              apply representative_graph_transport 1507 (by decide)
              exact GroupedCase1507.no_ordered_weight_graph
        ·
          by_cases h1510 : j<1510
          ·
            by_cases h1509 : j<1509
            ·
              have he : j=1508 := by omega
              subst j
              apply representative_graph_transport 1508 (by decide)
              exact GroupedCase1508.no_ordered_weight_graph
            ·
              have he : j=1509 := by omega
              subst j
              apply representative_graph_transport 1509 (by decide)
              exact GroupedCase1509.no_ordered_weight_graph
          ·
            by_cases h1511 : j<1511
            ·
              have he : j=1510 := by omega
              subst j
              apply representative_graph_transport 1510 (by decide)
              exact GroupedCase1510.no_ordered_weight_graph
            ·
              have he : j=1511 := by omega
              subst j
              apply representative_graph_transport 1511 (by decide)
              exact GroupedCase1511.no_ordered_weight_graph
      ·
        by_cases h1516 : j<1516
        ·
          by_cases h1514 : j<1514
          ·
            by_cases h1513 : j<1513
            ·
              have he : j=1512 := by omega
              subst j
              apply representative_graph_transport 1512 (by decide)
              exact GroupedCase1512.no_ordered_weight_graph
            ·
              have he : j=1513 := by omega
              subst j
              apply representative_graph_transport 1513 (by decide)
              exact GroupedCase1513.no_ordered_weight_graph
          ·
            by_cases h1515 : j<1515
            ·
              have he : j=1514 := by omega
              subst j
              apply representative_graph_transport 1514 (by decide)
              exact GroupedCase1514.no_ordered_weight_graph
            ·
              have he : j=1515 := by omega
              subst j
              apply representative_graph_transport 1515 (by decide)
              exact GroupedCase1515.no_ordered_weight_graph
        ·
          by_cases h1518 : j<1518
          ·
            by_cases h1517 : j<1517
            ·
              have he : j=1516 := by omega
              subst j
              apply representative_graph_transport 1516 (by decide)
              exact GroupedCase1516.no_ordered_weight_graph
            ·
              have he : j=1517 := by omega
              subst j
              apply representative_graph_transport 1517 (by decide)
              exact GroupedCase1517.no_ordered_weight_graph
          ·
            by_cases h1519 : j<1519
            ·
              have he : j=1518 := by omega
              subst j
              apply representative_graph_transport 1518 (by decide)
              exact GroupedCase1518.no_ordered_weight_graph
            ·
              have he : j=1519 := by omega
              subst j
              apply representative_graph_transport 1519 (by decide)
              exact GroupedCase1519.no_ordered_weight_graph
    ·
      by_cases h1528 : j<1528
      ·
        by_cases h1524 : j<1524
        ·
          by_cases h1522 : j<1522
          ·
            by_cases h1521 : j<1521
            ·
              have he : j=1520 := by omega
              subst j
              apply representative_graph_transport 1520 (by decide)
              exact GroupedCase1520.no_ordered_weight_graph
            ·
              have he : j=1521 := by omega
              subst j
              apply representative_graph_transport 1521 (by decide)
              exact GroupedCase1521.no_ordered_weight_graph
          ·
            by_cases h1523 : j<1523
            ·
              have he : j=1522 := by omega
              subst j
              apply representative_graph_transport 1522 (by decide)
              exact GroupedCase1522.no_ordered_weight_graph
            ·
              have he : j=1523 := by omega
              subst j
              apply representative_graph_transport 1523 (by decide)
              exact GroupedCase1523.no_ordered_weight_graph
        ·
          by_cases h1526 : j<1526
          ·
            by_cases h1525 : j<1525
            ·
              have he : j=1524 := by omega
              subst j
              apply representative_graph_transport 1524 (by decide)
              exact GroupedCase1524.no_ordered_weight_graph
            ·
              have he : j=1525 := by omega
              subst j
              apply representative_graph_transport 1525 (by decide)
              exact GroupedCase1525.no_ordered_weight_graph
          ·
            by_cases h1527 : j<1527
            ·
              have he : j=1526 := by omega
              subst j
              apply representative_graph_transport 1526 (by decide)
              exact GroupedCase1526.no_ordered_weight_graph
            ·
              have he : j=1527 := by omega
              subst j
              apply representative_graph_transport 1527 (by decide)
              exact GroupedCase1527.no_ordered_weight_graph
      ·
        by_cases h1532 : j<1532
        ·
          by_cases h1530 : j<1530
          ·
            by_cases h1529 : j<1529
            ·
              have he : j=1528 := by omega
              subst j
              apply representative_graph_transport 1528 (by decide)
              exact GroupedCase1528.no_ordered_weight_graph
            ·
              have he : j=1529 := by omega
              subst j
              apply representative_graph_transport 1529 (by decide)
              exact GroupedCase1529.no_ordered_weight_graph
          ·
            by_cases h1531 : j<1531
            ·
              have he : j=1530 := by omega
              subst j
              apply representative_graph_transport 1530 (by decide)
              exact GroupedCase1530.no_ordered_weight_graph
            ·
              have he : j=1531 := by omega
              subst j
              apply representative_graph_transport 1531 (by decide)
              exact GroupedCase1531.no_ordered_weight_graph
        ·
          by_cases h1534 : j<1534
          ·
            by_cases h1533 : j<1533
            ·
              have he : j=1532 := by omega
              subst j
              apply representative_graph_transport 1532 (by decide)
              exact GroupedCase1532.no_ordered_weight_graph
            ·
              have he : j=1533 := by omega
              subst j
              apply representative_graph_transport 1533 (by decide)
              exact GroupedCase1533.no_ordered_weight_graph
          ·
            by_cases h1535 : j<1535
            ·
              have he : j=1534 := by omega
              subst j
              apply representative_graph_transport 1534 (by decide)
              exact GroupedCase1534.no_ordered_weight_graph
            ·
              have he : j=1535 := by omega
              subst j
              apply representative_graph_transport 1535 (by decide)
              exact GroupedCase1535.no_ordered_weight_graph
#print axioms no_saved_graphs_group023
end TanukiP62.SavedGraphCaseDispatch
