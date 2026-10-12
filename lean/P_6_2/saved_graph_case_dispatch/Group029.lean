import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup029Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group029 : SavedGraphsExcludedOn 1856 1920 := by
  intro j hlo hhi
  by_cases h1888 : j<1888
  ·
    by_cases h1872 : j<1872
    ·
      by_cases h1864 : j<1864
      ·
        by_cases h1860 : j<1860
        ·
          by_cases h1858 : j<1858
          ·
            by_cases h1857 : j<1857
            ·
              have he : j=1856 := by omega
              subst j
              apply representative_graph_transport 1856 (by decide)
              exact SplitCase1856.no_ordered_weight_graph
            ·
              have he : j=1857 := by omega
              subst j
              apply representative_graph_transport 1857 (by decide)
              exact SplitCase1857.no_ordered_weight_graph
          ·
            by_cases h1859 : j<1859
            ·
              have he : j=1858 := by omega
              subst j
              apply representative_graph_transport 1858 (by decide)
              exact SplitCase1858.no_ordered_weight_graph
            ·
              have he : j=1859 := by omega
              subst j
              apply representative_graph_transport 1859 (by decide)
              exact SplitCase1859.no_ordered_weight_graph
        ·
          by_cases h1862 : j<1862
          ·
            by_cases h1861 : j<1861
            ·
              have he : j=1860 := by omega
              subst j
              apply representative_graph_transport 1860 (by decide)
              exact SplitCase1860.no_ordered_weight_graph
            ·
              have he : j=1861 := by omega
              subst j
              apply representative_graph_transport 1861 (by decide)
              exact SplitCase1861.no_ordered_weight_graph
          ·
            by_cases h1863 : j<1863
            ·
              have he : j=1862 := by omega
              subst j
              apply representative_graph_transport 1862 (by decide)
              exact SplitCase1862.no_ordered_weight_graph
            ·
              have he : j=1863 := by omega
              subst j
              apply representative_graph_transport 1863 (by decide)
              exact SplitCase1863.no_ordered_weight_graph
      ·
        by_cases h1868 : j<1868
        ·
          by_cases h1866 : j<1866
          ·
            by_cases h1865 : j<1865
            ·
              have he : j=1864 := by omega
              subst j
              apply representative_graph_transport 1864 (by decide)
              exact SplitCase1864.no_ordered_weight_graph
            ·
              have he : j=1865 := by omega
              subst j
              apply representative_graph_transport 1865 (by decide)
              exact SplitCase1865.no_ordered_weight_graph
          ·
            by_cases h1867 : j<1867
            ·
              have he : j=1866 := by omega
              subst j
              apply representative_graph_transport 1866 (by decide)
              exact SplitCase1866.no_ordered_weight_graph
            ·
              have he : j=1867 := by omega
              subst j
              apply representative_graph_transport 1867 (by decide)
              exact SplitCase1867.no_ordered_weight_graph
        ·
          by_cases h1870 : j<1870
          ·
            by_cases h1869 : j<1869
            ·
              have he : j=1868 := by omega
              subst j
              apply representative_graph_transport 1868 (by decide)
              exact SplitCase1868.no_ordered_weight_graph
            ·
              have he : j=1869 := by omega
              subst j
              apply representative_graph_transport 1869 (by decide)
              exact SplitCase1869.no_ordered_weight_graph
          ·
            by_cases h1871 : j<1871
            ·
              have he : j=1870 := by omega
              subst j
              apply representative_graph_transport 1870 (by decide)
              exact SplitCase1870.no_ordered_weight_graph
            ·
              have he : j=1871 := by omega
              subst j
              apply representative_graph_transport 1871 (by decide)
              exact SplitCase1871.no_ordered_weight_graph
    ·
      by_cases h1880 : j<1880
      ·
        by_cases h1876 : j<1876
        ·
          by_cases h1874 : j<1874
          ·
            by_cases h1873 : j<1873
            ·
              have he : j=1872 := by omega
              subst j
              apply representative_graph_transport 1872 (by decide)
              exact SplitCase1872.no_ordered_weight_graph
            ·
              have he : j=1873 := by omega
              subst j
              apply representative_graph_transport 1873 (by decide)
              exact SplitCase1873.no_ordered_weight_graph
          ·
            by_cases h1875 : j<1875
            ·
              have he : j=1874 := by omega
              subst j
              apply representative_graph_transport 1874 (by decide)
              exact SplitCase1874.no_ordered_weight_graph
            ·
              have he : j=1875 := by omega
              subst j
              apply representative_graph_transport 1875 (by decide)
              exact SplitCase1875.no_ordered_weight_graph
        ·
          by_cases h1878 : j<1878
          ·
            by_cases h1877 : j<1877
            ·
              have he : j=1876 := by omega
              subst j
              apply representative_graph_transport 1876 (by decide)
              exact SplitCase1876.no_ordered_weight_graph
            ·
              have he : j=1877 := by omega
              subst j
              apply representative_graph_transport 1877 (by decide)
              exact SplitCase1877.no_ordered_weight_graph
          ·
            by_cases h1879 : j<1879
            ·
              have he : j=1878 := by omega
              subst j
              apply representative_graph_transport 1878 (by decide)
              exact SplitCase1878.no_ordered_weight_graph
            ·
              have he : j=1879 := by omega
              subst j
              apply representative_graph_transport 1879 (by decide)
              exact SplitCase1879.no_ordered_weight_graph
      ·
        by_cases h1884 : j<1884
        ·
          by_cases h1882 : j<1882
          ·
            by_cases h1881 : j<1881
            ·
              have he : j=1880 := by omega
              subst j
              apply representative_graph_transport 1880 (by decide)
              exact SplitCase1880.no_ordered_weight_graph
            ·
              have he : j=1881 := by omega
              subst j
              apply representative_graph_transport 1881 (by decide)
              exact SplitCase1881.no_ordered_weight_graph
          ·
            by_cases h1883 : j<1883
            ·
              have he : j=1882 := by omega
              subst j
              apply representative_graph_transport 1882 (by decide)
              exact SplitCase1882.no_ordered_weight_graph
            ·
              have he : j=1883 := by omega
              subst j
              apply representative_graph_transport 1883 (by decide)
              exact SplitCase1883.no_ordered_weight_graph
        ·
          by_cases h1886 : j<1886
          ·
            by_cases h1885 : j<1885
            ·
              have he : j=1884 := by omega
              subst j
              apply representative_graph_transport 1884 (by decide)
              exact SplitCase1884.no_ordered_weight_graph
            ·
              have he : j=1885 := by omega
              subst j
              apply representative_graph_transport 1885 (by decide)
              exact SplitCase1885.no_ordered_weight_graph
          ·
            by_cases h1887 : j<1887
            ·
              have he : j=1886 := by omega
              subst j
              apply representative_graph_transport 1886 (by decide)
              exact SplitCase1886.no_ordered_weight_graph
            ·
              have he : j=1887 := by omega
              subst j
              apply representative_graph_transport 1887 (by decide)
              exact SplitCase1887.no_ordered_weight_graph
  ·
    by_cases h1904 : j<1904
    ·
      by_cases h1896 : j<1896
      ·
        by_cases h1892 : j<1892
        ·
          by_cases h1890 : j<1890
          ·
            by_cases h1889 : j<1889
            ·
              have he : j=1888 := by omega
              subst j
              apply representative_graph_transport 1888 (by decide)
              exact SplitCase1888.no_ordered_weight_graph
            ·
              have he : j=1889 := by omega
              subst j
              apply representative_graph_transport 1889 (by decide)
              exact SplitCase1889.no_ordered_weight_graph
          ·
            by_cases h1891 : j<1891
            ·
              have he : j=1890 := by omega
              subst j
              apply representative_graph_transport 1890 (by decide)
              exact SplitCase1890.no_ordered_weight_graph
            ·
              have he : j=1891 := by omega
              subst j
              apply representative_graph_transport 1891 (by decide)
              exact SplitCase1891.no_ordered_weight_graph
        ·
          by_cases h1894 : j<1894
          ·
            by_cases h1893 : j<1893
            ·
              have he : j=1892 := by omega
              subst j
              apply representative_graph_transport 1892 (by decide)
              exact SplitCase1892.no_ordered_weight_graph
            ·
              have he : j=1893 := by omega
              subst j
              apply representative_graph_transport 1893 (by decide)
              exact SplitCase1893.no_ordered_weight_graph
          ·
            by_cases h1895 : j<1895
            ·
              have he : j=1894 := by omega
              subst j
              apply representative_graph_transport 1894 (by decide)
              exact SplitCase1894.no_ordered_weight_graph
            ·
              have he : j=1895 := by omega
              subst j
              apply representative_graph_transport 1895 (by decide)
              exact SplitCase1895.no_ordered_weight_graph
      ·
        by_cases h1900 : j<1900
        ·
          by_cases h1898 : j<1898
          ·
            by_cases h1897 : j<1897
            ·
              have he : j=1896 := by omega
              subst j
              apply representative_graph_transport 1896 (by decide)
              exact SplitCase1896.no_ordered_weight_graph
            ·
              have he : j=1897 := by omega
              subst j
              apply representative_graph_transport 1897 (by decide)
              exact SplitCase1897.no_ordered_weight_graph
          ·
            by_cases h1899 : j<1899
            ·
              have he : j=1898 := by omega
              subst j
              apply representative_graph_transport 1898 (by decide)
              exact SplitCase1898.no_ordered_weight_graph
            ·
              have he : j=1899 := by omega
              subst j
              apply representative_graph_transport 1899 (by decide)
              exact SplitCase1899.no_ordered_weight_graph
        ·
          by_cases h1902 : j<1902
          ·
            by_cases h1901 : j<1901
            ·
              have he : j=1900 := by omega
              subst j
              apply representative_graph_transport 1900 (by decide)
              exact SplitCase1900.no_ordered_weight_graph
            ·
              have he : j=1901 := by omega
              subst j
              apply representative_graph_transport 1901 (by decide)
              exact SplitCase1901.no_ordered_weight_graph
          ·
            by_cases h1903 : j<1903
            ·
              have he : j=1902 := by omega
              subst j
              apply representative_graph_transport 1902 (by decide)
              exact SplitCase1902.no_ordered_weight_graph
            ·
              have he : j=1903 := by omega
              subst j
              apply representative_graph_transport 1903 (by decide)
              exact SplitCase1903.no_ordered_weight_graph
    ·
      by_cases h1912 : j<1912
      ·
        by_cases h1908 : j<1908
        ·
          by_cases h1906 : j<1906
          ·
            by_cases h1905 : j<1905
            ·
              have he : j=1904 := by omega
              subst j
              apply representative_graph_transport 1904 (by decide)
              exact SplitCase1904.no_ordered_weight_graph
            ·
              have he : j=1905 := by omega
              subst j
              apply representative_graph_transport 1905 (by decide)
              exact SplitCase1905.no_ordered_weight_graph
          ·
            by_cases h1907 : j<1907
            ·
              have he : j=1906 := by omega
              subst j
              apply representative_graph_transport 1906 (by decide)
              exact SplitCase1906.no_ordered_weight_graph
            ·
              have he : j=1907 := by omega
              subst j
              apply representative_graph_transport 1907 (by decide)
              exact SplitCase1907.no_ordered_weight_graph
        ·
          by_cases h1910 : j<1910
          ·
            by_cases h1909 : j<1909
            ·
              have he : j=1908 := by omega
              subst j
              apply representative_graph_transport 1908 (by decide)
              exact SplitCase1908.no_ordered_weight_graph
            ·
              have he : j=1909 := by omega
              subst j
              apply representative_graph_transport 1909 (by decide)
              exact SplitCase1909.no_ordered_weight_graph
          ·
            by_cases h1911 : j<1911
            ·
              have he : j=1910 := by omega
              subst j
              apply representative_graph_transport 1910 (by decide)
              exact SplitCase1910.no_ordered_weight_graph
            ·
              have he : j=1911 := by omega
              subst j
              apply representative_graph_transport 1911 (by decide)
              exact SplitCase1911.no_ordered_weight_graph
      ·
        by_cases h1916 : j<1916
        ·
          by_cases h1914 : j<1914
          ·
            by_cases h1913 : j<1913
            ·
              have he : j=1912 := by omega
              subst j
              apply representative_graph_transport 1912 (by decide)
              exact SplitCase1912.no_ordered_weight_graph
            ·
              have he : j=1913 := by omega
              subst j
              apply representative_graph_transport 1913 (by decide)
              exact SplitCase1913.no_ordered_weight_graph
          ·
            by_cases h1915 : j<1915
            ·
              have he : j=1914 := by omega
              subst j
              apply representative_graph_transport 1914 (by decide)
              exact SplitCase1914.no_ordered_weight_graph
            ·
              have he : j=1915 := by omega
              subst j
              apply representative_graph_transport 1915 (by decide)
              exact SplitCase1915.no_ordered_weight_graph
        ·
          by_cases h1918 : j<1918
          ·
            by_cases h1917 : j<1917
            ·
              have he : j=1916 := by omega
              subst j
              apply representative_graph_transport 1916 (by decide)
              exact SplitCase1916.no_ordered_weight_graph
            ·
              have he : j=1917 := by omega
              subst j
              apply representative_graph_transport 1917 (by decide)
              exact SplitCase1917.no_ordered_weight_graph
          ·
            by_cases h1919 : j<1919
            ·
              have he : j=1918 := by omega
              subst j
              apply representative_graph_transport 1918 (by decide)
              exact SplitCase1918.no_ordered_weight_graph
            ·
              have he : j=1919 := by omega
              subst j
              apply representative_graph_transport 1919 (by decide)
              exact SplitCase1919.no_ordered_weight_graph
#print axioms no_saved_graphs_group029
end TanukiP62.SavedGraphCaseDispatch
