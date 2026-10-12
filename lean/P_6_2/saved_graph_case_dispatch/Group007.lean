import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group007 : SavedGraphsExcludedOn 448 512 := by
  intro j hlo hhi
  by_cases h480 : j<480
  ·
    by_cases h464 : j<464
    ·
      by_cases h456 : j<456
      ·
        by_cases h452 : j<452
        ·
          by_cases h450 : j<450
          ·
            by_cases h449 : j<449
            ·
              have he : j=448 := by omega
              subst j
              apply representative_graph_transport 448 (by decide)
              exact GroupedCase0448.no_ordered_weight_graph
            ·
              have he : j=449 := by omega
              subst j
              apply representative_graph_transport 449 (by decide)
              exact GroupedCase0449.no_ordered_weight_graph
          ·
            by_cases h451 : j<451
            ·
              have he : j=450 := by omega
              subst j
              apply representative_graph_transport 450 (by decide)
              exact GroupedCase0450.no_ordered_weight_graph
            ·
              have he : j=451 := by omega
              subst j
              apply representative_graph_transport 451 (by decide)
              exact GroupedCase0451.no_ordered_weight_graph
        ·
          by_cases h454 : j<454
          ·
            by_cases h453 : j<453
            ·
              have he : j=452 := by omega
              subst j
              apply representative_graph_transport 452 (by decide)
              exact GroupedCase0452.no_ordered_weight_graph
            ·
              have he : j=453 := by omega
              subst j
              apply representative_graph_transport 453 (by decide)
              exact GroupedCase0453.no_ordered_weight_graph
          ·
            by_cases h455 : j<455
            ·
              have he : j=454 := by omega
              subst j
              apply representative_graph_transport 454 (by decide)
              exact GroupedCase0454.no_ordered_weight_graph
            ·
              have he : j=455 := by omega
              subst j
              apply representative_graph_transport 455 (by decide)
              exact GroupedCase0455.no_ordered_weight_graph
      ·
        by_cases h460 : j<460
        ·
          by_cases h458 : j<458
          ·
            by_cases h457 : j<457
            ·
              have he : j=456 := by omega
              subst j
              apply representative_graph_transport 456 (by decide)
              exact GroupedCase0456.no_ordered_weight_graph
            ·
              have he : j=457 := by omega
              subst j
              apply representative_graph_transport 457 (by decide)
              exact GroupedCase0457.no_ordered_weight_graph
          ·
            by_cases h459 : j<459
            ·
              have he : j=458 := by omega
              subst j
              apply representative_graph_transport 458 (by decide)
              exact GroupedCase0458.no_ordered_weight_graph
            ·
              have he : j=459 := by omega
              subst j
              apply representative_graph_transport 459 (by decide)
              exact GroupedCase0459.no_ordered_weight_graph
        ·
          by_cases h462 : j<462
          ·
            by_cases h461 : j<461
            ·
              have he : j=460 := by omega
              subst j
              apply representative_graph_transport 460 (by decide)
              exact GroupedCase0460.no_ordered_weight_graph
            ·
              have he : j=461 := by omega
              subst j
              apply representative_graph_transport 461 (by decide)
              exact GroupedCase0461.no_ordered_weight_graph
          ·
            by_cases h463 : j<463
            ·
              have he : j=462 := by omega
              subst j
              apply representative_graph_transport 462 (by decide)
              exact GroupedCase0462.no_ordered_weight_graph
            ·
              have he : j=463 := by omega
              subst j
              apply representative_graph_transport 463 (by decide)
              exact GroupedCase0463.no_ordered_weight_graph
    ·
      by_cases h472 : j<472
      ·
        by_cases h468 : j<468
        ·
          by_cases h466 : j<466
          ·
            by_cases h465 : j<465
            ·
              have he : j=464 := by omega
              subst j
              apply representative_graph_transport 464 (by decide)
              exact GroupedCase0464.no_ordered_weight_graph
            ·
              have he : j=465 := by omega
              subst j
              apply representative_graph_transport 465 (by decide)
              exact GroupedCase0465.no_ordered_weight_graph
          ·
            by_cases h467 : j<467
            ·
              have he : j=466 := by omega
              subst j
              apply representative_graph_transport 466 (by decide)
              exact GroupedCase0466.no_ordered_weight_graph
            ·
              have he : j=467 := by omega
              subst j
              apply representative_graph_transport 467 (by decide)
              exact GroupedCase0467.no_ordered_weight_graph
        ·
          by_cases h470 : j<470
          ·
            by_cases h469 : j<469
            ·
              have he : j=468 := by omega
              subst j
              apply representative_graph_transport 468 (by decide)
              exact GroupedCase0468.no_ordered_weight_graph
            ·
              have he : j=469 := by omega
              subst j
              apply representative_graph_transport 469 (by decide)
              exact GroupedCase0469.no_ordered_weight_graph
          ·
            by_cases h471 : j<471
            ·
              have he : j=470 := by omega
              subst j
              apply representative_graph_transport 470 (by decide)
              exact GroupedCase0470.no_ordered_weight_graph
            ·
              have he : j=471 := by omega
              subst j
              apply representative_graph_transport 471 (by decide)
              exact GroupedCase0471.no_ordered_weight_graph
      ·
        by_cases h476 : j<476
        ·
          by_cases h474 : j<474
          ·
            by_cases h473 : j<473
            ·
              have he : j=472 := by omega
              subst j
              apply representative_graph_transport 472 (by decide)
              exact GroupedCase0472.no_ordered_weight_graph
            ·
              have he : j=473 := by omega
              subst j
              apply representative_graph_transport 473 (by decide)
              exact GroupedCase0473.no_ordered_weight_graph
          ·
            by_cases h475 : j<475
            ·
              have he : j=474 := by omega
              subst j
              apply representative_graph_transport 474 (by decide)
              exact GroupedCase0474.no_ordered_weight_graph
            ·
              have he : j=475 := by omega
              subst j
              apply representative_graph_transport 475 (by decide)
              exact GroupedCase0475.no_ordered_weight_graph
        ·
          by_cases h478 : j<478
          ·
            by_cases h477 : j<477
            ·
              have he : j=476 := by omega
              subst j
              apply representative_graph_transport 476 (by decide)
              exact GroupedCase0476.no_ordered_weight_graph
            ·
              have he : j=477 := by omega
              subst j
              apply representative_graph_transport 477 (by decide)
              exact GroupedCase0477.no_ordered_weight_graph
          ·
            by_cases h479 : j<479
            ·
              have he : j=478 := by omega
              subst j
              apply representative_graph_transport 478 (by decide)
              exact GroupedCase0478.no_ordered_weight_graph
            ·
              have he : j=479 := by omega
              subst j
              apply representative_graph_transport 479 (by decide)
              exact GroupedCase0479.no_ordered_weight_graph
  ·
    by_cases h496 : j<496
    ·
      by_cases h488 : j<488
      ·
        by_cases h484 : j<484
        ·
          by_cases h482 : j<482
          ·
            by_cases h481 : j<481
            ·
              have he : j=480 := by omega
              subst j
              apply representative_graph_transport 480 (by decide)
              exact GroupedCase0480.no_ordered_weight_graph
            ·
              have he : j=481 := by omega
              subst j
              apply representative_graph_transport 481 (by decide)
              exact GroupedCase0481.no_ordered_weight_graph
          ·
            by_cases h483 : j<483
            ·
              have he : j=482 := by omega
              subst j
              apply representative_graph_transport 482 (by decide)
              exact GroupedCase0482.no_ordered_weight_graph
            ·
              have he : j=483 := by omega
              subst j
              apply representative_graph_transport 483 (by decide)
              exact GroupedCase0483.no_ordered_weight_graph
        ·
          by_cases h486 : j<486
          ·
            by_cases h485 : j<485
            ·
              have he : j=484 := by omega
              subst j
              apply representative_graph_transport 484 (by decide)
              exact GroupedCase0484.no_ordered_weight_graph
            ·
              have he : j=485 := by omega
              subst j
              apply representative_graph_transport 485 (by decide)
              exact GroupedCase0485.no_ordered_weight_graph
          ·
            by_cases h487 : j<487
            ·
              have he : j=486 := by omega
              subst j
              apply representative_graph_transport 486 (by decide)
              exact GroupedCase0486.no_ordered_weight_graph
            ·
              have he : j=487 := by omega
              subst j
              apply representative_graph_transport 487 (by decide)
              exact GroupedCase0487.no_ordered_weight_graph
      ·
        by_cases h492 : j<492
        ·
          by_cases h490 : j<490
          ·
            by_cases h489 : j<489
            ·
              have he : j=488 := by omega
              subst j
              apply representative_graph_transport 488 (by decide)
              exact GroupedCase0488.no_ordered_weight_graph
            ·
              have he : j=489 := by omega
              subst j
              apply representative_graph_transport 489 (by decide)
              exact GroupedCase0489.no_ordered_weight_graph
          ·
            by_cases h491 : j<491
            ·
              have he : j=490 := by omega
              subst j
              apply representative_graph_transport 490 (by decide)
              exact GroupedCase0490.no_ordered_weight_graph
            ·
              have he : j=491 := by omega
              subst j
              apply representative_graph_transport 491 (by decide)
              exact GroupedCase0491.no_ordered_weight_graph
        ·
          by_cases h494 : j<494
          ·
            by_cases h493 : j<493
            ·
              have he : j=492 := by omega
              subst j
              apply representative_graph_transport 492 (by decide)
              exact GroupedCase0492.no_ordered_weight_graph
            ·
              have he : j=493 := by omega
              subst j
              apply representative_graph_transport 493 (by decide)
              exact GroupedCase0493.no_ordered_weight_graph
          ·
            by_cases h495 : j<495
            ·
              have he : j=494 := by omega
              subst j
              apply representative_graph_transport 494 (by decide)
              exact GroupedCase0494.no_ordered_weight_graph
            ·
              have he : j=495 := by omega
              subst j
              apply representative_graph_transport 495 (by decide)
              exact GroupedCase0495.no_ordered_weight_graph
    ·
      by_cases h504 : j<504
      ·
        by_cases h500 : j<500
        ·
          by_cases h498 : j<498
          ·
            by_cases h497 : j<497
            ·
              have he : j=496 := by omega
              subst j
              apply representative_graph_transport 496 (by decide)
              exact GroupedCase0496.no_ordered_weight_graph
            ·
              have he : j=497 := by omega
              subst j
              apply representative_graph_transport 497 (by decide)
              exact GroupedCase0497.no_ordered_weight_graph
          ·
            by_cases h499 : j<499
            ·
              have he : j=498 := by omega
              subst j
              apply representative_graph_transport 498 (by decide)
              exact GroupedCase0498.no_ordered_weight_graph
            ·
              have he : j=499 := by omega
              subst j
              apply representative_graph_transport 499 (by decide)
              exact GroupedCase0499.no_ordered_weight_graph
        ·
          by_cases h502 : j<502
          ·
            by_cases h501 : j<501
            ·
              have he : j=500 := by omega
              subst j
              apply representative_graph_transport 500 (by decide)
              exact GroupedCase0500.no_ordered_weight_graph
            ·
              have he : j=501 := by omega
              subst j
              apply representative_graph_transport 501 (by decide)
              exact GroupedCase0501.no_ordered_weight_graph
          ·
            by_cases h503 : j<503
            ·
              have he : j=502 := by omega
              subst j
              apply representative_graph_transport 502 (by decide)
              exact GroupedCase0502.no_ordered_weight_graph
            ·
              have he : j=503 := by omega
              subst j
              apply representative_graph_transport 503 (by decide)
              exact GroupedCase0503.no_ordered_weight_graph
      ·
        by_cases h508 : j<508
        ·
          by_cases h506 : j<506
          ·
            by_cases h505 : j<505
            ·
              have he : j=504 := by omega
              subst j
              apply representative_graph_transport 504 (by decide)
              exact GroupedCase0504.no_ordered_weight_graph
            ·
              have he : j=505 := by omega
              subst j
              apply representative_graph_transport 505 (by decide)
              exact GroupedCase0505.no_ordered_weight_graph
          ·
            by_cases h507 : j<507
            ·
              have he : j=506 := by omega
              subst j
              apply representative_graph_transport 506 (by decide)
              exact GroupedCase0506.no_ordered_weight_graph
            ·
              have he : j=507 := by omega
              subst j
              apply representative_graph_transport 507 (by decide)
              exact GroupedCase0507.no_ordered_weight_graph
        ·
          by_cases h510 : j<510
          ·
            by_cases h509 : j<509
            ·
              have he : j=508 := by omega
              subst j
              apply representative_graph_transport 508 (by decide)
              exact GroupedCase0508.no_ordered_weight_graph
            ·
              have he : j=509 := by omega
              subst j
              apply representative_graph_transport 509 (by decide)
              exact GroupedCase0509.no_ordered_weight_graph
          ·
            by_cases h511 : j<511
            ·
              have he : j=510 := by omega
              subst j
              apply representative_graph_transport 510 (by decide)
              exact GroupedCase0510.no_ordered_weight_graph
            ·
              have he : j=511 := by omega
              subst j
              apply representative_graph_transport 511 (by decide)
              exact GroupedCase0511.no_ordered_weight_graph
#print axioms no_saved_graphs_group007
end TanukiP62.SavedGraphCaseDispatch
