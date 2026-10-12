import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows014
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group014 : SavedGraphsExcludedOn 896 960 := by
  intro j hlo hhi
  by_cases h928 : j<928
  ·
    by_cases h912 : j<912
    ·
      by_cases h904 : j<904
      ·
        by_cases h900 : j<900
        ·
          by_cases h898 : j<898
          ·
            by_cases h897 : j<897
            ·
              have he : j=896 := by omega
              subst j
              apply representative_graph_transport 896 (by decide)
              exact GroupedCase0896.no_ordered_weight_graph
            ·
              have he : j=897 := by omega
              subst j
              apply representative_graph_transport 897 (by decide)
              exact GroupedCase0897.no_ordered_weight_graph
          ·
            by_cases h899 : j<899
            ·
              have he : j=898 := by omega
              subst j
              apply representative_graph_transport 898 (by decide)
              exact GroupedCase0898.no_ordered_weight_graph
            ·
              have he : j=899 := by omega
              subst j
              apply representative_graph_transport 899 (by decide)
              exact GroupedCase0899.no_ordered_weight_graph
        ·
          by_cases h902 : j<902
          ·
            by_cases h901 : j<901
            ·
              have he : j=900 := by omega
              subst j
              apply representative_graph_transport 900 (by decide)
              exact GroupedCase0900.no_ordered_weight_graph
            ·
              have he : j=901 := by omega
              subst j
              apply representative_graph_transport 901 (by decide)
              exact GroupedCase0901.no_ordered_weight_graph
          ·
            by_cases h903 : j<903
            ·
              have he : j=902 := by omega
              subst j
              apply representative_graph_transport 902 (by decide)
              exact GroupedCase0902.no_ordered_weight_graph
            ·
              have he : j=903 := by omega
              subst j
              apply representative_graph_transport 903 (by decide)
              exact GroupedCase0903.no_ordered_weight_graph
      ·
        by_cases h908 : j<908
        ·
          by_cases h906 : j<906
          ·
            by_cases h905 : j<905
            ·
              have he : j=904 := by omega
              subst j
              apply representative_graph_transport 904 (by decide)
              exact GroupedCase0904.no_ordered_weight_graph
            ·
              have he : j=905 := by omega
              subst j
              apply representative_graph_transport 905 (by decide)
              exact GroupedCase0905.no_ordered_weight_graph
          ·
            by_cases h907 : j<907
            ·
              have he : j=906 := by omega
              subst j
              apply representative_graph_transport 906 (by decide)
              exact GroupedCase0906.no_ordered_weight_graph
            ·
              have he : j=907 := by omega
              subst j
              apply representative_graph_transport 907 (by decide)
              exact GroupedCase0907.no_ordered_weight_graph
        ·
          by_cases h910 : j<910
          ·
            by_cases h909 : j<909
            ·
              have he : j=908 := by omega
              subst j
              apply representative_graph_transport 908 (by decide)
              exact GroupedCase0908.no_ordered_weight_graph
            ·
              have he : j=909 := by omega
              subst j
              apply representative_graph_transport 909 (by decide)
              exact GroupedCase0909.no_ordered_weight_graph
          ·
            by_cases h911 : j<911
            ·
              have he : j=910 := by omega
              subst j
              apply representative_graph_transport 910 (by decide)
              exact GroupedCase0910.no_ordered_weight_graph
            ·
              have he : j=911 := by omega
              subst j
              apply representative_graph_transport 911 (by decide)
              exact GroupedCase0911.no_ordered_weight_graph
    ·
      by_cases h920 : j<920
      ·
        by_cases h916 : j<916
        ·
          by_cases h914 : j<914
          ·
            by_cases h913 : j<913
            ·
              have he : j=912 := by omega
              subst j
              apply representative_graph_transport 912 (by decide)
              exact GroupedCase0912.no_ordered_weight_graph
            ·
              have he : j=913 := by omega
              subst j
              apply representative_graph_transport 913 (by decide)
              exact GroupedCase0913.no_ordered_weight_graph
          ·
            by_cases h915 : j<915
            ·
              have he : j=914 := by omega
              subst j
              apply representative_graph_transport 914 (by decide)
              exact GroupedCase0914.no_ordered_weight_graph
            ·
              have he : j=915 := by omega
              subst j
              apply representative_graph_transport 915 (by decide)
              exact GroupedCase0915.no_ordered_weight_graph
        ·
          by_cases h918 : j<918
          ·
            by_cases h917 : j<917
            ·
              have he : j=916 := by omega
              subst j
              apply representative_graph_transport 916 (by decide)
              exact GroupedCase0916.no_ordered_weight_graph
            ·
              have he : j=917 := by omega
              subst j
              apply representative_graph_transport 917 (by decide)
              exact GroupedCase0917.no_ordered_weight_graph
          ·
            by_cases h919 : j<919
            ·
              have he : j=918 := by omega
              subst j
              apply representative_graph_transport 918 (by decide)
              exact GroupedCase0918.no_ordered_weight_graph
            ·
              have he : j=919 := by omega
              subst j
              apply representative_graph_transport 919 (by decide)
              exact GroupedCase0919.no_ordered_weight_graph
      ·
        by_cases h924 : j<924
        ·
          by_cases h922 : j<922
          ·
            by_cases h921 : j<921
            ·
              have he : j=920 := by omega
              subst j
              apply representative_graph_transport 920 (by decide)
              exact GroupedCase0920.no_ordered_weight_graph
            ·
              have he : j=921 := by omega
              subst j
              apply representative_graph_transport 921 (by decide)
              exact GroupedCase0921.no_ordered_weight_graph
          ·
            by_cases h923 : j<923
            ·
              have he : j=922 := by omega
              subst j
              apply representative_graph_transport 922 (by decide)
              exact GroupedCase0922.no_ordered_weight_graph
            ·
              have he : j=923 := by omega
              subst j
              apply representative_graph_transport 923 (by decide)
              exact GroupedCase0923.no_ordered_weight_graph
        ·
          by_cases h926 : j<926
          ·
            by_cases h925 : j<925
            ·
              have he : j=924 := by omega
              subst j
              apply representative_graph_transport 924 (by decide)
              exact GroupedCase0924.no_ordered_weight_graph
            ·
              have he : j=925 := by omega
              subst j
              apply representative_graph_transport 925 (by decide)
              exact GroupedCase0925.no_ordered_weight_graph
          ·
            by_cases h927 : j<927
            ·
              have he : j=926 := by omega
              subst j
              apply representative_graph_transport 926 (by decide)
              exact GroupedCase0926.no_ordered_weight_graph
            ·
              have he : j=927 := by omega
              subst j
              apply representative_graph_transport 927 (by decide)
              exact GroupedCase0927.no_ordered_weight_graph
  ·
    by_cases h944 : j<944
    ·
      by_cases h936 : j<936
      ·
        by_cases h932 : j<932
        ·
          by_cases h930 : j<930
          ·
            by_cases h929 : j<929
            ·
              have he : j=928 := by omega
              subst j
              apply representative_graph_transport 928 (by decide)
              exact GroupedCase0928.no_ordered_weight_graph
            ·
              have he : j=929 := by omega
              subst j
              apply representative_graph_transport 929 (by decide)
              exact GroupedCase0929.no_ordered_weight_graph
          ·
            by_cases h931 : j<931
            ·
              have he : j=930 := by omega
              subst j
              apply representative_graph_transport 930 (by decide)
              exact GroupedCase0930.no_ordered_weight_graph
            ·
              have he : j=931 := by omega
              subst j
              apply representative_graph_transport 931 (by decide)
              exact GroupedCase0931.no_ordered_weight_graph
        ·
          by_cases h934 : j<934
          ·
            by_cases h933 : j<933
            ·
              have he : j=932 := by omega
              subst j
              apply representative_graph_transport 932 (by decide)
              exact GroupedCase0932.no_ordered_weight_graph
            ·
              have he : j=933 := by omega
              subst j
              apply representative_graph_transport 933 (by decide)
              exact GroupedCase0933.no_ordered_weight_graph
          ·
            by_cases h935 : j<935
            ·
              have he : j=934 := by omega
              subst j
              apply representative_graph_transport 934 (by decide)
              exact GroupedCase0934.no_ordered_weight_graph
            ·
              have he : j=935 := by omega
              subst j
              apply representative_graph_transport 935 (by decide)
              exact GroupedCase0935.no_ordered_weight_graph
      ·
        by_cases h940 : j<940
        ·
          by_cases h938 : j<938
          ·
            by_cases h937 : j<937
            ·
              have he : j=936 := by omega
              subst j
              apply representative_graph_transport 936 (by decide)
              exact GroupedCase0936.no_ordered_weight_graph
            ·
              have he : j=937 := by omega
              subst j
              apply representative_graph_transport 937 (by decide)
              exact GroupedCase0937.no_ordered_weight_graph
          ·
            by_cases h939 : j<939
            ·
              have he : j=938 := by omega
              subst j
              apply representative_graph_transport 938 (by decide)
              exact GroupedCase0938.no_ordered_weight_graph
            ·
              have he : j=939 := by omega
              subst j
              apply representative_graph_transport 939 (by decide)
              exact GroupedCase0939.no_ordered_weight_graph
        ·
          by_cases h942 : j<942
          ·
            by_cases h941 : j<941
            ·
              have he : j=940 := by omega
              subst j
              apply representative_graph_transport 940 (by decide)
              exact GroupedCase0940.no_ordered_weight_graph
            ·
              have he : j=941 := by omega
              subst j
              apply representative_graph_transport 941 (by decide)
              exact GroupedCase0941.no_ordered_weight_graph
          ·
            by_cases h943 : j<943
            ·
              have he : j=942 := by omega
              subst j
              apply representative_graph_transport 942 (by decide)
              exact GroupedCase0942.no_ordered_weight_graph
            ·
              have he : j=943 := by omega
              subst j
              apply representative_graph_transport 943 (by decide)
              exact GroupedCase0943.no_ordered_weight_graph
    ·
      by_cases h952 : j<952
      ·
        by_cases h948 : j<948
        ·
          by_cases h946 : j<946
          ·
            by_cases h945 : j<945
            ·
              have he : j=944 := by omega
              subst j
              apply representative_graph_transport 944 (by decide)
              exact GroupedCase0944.no_ordered_weight_graph
            ·
              have he : j=945 := by omega
              subst j
              apply representative_graph_transport 945 (by decide)
              exact GroupedCase0945.no_ordered_weight_graph
          ·
            by_cases h947 : j<947
            ·
              have he : j=946 := by omega
              subst j
              apply representative_graph_transport 946 (by decide)
              exact GroupedCase0946.no_ordered_weight_graph
            ·
              have he : j=947 := by omega
              subst j
              apply representative_graph_transport 947 (by decide)
              exact GroupedCase0947.no_ordered_weight_graph
        ·
          by_cases h950 : j<950
          ·
            by_cases h949 : j<949
            ·
              have he : j=948 := by omega
              subst j
              apply representative_graph_transport 948 (by decide)
              exact GroupedCase0948.no_ordered_weight_graph
            ·
              have he : j=949 := by omega
              subst j
              apply representative_graph_transport 949 (by decide)
              exact GroupedCase0949.no_ordered_weight_graph
          ·
            by_cases h951 : j<951
            ·
              have he : j=950 := by omega
              subst j
              apply representative_graph_transport 950 (by decide)
              exact GroupedCase0950.no_ordered_weight_graph
            ·
              have he : j=951 := by omega
              subst j
              apply representative_graph_transport 951 (by decide)
              exact GroupedCase0951.no_ordered_weight_graph
      ·
        by_cases h956 : j<956
        ·
          by_cases h954 : j<954
          ·
            by_cases h953 : j<953
            ·
              have he : j=952 := by omega
              subst j
              apply representative_graph_transport 952 (by decide)
              exact GroupedCase0952.no_ordered_weight_graph
            ·
              have he : j=953 := by omega
              subst j
              apply representative_graph_transport 953 (by decide)
              exact GroupedCase0953.no_ordered_weight_graph
          ·
            by_cases h955 : j<955
            ·
              have he : j=954 := by omega
              subst j
              apply representative_graph_transport 954 (by decide)
              exact GroupedCase0954.no_ordered_weight_graph
            ·
              have he : j=955 := by omega
              subst j
              apply representative_graph_transport 955 (by decide)
              exact GroupedCase0955.no_ordered_weight_graph
        ·
          by_cases h958 : j<958
          ·
            by_cases h957 : j<957
            ·
              have he : j=956 := by omega
              subst j
              apply representative_graph_transport 956 (by decide)
              exact GroupedCase0956.no_ordered_weight_graph
            ·
              have he : j=957 := by omega
              subst j
              apply representative_graph_transport 957 (by decide)
              exact GroupedCase0957.no_ordered_weight_graph
          ·
            by_cases h959 : j<959
            ·
              have he : j=958 := by omega
              subst j
              apply representative_graph_transport 958 (by decide)
              exact GroupedCase0958.no_ordered_weight_graph
            ·
              have he : j=959 := by omega
              subst j
              apply representative_graph_transport 959 (by decide)
              exact GroupedCase0959.no_ordered_weight_graph
#print axioms no_saved_graphs_group014
end TanukiP62.SavedGraphCaseDispatch
