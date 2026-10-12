import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup035Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group035 : SavedGraphsExcludedOn 2240 2304 := by
  intro j hlo hhi
  by_cases h2272 : j<2272
  ·
    by_cases h2256 : j<2256
    ·
      by_cases h2248 : j<2248
      ·
        by_cases h2244 : j<2244
        ·
          by_cases h2242 : j<2242
          ·
            by_cases h2241 : j<2241
            ·
              have he : j=2240 := by omega
              subst j
              apply representative_graph_transport 2240 (by decide)
              exact SplitCase2240.no_ordered_weight_graph
            ·
              have he : j=2241 := by omega
              subst j
              apply representative_graph_transport 2241 (by decide)
              exact SplitCase2241.no_ordered_weight_graph
          ·
            by_cases h2243 : j<2243
            ·
              have he : j=2242 := by omega
              subst j
              apply representative_graph_transport 2242 (by decide)
              exact SplitCase2242.no_ordered_weight_graph
            ·
              have he : j=2243 := by omega
              subst j
              apply representative_graph_transport 2243 (by decide)
              exact SplitCase2243.no_ordered_weight_graph
        ·
          by_cases h2246 : j<2246
          ·
            by_cases h2245 : j<2245
            ·
              have he : j=2244 := by omega
              subst j
              apply representative_graph_transport 2244 (by decide)
              exact SplitCase2244.no_ordered_weight_graph
            ·
              have he : j=2245 := by omega
              subst j
              apply representative_graph_transport 2245 (by decide)
              exact SplitCase2245.no_ordered_weight_graph
          ·
            by_cases h2247 : j<2247
            ·
              have he : j=2246 := by omega
              subst j
              apply representative_graph_transport 2246 (by decide)
              exact SplitCase2246.no_ordered_weight_graph
            ·
              have he : j=2247 := by omega
              subst j
              apply representative_graph_transport 2247 (by decide)
              exact SplitCase2247.no_ordered_weight_graph
      ·
        by_cases h2252 : j<2252
        ·
          by_cases h2250 : j<2250
          ·
            by_cases h2249 : j<2249
            ·
              have he : j=2248 := by omega
              subst j
              apply representative_graph_transport 2248 (by decide)
              exact SplitCase2248.no_ordered_weight_graph
            ·
              have he : j=2249 := by omega
              subst j
              apply representative_graph_transport 2249 (by decide)
              exact SplitCase2249.no_ordered_weight_graph
          ·
            by_cases h2251 : j<2251
            ·
              have he : j=2250 := by omega
              subst j
              apply representative_graph_transport 2250 (by decide)
              exact SplitCase2250.no_ordered_weight_graph
            ·
              have he : j=2251 := by omega
              subst j
              apply representative_graph_transport 2251 (by decide)
              exact SplitCase2251.no_ordered_weight_graph
        ·
          by_cases h2254 : j<2254
          ·
            by_cases h2253 : j<2253
            ·
              have he : j=2252 := by omega
              subst j
              apply representative_graph_transport 2252 (by decide)
              exact SplitCase2252.no_ordered_weight_graph
            ·
              have he : j=2253 := by omega
              subst j
              apply representative_graph_transport 2253 (by decide)
              exact SplitCase2253.no_ordered_weight_graph
          ·
            by_cases h2255 : j<2255
            ·
              have he : j=2254 := by omega
              subst j
              apply representative_graph_transport 2254 (by decide)
              exact SplitCase2254.no_ordered_weight_graph
            ·
              have he : j=2255 := by omega
              subst j
              apply representative_graph_transport 2255 (by decide)
              exact SplitCase2255.no_ordered_weight_graph
    ·
      by_cases h2264 : j<2264
      ·
        by_cases h2260 : j<2260
        ·
          by_cases h2258 : j<2258
          ·
            by_cases h2257 : j<2257
            ·
              have he : j=2256 := by omega
              subst j
              apply representative_graph_transport 2256 (by decide)
              exact SplitCase2256.no_ordered_weight_graph
            ·
              have he : j=2257 := by omega
              subst j
              apply representative_graph_transport 2257 (by decide)
              exact SplitCase2257.no_ordered_weight_graph
          ·
            by_cases h2259 : j<2259
            ·
              have he : j=2258 := by omega
              subst j
              apply representative_graph_transport 2258 (by decide)
              exact SplitCase2258.no_ordered_weight_graph
            ·
              have he : j=2259 := by omega
              subst j
              apply representative_graph_transport 2259 (by decide)
              exact SplitCase2259.no_ordered_weight_graph
        ·
          by_cases h2262 : j<2262
          ·
            by_cases h2261 : j<2261
            ·
              have he : j=2260 := by omega
              subst j
              apply representative_graph_transport 2260 (by decide)
              exact SplitCase2260.no_ordered_weight_graph
            ·
              have he : j=2261 := by omega
              subst j
              apply representative_graph_transport 2261 (by decide)
              exact SplitCase2261.no_ordered_weight_graph
          ·
            by_cases h2263 : j<2263
            ·
              have he : j=2262 := by omega
              subst j
              apply representative_graph_transport 2262 (by decide)
              exact SplitCase2262.no_ordered_weight_graph
            ·
              have he : j=2263 := by omega
              subst j
              apply representative_graph_transport 2263 (by decide)
              exact SplitCase2263.no_ordered_weight_graph
      ·
        by_cases h2268 : j<2268
        ·
          by_cases h2266 : j<2266
          ·
            by_cases h2265 : j<2265
            ·
              have he : j=2264 := by omega
              subst j
              apply representative_graph_transport 2264 (by decide)
              exact SplitCase2264.no_ordered_weight_graph
            ·
              have he : j=2265 := by omega
              subst j
              apply representative_graph_transport 2265 (by decide)
              exact SplitCase2265.no_ordered_weight_graph
          ·
            by_cases h2267 : j<2267
            ·
              have he : j=2266 := by omega
              subst j
              apply representative_graph_transport 2266 (by decide)
              exact SplitCase2266.no_ordered_weight_graph
            ·
              have he : j=2267 := by omega
              subst j
              apply representative_graph_transport 2267 (by decide)
              exact SplitCase2267.no_ordered_weight_graph
        ·
          by_cases h2270 : j<2270
          ·
            by_cases h2269 : j<2269
            ·
              have he : j=2268 := by omega
              subst j
              apply representative_graph_transport 2268 (by decide)
              exact SplitCase2268.no_ordered_weight_graph
            ·
              have he : j=2269 := by omega
              subst j
              apply representative_graph_transport 2269 (by decide)
              exact SplitCase2269.no_ordered_weight_graph
          ·
            by_cases h2271 : j<2271
            ·
              have he : j=2270 := by omega
              subst j
              apply representative_graph_transport 2270 (by decide)
              exact SplitCase2270.no_ordered_weight_graph
            ·
              have he : j=2271 := by omega
              subst j
              apply representative_graph_transport 2271 (by decide)
              exact SplitCase2271.no_ordered_weight_graph
  ·
    by_cases h2288 : j<2288
    ·
      by_cases h2280 : j<2280
      ·
        by_cases h2276 : j<2276
        ·
          by_cases h2274 : j<2274
          ·
            by_cases h2273 : j<2273
            ·
              have he : j=2272 := by omega
              subst j
              apply representative_graph_transport 2272 (by decide)
              exact SplitCase2272.no_ordered_weight_graph
            ·
              have he : j=2273 := by omega
              subst j
              apply representative_graph_transport 2273 (by decide)
              exact SplitCase2273.no_ordered_weight_graph
          ·
            by_cases h2275 : j<2275
            ·
              have he : j=2274 := by omega
              subst j
              apply representative_graph_transport 2274 (by decide)
              exact SplitCase2274.no_ordered_weight_graph
            ·
              have he : j=2275 := by omega
              subst j
              apply representative_graph_transport 2275 (by decide)
              exact SplitCase2275.no_ordered_weight_graph
        ·
          by_cases h2278 : j<2278
          ·
            by_cases h2277 : j<2277
            ·
              have he : j=2276 := by omega
              subst j
              apply representative_graph_transport 2276 (by decide)
              exact SplitCase2276.no_ordered_weight_graph
            ·
              have he : j=2277 := by omega
              subst j
              apply representative_graph_transport 2277 (by decide)
              exact SplitCase2277.no_ordered_weight_graph
          ·
            by_cases h2279 : j<2279
            ·
              have he : j=2278 := by omega
              subst j
              apply representative_graph_transport 2278 (by decide)
              exact SplitCase2278.no_ordered_weight_graph
            ·
              have he : j=2279 := by omega
              subst j
              apply representative_graph_transport 2279 (by decide)
              exact SplitCase2279.no_ordered_weight_graph
      ·
        by_cases h2284 : j<2284
        ·
          by_cases h2282 : j<2282
          ·
            by_cases h2281 : j<2281
            ·
              have he : j=2280 := by omega
              subst j
              apply representative_graph_transport 2280 (by decide)
              exact SplitCase2280.no_ordered_weight_graph
            ·
              have he : j=2281 := by omega
              subst j
              apply representative_graph_transport 2281 (by decide)
              exact SplitCase2281.no_ordered_weight_graph
          ·
            by_cases h2283 : j<2283
            ·
              have he : j=2282 := by omega
              subst j
              apply representative_graph_transport 2282 (by decide)
              exact SplitCase2282.no_ordered_weight_graph
            ·
              have he : j=2283 := by omega
              subst j
              apply representative_graph_transport 2283 (by decide)
              exact SplitCase2283.no_ordered_weight_graph
        ·
          by_cases h2286 : j<2286
          ·
            by_cases h2285 : j<2285
            ·
              have he : j=2284 := by omega
              subst j
              apply representative_graph_transport 2284 (by decide)
              exact SplitCase2284.no_ordered_weight_graph
            ·
              have he : j=2285 := by omega
              subst j
              apply representative_graph_transport 2285 (by decide)
              exact SplitCase2285.no_ordered_weight_graph
          ·
            by_cases h2287 : j<2287
            ·
              have he : j=2286 := by omega
              subst j
              apply representative_graph_transport 2286 (by decide)
              exact SplitCase2286.no_ordered_weight_graph
            ·
              have he : j=2287 := by omega
              subst j
              apply representative_graph_transport 2287 (by decide)
              exact SplitCase2287.no_ordered_weight_graph
    ·
      by_cases h2296 : j<2296
      ·
        by_cases h2292 : j<2292
        ·
          by_cases h2290 : j<2290
          ·
            by_cases h2289 : j<2289
            ·
              have he : j=2288 := by omega
              subst j
              apply representative_graph_transport 2288 (by decide)
              exact SplitCase2288.no_ordered_weight_graph
            ·
              have he : j=2289 := by omega
              subst j
              apply representative_graph_transport 2289 (by decide)
              exact SplitCase2289.no_ordered_weight_graph
          ·
            by_cases h2291 : j<2291
            ·
              have he : j=2290 := by omega
              subst j
              apply representative_graph_transport 2290 (by decide)
              exact SplitCase2290.no_ordered_weight_graph
            ·
              have he : j=2291 := by omega
              subst j
              apply representative_graph_transport 2291 (by decide)
              exact SplitCase2291.no_ordered_weight_graph
        ·
          by_cases h2294 : j<2294
          ·
            by_cases h2293 : j<2293
            ·
              have he : j=2292 := by omega
              subst j
              apply representative_graph_transport 2292 (by decide)
              exact SplitCase2292.no_ordered_weight_graph
            ·
              have he : j=2293 := by omega
              subst j
              apply representative_graph_transport 2293 (by decide)
              exact SplitCase2293.no_ordered_weight_graph
          ·
            by_cases h2295 : j<2295
            ·
              have he : j=2294 := by omega
              subst j
              apply representative_graph_transport 2294 (by decide)
              exact SplitCase2294.no_ordered_weight_graph
            ·
              have he : j=2295 := by omega
              subst j
              apply representative_graph_transport 2295 (by decide)
              exact SplitCase2295.no_ordered_weight_graph
      ·
        by_cases h2300 : j<2300
        ·
          by_cases h2298 : j<2298
          ·
            by_cases h2297 : j<2297
            ·
              have he : j=2296 := by omega
              subst j
              apply representative_graph_transport 2296 (by decide)
              exact SplitCase2296.no_ordered_weight_graph
            ·
              have he : j=2297 := by omega
              subst j
              apply representative_graph_transport 2297 (by decide)
              exact SplitCase2297.no_ordered_weight_graph
          ·
            by_cases h2299 : j<2299
            ·
              have he : j=2298 := by omega
              subst j
              apply representative_graph_transport 2298 (by decide)
              exact SplitCase2298.no_ordered_weight_graph
            ·
              have he : j=2299 := by omega
              subst j
              apply representative_graph_transport 2299 (by decide)
              exact SplitCase2299.no_ordered_weight_graph
        ·
          by_cases h2302 : j<2302
          ·
            by_cases h2301 : j<2301
            ·
              have he : j=2300 := by omega
              subst j
              apply representative_graph_transport 2300 (by decide)
              exact SplitCase2300.no_ordered_weight_graph
            ·
              have he : j=2301 := by omega
              subst j
              apply representative_graph_transport 2301 (by decide)
              exact SplitCase2301.no_ordered_weight_graph
          ·
            by_cases h2303 : j<2303
            ·
              have he : j=2302 := by omega
              subst j
              apply representative_graph_transport 2302 (by decide)
              exact SplitCase2302.no_ordered_weight_graph
            ·
              have he : j=2303 := by omega
              subst j
              apply representative_graph_transport 2303 (by decide)
              exact SplitCase2303.no_ordered_weight_graph
#print axioms no_saved_graphs_group035
end TanukiP62.SavedGraphCaseDispatch
