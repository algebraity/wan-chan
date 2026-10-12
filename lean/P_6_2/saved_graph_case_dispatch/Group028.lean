import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup028Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group028 : SavedGraphsExcludedOn 1792 1856 := by
  intro j hlo hhi
  by_cases h1824 : j<1824
  ·
    by_cases h1808 : j<1808
    ·
      by_cases h1800 : j<1800
      ·
        by_cases h1796 : j<1796
        ·
          by_cases h1794 : j<1794
          ·
            by_cases h1793 : j<1793
            ·
              have he : j=1792 := by omega
              subst j
              apply representative_graph_transport 1792 (by decide)
              exact SplitCase1792.no_ordered_weight_graph
            ·
              have he : j=1793 := by omega
              subst j
              apply representative_graph_transport 1793 (by decide)
              exact SplitCase1793.no_ordered_weight_graph
          ·
            by_cases h1795 : j<1795
            ·
              have he : j=1794 := by omega
              subst j
              apply representative_graph_transport 1794 (by decide)
              exact SplitCase1794.no_ordered_weight_graph
            ·
              have he : j=1795 := by omega
              subst j
              apply representative_graph_transport 1795 (by decide)
              exact SplitCase1795.no_ordered_weight_graph
        ·
          by_cases h1798 : j<1798
          ·
            by_cases h1797 : j<1797
            ·
              have he : j=1796 := by omega
              subst j
              apply representative_graph_transport 1796 (by decide)
              exact SplitCase1796.no_ordered_weight_graph
            ·
              have he : j=1797 := by omega
              subst j
              apply representative_graph_transport 1797 (by decide)
              exact SplitCase1797.no_ordered_weight_graph
          ·
            by_cases h1799 : j<1799
            ·
              have he : j=1798 := by omega
              subst j
              apply representative_graph_transport 1798 (by decide)
              exact SplitCase1798.no_ordered_weight_graph
            ·
              have he : j=1799 := by omega
              subst j
              apply representative_graph_transport 1799 (by decide)
              exact SplitCase1799.no_ordered_weight_graph
      ·
        by_cases h1804 : j<1804
        ·
          by_cases h1802 : j<1802
          ·
            by_cases h1801 : j<1801
            ·
              have he : j=1800 := by omega
              subst j
              apply representative_graph_transport 1800 (by decide)
              exact SplitCase1800.no_ordered_weight_graph
            ·
              have he : j=1801 := by omega
              subst j
              apply representative_graph_transport 1801 (by decide)
              exact SplitCase1801.no_ordered_weight_graph
          ·
            by_cases h1803 : j<1803
            ·
              have he : j=1802 := by omega
              subst j
              apply representative_graph_transport 1802 (by decide)
              exact SplitCase1802.no_ordered_weight_graph
            ·
              have he : j=1803 := by omega
              subst j
              apply representative_graph_transport 1803 (by decide)
              exact SplitCase1803.no_ordered_weight_graph
        ·
          by_cases h1806 : j<1806
          ·
            by_cases h1805 : j<1805
            ·
              have he : j=1804 := by omega
              subst j
              apply representative_graph_transport 1804 (by decide)
              exact SplitCase1804.no_ordered_weight_graph
            ·
              have he : j=1805 := by omega
              subst j
              apply representative_graph_transport 1805 (by decide)
              exact SplitCase1805.no_ordered_weight_graph
          ·
            by_cases h1807 : j<1807
            ·
              have he : j=1806 := by omega
              subst j
              apply representative_graph_transport 1806 (by decide)
              exact SplitCase1806.no_ordered_weight_graph
            ·
              have he : j=1807 := by omega
              subst j
              apply representative_graph_transport 1807 (by decide)
              exact SplitCase1807.no_ordered_weight_graph
    ·
      by_cases h1816 : j<1816
      ·
        by_cases h1812 : j<1812
        ·
          by_cases h1810 : j<1810
          ·
            by_cases h1809 : j<1809
            ·
              have he : j=1808 := by omega
              subst j
              apply representative_graph_transport 1808 (by decide)
              exact SplitCase1808.no_ordered_weight_graph
            ·
              have he : j=1809 := by omega
              subst j
              apply representative_graph_transport 1809 (by decide)
              exact SplitCase1809.no_ordered_weight_graph
          ·
            by_cases h1811 : j<1811
            ·
              have he : j=1810 := by omega
              subst j
              apply representative_graph_transport 1810 (by decide)
              exact SplitCase1810.no_ordered_weight_graph
            ·
              have he : j=1811 := by omega
              subst j
              apply representative_graph_transport 1811 (by decide)
              exact SplitCase1811.no_ordered_weight_graph
        ·
          by_cases h1814 : j<1814
          ·
            by_cases h1813 : j<1813
            ·
              have he : j=1812 := by omega
              subst j
              apply representative_graph_transport 1812 (by decide)
              exact SplitCase1812.no_ordered_weight_graph
            ·
              have he : j=1813 := by omega
              subst j
              apply representative_graph_transport 1813 (by decide)
              exact SplitCase1813.no_ordered_weight_graph
          ·
            by_cases h1815 : j<1815
            ·
              have he : j=1814 := by omega
              subst j
              apply representative_graph_transport 1814 (by decide)
              exact SplitCase1814.no_ordered_weight_graph
            ·
              have he : j=1815 := by omega
              subst j
              apply representative_graph_transport 1815 (by decide)
              exact SplitCase1815.no_ordered_weight_graph
      ·
        by_cases h1820 : j<1820
        ·
          by_cases h1818 : j<1818
          ·
            by_cases h1817 : j<1817
            ·
              have he : j=1816 := by omega
              subst j
              apply representative_graph_transport 1816 (by decide)
              exact SplitCase1816.no_ordered_weight_graph
            ·
              have he : j=1817 := by omega
              subst j
              apply representative_graph_transport 1817 (by decide)
              exact SplitCase1817.no_ordered_weight_graph
          ·
            by_cases h1819 : j<1819
            ·
              have he : j=1818 := by omega
              subst j
              apply representative_graph_transport 1818 (by decide)
              exact SplitCase1818.no_ordered_weight_graph
            ·
              have he : j=1819 := by omega
              subst j
              apply representative_graph_transport 1819 (by decide)
              exact SplitCase1819.no_ordered_weight_graph
        ·
          by_cases h1822 : j<1822
          ·
            by_cases h1821 : j<1821
            ·
              have he : j=1820 := by omega
              subst j
              apply representative_graph_transport 1820 (by decide)
              exact SplitCase1820.no_ordered_weight_graph
            ·
              have he : j=1821 := by omega
              subst j
              apply representative_graph_transport 1821 (by decide)
              exact SplitCase1821.no_ordered_weight_graph
          ·
            by_cases h1823 : j<1823
            ·
              have he : j=1822 := by omega
              subst j
              apply representative_graph_transport 1822 (by decide)
              exact SplitCase1822.no_ordered_weight_graph
            ·
              have he : j=1823 := by omega
              subst j
              apply representative_graph_transport 1823 (by decide)
              exact SplitCase1823.no_ordered_weight_graph
  ·
    by_cases h1840 : j<1840
    ·
      by_cases h1832 : j<1832
      ·
        by_cases h1828 : j<1828
        ·
          by_cases h1826 : j<1826
          ·
            by_cases h1825 : j<1825
            ·
              have he : j=1824 := by omega
              subst j
              apply representative_graph_transport 1824 (by decide)
              exact SplitCase1824.no_ordered_weight_graph
            ·
              have he : j=1825 := by omega
              subst j
              apply representative_graph_transport 1825 (by decide)
              exact SplitCase1825.no_ordered_weight_graph
          ·
            by_cases h1827 : j<1827
            ·
              have he : j=1826 := by omega
              subst j
              apply representative_graph_transport 1826 (by decide)
              exact SplitCase1826.no_ordered_weight_graph
            ·
              have he : j=1827 := by omega
              subst j
              apply representative_graph_transport 1827 (by decide)
              exact SplitCase1827.no_ordered_weight_graph
        ·
          by_cases h1830 : j<1830
          ·
            by_cases h1829 : j<1829
            ·
              have he : j=1828 := by omega
              subst j
              apply representative_graph_transport 1828 (by decide)
              exact SplitCase1828.no_ordered_weight_graph
            ·
              have he : j=1829 := by omega
              subst j
              apply representative_graph_transport 1829 (by decide)
              exact SplitCase1829.no_ordered_weight_graph
          ·
            by_cases h1831 : j<1831
            ·
              have he : j=1830 := by omega
              subst j
              apply representative_graph_transport 1830 (by decide)
              exact SplitCase1830.no_ordered_weight_graph
            ·
              have he : j=1831 := by omega
              subst j
              apply representative_graph_transport 1831 (by decide)
              exact SplitCase1831.no_ordered_weight_graph
      ·
        by_cases h1836 : j<1836
        ·
          by_cases h1834 : j<1834
          ·
            by_cases h1833 : j<1833
            ·
              have he : j=1832 := by omega
              subst j
              apply representative_graph_transport 1832 (by decide)
              exact SplitCase1832.no_ordered_weight_graph
            ·
              have he : j=1833 := by omega
              subst j
              apply representative_graph_transport 1833 (by decide)
              exact SplitCase1833.no_ordered_weight_graph
          ·
            by_cases h1835 : j<1835
            ·
              have he : j=1834 := by omega
              subst j
              apply representative_graph_transport 1834 (by decide)
              exact SplitCase1834.no_ordered_weight_graph
            ·
              have he : j=1835 := by omega
              subst j
              apply representative_graph_transport 1835 (by decide)
              exact SplitCase1835.no_ordered_weight_graph
        ·
          by_cases h1838 : j<1838
          ·
            by_cases h1837 : j<1837
            ·
              have he : j=1836 := by omega
              subst j
              apply representative_graph_transport 1836 (by decide)
              exact SplitCase1836.no_ordered_weight_graph
            ·
              have he : j=1837 := by omega
              subst j
              apply representative_graph_transport 1837 (by decide)
              exact SplitCase1837.no_ordered_weight_graph
          ·
            by_cases h1839 : j<1839
            ·
              have he : j=1838 := by omega
              subst j
              apply representative_graph_transport 1838 (by decide)
              exact SplitCase1838.no_ordered_weight_graph
            ·
              have he : j=1839 := by omega
              subst j
              apply representative_graph_transport 1839 (by decide)
              exact SplitCase1839.no_ordered_weight_graph
    ·
      by_cases h1848 : j<1848
      ·
        by_cases h1844 : j<1844
        ·
          by_cases h1842 : j<1842
          ·
            by_cases h1841 : j<1841
            ·
              have he : j=1840 := by omega
              subst j
              apply representative_graph_transport 1840 (by decide)
              exact SplitCase1840.no_ordered_weight_graph
            ·
              have he : j=1841 := by omega
              subst j
              apply representative_graph_transport 1841 (by decide)
              exact SplitCase1841.no_ordered_weight_graph
          ·
            by_cases h1843 : j<1843
            ·
              have he : j=1842 := by omega
              subst j
              apply representative_graph_transport 1842 (by decide)
              exact SplitCase1842.no_ordered_weight_graph
            ·
              have he : j=1843 := by omega
              subst j
              apply representative_graph_transport 1843 (by decide)
              exact SplitCase1843.no_ordered_weight_graph
        ·
          by_cases h1846 : j<1846
          ·
            by_cases h1845 : j<1845
            ·
              have he : j=1844 := by omega
              subst j
              apply representative_graph_transport 1844 (by decide)
              exact SplitCase1844.no_ordered_weight_graph
            ·
              have he : j=1845 := by omega
              subst j
              apply representative_graph_transport 1845 (by decide)
              exact SplitCase1845.no_ordered_weight_graph
          ·
            by_cases h1847 : j<1847
            ·
              have he : j=1846 := by omega
              subst j
              apply representative_graph_transport 1846 (by decide)
              exact SplitCase1846.no_ordered_weight_graph
            ·
              have he : j=1847 := by omega
              subst j
              apply representative_graph_transport 1847 (by decide)
              exact SplitCase1847.no_ordered_weight_graph
      ·
        by_cases h1852 : j<1852
        ·
          by_cases h1850 : j<1850
          ·
            by_cases h1849 : j<1849
            ·
              have he : j=1848 := by omega
              subst j
              apply representative_graph_transport 1848 (by decide)
              exact SplitCase1848.no_ordered_weight_graph
            ·
              have he : j=1849 := by omega
              subst j
              apply representative_graph_transport 1849 (by decide)
              exact SplitCase1849.no_ordered_weight_graph
          ·
            by_cases h1851 : j<1851
            ·
              have he : j=1850 := by omega
              subst j
              apply representative_graph_transport 1850 (by decide)
              exact SplitCase1850.no_ordered_weight_graph
            ·
              have he : j=1851 := by omega
              subst j
              apply representative_graph_transport 1851 (by decide)
              exact SplitCase1851.no_ordered_weight_graph
        ·
          by_cases h1854 : j<1854
          ·
            by_cases h1853 : j<1853
            ·
              have he : j=1852 := by omega
              subst j
              apply representative_graph_transport 1852 (by decide)
              exact SplitCase1852.no_ordered_weight_graph
            ·
              have he : j=1853 := by omega
              subst j
              apply representative_graph_transport 1853 (by decide)
              exact SplitCase1853.no_ordered_weight_graph
          ·
            by_cases h1855 : j<1855
            ·
              have he : j=1854 := by omega
              subst j
              apply representative_graph_transport 1854 (by decide)
              exact SplitCase1854.no_ordered_weight_graph
            ·
              have he : j=1855 := by omega
              subst j
              apply representative_graph_transport 1855 (by decide)
              exact SplitCase1855.no_ordered_weight_graph
#print axioms no_saved_graphs_group028
end TanukiP62.SavedGraphCaseDispatch
