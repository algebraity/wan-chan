import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows004
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group004 : SavedGraphsExcludedOn 256 320 := by
  intro j hlo hhi
  by_cases h288 : j<288
  ·
    by_cases h272 : j<272
    ·
      by_cases h264 : j<264
      ·
        by_cases h260 : j<260
        ·
          by_cases h258 : j<258
          ·
            by_cases h257 : j<257
            ·
              have he : j=256 := by omega
              subst j
              apply representative_graph_transport 256 (by decide)
              exact GroupedCase0256.no_ordered_weight_graph
            ·
              have he : j=257 := by omega
              subst j
              apply representative_graph_transport 257 (by decide)
              exact GroupedCase0257.no_ordered_weight_graph
          ·
            by_cases h259 : j<259
            ·
              have he : j=258 := by omega
              subst j
              apply representative_graph_transport 258 (by decide)
              exact GroupedCase0258.no_ordered_weight_graph
            ·
              have he : j=259 := by omega
              subst j
              apply representative_graph_transport 259 (by decide)
              exact GroupedCase0259.no_ordered_weight_graph
        ·
          by_cases h262 : j<262
          ·
            by_cases h261 : j<261
            ·
              have he : j=260 := by omega
              subst j
              apply representative_graph_transport 260 (by decide)
              exact GroupedCase0260.no_ordered_weight_graph
            ·
              have he : j=261 := by omega
              subst j
              apply representative_graph_transport 261 (by decide)
              exact GroupedCase0261.no_ordered_weight_graph
          ·
            by_cases h263 : j<263
            ·
              have he : j=262 := by omega
              subst j
              apply representative_graph_transport 262 (by decide)
              exact GroupedCase0262.no_ordered_weight_graph
            ·
              have he : j=263 := by omega
              subst j
              apply representative_graph_transport 263 (by decide)
              exact GroupedCase0263.no_ordered_weight_graph
      ·
        by_cases h268 : j<268
        ·
          by_cases h266 : j<266
          ·
            by_cases h265 : j<265
            ·
              have he : j=264 := by omega
              subst j
              apply representative_graph_transport 264 (by decide)
              exact GroupedCase0264.no_ordered_weight_graph
            ·
              have he : j=265 := by omega
              subst j
              apply representative_graph_transport 265 (by decide)
              exact GroupedCase0265.no_ordered_weight_graph
          ·
            by_cases h267 : j<267
            ·
              have he : j=266 := by omega
              subst j
              apply representative_graph_transport 266 (by decide)
              exact GroupedCase0266.no_ordered_weight_graph
            ·
              have he : j=267 := by omega
              subst j
              apply representative_graph_transport 267 (by decide)
              exact GroupedCase0267.no_ordered_weight_graph
        ·
          by_cases h270 : j<270
          ·
            by_cases h269 : j<269
            ·
              have he : j=268 := by omega
              subst j
              apply representative_graph_transport 268 (by decide)
              exact GroupedCase0268.no_ordered_weight_graph
            ·
              have he : j=269 := by omega
              subst j
              apply representative_graph_transport 269 (by decide)
              exact GroupedCase0269.no_ordered_weight_graph
          ·
            by_cases h271 : j<271
            ·
              have he : j=270 := by omega
              subst j
              apply representative_graph_transport 270 (by decide)
              exact GroupedCase0270.no_ordered_weight_graph
            ·
              have he : j=271 := by omega
              subst j
              apply representative_graph_transport 271 (by decide)
              exact GroupedCase0271.no_ordered_weight_graph
    ·
      by_cases h280 : j<280
      ·
        by_cases h276 : j<276
        ·
          by_cases h274 : j<274
          ·
            by_cases h273 : j<273
            ·
              have he : j=272 := by omega
              subst j
              apply representative_graph_transport 272 (by decide)
              exact GroupedCase0272.no_ordered_weight_graph
            ·
              have he : j=273 := by omega
              subst j
              apply representative_graph_transport 273 (by decide)
              exact GroupedCase0273.no_ordered_weight_graph
          ·
            by_cases h275 : j<275
            ·
              have he : j=274 := by omega
              subst j
              apply representative_graph_transport 274 (by decide)
              exact GroupedCase0274.no_ordered_weight_graph
            ·
              have he : j=275 := by omega
              subst j
              apply representative_graph_transport 275 (by decide)
              exact GroupedCase0275.no_ordered_weight_graph
        ·
          by_cases h278 : j<278
          ·
            by_cases h277 : j<277
            ·
              have he : j=276 := by omega
              subst j
              apply representative_graph_transport 276 (by decide)
              exact GroupedCase0276.no_ordered_weight_graph
            ·
              have he : j=277 := by omega
              subst j
              apply representative_graph_transport 277 (by decide)
              exact GroupedCase0277.no_ordered_weight_graph
          ·
            by_cases h279 : j<279
            ·
              have he : j=278 := by omega
              subst j
              apply representative_graph_transport 278 (by decide)
              exact GroupedCase0278.no_ordered_weight_graph
            ·
              have he : j=279 := by omega
              subst j
              apply representative_graph_transport 279 (by decide)
              exact GroupedCase0279.no_ordered_weight_graph
      ·
        by_cases h284 : j<284
        ·
          by_cases h282 : j<282
          ·
            by_cases h281 : j<281
            ·
              have he : j=280 := by omega
              subst j
              apply representative_graph_transport 280 (by decide)
              exact GroupedCase0280.no_ordered_weight_graph
            ·
              have he : j=281 := by omega
              subst j
              apply representative_graph_transport 281 (by decide)
              exact GroupedCase0281.no_ordered_weight_graph
          ·
            by_cases h283 : j<283
            ·
              have he : j=282 := by omega
              subst j
              apply representative_graph_transport 282 (by decide)
              exact GroupedCase0282.no_ordered_weight_graph
            ·
              have he : j=283 := by omega
              subst j
              apply representative_graph_transport 283 (by decide)
              exact GroupedCase0283.no_ordered_weight_graph
        ·
          by_cases h286 : j<286
          ·
            by_cases h285 : j<285
            ·
              have he : j=284 := by omega
              subst j
              apply representative_graph_transport 284 (by decide)
              exact GroupedCase0284.no_ordered_weight_graph
            ·
              have he : j=285 := by omega
              subst j
              apply representative_graph_transport 285 (by decide)
              exact GroupedCase0285.no_ordered_weight_graph
          ·
            by_cases h287 : j<287
            ·
              have he : j=286 := by omega
              subst j
              apply representative_graph_transport 286 (by decide)
              exact GroupedCase0286.no_ordered_weight_graph
            ·
              have he : j=287 := by omega
              subst j
              apply representative_graph_transport 287 (by decide)
              exact GroupedCase0287.no_ordered_weight_graph
  ·
    by_cases h304 : j<304
    ·
      by_cases h296 : j<296
      ·
        by_cases h292 : j<292
        ·
          by_cases h290 : j<290
          ·
            by_cases h289 : j<289
            ·
              have he : j=288 := by omega
              subst j
              apply representative_graph_transport 288 (by decide)
              exact GroupedCase0288.no_ordered_weight_graph
            ·
              have he : j=289 := by omega
              subst j
              apply representative_graph_transport 289 (by decide)
              exact GroupedCase0289.no_ordered_weight_graph
          ·
            by_cases h291 : j<291
            ·
              have he : j=290 := by omega
              subst j
              apply representative_graph_transport 290 (by decide)
              exact GroupedCase0290.no_ordered_weight_graph
            ·
              have he : j=291 := by omega
              subst j
              apply representative_graph_transport 291 (by decide)
              exact GroupedCase0291.no_ordered_weight_graph
        ·
          by_cases h294 : j<294
          ·
            by_cases h293 : j<293
            ·
              have he : j=292 := by omega
              subst j
              apply representative_graph_transport 292 (by decide)
              exact GroupedCase0292.no_ordered_weight_graph
            ·
              have he : j=293 := by omega
              subst j
              apply representative_graph_transport 293 (by decide)
              exact GroupedCase0293.no_ordered_weight_graph
          ·
            by_cases h295 : j<295
            ·
              have he : j=294 := by omega
              subst j
              apply representative_graph_transport 294 (by decide)
              exact GroupedCase0294.no_ordered_weight_graph
            ·
              have he : j=295 := by omega
              subst j
              apply representative_graph_transport 295 (by decide)
              exact GroupedCase0295.no_ordered_weight_graph
      ·
        by_cases h300 : j<300
        ·
          by_cases h298 : j<298
          ·
            by_cases h297 : j<297
            ·
              have he : j=296 := by omega
              subst j
              apply representative_graph_transport 296 (by decide)
              exact GroupedCase0296.no_ordered_weight_graph
            ·
              have he : j=297 := by omega
              subst j
              apply representative_graph_transport 297 (by decide)
              exact GroupedCase0297.no_ordered_weight_graph
          ·
            by_cases h299 : j<299
            ·
              have he : j=298 := by omega
              subst j
              apply representative_graph_transport 298 (by decide)
              exact GroupedCase0298.no_ordered_weight_graph
            ·
              have he : j=299 := by omega
              subst j
              apply representative_graph_transport 299 (by decide)
              exact GroupedCase0299.no_ordered_weight_graph
        ·
          by_cases h302 : j<302
          ·
            by_cases h301 : j<301
            ·
              have he : j=300 := by omega
              subst j
              apply representative_graph_transport 300 (by decide)
              exact GroupedCase0300.no_ordered_weight_graph
            ·
              have he : j=301 := by omega
              subst j
              apply representative_graph_transport 301 (by decide)
              exact GroupedCase0301.no_ordered_weight_graph
          ·
            by_cases h303 : j<303
            ·
              have he : j=302 := by omega
              subst j
              apply representative_graph_transport 302 (by decide)
              exact GroupedCase0302.no_ordered_weight_graph
            ·
              have he : j=303 := by omega
              subst j
              apply representative_graph_transport 303 (by decide)
              exact GroupedCase0303.no_ordered_weight_graph
    ·
      by_cases h312 : j<312
      ·
        by_cases h308 : j<308
        ·
          by_cases h306 : j<306
          ·
            by_cases h305 : j<305
            ·
              have he : j=304 := by omega
              subst j
              apply representative_graph_transport 304 (by decide)
              exact GroupedCase0304.no_ordered_weight_graph
            ·
              have he : j=305 := by omega
              subst j
              apply representative_graph_transport 305 (by decide)
              exact GroupedCase0305.no_ordered_weight_graph
          ·
            by_cases h307 : j<307
            ·
              have he : j=306 := by omega
              subst j
              apply representative_graph_transport 306 (by decide)
              exact GroupedCase0306.no_ordered_weight_graph
            ·
              have he : j=307 := by omega
              subst j
              apply representative_graph_transport 307 (by decide)
              exact GroupedCase0307.no_ordered_weight_graph
        ·
          by_cases h310 : j<310
          ·
            by_cases h309 : j<309
            ·
              have he : j=308 := by omega
              subst j
              apply representative_graph_transport 308 (by decide)
              exact GroupedCase0308.no_ordered_weight_graph
            ·
              have he : j=309 := by omega
              subst j
              apply representative_graph_transport 309 (by decide)
              exact GroupedCase0309.no_ordered_weight_graph
          ·
            by_cases h311 : j<311
            ·
              have he : j=310 := by omega
              subst j
              apply representative_graph_transport 310 (by decide)
              exact GroupedCase0310.no_ordered_weight_graph
            ·
              have he : j=311 := by omega
              subst j
              apply representative_graph_transport 311 (by decide)
              exact GroupedCase0311.no_ordered_weight_graph
      ·
        by_cases h316 : j<316
        ·
          by_cases h314 : j<314
          ·
            by_cases h313 : j<313
            ·
              have he : j=312 := by omega
              subst j
              apply representative_graph_transport 312 (by decide)
              exact GroupedCase0312.no_ordered_weight_graph
            ·
              have he : j=313 := by omega
              subst j
              apply representative_graph_transport 313 (by decide)
              exact GroupedCase0313.no_ordered_weight_graph
          ·
            by_cases h315 : j<315
            ·
              have he : j=314 := by omega
              subst j
              apply representative_graph_transport 314 (by decide)
              exact GroupedCase0314.no_ordered_weight_graph
            ·
              have he : j=315 := by omega
              subst j
              apply representative_graph_transport 315 (by decide)
              exact GroupedCase0315.no_ordered_weight_graph
        ·
          by_cases h318 : j<318
          ·
            by_cases h317 : j<317
            ·
              have he : j=316 := by omega
              subst j
              apply representative_graph_transport 316 (by decide)
              exact GroupedCase0316.no_ordered_weight_graph
            ·
              have he : j=317 := by omega
              subst j
              apply representative_graph_transport 317 (by decide)
              exact GroupedCase0317.no_ordered_weight_graph
          ·
            by_cases h319 : j<319
            ·
              have he : j=318 := by omega
              subst j
              apply representative_graph_transport 318 (by decide)
              exact GroupedCase0318.no_ordered_weight_graph
            ·
              have he : j=319 := by omega
              subst j
              apply representative_graph_transport 319 (by decide)
              exact GroupedCase0319.no_ordered_weight_graph
#print axioms no_saved_graphs_group004
end TanukiP62.SavedGraphCaseDispatch
