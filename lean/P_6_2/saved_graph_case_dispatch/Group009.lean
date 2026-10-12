import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows009
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group009 : SavedGraphsExcludedOn 576 640 := by
  intro j hlo hhi
  by_cases h608 : j<608
  ·
    by_cases h592 : j<592
    ·
      by_cases h584 : j<584
      ·
        by_cases h580 : j<580
        ·
          by_cases h578 : j<578
          ·
            by_cases h577 : j<577
            ·
              have he : j=576 := by omega
              subst j
              apply representative_graph_transport 576 (by decide)
              exact GroupedCase0576.no_ordered_weight_graph
            ·
              have he : j=577 := by omega
              subst j
              apply representative_graph_transport 577 (by decide)
              exact GroupedCase0577.no_ordered_weight_graph
          ·
            by_cases h579 : j<579
            ·
              have he : j=578 := by omega
              subst j
              apply representative_graph_transport 578 (by decide)
              exact GroupedCase0578.no_ordered_weight_graph
            ·
              have he : j=579 := by omega
              subst j
              apply representative_graph_transport 579 (by decide)
              exact GroupedCase0579.no_ordered_weight_graph
        ·
          by_cases h582 : j<582
          ·
            by_cases h581 : j<581
            ·
              have he : j=580 := by omega
              subst j
              apply representative_graph_transport 580 (by decide)
              exact GroupedCase0580.no_ordered_weight_graph
            ·
              have he : j=581 := by omega
              subst j
              apply representative_graph_transport 581 (by decide)
              exact GroupedCase0581.no_ordered_weight_graph
          ·
            by_cases h583 : j<583
            ·
              have he : j=582 := by omega
              subst j
              apply representative_graph_transport 582 (by decide)
              exact GroupedCase0582.no_ordered_weight_graph
            ·
              have he : j=583 := by omega
              subst j
              apply representative_graph_transport 583 (by decide)
              exact GroupedCase0583.no_ordered_weight_graph
      ·
        by_cases h588 : j<588
        ·
          by_cases h586 : j<586
          ·
            by_cases h585 : j<585
            ·
              have he : j=584 := by omega
              subst j
              apply representative_graph_transport 584 (by decide)
              exact GroupedCase0584.no_ordered_weight_graph
            ·
              have he : j=585 := by omega
              subst j
              apply representative_graph_transport 585 (by decide)
              exact GroupedCase0585.no_ordered_weight_graph
          ·
            by_cases h587 : j<587
            ·
              have he : j=586 := by omega
              subst j
              apply representative_graph_transport 586 (by decide)
              exact GroupedCase0586.no_ordered_weight_graph
            ·
              have he : j=587 := by omega
              subst j
              apply representative_graph_transport 587 (by decide)
              exact GroupedCase0587.no_ordered_weight_graph
        ·
          by_cases h590 : j<590
          ·
            by_cases h589 : j<589
            ·
              have he : j=588 := by omega
              subst j
              apply representative_graph_transport 588 (by decide)
              exact GroupedCase0588.no_ordered_weight_graph
            ·
              have he : j=589 := by omega
              subst j
              apply representative_graph_transport 589 (by decide)
              exact GroupedCase0589.no_ordered_weight_graph
          ·
            by_cases h591 : j<591
            ·
              have he : j=590 := by omega
              subst j
              apply representative_graph_transport 590 (by decide)
              exact GroupedCase0590.no_ordered_weight_graph
            ·
              have he : j=591 := by omega
              subst j
              apply representative_graph_transport 591 (by decide)
              exact GroupedCase0591.no_ordered_weight_graph
    ·
      by_cases h600 : j<600
      ·
        by_cases h596 : j<596
        ·
          by_cases h594 : j<594
          ·
            by_cases h593 : j<593
            ·
              have he : j=592 := by omega
              subst j
              apply representative_graph_transport 592 (by decide)
              exact GroupedCase0592.no_ordered_weight_graph
            ·
              have he : j=593 := by omega
              subst j
              apply representative_graph_transport 593 (by decide)
              exact GroupedCase0593.no_ordered_weight_graph
          ·
            by_cases h595 : j<595
            ·
              have he : j=594 := by omega
              subst j
              apply representative_graph_transport 594 (by decide)
              exact GroupedCase0594.no_ordered_weight_graph
            ·
              have he : j=595 := by omega
              subst j
              apply representative_graph_transport 595 (by decide)
              exact GroupedCase0595.no_ordered_weight_graph
        ·
          by_cases h598 : j<598
          ·
            by_cases h597 : j<597
            ·
              have he : j=596 := by omega
              subst j
              apply representative_graph_transport 596 (by decide)
              exact GroupedCase0596.no_ordered_weight_graph
            ·
              have he : j=597 := by omega
              subst j
              apply representative_graph_transport 597 (by decide)
              exact GroupedCase0597.no_ordered_weight_graph
          ·
            by_cases h599 : j<599
            ·
              have he : j=598 := by omega
              subst j
              apply representative_graph_transport 598 (by decide)
              exact GroupedCase0598.no_ordered_weight_graph
            ·
              have he : j=599 := by omega
              subst j
              apply representative_graph_transport 599 (by decide)
              exact GroupedCase0599.no_ordered_weight_graph
      ·
        by_cases h604 : j<604
        ·
          by_cases h602 : j<602
          ·
            by_cases h601 : j<601
            ·
              have he : j=600 := by omega
              subst j
              apply representative_graph_transport 600 (by decide)
              exact GroupedCase0600.no_ordered_weight_graph
            ·
              have he : j=601 := by omega
              subst j
              apply representative_graph_transport 601 (by decide)
              exact GroupedCase0601.no_ordered_weight_graph
          ·
            by_cases h603 : j<603
            ·
              have he : j=602 := by omega
              subst j
              apply representative_graph_transport 602 (by decide)
              exact GroupedCase0602.no_ordered_weight_graph
            ·
              have he : j=603 := by omega
              subst j
              apply representative_graph_transport 603 (by decide)
              exact GroupedCase0603.no_ordered_weight_graph
        ·
          by_cases h606 : j<606
          ·
            by_cases h605 : j<605
            ·
              have he : j=604 := by omega
              subst j
              apply representative_graph_transport 604 (by decide)
              exact GroupedCase0604.no_ordered_weight_graph
            ·
              have he : j=605 := by omega
              subst j
              apply representative_graph_transport 605 (by decide)
              exact GroupedCase0605.no_ordered_weight_graph
          ·
            by_cases h607 : j<607
            ·
              have he : j=606 := by omega
              subst j
              apply representative_graph_transport 606 (by decide)
              exact GroupedCase0606.no_ordered_weight_graph
            ·
              have he : j=607 := by omega
              subst j
              apply representative_graph_transport 607 (by decide)
              exact GroupedCase0607.no_ordered_weight_graph
  ·
    by_cases h624 : j<624
    ·
      by_cases h616 : j<616
      ·
        by_cases h612 : j<612
        ·
          by_cases h610 : j<610
          ·
            by_cases h609 : j<609
            ·
              have he : j=608 := by omega
              subst j
              apply representative_graph_transport 608 (by decide)
              exact GroupedCase0608.no_ordered_weight_graph
            ·
              have he : j=609 := by omega
              subst j
              apply representative_graph_transport 609 (by decide)
              exact GroupedCase0609.no_ordered_weight_graph
          ·
            by_cases h611 : j<611
            ·
              have he : j=610 := by omega
              subst j
              apply representative_graph_transport 610 (by decide)
              exact GroupedCase0610.no_ordered_weight_graph
            ·
              have he : j=611 := by omega
              subst j
              apply representative_graph_transport 611 (by decide)
              exact GroupedCase0611.no_ordered_weight_graph
        ·
          by_cases h614 : j<614
          ·
            by_cases h613 : j<613
            ·
              have he : j=612 := by omega
              subst j
              apply representative_graph_transport 612 (by decide)
              exact GroupedCase0612.no_ordered_weight_graph
            ·
              have he : j=613 := by omega
              subst j
              apply representative_graph_transport 613 (by decide)
              exact GroupedCase0613.no_ordered_weight_graph
          ·
            by_cases h615 : j<615
            ·
              have he : j=614 := by omega
              subst j
              apply representative_graph_transport 614 (by decide)
              exact GroupedCase0614.no_ordered_weight_graph
            ·
              have he : j=615 := by omega
              subst j
              apply representative_graph_transport 615 (by decide)
              exact GroupedCase0615.no_ordered_weight_graph
      ·
        by_cases h620 : j<620
        ·
          by_cases h618 : j<618
          ·
            by_cases h617 : j<617
            ·
              have he : j=616 := by omega
              subst j
              apply representative_graph_transport 616 (by decide)
              exact GroupedCase0616.no_ordered_weight_graph
            ·
              have he : j=617 := by omega
              subst j
              apply representative_graph_transport 617 (by decide)
              exact GroupedCase0617.no_ordered_weight_graph
          ·
            by_cases h619 : j<619
            ·
              have he : j=618 := by omega
              subst j
              apply representative_graph_transport 618 (by decide)
              exact GroupedCase0618.no_ordered_weight_graph
            ·
              have he : j=619 := by omega
              subst j
              apply representative_graph_transport 619 (by decide)
              exact GroupedCase0619.no_ordered_weight_graph
        ·
          by_cases h622 : j<622
          ·
            by_cases h621 : j<621
            ·
              have he : j=620 := by omega
              subst j
              apply representative_graph_transport 620 (by decide)
              exact GroupedCase0620.no_ordered_weight_graph
            ·
              have he : j=621 := by omega
              subst j
              apply representative_graph_transport 621 (by decide)
              exact GroupedCase0621.no_ordered_weight_graph
          ·
            by_cases h623 : j<623
            ·
              have he : j=622 := by omega
              subst j
              apply representative_graph_transport 622 (by decide)
              exact GroupedCase0622.no_ordered_weight_graph
            ·
              have he : j=623 := by omega
              subst j
              apply representative_graph_transport 623 (by decide)
              exact GroupedCase0623.no_ordered_weight_graph
    ·
      by_cases h632 : j<632
      ·
        by_cases h628 : j<628
        ·
          by_cases h626 : j<626
          ·
            by_cases h625 : j<625
            ·
              have he : j=624 := by omega
              subst j
              apply representative_graph_transport 624 (by decide)
              exact GroupedCase0624.no_ordered_weight_graph
            ·
              have he : j=625 := by omega
              subst j
              apply representative_graph_transport 625 (by decide)
              exact GroupedCase0625.no_ordered_weight_graph
          ·
            by_cases h627 : j<627
            ·
              have he : j=626 := by omega
              subst j
              apply representative_graph_transport 626 (by decide)
              exact GroupedCase0626.no_ordered_weight_graph
            ·
              have he : j=627 := by omega
              subst j
              apply representative_graph_transport 627 (by decide)
              exact GroupedCase0627.no_ordered_weight_graph
        ·
          by_cases h630 : j<630
          ·
            by_cases h629 : j<629
            ·
              have he : j=628 := by omega
              subst j
              apply representative_graph_transport 628 (by decide)
              exact GroupedCase0628.no_ordered_weight_graph
            ·
              have he : j=629 := by omega
              subst j
              apply representative_graph_transport 629 (by decide)
              exact GroupedCase0629.no_ordered_weight_graph
          ·
            by_cases h631 : j<631
            ·
              have he : j=630 := by omega
              subst j
              apply representative_graph_transport 630 (by decide)
              exact GroupedCase0630.no_ordered_weight_graph
            ·
              have he : j=631 := by omega
              subst j
              apply representative_graph_transport 631 (by decide)
              exact GroupedCase0631.no_ordered_weight_graph
      ·
        by_cases h636 : j<636
        ·
          by_cases h634 : j<634
          ·
            by_cases h633 : j<633
            ·
              have he : j=632 := by omega
              subst j
              apply representative_graph_transport 632 (by decide)
              exact GroupedCase0632.no_ordered_weight_graph
            ·
              have he : j=633 := by omega
              subst j
              apply representative_graph_transport 633 (by decide)
              exact GroupedCase0633.no_ordered_weight_graph
          ·
            by_cases h635 : j<635
            ·
              have he : j=634 := by omega
              subst j
              apply representative_graph_transport 634 (by decide)
              exact GroupedCase0634.no_ordered_weight_graph
            ·
              have he : j=635 := by omega
              subst j
              apply representative_graph_transport 635 (by decide)
              exact GroupedCase0635.no_ordered_weight_graph
        ·
          by_cases h638 : j<638
          ·
            by_cases h637 : j<637
            ·
              have he : j=636 := by omega
              subst j
              apply representative_graph_transport 636 (by decide)
              exact GroupedCase0636.no_ordered_weight_graph
            ·
              have he : j=637 := by omega
              subst j
              apply representative_graph_transport 637 (by decide)
              exact GroupedCase0637.no_ordered_weight_graph
          ·
            by_cases h639 : j<639
            ·
              have he : j=638 := by omega
              subst j
              apply representative_graph_transport 638 (by decide)
              exact GroupedCase0638.no_ordered_weight_graph
            ·
              have he : j=639 := by omega
              subst j
              apply representative_graph_transport 639 (by decide)
              exact GroupedCase0639.no_ordered_weight_graph
#print axioms no_saved_graphs_group009
end TanukiP62.SavedGraphCaseDispatch
