import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows002
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group002 : SavedGraphsExcludedOn 128 192 := by
  intro j hlo hhi
  by_cases h160 : j<160
  ·
    by_cases h144 : j<144
    ·
      by_cases h136 : j<136
      ·
        by_cases h132 : j<132
        ·
          by_cases h130 : j<130
          ·
            by_cases h129 : j<129
            ·
              have he : j=128 := by omega
              subst j
              apply representative_graph_transport 128 (by decide)
              exact GroupedCase0128.no_ordered_weight_graph
            ·
              have he : j=129 := by omega
              subst j
              apply representative_graph_transport 129 (by decide)
              exact GroupedCase0129.no_ordered_weight_graph
          ·
            by_cases h131 : j<131
            ·
              have he : j=130 := by omega
              subst j
              apply representative_graph_transport 130 (by decide)
              exact GroupedCase0130.no_ordered_weight_graph
            ·
              have he : j=131 := by omega
              subst j
              apply representative_graph_transport 131 (by decide)
              exact GroupedCase0131.no_ordered_weight_graph
        ·
          by_cases h134 : j<134
          ·
            by_cases h133 : j<133
            ·
              have he : j=132 := by omega
              subst j
              apply representative_graph_transport 132 (by decide)
              exact GroupedCase0132.no_ordered_weight_graph
            ·
              have he : j=133 := by omega
              subst j
              apply representative_graph_transport 133 (by decide)
              exact GroupedCase0133.no_ordered_weight_graph
          ·
            by_cases h135 : j<135
            ·
              have he : j=134 := by omega
              subst j
              apply representative_graph_transport 134 (by decide)
              exact GroupedCase0134.no_ordered_weight_graph
            ·
              have he : j=135 := by omega
              subst j
              apply representative_graph_transport 135 (by decide)
              exact GroupedCase0135.no_ordered_weight_graph
      ·
        by_cases h140 : j<140
        ·
          by_cases h138 : j<138
          ·
            by_cases h137 : j<137
            ·
              have he : j=136 := by omega
              subst j
              apply representative_graph_transport 136 (by decide)
              exact GroupedCase0136.no_ordered_weight_graph
            ·
              have he : j=137 := by omega
              subst j
              apply representative_graph_transport 137 (by decide)
              exact GroupedCase0137.no_ordered_weight_graph
          ·
            by_cases h139 : j<139
            ·
              have he : j=138 := by omega
              subst j
              apply representative_graph_transport 138 (by decide)
              exact GroupedCase0138.no_ordered_weight_graph
            ·
              have he : j=139 := by omega
              subst j
              apply representative_graph_transport 139 (by decide)
              exact GroupedCase0139.no_ordered_weight_graph
        ·
          by_cases h142 : j<142
          ·
            by_cases h141 : j<141
            ·
              have he : j=140 := by omega
              subst j
              apply representative_graph_transport 140 (by decide)
              exact GroupedCase0140.no_ordered_weight_graph
            ·
              have he : j=141 := by omega
              subst j
              apply representative_graph_transport 141 (by decide)
              exact GroupedCase0141.no_ordered_weight_graph
          ·
            by_cases h143 : j<143
            ·
              have he : j=142 := by omega
              subst j
              apply representative_graph_transport 142 (by decide)
              exact GroupedCase0142.no_ordered_weight_graph
            ·
              have he : j=143 := by omega
              subst j
              apply representative_graph_transport 143 (by decide)
              exact GroupedCase0143.no_ordered_weight_graph
    ·
      by_cases h152 : j<152
      ·
        by_cases h148 : j<148
        ·
          by_cases h146 : j<146
          ·
            by_cases h145 : j<145
            ·
              have he : j=144 := by omega
              subst j
              apply representative_graph_transport 144 (by decide)
              exact GroupedCase0144.no_ordered_weight_graph
            ·
              have he : j=145 := by omega
              subst j
              apply representative_graph_transport 145 (by decide)
              exact GroupedCase0145.no_ordered_weight_graph
          ·
            by_cases h147 : j<147
            ·
              have he : j=146 := by omega
              subst j
              apply representative_graph_transport 146 (by decide)
              exact GroupedCase0146.no_ordered_weight_graph
            ·
              have he : j=147 := by omega
              subst j
              apply representative_graph_transport 147 (by decide)
              exact GroupedCase0147.no_ordered_weight_graph
        ·
          by_cases h150 : j<150
          ·
            by_cases h149 : j<149
            ·
              have he : j=148 := by omega
              subst j
              apply representative_graph_transport 148 (by decide)
              exact GroupedCase0148.no_ordered_weight_graph
            ·
              have he : j=149 := by omega
              subst j
              apply representative_graph_transport 149 (by decide)
              exact GroupedCase0149.no_ordered_weight_graph
          ·
            by_cases h151 : j<151
            ·
              have he : j=150 := by omega
              subst j
              apply representative_graph_transport 150 (by decide)
              exact GroupedCase0150.no_ordered_weight_graph
            ·
              have he : j=151 := by omega
              subst j
              apply representative_graph_transport 151 (by decide)
              exact GroupedCase0151.no_ordered_weight_graph
      ·
        by_cases h156 : j<156
        ·
          by_cases h154 : j<154
          ·
            by_cases h153 : j<153
            ·
              have he : j=152 := by omega
              subst j
              apply representative_graph_transport 152 (by decide)
              exact GroupedCase0152.no_ordered_weight_graph
            ·
              have he : j=153 := by omega
              subst j
              apply representative_graph_transport 153 (by decide)
              exact GroupedCase0153.no_ordered_weight_graph
          ·
            by_cases h155 : j<155
            ·
              have he : j=154 := by omega
              subst j
              apply representative_graph_transport 154 (by decide)
              exact GroupedCase0154.no_ordered_weight_graph
            ·
              have he : j=155 := by omega
              subst j
              apply representative_graph_transport 155 (by decide)
              exact GroupedCase0155.no_ordered_weight_graph
        ·
          by_cases h158 : j<158
          ·
            by_cases h157 : j<157
            ·
              have he : j=156 := by omega
              subst j
              apply representative_graph_transport 156 (by decide)
              exact GroupedCase0156.no_ordered_weight_graph
            ·
              have he : j=157 := by omega
              subst j
              apply representative_graph_transport 157 (by decide)
              exact GroupedCase0157.no_ordered_weight_graph
          ·
            by_cases h159 : j<159
            ·
              have he : j=158 := by omega
              subst j
              apply representative_graph_transport 158 (by decide)
              exact GroupedCase0158.no_ordered_weight_graph
            ·
              have he : j=159 := by omega
              subst j
              apply representative_graph_transport 159 (by decide)
              exact GroupedCase0159.no_ordered_weight_graph
  ·
    by_cases h176 : j<176
    ·
      by_cases h168 : j<168
      ·
        by_cases h164 : j<164
        ·
          by_cases h162 : j<162
          ·
            by_cases h161 : j<161
            ·
              have he : j=160 := by omega
              subst j
              apply representative_graph_transport 160 (by decide)
              exact GroupedCase0160.no_ordered_weight_graph
            ·
              have he : j=161 := by omega
              subst j
              apply representative_graph_transport 161 (by decide)
              exact GroupedCase0161.no_ordered_weight_graph
          ·
            by_cases h163 : j<163
            ·
              have he : j=162 := by omega
              subst j
              apply representative_graph_transport 162 (by decide)
              exact GroupedCase0162.no_ordered_weight_graph
            ·
              have he : j=163 := by omega
              subst j
              apply representative_graph_transport 163 (by decide)
              exact GroupedCase0163.no_ordered_weight_graph
        ·
          by_cases h166 : j<166
          ·
            by_cases h165 : j<165
            ·
              have he : j=164 := by omega
              subst j
              apply representative_graph_transport 164 (by decide)
              exact GroupedCase0164.no_ordered_weight_graph
            ·
              have he : j=165 := by omega
              subst j
              apply representative_graph_transport 165 (by decide)
              exact GroupedCase0165.no_ordered_weight_graph
          ·
            by_cases h167 : j<167
            ·
              have he : j=166 := by omega
              subst j
              apply representative_graph_transport 166 (by decide)
              exact GroupedCase0166.no_ordered_weight_graph
            ·
              have he : j=167 := by omega
              subst j
              apply representative_graph_transport 167 (by decide)
              exact GroupedCase0167.no_ordered_weight_graph
      ·
        by_cases h172 : j<172
        ·
          by_cases h170 : j<170
          ·
            by_cases h169 : j<169
            ·
              have he : j=168 := by omega
              subst j
              apply representative_graph_transport 168 (by decide)
              exact GroupedCase0168.no_ordered_weight_graph
            ·
              have he : j=169 := by omega
              subst j
              apply representative_graph_transport 169 (by decide)
              exact GroupedCase0169.no_ordered_weight_graph
          ·
            by_cases h171 : j<171
            ·
              have he : j=170 := by omega
              subst j
              apply representative_graph_transport 170 (by decide)
              exact GroupedCase0170.no_ordered_weight_graph
            ·
              have he : j=171 := by omega
              subst j
              apply representative_graph_transport 171 (by decide)
              exact GroupedCase0171.no_ordered_weight_graph
        ·
          by_cases h174 : j<174
          ·
            by_cases h173 : j<173
            ·
              have he : j=172 := by omega
              subst j
              apply representative_graph_transport 172 (by decide)
              exact GroupedCase0172.no_ordered_weight_graph
            ·
              have he : j=173 := by omega
              subst j
              apply representative_graph_transport 173 (by decide)
              exact GroupedCase0173.no_ordered_weight_graph
          ·
            by_cases h175 : j<175
            ·
              have he : j=174 := by omega
              subst j
              apply representative_graph_transport 174 (by decide)
              exact GroupedCase0174.no_ordered_weight_graph
            ·
              have he : j=175 := by omega
              subst j
              apply representative_graph_transport 175 (by decide)
              exact GroupedCase0175.no_ordered_weight_graph
    ·
      by_cases h184 : j<184
      ·
        by_cases h180 : j<180
        ·
          by_cases h178 : j<178
          ·
            by_cases h177 : j<177
            ·
              have he : j=176 := by omega
              subst j
              apply representative_graph_transport 176 (by decide)
              exact GroupedCase0176.no_ordered_weight_graph
            ·
              have he : j=177 := by omega
              subst j
              apply representative_graph_transport 177 (by decide)
              exact GroupedCase0177.no_ordered_weight_graph
          ·
            by_cases h179 : j<179
            ·
              have he : j=178 := by omega
              subst j
              apply representative_graph_transport 178 (by decide)
              exact GroupedCase0178.no_ordered_weight_graph
            ·
              have he : j=179 := by omega
              subst j
              apply representative_graph_transport 179 (by decide)
              exact GroupedCase0179.no_ordered_weight_graph
        ·
          by_cases h182 : j<182
          ·
            by_cases h181 : j<181
            ·
              have he : j=180 := by omega
              subst j
              apply representative_graph_transport 180 (by decide)
              exact GroupedCase0180.no_ordered_weight_graph
            ·
              have he : j=181 := by omega
              subst j
              apply representative_graph_transport 181 (by decide)
              exact GroupedCase0181.no_ordered_weight_graph
          ·
            by_cases h183 : j<183
            ·
              have he : j=182 := by omega
              subst j
              apply representative_graph_transport 182 (by decide)
              exact GroupedCase0182.no_ordered_weight_graph
            ·
              have he : j=183 := by omega
              subst j
              apply representative_graph_transport 183 (by decide)
              exact GroupedCase0183.no_ordered_weight_graph
      ·
        by_cases h188 : j<188
        ·
          by_cases h186 : j<186
          ·
            by_cases h185 : j<185
            ·
              have he : j=184 := by omega
              subst j
              apply representative_graph_transport 184 (by decide)
              exact GroupedCase0184.no_ordered_weight_graph
            ·
              have he : j=185 := by omega
              subst j
              apply representative_graph_transport 185 (by decide)
              exact GroupedCase0185.no_ordered_weight_graph
          ·
            by_cases h187 : j<187
            ·
              have he : j=186 := by omega
              subst j
              apply representative_graph_transport 186 (by decide)
              exact GroupedCase0186.no_ordered_weight_graph
            ·
              have he : j=187 := by omega
              subst j
              apply representative_graph_transport 187 (by decide)
              exact GroupedCase0187.no_ordered_weight_graph
        ·
          by_cases h190 : j<190
          ·
            by_cases h189 : j<189
            ·
              have he : j=188 := by omega
              subst j
              apply representative_graph_transport 188 (by decide)
              exact GroupedCase0188.no_ordered_weight_graph
            ·
              have he : j=189 := by omega
              subst j
              apply representative_graph_transport 189 (by decide)
              exact GroupedCase0189.no_ordered_weight_graph
          ·
            by_cases h191 : j<191
            ·
              have he : j=190 := by omega
              subst j
              apply representative_graph_transport 190 (by decide)
              exact GroupedCase0190.no_ordered_weight_graph
            ·
              have he : j=191 := by omega
              subst j
              apply representative_graph_transport 191 (by decide)
              exact GroupedCase0191.no_ordered_weight_graph
#print axioms no_saved_graphs_group002
end TanukiP62.SavedGraphCaseDispatch
