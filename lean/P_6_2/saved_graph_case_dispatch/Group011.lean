import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows011
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group011 : SavedGraphsExcludedOn 704 768 := by
  intro j hlo hhi
  by_cases h736 : j<736
  ·
    by_cases h720 : j<720
    ·
      by_cases h712 : j<712
      ·
        by_cases h708 : j<708
        ·
          by_cases h706 : j<706
          ·
            by_cases h705 : j<705
            ·
              have he : j=704 := by omega
              subst j
              apply representative_graph_transport 704 (by decide)
              exact GroupedCase0704.no_ordered_weight_graph
            ·
              have he : j=705 := by omega
              subst j
              apply representative_graph_transport 705 (by decide)
              exact GroupedCase0705.no_ordered_weight_graph
          ·
            by_cases h707 : j<707
            ·
              have he : j=706 := by omega
              subst j
              apply representative_graph_transport 706 (by decide)
              exact GroupedCase0706.no_ordered_weight_graph
            ·
              have he : j=707 := by omega
              subst j
              apply representative_graph_transport 707 (by decide)
              exact GroupedCase0707.no_ordered_weight_graph
        ·
          by_cases h710 : j<710
          ·
            by_cases h709 : j<709
            ·
              have he : j=708 := by omega
              subst j
              apply representative_graph_transport 708 (by decide)
              exact GroupedCase0708.no_ordered_weight_graph
            ·
              have he : j=709 := by omega
              subst j
              apply representative_graph_transport 709 (by decide)
              exact GroupedCase0709.no_ordered_weight_graph
          ·
            by_cases h711 : j<711
            ·
              have he : j=710 := by omega
              subst j
              apply representative_graph_transport 710 (by decide)
              exact GroupedCase0710.no_ordered_weight_graph
            ·
              have he : j=711 := by omega
              subst j
              apply representative_graph_transport 711 (by decide)
              exact GroupedCase0711.no_ordered_weight_graph
      ·
        by_cases h716 : j<716
        ·
          by_cases h714 : j<714
          ·
            by_cases h713 : j<713
            ·
              have he : j=712 := by omega
              subst j
              apply representative_graph_transport 712 (by decide)
              exact GroupedCase0712.no_ordered_weight_graph
            ·
              have he : j=713 := by omega
              subst j
              apply representative_graph_transport 713 (by decide)
              exact GroupedCase0713.no_ordered_weight_graph
          ·
            by_cases h715 : j<715
            ·
              have he : j=714 := by omega
              subst j
              apply representative_graph_transport 714 (by decide)
              exact GroupedCase0714.no_ordered_weight_graph
            ·
              have he : j=715 := by omega
              subst j
              apply representative_graph_transport 715 (by decide)
              exact GroupedCase0715.no_ordered_weight_graph
        ·
          by_cases h718 : j<718
          ·
            by_cases h717 : j<717
            ·
              have he : j=716 := by omega
              subst j
              apply representative_graph_transport 716 (by decide)
              exact GroupedCase0716.no_ordered_weight_graph
            ·
              have he : j=717 := by omega
              subst j
              apply representative_graph_transport 717 (by decide)
              exact GroupedCase0717.no_ordered_weight_graph
          ·
            by_cases h719 : j<719
            ·
              have he : j=718 := by omega
              subst j
              apply representative_graph_transport 718 (by decide)
              exact GroupedCase0718.no_ordered_weight_graph
            ·
              have he : j=719 := by omega
              subst j
              apply representative_graph_transport 719 (by decide)
              exact GroupedCase0719.no_ordered_weight_graph
    ·
      by_cases h728 : j<728
      ·
        by_cases h724 : j<724
        ·
          by_cases h722 : j<722
          ·
            by_cases h721 : j<721
            ·
              have he : j=720 := by omega
              subst j
              apply representative_graph_transport 720 (by decide)
              exact GroupedCase0720.no_ordered_weight_graph
            ·
              have he : j=721 := by omega
              subst j
              apply representative_graph_transport 721 (by decide)
              exact GroupedCase0721.no_ordered_weight_graph
          ·
            by_cases h723 : j<723
            ·
              have he : j=722 := by omega
              subst j
              apply representative_graph_transport 722 (by decide)
              exact GroupedCase0722.no_ordered_weight_graph
            ·
              have he : j=723 := by omega
              subst j
              apply representative_graph_transport 723 (by decide)
              exact GroupedCase0723.no_ordered_weight_graph
        ·
          by_cases h726 : j<726
          ·
            by_cases h725 : j<725
            ·
              have he : j=724 := by omega
              subst j
              apply representative_graph_transport 724 (by decide)
              exact GroupedCase0724.no_ordered_weight_graph
            ·
              have he : j=725 := by omega
              subst j
              apply representative_graph_transport 725 (by decide)
              exact GroupedCase0725.no_ordered_weight_graph
          ·
            by_cases h727 : j<727
            ·
              have he : j=726 := by omega
              subst j
              apply representative_graph_transport 726 (by decide)
              exact GroupedCase0726.no_ordered_weight_graph
            ·
              have he : j=727 := by omega
              subst j
              apply representative_graph_transport 727 (by decide)
              exact GroupedCase0727.no_ordered_weight_graph
      ·
        by_cases h732 : j<732
        ·
          by_cases h730 : j<730
          ·
            by_cases h729 : j<729
            ·
              have he : j=728 := by omega
              subst j
              apply representative_graph_transport 728 (by decide)
              exact GroupedCase0728.no_ordered_weight_graph
            ·
              have he : j=729 := by omega
              subst j
              apply representative_graph_transport 729 (by decide)
              exact GroupedCase0729.no_ordered_weight_graph
          ·
            by_cases h731 : j<731
            ·
              have he : j=730 := by omega
              subst j
              apply representative_graph_transport 730 (by decide)
              exact GroupedCase0730.no_ordered_weight_graph
            ·
              have he : j=731 := by omega
              subst j
              apply representative_graph_transport 731 (by decide)
              exact GroupedCase0731.no_ordered_weight_graph
        ·
          by_cases h734 : j<734
          ·
            by_cases h733 : j<733
            ·
              have he : j=732 := by omega
              subst j
              apply representative_graph_transport 732 (by decide)
              exact GroupedCase0732.no_ordered_weight_graph
            ·
              have he : j=733 := by omega
              subst j
              apply representative_graph_transport 733 (by decide)
              exact GroupedCase0733.no_ordered_weight_graph
          ·
            by_cases h735 : j<735
            ·
              have he : j=734 := by omega
              subst j
              apply representative_graph_transport 734 (by decide)
              exact GroupedCase0734.no_ordered_weight_graph
            ·
              have he : j=735 := by omega
              subst j
              apply representative_graph_transport 735 (by decide)
              exact GroupedCase0735.no_ordered_weight_graph
  ·
    by_cases h752 : j<752
    ·
      by_cases h744 : j<744
      ·
        by_cases h740 : j<740
        ·
          by_cases h738 : j<738
          ·
            by_cases h737 : j<737
            ·
              have he : j=736 := by omega
              subst j
              apply representative_graph_transport 736 (by decide)
              exact GroupedCase0736.no_ordered_weight_graph
            ·
              have he : j=737 := by omega
              subst j
              apply representative_graph_transport 737 (by decide)
              exact GroupedCase0737.no_ordered_weight_graph
          ·
            by_cases h739 : j<739
            ·
              have he : j=738 := by omega
              subst j
              apply representative_graph_transport 738 (by decide)
              exact GroupedCase0738.no_ordered_weight_graph
            ·
              have he : j=739 := by omega
              subst j
              apply representative_graph_transport 739 (by decide)
              exact GroupedCase0739.no_ordered_weight_graph
        ·
          by_cases h742 : j<742
          ·
            by_cases h741 : j<741
            ·
              have he : j=740 := by omega
              subst j
              apply representative_graph_transport 740 (by decide)
              exact GroupedCase0740.no_ordered_weight_graph
            ·
              have he : j=741 := by omega
              subst j
              apply representative_graph_transport 741 (by decide)
              exact GroupedCase0741.no_ordered_weight_graph
          ·
            by_cases h743 : j<743
            ·
              have he : j=742 := by omega
              subst j
              apply representative_graph_transport 742 (by decide)
              exact GroupedCase0742.no_ordered_weight_graph
            ·
              have he : j=743 := by omega
              subst j
              apply representative_graph_transport 743 (by decide)
              exact GroupedCase0743.no_ordered_weight_graph
      ·
        by_cases h748 : j<748
        ·
          by_cases h746 : j<746
          ·
            by_cases h745 : j<745
            ·
              have he : j=744 := by omega
              subst j
              apply representative_graph_transport 744 (by decide)
              exact GroupedCase0744.no_ordered_weight_graph
            ·
              have he : j=745 := by omega
              subst j
              apply representative_graph_transport 745 (by decide)
              exact GroupedCase0745.no_ordered_weight_graph
          ·
            by_cases h747 : j<747
            ·
              have he : j=746 := by omega
              subst j
              apply representative_graph_transport 746 (by decide)
              exact GroupedCase0746.no_ordered_weight_graph
            ·
              have he : j=747 := by omega
              subst j
              apply representative_graph_transport 747 (by decide)
              exact GroupedCase0747.no_ordered_weight_graph
        ·
          by_cases h750 : j<750
          ·
            by_cases h749 : j<749
            ·
              have he : j=748 := by omega
              subst j
              apply representative_graph_transport 748 (by decide)
              exact GroupedCase0748.no_ordered_weight_graph
            ·
              have he : j=749 := by omega
              subst j
              apply representative_graph_transport 749 (by decide)
              exact GroupedCase0749.no_ordered_weight_graph
          ·
            by_cases h751 : j<751
            ·
              have he : j=750 := by omega
              subst j
              apply representative_graph_transport 750 (by decide)
              exact GroupedCase0750.no_ordered_weight_graph
            ·
              have he : j=751 := by omega
              subst j
              apply representative_graph_transport 751 (by decide)
              exact GroupedCase0751.no_ordered_weight_graph
    ·
      by_cases h760 : j<760
      ·
        by_cases h756 : j<756
        ·
          by_cases h754 : j<754
          ·
            by_cases h753 : j<753
            ·
              have he : j=752 := by omega
              subst j
              apply representative_graph_transport 752 (by decide)
              exact GroupedCase0752.no_ordered_weight_graph
            ·
              have he : j=753 := by omega
              subst j
              apply representative_graph_transport 753 (by decide)
              exact GroupedCase0753.no_ordered_weight_graph
          ·
            by_cases h755 : j<755
            ·
              have he : j=754 := by omega
              subst j
              apply representative_graph_transport 754 (by decide)
              exact GroupedCase0754.no_ordered_weight_graph
            ·
              have he : j=755 := by omega
              subst j
              apply representative_graph_transport 755 (by decide)
              exact GroupedCase0755.no_ordered_weight_graph
        ·
          by_cases h758 : j<758
          ·
            by_cases h757 : j<757
            ·
              have he : j=756 := by omega
              subst j
              apply representative_graph_transport 756 (by decide)
              exact GroupedCase0756.no_ordered_weight_graph
            ·
              have he : j=757 := by omega
              subst j
              apply representative_graph_transport 757 (by decide)
              exact GroupedCase0757.no_ordered_weight_graph
          ·
            by_cases h759 : j<759
            ·
              have he : j=758 := by omega
              subst j
              apply representative_graph_transport 758 (by decide)
              exact GroupedCase0758.no_ordered_weight_graph
            ·
              have he : j=759 := by omega
              subst j
              apply representative_graph_transport 759 (by decide)
              exact GroupedCase0759.no_ordered_weight_graph
      ·
        by_cases h764 : j<764
        ·
          by_cases h762 : j<762
          ·
            by_cases h761 : j<761
            ·
              have he : j=760 := by omega
              subst j
              apply representative_graph_transport 760 (by decide)
              exact GroupedCase0760.no_ordered_weight_graph
            ·
              have he : j=761 := by omega
              subst j
              apply representative_graph_transport 761 (by decide)
              exact GroupedCase0761.no_ordered_weight_graph
          ·
            by_cases h763 : j<763
            ·
              have he : j=762 := by omega
              subst j
              apply representative_graph_transport 762 (by decide)
              exact GroupedCase0762.no_ordered_weight_graph
            ·
              have he : j=763 := by omega
              subst j
              apply representative_graph_transport 763 (by decide)
              exact GroupedCase0763.no_ordered_weight_graph
        ·
          by_cases h766 : j<766
          ·
            by_cases h765 : j<765
            ·
              have he : j=764 := by omega
              subst j
              apply representative_graph_transport 764 (by decide)
              exact GroupedCase0764.no_ordered_weight_graph
            ·
              have he : j=765 := by omega
              subst j
              apply representative_graph_transport 765 (by decide)
              exact GroupedCase0765.no_ordered_weight_graph
          ·
            by_cases h767 : j<767
            ·
              have he : j=766 := by omega
              subst j
              apply representative_graph_transport 766 (by decide)
              exact GroupedCase0766.no_ordered_weight_graph
            ·
              have he : j=767 := by omega
              subst j
              apply representative_graph_transport 767 (by decide)
              exact GroupedCase0767.no_ordered_weight_graph
#print axioms no_saved_graphs_group011
end TanukiP62.SavedGraphCaseDispatch
