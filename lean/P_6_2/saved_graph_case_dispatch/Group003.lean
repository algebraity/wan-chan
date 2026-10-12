import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows003
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group003 : SavedGraphsExcludedOn 192 256 := by
  intro j hlo hhi
  by_cases h224 : j<224
  ·
    by_cases h208 : j<208
    ·
      by_cases h200 : j<200
      ·
        by_cases h196 : j<196
        ·
          by_cases h194 : j<194
          ·
            by_cases h193 : j<193
            ·
              have he : j=192 := by omega
              subst j
              apply representative_graph_transport 192 (by decide)
              exact GroupedCase0192.no_ordered_weight_graph
            ·
              have he : j=193 := by omega
              subst j
              apply representative_graph_transport 193 (by decide)
              exact GroupedCase0193.no_ordered_weight_graph
          ·
            by_cases h195 : j<195
            ·
              have he : j=194 := by omega
              subst j
              apply representative_graph_transport 194 (by decide)
              exact GroupedCase0194.no_ordered_weight_graph
            ·
              have he : j=195 := by omega
              subst j
              apply representative_graph_transport 195 (by decide)
              exact GroupedCase0195.no_ordered_weight_graph
        ·
          by_cases h198 : j<198
          ·
            by_cases h197 : j<197
            ·
              have he : j=196 := by omega
              subst j
              apply representative_graph_transport 196 (by decide)
              exact GroupedCase0196.no_ordered_weight_graph
            ·
              have he : j=197 := by omega
              subst j
              apply representative_graph_transport 197 (by decide)
              exact GroupedCase0197.no_ordered_weight_graph
          ·
            by_cases h199 : j<199
            ·
              have he : j=198 := by omega
              subst j
              apply representative_graph_transport 198 (by decide)
              exact GroupedCase0198.no_ordered_weight_graph
            ·
              have he : j=199 := by omega
              subst j
              apply representative_graph_transport 199 (by decide)
              exact GroupedCase0199.no_ordered_weight_graph
      ·
        by_cases h204 : j<204
        ·
          by_cases h202 : j<202
          ·
            by_cases h201 : j<201
            ·
              have he : j=200 := by omega
              subst j
              apply representative_graph_transport 200 (by decide)
              exact GroupedCase0200.no_ordered_weight_graph
            ·
              have he : j=201 := by omega
              subst j
              apply representative_graph_transport 201 (by decide)
              exact GroupedCase0201.no_ordered_weight_graph
          ·
            by_cases h203 : j<203
            ·
              have he : j=202 := by omega
              subst j
              apply representative_graph_transport 202 (by decide)
              exact GroupedCase0202.no_ordered_weight_graph
            ·
              have he : j=203 := by omega
              subst j
              apply representative_graph_transport 203 (by decide)
              exact GroupedCase0203.no_ordered_weight_graph
        ·
          by_cases h206 : j<206
          ·
            by_cases h205 : j<205
            ·
              have he : j=204 := by omega
              subst j
              apply representative_graph_transport 204 (by decide)
              exact GroupedCase0204.no_ordered_weight_graph
            ·
              have he : j=205 := by omega
              subst j
              apply representative_graph_transport 205 (by decide)
              exact GroupedCase0205.no_ordered_weight_graph
          ·
            by_cases h207 : j<207
            ·
              have he : j=206 := by omega
              subst j
              apply representative_graph_transport 206 (by decide)
              exact GroupedCase0206.no_ordered_weight_graph
            ·
              have he : j=207 := by omega
              subst j
              apply representative_graph_transport 207 (by decide)
              exact GroupedCase0207.no_ordered_weight_graph
    ·
      by_cases h216 : j<216
      ·
        by_cases h212 : j<212
        ·
          by_cases h210 : j<210
          ·
            by_cases h209 : j<209
            ·
              have he : j=208 := by omega
              subst j
              apply representative_graph_transport 208 (by decide)
              exact GroupedCase0208.no_ordered_weight_graph
            ·
              have he : j=209 := by omega
              subst j
              apply representative_graph_transport 209 (by decide)
              exact GroupedCase0209.no_ordered_weight_graph
          ·
            by_cases h211 : j<211
            ·
              have he : j=210 := by omega
              subst j
              apply representative_graph_transport 210 (by decide)
              exact GroupedCase0210.no_ordered_weight_graph
            ·
              have he : j=211 := by omega
              subst j
              apply representative_graph_transport 211 (by decide)
              exact GroupedCase0211.no_ordered_weight_graph
        ·
          by_cases h214 : j<214
          ·
            by_cases h213 : j<213
            ·
              have he : j=212 := by omega
              subst j
              apply representative_graph_transport 212 (by decide)
              exact GroupedCase0212.no_ordered_weight_graph
            ·
              have he : j=213 := by omega
              subst j
              apply representative_graph_transport 213 (by decide)
              exact GroupedCase0213.no_ordered_weight_graph
          ·
            by_cases h215 : j<215
            ·
              have he : j=214 := by omega
              subst j
              apply representative_graph_transport 214 (by decide)
              exact GroupedCase0214.no_ordered_weight_graph
            ·
              have he : j=215 := by omega
              subst j
              apply representative_graph_transport 215 (by decide)
              exact GroupedCase0215.no_ordered_weight_graph
      ·
        by_cases h220 : j<220
        ·
          by_cases h218 : j<218
          ·
            by_cases h217 : j<217
            ·
              have he : j=216 := by omega
              subst j
              apply representative_graph_transport 216 (by decide)
              exact GroupedCase0216.no_ordered_weight_graph
            ·
              have he : j=217 := by omega
              subst j
              apply representative_graph_transport 217 (by decide)
              exact GroupedCase0217.no_ordered_weight_graph
          ·
            by_cases h219 : j<219
            ·
              have he : j=218 := by omega
              subst j
              apply representative_graph_transport 218 (by decide)
              exact GroupedCase0218.no_ordered_weight_graph
            ·
              have he : j=219 := by omega
              subst j
              apply representative_graph_transport 219 (by decide)
              exact GroupedCase0219.no_ordered_weight_graph
        ·
          by_cases h222 : j<222
          ·
            by_cases h221 : j<221
            ·
              have he : j=220 := by omega
              subst j
              apply representative_graph_transport 220 (by decide)
              exact GroupedCase0220.no_ordered_weight_graph
            ·
              have he : j=221 := by omega
              subst j
              apply representative_graph_transport 221 (by decide)
              exact GroupedCase0221.no_ordered_weight_graph
          ·
            by_cases h223 : j<223
            ·
              have he : j=222 := by omega
              subst j
              apply representative_graph_transport 222 (by decide)
              exact GroupedCase0222.no_ordered_weight_graph
            ·
              have he : j=223 := by omega
              subst j
              apply representative_graph_transport 223 (by decide)
              exact GroupedCase0223.no_ordered_weight_graph
  ·
    by_cases h240 : j<240
    ·
      by_cases h232 : j<232
      ·
        by_cases h228 : j<228
        ·
          by_cases h226 : j<226
          ·
            by_cases h225 : j<225
            ·
              have he : j=224 := by omega
              subst j
              apply representative_graph_transport 224 (by decide)
              exact GroupedCase0224.no_ordered_weight_graph
            ·
              have he : j=225 := by omega
              subst j
              apply representative_graph_transport 225 (by decide)
              exact GroupedCase0225.no_ordered_weight_graph
          ·
            by_cases h227 : j<227
            ·
              have he : j=226 := by omega
              subst j
              apply representative_graph_transport 226 (by decide)
              exact GroupedCase0226.no_ordered_weight_graph
            ·
              have he : j=227 := by omega
              subst j
              apply representative_graph_transport 227 (by decide)
              exact GroupedCase0227.no_ordered_weight_graph
        ·
          by_cases h230 : j<230
          ·
            by_cases h229 : j<229
            ·
              have he : j=228 := by omega
              subst j
              apply representative_graph_transport 228 (by decide)
              exact GroupedCase0228.no_ordered_weight_graph
            ·
              have he : j=229 := by omega
              subst j
              apply representative_graph_transport 229 (by decide)
              exact GroupedCase0229.no_ordered_weight_graph
          ·
            by_cases h231 : j<231
            ·
              have he : j=230 := by omega
              subst j
              apply representative_graph_transport 230 (by decide)
              exact GroupedCase0230.no_ordered_weight_graph
            ·
              have he : j=231 := by omega
              subst j
              apply representative_graph_transport 231 (by decide)
              exact GroupedCase0231.no_ordered_weight_graph
      ·
        by_cases h236 : j<236
        ·
          by_cases h234 : j<234
          ·
            by_cases h233 : j<233
            ·
              have he : j=232 := by omega
              subst j
              apply representative_graph_transport 232 (by decide)
              exact GroupedCase0232.no_ordered_weight_graph
            ·
              have he : j=233 := by omega
              subst j
              apply representative_graph_transport 233 (by decide)
              exact GroupedCase0233.no_ordered_weight_graph
          ·
            by_cases h235 : j<235
            ·
              have he : j=234 := by omega
              subst j
              apply representative_graph_transport 234 (by decide)
              exact GroupedCase0234.no_ordered_weight_graph
            ·
              have he : j=235 := by omega
              subst j
              apply representative_graph_transport 235 (by decide)
              exact GroupedCase0235.no_ordered_weight_graph
        ·
          by_cases h238 : j<238
          ·
            by_cases h237 : j<237
            ·
              have he : j=236 := by omega
              subst j
              apply representative_graph_transport 236 (by decide)
              exact GroupedCase0236.no_ordered_weight_graph
            ·
              have he : j=237 := by omega
              subst j
              apply representative_graph_transport 237 (by decide)
              exact GroupedCase0237.no_ordered_weight_graph
          ·
            by_cases h239 : j<239
            ·
              have he : j=238 := by omega
              subst j
              apply representative_graph_transport 238 (by decide)
              exact GroupedCase0238.no_ordered_weight_graph
            ·
              have he : j=239 := by omega
              subst j
              apply representative_graph_transport 239 (by decide)
              exact GroupedCase0239.no_ordered_weight_graph
    ·
      by_cases h248 : j<248
      ·
        by_cases h244 : j<244
        ·
          by_cases h242 : j<242
          ·
            by_cases h241 : j<241
            ·
              have he : j=240 := by omega
              subst j
              apply representative_graph_transport 240 (by decide)
              exact GroupedCase0240.no_ordered_weight_graph
            ·
              have he : j=241 := by omega
              subst j
              apply representative_graph_transport 241 (by decide)
              exact GroupedCase0241.no_ordered_weight_graph
          ·
            by_cases h243 : j<243
            ·
              have he : j=242 := by omega
              subst j
              apply representative_graph_transport 242 (by decide)
              exact GroupedCase0242.no_ordered_weight_graph
            ·
              have he : j=243 := by omega
              subst j
              apply representative_graph_transport 243 (by decide)
              exact GroupedCase0243.no_ordered_weight_graph
        ·
          by_cases h246 : j<246
          ·
            by_cases h245 : j<245
            ·
              have he : j=244 := by omega
              subst j
              apply representative_graph_transport 244 (by decide)
              exact GroupedCase0244.no_ordered_weight_graph
            ·
              have he : j=245 := by omega
              subst j
              apply representative_graph_transport 245 (by decide)
              exact GroupedCase0245.no_ordered_weight_graph
          ·
            by_cases h247 : j<247
            ·
              have he : j=246 := by omega
              subst j
              apply representative_graph_transport 246 (by decide)
              exact GroupedCase0246.no_ordered_weight_graph
            ·
              have he : j=247 := by omega
              subst j
              apply representative_graph_transport 247 (by decide)
              exact GroupedCase0247.no_ordered_weight_graph
      ·
        by_cases h252 : j<252
        ·
          by_cases h250 : j<250
          ·
            by_cases h249 : j<249
            ·
              have he : j=248 := by omega
              subst j
              apply representative_graph_transport 248 (by decide)
              exact GroupedCase0248.no_ordered_weight_graph
            ·
              have he : j=249 := by omega
              subst j
              apply representative_graph_transport 249 (by decide)
              exact GroupedCase0249.no_ordered_weight_graph
          ·
            by_cases h251 : j<251
            ·
              have he : j=250 := by omega
              subst j
              apply representative_graph_transport 250 (by decide)
              exact GroupedCase0250.no_ordered_weight_graph
            ·
              have he : j=251 := by omega
              subst j
              apply representative_graph_transport 251 (by decide)
              exact GroupedCase0251.no_ordered_weight_graph
        ·
          by_cases h254 : j<254
          ·
            by_cases h253 : j<253
            ·
              have he : j=252 := by omega
              subst j
              apply representative_graph_transport 252 (by decide)
              exact GroupedCase0252.no_ordered_weight_graph
            ·
              have he : j=253 := by omega
              subst j
              apply representative_graph_transport 253 (by decide)
              exact GroupedCase0253.no_ordered_weight_graph
          ·
            by_cases h255 : j<255
            ·
              have he : j=254 := by omega
              subst j
              apply representative_graph_transport 254 (by decide)
              exact GroupedCase0254.no_ordered_weight_graph
            ·
              have he : j=255 := by omega
              subst j
              apply representative_graph_transport 255 (by decide)
              exact GroupedCase0255.no_ordered_weight_graph
#print axioms no_saved_graphs_group003
end TanukiP62.SavedGraphCaseDispatch
