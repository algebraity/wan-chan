import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup032Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group032 : SavedGraphsExcludedOn 2048 2112 := by
  intro j hlo hhi
  by_cases h2080 : j<2080
  ·
    by_cases h2064 : j<2064
    ·
      by_cases h2056 : j<2056
      ·
        by_cases h2052 : j<2052
        ·
          by_cases h2050 : j<2050
          ·
            by_cases h2049 : j<2049
            ·
              have he : j=2048 := by omega
              subst j
              apply representative_graph_transport 2048 (by decide)
              exact SplitCase2048.no_ordered_weight_graph
            ·
              have he : j=2049 := by omega
              subst j
              apply representative_graph_transport 2049 (by decide)
              exact SplitCase2049.no_ordered_weight_graph
          ·
            by_cases h2051 : j<2051
            ·
              have he : j=2050 := by omega
              subst j
              apply representative_graph_transport 2050 (by decide)
              exact SplitCase2050.no_ordered_weight_graph
            ·
              have he : j=2051 := by omega
              subst j
              apply representative_graph_transport 2051 (by decide)
              exact SplitCase2051.no_ordered_weight_graph
        ·
          by_cases h2054 : j<2054
          ·
            by_cases h2053 : j<2053
            ·
              have he : j=2052 := by omega
              subst j
              apply representative_graph_transport 2052 (by decide)
              exact SplitCase2052.no_ordered_weight_graph
            ·
              have he : j=2053 := by omega
              subst j
              apply representative_graph_transport 2053 (by decide)
              exact SplitCase2053.no_ordered_weight_graph
          ·
            by_cases h2055 : j<2055
            ·
              have he : j=2054 := by omega
              subst j
              apply representative_graph_transport 2054 (by decide)
              exact SplitCase2054.no_ordered_weight_graph
            ·
              have he : j=2055 := by omega
              subst j
              apply representative_graph_transport 2055 (by decide)
              exact SplitCase2055.no_ordered_weight_graph
      ·
        by_cases h2060 : j<2060
        ·
          by_cases h2058 : j<2058
          ·
            by_cases h2057 : j<2057
            ·
              have he : j=2056 := by omega
              subst j
              apply representative_graph_transport 2056 (by decide)
              exact SplitCase2056.no_ordered_weight_graph
            ·
              have he : j=2057 := by omega
              subst j
              apply representative_graph_transport 2057 (by decide)
              exact SplitCase2057.no_ordered_weight_graph
          ·
            by_cases h2059 : j<2059
            ·
              have he : j=2058 := by omega
              subst j
              apply representative_graph_transport 2058 (by decide)
              exact SplitCase2058.no_ordered_weight_graph
            ·
              have he : j=2059 := by omega
              subst j
              apply representative_graph_transport 2059 (by decide)
              exact SplitCase2059.no_ordered_weight_graph
        ·
          by_cases h2062 : j<2062
          ·
            by_cases h2061 : j<2061
            ·
              have he : j=2060 := by omega
              subst j
              apply representative_graph_transport 2060 (by decide)
              exact SplitCase2060.no_ordered_weight_graph
            ·
              have he : j=2061 := by omega
              subst j
              apply representative_graph_transport 2061 (by decide)
              exact SplitCase2061.no_ordered_weight_graph
          ·
            by_cases h2063 : j<2063
            ·
              have he : j=2062 := by omega
              subst j
              apply representative_graph_transport 2062 (by decide)
              exact SplitCase2062.no_ordered_weight_graph
            ·
              have he : j=2063 := by omega
              subst j
              apply representative_graph_transport 2063 (by decide)
              exact SplitCase2063.no_ordered_weight_graph
    ·
      by_cases h2072 : j<2072
      ·
        by_cases h2068 : j<2068
        ·
          by_cases h2066 : j<2066
          ·
            by_cases h2065 : j<2065
            ·
              have he : j=2064 := by omega
              subst j
              apply representative_graph_transport 2064 (by decide)
              exact SplitCase2064.no_ordered_weight_graph
            ·
              have he : j=2065 := by omega
              subst j
              apply representative_graph_transport 2065 (by decide)
              exact SplitCase2065.no_ordered_weight_graph
          ·
            by_cases h2067 : j<2067
            ·
              have he : j=2066 := by omega
              subst j
              apply representative_graph_transport 2066 (by decide)
              exact SplitCase2066.no_ordered_weight_graph
            ·
              have he : j=2067 := by omega
              subst j
              apply representative_graph_transport 2067 (by decide)
              exact SplitCase2067.no_ordered_weight_graph
        ·
          by_cases h2070 : j<2070
          ·
            by_cases h2069 : j<2069
            ·
              have he : j=2068 := by omega
              subst j
              apply representative_graph_transport 2068 (by decide)
              exact SplitCase2068.no_ordered_weight_graph
            ·
              have he : j=2069 := by omega
              subst j
              apply representative_graph_transport 2069 (by decide)
              exact SplitCase2069.no_ordered_weight_graph
          ·
            by_cases h2071 : j<2071
            ·
              have he : j=2070 := by omega
              subst j
              apply representative_graph_transport 2070 (by decide)
              exact SplitCase2070.no_ordered_weight_graph
            ·
              have he : j=2071 := by omega
              subst j
              apply representative_graph_transport 2071 (by decide)
              exact SplitCase2071.no_ordered_weight_graph
      ·
        by_cases h2076 : j<2076
        ·
          by_cases h2074 : j<2074
          ·
            by_cases h2073 : j<2073
            ·
              have he : j=2072 := by omega
              subst j
              apply representative_graph_transport 2072 (by decide)
              exact SplitCase2072.no_ordered_weight_graph
            ·
              have he : j=2073 := by omega
              subst j
              apply representative_graph_transport 2073 (by decide)
              exact SplitCase2073.no_ordered_weight_graph
          ·
            by_cases h2075 : j<2075
            ·
              have he : j=2074 := by omega
              subst j
              apply representative_graph_transport 2074 (by decide)
              exact SplitCase2074.no_ordered_weight_graph
            ·
              have he : j=2075 := by omega
              subst j
              apply representative_graph_transport 2075 (by decide)
              exact SplitCase2075.no_ordered_weight_graph
        ·
          by_cases h2078 : j<2078
          ·
            by_cases h2077 : j<2077
            ·
              have he : j=2076 := by omega
              subst j
              apply representative_graph_transport 2076 (by decide)
              exact SplitCase2076.no_ordered_weight_graph
            ·
              have he : j=2077 := by omega
              subst j
              apply representative_graph_transport 2077 (by decide)
              exact SplitCase2077.no_ordered_weight_graph
          ·
            by_cases h2079 : j<2079
            ·
              have he : j=2078 := by omega
              subst j
              apply representative_graph_transport 2078 (by decide)
              exact SplitCase2078.no_ordered_weight_graph
            ·
              have he : j=2079 := by omega
              subst j
              apply representative_graph_transport 2079 (by decide)
              exact SplitCase2079.no_ordered_weight_graph
  ·
    by_cases h2096 : j<2096
    ·
      by_cases h2088 : j<2088
      ·
        by_cases h2084 : j<2084
        ·
          by_cases h2082 : j<2082
          ·
            by_cases h2081 : j<2081
            ·
              have he : j=2080 := by omega
              subst j
              apply representative_graph_transport 2080 (by decide)
              exact SplitCase2080.no_ordered_weight_graph
            ·
              have he : j=2081 := by omega
              subst j
              apply representative_graph_transport 2081 (by decide)
              exact SplitCase2081.no_ordered_weight_graph
          ·
            by_cases h2083 : j<2083
            ·
              have he : j=2082 := by omega
              subst j
              apply representative_graph_transport 2082 (by decide)
              exact SplitCase2082.no_ordered_weight_graph
            ·
              have he : j=2083 := by omega
              subst j
              apply representative_graph_transport 2083 (by decide)
              exact SplitCase2083.no_ordered_weight_graph
        ·
          by_cases h2086 : j<2086
          ·
            by_cases h2085 : j<2085
            ·
              have he : j=2084 := by omega
              subst j
              apply representative_graph_transport 2084 (by decide)
              exact SplitCase2084.no_ordered_weight_graph
            ·
              have he : j=2085 := by omega
              subst j
              apply representative_graph_transport 2085 (by decide)
              exact SplitCase2085.no_ordered_weight_graph
          ·
            by_cases h2087 : j<2087
            ·
              have he : j=2086 := by omega
              subst j
              apply representative_graph_transport 2086 (by decide)
              exact SplitCase2086.no_ordered_weight_graph
            ·
              have he : j=2087 := by omega
              subst j
              apply representative_graph_transport 2087 (by decide)
              exact SplitCase2087.no_ordered_weight_graph
      ·
        by_cases h2092 : j<2092
        ·
          by_cases h2090 : j<2090
          ·
            by_cases h2089 : j<2089
            ·
              have he : j=2088 := by omega
              subst j
              apply representative_graph_transport 2088 (by decide)
              exact SplitCase2088.no_ordered_weight_graph
            ·
              have he : j=2089 := by omega
              subst j
              apply representative_graph_transport 2089 (by decide)
              exact SplitCase2089.no_ordered_weight_graph
          ·
            by_cases h2091 : j<2091
            ·
              have he : j=2090 := by omega
              subst j
              apply representative_graph_transport 2090 (by decide)
              exact SplitCase2090.no_ordered_weight_graph
            ·
              have he : j=2091 := by omega
              subst j
              apply representative_graph_transport 2091 (by decide)
              exact SplitCase2091.no_ordered_weight_graph
        ·
          by_cases h2094 : j<2094
          ·
            by_cases h2093 : j<2093
            ·
              have he : j=2092 := by omega
              subst j
              apply representative_graph_transport 2092 (by decide)
              exact SplitCase2092.no_ordered_weight_graph
            ·
              have he : j=2093 := by omega
              subst j
              apply representative_graph_transport 2093 (by decide)
              exact SplitCase2093.no_ordered_weight_graph
          ·
            by_cases h2095 : j<2095
            ·
              have he : j=2094 := by omega
              subst j
              apply representative_graph_transport 2094 (by decide)
              exact SplitCase2094.no_ordered_weight_graph
            ·
              have he : j=2095 := by omega
              subst j
              apply representative_graph_transport 2095 (by decide)
              exact SplitCase2095.no_ordered_weight_graph
    ·
      by_cases h2104 : j<2104
      ·
        by_cases h2100 : j<2100
        ·
          by_cases h2098 : j<2098
          ·
            by_cases h2097 : j<2097
            ·
              have he : j=2096 := by omega
              subst j
              apply representative_graph_transport 2096 (by decide)
              exact SplitCase2096.no_ordered_weight_graph
            ·
              have he : j=2097 := by omega
              subst j
              apply representative_graph_transport 2097 (by decide)
              exact SplitCase2097.no_ordered_weight_graph
          ·
            by_cases h2099 : j<2099
            ·
              have he : j=2098 := by omega
              subst j
              apply representative_graph_transport 2098 (by decide)
              exact SplitCase2098.no_ordered_weight_graph
            ·
              have he : j=2099 := by omega
              subst j
              apply representative_graph_transport 2099 (by decide)
              exact SplitCase2099.no_ordered_weight_graph
        ·
          by_cases h2102 : j<2102
          ·
            by_cases h2101 : j<2101
            ·
              have he : j=2100 := by omega
              subst j
              apply representative_graph_transport 2100 (by decide)
              exact SplitCase2100.no_ordered_weight_graph
            ·
              have he : j=2101 := by omega
              subst j
              apply representative_graph_transport 2101 (by decide)
              exact SplitCase2101.no_ordered_weight_graph
          ·
            by_cases h2103 : j<2103
            ·
              have he : j=2102 := by omega
              subst j
              apply representative_graph_transport 2102 (by decide)
              exact SplitCase2102.no_ordered_weight_graph
            ·
              have he : j=2103 := by omega
              subst j
              apply representative_graph_transport 2103 (by decide)
              exact SplitCase2103.no_ordered_weight_graph
      ·
        by_cases h2108 : j<2108
        ·
          by_cases h2106 : j<2106
          ·
            by_cases h2105 : j<2105
            ·
              have he : j=2104 := by omega
              subst j
              apply representative_graph_transport 2104 (by decide)
              exact SplitCase2104.no_ordered_weight_graph
            ·
              have he : j=2105 := by omega
              subst j
              apply representative_graph_transport 2105 (by decide)
              exact SplitCase2105.no_ordered_weight_graph
          ·
            by_cases h2107 : j<2107
            ·
              have he : j=2106 := by omega
              subst j
              apply representative_graph_transport 2106 (by decide)
              exact SplitCase2106.no_ordered_weight_graph
            ·
              have he : j=2107 := by omega
              subst j
              apply representative_graph_transport 2107 (by decide)
              exact SplitCase2107.no_ordered_weight_graph
        ·
          by_cases h2110 : j<2110
          ·
            by_cases h2109 : j<2109
            ·
              have he : j=2108 := by omega
              subst j
              apply representative_graph_transport 2108 (by decide)
              exact SplitCase2108.no_ordered_weight_graph
            ·
              have he : j=2109 := by omega
              subst j
              apply representative_graph_transport 2109 (by decide)
              exact SplitCase2109.no_ordered_weight_graph
          ·
            by_cases h2111 : j<2111
            ·
              have he : j=2110 := by omega
              subst j
              apply representative_graph_transport 2110 (by decide)
              exact SplitCase2110.no_ordered_weight_graph
            ·
              have he : j=2111 := by omega
              subst j
              apply representative_graph_transport 2111 (by decide)
              exact SplitCase2111.no_ordered_weight_graph
#print axioms no_saved_graphs_group032
end TanukiP62.SavedGraphCaseDispatch
