import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part000
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part001
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part002
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part003
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part004
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part005
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part006
import P_6_2.output_graph_branch_cover_verification.LargeGroup031Part007
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group031 : SavedGraphsExcludedOn 1984 2048 := by
  intro j hlo hhi
  by_cases h2016 : j<2016
  ·
    by_cases h2000 : j<2000
    ·
      by_cases h1992 : j<1992
      ·
        by_cases h1988 : j<1988
        ·
          by_cases h1986 : j<1986
          ·
            by_cases h1985 : j<1985
            ·
              have he : j=1984 := by omega
              subst j
              apply representative_graph_transport 1984 (by decide)
              exact SplitCase1984.no_ordered_weight_graph
            ·
              have he : j=1985 := by omega
              subst j
              apply representative_graph_transport 1985 (by decide)
              exact SplitCase1985.no_ordered_weight_graph
          ·
            by_cases h1987 : j<1987
            ·
              have he : j=1986 := by omega
              subst j
              apply representative_graph_transport 1986 (by decide)
              exact SplitCase1986.no_ordered_weight_graph
            ·
              have he : j=1987 := by omega
              subst j
              apply representative_graph_transport 1987 (by decide)
              exact SplitCase1987.no_ordered_weight_graph
        ·
          by_cases h1990 : j<1990
          ·
            by_cases h1989 : j<1989
            ·
              have he : j=1988 := by omega
              subst j
              apply representative_graph_transport 1988 (by decide)
              exact SplitCase1988.no_ordered_weight_graph
            ·
              have he : j=1989 := by omega
              subst j
              apply representative_graph_transport 1989 (by decide)
              exact SplitCase1989.no_ordered_weight_graph
          ·
            by_cases h1991 : j<1991
            ·
              have he : j=1990 := by omega
              subst j
              apply representative_graph_transport 1990 (by decide)
              exact SplitCase1990.no_ordered_weight_graph
            ·
              have he : j=1991 := by omega
              subst j
              apply representative_graph_transport 1991 (by decide)
              exact SplitCase1991.no_ordered_weight_graph
      ·
        by_cases h1996 : j<1996
        ·
          by_cases h1994 : j<1994
          ·
            by_cases h1993 : j<1993
            ·
              have he : j=1992 := by omega
              subst j
              apply representative_graph_transport 1992 (by decide)
              exact SplitCase1992.no_ordered_weight_graph
            ·
              have he : j=1993 := by omega
              subst j
              apply representative_graph_transport 1993 (by decide)
              exact SplitCase1993.no_ordered_weight_graph
          ·
            by_cases h1995 : j<1995
            ·
              have he : j=1994 := by omega
              subst j
              apply representative_graph_transport 1994 (by decide)
              exact SplitCase1994.no_ordered_weight_graph
            ·
              have he : j=1995 := by omega
              subst j
              apply representative_graph_transport 1995 (by decide)
              exact SplitCase1995.no_ordered_weight_graph
        ·
          by_cases h1998 : j<1998
          ·
            by_cases h1997 : j<1997
            ·
              have he : j=1996 := by omega
              subst j
              apply representative_graph_transport 1996 (by decide)
              exact SplitCase1996.no_ordered_weight_graph
            ·
              have he : j=1997 := by omega
              subst j
              apply representative_graph_transport 1997 (by decide)
              exact SplitCase1997.no_ordered_weight_graph
          ·
            by_cases h1999 : j<1999
            ·
              have he : j=1998 := by omega
              subst j
              apply representative_graph_transport 1998 (by decide)
              exact SplitCase1998.no_ordered_weight_graph
            ·
              have he : j=1999 := by omega
              subst j
              apply representative_graph_transport 1999 (by decide)
              exact SplitCase1999.no_ordered_weight_graph
    ·
      by_cases h2008 : j<2008
      ·
        by_cases h2004 : j<2004
        ·
          by_cases h2002 : j<2002
          ·
            by_cases h2001 : j<2001
            ·
              have he : j=2000 := by omega
              subst j
              apply representative_graph_transport 2000 (by decide)
              exact SplitCase2000.no_ordered_weight_graph
            ·
              have he : j=2001 := by omega
              subst j
              apply representative_graph_transport 2001 (by decide)
              exact SplitCase2001.no_ordered_weight_graph
          ·
            by_cases h2003 : j<2003
            ·
              have he : j=2002 := by omega
              subst j
              apply representative_graph_transport 2002 (by decide)
              exact SplitCase2002.no_ordered_weight_graph
            ·
              have he : j=2003 := by omega
              subst j
              apply representative_graph_transport 2003 (by decide)
              exact SplitCase2003.no_ordered_weight_graph
        ·
          by_cases h2006 : j<2006
          ·
            by_cases h2005 : j<2005
            ·
              have he : j=2004 := by omega
              subst j
              apply representative_graph_transport 2004 (by decide)
              exact SplitCase2004.no_ordered_weight_graph
            ·
              have he : j=2005 := by omega
              subst j
              apply representative_graph_transport 2005 (by decide)
              exact SplitCase2005.no_ordered_weight_graph
          ·
            by_cases h2007 : j<2007
            ·
              have he : j=2006 := by omega
              subst j
              apply representative_graph_transport 2006 (by decide)
              exact SplitCase2006.no_ordered_weight_graph
            ·
              have he : j=2007 := by omega
              subst j
              apply representative_graph_transport 2007 (by decide)
              exact SplitCase2007.no_ordered_weight_graph
      ·
        by_cases h2012 : j<2012
        ·
          by_cases h2010 : j<2010
          ·
            by_cases h2009 : j<2009
            ·
              have he : j=2008 := by omega
              subst j
              apply representative_graph_transport 2008 (by decide)
              exact SplitCase2008.no_ordered_weight_graph
            ·
              have he : j=2009 := by omega
              subst j
              apply representative_graph_transport 2009 (by decide)
              exact SplitCase2009.no_ordered_weight_graph
          ·
            by_cases h2011 : j<2011
            ·
              have he : j=2010 := by omega
              subst j
              apply representative_graph_transport 2010 (by decide)
              exact SplitCase2010.no_ordered_weight_graph
            ·
              have he : j=2011 := by omega
              subst j
              apply representative_graph_transport 2011 (by decide)
              exact SplitCase2011.no_ordered_weight_graph
        ·
          by_cases h2014 : j<2014
          ·
            by_cases h2013 : j<2013
            ·
              have he : j=2012 := by omega
              subst j
              apply representative_graph_transport 2012 (by decide)
              exact SplitCase2012.no_ordered_weight_graph
            ·
              have he : j=2013 := by omega
              subst j
              apply representative_graph_transport 2013 (by decide)
              exact SplitCase2013.no_ordered_weight_graph
          ·
            by_cases h2015 : j<2015
            ·
              have he : j=2014 := by omega
              subst j
              apply representative_graph_transport 2014 (by decide)
              exact SplitCase2014.no_ordered_weight_graph
            ·
              have he : j=2015 := by omega
              subst j
              apply representative_graph_transport 2015 (by decide)
              exact SplitCase2015.no_ordered_weight_graph
  ·
    by_cases h2032 : j<2032
    ·
      by_cases h2024 : j<2024
      ·
        by_cases h2020 : j<2020
        ·
          by_cases h2018 : j<2018
          ·
            by_cases h2017 : j<2017
            ·
              have he : j=2016 := by omega
              subst j
              apply representative_graph_transport 2016 (by decide)
              exact SplitCase2016.no_ordered_weight_graph
            ·
              have he : j=2017 := by omega
              subst j
              apply representative_graph_transport 2017 (by decide)
              exact SplitCase2017.no_ordered_weight_graph
          ·
            by_cases h2019 : j<2019
            ·
              have he : j=2018 := by omega
              subst j
              apply representative_graph_transport 2018 (by decide)
              exact SplitCase2018.no_ordered_weight_graph
            ·
              have he : j=2019 := by omega
              subst j
              apply representative_graph_transport 2019 (by decide)
              exact SplitCase2019.no_ordered_weight_graph
        ·
          by_cases h2022 : j<2022
          ·
            by_cases h2021 : j<2021
            ·
              have he : j=2020 := by omega
              subst j
              apply representative_graph_transport 2020 (by decide)
              exact SplitCase2020.no_ordered_weight_graph
            ·
              have he : j=2021 := by omega
              subst j
              apply representative_graph_transport 2021 (by decide)
              exact SplitCase2021.no_ordered_weight_graph
          ·
            by_cases h2023 : j<2023
            ·
              have he : j=2022 := by omega
              subst j
              apply representative_graph_transport 2022 (by decide)
              exact SplitCase2022.no_ordered_weight_graph
            ·
              have he : j=2023 := by omega
              subst j
              apply representative_graph_transport 2023 (by decide)
              exact SplitCase2023.no_ordered_weight_graph
      ·
        by_cases h2028 : j<2028
        ·
          by_cases h2026 : j<2026
          ·
            by_cases h2025 : j<2025
            ·
              have he : j=2024 := by omega
              subst j
              apply representative_graph_transport 2024 (by decide)
              exact SplitCase2024.no_ordered_weight_graph
            ·
              have he : j=2025 := by omega
              subst j
              apply representative_graph_transport 2025 (by decide)
              exact SplitCase2025.no_ordered_weight_graph
          ·
            by_cases h2027 : j<2027
            ·
              have he : j=2026 := by omega
              subst j
              apply representative_graph_transport 2026 (by decide)
              exact SplitCase2026.no_ordered_weight_graph
            ·
              have he : j=2027 := by omega
              subst j
              apply representative_graph_transport 2027 (by decide)
              exact SplitCase2027.no_ordered_weight_graph
        ·
          by_cases h2030 : j<2030
          ·
            by_cases h2029 : j<2029
            ·
              have he : j=2028 := by omega
              subst j
              apply representative_graph_transport 2028 (by decide)
              exact SplitCase2028.no_ordered_weight_graph
            ·
              have he : j=2029 := by omega
              subst j
              apply representative_graph_transport 2029 (by decide)
              exact SplitCase2029.no_ordered_weight_graph
          ·
            by_cases h2031 : j<2031
            ·
              have he : j=2030 := by omega
              subst j
              apply representative_graph_transport 2030 (by decide)
              exact SplitCase2030.no_ordered_weight_graph
            ·
              have he : j=2031 := by omega
              subst j
              apply representative_graph_transport 2031 (by decide)
              exact SplitCase2031.no_ordered_weight_graph
    ·
      by_cases h2040 : j<2040
      ·
        by_cases h2036 : j<2036
        ·
          by_cases h2034 : j<2034
          ·
            by_cases h2033 : j<2033
            ·
              have he : j=2032 := by omega
              subst j
              apply representative_graph_transport 2032 (by decide)
              exact SplitCase2032.no_ordered_weight_graph
            ·
              have he : j=2033 := by omega
              subst j
              apply representative_graph_transport 2033 (by decide)
              exact SplitCase2033.no_ordered_weight_graph
          ·
            by_cases h2035 : j<2035
            ·
              have he : j=2034 := by omega
              subst j
              apply representative_graph_transport 2034 (by decide)
              exact SplitCase2034.no_ordered_weight_graph
            ·
              have he : j=2035 := by omega
              subst j
              apply representative_graph_transport 2035 (by decide)
              exact SplitCase2035.no_ordered_weight_graph
        ·
          by_cases h2038 : j<2038
          ·
            by_cases h2037 : j<2037
            ·
              have he : j=2036 := by omega
              subst j
              apply representative_graph_transport 2036 (by decide)
              exact SplitCase2036.no_ordered_weight_graph
            ·
              have he : j=2037 := by omega
              subst j
              apply representative_graph_transport 2037 (by decide)
              exact SplitCase2037.no_ordered_weight_graph
          ·
            by_cases h2039 : j<2039
            ·
              have he : j=2038 := by omega
              subst j
              apply representative_graph_transport 2038 (by decide)
              exact SplitCase2038.no_ordered_weight_graph
            ·
              have he : j=2039 := by omega
              subst j
              apply representative_graph_transport 2039 (by decide)
              exact SplitCase2039.no_ordered_weight_graph
      ·
        by_cases h2044 : j<2044
        ·
          by_cases h2042 : j<2042
          ·
            by_cases h2041 : j<2041
            ·
              have he : j=2040 := by omega
              subst j
              apply representative_graph_transport 2040 (by decide)
              exact SplitCase2040.no_ordered_weight_graph
            ·
              have he : j=2041 := by omega
              subst j
              apply representative_graph_transport 2041 (by decide)
              exact SplitCase2041.no_ordered_weight_graph
          ·
            by_cases h2043 : j<2043
            ·
              have he : j=2042 := by omega
              subst j
              apply representative_graph_transport 2042 (by decide)
              exact SplitCase2042.no_ordered_weight_graph
            ·
              have he : j=2043 := by omega
              subst j
              apply representative_graph_transport 2043 (by decide)
              exact SplitCase2043.no_ordered_weight_graph
        ·
          by_cases h2046 : j<2046
          ·
            by_cases h2045 : j<2045
            ·
              have he : j=2044 := by omega
              subst j
              apply representative_graph_transport 2044 (by decide)
              exact SplitCase2044.no_ordered_weight_graph
            ·
              have he : j=2045 := by omega
              subst j
              apply representative_graph_transport 2045 (by decide)
              exact SplitCase2045.no_ordered_weight_graph
          ·
            by_cases h2047 : j<2047
            ·
              have he : j=2046 := by omega
              subst j
              apply representative_graph_transport 2046 (by decide)
              exact SplitCase2046.no_ordered_weight_graph
            ·
              have he : j=2047 := by omega
              subst j
              apply representative_graph_transport 2047 (by decide)
              exact SplitCase2047.no_ordered_weight_graph
#print axioms no_saved_graphs_group031
end TanukiP62.SavedGraphCaseDispatch
