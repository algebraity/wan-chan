import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows016
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group016 : SavedGraphsExcludedOn 1024 1088 := by
  intro j hlo hhi
  by_cases h1056 : j<1056
  ·
    by_cases h1040 : j<1040
    ·
      by_cases h1032 : j<1032
      ·
        by_cases h1028 : j<1028
        ·
          by_cases h1026 : j<1026
          ·
            by_cases h1025 : j<1025
            ·
              have he : j=1024 := by omega
              subst j
              apply representative_graph_transport 1024 (by decide)
              exact GroupedCase1024.no_ordered_weight_graph
            ·
              have he : j=1025 := by omega
              subst j
              apply representative_graph_transport 1025 (by decide)
              exact GroupedCase1025.no_ordered_weight_graph
          ·
            by_cases h1027 : j<1027
            ·
              have he : j=1026 := by omega
              subst j
              apply representative_graph_transport 1026 (by decide)
              exact GroupedCase1026.no_ordered_weight_graph
            ·
              have he : j=1027 := by omega
              subst j
              apply representative_graph_transport 1027 (by decide)
              exact GroupedCase1027.no_ordered_weight_graph
        ·
          by_cases h1030 : j<1030
          ·
            by_cases h1029 : j<1029
            ·
              have he : j=1028 := by omega
              subst j
              apply representative_graph_transport 1028 (by decide)
              exact GroupedCase1028.no_ordered_weight_graph
            ·
              have he : j=1029 := by omega
              subst j
              apply representative_graph_transport 1029 (by decide)
              exact GroupedCase1029.no_ordered_weight_graph
          ·
            by_cases h1031 : j<1031
            ·
              have he : j=1030 := by omega
              subst j
              apply representative_graph_transport 1030 (by decide)
              exact GroupedCase1030.no_ordered_weight_graph
            ·
              have he : j=1031 := by omega
              subst j
              apply representative_graph_transport 1031 (by decide)
              exact GroupedCase1031.no_ordered_weight_graph
      ·
        by_cases h1036 : j<1036
        ·
          by_cases h1034 : j<1034
          ·
            by_cases h1033 : j<1033
            ·
              have he : j=1032 := by omega
              subst j
              apply representative_graph_transport 1032 (by decide)
              exact GroupedCase1032.no_ordered_weight_graph
            ·
              have he : j=1033 := by omega
              subst j
              apply representative_graph_transport 1033 (by decide)
              exact GroupedCase1033.no_ordered_weight_graph
          ·
            by_cases h1035 : j<1035
            ·
              have he : j=1034 := by omega
              subst j
              apply representative_graph_transport 1034 (by decide)
              exact GroupedCase1034.no_ordered_weight_graph
            ·
              have he : j=1035 := by omega
              subst j
              apply representative_graph_transport 1035 (by decide)
              exact GroupedCase1035.no_ordered_weight_graph
        ·
          by_cases h1038 : j<1038
          ·
            by_cases h1037 : j<1037
            ·
              have he : j=1036 := by omega
              subst j
              apply representative_graph_transport 1036 (by decide)
              exact GroupedCase1036.no_ordered_weight_graph
            ·
              have he : j=1037 := by omega
              subst j
              apply representative_graph_transport 1037 (by decide)
              exact GroupedCase1037.no_ordered_weight_graph
          ·
            by_cases h1039 : j<1039
            ·
              have he : j=1038 := by omega
              subst j
              apply representative_graph_transport 1038 (by decide)
              exact GroupedCase1038.no_ordered_weight_graph
            ·
              have he : j=1039 := by omega
              subst j
              apply representative_graph_transport 1039 (by decide)
              exact GroupedCase1039.no_ordered_weight_graph
    ·
      by_cases h1048 : j<1048
      ·
        by_cases h1044 : j<1044
        ·
          by_cases h1042 : j<1042
          ·
            by_cases h1041 : j<1041
            ·
              have he : j=1040 := by omega
              subst j
              apply representative_graph_transport 1040 (by decide)
              exact GroupedCase1040.no_ordered_weight_graph
            ·
              have he : j=1041 := by omega
              subst j
              apply representative_graph_transport 1041 (by decide)
              exact GroupedCase1041.no_ordered_weight_graph
          ·
            by_cases h1043 : j<1043
            ·
              have he : j=1042 := by omega
              subst j
              apply representative_graph_transport 1042 (by decide)
              exact GroupedCase1042.no_ordered_weight_graph
            ·
              have he : j=1043 := by omega
              subst j
              apply representative_graph_transport 1043 (by decide)
              exact GroupedCase1043.no_ordered_weight_graph
        ·
          by_cases h1046 : j<1046
          ·
            by_cases h1045 : j<1045
            ·
              have he : j=1044 := by omega
              subst j
              apply representative_graph_transport 1044 (by decide)
              exact GroupedCase1044.no_ordered_weight_graph
            ·
              have he : j=1045 := by omega
              subst j
              apply representative_graph_transport 1045 (by decide)
              exact GroupedCase1045.no_ordered_weight_graph
          ·
            by_cases h1047 : j<1047
            ·
              have he : j=1046 := by omega
              subst j
              apply representative_graph_transport 1046 (by decide)
              exact GroupedCase1046.no_ordered_weight_graph
            ·
              have he : j=1047 := by omega
              subst j
              apply representative_graph_transport 1047 (by decide)
              exact GroupedCase1047.no_ordered_weight_graph
      ·
        by_cases h1052 : j<1052
        ·
          by_cases h1050 : j<1050
          ·
            by_cases h1049 : j<1049
            ·
              have he : j=1048 := by omega
              subst j
              apply representative_graph_transport 1048 (by decide)
              exact GroupedCase1048.no_ordered_weight_graph
            ·
              have he : j=1049 := by omega
              subst j
              apply representative_graph_transport 1049 (by decide)
              exact GroupedCase1049.no_ordered_weight_graph
          ·
            by_cases h1051 : j<1051
            ·
              have he : j=1050 := by omega
              subst j
              apply representative_graph_transport 1050 (by decide)
              exact GroupedCase1050.no_ordered_weight_graph
            ·
              have he : j=1051 := by omega
              subst j
              apply representative_graph_transport 1051 (by decide)
              exact GroupedCase1051.no_ordered_weight_graph
        ·
          by_cases h1054 : j<1054
          ·
            by_cases h1053 : j<1053
            ·
              have he : j=1052 := by omega
              subst j
              apply representative_graph_transport 1052 (by decide)
              exact GroupedCase1052.no_ordered_weight_graph
            ·
              have he : j=1053 := by omega
              subst j
              apply representative_graph_transport 1053 (by decide)
              exact GroupedCase1053.no_ordered_weight_graph
          ·
            by_cases h1055 : j<1055
            ·
              have he : j=1054 := by omega
              subst j
              apply representative_graph_transport 1054 (by decide)
              exact GroupedCase1054.no_ordered_weight_graph
            ·
              have he : j=1055 := by omega
              subst j
              apply representative_graph_transport 1055 (by decide)
              exact GroupedCase1055.no_ordered_weight_graph
  ·
    by_cases h1072 : j<1072
    ·
      by_cases h1064 : j<1064
      ·
        by_cases h1060 : j<1060
        ·
          by_cases h1058 : j<1058
          ·
            by_cases h1057 : j<1057
            ·
              have he : j=1056 := by omega
              subst j
              apply representative_graph_transport 1056 (by decide)
              exact GroupedCase1056.no_ordered_weight_graph
            ·
              have he : j=1057 := by omega
              subst j
              apply representative_graph_transport 1057 (by decide)
              exact GroupedCase1057.no_ordered_weight_graph
          ·
            by_cases h1059 : j<1059
            ·
              have he : j=1058 := by omega
              subst j
              apply representative_graph_transport 1058 (by decide)
              exact GroupedCase1058.no_ordered_weight_graph
            ·
              have he : j=1059 := by omega
              subst j
              apply representative_graph_transport 1059 (by decide)
              exact GroupedCase1059.no_ordered_weight_graph
        ·
          by_cases h1062 : j<1062
          ·
            by_cases h1061 : j<1061
            ·
              have he : j=1060 := by omega
              subst j
              apply representative_graph_transport 1060 (by decide)
              exact GroupedCase1060.no_ordered_weight_graph
            ·
              have he : j=1061 := by omega
              subst j
              apply representative_graph_transport 1061 (by decide)
              exact GroupedCase1061.no_ordered_weight_graph
          ·
            by_cases h1063 : j<1063
            ·
              have he : j=1062 := by omega
              subst j
              apply representative_graph_transport 1062 (by decide)
              exact GroupedCase1062.no_ordered_weight_graph
            ·
              have he : j=1063 := by omega
              subst j
              apply representative_graph_transport 1063 (by decide)
              exact GroupedCase1063.no_ordered_weight_graph
      ·
        by_cases h1068 : j<1068
        ·
          by_cases h1066 : j<1066
          ·
            by_cases h1065 : j<1065
            ·
              have he : j=1064 := by omega
              subst j
              apply representative_graph_transport 1064 (by decide)
              exact GroupedCase1064.no_ordered_weight_graph
            ·
              have he : j=1065 := by omega
              subst j
              apply representative_graph_transport 1065 (by decide)
              exact GroupedCase1065.no_ordered_weight_graph
          ·
            by_cases h1067 : j<1067
            ·
              have he : j=1066 := by omega
              subst j
              apply representative_graph_transport 1066 (by decide)
              exact GroupedCase1066.no_ordered_weight_graph
            ·
              have he : j=1067 := by omega
              subst j
              apply representative_graph_transport 1067 (by decide)
              exact GroupedCase1067.no_ordered_weight_graph
        ·
          by_cases h1070 : j<1070
          ·
            by_cases h1069 : j<1069
            ·
              have he : j=1068 := by omega
              subst j
              apply representative_graph_transport 1068 (by decide)
              exact GroupedCase1068.no_ordered_weight_graph
            ·
              have he : j=1069 := by omega
              subst j
              apply representative_graph_transport 1069 (by decide)
              exact GroupedCase1069.no_ordered_weight_graph
          ·
            by_cases h1071 : j<1071
            ·
              have he : j=1070 := by omega
              subst j
              apply representative_graph_transport 1070 (by decide)
              exact GroupedCase1070.no_ordered_weight_graph
            ·
              have he : j=1071 := by omega
              subst j
              apply representative_graph_transport 1071 (by decide)
              exact GroupedCase1071.no_ordered_weight_graph
    ·
      by_cases h1080 : j<1080
      ·
        by_cases h1076 : j<1076
        ·
          by_cases h1074 : j<1074
          ·
            by_cases h1073 : j<1073
            ·
              have he : j=1072 := by omega
              subst j
              apply representative_graph_transport 1072 (by decide)
              exact GroupedCase1072.no_ordered_weight_graph
            ·
              have he : j=1073 := by omega
              subst j
              apply representative_graph_transport 1073 (by decide)
              exact GroupedCase1073.no_ordered_weight_graph
          ·
            by_cases h1075 : j<1075
            ·
              have he : j=1074 := by omega
              subst j
              apply representative_graph_transport 1074 (by decide)
              exact GroupedCase1074.no_ordered_weight_graph
            ·
              have he : j=1075 := by omega
              subst j
              apply representative_graph_transport 1075 (by decide)
              exact GroupedCase1075.no_ordered_weight_graph
        ·
          by_cases h1078 : j<1078
          ·
            by_cases h1077 : j<1077
            ·
              have he : j=1076 := by omega
              subst j
              apply representative_graph_transport 1076 (by decide)
              exact GroupedCase1076.no_ordered_weight_graph
            ·
              have he : j=1077 := by omega
              subst j
              apply representative_graph_transport 1077 (by decide)
              exact GroupedCase1077.no_ordered_weight_graph
          ·
            by_cases h1079 : j<1079
            ·
              have he : j=1078 := by omega
              subst j
              apply representative_graph_transport 1078 (by decide)
              exact GroupedCase1078.no_ordered_weight_graph
            ·
              have he : j=1079 := by omega
              subst j
              apply representative_graph_transport 1079 (by decide)
              exact GroupedCase1079.no_ordered_weight_graph
      ·
        by_cases h1084 : j<1084
        ·
          by_cases h1082 : j<1082
          ·
            by_cases h1081 : j<1081
            ·
              have he : j=1080 := by omega
              subst j
              apply representative_graph_transport 1080 (by decide)
              exact GroupedCase1080.no_ordered_weight_graph
            ·
              have he : j=1081 := by omega
              subst j
              apply representative_graph_transport 1081 (by decide)
              exact GroupedCase1081.no_ordered_weight_graph
          ·
            by_cases h1083 : j<1083
            ·
              have he : j=1082 := by omega
              subst j
              apply representative_graph_transport 1082 (by decide)
              exact GroupedCase1082.no_ordered_weight_graph
            ·
              have he : j=1083 := by omega
              subst j
              apply representative_graph_transport 1083 (by decide)
              exact GroupedCase1083.no_ordered_weight_graph
        ·
          by_cases h1086 : j<1086
          ·
            by_cases h1085 : j<1085
            ·
              have he : j=1084 := by omega
              subst j
              apply representative_graph_transport 1084 (by decide)
              exact GroupedCase1084.no_ordered_weight_graph
            ·
              have he : j=1085 := by omega
              subst j
              apply representative_graph_transport 1085 (by decide)
              exact GroupedCase1085.no_ordered_weight_graph
          ·
            by_cases h1087 : j<1087
            ·
              have he : j=1086 := by omega
              subst j
              apply representative_graph_transport 1086 (by decide)
              exact GroupedCase1086.no_ordered_weight_graph
            ·
              have he : j=1087 := by omega
              subst j
              apply representative_graph_transport 1087 (by decide)
              exact GroupedCase1087.no_ordered_weight_graph
#print axioms no_saved_graphs_group016
end TanukiP62.SavedGraphCaseDispatch
