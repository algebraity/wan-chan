import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows034
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group034 : SavedGraphsExcludedOn 2176 2240 := by
  intro j hlo hhi
  by_cases h2208 : j<2208
  ·
    by_cases h2192 : j<2192
    ·
      by_cases h2184 : j<2184
      ·
        by_cases h2180 : j<2180
        ·
          by_cases h2178 : j<2178
          ·
            by_cases h2177 : j<2177
            ·
              have he : j=2176 := by omega
              subst j
              apply representative_graph_transport 2176 (by decide)
              exact GroupedCase2176.no_ordered_weight_graph
            ·
              have he : j=2177 := by omega
              subst j
              apply representative_graph_transport 2177 (by decide)
              exact GroupedCase2177.no_ordered_weight_graph
          ·
            by_cases h2179 : j<2179
            ·
              have he : j=2178 := by omega
              subst j
              apply representative_graph_transport 2178 (by decide)
              exact GroupedCase2178.no_ordered_weight_graph
            ·
              have he : j=2179 := by omega
              subst j
              apply representative_graph_transport 2179 (by decide)
              exact GroupedCase2179.no_ordered_weight_graph
        ·
          by_cases h2182 : j<2182
          ·
            by_cases h2181 : j<2181
            ·
              have he : j=2180 := by omega
              subst j
              apply representative_graph_transport 2180 (by decide)
              exact GroupedCase2180.no_ordered_weight_graph
            ·
              have he : j=2181 := by omega
              subst j
              apply representative_graph_transport 2181 (by decide)
              exact GroupedCase2181.no_ordered_weight_graph
          ·
            by_cases h2183 : j<2183
            ·
              have he : j=2182 := by omega
              subst j
              apply representative_graph_transport 2182 (by decide)
              exact GroupedCase2182.no_ordered_weight_graph
            ·
              have he : j=2183 := by omega
              subst j
              apply representative_graph_transport 2183 (by decide)
              exact GroupedCase2183.no_ordered_weight_graph
      ·
        by_cases h2188 : j<2188
        ·
          by_cases h2186 : j<2186
          ·
            by_cases h2185 : j<2185
            ·
              have he : j=2184 := by omega
              subst j
              apply representative_graph_transport 2184 (by decide)
              exact GroupedCase2184.no_ordered_weight_graph
            ·
              have he : j=2185 := by omega
              subst j
              apply representative_graph_transport 2185 (by decide)
              exact GroupedCase2185.no_ordered_weight_graph
          ·
            by_cases h2187 : j<2187
            ·
              have he : j=2186 := by omega
              subst j
              apply representative_graph_transport 2186 (by decide)
              exact GroupedCase2186.no_ordered_weight_graph
            ·
              have he : j=2187 := by omega
              subst j
              apply representative_graph_transport 2187 (by decide)
              exact GroupedCase2187.no_ordered_weight_graph
        ·
          by_cases h2190 : j<2190
          ·
            by_cases h2189 : j<2189
            ·
              have he : j=2188 := by omega
              subst j
              apply representative_graph_transport 2188 (by decide)
              exact GroupedCase2188.no_ordered_weight_graph
            ·
              have he : j=2189 := by omega
              subst j
              apply representative_graph_transport 2189 (by decide)
              exact GroupedCase2189.no_ordered_weight_graph
          ·
            by_cases h2191 : j<2191
            ·
              have he : j=2190 := by omega
              subst j
              apply representative_graph_transport 2190 (by decide)
              exact GroupedCase2190.no_ordered_weight_graph
            ·
              have he : j=2191 := by omega
              subst j
              apply representative_graph_transport 2191 (by decide)
              exact GroupedCase2191.no_ordered_weight_graph
    ·
      by_cases h2200 : j<2200
      ·
        by_cases h2196 : j<2196
        ·
          by_cases h2194 : j<2194
          ·
            by_cases h2193 : j<2193
            ·
              have he : j=2192 := by omega
              subst j
              apply representative_graph_transport 2192 (by decide)
              exact GroupedCase2192.no_ordered_weight_graph
            ·
              have he : j=2193 := by omega
              subst j
              apply representative_graph_transport 2193 (by decide)
              exact GroupedCase2193.no_ordered_weight_graph
          ·
            by_cases h2195 : j<2195
            ·
              have he : j=2194 := by omega
              subst j
              apply representative_graph_transport 2194 (by decide)
              exact GroupedCase2194.no_ordered_weight_graph
            ·
              have he : j=2195 := by omega
              subst j
              apply representative_graph_transport 2195 (by decide)
              exact GroupedCase2195.no_ordered_weight_graph
        ·
          by_cases h2198 : j<2198
          ·
            by_cases h2197 : j<2197
            ·
              have he : j=2196 := by omega
              subst j
              apply representative_graph_transport 2196 (by decide)
              exact GroupedCase2196.no_ordered_weight_graph
            ·
              have he : j=2197 := by omega
              subst j
              apply representative_graph_transport 2197 (by decide)
              exact GroupedCase2197.no_ordered_weight_graph
          ·
            by_cases h2199 : j<2199
            ·
              have he : j=2198 := by omega
              subst j
              apply representative_graph_transport 2198 (by decide)
              exact GroupedCase2198.no_ordered_weight_graph
            ·
              have he : j=2199 := by omega
              subst j
              apply representative_graph_transport 2199 (by decide)
              exact GroupedCase2199.no_ordered_weight_graph
      ·
        by_cases h2204 : j<2204
        ·
          by_cases h2202 : j<2202
          ·
            by_cases h2201 : j<2201
            ·
              have he : j=2200 := by omega
              subst j
              apply representative_graph_transport 2200 (by decide)
              exact GroupedCase2200.no_ordered_weight_graph
            ·
              have he : j=2201 := by omega
              subst j
              apply representative_graph_transport 2201 (by decide)
              exact GroupedCase2201.no_ordered_weight_graph
          ·
            by_cases h2203 : j<2203
            ·
              have he : j=2202 := by omega
              subst j
              apply representative_graph_transport 2202 (by decide)
              exact GroupedCase2202.no_ordered_weight_graph
            ·
              have he : j=2203 := by omega
              subst j
              apply representative_graph_transport 2203 (by decide)
              exact GroupedCase2203.no_ordered_weight_graph
        ·
          by_cases h2206 : j<2206
          ·
            by_cases h2205 : j<2205
            ·
              have he : j=2204 := by omega
              subst j
              apply representative_graph_transport 2204 (by decide)
              exact GroupedCase2204.no_ordered_weight_graph
            ·
              have he : j=2205 := by omega
              subst j
              apply representative_graph_transport 2205 (by decide)
              exact GroupedCase2205.no_ordered_weight_graph
          ·
            by_cases h2207 : j<2207
            ·
              have he : j=2206 := by omega
              subst j
              apply representative_graph_transport 2206 (by decide)
              exact GroupedCase2206.no_ordered_weight_graph
            ·
              have he : j=2207 := by omega
              subst j
              apply representative_graph_transport 2207 (by decide)
              exact GroupedCase2207.no_ordered_weight_graph
  ·
    by_cases h2224 : j<2224
    ·
      by_cases h2216 : j<2216
      ·
        by_cases h2212 : j<2212
        ·
          by_cases h2210 : j<2210
          ·
            by_cases h2209 : j<2209
            ·
              have he : j=2208 := by omega
              subst j
              apply representative_graph_transport 2208 (by decide)
              exact GroupedCase2208.no_ordered_weight_graph
            ·
              have he : j=2209 := by omega
              subst j
              apply representative_graph_transport 2209 (by decide)
              exact GroupedCase2209.no_ordered_weight_graph
          ·
            by_cases h2211 : j<2211
            ·
              have he : j=2210 := by omega
              subst j
              apply representative_graph_transport 2210 (by decide)
              exact GroupedCase2210.no_ordered_weight_graph
            ·
              have he : j=2211 := by omega
              subst j
              apply representative_graph_transport 2211 (by decide)
              exact GroupedCase2211.no_ordered_weight_graph
        ·
          by_cases h2214 : j<2214
          ·
            by_cases h2213 : j<2213
            ·
              have he : j=2212 := by omega
              subst j
              apply representative_graph_transport 2212 (by decide)
              exact GroupedCase2212.no_ordered_weight_graph
            ·
              have he : j=2213 := by omega
              subst j
              apply representative_graph_transport 2213 (by decide)
              exact GroupedCase2213.no_ordered_weight_graph
          ·
            by_cases h2215 : j<2215
            ·
              have he : j=2214 := by omega
              subst j
              apply representative_graph_transport 2214 (by decide)
              exact GroupedCase2214.no_ordered_weight_graph
            ·
              have he : j=2215 := by omega
              subst j
              apply representative_graph_transport 2215 (by decide)
              exact GroupedCase2215.no_ordered_weight_graph
      ·
        by_cases h2220 : j<2220
        ·
          by_cases h2218 : j<2218
          ·
            by_cases h2217 : j<2217
            ·
              have he : j=2216 := by omega
              subst j
              apply representative_graph_transport 2216 (by decide)
              exact GroupedCase2216.no_ordered_weight_graph
            ·
              have he : j=2217 := by omega
              subst j
              apply representative_graph_transport 2217 (by decide)
              exact GroupedCase2217.no_ordered_weight_graph
          ·
            by_cases h2219 : j<2219
            ·
              have he : j=2218 := by omega
              subst j
              apply representative_graph_transport 2218 (by decide)
              exact GroupedCase2218.no_ordered_weight_graph
            ·
              have he : j=2219 := by omega
              subst j
              apply representative_graph_transport 2219 (by decide)
              exact GroupedCase2219.no_ordered_weight_graph
        ·
          by_cases h2222 : j<2222
          ·
            by_cases h2221 : j<2221
            ·
              have he : j=2220 := by omega
              subst j
              apply representative_graph_transport 2220 (by decide)
              exact GroupedCase2220.no_ordered_weight_graph
            ·
              have he : j=2221 := by omega
              subst j
              apply representative_graph_transport 2221 (by decide)
              exact GroupedCase2221.no_ordered_weight_graph
          ·
            by_cases h2223 : j<2223
            ·
              have he : j=2222 := by omega
              subst j
              apply representative_graph_transport 2222 (by decide)
              exact GroupedCase2222.no_ordered_weight_graph
            ·
              have he : j=2223 := by omega
              subst j
              apply representative_graph_transport 2223 (by decide)
              exact GroupedCase2223.no_ordered_weight_graph
    ·
      by_cases h2232 : j<2232
      ·
        by_cases h2228 : j<2228
        ·
          by_cases h2226 : j<2226
          ·
            by_cases h2225 : j<2225
            ·
              have he : j=2224 := by omega
              subst j
              apply representative_graph_transport 2224 (by decide)
              exact GroupedCase2224.no_ordered_weight_graph
            ·
              have he : j=2225 := by omega
              subst j
              apply representative_graph_transport 2225 (by decide)
              exact GroupedCase2225.no_ordered_weight_graph
          ·
            by_cases h2227 : j<2227
            ·
              have he : j=2226 := by omega
              subst j
              apply representative_graph_transport 2226 (by decide)
              exact GroupedCase2226.no_ordered_weight_graph
            ·
              have he : j=2227 := by omega
              subst j
              apply representative_graph_transport 2227 (by decide)
              exact GroupedCase2227.no_ordered_weight_graph
        ·
          by_cases h2230 : j<2230
          ·
            by_cases h2229 : j<2229
            ·
              have he : j=2228 := by omega
              subst j
              apply representative_graph_transport 2228 (by decide)
              exact GroupedCase2228.no_ordered_weight_graph
            ·
              have he : j=2229 := by omega
              subst j
              apply representative_graph_transport 2229 (by decide)
              exact GroupedCase2229.no_ordered_weight_graph
          ·
            by_cases h2231 : j<2231
            ·
              have he : j=2230 := by omega
              subst j
              apply representative_graph_transport 2230 (by decide)
              exact GroupedCase2230.no_ordered_weight_graph
            ·
              have he : j=2231 := by omega
              subst j
              apply representative_graph_transport 2231 (by decide)
              exact GroupedCase2231.no_ordered_weight_graph
      ·
        by_cases h2236 : j<2236
        ·
          by_cases h2234 : j<2234
          ·
            by_cases h2233 : j<2233
            ·
              have he : j=2232 := by omega
              subst j
              apply representative_graph_transport 2232 (by decide)
              exact GroupedCase2232.no_ordered_weight_graph
            ·
              have he : j=2233 := by omega
              subst j
              apply representative_graph_transport 2233 (by decide)
              exact GroupedCase2233.no_ordered_weight_graph
          ·
            by_cases h2235 : j<2235
            ·
              have he : j=2234 := by omega
              subst j
              apply representative_graph_transport 2234 (by decide)
              exact GroupedCase2234.no_ordered_weight_graph
            ·
              have he : j=2235 := by omega
              subst j
              apply representative_graph_transport 2235 (by decide)
              exact GroupedCase2235.no_ordered_weight_graph
        ·
          by_cases h2238 : j<2238
          ·
            by_cases h2237 : j<2237
            ·
              have he : j=2236 := by omega
              subst j
              apply representative_graph_transport 2236 (by decide)
              exact GroupedCase2236.no_ordered_weight_graph
            ·
              have he : j=2237 := by omega
              subst j
              apply representative_graph_transport 2237 (by decide)
              exact GroupedCase2237.no_ordered_weight_graph
          ·
            by_cases h2239 : j<2239
            ·
              have he : j=2238 := by omega
              subst j
              apply representative_graph_transport 2238 (by decide)
              exact GroupedCase2238.no_ordered_weight_graph
            ·
              have he : j=2239 := by omega
              subst j
              apply representative_graph_transport 2239 (by decide)
              exact GroupedCase2239.no_ordered_weight_graph
#print axioms no_saved_graphs_group034
end TanukiP62.SavedGraphCaseDispatch
