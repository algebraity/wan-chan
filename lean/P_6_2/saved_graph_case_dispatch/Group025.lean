import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup025Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group025 : SavedGraphsExcludedOn 1600 1664 := by
  intro j hlo hhi
  by_cases h1632 : j<1632
  ·
    by_cases h1616 : j<1616
    ·
      by_cases h1608 : j<1608
      ·
        by_cases h1604 : j<1604
        ·
          by_cases h1602 : j<1602
          ·
            by_cases h1601 : j<1601
            ·
              have he : j=1600 := by omega
              subst j
              apply representative_graph_transport 1600 (by decide)
              exact SplitCase1600.no_ordered_weight_graph
            ·
              have he : j=1601 := by omega
              subst j
              apply representative_graph_transport 1601 (by decide)
              exact SplitCase1601.no_ordered_weight_graph
          ·
            by_cases h1603 : j<1603
            ·
              have he : j=1602 := by omega
              subst j
              apply representative_graph_transport 1602 (by decide)
              exact SplitCase1602.no_ordered_weight_graph
            ·
              have he : j=1603 := by omega
              subst j
              apply representative_graph_transport 1603 (by decide)
              exact SplitCase1603.no_ordered_weight_graph
        ·
          by_cases h1606 : j<1606
          ·
            by_cases h1605 : j<1605
            ·
              have he : j=1604 := by omega
              subst j
              apply representative_graph_transport 1604 (by decide)
              exact SplitCase1604.no_ordered_weight_graph
            ·
              have he : j=1605 := by omega
              subst j
              apply representative_graph_transport 1605 (by decide)
              exact SplitCase1605.no_ordered_weight_graph
          ·
            by_cases h1607 : j<1607
            ·
              have he : j=1606 := by omega
              subst j
              apply representative_graph_transport 1606 (by decide)
              exact SplitCase1606.no_ordered_weight_graph
            ·
              have he : j=1607 := by omega
              subst j
              apply representative_graph_transport 1607 (by decide)
              exact SplitCase1607.no_ordered_weight_graph
      ·
        by_cases h1612 : j<1612
        ·
          by_cases h1610 : j<1610
          ·
            by_cases h1609 : j<1609
            ·
              have he : j=1608 := by omega
              subst j
              apply representative_graph_transport 1608 (by decide)
              exact SplitCase1608.no_ordered_weight_graph
            ·
              have he : j=1609 := by omega
              subst j
              apply representative_graph_transport 1609 (by decide)
              exact SplitCase1609.no_ordered_weight_graph
          ·
            by_cases h1611 : j<1611
            ·
              have he : j=1610 := by omega
              subst j
              apply representative_graph_transport 1610 (by decide)
              exact SplitCase1610.no_ordered_weight_graph
            ·
              have he : j=1611 := by omega
              subst j
              apply representative_graph_transport 1611 (by decide)
              exact SplitCase1611.no_ordered_weight_graph
        ·
          by_cases h1614 : j<1614
          ·
            by_cases h1613 : j<1613
            ·
              have he : j=1612 := by omega
              subst j
              apply representative_graph_transport 1612 (by decide)
              exact SplitCase1612.no_ordered_weight_graph
            ·
              have he : j=1613 := by omega
              subst j
              apply representative_graph_transport 1613 (by decide)
              exact SplitCase1613.no_ordered_weight_graph
          ·
            by_cases h1615 : j<1615
            ·
              have he : j=1614 := by omega
              subst j
              apply representative_graph_transport 1614 (by decide)
              exact SplitCase1614.no_ordered_weight_graph
            ·
              have he : j=1615 := by omega
              subst j
              apply representative_graph_transport 1615 (by decide)
              exact SplitCase1615.no_ordered_weight_graph
    ·
      by_cases h1624 : j<1624
      ·
        by_cases h1620 : j<1620
        ·
          by_cases h1618 : j<1618
          ·
            by_cases h1617 : j<1617
            ·
              have he : j=1616 := by omega
              subst j
              apply representative_graph_transport 1616 (by decide)
              exact SplitCase1616.no_ordered_weight_graph
            ·
              have he : j=1617 := by omega
              subst j
              apply representative_graph_transport 1617 (by decide)
              exact SplitCase1617.no_ordered_weight_graph
          ·
            by_cases h1619 : j<1619
            ·
              have he : j=1618 := by omega
              subst j
              apply representative_graph_transport 1618 (by decide)
              exact SplitCase1618.no_ordered_weight_graph
            ·
              have he : j=1619 := by omega
              subst j
              apply representative_graph_transport 1619 (by decide)
              exact SplitCase1619.no_ordered_weight_graph
        ·
          by_cases h1622 : j<1622
          ·
            by_cases h1621 : j<1621
            ·
              have he : j=1620 := by omega
              subst j
              apply representative_graph_transport 1620 (by decide)
              exact SplitCase1620.no_ordered_weight_graph
            ·
              have he : j=1621 := by omega
              subst j
              apply representative_graph_transport 1621 (by decide)
              exact SplitCase1621.no_ordered_weight_graph
          ·
            by_cases h1623 : j<1623
            ·
              have he : j=1622 := by omega
              subst j
              apply representative_graph_transport 1622 (by decide)
              exact SplitCase1622.no_ordered_weight_graph
            ·
              have he : j=1623 := by omega
              subst j
              apply representative_graph_transport 1623 (by decide)
              exact SplitCase1623.no_ordered_weight_graph
      ·
        by_cases h1628 : j<1628
        ·
          by_cases h1626 : j<1626
          ·
            by_cases h1625 : j<1625
            ·
              have he : j=1624 := by omega
              subst j
              apply representative_graph_transport 1624 (by decide)
              exact SplitCase1624.no_ordered_weight_graph
            ·
              have he : j=1625 := by omega
              subst j
              apply representative_graph_transport 1625 (by decide)
              exact SplitCase1625.no_ordered_weight_graph
          ·
            by_cases h1627 : j<1627
            ·
              have he : j=1626 := by omega
              subst j
              apply representative_graph_transport 1626 (by decide)
              exact SplitCase1626.no_ordered_weight_graph
            ·
              have he : j=1627 := by omega
              subst j
              apply representative_graph_transport 1627 (by decide)
              exact SplitCase1627.no_ordered_weight_graph
        ·
          by_cases h1630 : j<1630
          ·
            by_cases h1629 : j<1629
            ·
              have he : j=1628 := by omega
              subst j
              apply representative_graph_transport 1628 (by decide)
              exact SplitCase1628.no_ordered_weight_graph
            ·
              have he : j=1629 := by omega
              subst j
              apply representative_graph_transport 1629 (by decide)
              exact SplitCase1629.no_ordered_weight_graph
          ·
            by_cases h1631 : j<1631
            ·
              have he : j=1630 := by omega
              subst j
              apply representative_graph_transport 1630 (by decide)
              exact SplitCase1630.no_ordered_weight_graph
            ·
              have he : j=1631 := by omega
              subst j
              apply representative_graph_transport 1631 (by decide)
              exact SplitCase1631.no_ordered_weight_graph
  ·
    by_cases h1648 : j<1648
    ·
      by_cases h1640 : j<1640
      ·
        by_cases h1636 : j<1636
        ·
          by_cases h1634 : j<1634
          ·
            by_cases h1633 : j<1633
            ·
              have he : j=1632 := by omega
              subst j
              apply representative_graph_transport 1632 (by decide)
              exact SplitCase1632.no_ordered_weight_graph
            ·
              have he : j=1633 := by omega
              subst j
              apply representative_graph_transport 1633 (by decide)
              exact SplitCase1633.no_ordered_weight_graph
          ·
            by_cases h1635 : j<1635
            ·
              have he : j=1634 := by omega
              subst j
              apply representative_graph_transport 1634 (by decide)
              exact SplitCase1634.no_ordered_weight_graph
            ·
              have he : j=1635 := by omega
              subst j
              apply representative_graph_transport 1635 (by decide)
              exact SplitCase1635.no_ordered_weight_graph
        ·
          by_cases h1638 : j<1638
          ·
            by_cases h1637 : j<1637
            ·
              have he : j=1636 := by omega
              subst j
              apply representative_graph_transport 1636 (by decide)
              exact SplitCase1636.no_ordered_weight_graph
            ·
              have he : j=1637 := by omega
              subst j
              apply representative_graph_transport 1637 (by decide)
              exact SplitCase1637.no_ordered_weight_graph
          ·
            by_cases h1639 : j<1639
            ·
              have he : j=1638 := by omega
              subst j
              apply representative_graph_transport 1638 (by decide)
              exact SplitCase1638.no_ordered_weight_graph
            ·
              have he : j=1639 := by omega
              subst j
              apply representative_graph_transport 1639 (by decide)
              exact SplitCase1639.no_ordered_weight_graph
      ·
        by_cases h1644 : j<1644
        ·
          by_cases h1642 : j<1642
          ·
            by_cases h1641 : j<1641
            ·
              have he : j=1640 := by omega
              subst j
              apply representative_graph_transport 1640 (by decide)
              exact SplitCase1640.no_ordered_weight_graph
            ·
              have he : j=1641 := by omega
              subst j
              apply representative_graph_transport 1641 (by decide)
              exact SplitCase1641.no_ordered_weight_graph
          ·
            by_cases h1643 : j<1643
            ·
              have he : j=1642 := by omega
              subst j
              apply representative_graph_transport 1642 (by decide)
              exact SplitCase1642.no_ordered_weight_graph
            ·
              have he : j=1643 := by omega
              subst j
              apply representative_graph_transport 1643 (by decide)
              exact SplitCase1643.no_ordered_weight_graph
        ·
          by_cases h1646 : j<1646
          ·
            by_cases h1645 : j<1645
            ·
              have he : j=1644 := by omega
              subst j
              apply representative_graph_transport 1644 (by decide)
              exact SplitCase1644.no_ordered_weight_graph
            ·
              have he : j=1645 := by omega
              subst j
              apply representative_graph_transport 1645 (by decide)
              exact SplitCase1645.no_ordered_weight_graph
          ·
            by_cases h1647 : j<1647
            ·
              have he : j=1646 := by omega
              subst j
              apply representative_graph_transport 1646 (by decide)
              exact SplitCase1646.no_ordered_weight_graph
            ·
              have he : j=1647 := by omega
              subst j
              apply representative_graph_transport 1647 (by decide)
              exact SplitCase1647.no_ordered_weight_graph
    ·
      by_cases h1656 : j<1656
      ·
        by_cases h1652 : j<1652
        ·
          by_cases h1650 : j<1650
          ·
            by_cases h1649 : j<1649
            ·
              have he : j=1648 := by omega
              subst j
              apply representative_graph_transport 1648 (by decide)
              exact SplitCase1648.no_ordered_weight_graph
            ·
              have he : j=1649 := by omega
              subst j
              apply representative_graph_transport 1649 (by decide)
              exact SplitCase1649.no_ordered_weight_graph
          ·
            by_cases h1651 : j<1651
            ·
              have he : j=1650 := by omega
              subst j
              apply representative_graph_transport 1650 (by decide)
              exact SplitCase1650.no_ordered_weight_graph
            ·
              have he : j=1651 := by omega
              subst j
              apply representative_graph_transport 1651 (by decide)
              exact SplitCase1651.no_ordered_weight_graph
        ·
          by_cases h1654 : j<1654
          ·
            by_cases h1653 : j<1653
            ·
              have he : j=1652 := by omega
              subst j
              apply representative_graph_transport 1652 (by decide)
              exact SplitCase1652.no_ordered_weight_graph
            ·
              have he : j=1653 := by omega
              subst j
              apply representative_graph_transport 1653 (by decide)
              exact SplitCase1653.no_ordered_weight_graph
          ·
            by_cases h1655 : j<1655
            ·
              have he : j=1654 := by omega
              subst j
              apply representative_graph_transport 1654 (by decide)
              exact SplitCase1654.no_ordered_weight_graph
            ·
              have he : j=1655 := by omega
              subst j
              apply representative_graph_transport 1655 (by decide)
              exact SplitCase1655.no_ordered_weight_graph
      ·
        by_cases h1660 : j<1660
        ·
          by_cases h1658 : j<1658
          ·
            by_cases h1657 : j<1657
            ·
              have he : j=1656 := by omega
              subst j
              apply representative_graph_transport 1656 (by decide)
              exact SplitCase1656.no_ordered_weight_graph
            ·
              have he : j=1657 := by omega
              subst j
              apply representative_graph_transport 1657 (by decide)
              exact SplitCase1657.no_ordered_weight_graph
          ·
            by_cases h1659 : j<1659
            ·
              have he : j=1658 := by omega
              subst j
              apply representative_graph_transport 1658 (by decide)
              exact SplitCase1658.no_ordered_weight_graph
            ·
              have he : j=1659 := by omega
              subst j
              apply representative_graph_transport 1659 (by decide)
              exact SplitCase1659.no_ordered_weight_graph
        ·
          by_cases h1662 : j<1662
          ·
            by_cases h1661 : j<1661
            ·
              have he : j=1660 := by omega
              subst j
              apply representative_graph_transport 1660 (by decide)
              exact SplitCase1660.no_ordered_weight_graph
            ·
              have he : j=1661 := by omega
              subst j
              apply representative_graph_transport 1661 (by decide)
              exact SplitCase1661.no_ordered_weight_graph
          ·
            by_cases h1663 : j<1663
            ·
              have he : j=1662 := by omega
              subst j
              apply representative_graph_transport 1662 (by decide)
              exact SplitCase1662.no_ordered_weight_graph
            ·
              have he : j=1663 := by omega
              subst j
              apply representative_graph_transport 1663 (by decide)
              exact SplitCase1663.no_ordered_weight_graph
#print axioms no_saved_graphs_group025
end TanukiP62.SavedGraphCaseDispatch
