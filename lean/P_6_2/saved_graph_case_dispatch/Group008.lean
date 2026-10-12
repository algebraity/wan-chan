import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows008
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group008 : SavedGraphsExcludedOn 512 576 := by
  intro j hlo hhi
  by_cases h544 : j<544
  ·
    by_cases h528 : j<528
    ·
      by_cases h520 : j<520
      ·
        by_cases h516 : j<516
        ·
          by_cases h514 : j<514
          ·
            by_cases h513 : j<513
            ·
              have he : j=512 := by omega
              subst j
              apply representative_graph_transport 512 (by decide)
              exact GroupedCase0512.no_ordered_weight_graph
            ·
              have he : j=513 := by omega
              subst j
              apply representative_graph_transport 513 (by decide)
              exact GroupedCase0513.no_ordered_weight_graph
          ·
            by_cases h515 : j<515
            ·
              have he : j=514 := by omega
              subst j
              apply representative_graph_transport 514 (by decide)
              exact GroupedCase0514.no_ordered_weight_graph
            ·
              have he : j=515 := by omega
              subst j
              apply representative_graph_transport 515 (by decide)
              exact GroupedCase0515.no_ordered_weight_graph
        ·
          by_cases h518 : j<518
          ·
            by_cases h517 : j<517
            ·
              have he : j=516 := by omega
              subst j
              apply representative_graph_transport 516 (by decide)
              exact GroupedCase0516.no_ordered_weight_graph
            ·
              have he : j=517 := by omega
              subst j
              apply representative_graph_transport 517 (by decide)
              exact GroupedCase0517.no_ordered_weight_graph
          ·
            by_cases h519 : j<519
            ·
              have he : j=518 := by omega
              subst j
              apply representative_graph_transport 518 (by decide)
              exact GroupedCase0518.no_ordered_weight_graph
            ·
              have he : j=519 := by omega
              subst j
              apply representative_graph_transport 519 (by decide)
              exact GroupedCase0519.no_ordered_weight_graph
      ·
        by_cases h524 : j<524
        ·
          by_cases h522 : j<522
          ·
            by_cases h521 : j<521
            ·
              have he : j=520 := by omega
              subst j
              apply representative_graph_transport 520 (by decide)
              exact GroupedCase0520.no_ordered_weight_graph
            ·
              have he : j=521 := by omega
              subst j
              apply representative_graph_transport 521 (by decide)
              exact GroupedCase0521.no_ordered_weight_graph
          ·
            by_cases h523 : j<523
            ·
              have he : j=522 := by omega
              subst j
              apply representative_graph_transport 522 (by decide)
              exact GroupedCase0522.no_ordered_weight_graph
            ·
              have he : j=523 := by omega
              subst j
              apply representative_graph_transport 523 (by decide)
              exact GroupedCase0523.no_ordered_weight_graph
        ·
          by_cases h526 : j<526
          ·
            by_cases h525 : j<525
            ·
              have he : j=524 := by omega
              subst j
              apply representative_graph_transport 524 (by decide)
              exact GroupedCase0524.no_ordered_weight_graph
            ·
              have he : j=525 := by omega
              subst j
              apply representative_graph_transport 525 (by decide)
              exact GroupedCase0525.no_ordered_weight_graph
          ·
            by_cases h527 : j<527
            ·
              have he : j=526 := by omega
              subst j
              apply representative_graph_transport 526 (by decide)
              exact GroupedCase0526.no_ordered_weight_graph
            ·
              have he : j=527 := by omega
              subst j
              apply representative_graph_transport 527 (by decide)
              exact GroupedCase0527.no_ordered_weight_graph
    ·
      by_cases h536 : j<536
      ·
        by_cases h532 : j<532
        ·
          by_cases h530 : j<530
          ·
            by_cases h529 : j<529
            ·
              have he : j=528 := by omega
              subst j
              apply representative_graph_transport 528 (by decide)
              exact GroupedCase0528.no_ordered_weight_graph
            ·
              have he : j=529 := by omega
              subst j
              apply representative_graph_transport 529 (by decide)
              exact GroupedCase0529.no_ordered_weight_graph
          ·
            by_cases h531 : j<531
            ·
              have he : j=530 := by omega
              subst j
              apply representative_graph_transport 530 (by decide)
              exact GroupedCase0530.no_ordered_weight_graph
            ·
              have he : j=531 := by omega
              subst j
              apply representative_graph_transport 531 (by decide)
              exact GroupedCase0531.no_ordered_weight_graph
        ·
          by_cases h534 : j<534
          ·
            by_cases h533 : j<533
            ·
              have he : j=532 := by omega
              subst j
              apply representative_graph_transport 532 (by decide)
              exact GroupedCase0532.no_ordered_weight_graph
            ·
              have he : j=533 := by omega
              subst j
              apply representative_graph_transport 533 (by decide)
              exact GroupedCase0533.no_ordered_weight_graph
          ·
            by_cases h535 : j<535
            ·
              have he : j=534 := by omega
              subst j
              apply representative_graph_transport 534 (by decide)
              exact GroupedCase0534.no_ordered_weight_graph
            ·
              have he : j=535 := by omega
              subst j
              apply representative_graph_transport 535 (by decide)
              exact GroupedCase0535.no_ordered_weight_graph
      ·
        by_cases h540 : j<540
        ·
          by_cases h538 : j<538
          ·
            by_cases h537 : j<537
            ·
              have he : j=536 := by omega
              subst j
              apply representative_graph_transport 536 (by decide)
              exact GroupedCase0536.no_ordered_weight_graph
            ·
              have he : j=537 := by omega
              subst j
              apply representative_graph_transport 537 (by decide)
              exact GroupedCase0537.no_ordered_weight_graph
          ·
            by_cases h539 : j<539
            ·
              have he : j=538 := by omega
              subst j
              apply representative_graph_transport 538 (by decide)
              exact GroupedCase0538.no_ordered_weight_graph
            ·
              have he : j=539 := by omega
              subst j
              apply representative_graph_transport 539 (by decide)
              exact GroupedCase0539.no_ordered_weight_graph
        ·
          by_cases h542 : j<542
          ·
            by_cases h541 : j<541
            ·
              have he : j=540 := by omega
              subst j
              apply representative_graph_transport 540 (by decide)
              exact GroupedCase0540.no_ordered_weight_graph
            ·
              have he : j=541 := by omega
              subst j
              apply representative_graph_transport 541 (by decide)
              exact GroupedCase0541.no_ordered_weight_graph
          ·
            by_cases h543 : j<543
            ·
              have he : j=542 := by omega
              subst j
              apply representative_graph_transport 542 (by decide)
              exact GroupedCase0542.no_ordered_weight_graph
            ·
              have he : j=543 := by omega
              subst j
              apply representative_graph_transport 543 (by decide)
              exact GroupedCase0543.no_ordered_weight_graph
  ·
    by_cases h560 : j<560
    ·
      by_cases h552 : j<552
      ·
        by_cases h548 : j<548
        ·
          by_cases h546 : j<546
          ·
            by_cases h545 : j<545
            ·
              have he : j=544 := by omega
              subst j
              apply representative_graph_transport 544 (by decide)
              exact GroupedCase0544.no_ordered_weight_graph
            ·
              have he : j=545 := by omega
              subst j
              apply representative_graph_transport 545 (by decide)
              exact GroupedCase0545.no_ordered_weight_graph
          ·
            by_cases h547 : j<547
            ·
              have he : j=546 := by omega
              subst j
              apply representative_graph_transport 546 (by decide)
              exact GroupedCase0546.no_ordered_weight_graph
            ·
              have he : j=547 := by omega
              subst j
              apply representative_graph_transport 547 (by decide)
              exact GroupedCase0547.no_ordered_weight_graph
        ·
          by_cases h550 : j<550
          ·
            by_cases h549 : j<549
            ·
              have he : j=548 := by omega
              subst j
              apply representative_graph_transport 548 (by decide)
              exact GroupedCase0548.no_ordered_weight_graph
            ·
              have he : j=549 := by omega
              subst j
              apply representative_graph_transport 549 (by decide)
              exact GroupedCase0549.no_ordered_weight_graph
          ·
            by_cases h551 : j<551
            ·
              have he : j=550 := by omega
              subst j
              apply representative_graph_transport 550 (by decide)
              exact GroupedCase0550.no_ordered_weight_graph
            ·
              have he : j=551 := by omega
              subst j
              apply representative_graph_transport 551 (by decide)
              exact GroupedCase0551.no_ordered_weight_graph
      ·
        by_cases h556 : j<556
        ·
          by_cases h554 : j<554
          ·
            by_cases h553 : j<553
            ·
              have he : j=552 := by omega
              subst j
              apply representative_graph_transport 552 (by decide)
              exact GroupedCase0552.no_ordered_weight_graph
            ·
              have he : j=553 := by omega
              subst j
              apply representative_graph_transport 553 (by decide)
              exact GroupedCase0553.no_ordered_weight_graph
          ·
            by_cases h555 : j<555
            ·
              have he : j=554 := by omega
              subst j
              apply representative_graph_transport 554 (by decide)
              exact GroupedCase0554.no_ordered_weight_graph
            ·
              have he : j=555 := by omega
              subst j
              apply representative_graph_transport 555 (by decide)
              exact GroupedCase0555.no_ordered_weight_graph
        ·
          by_cases h558 : j<558
          ·
            by_cases h557 : j<557
            ·
              have he : j=556 := by omega
              subst j
              apply representative_graph_transport 556 (by decide)
              exact GroupedCase0556.no_ordered_weight_graph
            ·
              have he : j=557 := by omega
              subst j
              apply representative_graph_transport 557 (by decide)
              exact GroupedCase0557.no_ordered_weight_graph
          ·
            by_cases h559 : j<559
            ·
              have he : j=558 := by omega
              subst j
              apply representative_graph_transport 558 (by decide)
              exact GroupedCase0558.no_ordered_weight_graph
            ·
              have he : j=559 := by omega
              subst j
              apply representative_graph_transport 559 (by decide)
              exact GroupedCase0559.no_ordered_weight_graph
    ·
      by_cases h568 : j<568
      ·
        by_cases h564 : j<564
        ·
          by_cases h562 : j<562
          ·
            by_cases h561 : j<561
            ·
              have he : j=560 := by omega
              subst j
              apply representative_graph_transport 560 (by decide)
              exact GroupedCase0560.no_ordered_weight_graph
            ·
              have he : j=561 := by omega
              subst j
              apply representative_graph_transport 561 (by decide)
              exact GroupedCase0561.no_ordered_weight_graph
          ·
            by_cases h563 : j<563
            ·
              have he : j=562 := by omega
              subst j
              apply representative_graph_transport 562 (by decide)
              exact GroupedCase0562.no_ordered_weight_graph
            ·
              have he : j=563 := by omega
              subst j
              apply representative_graph_transport 563 (by decide)
              exact GroupedCase0563.no_ordered_weight_graph
        ·
          by_cases h566 : j<566
          ·
            by_cases h565 : j<565
            ·
              have he : j=564 := by omega
              subst j
              apply representative_graph_transport 564 (by decide)
              exact GroupedCase0564.no_ordered_weight_graph
            ·
              have he : j=565 := by omega
              subst j
              apply representative_graph_transport 565 (by decide)
              exact GroupedCase0565.no_ordered_weight_graph
          ·
            by_cases h567 : j<567
            ·
              have he : j=566 := by omega
              subst j
              apply representative_graph_transport 566 (by decide)
              exact GroupedCase0566.no_ordered_weight_graph
            ·
              have he : j=567 := by omega
              subst j
              apply representative_graph_transport 567 (by decide)
              exact GroupedCase0567.no_ordered_weight_graph
      ·
        by_cases h572 : j<572
        ·
          by_cases h570 : j<570
          ·
            by_cases h569 : j<569
            ·
              have he : j=568 := by omega
              subst j
              apply representative_graph_transport 568 (by decide)
              exact GroupedCase0568.no_ordered_weight_graph
            ·
              have he : j=569 := by omega
              subst j
              apply representative_graph_transport 569 (by decide)
              exact GroupedCase0569.no_ordered_weight_graph
          ·
            by_cases h571 : j<571
            ·
              have he : j=570 := by omega
              subst j
              apply representative_graph_transport 570 (by decide)
              exact GroupedCase0570.no_ordered_weight_graph
            ·
              have he : j=571 := by omega
              subst j
              apply representative_graph_transport 571 (by decide)
              exact GroupedCase0571.no_ordered_weight_graph
        ·
          by_cases h574 : j<574
          ·
            by_cases h573 : j<573
            ·
              have he : j=572 := by omega
              subst j
              apply representative_graph_transport 572 (by decide)
              exact GroupedCase0572.no_ordered_weight_graph
            ·
              have he : j=573 := by omega
              subst j
              apply representative_graph_transport 573 (by decide)
              exact GroupedCase0573.no_ordered_weight_graph
          ·
            by_cases h575 : j<575
            ·
              have he : j=574 := by omega
              subst j
              apply representative_graph_transport 574 (by decide)
              exact GroupedCase0574.no_ordered_weight_graph
            ·
              have he : j=575 := by omega
              subst j
              apply representative_graph_transport 575 (by decide)
              exact GroupedCase0575.no_ordered_weight_graph
#print axioms no_saved_graphs_group008
end TanukiP62.SavedGraphCaseDispatch
