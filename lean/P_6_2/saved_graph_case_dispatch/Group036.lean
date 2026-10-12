import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup036Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group036 : SavedGraphsExcludedOn 2304 2368 := by
  intro j hlo hhi
  by_cases h2336 : j<2336
  ·
    by_cases h2320 : j<2320
    ·
      by_cases h2312 : j<2312
      ·
        by_cases h2308 : j<2308
        ·
          by_cases h2306 : j<2306
          ·
            by_cases h2305 : j<2305
            ·
              have he : j=2304 := by omega
              subst j
              apply representative_graph_transport 2304 (by decide)
              exact SplitCase2304.no_ordered_weight_graph
            ·
              have he : j=2305 := by omega
              subst j
              apply representative_graph_transport 2305 (by decide)
              exact SplitCase2305.no_ordered_weight_graph
          ·
            by_cases h2307 : j<2307
            ·
              have he : j=2306 := by omega
              subst j
              apply representative_graph_transport 2306 (by decide)
              exact SplitCase2306.no_ordered_weight_graph
            ·
              have he : j=2307 := by omega
              subst j
              apply representative_graph_transport 2307 (by decide)
              exact SplitCase2307.no_ordered_weight_graph
        ·
          by_cases h2310 : j<2310
          ·
            by_cases h2309 : j<2309
            ·
              have he : j=2308 := by omega
              subst j
              apply representative_graph_transport 2308 (by decide)
              exact SplitCase2308.no_ordered_weight_graph
            ·
              have he : j=2309 := by omega
              subst j
              apply representative_graph_transport 2309 (by decide)
              exact SplitCase2309.no_ordered_weight_graph
          ·
            by_cases h2311 : j<2311
            ·
              have he : j=2310 := by omega
              subst j
              apply representative_graph_transport 2310 (by decide)
              exact SplitCase2310.no_ordered_weight_graph
            ·
              have he : j=2311 := by omega
              subst j
              apply representative_graph_transport 2311 (by decide)
              exact SplitCase2311.no_ordered_weight_graph
      ·
        by_cases h2316 : j<2316
        ·
          by_cases h2314 : j<2314
          ·
            by_cases h2313 : j<2313
            ·
              have he : j=2312 := by omega
              subst j
              apply representative_graph_transport 2312 (by decide)
              exact SplitCase2312.no_ordered_weight_graph
            ·
              have he : j=2313 := by omega
              subst j
              apply representative_graph_transport 2313 (by decide)
              exact SplitCase2313.no_ordered_weight_graph
          ·
            by_cases h2315 : j<2315
            ·
              have he : j=2314 := by omega
              subst j
              apply representative_graph_transport 2314 (by decide)
              exact SplitCase2314.no_ordered_weight_graph
            ·
              have he : j=2315 := by omega
              subst j
              apply representative_graph_transport 2315 (by decide)
              exact SplitCase2315.no_ordered_weight_graph
        ·
          by_cases h2318 : j<2318
          ·
            by_cases h2317 : j<2317
            ·
              have he : j=2316 := by omega
              subst j
              apply representative_graph_transport 2316 (by decide)
              exact SplitCase2316.no_ordered_weight_graph
            ·
              have he : j=2317 := by omega
              subst j
              apply representative_graph_transport 2317 (by decide)
              exact SplitCase2317.no_ordered_weight_graph
          ·
            by_cases h2319 : j<2319
            ·
              have he : j=2318 := by omega
              subst j
              apply representative_graph_transport 2318 (by decide)
              exact SplitCase2318.no_ordered_weight_graph
            ·
              have he : j=2319 := by omega
              subst j
              apply representative_graph_transport 2319 (by decide)
              exact SplitCase2319.no_ordered_weight_graph
    ·
      by_cases h2328 : j<2328
      ·
        by_cases h2324 : j<2324
        ·
          by_cases h2322 : j<2322
          ·
            by_cases h2321 : j<2321
            ·
              have he : j=2320 := by omega
              subst j
              apply representative_graph_transport 2320 (by decide)
              exact SplitCase2320.no_ordered_weight_graph
            ·
              have he : j=2321 := by omega
              subst j
              apply representative_graph_transport 2321 (by decide)
              exact SplitCase2321.no_ordered_weight_graph
          ·
            by_cases h2323 : j<2323
            ·
              have he : j=2322 := by omega
              subst j
              apply representative_graph_transport 2322 (by decide)
              exact SplitCase2322.no_ordered_weight_graph
            ·
              have he : j=2323 := by omega
              subst j
              apply representative_graph_transport 2323 (by decide)
              exact SplitCase2323.no_ordered_weight_graph
        ·
          by_cases h2326 : j<2326
          ·
            by_cases h2325 : j<2325
            ·
              have he : j=2324 := by omega
              subst j
              apply representative_graph_transport 2324 (by decide)
              exact SplitCase2324.no_ordered_weight_graph
            ·
              have he : j=2325 := by omega
              subst j
              apply representative_graph_transport 2325 (by decide)
              exact SplitCase2325.no_ordered_weight_graph
          ·
            by_cases h2327 : j<2327
            ·
              have he : j=2326 := by omega
              subst j
              apply representative_graph_transport 2326 (by decide)
              exact SplitCase2326.no_ordered_weight_graph
            ·
              have he : j=2327 := by omega
              subst j
              apply representative_graph_transport 2327 (by decide)
              exact SplitCase2327.no_ordered_weight_graph
      ·
        by_cases h2332 : j<2332
        ·
          by_cases h2330 : j<2330
          ·
            by_cases h2329 : j<2329
            ·
              have he : j=2328 := by omega
              subst j
              apply representative_graph_transport 2328 (by decide)
              exact SplitCase2328.no_ordered_weight_graph
            ·
              have he : j=2329 := by omega
              subst j
              apply representative_graph_transport 2329 (by decide)
              exact SplitCase2329.no_ordered_weight_graph
          ·
            by_cases h2331 : j<2331
            ·
              have he : j=2330 := by omega
              subst j
              apply representative_graph_transport 2330 (by decide)
              exact SplitCase2330.no_ordered_weight_graph
            ·
              have he : j=2331 := by omega
              subst j
              apply representative_graph_transport 2331 (by decide)
              exact SplitCase2331.no_ordered_weight_graph
        ·
          by_cases h2334 : j<2334
          ·
            by_cases h2333 : j<2333
            ·
              have he : j=2332 := by omega
              subst j
              apply representative_graph_transport 2332 (by decide)
              exact SplitCase2332.no_ordered_weight_graph
            ·
              have he : j=2333 := by omega
              subst j
              apply representative_graph_transport 2333 (by decide)
              exact SplitCase2333.no_ordered_weight_graph
          ·
            by_cases h2335 : j<2335
            ·
              have he : j=2334 := by omega
              subst j
              apply representative_graph_transport 2334 (by decide)
              exact SplitCase2334.no_ordered_weight_graph
            ·
              have he : j=2335 := by omega
              subst j
              apply representative_graph_transport 2335 (by decide)
              exact SplitCase2335.no_ordered_weight_graph
  ·
    by_cases h2352 : j<2352
    ·
      by_cases h2344 : j<2344
      ·
        by_cases h2340 : j<2340
        ·
          by_cases h2338 : j<2338
          ·
            by_cases h2337 : j<2337
            ·
              have he : j=2336 := by omega
              subst j
              apply representative_graph_transport 2336 (by decide)
              exact SplitCase2336.no_ordered_weight_graph
            ·
              have he : j=2337 := by omega
              subst j
              apply representative_graph_transport 2337 (by decide)
              exact SplitCase2337.no_ordered_weight_graph
          ·
            by_cases h2339 : j<2339
            ·
              have he : j=2338 := by omega
              subst j
              apply representative_graph_transport 2338 (by decide)
              exact SplitCase2338.no_ordered_weight_graph
            ·
              have he : j=2339 := by omega
              subst j
              apply representative_graph_transport 2339 (by decide)
              exact SplitCase2339.no_ordered_weight_graph
        ·
          by_cases h2342 : j<2342
          ·
            by_cases h2341 : j<2341
            ·
              have he : j=2340 := by omega
              subst j
              apply representative_graph_transport 2340 (by decide)
              exact SplitCase2340.no_ordered_weight_graph
            ·
              have he : j=2341 := by omega
              subst j
              apply representative_graph_transport 2341 (by decide)
              exact SplitCase2341.no_ordered_weight_graph
          ·
            by_cases h2343 : j<2343
            ·
              have he : j=2342 := by omega
              subst j
              apply representative_graph_transport 2342 (by decide)
              exact SplitCase2342.no_ordered_weight_graph
            ·
              have he : j=2343 := by omega
              subst j
              apply representative_graph_transport 2343 (by decide)
              exact SplitCase2343.no_ordered_weight_graph
      ·
        by_cases h2348 : j<2348
        ·
          by_cases h2346 : j<2346
          ·
            by_cases h2345 : j<2345
            ·
              have he : j=2344 := by omega
              subst j
              apply representative_graph_transport 2344 (by decide)
              exact SplitCase2344.no_ordered_weight_graph
            ·
              have he : j=2345 := by omega
              subst j
              apply representative_graph_transport 2345 (by decide)
              exact SplitCase2345.no_ordered_weight_graph
          ·
            by_cases h2347 : j<2347
            ·
              have he : j=2346 := by omega
              subst j
              apply representative_graph_transport 2346 (by decide)
              exact SplitCase2346.no_ordered_weight_graph
            ·
              have he : j=2347 := by omega
              subst j
              apply representative_graph_transport 2347 (by decide)
              exact SplitCase2347.no_ordered_weight_graph
        ·
          by_cases h2350 : j<2350
          ·
            by_cases h2349 : j<2349
            ·
              have he : j=2348 := by omega
              subst j
              apply representative_graph_transport 2348 (by decide)
              exact SplitCase2348.no_ordered_weight_graph
            ·
              have he : j=2349 := by omega
              subst j
              apply representative_graph_transport 2349 (by decide)
              exact SplitCase2349.no_ordered_weight_graph
          ·
            by_cases h2351 : j<2351
            ·
              have he : j=2350 := by omega
              subst j
              apply representative_graph_transport 2350 (by decide)
              exact SplitCase2350.no_ordered_weight_graph
            ·
              have he : j=2351 := by omega
              subst j
              apply representative_graph_transport 2351 (by decide)
              exact SplitCase2351.no_ordered_weight_graph
    ·
      by_cases h2360 : j<2360
      ·
        by_cases h2356 : j<2356
        ·
          by_cases h2354 : j<2354
          ·
            by_cases h2353 : j<2353
            ·
              have he : j=2352 := by omega
              subst j
              apply representative_graph_transport 2352 (by decide)
              exact SplitCase2352.no_ordered_weight_graph
            ·
              have he : j=2353 := by omega
              subst j
              apply representative_graph_transport 2353 (by decide)
              exact SplitCase2353.no_ordered_weight_graph
          ·
            by_cases h2355 : j<2355
            ·
              have he : j=2354 := by omega
              subst j
              apply representative_graph_transport 2354 (by decide)
              exact SplitCase2354.no_ordered_weight_graph
            ·
              have he : j=2355 := by omega
              subst j
              apply representative_graph_transport 2355 (by decide)
              exact SplitCase2355.no_ordered_weight_graph
        ·
          by_cases h2358 : j<2358
          ·
            by_cases h2357 : j<2357
            ·
              have he : j=2356 := by omega
              subst j
              apply representative_graph_transport 2356 (by decide)
              exact SplitCase2356.no_ordered_weight_graph
            ·
              have he : j=2357 := by omega
              subst j
              apply representative_graph_transport 2357 (by decide)
              exact SplitCase2357.no_ordered_weight_graph
          ·
            by_cases h2359 : j<2359
            ·
              have he : j=2358 := by omega
              subst j
              apply representative_graph_transport 2358 (by decide)
              exact SplitCase2358.no_ordered_weight_graph
            ·
              have he : j=2359 := by omega
              subst j
              apply representative_graph_transport 2359 (by decide)
              exact SplitCase2359.no_ordered_weight_graph
      ·
        by_cases h2364 : j<2364
        ·
          by_cases h2362 : j<2362
          ·
            by_cases h2361 : j<2361
            ·
              have he : j=2360 := by omega
              subst j
              apply representative_graph_transport 2360 (by decide)
              exact SplitCase2360.no_ordered_weight_graph
            ·
              have he : j=2361 := by omega
              subst j
              apply representative_graph_transport 2361 (by decide)
              exact SplitCase2361.no_ordered_weight_graph
          ·
            by_cases h2363 : j<2363
            ·
              have he : j=2362 := by omega
              subst j
              apply representative_graph_transport 2362 (by decide)
              exact SplitCase2362.no_ordered_weight_graph
            ·
              have he : j=2363 := by omega
              subst j
              apply representative_graph_transport 2363 (by decide)
              exact SplitCase2363.no_ordered_weight_graph
        ·
          by_cases h2366 : j<2366
          ·
            by_cases h2365 : j<2365
            ·
              have he : j=2364 := by omega
              subst j
              apply representative_graph_transport 2364 (by decide)
              exact SplitCase2364.no_ordered_weight_graph
            ·
              have he : j=2365 := by omega
              subst j
              apply representative_graph_transport 2365 (by decide)
              exact SplitCase2365.no_ordered_weight_graph
          ·
            by_cases h2367 : j<2367
            ·
              have he : j=2366 := by omega
              subst j
              apply representative_graph_transport 2366 (by decide)
              exact SplitCase2366.no_ordered_weight_graph
            ·
              have he : j=2367 := by omega
              subst j
              apply representative_graph_transport 2367 (by decide)
              exact SplitCase2367.no_ordered_weight_graph
#print axioms no_saved_graphs_group036
end TanukiP62.SavedGraphCaseDispatch
