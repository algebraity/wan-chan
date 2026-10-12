import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows030
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group030 : SavedGraphsExcludedOn 1920 1984 := by
  intro j hlo hhi
  by_cases h1952 : j<1952
  ·
    by_cases h1936 : j<1936
    ·
      by_cases h1928 : j<1928
      ·
        by_cases h1924 : j<1924
        ·
          by_cases h1922 : j<1922
          ·
            by_cases h1921 : j<1921
            ·
              have he : j=1920 := by omega
              subst j
              apply representative_graph_transport 1920 (by decide)
              exact GroupedCase1920.no_ordered_weight_graph
            ·
              have he : j=1921 := by omega
              subst j
              apply representative_graph_transport 1921 (by decide)
              exact GroupedCase1921.no_ordered_weight_graph
          ·
            by_cases h1923 : j<1923
            ·
              have he : j=1922 := by omega
              subst j
              apply representative_graph_transport 1922 (by decide)
              exact GroupedCase1922.no_ordered_weight_graph
            ·
              have he : j=1923 := by omega
              subst j
              apply representative_graph_transport 1923 (by decide)
              exact GroupedCase1923.no_ordered_weight_graph
        ·
          by_cases h1926 : j<1926
          ·
            by_cases h1925 : j<1925
            ·
              have he : j=1924 := by omega
              subst j
              apply representative_graph_transport 1924 (by decide)
              exact GroupedCase1924.no_ordered_weight_graph
            ·
              have he : j=1925 := by omega
              subst j
              apply representative_graph_transport 1925 (by decide)
              exact GroupedCase1925.no_ordered_weight_graph
          ·
            by_cases h1927 : j<1927
            ·
              have he : j=1926 := by omega
              subst j
              apply representative_graph_transport 1926 (by decide)
              exact GroupedCase1926.no_ordered_weight_graph
            ·
              have he : j=1927 := by omega
              subst j
              apply representative_graph_transport 1927 (by decide)
              exact GroupedCase1927.no_ordered_weight_graph
      ·
        by_cases h1932 : j<1932
        ·
          by_cases h1930 : j<1930
          ·
            by_cases h1929 : j<1929
            ·
              have he : j=1928 := by omega
              subst j
              apply representative_graph_transport 1928 (by decide)
              exact GroupedCase1928.no_ordered_weight_graph
            ·
              have he : j=1929 := by omega
              subst j
              apply representative_graph_transport 1929 (by decide)
              exact GroupedCase1929.no_ordered_weight_graph
          ·
            by_cases h1931 : j<1931
            ·
              have he : j=1930 := by omega
              subst j
              apply representative_graph_transport 1930 (by decide)
              exact GroupedCase1930.no_ordered_weight_graph
            ·
              have he : j=1931 := by omega
              subst j
              apply representative_graph_transport 1931 (by decide)
              exact GroupedCase1931.no_ordered_weight_graph
        ·
          by_cases h1934 : j<1934
          ·
            by_cases h1933 : j<1933
            ·
              have he : j=1932 := by omega
              subst j
              apply representative_graph_transport 1932 (by decide)
              exact GroupedCase1932.no_ordered_weight_graph
            ·
              have he : j=1933 := by omega
              subst j
              apply representative_graph_transport 1933 (by decide)
              exact GroupedCase1933.no_ordered_weight_graph
          ·
            by_cases h1935 : j<1935
            ·
              have he : j=1934 := by omega
              subst j
              apply representative_graph_transport 1934 (by decide)
              exact GroupedCase1934.no_ordered_weight_graph
            ·
              have he : j=1935 := by omega
              subst j
              apply representative_graph_transport 1935 (by decide)
              exact GroupedCase1935.no_ordered_weight_graph
    ·
      by_cases h1944 : j<1944
      ·
        by_cases h1940 : j<1940
        ·
          by_cases h1938 : j<1938
          ·
            by_cases h1937 : j<1937
            ·
              have he : j=1936 := by omega
              subst j
              apply representative_graph_transport 1936 (by decide)
              exact GroupedCase1936.no_ordered_weight_graph
            ·
              have he : j=1937 := by omega
              subst j
              apply representative_graph_transport 1937 (by decide)
              exact GroupedCase1937.no_ordered_weight_graph
          ·
            by_cases h1939 : j<1939
            ·
              have he : j=1938 := by omega
              subst j
              apply representative_graph_transport 1938 (by decide)
              exact GroupedCase1938.no_ordered_weight_graph
            ·
              have he : j=1939 := by omega
              subst j
              apply representative_graph_transport 1939 (by decide)
              exact GroupedCase1939.no_ordered_weight_graph
        ·
          by_cases h1942 : j<1942
          ·
            by_cases h1941 : j<1941
            ·
              have he : j=1940 := by omega
              subst j
              apply representative_graph_transport 1940 (by decide)
              exact GroupedCase1940.no_ordered_weight_graph
            ·
              have he : j=1941 := by omega
              subst j
              apply representative_graph_transport 1941 (by decide)
              exact GroupedCase1941.no_ordered_weight_graph
          ·
            by_cases h1943 : j<1943
            ·
              have he : j=1942 := by omega
              subst j
              apply representative_graph_transport 1942 (by decide)
              exact GroupedCase1942.no_ordered_weight_graph
            ·
              have he : j=1943 := by omega
              subst j
              apply representative_graph_transport 1943 (by decide)
              exact GroupedCase1943.no_ordered_weight_graph
      ·
        by_cases h1948 : j<1948
        ·
          by_cases h1946 : j<1946
          ·
            by_cases h1945 : j<1945
            ·
              have he : j=1944 := by omega
              subst j
              apply representative_graph_transport 1944 (by decide)
              exact GroupedCase1944.no_ordered_weight_graph
            ·
              have he : j=1945 := by omega
              subst j
              apply representative_graph_transport 1945 (by decide)
              exact GroupedCase1945.no_ordered_weight_graph
          ·
            by_cases h1947 : j<1947
            ·
              have he : j=1946 := by omega
              subst j
              apply representative_graph_transport 1946 (by decide)
              exact GroupedCase1946.no_ordered_weight_graph
            ·
              have he : j=1947 := by omega
              subst j
              apply representative_graph_transport 1947 (by decide)
              exact GroupedCase1947.no_ordered_weight_graph
        ·
          by_cases h1950 : j<1950
          ·
            by_cases h1949 : j<1949
            ·
              have he : j=1948 := by omega
              subst j
              apply representative_graph_transport 1948 (by decide)
              exact GroupedCase1948.no_ordered_weight_graph
            ·
              have he : j=1949 := by omega
              subst j
              apply representative_graph_transport 1949 (by decide)
              exact GroupedCase1949.no_ordered_weight_graph
          ·
            by_cases h1951 : j<1951
            ·
              have he : j=1950 := by omega
              subst j
              apply representative_graph_transport 1950 (by decide)
              exact GroupedCase1950.no_ordered_weight_graph
            ·
              have he : j=1951 := by omega
              subst j
              apply representative_graph_transport 1951 (by decide)
              exact GroupedCase1951.no_ordered_weight_graph
  ·
    by_cases h1968 : j<1968
    ·
      by_cases h1960 : j<1960
      ·
        by_cases h1956 : j<1956
        ·
          by_cases h1954 : j<1954
          ·
            by_cases h1953 : j<1953
            ·
              have he : j=1952 := by omega
              subst j
              apply representative_graph_transport 1952 (by decide)
              exact GroupedCase1952.no_ordered_weight_graph
            ·
              have he : j=1953 := by omega
              subst j
              apply representative_graph_transport 1953 (by decide)
              exact GroupedCase1953.no_ordered_weight_graph
          ·
            by_cases h1955 : j<1955
            ·
              have he : j=1954 := by omega
              subst j
              apply representative_graph_transport 1954 (by decide)
              exact GroupedCase1954.no_ordered_weight_graph
            ·
              have he : j=1955 := by omega
              subst j
              apply representative_graph_transport 1955 (by decide)
              exact GroupedCase1955.no_ordered_weight_graph
        ·
          by_cases h1958 : j<1958
          ·
            by_cases h1957 : j<1957
            ·
              have he : j=1956 := by omega
              subst j
              apply representative_graph_transport 1956 (by decide)
              exact GroupedCase1956.no_ordered_weight_graph
            ·
              have he : j=1957 := by omega
              subst j
              apply representative_graph_transport 1957 (by decide)
              exact GroupedCase1957.no_ordered_weight_graph
          ·
            by_cases h1959 : j<1959
            ·
              have he : j=1958 := by omega
              subst j
              apply representative_graph_transport 1958 (by decide)
              exact GroupedCase1958.no_ordered_weight_graph
            ·
              have he : j=1959 := by omega
              subst j
              apply representative_graph_transport 1959 (by decide)
              exact GroupedCase1959.no_ordered_weight_graph
      ·
        by_cases h1964 : j<1964
        ·
          by_cases h1962 : j<1962
          ·
            by_cases h1961 : j<1961
            ·
              have he : j=1960 := by omega
              subst j
              apply representative_graph_transport 1960 (by decide)
              exact GroupedCase1960.no_ordered_weight_graph
            ·
              have he : j=1961 := by omega
              subst j
              apply representative_graph_transport 1961 (by decide)
              exact GroupedCase1961.no_ordered_weight_graph
          ·
            by_cases h1963 : j<1963
            ·
              have he : j=1962 := by omega
              subst j
              apply representative_graph_transport 1962 (by decide)
              exact GroupedCase1962.no_ordered_weight_graph
            ·
              have he : j=1963 := by omega
              subst j
              apply representative_graph_transport 1963 (by decide)
              exact GroupedCase1963.no_ordered_weight_graph
        ·
          by_cases h1966 : j<1966
          ·
            by_cases h1965 : j<1965
            ·
              have he : j=1964 := by omega
              subst j
              apply representative_graph_transport 1964 (by decide)
              exact GroupedCase1964.no_ordered_weight_graph
            ·
              have he : j=1965 := by omega
              subst j
              apply representative_graph_transport 1965 (by decide)
              exact GroupedCase1965.no_ordered_weight_graph
          ·
            by_cases h1967 : j<1967
            ·
              have he : j=1966 := by omega
              subst j
              apply representative_graph_transport 1966 (by decide)
              exact GroupedCase1966.no_ordered_weight_graph
            ·
              have he : j=1967 := by omega
              subst j
              apply representative_graph_transport 1967 (by decide)
              exact GroupedCase1967.no_ordered_weight_graph
    ·
      by_cases h1976 : j<1976
      ·
        by_cases h1972 : j<1972
        ·
          by_cases h1970 : j<1970
          ·
            by_cases h1969 : j<1969
            ·
              have he : j=1968 := by omega
              subst j
              apply representative_graph_transport 1968 (by decide)
              exact GroupedCase1968.no_ordered_weight_graph
            ·
              have he : j=1969 := by omega
              subst j
              apply representative_graph_transport 1969 (by decide)
              exact GroupedCase1969.no_ordered_weight_graph
          ·
            by_cases h1971 : j<1971
            ·
              have he : j=1970 := by omega
              subst j
              apply representative_graph_transport 1970 (by decide)
              exact GroupedCase1970.no_ordered_weight_graph
            ·
              have he : j=1971 := by omega
              subst j
              apply representative_graph_transport 1971 (by decide)
              exact GroupedCase1971.no_ordered_weight_graph
        ·
          by_cases h1974 : j<1974
          ·
            by_cases h1973 : j<1973
            ·
              have he : j=1972 := by omega
              subst j
              apply representative_graph_transport 1972 (by decide)
              exact GroupedCase1972.no_ordered_weight_graph
            ·
              have he : j=1973 := by omega
              subst j
              apply representative_graph_transport 1973 (by decide)
              exact GroupedCase1973.no_ordered_weight_graph
          ·
            by_cases h1975 : j<1975
            ·
              have he : j=1974 := by omega
              subst j
              apply representative_graph_transport 1974 (by decide)
              exact GroupedCase1974.no_ordered_weight_graph
            ·
              have he : j=1975 := by omega
              subst j
              apply representative_graph_transport 1975 (by decide)
              exact GroupedCase1975.no_ordered_weight_graph
      ·
        by_cases h1980 : j<1980
        ·
          by_cases h1978 : j<1978
          ·
            by_cases h1977 : j<1977
            ·
              have he : j=1976 := by omega
              subst j
              apply representative_graph_transport 1976 (by decide)
              exact GroupedCase1976.no_ordered_weight_graph
            ·
              have he : j=1977 := by omega
              subst j
              apply representative_graph_transport 1977 (by decide)
              exact GroupedCase1977.no_ordered_weight_graph
          ·
            by_cases h1979 : j<1979
            ·
              have he : j=1978 := by omega
              subst j
              apply representative_graph_transport 1978 (by decide)
              exact GroupedCase1978.no_ordered_weight_graph
            ·
              have he : j=1979 := by omega
              subst j
              apply representative_graph_transport 1979 (by decide)
              exact GroupedCase1979.no_ordered_weight_graph
        ·
          by_cases h1982 : j<1982
          ·
            by_cases h1981 : j<1981
            ·
              have he : j=1980 := by omega
              subst j
              apply representative_graph_transport 1980 (by decide)
              exact GroupedCase1980.no_ordered_weight_graph
            ·
              have he : j=1981 := by omega
              subst j
              apply representative_graph_transport 1981 (by decide)
              exact GroupedCase1981.no_ordered_weight_graph
          ·
            by_cases h1983 : j<1983
            ·
              have he : j=1982 := by omega
              subst j
              apply representative_graph_transport 1982 (by decide)
              exact GroupedCase1982.no_ordered_weight_graph
            ·
              have he : j=1983 := by omega
              subst j
              apply representative_graph_transport 1983 (by decide)
              exact GroupedCase1983.no_ordered_weight_graph
#print axioms no_saved_graphs_group030
end TanukiP62.SavedGraphCaseDispatch
