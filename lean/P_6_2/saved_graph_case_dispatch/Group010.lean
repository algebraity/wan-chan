import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows010
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group010 : SavedGraphsExcludedOn 640 704 := by
  intro j hlo hhi
  by_cases h672 : j<672
  ·
    by_cases h656 : j<656
    ·
      by_cases h648 : j<648
      ·
        by_cases h644 : j<644
        ·
          by_cases h642 : j<642
          ·
            by_cases h641 : j<641
            ·
              have he : j=640 := by omega
              subst j
              apply representative_graph_transport 640 (by decide)
              exact GroupedCase0640.no_ordered_weight_graph
            ·
              have he : j=641 := by omega
              subst j
              apply representative_graph_transport 641 (by decide)
              exact GroupedCase0641.no_ordered_weight_graph
          ·
            by_cases h643 : j<643
            ·
              have he : j=642 := by omega
              subst j
              apply representative_graph_transport 642 (by decide)
              exact GroupedCase0642.no_ordered_weight_graph
            ·
              have he : j=643 := by omega
              subst j
              apply representative_graph_transport 643 (by decide)
              exact GroupedCase0643.no_ordered_weight_graph
        ·
          by_cases h646 : j<646
          ·
            by_cases h645 : j<645
            ·
              have he : j=644 := by omega
              subst j
              apply representative_graph_transport 644 (by decide)
              exact GroupedCase0644.no_ordered_weight_graph
            ·
              have he : j=645 := by omega
              subst j
              apply representative_graph_transport 645 (by decide)
              exact GroupedCase0645.no_ordered_weight_graph
          ·
            by_cases h647 : j<647
            ·
              have he : j=646 := by omega
              subst j
              apply representative_graph_transport 646 (by decide)
              exact GroupedCase0646.no_ordered_weight_graph
            ·
              have he : j=647 := by omega
              subst j
              apply representative_graph_transport 647 (by decide)
              exact GroupedCase0647.no_ordered_weight_graph
      ·
        by_cases h652 : j<652
        ·
          by_cases h650 : j<650
          ·
            by_cases h649 : j<649
            ·
              have he : j=648 := by omega
              subst j
              apply representative_graph_transport 648 (by decide)
              exact GroupedCase0648.no_ordered_weight_graph
            ·
              have he : j=649 := by omega
              subst j
              apply representative_graph_transport 649 (by decide)
              exact GroupedCase0649.no_ordered_weight_graph
          ·
            by_cases h651 : j<651
            ·
              have he : j=650 := by omega
              subst j
              apply representative_graph_transport 650 (by decide)
              exact GroupedCase0650.no_ordered_weight_graph
            ·
              have he : j=651 := by omega
              subst j
              apply representative_graph_transport 651 (by decide)
              exact GroupedCase0651.no_ordered_weight_graph
        ·
          by_cases h654 : j<654
          ·
            by_cases h653 : j<653
            ·
              have he : j=652 := by omega
              subst j
              apply representative_graph_transport 652 (by decide)
              exact GroupedCase0652.no_ordered_weight_graph
            ·
              have he : j=653 := by omega
              subst j
              apply representative_graph_transport 653 (by decide)
              exact GroupedCase0653.no_ordered_weight_graph
          ·
            by_cases h655 : j<655
            ·
              have he : j=654 := by omega
              subst j
              apply representative_graph_transport 654 (by decide)
              exact GroupedCase0654.no_ordered_weight_graph
            ·
              have he : j=655 := by omega
              subst j
              apply representative_graph_transport 655 (by decide)
              exact GroupedCase0655.no_ordered_weight_graph
    ·
      by_cases h664 : j<664
      ·
        by_cases h660 : j<660
        ·
          by_cases h658 : j<658
          ·
            by_cases h657 : j<657
            ·
              have he : j=656 := by omega
              subst j
              apply representative_graph_transport 656 (by decide)
              exact GroupedCase0656.no_ordered_weight_graph
            ·
              have he : j=657 := by omega
              subst j
              apply representative_graph_transport 657 (by decide)
              exact GroupedCase0657.no_ordered_weight_graph
          ·
            by_cases h659 : j<659
            ·
              have he : j=658 := by omega
              subst j
              apply representative_graph_transport 658 (by decide)
              exact GroupedCase0658.no_ordered_weight_graph
            ·
              have he : j=659 := by omega
              subst j
              apply representative_graph_transport 659 (by decide)
              exact GroupedCase0659.no_ordered_weight_graph
        ·
          by_cases h662 : j<662
          ·
            by_cases h661 : j<661
            ·
              have he : j=660 := by omega
              subst j
              apply representative_graph_transport 660 (by decide)
              exact GroupedCase0660.no_ordered_weight_graph
            ·
              have he : j=661 := by omega
              subst j
              apply representative_graph_transport 661 (by decide)
              exact GroupedCase0661.no_ordered_weight_graph
          ·
            by_cases h663 : j<663
            ·
              have he : j=662 := by omega
              subst j
              apply representative_graph_transport 662 (by decide)
              exact GroupedCase0662.no_ordered_weight_graph
            ·
              have he : j=663 := by omega
              subst j
              apply representative_graph_transport 663 (by decide)
              exact GroupedCase0663.no_ordered_weight_graph
      ·
        by_cases h668 : j<668
        ·
          by_cases h666 : j<666
          ·
            by_cases h665 : j<665
            ·
              have he : j=664 := by omega
              subst j
              apply representative_graph_transport 664 (by decide)
              exact GroupedCase0664.no_ordered_weight_graph
            ·
              have he : j=665 := by omega
              subst j
              apply representative_graph_transport 665 (by decide)
              exact GroupedCase0665.no_ordered_weight_graph
          ·
            by_cases h667 : j<667
            ·
              have he : j=666 := by omega
              subst j
              apply representative_graph_transport 666 (by decide)
              exact GroupedCase0666.no_ordered_weight_graph
            ·
              have he : j=667 := by omega
              subst j
              apply representative_graph_transport 667 (by decide)
              exact GroupedCase0667.no_ordered_weight_graph
        ·
          by_cases h670 : j<670
          ·
            by_cases h669 : j<669
            ·
              have he : j=668 := by omega
              subst j
              apply representative_graph_transport 668 (by decide)
              exact GroupedCase0668.no_ordered_weight_graph
            ·
              have he : j=669 := by omega
              subst j
              apply representative_graph_transport 669 (by decide)
              exact GroupedCase0669.no_ordered_weight_graph
          ·
            by_cases h671 : j<671
            ·
              have he : j=670 := by omega
              subst j
              apply representative_graph_transport 670 (by decide)
              exact GroupedCase0670.no_ordered_weight_graph
            ·
              have he : j=671 := by omega
              subst j
              apply representative_graph_transport 671 (by decide)
              exact GroupedCase0671.no_ordered_weight_graph
  ·
    by_cases h688 : j<688
    ·
      by_cases h680 : j<680
      ·
        by_cases h676 : j<676
        ·
          by_cases h674 : j<674
          ·
            by_cases h673 : j<673
            ·
              have he : j=672 := by omega
              subst j
              apply representative_graph_transport 672 (by decide)
              exact GroupedCase0672.no_ordered_weight_graph
            ·
              have he : j=673 := by omega
              subst j
              apply representative_graph_transport 673 (by decide)
              exact GroupedCase0673.no_ordered_weight_graph
          ·
            by_cases h675 : j<675
            ·
              have he : j=674 := by omega
              subst j
              apply representative_graph_transport 674 (by decide)
              exact GroupedCase0674.no_ordered_weight_graph
            ·
              have he : j=675 := by omega
              subst j
              apply representative_graph_transport 675 (by decide)
              exact GroupedCase0675.no_ordered_weight_graph
        ·
          by_cases h678 : j<678
          ·
            by_cases h677 : j<677
            ·
              have he : j=676 := by omega
              subst j
              apply representative_graph_transport 676 (by decide)
              exact GroupedCase0676.no_ordered_weight_graph
            ·
              have he : j=677 := by omega
              subst j
              apply representative_graph_transport 677 (by decide)
              exact GroupedCase0677.no_ordered_weight_graph
          ·
            by_cases h679 : j<679
            ·
              have he : j=678 := by omega
              subst j
              apply representative_graph_transport 678 (by decide)
              exact GroupedCase0678.no_ordered_weight_graph
            ·
              have he : j=679 := by omega
              subst j
              apply representative_graph_transport 679 (by decide)
              exact GroupedCase0679.no_ordered_weight_graph
      ·
        by_cases h684 : j<684
        ·
          by_cases h682 : j<682
          ·
            by_cases h681 : j<681
            ·
              have he : j=680 := by omega
              subst j
              apply representative_graph_transport 680 (by decide)
              exact GroupedCase0680.no_ordered_weight_graph
            ·
              have he : j=681 := by omega
              subst j
              apply representative_graph_transport 681 (by decide)
              exact GroupedCase0681.no_ordered_weight_graph
          ·
            by_cases h683 : j<683
            ·
              have he : j=682 := by omega
              subst j
              apply representative_graph_transport 682 (by decide)
              exact GroupedCase0682.no_ordered_weight_graph
            ·
              have he : j=683 := by omega
              subst j
              apply representative_graph_transport 683 (by decide)
              exact GroupedCase0683.no_ordered_weight_graph
        ·
          by_cases h686 : j<686
          ·
            by_cases h685 : j<685
            ·
              have he : j=684 := by omega
              subst j
              apply representative_graph_transport 684 (by decide)
              exact GroupedCase0684.no_ordered_weight_graph
            ·
              have he : j=685 := by omega
              subst j
              apply representative_graph_transport 685 (by decide)
              exact GroupedCase0685.no_ordered_weight_graph
          ·
            by_cases h687 : j<687
            ·
              have he : j=686 := by omega
              subst j
              apply representative_graph_transport 686 (by decide)
              exact GroupedCase0686.no_ordered_weight_graph
            ·
              have he : j=687 := by omega
              subst j
              apply representative_graph_transport 687 (by decide)
              exact GroupedCase0687.no_ordered_weight_graph
    ·
      by_cases h696 : j<696
      ·
        by_cases h692 : j<692
        ·
          by_cases h690 : j<690
          ·
            by_cases h689 : j<689
            ·
              have he : j=688 := by omega
              subst j
              apply representative_graph_transport 688 (by decide)
              exact GroupedCase0688.no_ordered_weight_graph
            ·
              have he : j=689 := by omega
              subst j
              apply representative_graph_transport 689 (by decide)
              exact GroupedCase0689.no_ordered_weight_graph
          ·
            by_cases h691 : j<691
            ·
              have he : j=690 := by omega
              subst j
              apply representative_graph_transport 690 (by decide)
              exact GroupedCase0690.no_ordered_weight_graph
            ·
              have he : j=691 := by omega
              subst j
              apply representative_graph_transport 691 (by decide)
              exact GroupedCase0691.no_ordered_weight_graph
        ·
          by_cases h694 : j<694
          ·
            by_cases h693 : j<693
            ·
              have he : j=692 := by omega
              subst j
              apply representative_graph_transport 692 (by decide)
              exact GroupedCase0692.no_ordered_weight_graph
            ·
              have he : j=693 := by omega
              subst j
              apply representative_graph_transport 693 (by decide)
              exact GroupedCase0693.no_ordered_weight_graph
          ·
            by_cases h695 : j<695
            ·
              have he : j=694 := by omega
              subst j
              apply representative_graph_transport 694 (by decide)
              exact GroupedCase0694.no_ordered_weight_graph
            ·
              have he : j=695 := by omega
              subst j
              apply representative_graph_transport 695 (by decide)
              exact GroupedCase0695.no_ordered_weight_graph
      ·
        by_cases h700 : j<700
        ·
          by_cases h698 : j<698
          ·
            by_cases h697 : j<697
            ·
              have he : j=696 := by omega
              subst j
              apply representative_graph_transport 696 (by decide)
              exact GroupedCase0696.no_ordered_weight_graph
            ·
              have he : j=697 := by omega
              subst j
              apply representative_graph_transport 697 (by decide)
              exact GroupedCase0697.no_ordered_weight_graph
          ·
            by_cases h699 : j<699
            ·
              have he : j=698 := by omega
              subst j
              apply representative_graph_transport 698 (by decide)
              exact GroupedCase0698.no_ordered_weight_graph
            ·
              have he : j=699 := by omega
              subst j
              apply representative_graph_transport 699 (by decide)
              exact GroupedCase0699.no_ordered_weight_graph
        ·
          by_cases h702 : j<702
          ·
            by_cases h701 : j<701
            ·
              have he : j=700 := by omega
              subst j
              apply representative_graph_transport 700 (by decide)
              exact GroupedCase0700.no_ordered_weight_graph
            ·
              have he : j=701 := by omega
              subst j
              apply representative_graph_transport 701 (by decide)
              exact GroupedCase0701.no_ordered_weight_graph
          ·
            by_cases h703 : j<703
            ·
              have he : j=702 := by omega
              subst j
              apply representative_graph_transport 702 (by decide)
              exact GroupedCase0702.no_ordered_weight_graph
            ·
              have he : j=703 := by omega
              subst j
              apply representative_graph_transport 703 (by decide)
              exact GroupedCase0703.no_ordered_weight_graph
#print axioms no_saved_graphs_group010
end TanukiP62.SavedGraphCaseDispatch
