import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows015
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group015 : SavedGraphsExcludedOn 960 1024 := by
  intro j hlo hhi
  by_cases h992 : j<992
  ·
    by_cases h976 : j<976
    ·
      by_cases h968 : j<968
      ·
        by_cases h964 : j<964
        ·
          by_cases h962 : j<962
          ·
            by_cases h961 : j<961
            ·
              have he : j=960 := by omega
              subst j
              apply representative_graph_transport 960 (by decide)
              exact GroupedCase0960.no_ordered_weight_graph
            ·
              have he : j=961 := by omega
              subst j
              apply representative_graph_transport 961 (by decide)
              exact GroupedCase0961.no_ordered_weight_graph
          ·
            by_cases h963 : j<963
            ·
              have he : j=962 := by omega
              subst j
              apply representative_graph_transport 962 (by decide)
              exact GroupedCase0962.no_ordered_weight_graph
            ·
              have he : j=963 := by omega
              subst j
              apply representative_graph_transport 963 (by decide)
              exact GroupedCase0963.no_ordered_weight_graph
        ·
          by_cases h966 : j<966
          ·
            by_cases h965 : j<965
            ·
              have he : j=964 := by omega
              subst j
              apply representative_graph_transport 964 (by decide)
              exact GroupedCase0964.no_ordered_weight_graph
            ·
              have he : j=965 := by omega
              subst j
              apply representative_graph_transport 965 (by decide)
              exact GroupedCase0965.no_ordered_weight_graph
          ·
            by_cases h967 : j<967
            ·
              have he : j=966 := by omega
              subst j
              apply representative_graph_transport 966 (by decide)
              exact GroupedCase0966.no_ordered_weight_graph
            ·
              have he : j=967 := by omega
              subst j
              apply representative_graph_transport 967 (by decide)
              exact GroupedCase0967.no_ordered_weight_graph
      ·
        by_cases h972 : j<972
        ·
          by_cases h970 : j<970
          ·
            by_cases h969 : j<969
            ·
              have he : j=968 := by omega
              subst j
              apply representative_graph_transport 968 (by decide)
              exact GroupedCase0968.no_ordered_weight_graph
            ·
              have he : j=969 := by omega
              subst j
              apply representative_graph_transport 969 (by decide)
              exact GroupedCase0969.no_ordered_weight_graph
          ·
            by_cases h971 : j<971
            ·
              have he : j=970 := by omega
              subst j
              apply representative_graph_transport 970 (by decide)
              exact GroupedCase0970.no_ordered_weight_graph
            ·
              have he : j=971 := by omega
              subst j
              apply representative_graph_transport 971 (by decide)
              exact GroupedCase0971.no_ordered_weight_graph
        ·
          by_cases h974 : j<974
          ·
            by_cases h973 : j<973
            ·
              have he : j=972 := by omega
              subst j
              apply representative_graph_transport 972 (by decide)
              exact GroupedCase0972.no_ordered_weight_graph
            ·
              have he : j=973 := by omega
              subst j
              apply representative_graph_transport 973 (by decide)
              exact GroupedCase0973.no_ordered_weight_graph
          ·
            by_cases h975 : j<975
            ·
              have he : j=974 := by omega
              subst j
              apply representative_graph_transport 974 (by decide)
              exact GroupedCase0974.no_ordered_weight_graph
            ·
              have he : j=975 := by omega
              subst j
              apply representative_graph_transport 975 (by decide)
              exact GroupedCase0975.no_ordered_weight_graph
    ·
      by_cases h984 : j<984
      ·
        by_cases h980 : j<980
        ·
          by_cases h978 : j<978
          ·
            by_cases h977 : j<977
            ·
              have he : j=976 := by omega
              subst j
              apply representative_graph_transport 976 (by decide)
              exact GroupedCase0976.no_ordered_weight_graph
            ·
              have he : j=977 := by omega
              subst j
              apply representative_graph_transport 977 (by decide)
              exact GroupedCase0977.no_ordered_weight_graph
          ·
            by_cases h979 : j<979
            ·
              have he : j=978 := by omega
              subst j
              apply representative_graph_transport 978 (by decide)
              exact GroupedCase0978.no_ordered_weight_graph
            ·
              have he : j=979 := by omega
              subst j
              apply representative_graph_transport 979 (by decide)
              exact GroupedCase0979.no_ordered_weight_graph
        ·
          by_cases h982 : j<982
          ·
            by_cases h981 : j<981
            ·
              have he : j=980 := by omega
              subst j
              apply representative_graph_transport 980 (by decide)
              exact GroupedCase0980.no_ordered_weight_graph
            ·
              have he : j=981 := by omega
              subst j
              apply representative_graph_transport 981 (by decide)
              exact GroupedCase0981.no_ordered_weight_graph
          ·
            by_cases h983 : j<983
            ·
              have he : j=982 := by omega
              subst j
              apply representative_graph_transport 982 (by decide)
              exact GroupedCase0982.no_ordered_weight_graph
            ·
              have he : j=983 := by omega
              subst j
              apply representative_graph_transport 983 (by decide)
              exact GroupedCase0983.no_ordered_weight_graph
      ·
        by_cases h988 : j<988
        ·
          by_cases h986 : j<986
          ·
            by_cases h985 : j<985
            ·
              have he : j=984 := by omega
              subst j
              apply representative_graph_transport 984 (by decide)
              exact GroupedCase0984.no_ordered_weight_graph
            ·
              have he : j=985 := by omega
              subst j
              apply representative_graph_transport 985 (by decide)
              exact GroupedCase0985.no_ordered_weight_graph
          ·
            by_cases h987 : j<987
            ·
              have he : j=986 := by omega
              subst j
              apply representative_graph_transport 986 (by decide)
              exact GroupedCase0986.no_ordered_weight_graph
            ·
              have he : j=987 := by omega
              subst j
              apply representative_graph_transport 987 (by decide)
              exact GroupedCase0987.no_ordered_weight_graph
        ·
          by_cases h990 : j<990
          ·
            by_cases h989 : j<989
            ·
              have he : j=988 := by omega
              subst j
              apply representative_graph_transport 988 (by decide)
              exact GroupedCase0988.no_ordered_weight_graph
            ·
              have he : j=989 := by omega
              subst j
              apply representative_graph_transport 989 (by decide)
              exact GroupedCase0989.no_ordered_weight_graph
          ·
            by_cases h991 : j<991
            ·
              have he : j=990 := by omega
              subst j
              apply representative_graph_transport 990 (by decide)
              exact GroupedCase0990.no_ordered_weight_graph
            ·
              have he : j=991 := by omega
              subst j
              apply representative_graph_transport 991 (by decide)
              exact GroupedCase0991.no_ordered_weight_graph
  ·
    by_cases h1008 : j<1008
    ·
      by_cases h1000 : j<1000
      ·
        by_cases h996 : j<996
        ·
          by_cases h994 : j<994
          ·
            by_cases h993 : j<993
            ·
              have he : j=992 := by omega
              subst j
              apply representative_graph_transport 992 (by decide)
              exact GroupedCase0992.no_ordered_weight_graph
            ·
              have he : j=993 := by omega
              subst j
              apply representative_graph_transport 993 (by decide)
              exact GroupedCase0993.no_ordered_weight_graph
          ·
            by_cases h995 : j<995
            ·
              have he : j=994 := by omega
              subst j
              apply representative_graph_transport 994 (by decide)
              exact GroupedCase0994.no_ordered_weight_graph
            ·
              have he : j=995 := by omega
              subst j
              apply representative_graph_transport 995 (by decide)
              exact GroupedCase0995.no_ordered_weight_graph
        ·
          by_cases h998 : j<998
          ·
            by_cases h997 : j<997
            ·
              have he : j=996 := by omega
              subst j
              apply representative_graph_transport 996 (by decide)
              exact GroupedCase0996.no_ordered_weight_graph
            ·
              have he : j=997 := by omega
              subst j
              apply representative_graph_transport 997 (by decide)
              exact GroupedCase0997.no_ordered_weight_graph
          ·
            by_cases h999 : j<999
            ·
              have he : j=998 := by omega
              subst j
              apply representative_graph_transport 998 (by decide)
              exact GroupedCase0998.no_ordered_weight_graph
            ·
              have he : j=999 := by omega
              subst j
              apply representative_graph_transport 999 (by decide)
              exact GroupedCase0999.no_ordered_weight_graph
      ·
        by_cases h1004 : j<1004
        ·
          by_cases h1002 : j<1002
          ·
            by_cases h1001 : j<1001
            ·
              have he : j=1000 := by omega
              subst j
              apply representative_graph_transport 1000 (by decide)
              exact GroupedCase1000.no_ordered_weight_graph
            ·
              have he : j=1001 := by omega
              subst j
              apply representative_graph_transport 1001 (by decide)
              exact GroupedCase1001.no_ordered_weight_graph
          ·
            by_cases h1003 : j<1003
            ·
              have he : j=1002 := by omega
              subst j
              apply representative_graph_transport 1002 (by decide)
              exact GroupedCase1002.no_ordered_weight_graph
            ·
              have he : j=1003 := by omega
              subst j
              apply representative_graph_transport 1003 (by decide)
              exact GroupedCase1003.no_ordered_weight_graph
        ·
          by_cases h1006 : j<1006
          ·
            by_cases h1005 : j<1005
            ·
              have he : j=1004 := by omega
              subst j
              apply representative_graph_transport 1004 (by decide)
              exact GroupedCase1004.no_ordered_weight_graph
            ·
              have he : j=1005 := by omega
              subst j
              apply representative_graph_transport 1005 (by decide)
              exact GroupedCase1005.no_ordered_weight_graph
          ·
            by_cases h1007 : j<1007
            ·
              have he : j=1006 := by omega
              subst j
              apply representative_graph_transport 1006 (by decide)
              exact GroupedCase1006.no_ordered_weight_graph
            ·
              have he : j=1007 := by omega
              subst j
              apply representative_graph_transport 1007 (by decide)
              exact GroupedCase1007.no_ordered_weight_graph
    ·
      by_cases h1016 : j<1016
      ·
        by_cases h1012 : j<1012
        ·
          by_cases h1010 : j<1010
          ·
            by_cases h1009 : j<1009
            ·
              have he : j=1008 := by omega
              subst j
              apply representative_graph_transport 1008 (by decide)
              exact GroupedCase1008.no_ordered_weight_graph
            ·
              have he : j=1009 := by omega
              subst j
              apply representative_graph_transport 1009 (by decide)
              exact GroupedCase1009.no_ordered_weight_graph
          ·
            by_cases h1011 : j<1011
            ·
              have he : j=1010 := by omega
              subst j
              apply representative_graph_transport 1010 (by decide)
              exact GroupedCase1010.no_ordered_weight_graph
            ·
              have he : j=1011 := by omega
              subst j
              apply representative_graph_transport 1011 (by decide)
              exact GroupedCase1011.no_ordered_weight_graph
        ·
          by_cases h1014 : j<1014
          ·
            by_cases h1013 : j<1013
            ·
              have he : j=1012 := by omega
              subst j
              apply representative_graph_transport 1012 (by decide)
              exact GroupedCase1012.no_ordered_weight_graph
            ·
              have he : j=1013 := by omega
              subst j
              apply representative_graph_transport 1013 (by decide)
              exact GroupedCase1013.no_ordered_weight_graph
          ·
            by_cases h1015 : j<1015
            ·
              have he : j=1014 := by omega
              subst j
              apply representative_graph_transport 1014 (by decide)
              exact GroupedCase1014.no_ordered_weight_graph
            ·
              have he : j=1015 := by omega
              subst j
              apply representative_graph_transport 1015 (by decide)
              exact GroupedCase1015.no_ordered_weight_graph
      ·
        by_cases h1020 : j<1020
        ·
          by_cases h1018 : j<1018
          ·
            by_cases h1017 : j<1017
            ·
              have he : j=1016 := by omega
              subst j
              apply representative_graph_transport 1016 (by decide)
              exact GroupedCase1016.no_ordered_weight_graph
            ·
              have he : j=1017 := by omega
              subst j
              apply representative_graph_transport 1017 (by decide)
              exact GroupedCase1017.no_ordered_weight_graph
          ·
            by_cases h1019 : j<1019
            ·
              have he : j=1018 := by omega
              subst j
              apply representative_graph_transport 1018 (by decide)
              exact GroupedCase1018.no_ordered_weight_graph
            ·
              have he : j=1019 := by omega
              subst j
              apply representative_graph_transport 1019 (by decide)
              exact GroupedCase1019.no_ordered_weight_graph
        ·
          by_cases h1022 : j<1022
          ·
            by_cases h1021 : j<1021
            ·
              have he : j=1020 := by omega
              subst j
              apply representative_graph_transport 1020 (by decide)
              exact GroupedCase1020.no_ordered_weight_graph
            ·
              have he : j=1021 := by omega
              subst j
              apply representative_graph_transport 1021 (by decide)
              exact GroupedCase1021.no_ordered_weight_graph
          ·
            by_cases h1023 : j<1023
            ·
              have he : j=1022 := by omega
              subst j
              apply representative_graph_transport 1022 (by decide)
              exact GroupedCase1022.no_ordered_weight_graph
            ·
              have he : j=1023 := by omega
              subst j
              apply representative_graph_transport 1023 (by decide)
              exact GroupedCase1023.no_ordered_weight_graph
#print axioms no_saved_graphs_group015
end TanukiP62.SavedGraphCaseDispatch
