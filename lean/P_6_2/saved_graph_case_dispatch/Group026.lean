import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows026
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group026 : SavedGraphsExcludedOn 1664 1728 := by
  intro j hlo hhi
  by_cases h1696 : j<1696
  ·
    by_cases h1680 : j<1680
    ·
      by_cases h1672 : j<1672
      ·
        by_cases h1668 : j<1668
        ·
          by_cases h1666 : j<1666
          ·
            by_cases h1665 : j<1665
            ·
              have he : j=1664 := by omega
              subst j
              apply representative_graph_transport 1664 (by decide)
              exact GroupedCase1664.no_ordered_weight_graph
            ·
              have he : j=1665 := by omega
              subst j
              apply representative_graph_transport 1665 (by decide)
              exact GroupedCase1665.no_ordered_weight_graph
          ·
            by_cases h1667 : j<1667
            ·
              have he : j=1666 := by omega
              subst j
              apply representative_graph_transport 1666 (by decide)
              exact GroupedCase1666.no_ordered_weight_graph
            ·
              have he : j=1667 := by omega
              subst j
              apply representative_graph_transport 1667 (by decide)
              exact GroupedCase1667.no_ordered_weight_graph
        ·
          by_cases h1670 : j<1670
          ·
            by_cases h1669 : j<1669
            ·
              have he : j=1668 := by omega
              subst j
              apply representative_graph_transport 1668 (by decide)
              exact GroupedCase1668.no_ordered_weight_graph
            ·
              have he : j=1669 := by omega
              subst j
              apply representative_graph_transport 1669 (by decide)
              exact GroupedCase1669.no_ordered_weight_graph
          ·
            by_cases h1671 : j<1671
            ·
              have he : j=1670 := by omega
              subst j
              apply representative_graph_transport 1670 (by decide)
              exact GroupedCase1670.no_ordered_weight_graph
            ·
              have he : j=1671 := by omega
              subst j
              apply representative_graph_transport 1671 (by decide)
              exact GroupedCase1671.no_ordered_weight_graph
      ·
        by_cases h1676 : j<1676
        ·
          by_cases h1674 : j<1674
          ·
            by_cases h1673 : j<1673
            ·
              have he : j=1672 := by omega
              subst j
              apply representative_graph_transport 1672 (by decide)
              exact GroupedCase1672.no_ordered_weight_graph
            ·
              have he : j=1673 := by omega
              subst j
              apply representative_graph_transport 1673 (by decide)
              exact GroupedCase1673.no_ordered_weight_graph
          ·
            by_cases h1675 : j<1675
            ·
              have he : j=1674 := by omega
              subst j
              apply representative_graph_transport 1674 (by decide)
              exact GroupedCase1674.no_ordered_weight_graph
            ·
              have he : j=1675 := by omega
              subst j
              apply representative_graph_transport 1675 (by decide)
              exact GroupedCase1675.no_ordered_weight_graph
        ·
          by_cases h1678 : j<1678
          ·
            by_cases h1677 : j<1677
            ·
              have he : j=1676 := by omega
              subst j
              apply representative_graph_transport 1676 (by decide)
              exact GroupedCase1676.no_ordered_weight_graph
            ·
              have he : j=1677 := by omega
              subst j
              apply representative_graph_transport 1677 (by decide)
              exact GroupedCase1677.no_ordered_weight_graph
          ·
            by_cases h1679 : j<1679
            ·
              have he : j=1678 := by omega
              subst j
              apply representative_graph_transport 1678 (by decide)
              exact GroupedCase1678.no_ordered_weight_graph
            ·
              have he : j=1679 := by omega
              subst j
              apply representative_graph_transport 1679 (by decide)
              exact GroupedCase1679.no_ordered_weight_graph
    ·
      by_cases h1688 : j<1688
      ·
        by_cases h1684 : j<1684
        ·
          by_cases h1682 : j<1682
          ·
            by_cases h1681 : j<1681
            ·
              have he : j=1680 := by omega
              subst j
              apply representative_graph_transport 1680 (by decide)
              exact GroupedCase1680.no_ordered_weight_graph
            ·
              have he : j=1681 := by omega
              subst j
              apply representative_graph_transport 1681 (by decide)
              exact GroupedCase1681.no_ordered_weight_graph
          ·
            by_cases h1683 : j<1683
            ·
              have he : j=1682 := by omega
              subst j
              apply representative_graph_transport 1682 (by decide)
              exact GroupedCase1682.no_ordered_weight_graph
            ·
              have he : j=1683 := by omega
              subst j
              apply representative_graph_transport 1683 (by decide)
              exact GroupedCase1683.no_ordered_weight_graph
        ·
          by_cases h1686 : j<1686
          ·
            by_cases h1685 : j<1685
            ·
              have he : j=1684 := by omega
              subst j
              apply representative_graph_transport 1684 (by decide)
              exact GroupedCase1684.no_ordered_weight_graph
            ·
              have he : j=1685 := by omega
              subst j
              apply representative_graph_transport 1685 (by decide)
              exact GroupedCase1685.no_ordered_weight_graph
          ·
            by_cases h1687 : j<1687
            ·
              have he : j=1686 := by omega
              subst j
              apply representative_graph_transport 1686 (by decide)
              exact GroupedCase1686.no_ordered_weight_graph
            ·
              have he : j=1687 := by omega
              subst j
              apply representative_graph_transport 1687 (by decide)
              exact GroupedCase1687.no_ordered_weight_graph
      ·
        by_cases h1692 : j<1692
        ·
          by_cases h1690 : j<1690
          ·
            by_cases h1689 : j<1689
            ·
              have he : j=1688 := by omega
              subst j
              apply representative_graph_transport 1688 (by decide)
              exact GroupedCase1688.no_ordered_weight_graph
            ·
              have he : j=1689 := by omega
              subst j
              apply representative_graph_transport 1689 (by decide)
              exact GroupedCase1689.no_ordered_weight_graph
          ·
            by_cases h1691 : j<1691
            ·
              have he : j=1690 := by omega
              subst j
              apply representative_graph_transport 1690 (by decide)
              exact GroupedCase1690.no_ordered_weight_graph
            ·
              have he : j=1691 := by omega
              subst j
              apply representative_graph_transport 1691 (by decide)
              exact GroupedCase1691.no_ordered_weight_graph
        ·
          by_cases h1694 : j<1694
          ·
            by_cases h1693 : j<1693
            ·
              have he : j=1692 := by omega
              subst j
              apply representative_graph_transport 1692 (by decide)
              exact GroupedCase1692.no_ordered_weight_graph
            ·
              have he : j=1693 := by omega
              subst j
              apply representative_graph_transport 1693 (by decide)
              exact GroupedCase1693.no_ordered_weight_graph
          ·
            by_cases h1695 : j<1695
            ·
              have he : j=1694 := by omega
              subst j
              apply representative_graph_transport 1694 (by decide)
              exact GroupedCase1694.no_ordered_weight_graph
            ·
              have he : j=1695 := by omega
              subst j
              apply representative_graph_transport 1695 (by decide)
              exact GroupedCase1695.no_ordered_weight_graph
  ·
    by_cases h1712 : j<1712
    ·
      by_cases h1704 : j<1704
      ·
        by_cases h1700 : j<1700
        ·
          by_cases h1698 : j<1698
          ·
            by_cases h1697 : j<1697
            ·
              have he : j=1696 := by omega
              subst j
              apply representative_graph_transport 1696 (by decide)
              exact GroupedCase1696.no_ordered_weight_graph
            ·
              have he : j=1697 := by omega
              subst j
              apply representative_graph_transport 1697 (by decide)
              exact GroupedCase1697.no_ordered_weight_graph
          ·
            by_cases h1699 : j<1699
            ·
              have he : j=1698 := by omega
              subst j
              apply representative_graph_transport 1698 (by decide)
              exact GroupedCase1698.no_ordered_weight_graph
            ·
              have he : j=1699 := by omega
              subst j
              apply representative_graph_transport 1699 (by decide)
              exact GroupedCase1699.no_ordered_weight_graph
        ·
          by_cases h1702 : j<1702
          ·
            by_cases h1701 : j<1701
            ·
              have he : j=1700 := by omega
              subst j
              apply representative_graph_transport 1700 (by decide)
              exact GroupedCase1700.no_ordered_weight_graph
            ·
              have he : j=1701 := by omega
              subst j
              apply representative_graph_transport 1701 (by decide)
              exact GroupedCase1701.no_ordered_weight_graph
          ·
            by_cases h1703 : j<1703
            ·
              have he : j=1702 := by omega
              subst j
              apply representative_graph_transport 1702 (by decide)
              exact GroupedCase1702.no_ordered_weight_graph
            ·
              have he : j=1703 := by omega
              subst j
              apply representative_graph_transport 1703 (by decide)
              exact GroupedCase1703.no_ordered_weight_graph
      ·
        by_cases h1708 : j<1708
        ·
          by_cases h1706 : j<1706
          ·
            by_cases h1705 : j<1705
            ·
              have he : j=1704 := by omega
              subst j
              apply representative_graph_transport 1704 (by decide)
              exact GroupedCase1704.no_ordered_weight_graph
            ·
              have he : j=1705 := by omega
              subst j
              apply representative_graph_transport 1705 (by decide)
              exact GroupedCase1705.no_ordered_weight_graph
          ·
            by_cases h1707 : j<1707
            ·
              have he : j=1706 := by omega
              subst j
              apply representative_graph_transport 1706 (by decide)
              exact GroupedCase1706.no_ordered_weight_graph
            ·
              have he : j=1707 := by omega
              subst j
              apply representative_graph_transport 1707 (by decide)
              exact GroupedCase1707.no_ordered_weight_graph
        ·
          by_cases h1710 : j<1710
          ·
            by_cases h1709 : j<1709
            ·
              have he : j=1708 := by omega
              subst j
              apply representative_graph_transport 1708 (by decide)
              exact GroupedCase1708.no_ordered_weight_graph
            ·
              have he : j=1709 := by omega
              subst j
              apply representative_graph_transport 1709 (by decide)
              exact GroupedCase1709.no_ordered_weight_graph
          ·
            by_cases h1711 : j<1711
            ·
              have he : j=1710 := by omega
              subst j
              apply representative_graph_transport 1710 (by decide)
              exact GroupedCase1710.no_ordered_weight_graph
            ·
              have he : j=1711 := by omega
              subst j
              apply representative_graph_transport 1711 (by decide)
              exact GroupedCase1711.no_ordered_weight_graph
    ·
      by_cases h1720 : j<1720
      ·
        by_cases h1716 : j<1716
        ·
          by_cases h1714 : j<1714
          ·
            by_cases h1713 : j<1713
            ·
              have he : j=1712 := by omega
              subst j
              apply representative_graph_transport 1712 (by decide)
              exact GroupedCase1712.no_ordered_weight_graph
            ·
              have he : j=1713 := by omega
              subst j
              apply representative_graph_transport 1713 (by decide)
              exact GroupedCase1713.no_ordered_weight_graph
          ·
            by_cases h1715 : j<1715
            ·
              have he : j=1714 := by omega
              subst j
              apply representative_graph_transport 1714 (by decide)
              exact GroupedCase1714.no_ordered_weight_graph
            ·
              have he : j=1715 := by omega
              subst j
              apply representative_graph_transport 1715 (by decide)
              exact GroupedCase1715.no_ordered_weight_graph
        ·
          by_cases h1718 : j<1718
          ·
            by_cases h1717 : j<1717
            ·
              have he : j=1716 := by omega
              subst j
              apply representative_graph_transport 1716 (by decide)
              exact GroupedCase1716.no_ordered_weight_graph
            ·
              have he : j=1717 := by omega
              subst j
              apply representative_graph_transport 1717 (by decide)
              exact GroupedCase1717.no_ordered_weight_graph
          ·
            by_cases h1719 : j<1719
            ·
              have he : j=1718 := by omega
              subst j
              apply representative_graph_transport 1718 (by decide)
              exact GroupedCase1718.no_ordered_weight_graph
            ·
              have he : j=1719 := by omega
              subst j
              apply representative_graph_transport 1719 (by decide)
              exact GroupedCase1719.no_ordered_weight_graph
      ·
        by_cases h1724 : j<1724
        ·
          by_cases h1722 : j<1722
          ·
            by_cases h1721 : j<1721
            ·
              have he : j=1720 := by omega
              subst j
              apply representative_graph_transport 1720 (by decide)
              exact GroupedCase1720.no_ordered_weight_graph
            ·
              have he : j=1721 := by omega
              subst j
              apply representative_graph_transport 1721 (by decide)
              exact GroupedCase1721.no_ordered_weight_graph
          ·
            by_cases h1723 : j<1723
            ·
              have he : j=1722 := by omega
              subst j
              apply representative_graph_transport 1722 (by decide)
              exact GroupedCase1722.no_ordered_weight_graph
            ·
              have he : j=1723 := by omega
              subst j
              apply representative_graph_transport 1723 (by decide)
              exact GroupedCase1723.no_ordered_weight_graph
        ·
          by_cases h1726 : j<1726
          ·
            by_cases h1725 : j<1725
            ·
              have he : j=1724 := by omega
              subst j
              apply representative_graph_transport 1724 (by decide)
              exact GroupedCase1724.no_ordered_weight_graph
            ·
              have he : j=1725 := by omega
              subst j
              apply representative_graph_transport 1725 (by decide)
              exact GroupedCase1725.no_ordered_weight_graph
          ·
            by_cases h1727 : j<1727
            ·
              have he : j=1726 := by omega
              subst j
              apply representative_graph_transport 1726 (by decide)
              exact GroupedCase1726.no_ordered_weight_graph
            ·
              have he : j=1727 := by omega
              subst j
              apply representative_graph_transport 1727 (by decide)
              exact GroupedCase1727.no_ordered_weight_graph
#print axioms no_saved_graphs_group026
end TanukiP62.SavedGraphCaseDispatch
