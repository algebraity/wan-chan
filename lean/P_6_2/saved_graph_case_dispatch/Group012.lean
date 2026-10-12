import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows012
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group012 : SavedGraphsExcludedOn 768 832 := by
  intro j hlo hhi
  by_cases h800 : j<800
  ·
    by_cases h784 : j<784
    ·
      by_cases h776 : j<776
      ·
        by_cases h772 : j<772
        ·
          by_cases h770 : j<770
          ·
            by_cases h769 : j<769
            ·
              have he : j=768 := by omega
              subst j
              apply representative_graph_transport 768 (by decide)
              exact GroupedCase0768.no_ordered_weight_graph
            ·
              have he : j=769 := by omega
              subst j
              apply representative_graph_transport 769 (by decide)
              exact GroupedCase0769.no_ordered_weight_graph
          ·
            by_cases h771 : j<771
            ·
              have he : j=770 := by omega
              subst j
              apply representative_graph_transport 770 (by decide)
              exact GroupedCase0770.no_ordered_weight_graph
            ·
              have he : j=771 := by omega
              subst j
              apply representative_graph_transport 771 (by decide)
              exact GroupedCase0771.no_ordered_weight_graph
        ·
          by_cases h774 : j<774
          ·
            by_cases h773 : j<773
            ·
              have he : j=772 := by omega
              subst j
              apply representative_graph_transport 772 (by decide)
              exact GroupedCase0772.no_ordered_weight_graph
            ·
              have he : j=773 := by omega
              subst j
              apply representative_graph_transport 773 (by decide)
              exact GroupedCase0773.no_ordered_weight_graph
          ·
            by_cases h775 : j<775
            ·
              have he : j=774 := by omega
              subst j
              apply representative_graph_transport 774 (by decide)
              exact GroupedCase0774.no_ordered_weight_graph
            ·
              have he : j=775 := by omega
              subst j
              apply representative_graph_transport 775 (by decide)
              exact GroupedCase0775.no_ordered_weight_graph
      ·
        by_cases h780 : j<780
        ·
          by_cases h778 : j<778
          ·
            by_cases h777 : j<777
            ·
              have he : j=776 := by omega
              subst j
              apply representative_graph_transport 776 (by decide)
              exact GroupedCase0776.no_ordered_weight_graph
            ·
              have he : j=777 := by omega
              subst j
              apply representative_graph_transport 777 (by decide)
              exact GroupedCase0777.no_ordered_weight_graph
          ·
            by_cases h779 : j<779
            ·
              have he : j=778 := by omega
              subst j
              apply representative_graph_transport 778 (by decide)
              exact GroupedCase0778.no_ordered_weight_graph
            ·
              have he : j=779 := by omega
              subst j
              apply representative_graph_transport 779 (by decide)
              exact GroupedCase0779.no_ordered_weight_graph
        ·
          by_cases h782 : j<782
          ·
            by_cases h781 : j<781
            ·
              have he : j=780 := by omega
              subst j
              apply representative_graph_transport 780 (by decide)
              exact GroupedCase0780.no_ordered_weight_graph
            ·
              have he : j=781 := by omega
              subst j
              apply representative_graph_transport 781 (by decide)
              exact GroupedCase0781.no_ordered_weight_graph
          ·
            by_cases h783 : j<783
            ·
              have he : j=782 := by omega
              subst j
              apply representative_graph_transport 782 (by decide)
              exact GroupedCase0782.no_ordered_weight_graph
            ·
              have he : j=783 := by omega
              subst j
              apply representative_graph_transport 783 (by decide)
              exact GroupedCase0783.no_ordered_weight_graph
    ·
      by_cases h792 : j<792
      ·
        by_cases h788 : j<788
        ·
          by_cases h786 : j<786
          ·
            by_cases h785 : j<785
            ·
              have he : j=784 := by omega
              subst j
              apply representative_graph_transport 784 (by decide)
              exact GroupedCase0784.no_ordered_weight_graph
            ·
              have he : j=785 := by omega
              subst j
              apply representative_graph_transport 785 (by decide)
              exact GroupedCase0785.no_ordered_weight_graph
          ·
            by_cases h787 : j<787
            ·
              have he : j=786 := by omega
              subst j
              apply representative_graph_transport 786 (by decide)
              exact GroupedCase0786.no_ordered_weight_graph
            ·
              have he : j=787 := by omega
              subst j
              apply representative_graph_transport 787 (by decide)
              exact GroupedCase0787.no_ordered_weight_graph
        ·
          by_cases h790 : j<790
          ·
            by_cases h789 : j<789
            ·
              have he : j=788 := by omega
              subst j
              apply representative_graph_transport 788 (by decide)
              exact GroupedCase0788.no_ordered_weight_graph
            ·
              have he : j=789 := by omega
              subst j
              apply representative_graph_transport 789 (by decide)
              exact GroupedCase0789.no_ordered_weight_graph
          ·
            by_cases h791 : j<791
            ·
              have he : j=790 := by omega
              subst j
              apply representative_graph_transport 790 (by decide)
              exact GroupedCase0790.no_ordered_weight_graph
            ·
              have he : j=791 := by omega
              subst j
              apply representative_graph_transport 791 (by decide)
              exact GroupedCase0791.no_ordered_weight_graph
      ·
        by_cases h796 : j<796
        ·
          by_cases h794 : j<794
          ·
            by_cases h793 : j<793
            ·
              have he : j=792 := by omega
              subst j
              apply representative_graph_transport 792 (by decide)
              exact GroupedCase0792.no_ordered_weight_graph
            ·
              have he : j=793 := by omega
              subst j
              apply representative_graph_transport 793 (by decide)
              exact GroupedCase0793.no_ordered_weight_graph
          ·
            by_cases h795 : j<795
            ·
              have he : j=794 := by omega
              subst j
              apply representative_graph_transport 794 (by decide)
              exact GroupedCase0794.no_ordered_weight_graph
            ·
              have he : j=795 := by omega
              subst j
              apply representative_graph_transport 795 (by decide)
              exact GroupedCase0795.no_ordered_weight_graph
        ·
          by_cases h798 : j<798
          ·
            by_cases h797 : j<797
            ·
              have he : j=796 := by omega
              subst j
              apply representative_graph_transport 796 (by decide)
              exact GroupedCase0796.no_ordered_weight_graph
            ·
              have he : j=797 := by omega
              subst j
              apply representative_graph_transport 797 (by decide)
              exact GroupedCase0797.no_ordered_weight_graph
          ·
            by_cases h799 : j<799
            ·
              have he : j=798 := by omega
              subst j
              apply representative_graph_transport 798 (by decide)
              exact GroupedCase0798.no_ordered_weight_graph
            ·
              have he : j=799 := by omega
              subst j
              apply representative_graph_transport 799 (by decide)
              exact GroupedCase0799.no_ordered_weight_graph
  ·
    by_cases h816 : j<816
    ·
      by_cases h808 : j<808
      ·
        by_cases h804 : j<804
        ·
          by_cases h802 : j<802
          ·
            by_cases h801 : j<801
            ·
              have he : j=800 := by omega
              subst j
              apply representative_graph_transport 800 (by decide)
              exact GroupedCase0800.no_ordered_weight_graph
            ·
              have he : j=801 := by omega
              subst j
              apply representative_graph_transport 801 (by decide)
              exact GroupedCase0801.no_ordered_weight_graph
          ·
            by_cases h803 : j<803
            ·
              have he : j=802 := by omega
              subst j
              apply representative_graph_transport 802 (by decide)
              exact GroupedCase0802.no_ordered_weight_graph
            ·
              have he : j=803 := by omega
              subst j
              apply representative_graph_transport 803 (by decide)
              exact GroupedCase0803.no_ordered_weight_graph
        ·
          by_cases h806 : j<806
          ·
            by_cases h805 : j<805
            ·
              have he : j=804 := by omega
              subst j
              apply representative_graph_transport 804 (by decide)
              exact GroupedCase0804.no_ordered_weight_graph
            ·
              have he : j=805 := by omega
              subst j
              apply representative_graph_transport 805 (by decide)
              exact GroupedCase0805.no_ordered_weight_graph
          ·
            by_cases h807 : j<807
            ·
              have he : j=806 := by omega
              subst j
              apply representative_graph_transport 806 (by decide)
              exact GroupedCase0806.no_ordered_weight_graph
            ·
              have he : j=807 := by omega
              subst j
              apply representative_graph_transport 807 (by decide)
              exact GroupedCase0807.no_ordered_weight_graph
      ·
        by_cases h812 : j<812
        ·
          by_cases h810 : j<810
          ·
            by_cases h809 : j<809
            ·
              have he : j=808 := by omega
              subst j
              apply representative_graph_transport 808 (by decide)
              exact GroupedCase0808.no_ordered_weight_graph
            ·
              have he : j=809 := by omega
              subst j
              apply representative_graph_transport 809 (by decide)
              exact GroupedCase0809.no_ordered_weight_graph
          ·
            by_cases h811 : j<811
            ·
              have he : j=810 := by omega
              subst j
              apply representative_graph_transport 810 (by decide)
              exact GroupedCase0810.no_ordered_weight_graph
            ·
              have he : j=811 := by omega
              subst j
              apply representative_graph_transport 811 (by decide)
              exact GroupedCase0811.no_ordered_weight_graph
        ·
          by_cases h814 : j<814
          ·
            by_cases h813 : j<813
            ·
              have he : j=812 := by omega
              subst j
              apply representative_graph_transport 812 (by decide)
              exact GroupedCase0812.no_ordered_weight_graph
            ·
              have he : j=813 := by omega
              subst j
              apply representative_graph_transport 813 (by decide)
              exact GroupedCase0813.no_ordered_weight_graph
          ·
            by_cases h815 : j<815
            ·
              have he : j=814 := by omega
              subst j
              apply representative_graph_transport 814 (by decide)
              exact GroupedCase0814.no_ordered_weight_graph
            ·
              have he : j=815 := by omega
              subst j
              apply representative_graph_transport 815 (by decide)
              exact GroupedCase0815.no_ordered_weight_graph
    ·
      by_cases h824 : j<824
      ·
        by_cases h820 : j<820
        ·
          by_cases h818 : j<818
          ·
            by_cases h817 : j<817
            ·
              have he : j=816 := by omega
              subst j
              apply representative_graph_transport 816 (by decide)
              exact GroupedCase0816.no_ordered_weight_graph
            ·
              have he : j=817 := by omega
              subst j
              apply representative_graph_transport 817 (by decide)
              exact GroupedCase0817.no_ordered_weight_graph
          ·
            by_cases h819 : j<819
            ·
              have he : j=818 := by omega
              subst j
              apply representative_graph_transport 818 (by decide)
              exact GroupedCase0818.no_ordered_weight_graph
            ·
              have he : j=819 := by omega
              subst j
              apply representative_graph_transport 819 (by decide)
              exact GroupedCase0819.no_ordered_weight_graph
        ·
          by_cases h822 : j<822
          ·
            by_cases h821 : j<821
            ·
              have he : j=820 := by omega
              subst j
              apply representative_graph_transport 820 (by decide)
              exact GroupedCase0820.no_ordered_weight_graph
            ·
              have he : j=821 := by omega
              subst j
              apply representative_graph_transport 821 (by decide)
              exact GroupedCase0821.no_ordered_weight_graph
          ·
            by_cases h823 : j<823
            ·
              have he : j=822 := by omega
              subst j
              apply representative_graph_transport 822 (by decide)
              exact GroupedCase0822.no_ordered_weight_graph
            ·
              have he : j=823 := by omega
              subst j
              apply representative_graph_transport 823 (by decide)
              exact GroupedCase0823.no_ordered_weight_graph
      ·
        by_cases h828 : j<828
        ·
          by_cases h826 : j<826
          ·
            by_cases h825 : j<825
            ·
              have he : j=824 := by omega
              subst j
              apply representative_graph_transport 824 (by decide)
              exact GroupedCase0824.no_ordered_weight_graph
            ·
              have he : j=825 := by omega
              subst j
              apply representative_graph_transport 825 (by decide)
              exact GroupedCase0825.no_ordered_weight_graph
          ·
            by_cases h827 : j<827
            ·
              have he : j=826 := by omega
              subst j
              apply representative_graph_transport 826 (by decide)
              exact GroupedCase0826.no_ordered_weight_graph
            ·
              have he : j=827 := by omega
              subst j
              apply representative_graph_transport 827 (by decide)
              exact GroupedCase0827.no_ordered_weight_graph
        ·
          by_cases h830 : j<830
          ·
            by_cases h829 : j<829
            ·
              have he : j=828 := by omega
              subst j
              apply representative_graph_transport 828 (by decide)
              exact GroupedCase0828.no_ordered_weight_graph
            ·
              have he : j=829 := by omega
              subst j
              apply representative_graph_transport 829 (by decide)
              exact GroupedCase0829.no_ordered_weight_graph
          ·
            by_cases h831 : j<831
            ·
              have he : j=830 := by omega
              subst j
              apply representative_graph_transport 830 (by decide)
              exact GroupedCase0830.no_ordered_weight_graph
            ·
              have he : j=831 := by omega
              subst j
              apply representative_graph_transport 831 (by decide)
              exact GroupedCase0831.no_ordered_weight_graph
#print axioms no_saved_graphs_group012
end TanukiP62.SavedGraphCaseDispatch
