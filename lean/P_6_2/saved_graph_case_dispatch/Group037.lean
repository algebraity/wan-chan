import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows037
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group037 : SavedGraphsExcludedOn 2368 2431 := by
  intro j hlo hhi
  by_cases h2399 : j<2399
  ·
    by_cases h2383 : j<2383
    ·
      by_cases h2375 : j<2375
      ·
        by_cases h2371 : j<2371
        ·
          by_cases h2369 : j<2369
          ·
            have he : j=2368 := by omega
            subst j
            apply representative_graph_transport 2368 (by decide)
            exact GroupedCase2368.no_ordered_weight_graph
          ·
            by_cases h2370 : j<2370
            ·
              have he : j=2369 := by omega
              subst j
              apply representative_graph_transport 2369 (by decide)
              exact GroupedCase2369.no_ordered_weight_graph
            ·
              have he : j=2370 := by omega
              subst j
              apply representative_graph_transport 2370 (by decide)
              exact GroupedCase2370.no_ordered_weight_graph
        ·
          by_cases h2373 : j<2373
          ·
            by_cases h2372 : j<2372
            ·
              have he : j=2371 := by omega
              subst j
              apply representative_graph_transport 2371 (by decide)
              exact GroupedCase2371.no_ordered_weight_graph
            ·
              have he : j=2372 := by omega
              subst j
              apply representative_graph_transport 2372 (by decide)
              exact GroupedCase2372.no_ordered_weight_graph
          ·
            by_cases h2374 : j<2374
            ·
              have he : j=2373 := by omega
              subst j
              apply representative_graph_transport 2373 (by decide)
              exact GroupedCase2373.no_ordered_weight_graph
            ·
              have he : j=2374 := by omega
              subst j
              apply representative_graph_transport 2374 (by decide)
              exact GroupedCase2374.no_ordered_weight_graph
      ·
        by_cases h2379 : j<2379
        ·
          by_cases h2377 : j<2377
          ·
            by_cases h2376 : j<2376
            ·
              have he : j=2375 := by omega
              subst j
              apply representative_graph_transport 2375 (by decide)
              exact GroupedCase2375.no_ordered_weight_graph
            ·
              have he : j=2376 := by omega
              subst j
              apply representative_graph_transport 2376 (by decide)
              exact GroupedCase2376.no_ordered_weight_graph
          ·
            by_cases h2378 : j<2378
            ·
              have he : j=2377 := by omega
              subst j
              apply representative_graph_transport 2377 (by decide)
              exact GroupedCase2377.no_ordered_weight_graph
            ·
              have he : j=2378 := by omega
              subst j
              apply representative_graph_transport 2378 (by decide)
              exact GroupedCase2378.no_ordered_weight_graph
        ·
          by_cases h2381 : j<2381
          ·
            by_cases h2380 : j<2380
            ·
              have he : j=2379 := by omega
              subst j
              apply representative_graph_transport 2379 (by decide)
              exact GroupedCase2379.no_ordered_weight_graph
            ·
              have he : j=2380 := by omega
              subst j
              apply representative_graph_transport 2380 (by decide)
              exact GroupedCase2380.no_ordered_weight_graph
          ·
            by_cases h2382 : j<2382
            ·
              have he : j=2381 := by omega
              subst j
              apply representative_graph_transport 2381 (by decide)
              exact GroupedCase2381.no_ordered_weight_graph
            ·
              have he : j=2382 := by omega
              subst j
              apply representative_graph_transport 2382 (by decide)
              exact GroupedCase2382.no_ordered_weight_graph
    ·
      by_cases h2391 : j<2391
      ·
        by_cases h2387 : j<2387
        ·
          by_cases h2385 : j<2385
          ·
            by_cases h2384 : j<2384
            ·
              have he : j=2383 := by omega
              subst j
              apply representative_graph_transport 2383 (by decide)
              exact GroupedCase2383.no_ordered_weight_graph
            ·
              have he : j=2384 := by omega
              subst j
              apply representative_graph_transport 2384 (by decide)
              exact GroupedCase2384.no_ordered_weight_graph
          ·
            by_cases h2386 : j<2386
            ·
              have he : j=2385 := by omega
              subst j
              apply representative_graph_transport 2385 (by decide)
              exact GroupedCase2385.no_ordered_weight_graph
            ·
              have he : j=2386 := by omega
              subst j
              apply representative_graph_transport 2386 (by decide)
              exact GroupedCase2386.no_ordered_weight_graph
        ·
          by_cases h2389 : j<2389
          ·
            by_cases h2388 : j<2388
            ·
              have he : j=2387 := by omega
              subst j
              apply representative_graph_transport 2387 (by decide)
              exact GroupedCase2387.no_ordered_weight_graph
            ·
              have he : j=2388 := by omega
              subst j
              apply representative_graph_transport 2388 (by decide)
              exact GroupedCase2388.no_ordered_weight_graph
          ·
            by_cases h2390 : j<2390
            ·
              have he : j=2389 := by omega
              subst j
              apply representative_graph_transport 2389 (by decide)
              exact GroupedCase2389.no_ordered_weight_graph
            ·
              have he : j=2390 := by omega
              subst j
              apply representative_graph_transport 2390 (by decide)
              exact GroupedCase2390.no_ordered_weight_graph
      ·
        by_cases h2395 : j<2395
        ·
          by_cases h2393 : j<2393
          ·
            by_cases h2392 : j<2392
            ·
              have he : j=2391 := by omega
              subst j
              apply representative_graph_transport 2391 (by decide)
              exact GroupedCase2391.no_ordered_weight_graph
            ·
              have he : j=2392 := by omega
              subst j
              apply representative_graph_transport 2392 (by decide)
              exact GroupedCase2392.no_ordered_weight_graph
          ·
            by_cases h2394 : j<2394
            ·
              have he : j=2393 := by omega
              subst j
              apply representative_graph_transport 2393 (by decide)
              exact GroupedCase2393.no_ordered_weight_graph
            ·
              have he : j=2394 := by omega
              subst j
              apply representative_graph_transport 2394 (by decide)
              exact GroupedCase2394.no_ordered_weight_graph
        ·
          by_cases h2397 : j<2397
          ·
            by_cases h2396 : j<2396
            ·
              have he : j=2395 := by omega
              subst j
              apply representative_graph_transport 2395 (by decide)
              exact GroupedCase2395.no_ordered_weight_graph
            ·
              have he : j=2396 := by omega
              subst j
              apply representative_graph_transport 2396 (by decide)
              exact GroupedCase2396.no_ordered_weight_graph
          ·
            by_cases h2398 : j<2398
            ·
              have he : j=2397 := by omega
              subst j
              apply representative_graph_transport 2397 (by decide)
              exact GroupedCase2397.no_ordered_weight_graph
            ·
              have he : j=2398 := by omega
              subst j
              apply representative_graph_transport 2398 (by decide)
              exact GroupedCase2398.no_ordered_weight_graph
  ·
    by_cases h2415 : j<2415
    ·
      by_cases h2407 : j<2407
      ·
        by_cases h2403 : j<2403
        ·
          by_cases h2401 : j<2401
          ·
            by_cases h2400 : j<2400
            ·
              have he : j=2399 := by omega
              subst j
              apply representative_graph_transport 2399 (by decide)
              exact GroupedCase2399.no_ordered_weight_graph
            ·
              have he : j=2400 := by omega
              subst j
              apply representative_graph_transport 2400 (by decide)
              exact GroupedCase2400.no_ordered_weight_graph
          ·
            by_cases h2402 : j<2402
            ·
              have he : j=2401 := by omega
              subst j
              apply representative_graph_transport 2401 (by decide)
              exact GroupedCase2401.no_ordered_weight_graph
            ·
              have he : j=2402 := by omega
              subst j
              apply representative_graph_transport 2402 (by decide)
              exact GroupedCase2402.no_ordered_weight_graph
        ·
          by_cases h2405 : j<2405
          ·
            by_cases h2404 : j<2404
            ·
              have he : j=2403 := by omega
              subst j
              apply representative_graph_transport 2403 (by decide)
              exact GroupedCase2403.no_ordered_weight_graph
            ·
              have he : j=2404 := by omega
              subst j
              apply representative_graph_transport 2404 (by decide)
              exact GroupedCase2404.no_ordered_weight_graph
          ·
            by_cases h2406 : j<2406
            ·
              have he : j=2405 := by omega
              subst j
              apply representative_graph_transport 2405 (by decide)
              exact GroupedCase2405.no_ordered_weight_graph
            ·
              have he : j=2406 := by omega
              subst j
              apply representative_graph_transport 2406 (by decide)
              exact GroupedCase2406.no_ordered_weight_graph
      ·
        by_cases h2411 : j<2411
        ·
          by_cases h2409 : j<2409
          ·
            by_cases h2408 : j<2408
            ·
              have he : j=2407 := by omega
              subst j
              apply representative_graph_transport 2407 (by decide)
              exact GroupedCase2407.no_ordered_weight_graph
            ·
              have he : j=2408 := by omega
              subst j
              apply representative_graph_transport 2408 (by decide)
              exact GroupedCase2408.no_ordered_weight_graph
          ·
            by_cases h2410 : j<2410
            ·
              have he : j=2409 := by omega
              subst j
              apply representative_graph_transport 2409 (by decide)
              exact GroupedCase2409.no_ordered_weight_graph
            ·
              have he : j=2410 := by omega
              subst j
              apply representative_graph_transport 2410 (by decide)
              exact GroupedCase2410.no_ordered_weight_graph
        ·
          by_cases h2413 : j<2413
          ·
            by_cases h2412 : j<2412
            ·
              have he : j=2411 := by omega
              subst j
              apply representative_graph_transport 2411 (by decide)
              exact GroupedCase2411.no_ordered_weight_graph
            ·
              have he : j=2412 := by omega
              subst j
              apply representative_graph_transport 2412 (by decide)
              exact GroupedCase2412.no_ordered_weight_graph
          ·
            by_cases h2414 : j<2414
            ·
              have he : j=2413 := by omega
              subst j
              apply representative_graph_transport 2413 (by decide)
              exact GroupedCase2413.no_ordered_weight_graph
            ·
              have he : j=2414 := by omega
              subst j
              apply representative_graph_transport 2414 (by decide)
              exact GroupedCase2414.no_ordered_weight_graph
    ·
      by_cases h2423 : j<2423
      ·
        by_cases h2419 : j<2419
        ·
          by_cases h2417 : j<2417
          ·
            by_cases h2416 : j<2416
            ·
              have he : j=2415 := by omega
              subst j
              apply representative_graph_transport 2415 (by decide)
              exact GroupedCase2415.no_ordered_weight_graph
            ·
              have he : j=2416 := by omega
              subst j
              apply representative_graph_transport 2416 (by decide)
              exact GroupedCase2416.no_ordered_weight_graph
          ·
            by_cases h2418 : j<2418
            ·
              have he : j=2417 := by omega
              subst j
              apply representative_graph_transport 2417 (by decide)
              exact GroupedCase2417.no_ordered_weight_graph
            ·
              have he : j=2418 := by omega
              subst j
              apply representative_graph_transport 2418 (by decide)
              exact GroupedCase2418.no_ordered_weight_graph
        ·
          by_cases h2421 : j<2421
          ·
            by_cases h2420 : j<2420
            ·
              have he : j=2419 := by omega
              subst j
              apply representative_graph_transport 2419 (by decide)
              exact GroupedCase2419.no_ordered_weight_graph
            ·
              have he : j=2420 := by omega
              subst j
              apply representative_graph_transport 2420 (by decide)
              exact GroupedCase2420.no_ordered_weight_graph
          ·
            by_cases h2422 : j<2422
            ·
              have he : j=2421 := by omega
              subst j
              apply representative_graph_transport 2421 (by decide)
              exact GroupedCase2421.no_ordered_weight_graph
            ·
              have he : j=2422 := by omega
              subst j
              apply representative_graph_transport 2422 (by decide)
              exact GroupedCase2422.no_ordered_weight_graph
      ·
        by_cases h2427 : j<2427
        ·
          by_cases h2425 : j<2425
          ·
            by_cases h2424 : j<2424
            ·
              have he : j=2423 := by omega
              subst j
              apply representative_graph_transport 2423 (by decide)
              exact GroupedCase2423.no_ordered_weight_graph
            ·
              have he : j=2424 := by omega
              subst j
              apply representative_graph_transport 2424 (by decide)
              exact GroupedCase2424.no_ordered_weight_graph
          ·
            by_cases h2426 : j<2426
            ·
              have he : j=2425 := by omega
              subst j
              apply representative_graph_transport 2425 (by decide)
              exact GroupedCase2425.no_ordered_weight_graph
            ·
              have he : j=2426 := by omega
              subst j
              apply representative_graph_transport 2426 (by decide)
              exact GroupedCase2426.no_ordered_weight_graph
        ·
          by_cases h2429 : j<2429
          ·
            by_cases h2428 : j<2428
            ·
              have he : j=2427 := by omega
              subst j
              apply representative_graph_transport 2427 (by decide)
              exact GroupedCase2427.no_ordered_weight_graph
            ·
              have he : j=2428 := by omega
              subst j
              apply representative_graph_transport 2428 (by decide)
              exact GroupedCase2428.no_ordered_weight_graph
          ·
            by_cases h2430 : j<2430
            ·
              have he : j=2429 := by omega
              subst j
              apply representative_graph_transport 2429 (by decide)
              exact GroupedCase2429.no_ordered_weight_graph
            ·
              have he : j=2430 := by omega
              subst j
              apply representative_graph_transport 2430 (by decide)
              exact GroupedCase2430.no_ordered_weight_graph
#print axioms no_saved_graphs_group037
end TanukiP62.SavedGraphCaseDispatch
