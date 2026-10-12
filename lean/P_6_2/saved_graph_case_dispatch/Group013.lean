import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows013
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group013 : SavedGraphsExcludedOn 832 896 := by
  intro j hlo hhi
  by_cases h864 : j<864
  ·
    by_cases h848 : j<848
    ·
      by_cases h840 : j<840
      ·
        by_cases h836 : j<836
        ·
          by_cases h834 : j<834
          ·
            by_cases h833 : j<833
            ·
              have he : j=832 := by omega
              subst j
              apply representative_graph_transport 832 (by decide)
              exact GroupedCase0832.no_ordered_weight_graph
            ·
              have he : j=833 := by omega
              subst j
              apply representative_graph_transport 833 (by decide)
              exact GroupedCase0833.no_ordered_weight_graph
          ·
            by_cases h835 : j<835
            ·
              have he : j=834 := by omega
              subst j
              apply representative_graph_transport 834 (by decide)
              exact GroupedCase0834.no_ordered_weight_graph
            ·
              have he : j=835 := by omega
              subst j
              apply representative_graph_transport 835 (by decide)
              exact GroupedCase0835.no_ordered_weight_graph
        ·
          by_cases h838 : j<838
          ·
            by_cases h837 : j<837
            ·
              have he : j=836 := by omega
              subst j
              apply representative_graph_transport 836 (by decide)
              exact GroupedCase0836.no_ordered_weight_graph
            ·
              have he : j=837 := by omega
              subst j
              apply representative_graph_transport 837 (by decide)
              exact GroupedCase0837.no_ordered_weight_graph
          ·
            by_cases h839 : j<839
            ·
              have he : j=838 := by omega
              subst j
              apply representative_graph_transport 838 (by decide)
              exact GroupedCase0838.no_ordered_weight_graph
            ·
              have he : j=839 := by omega
              subst j
              apply representative_graph_transport 839 (by decide)
              exact GroupedCase0839.no_ordered_weight_graph
      ·
        by_cases h844 : j<844
        ·
          by_cases h842 : j<842
          ·
            by_cases h841 : j<841
            ·
              have he : j=840 := by omega
              subst j
              apply representative_graph_transport 840 (by decide)
              exact GroupedCase0840.no_ordered_weight_graph
            ·
              have he : j=841 := by omega
              subst j
              apply representative_graph_transport 841 (by decide)
              exact GroupedCase0841.no_ordered_weight_graph
          ·
            by_cases h843 : j<843
            ·
              have he : j=842 := by omega
              subst j
              apply representative_graph_transport 842 (by decide)
              exact GroupedCase0842.no_ordered_weight_graph
            ·
              have he : j=843 := by omega
              subst j
              apply representative_graph_transport 843 (by decide)
              exact GroupedCase0843.no_ordered_weight_graph
        ·
          by_cases h846 : j<846
          ·
            by_cases h845 : j<845
            ·
              have he : j=844 := by omega
              subst j
              apply representative_graph_transport 844 (by decide)
              exact GroupedCase0844.no_ordered_weight_graph
            ·
              have he : j=845 := by omega
              subst j
              apply representative_graph_transport 845 (by decide)
              exact GroupedCase0845.no_ordered_weight_graph
          ·
            by_cases h847 : j<847
            ·
              have he : j=846 := by omega
              subst j
              apply representative_graph_transport 846 (by decide)
              exact GroupedCase0846.no_ordered_weight_graph
            ·
              have he : j=847 := by omega
              subst j
              apply representative_graph_transport 847 (by decide)
              exact GroupedCase0847.no_ordered_weight_graph
    ·
      by_cases h856 : j<856
      ·
        by_cases h852 : j<852
        ·
          by_cases h850 : j<850
          ·
            by_cases h849 : j<849
            ·
              have he : j=848 := by omega
              subst j
              apply representative_graph_transport 848 (by decide)
              exact GroupedCase0848.no_ordered_weight_graph
            ·
              have he : j=849 := by omega
              subst j
              apply representative_graph_transport 849 (by decide)
              exact GroupedCase0849.no_ordered_weight_graph
          ·
            by_cases h851 : j<851
            ·
              have he : j=850 := by omega
              subst j
              apply representative_graph_transport 850 (by decide)
              exact GroupedCase0850.no_ordered_weight_graph
            ·
              have he : j=851 := by omega
              subst j
              apply representative_graph_transport 851 (by decide)
              exact GroupedCase0851.no_ordered_weight_graph
        ·
          by_cases h854 : j<854
          ·
            by_cases h853 : j<853
            ·
              have he : j=852 := by omega
              subst j
              apply representative_graph_transport 852 (by decide)
              exact GroupedCase0852.no_ordered_weight_graph
            ·
              have he : j=853 := by omega
              subst j
              apply representative_graph_transport 853 (by decide)
              exact GroupedCase0853.no_ordered_weight_graph
          ·
            by_cases h855 : j<855
            ·
              have he : j=854 := by omega
              subst j
              apply representative_graph_transport 854 (by decide)
              exact GroupedCase0854.no_ordered_weight_graph
            ·
              have he : j=855 := by omega
              subst j
              apply representative_graph_transport 855 (by decide)
              exact GroupedCase0855.no_ordered_weight_graph
      ·
        by_cases h860 : j<860
        ·
          by_cases h858 : j<858
          ·
            by_cases h857 : j<857
            ·
              have he : j=856 := by omega
              subst j
              apply representative_graph_transport 856 (by decide)
              exact GroupedCase0856.no_ordered_weight_graph
            ·
              have he : j=857 := by omega
              subst j
              apply representative_graph_transport 857 (by decide)
              exact GroupedCase0857.no_ordered_weight_graph
          ·
            by_cases h859 : j<859
            ·
              have he : j=858 := by omega
              subst j
              apply representative_graph_transport 858 (by decide)
              exact GroupedCase0858.no_ordered_weight_graph
            ·
              have he : j=859 := by omega
              subst j
              apply representative_graph_transport 859 (by decide)
              exact GroupedCase0859.no_ordered_weight_graph
        ·
          by_cases h862 : j<862
          ·
            by_cases h861 : j<861
            ·
              have he : j=860 := by omega
              subst j
              apply representative_graph_transport 860 (by decide)
              exact GroupedCase0860.no_ordered_weight_graph
            ·
              have he : j=861 := by omega
              subst j
              apply representative_graph_transport 861 (by decide)
              exact GroupedCase0861.no_ordered_weight_graph
          ·
            by_cases h863 : j<863
            ·
              have he : j=862 := by omega
              subst j
              apply representative_graph_transport 862 (by decide)
              exact GroupedCase0862.no_ordered_weight_graph
            ·
              have he : j=863 := by omega
              subst j
              apply representative_graph_transport 863 (by decide)
              exact GroupedCase0863.no_ordered_weight_graph
  ·
    by_cases h880 : j<880
    ·
      by_cases h872 : j<872
      ·
        by_cases h868 : j<868
        ·
          by_cases h866 : j<866
          ·
            by_cases h865 : j<865
            ·
              have he : j=864 := by omega
              subst j
              apply representative_graph_transport 864 (by decide)
              exact GroupedCase0864.no_ordered_weight_graph
            ·
              have he : j=865 := by omega
              subst j
              apply representative_graph_transport 865 (by decide)
              exact GroupedCase0865.no_ordered_weight_graph
          ·
            by_cases h867 : j<867
            ·
              have he : j=866 := by omega
              subst j
              apply representative_graph_transport 866 (by decide)
              exact GroupedCase0866.no_ordered_weight_graph
            ·
              have he : j=867 := by omega
              subst j
              apply representative_graph_transport 867 (by decide)
              exact GroupedCase0867.no_ordered_weight_graph
        ·
          by_cases h870 : j<870
          ·
            by_cases h869 : j<869
            ·
              have he : j=868 := by omega
              subst j
              apply representative_graph_transport 868 (by decide)
              exact GroupedCase0868.no_ordered_weight_graph
            ·
              have he : j=869 := by omega
              subst j
              apply representative_graph_transport 869 (by decide)
              exact GroupedCase0869.no_ordered_weight_graph
          ·
            by_cases h871 : j<871
            ·
              have he : j=870 := by omega
              subst j
              apply representative_graph_transport 870 (by decide)
              exact GroupedCase0870.no_ordered_weight_graph
            ·
              have he : j=871 := by omega
              subst j
              apply representative_graph_transport 871 (by decide)
              exact GroupedCase0871.no_ordered_weight_graph
      ·
        by_cases h876 : j<876
        ·
          by_cases h874 : j<874
          ·
            by_cases h873 : j<873
            ·
              have he : j=872 := by omega
              subst j
              apply representative_graph_transport 872 (by decide)
              exact GroupedCase0872.no_ordered_weight_graph
            ·
              have he : j=873 := by omega
              subst j
              apply representative_graph_transport 873 (by decide)
              exact GroupedCase0873.no_ordered_weight_graph
          ·
            by_cases h875 : j<875
            ·
              have he : j=874 := by omega
              subst j
              apply representative_graph_transport 874 (by decide)
              exact GroupedCase0874.no_ordered_weight_graph
            ·
              have he : j=875 := by omega
              subst j
              apply representative_graph_transport 875 (by decide)
              exact GroupedCase0875.no_ordered_weight_graph
        ·
          by_cases h878 : j<878
          ·
            by_cases h877 : j<877
            ·
              have he : j=876 := by omega
              subst j
              apply representative_graph_transport 876 (by decide)
              exact GroupedCase0876.no_ordered_weight_graph
            ·
              have he : j=877 := by omega
              subst j
              apply representative_graph_transport 877 (by decide)
              exact GroupedCase0877.no_ordered_weight_graph
          ·
            by_cases h879 : j<879
            ·
              have he : j=878 := by omega
              subst j
              apply representative_graph_transport 878 (by decide)
              exact GroupedCase0878.no_ordered_weight_graph
            ·
              have he : j=879 := by omega
              subst j
              apply representative_graph_transport 879 (by decide)
              exact GroupedCase0879.no_ordered_weight_graph
    ·
      by_cases h888 : j<888
      ·
        by_cases h884 : j<884
        ·
          by_cases h882 : j<882
          ·
            by_cases h881 : j<881
            ·
              have he : j=880 := by omega
              subst j
              apply representative_graph_transport 880 (by decide)
              exact GroupedCase0880.no_ordered_weight_graph
            ·
              have he : j=881 := by omega
              subst j
              apply representative_graph_transport 881 (by decide)
              exact GroupedCase0881.no_ordered_weight_graph
          ·
            by_cases h883 : j<883
            ·
              have he : j=882 := by omega
              subst j
              apply representative_graph_transport 882 (by decide)
              exact GroupedCase0882.no_ordered_weight_graph
            ·
              have he : j=883 := by omega
              subst j
              apply representative_graph_transport 883 (by decide)
              exact GroupedCase0883.no_ordered_weight_graph
        ·
          by_cases h886 : j<886
          ·
            by_cases h885 : j<885
            ·
              have he : j=884 := by omega
              subst j
              apply representative_graph_transport 884 (by decide)
              exact GroupedCase0884.no_ordered_weight_graph
            ·
              have he : j=885 := by omega
              subst j
              apply representative_graph_transport 885 (by decide)
              exact GroupedCase0885.no_ordered_weight_graph
          ·
            by_cases h887 : j<887
            ·
              have he : j=886 := by omega
              subst j
              apply representative_graph_transport 886 (by decide)
              exact GroupedCase0886.no_ordered_weight_graph
            ·
              have he : j=887 := by omega
              subst j
              apply representative_graph_transport 887 (by decide)
              exact GroupedCase0887.no_ordered_weight_graph
      ·
        by_cases h892 : j<892
        ·
          by_cases h890 : j<890
          ·
            by_cases h889 : j<889
            ·
              have he : j=888 := by omega
              subst j
              apply representative_graph_transport 888 (by decide)
              exact GroupedCase0888.no_ordered_weight_graph
            ·
              have he : j=889 := by omega
              subst j
              apply representative_graph_transport 889 (by decide)
              exact GroupedCase0889.no_ordered_weight_graph
          ·
            by_cases h891 : j<891
            ·
              have he : j=890 := by omega
              subst j
              apply representative_graph_transport 890 (by decide)
              exact GroupedCase0890.no_ordered_weight_graph
            ·
              have he : j=891 := by omega
              subst j
              apply representative_graph_transport 891 (by decide)
              exact GroupedCase0891.no_ordered_weight_graph
        ·
          by_cases h894 : j<894
          ·
            by_cases h893 : j<893
            ·
              have he : j=892 := by omega
              subst j
              apply representative_graph_transport 892 (by decide)
              exact GroupedCase0892.no_ordered_weight_graph
            ·
              have he : j=893 := by omega
              subst j
              apply representative_graph_transport 893 (by decide)
              exact GroupedCase0893.no_ordered_weight_graph
          ·
            by_cases h895 : j<895
            ·
              have he : j=894 := by omega
              subst j
              apply representative_graph_transport 894 (by decide)
              exact GroupedCase0894.no_ordered_weight_graph
            ·
              have he : j=895 := by omega
              subst j
              apply representative_graph_transport 895 (by decide)
              exact GroupedCase0895.no_ordered_weight_graph
#print axioms no_saved_graphs_group013
end TanukiP62.SavedGraphCaseDispatch
