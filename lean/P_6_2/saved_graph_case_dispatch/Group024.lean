import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup024Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group024 : SavedGraphsExcludedOn 1536 1600 := by
  intro j hlo hhi
  by_cases h1568 : j<1568
  ·
    by_cases h1552 : j<1552
    ·
      by_cases h1544 : j<1544
      ·
        by_cases h1540 : j<1540
        ·
          by_cases h1538 : j<1538
          ·
            by_cases h1537 : j<1537
            ·
              have he : j=1536 := by omega
              subst j
              apply representative_graph_transport 1536 (by decide)
              exact SplitCase1536.no_ordered_weight_graph
            ·
              have he : j=1537 := by omega
              subst j
              apply representative_graph_transport 1537 (by decide)
              exact SplitCase1537.no_ordered_weight_graph
          ·
            by_cases h1539 : j<1539
            ·
              have he : j=1538 := by omega
              subst j
              apply representative_graph_transport 1538 (by decide)
              exact SplitCase1538.no_ordered_weight_graph
            ·
              have he : j=1539 := by omega
              subst j
              apply representative_graph_transport 1539 (by decide)
              exact SplitCase1539.no_ordered_weight_graph
        ·
          by_cases h1542 : j<1542
          ·
            by_cases h1541 : j<1541
            ·
              have he : j=1540 := by omega
              subst j
              apply representative_graph_transport 1540 (by decide)
              exact SplitCase1540.no_ordered_weight_graph
            ·
              have he : j=1541 := by omega
              subst j
              apply representative_graph_transport 1541 (by decide)
              exact SplitCase1541.no_ordered_weight_graph
          ·
            by_cases h1543 : j<1543
            ·
              have he : j=1542 := by omega
              subst j
              apply representative_graph_transport 1542 (by decide)
              exact SplitCase1542.no_ordered_weight_graph
            ·
              have he : j=1543 := by omega
              subst j
              apply representative_graph_transport 1543 (by decide)
              exact SplitCase1543.no_ordered_weight_graph
      ·
        by_cases h1548 : j<1548
        ·
          by_cases h1546 : j<1546
          ·
            by_cases h1545 : j<1545
            ·
              have he : j=1544 := by omega
              subst j
              apply representative_graph_transport 1544 (by decide)
              exact SplitCase1544.no_ordered_weight_graph
            ·
              have he : j=1545 := by omega
              subst j
              apply representative_graph_transport 1545 (by decide)
              exact SplitCase1545.no_ordered_weight_graph
          ·
            by_cases h1547 : j<1547
            ·
              have he : j=1546 := by omega
              subst j
              apply representative_graph_transport 1546 (by decide)
              exact SplitCase1546.no_ordered_weight_graph
            ·
              have he : j=1547 := by omega
              subst j
              apply representative_graph_transport 1547 (by decide)
              exact SplitCase1547.no_ordered_weight_graph
        ·
          by_cases h1550 : j<1550
          ·
            by_cases h1549 : j<1549
            ·
              have he : j=1548 := by omega
              subst j
              apply representative_graph_transport 1548 (by decide)
              exact SplitCase1548.no_ordered_weight_graph
            ·
              have he : j=1549 := by omega
              subst j
              apply representative_graph_transport 1549 (by decide)
              exact SplitCase1549.no_ordered_weight_graph
          ·
            by_cases h1551 : j<1551
            ·
              have he : j=1550 := by omega
              subst j
              apply representative_graph_transport 1550 (by decide)
              exact SplitCase1550.no_ordered_weight_graph
            ·
              have he : j=1551 := by omega
              subst j
              apply representative_graph_transport 1551 (by decide)
              exact SplitCase1551.no_ordered_weight_graph
    ·
      by_cases h1560 : j<1560
      ·
        by_cases h1556 : j<1556
        ·
          by_cases h1554 : j<1554
          ·
            by_cases h1553 : j<1553
            ·
              have he : j=1552 := by omega
              subst j
              apply representative_graph_transport 1552 (by decide)
              exact SplitCase1552.no_ordered_weight_graph
            ·
              have he : j=1553 := by omega
              subst j
              apply representative_graph_transport 1553 (by decide)
              exact SplitCase1553.no_ordered_weight_graph
          ·
            by_cases h1555 : j<1555
            ·
              have he : j=1554 := by omega
              subst j
              apply representative_graph_transport 1554 (by decide)
              exact SplitCase1554.no_ordered_weight_graph
            ·
              have he : j=1555 := by omega
              subst j
              apply representative_graph_transport 1555 (by decide)
              exact SplitCase1555.no_ordered_weight_graph
        ·
          by_cases h1558 : j<1558
          ·
            by_cases h1557 : j<1557
            ·
              have he : j=1556 := by omega
              subst j
              apply representative_graph_transport 1556 (by decide)
              exact SplitCase1556.no_ordered_weight_graph
            ·
              have he : j=1557 := by omega
              subst j
              apply representative_graph_transport 1557 (by decide)
              exact SplitCase1557.no_ordered_weight_graph
          ·
            by_cases h1559 : j<1559
            ·
              have he : j=1558 := by omega
              subst j
              apply representative_graph_transport 1558 (by decide)
              exact SplitCase1558.no_ordered_weight_graph
            ·
              have he : j=1559 := by omega
              subst j
              apply representative_graph_transport 1559 (by decide)
              exact SplitCase1559.no_ordered_weight_graph
      ·
        by_cases h1564 : j<1564
        ·
          by_cases h1562 : j<1562
          ·
            by_cases h1561 : j<1561
            ·
              have he : j=1560 := by omega
              subst j
              apply representative_graph_transport 1560 (by decide)
              exact SplitCase1560.no_ordered_weight_graph
            ·
              have he : j=1561 := by omega
              subst j
              apply representative_graph_transport 1561 (by decide)
              exact SplitCase1561.no_ordered_weight_graph
          ·
            by_cases h1563 : j<1563
            ·
              have he : j=1562 := by omega
              subst j
              apply representative_graph_transport 1562 (by decide)
              exact SplitCase1562.no_ordered_weight_graph
            ·
              have he : j=1563 := by omega
              subst j
              apply representative_graph_transport 1563 (by decide)
              exact SplitCase1563.no_ordered_weight_graph
        ·
          by_cases h1566 : j<1566
          ·
            by_cases h1565 : j<1565
            ·
              have he : j=1564 := by omega
              subst j
              apply representative_graph_transport 1564 (by decide)
              exact SplitCase1564.no_ordered_weight_graph
            ·
              have he : j=1565 := by omega
              subst j
              apply representative_graph_transport 1565 (by decide)
              exact SplitCase1565.no_ordered_weight_graph
          ·
            by_cases h1567 : j<1567
            ·
              have he : j=1566 := by omega
              subst j
              apply representative_graph_transport 1566 (by decide)
              exact SplitCase1566.no_ordered_weight_graph
            ·
              have he : j=1567 := by omega
              subst j
              apply representative_graph_transport 1567 (by decide)
              exact SplitCase1567.no_ordered_weight_graph
  ·
    by_cases h1584 : j<1584
    ·
      by_cases h1576 : j<1576
      ·
        by_cases h1572 : j<1572
        ·
          by_cases h1570 : j<1570
          ·
            by_cases h1569 : j<1569
            ·
              have he : j=1568 := by omega
              subst j
              apply representative_graph_transport 1568 (by decide)
              exact SplitCase1568.no_ordered_weight_graph
            ·
              have he : j=1569 := by omega
              subst j
              apply representative_graph_transport 1569 (by decide)
              exact SplitCase1569.no_ordered_weight_graph
          ·
            by_cases h1571 : j<1571
            ·
              have he : j=1570 := by omega
              subst j
              apply representative_graph_transport 1570 (by decide)
              exact SplitCase1570.no_ordered_weight_graph
            ·
              have he : j=1571 := by omega
              subst j
              apply representative_graph_transport 1571 (by decide)
              exact SplitCase1571.no_ordered_weight_graph
        ·
          by_cases h1574 : j<1574
          ·
            by_cases h1573 : j<1573
            ·
              have he : j=1572 := by omega
              subst j
              apply representative_graph_transport 1572 (by decide)
              exact SplitCase1572.no_ordered_weight_graph
            ·
              have he : j=1573 := by omega
              subst j
              apply representative_graph_transport 1573 (by decide)
              exact SplitCase1573.no_ordered_weight_graph
          ·
            by_cases h1575 : j<1575
            ·
              have he : j=1574 := by omega
              subst j
              apply representative_graph_transport 1574 (by decide)
              exact SplitCase1574.no_ordered_weight_graph
            ·
              have he : j=1575 := by omega
              subst j
              apply representative_graph_transport 1575 (by decide)
              exact SplitCase1575.no_ordered_weight_graph
      ·
        by_cases h1580 : j<1580
        ·
          by_cases h1578 : j<1578
          ·
            by_cases h1577 : j<1577
            ·
              have he : j=1576 := by omega
              subst j
              apply representative_graph_transport 1576 (by decide)
              exact SplitCase1576.no_ordered_weight_graph
            ·
              have he : j=1577 := by omega
              subst j
              apply representative_graph_transport 1577 (by decide)
              exact SplitCase1577.no_ordered_weight_graph
          ·
            by_cases h1579 : j<1579
            ·
              have he : j=1578 := by omega
              subst j
              apply representative_graph_transport 1578 (by decide)
              exact SplitCase1578.no_ordered_weight_graph
            ·
              have he : j=1579 := by omega
              subst j
              apply representative_graph_transport 1579 (by decide)
              exact SplitCase1579.no_ordered_weight_graph
        ·
          by_cases h1582 : j<1582
          ·
            by_cases h1581 : j<1581
            ·
              have he : j=1580 := by omega
              subst j
              apply representative_graph_transport 1580 (by decide)
              exact SplitCase1580.no_ordered_weight_graph
            ·
              have he : j=1581 := by omega
              subst j
              apply representative_graph_transport 1581 (by decide)
              exact SplitCase1581.no_ordered_weight_graph
          ·
            by_cases h1583 : j<1583
            ·
              have he : j=1582 := by omega
              subst j
              apply representative_graph_transport 1582 (by decide)
              exact SplitCase1582.no_ordered_weight_graph
            ·
              have he : j=1583 := by omega
              subst j
              apply representative_graph_transport 1583 (by decide)
              exact SplitCase1583.no_ordered_weight_graph
    ·
      by_cases h1592 : j<1592
      ·
        by_cases h1588 : j<1588
        ·
          by_cases h1586 : j<1586
          ·
            by_cases h1585 : j<1585
            ·
              have he : j=1584 := by omega
              subst j
              apply representative_graph_transport 1584 (by decide)
              exact SplitCase1584.no_ordered_weight_graph
            ·
              have he : j=1585 := by omega
              subst j
              apply representative_graph_transport 1585 (by decide)
              exact SplitCase1585.no_ordered_weight_graph
          ·
            by_cases h1587 : j<1587
            ·
              have he : j=1586 := by omega
              subst j
              apply representative_graph_transport 1586 (by decide)
              exact SplitCase1586.no_ordered_weight_graph
            ·
              have he : j=1587 := by omega
              subst j
              apply representative_graph_transport 1587 (by decide)
              exact SplitCase1587.no_ordered_weight_graph
        ·
          by_cases h1590 : j<1590
          ·
            by_cases h1589 : j<1589
            ·
              have he : j=1588 := by omega
              subst j
              apply representative_graph_transport 1588 (by decide)
              exact SplitCase1588.no_ordered_weight_graph
            ·
              have he : j=1589 := by omega
              subst j
              apply representative_graph_transport 1589 (by decide)
              exact SplitCase1589.no_ordered_weight_graph
          ·
            by_cases h1591 : j<1591
            ·
              have he : j=1590 := by omega
              subst j
              apply representative_graph_transport 1590 (by decide)
              exact SplitCase1590.no_ordered_weight_graph
            ·
              have he : j=1591 := by omega
              subst j
              apply representative_graph_transport 1591 (by decide)
              exact SplitCase1591.no_ordered_weight_graph
      ·
        by_cases h1596 : j<1596
        ·
          by_cases h1594 : j<1594
          ·
            by_cases h1593 : j<1593
            ·
              have he : j=1592 := by omega
              subst j
              apply representative_graph_transport 1592 (by decide)
              exact SplitCase1592.no_ordered_weight_graph
            ·
              have he : j=1593 := by omega
              subst j
              apply representative_graph_transport 1593 (by decide)
              exact SplitCase1593.no_ordered_weight_graph
          ·
            by_cases h1595 : j<1595
            ·
              have he : j=1594 := by omega
              subst j
              apply representative_graph_transport 1594 (by decide)
              exact SplitCase1594.no_ordered_weight_graph
            ·
              have he : j=1595 := by omega
              subst j
              apply representative_graph_transport 1595 (by decide)
              exact SplitCase1595.no_ordered_weight_graph
        ·
          by_cases h1598 : j<1598
          ·
            by_cases h1597 : j<1597
            ·
              have he : j=1596 := by omega
              subst j
              apply representative_graph_transport 1596 (by decide)
              exact SplitCase1596.no_ordered_weight_graph
            ·
              have he : j=1597 := by omega
              subst j
              apply representative_graph_transport 1597 (by decide)
              exact SplitCase1597.no_ordered_weight_graph
          ·
            by_cases h1599 : j<1599
            ·
              have he : j=1598 := by omega
              subst j
              apply representative_graph_transport 1598 (by decide)
              exact SplitCase1598.no_ordered_weight_graph
            ·
              have he : j=1599 := by omega
              subst j
              apply representative_graph_transport 1599 (by decide)
              exact SplitCase1599.no_ordered_weight_graph
#print axioms no_saved_graphs_group024
end TanukiP62.SavedGraphCaseDispatch
