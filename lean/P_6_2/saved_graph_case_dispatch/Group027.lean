import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup027Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group027 : SavedGraphsExcludedOn 1728 1792 := by
  intro j hlo hhi
  by_cases h1760 : j<1760
  ·
    by_cases h1744 : j<1744
    ·
      by_cases h1736 : j<1736
      ·
        by_cases h1732 : j<1732
        ·
          by_cases h1730 : j<1730
          ·
            by_cases h1729 : j<1729
            ·
              have he : j=1728 := by omega
              subst j
              apply representative_graph_transport 1728 (by decide)
              exact SplitCase1728.no_ordered_weight_graph
            ·
              have he : j=1729 := by omega
              subst j
              apply representative_graph_transport 1729 (by decide)
              exact SplitCase1729.no_ordered_weight_graph
          ·
            by_cases h1731 : j<1731
            ·
              have he : j=1730 := by omega
              subst j
              apply representative_graph_transport 1730 (by decide)
              exact SplitCase1730.no_ordered_weight_graph
            ·
              have he : j=1731 := by omega
              subst j
              apply representative_graph_transport 1731 (by decide)
              exact SplitCase1731.no_ordered_weight_graph
        ·
          by_cases h1734 : j<1734
          ·
            by_cases h1733 : j<1733
            ·
              have he : j=1732 := by omega
              subst j
              apply representative_graph_transport 1732 (by decide)
              exact SplitCase1732.no_ordered_weight_graph
            ·
              have he : j=1733 := by omega
              subst j
              apply representative_graph_transport 1733 (by decide)
              exact SplitCase1733.no_ordered_weight_graph
          ·
            by_cases h1735 : j<1735
            ·
              have he : j=1734 := by omega
              subst j
              apply representative_graph_transport 1734 (by decide)
              exact SplitCase1734.no_ordered_weight_graph
            ·
              have he : j=1735 := by omega
              subst j
              apply representative_graph_transport 1735 (by decide)
              exact SplitCase1735.no_ordered_weight_graph
      ·
        by_cases h1740 : j<1740
        ·
          by_cases h1738 : j<1738
          ·
            by_cases h1737 : j<1737
            ·
              have he : j=1736 := by omega
              subst j
              apply representative_graph_transport 1736 (by decide)
              exact SplitCase1736.no_ordered_weight_graph
            ·
              have he : j=1737 := by omega
              subst j
              apply representative_graph_transport 1737 (by decide)
              exact SplitCase1737.no_ordered_weight_graph
          ·
            by_cases h1739 : j<1739
            ·
              have he : j=1738 := by omega
              subst j
              apply representative_graph_transport 1738 (by decide)
              exact SplitCase1738.no_ordered_weight_graph
            ·
              have he : j=1739 := by omega
              subst j
              apply representative_graph_transport 1739 (by decide)
              exact SplitCase1739.no_ordered_weight_graph
        ·
          by_cases h1742 : j<1742
          ·
            by_cases h1741 : j<1741
            ·
              have he : j=1740 := by omega
              subst j
              apply representative_graph_transport 1740 (by decide)
              exact SplitCase1740.no_ordered_weight_graph
            ·
              have he : j=1741 := by omega
              subst j
              apply representative_graph_transport 1741 (by decide)
              exact SplitCase1741.no_ordered_weight_graph
          ·
            by_cases h1743 : j<1743
            ·
              have he : j=1742 := by omega
              subst j
              apply representative_graph_transport 1742 (by decide)
              exact SplitCase1742.no_ordered_weight_graph
            ·
              have he : j=1743 := by omega
              subst j
              apply representative_graph_transport 1743 (by decide)
              exact SplitCase1743.no_ordered_weight_graph
    ·
      by_cases h1752 : j<1752
      ·
        by_cases h1748 : j<1748
        ·
          by_cases h1746 : j<1746
          ·
            by_cases h1745 : j<1745
            ·
              have he : j=1744 := by omega
              subst j
              apply representative_graph_transport 1744 (by decide)
              exact SplitCase1744.no_ordered_weight_graph
            ·
              have he : j=1745 := by omega
              subst j
              apply representative_graph_transport 1745 (by decide)
              exact SplitCase1745.no_ordered_weight_graph
          ·
            by_cases h1747 : j<1747
            ·
              have he : j=1746 := by omega
              subst j
              apply representative_graph_transport 1746 (by decide)
              exact SplitCase1746.no_ordered_weight_graph
            ·
              have he : j=1747 := by omega
              subst j
              apply representative_graph_transport 1747 (by decide)
              exact SplitCase1747.no_ordered_weight_graph
        ·
          by_cases h1750 : j<1750
          ·
            by_cases h1749 : j<1749
            ·
              have he : j=1748 := by omega
              subst j
              apply representative_graph_transport 1748 (by decide)
              exact SplitCase1748.no_ordered_weight_graph
            ·
              have he : j=1749 := by omega
              subst j
              apply representative_graph_transport 1749 (by decide)
              exact SplitCase1749.no_ordered_weight_graph
          ·
            by_cases h1751 : j<1751
            ·
              have he : j=1750 := by omega
              subst j
              apply representative_graph_transport 1750 (by decide)
              exact SplitCase1750.no_ordered_weight_graph
            ·
              have he : j=1751 := by omega
              subst j
              apply representative_graph_transport 1751 (by decide)
              exact SplitCase1751.no_ordered_weight_graph
      ·
        by_cases h1756 : j<1756
        ·
          by_cases h1754 : j<1754
          ·
            by_cases h1753 : j<1753
            ·
              have he : j=1752 := by omega
              subst j
              apply representative_graph_transport 1752 (by decide)
              exact SplitCase1752.no_ordered_weight_graph
            ·
              have he : j=1753 := by omega
              subst j
              apply representative_graph_transport 1753 (by decide)
              exact SplitCase1753.no_ordered_weight_graph
          ·
            by_cases h1755 : j<1755
            ·
              have he : j=1754 := by omega
              subst j
              apply representative_graph_transport 1754 (by decide)
              exact SplitCase1754.no_ordered_weight_graph
            ·
              have he : j=1755 := by omega
              subst j
              apply representative_graph_transport 1755 (by decide)
              exact SplitCase1755.no_ordered_weight_graph
        ·
          by_cases h1758 : j<1758
          ·
            by_cases h1757 : j<1757
            ·
              have he : j=1756 := by omega
              subst j
              apply representative_graph_transport 1756 (by decide)
              exact SplitCase1756.no_ordered_weight_graph
            ·
              have he : j=1757 := by omega
              subst j
              apply representative_graph_transport 1757 (by decide)
              exact SplitCase1757.no_ordered_weight_graph
          ·
            by_cases h1759 : j<1759
            ·
              have he : j=1758 := by omega
              subst j
              apply representative_graph_transport 1758 (by decide)
              exact SplitCase1758.no_ordered_weight_graph
            ·
              have he : j=1759 := by omega
              subst j
              apply representative_graph_transport 1759 (by decide)
              exact SplitCase1759.no_ordered_weight_graph
  ·
    by_cases h1776 : j<1776
    ·
      by_cases h1768 : j<1768
      ·
        by_cases h1764 : j<1764
        ·
          by_cases h1762 : j<1762
          ·
            by_cases h1761 : j<1761
            ·
              have he : j=1760 := by omega
              subst j
              apply representative_graph_transport 1760 (by decide)
              exact SplitCase1760.no_ordered_weight_graph
            ·
              have he : j=1761 := by omega
              subst j
              apply representative_graph_transport 1761 (by decide)
              exact SplitCase1761.no_ordered_weight_graph
          ·
            by_cases h1763 : j<1763
            ·
              have he : j=1762 := by omega
              subst j
              apply representative_graph_transport 1762 (by decide)
              exact SplitCase1762.no_ordered_weight_graph
            ·
              have he : j=1763 := by omega
              subst j
              apply representative_graph_transport 1763 (by decide)
              exact SplitCase1763.no_ordered_weight_graph
        ·
          by_cases h1766 : j<1766
          ·
            by_cases h1765 : j<1765
            ·
              have he : j=1764 := by omega
              subst j
              apply representative_graph_transport 1764 (by decide)
              exact SplitCase1764.no_ordered_weight_graph
            ·
              have he : j=1765 := by omega
              subst j
              apply representative_graph_transport 1765 (by decide)
              exact SplitCase1765.no_ordered_weight_graph
          ·
            by_cases h1767 : j<1767
            ·
              have he : j=1766 := by omega
              subst j
              apply representative_graph_transport 1766 (by decide)
              exact SplitCase1766.no_ordered_weight_graph
            ·
              have he : j=1767 := by omega
              subst j
              apply representative_graph_transport 1767 (by decide)
              exact SplitCase1767.no_ordered_weight_graph
      ·
        by_cases h1772 : j<1772
        ·
          by_cases h1770 : j<1770
          ·
            by_cases h1769 : j<1769
            ·
              have he : j=1768 := by omega
              subst j
              apply representative_graph_transport 1768 (by decide)
              exact SplitCase1768.no_ordered_weight_graph
            ·
              have he : j=1769 := by omega
              subst j
              apply representative_graph_transport 1769 (by decide)
              exact SplitCase1769.no_ordered_weight_graph
          ·
            by_cases h1771 : j<1771
            ·
              have he : j=1770 := by omega
              subst j
              apply representative_graph_transport 1770 (by decide)
              exact SplitCase1770.no_ordered_weight_graph
            ·
              have he : j=1771 := by omega
              subst j
              apply representative_graph_transport 1771 (by decide)
              exact SplitCase1771.no_ordered_weight_graph
        ·
          by_cases h1774 : j<1774
          ·
            by_cases h1773 : j<1773
            ·
              have he : j=1772 := by omega
              subst j
              apply representative_graph_transport 1772 (by decide)
              exact SplitCase1772.no_ordered_weight_graph
            ·
              have he : j=1773 := by omega
              subst j
              apply representative_graph_transport 1773 (by decide)
              exact SplitCase1773.no_ordered_weight_graph
          ·
            by_cases h1775 : j<1775
            ·
              have he : j=1774 := by omega
              subst j
              apply representative_graph_transport 1774 (by decide)
              exact SplitCase1774.no_ordered_weight_graph
            ·
              have he : j=1775 := by omega
              subst j
              apply representative_graph_transport 1775 (by decide)
              exact SplitCase1775.no_ordered_weight_graph
    ·
      by_cases h1784 : j<1784
      ·
        by_cases h1780 : j<1780
        ·
          by_cases h1778 : j<1778
          ·
            by_cases h1777 : j<1777
            ·
              have he : j=1776 := by omega
              subst j
              apply representative_graph_transport 1776 (by decide)
              exact SplitCase1776.no_ordered_weight_graph
            ·
              have he : j=1777 := by omega
              subst j
              apply representative_graph_transport 1777 (by decide)
              exact SplitCase1777.no_ordered_weight_graph
          ·
            by_cases h1779 : j<1779
            ·
              have he : j=1778 := by omega
              subst j
              apply representative_graph_transport 1778 (by decide)
              exact SplitCase1778.no_ordered_weight_graph
            ·
              have he : j=1779 := by omega
              subst j
              apply representative_graph_transport 1779 (by decide)
              exact SplitCase1779.no_ordered_weight_graph
        ·
          by_cases h1782 : j<1782
          ·
            by_cases h1781 : j<1781
            ·
              have he : j=1780 := by omega
              subst j
              apply representative_graph_transport 1780 (by decide)
              exact SplitCase1780.no_ordered_weight_graph
            ·
              have he : j=1781 := by omega
              subst j
              apply representative_graph_transport 1781 (by decide)
              exact SplitCase1781.no_ordered_weight_graph
          ·
            by_cases h1783 : j<1783
            ·
              have he : j=1782 := by omega
              subst j
              apply representative_graph_transport 1782 (by decide)
              exact SplitCase1782.no_ordered_weight_graph
            ·
              have he : j=1783 := by omega
              subst j
              apply representative_graph_transport 1783 (by decide)
              exact SplitCase1783.no_ordered_weight_graph
      ·
        by_cases h1788 : j<1788
        ·
          by_cases h1786 : j<1786
          ·
            by_cases h1785 : j<1785
            ·
              have he : j=1784 := by omega
              subst j
              apply representative_graph_transport 1784 (by decide)
              exact SplitCase1784.no_ordered_weight_graph
            ·
              have he : j=1785 := by omega
              subst j
              apply representative_graph_transport 1785 (by decide)
              exact SplitCase1785.no_ordered_weight_graph
          ·
            by_cases h1787 : j<1787
            ·
              have he : j=1786 := by omega
              subst j
              apply representative_graph_transport 1786 (by decide)
              exact SplitCase1786.no_ordered_weight_graph
            ·
              have he : j=1787 := by omega
              subst j
              apply representative_graph_transport 1787 (by decide)
              exact SplitCase1787.no_ordered_weight_graph
        ·
          by_cases h1790 : j<1790
          ·
            by_cases h1789 : j<1789
            ·
              have he : j=1788 := by omega
              subst j
              apply representative_graph_transport 1788 (by decide)
              exact SplitCase1788.no_ordered_weight_graph
            ·
              have he : j=1789 := by omega
              subst j
              apply representative_graph_transport 1789 (by decide)
              exact SplitCase1789.no_ordered_weight_graph
          ·
            by_cases h1791 : j<1791
            ·
              have he : j=1790 := by omega
              subst j
              apply representative_graph_transport 1790 (by decide)
              exact SplitCase1790.no_ordered_weight_graph
            ·
              have he : j=1791 := by omega
              subst j
              apply representative_graph_transport 1791 (by decide)
              exact SplitCase1791.no_ordered_weight_graph
#print axioms no_saved_graphs_group027
end TanukiP62.SavedGraphCaseDispatch
