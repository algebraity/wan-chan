import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows033
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group033 : SavedGraphsExcludedOn 2112 2176 := by
  intro j hlo hhi
  by_cases h2144 : j<2144
  ·
    by_cases h2128 : j<2128
    ·
      by_cases h2120 : j<2120
      ·
        by_cases h2116 : j<2116
        ·
          by_cases h2114 : j<2114
          ·
            by_cases h2113 : j<2113
            ·
              have he : j=2112 := by omega
              subst j
              apply representative_graph_transport 2112 (by decide)
              exact GroupedCase2112.no_ordered_weight_graph
            ·
              have he : j=2113 := by omega
              subst j
              apply representative_graph_transport 2113 (by decide)
              exact GroupedCase2113.no_ordered_weight_graph
          ·
            by_cases h2115 : j<2115
            ·
              have he : j=2114 := by omega
              subst j
              apply representative_graph_transport 2114 (by decide)
              exact GroupedCase2114.no_ordered_weight_graph
            ·
              have he : j=2115 := by omega
              subst j
              apply representative_graph_transport 2115 (by decide)
              exact GroupedCase2115.no_ordered_weight_graph
        ·
          by_cases h2118 : j<2118
          ·
            by_cases h2117 : j<2117
            ·
              have he : j=2116 := by omega
              subst j
              apply representative_graph_transport 2116 (by decide)
              exact GroupedCase2116.no_ordered_weight_graph
            ·
              have he : j=2117 := by omega
              subst j
              apply representative_graph_transport 2117 (by decide)
              exact GroupedCase2117.no_ordered_weight_graph
          ·
            by_cases h2119 : j<2119
            ·
              have he : j=2118 := by omega
              subst j
              apply representative_graph_transport 2118 (by decide)
              exact GroupedCase2118.no_ordered_weight_graph
            ·
              have he : j=2119 := by omega
              subst j
              apply representative_graph_transport 2119 (by decide)
              exact GroupedCase2119.no_ordered_weight_graph
      ·
        by_cases h2124 : j<2124
        ·
          by_cases h2122 : j<2122
          ·
            by_cases h2121 : j<2121
            ·
              have he : j=2120 := by omega
              subst j
              apply representative_graph_transport 2120 (by decide)
              exact GroupedCase2120.no_ordered_weight_graph
            ·
              have he : j=2121 := by omega
              subst j
              apply representative_graph_transport 2121 (by decide)
              exact GroupedCase2121.no_ordered_weight_graph
          ·
            by_cases h2123 : j<2123
            ·
              have he : j=2122 := by omega
              subst j
              apply representative_graph_transport 2122 (by decide)
              exact GroupedCase2122.no_ordered_weight_graph
            ·
              have he : j=2123 := by omega
              subst j
              apply representative_graph_transport 2123 (by decide)
              exact GroupedCase2123.no_ordered_weight_graph
        ·
          by_cases h2126 : j<2126
          ·
            by_cases h2125 : j<2125
            ·
              have he : j=2124 := by omega
              subst j
              apply representative_graph_transport 2124 (by decide)
              exact GroupedCase2124.no_ordered_weight_graph
            ·
              have he : j=2125 := by omega
              subst j
              apply representative_graph_transport 2125 (by decide)
              exact GroupedCase2125.no_ordered_weight_graph
          ·
            by_cases h2127 : j<2127
            ·
              have he : j=2126 := by omega
              subst j
              apply representative_graph_transport 2126 (by decide)
              exact GroupedCase2126.no_ordered_weight_graph
            ·
              have he : j=2127 := by omega
              subst j
              apply representative_graph_transport 2127 (by decide)
              exact GroupedCase2127.no_ordered_weight_graph
    ·
      by_cases h2136 : j<2136
      ·
        by_cases h2132 : j<2132
        ·
          by_cases h2130 : j<2130
          ·
            by_cases h2129 : j<2129
            ·
              have he : j=2128 := by omega
              subst j
              apply representative_graph_transport 2128 (by decide)
              exact GroupedCase2128.no_ordered_weight_graph
            ·
              have he : j=2129 := by omega
              subst j
              apply representative_graph_transport 2129 (by decide)
              exact GroupedCase2129.no_ordered_weight_graph
          ·
            by_cases h2131 : j<2131
            ·
              have he : j=2130 := by omega
              subst j
              apply representative_graph_transport 2130 (by decide)
              exact GroupedCase2130.no_ordered_weight_graph
            ·
              have he : j=2131 := by omega
              subst j
              apply representative_graph_transport 2131 (by decide)
              exact GroupedCase2131.no_ordered_weight_graph
        ·
          by_cases h2134 : j<2134
          ·
            by_cases h2133 : j<2133
            ·
              have he : j=2132 := by omega
              subst j
              apply representative_graph_transport 2132 (by decide)
              exact GroupedCase2132.no_ordered_weight_graph
            ·
              have he : j=2133 := by omega
              subst j
              apply representative_graph_transport 2133 (by decide)
              exact GroupedCase2133.no_ordered_weight_graph
          ·
            by_cases h2135 : j<2135
            ·
              have he : j=2134 := by omega
              subst j
              apply representative_graph_transport 2134 (by decide)
              exact GroupedCase2134.no_ordered_weight_graph
            ·
              have he : j=2135 := by omega
              subst j
              apply representative_graph_transport 2135 (by decide)
              exact GroupedCase2135.no_ordered_weight_graph
      ·
        by_cases h2140 : j<2140
        ·
          by_cases h2138 : j<2138
          ·
            by_cases h2137 : j<2137
            ·
              have he : j=2136 := by omega
              subst j
              apply representative_graph_transport 2136 (by decide)
              exact GroupedCase2136.no_ordered_weight_graph
            ·
              have he : j=2137 := by omega
              subst j
              apply representative_graph_transport 2137 (by decide)
              exact GroupedCase2137.no_ordered_weight_graph
          ·
            by_cases h2139 : j<2139
            ·
              have he : j=2138 := by omega
              subst j
              apply representative_graph_transport 2138 (by decide)
              exact GroupedCase2138.no_ordered_weight_graph
            ·
              have he : j=2139 := by omega
              subst j
              apply representative_graph_transport 2139 (by decide)
              exact GroupedCase2139.no_ordered_weight_graph
        ·
          by_cases h2142 : j<2142
          ·
            by_cases h2141 : j<2141
            ·
              have he : j=2140 := by omega
              subst j
              apply representative_graph_transport 2140 (by decide)
              exact GroupedCase2140.no_ordered_weight_graph
            ·
              have he : j=2141 := by omega
              subst j
              apply representative_graph_transport 2141 (by decide)
              exact GroupedCase2141.no_ordered_weight_graph
          ·
            by_cases h2143 : j<2143
            ·
              have he : j=2142 := by omega
              subst j
              apply representative_graph_transport 2142 (by decide)
              exact GroupedCase2142.no_ordered_weight_graph
            ·
              have he : j=2143 := by omega
              subst j
              apply representative_graph_transport 2143 (by decide)
              exact GroupedCase2143.no_ordered_weight_graph
  ·
    by_cases h2160 : j<2160
    ·
      by_cases h2152 : j<2152
      ·
        by_cases h2148 : j<2148
        ·
          by_cases h2146 : j<2146
          ·
            by_cases h2145 : j<2145
            ·
              have he : j=2144 := by omega
              subst j
              apply representative_graph_transport 2144 (by decide)
              exact GroupedCase2144.no_ordered_weight_graph
            ·
              have he : j=2145 := by omega
              subst j
              apply representative_graph_transport 2145 (by decide)
              exact GroupedCase2145.no_ordered_weight_graph
          ·
            by_cases h2147 : j<2147
            ·
              have he : j=2146 := by omega
              subst j
              apply representative_graph_transport 2146 (by decide)
              exact GroupedCase2146.no_ordered_weight_graph
            ·
              have he : j=2147 := by omega
              subst j
              apply representative_graph_transport 2147 (by decide)
              exact GroupedCase2147.no_ordered_weight_graph
        ·
          by_cases h2150 : j<2150
          ·
            by_cases h2149 : j<2149
            ·
              have he : j=2148 := by omega
              subst j
              apply representative_graph_transport 2148 (by decide)
              exact GroupedCase2148.no_ordered_weight_graph
            ·
              have he : j=2149 := by omega
              subst j
              apply representative_graph_transport 2149 (by decide)
              exact GroupedCase2149.no_ordered_weight_graph
          ·
            by_cases h2151 : j<2151
            ·
              have he : j=2150 := by omega
              subst j
              apply representative_graph_transport 2150 (by decide)
              exact GroupedCase2150.no_ordered_weight_graph
            ·
              have he : j=2151 := by omega
              subst j
              apply representative_graph_transport 2151 (by decide)
              exact GroupedCase2151.no_ordered_weight_graph
      ·
        by_cases h2156 : j<2156
        ·
          by_cases h2154 : j<2154
          ·
            by_cases h2153 : j<2153
            ·
              have he : j=2152 := by omega
              subst j
              apply representative_graph_transport 2152 (by decide)
              exact GroupedCase2152.no_ordered_weight_graph
            ·
              have he : j=2153 := by omega
              subst j
              apply representative_graph_transport 2153 (by decide)
              exact GroupedCase2153.no_ordered_weight_graph
          ·
            by_cases h2155 : j<2155
            ·
              have he : j=2154 := by omega
              subst j
              apply representative_graph_transport 2154 (by decide)
              exact GroupedCase2154.no_ordered_weight_graph
            ·
              have he : j=2155 := by omega
              subst j
              apply representative_graph_transport 2155 (by decide)
              exact GroupedCase2155.no_ordered_weight_graph
        ·
          by_cases h2158 : j<2158
          ·
            by_cases h2157 : j<2157
            ·
              have he : j=2156 := by omega
              subst j
              apply representative_graph_transport 2156 (by decide)
              exact GroupedCase2156.no_ordered_weight_graph
            ·
              have he : j=2157 := by omega
              subst j
              apply representative_graph_transport 2157 (by decide)
              exact GroupedCase2157.no_ordered_weight_graph
          ·
            by_cases h2159 : j<2159
            ·
              have he : j=2158 := by omega
              subst j
              apply representative_graph_transport 2158 (by decide)
              exact GroupedCase2158.no_ordered_weight_graph
            ·
              have he : j=2159 := by omega
              subst j
              apply representative_graph_transport 2159 (by decide)
              exact GroupedCase2159.no_ordered_weight_graph
    ·
      by_cases h2168 : j<2168
      ·
        by_cases h2164 : j<2164
        ·
          by_cases h2162 : j<2162
          ·
            by_cases h2161 : j<2161
            ·
              have he : j=2160 := by omega
              subst j
              apply representative_graph_transport 2160 (by decide)
              exact GroupedCase2160.no_ordered_weight_graph
            ·
              have he : j=2161 := by omega
              subst j
              apply representative_graph_transport 2161 (by decide)
              exact GroupedCase2161.no_ordered_weight_graph
          ·
            by_cases h2163 : j<2163
            ·
              have he : j=2162 := by omega
              subst j
              apply representative_graph_transport 2162 (by decide)
              exact GroupedCase2162.no_ordered_weight_graph
            ·
              have he : j=2163 := by omega
              subst j
              apply representative_graph_transport 2163 (by decide)
              exact GroupedCase2163.no_ordered_weight_graph
        ·
          by_cases h2166 : j<2166
          ·
            by_cases h2165 : j<2165
            ·
              have he : j=2164 := by omega
              subst j
              apply representative_graph_transport 2164 (by decide)
              exact GroupedCase2164.no_ordered_weight_graph
            ·
              have he : j=2165 := by omega
              subst j
              apply representative_graph_transport 2165 (by decide)
              exact GroupedCase2165.no_ordered_weight_graph
          ·
            by_cases h2167 : j<2167
            ·
              have he : j=2166 := by omega
              subst j
              apply representative_graph_transport 2166 (by decide)
              exact GroupedCase2166.no_ordered_weight_graph
            ·
              have he : j=2167 := by omega
              subst j
              apply representative_graph_transport 2167 (by decide)
              exact GroupedCase2167.no_ordered_weight_graph
      ·
        by_cases h2172 : j<2172
        ·
          by_cases h2170 : j<2170
          ·
            by_cases h2169 : j<2169
            ·
              have he : j=2168 := by omega
              subst j
              apply representative_graph_transport 2168 (by decide)
              exact GroupedCase2168.no_ordered_weight_graph
            ·
              have he : j=2169 := by omega
              subst j
              apply representative_graph_transport 2169 (by decide)
              exact GroupedCase2169.no_ordered_weight_graph
          ·
            by_cases h2171 : j<2171
            ·
              have he : j=2170 := by omega
              subst j
              apply representative_graph_transport 2170 (by decide)
              exact GroupedCase2170.no_ordered_weight_graph
            ·
              have he : j=2171 := by omega
              subst j
              apply representative_graph_transport 2171 (by decide)
              exact GroupedCase2171.no_ordered_weight_graph
        ·
          by_cases h2174 : j<2174
          ·
            by_cases h2173 : j<2173
            ·
              have he : j=2172 := by omega
              subst j
              apply representative_graph_transport 2172 (by decide)
              exact GroupedCase2172.no_ordered_weight_graph
            ·
              have he : j=2173 := by omega
              subst j
              apply representative_graph_transport 2173 (by decide)
              exact GroupedCase2173.no_ordered_weight_graph
          ·
            by_cases h2175 : j<2175
            ·
              have he : j=2174 := by omega
              subst j
              apply representative_graph_transport 2174 (by decide)
              exact GroupedCase2174.no_ordered_weight_graph
            ·
              have he : j=2175 := by omega
              subst j
              apply representative_graph_transport 2175 (by decide)
              exact GroupedCase2175.no_ordered_weight_graph
#print axioms no_saved_graphs_group033
end TanukiP62.SavedGraphCaseDispatch
