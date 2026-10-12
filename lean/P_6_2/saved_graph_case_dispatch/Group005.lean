import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows005
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group005 : SavedGraphsExcludedOn 320 384 := by
  intro j hlo hhi
  by_cases h352 : j<352
  ·
    by_cases h336 : j<336
    ·
      by_cases h328 : j<328
      ·
        by_cases h324 : j<324
        ·
          by_cases h322 : j<322
          ·
            by_cases h321 : j<321
            ·
              have he : j=320 := by omega
              subst j
              apply representative_graph_transport 320 (by decide)
              exact GroupedCase0320.no_ordered_weight_graph
            ·
              have he : j=321 := by omega
              subst j
              apply representative_graph_transport 321 (by decide)
              exact GroupedCase0321.no_ordered_weight_graph
          ·
            by_cases h323 : j<323
            ·
              have he : j=322 := by omega
              subst j
              apply representative_graph_transport 322 (by decide)
              exact GroupedCase0322.no_ordered_weight_graph
            ·
              have he : j=323 := by omega
              subst j
              apply representative_graph_transport 323 (by decide)
              exact GroupedCase0323.no_ordered_weight_graph
        ·
          by_cases h326 : j<326
          ·
            by_cases h325 : j<325
            ·
              have he : j=324 := by omega
              subst j
              apply representative_graph_transport 324 (by decide)
              exact GroupedCase0324.no_ordered_weight_graph
            ·
              have he : j=325 := by omega
              subst j
              apply representative_graph_transport 325 (by decide)
              exact GroupedCase0325.no_ordered_weight_graph
          ·
            by_cases h327 : j<327
            ·
              have he : j=326 := by omega
              subst j
              apply representative_graph_transport 326 (by decide)
              exact GroupedCase0326.no_ordered_weight_graph
            ·
              have he : j=327 := by omega
              subst j
              apply representative_graph_transport 327 (by decide)
              exact GroupedCase0327.no_ordered_weight_graph
      ·
        by_cases h332 : j<332
        ·
          by_cases h330 : j<330
          ·
            by_cases h329 : j<329
            ·
              have he : j=328 := by omega
              subst j
              apply representative_graph_transport 328 (by decide)
              exact GroupedCase0328.no_ordered_weight_graph
            ·
              have he : j=329 := by omega
              subst j
              apply representative_graph_transport 329 (by decide)
              exact GroupedCase0329.no_ordered_weight_graph
          ·
            by_cases h331 : j<331
            ·
              have he : j=330 := by omega
              subst j
              apply representative_graph_transport 330 (by decide)
              exact GroupedCase0330.no_ordered_weight_graph
            ·
              have he : j=331 := by omega
              subst j
              apply representative_graph_transport 331 (by decide)
              exact GroupedCase0331.no_ordered_weight_graph
        ·
          by_cases h334 : j<334
          ·
            by_cases h333 : j<333
            ·
              have he : j=332 := by omega
              subst j
              apply representative_graph_transport 332 (by decide)
              exact GroupedCase0332.no_ordered_weight_graph
            ·
              have he : j=333 := by omega
              subst j
              apply representative_graph_transport 333 (by decide)
              exact GroupedCase0333.no_ordered_weight_graph
          ·
            by_cases h335 : j<335
            ·
              have he : j=334 := by omega
              subst j
              apply representative_graph_transport 334 (by decide)
              exact GroupedCase0334.no_ordered_weight_graph
            ·
              have he : j=335 := by omega
              subst j
              apply representative_graph_transport 335 (by decide)
              exact GroupedCase0335.no_ordered_weight_graph
    ·
      by_cases h344 : j<344
      ·
        by_cases h340 : j<340
        ·
          by_cases h338 : j<338
          ·
            by_cases h337 : j<337
            ·
              have he : j=336 := by omega
              subst j
              apply representative_graph_transport 336 (by decide)
              exact GroupedCase0336.no_ordered_weight_graph
            ·
              have he : j=337 := by omega
              subst j
              apply representative_graph_transport 337 (by decide)
              exact GroupedCase0337.no_ordered_weight_graph
          ·
            by_cases h339 : j<339
            ·
              have he : j=338 := by omega
              subst j
              apply representative_graph_transport 338 (by decide)
              exact GroupedCase0338.no_ordered_weight_graph
            ·
              have he : j=339 := by omega
              subst j
              apply representative_graph_transport 339 (by decide)
              exact GroupedCase0339.no_ordered_weight_graph
        ·
          by_cases h342 : j<342
          ·
            by_cases h341 : j<341
            ·
              have he : j=340 := by omega
              subst j
              apply representative_graph_transport 340 (by decide)
              exact GroupedCase0340.no_ordered_weight_graph
            ·
              have he : j=341 := by omega
              subst j
              apply representative_graph_transport 341 (by decide)
              exact GroupedCase0341.no_ordered_weight_graph
          ·
            by_cases h343 : j<343
            ·
              have he : j=342 := by omega
              subst j
              apply representative_graph_transport 342 (by decide)
              exact GroupedCase0342.no_ordered_weight_graph
            ·
              have he : j=343 := by omega
              subst j
              apply representative_graph_transport 343 (by decide)
              exact GroupedCase0343.no_ordered_weight_graph
      ·
        by_cases h348 : j<348
        ·
          by_cases h346 : j<346
          ·
            by_cases h345 : j<345
            ·
              have he : j=344 := by omega
              subst j
              apply representative_graph_transport 344 (by decide)
              exact GroupedCase0344.no_ordered_weight_graph
            ·
              have he : j=345 := by omega
              subst j
              apply representative_graph_transport 345 (by decide)
              exact GroupedCase0345.no_ordered_weight_graph
          ·
            by_cases h347 : j<347
            ·
              have he : j=346 := by omega
              subst j
              apply representative_graph_transport 346 (by decide)
              exact GroupedCase0346.no_ordered_weight_graph
            ·
              have he : j=347 := by omega
              subst j
              apply representative_graph_transport 347 (by decide)
              exact GroupedCase0347.no_ordered_weight_graph
        ·
          by_cases h350 : j<350
          ·
            by_cases h349 : j<349
            ·
              have he : j=348 := by omega
              subst j
              apply representative_graph_transport 348 (by decide)
              exact GroupedCase0348.no_ordered_weight_graph
            ·
              have he : j=349 := by omega
              subst j
              apply representative_graph_transport 349 (by decide)
              exact GroupedCase0349.no_ordered_weight_graph
          ·
            by_cases h351 : j<351
            ·
              have he : j=350 := by omega
              subst j
              apply representative_graph_transport 350 (by decide)
              exact GroupedCase0350.no_ordered_weight_graph
            ·
              have he : j=351 := by omega
              subst j
              apply representative_graph_transport 351 (by decide)
              exact GroupedCase0351.no_ordered_weight_graph
  ·
    by_cases h368 : j<368
    ·
      by_cases h360 : j<360
      ·
        by_cases h356 : j<356
        ·
          by_cases h354 : j<354
          ·
            by_cases h353 : j<353
            ·
              have he : j=352 := by omega
              subst j
              apply representative_graph_transport 352 (by decide)
              exact GroupedCase0352.no_ordered_weight_graph
            ·
              have he : j=353 := by omega
              subst j
              apply representative_graph_transport 353 (by decide)
              exact GroupedCase0353.no_ordered_weight_graph
          ·
            by_cases h355 : j<355
            ·
              have he : j=354 := by omega
              subst j
              apply representative_graph_transport 354 (by decide)
              exact GroupedCase0354.no_ordered_weight_graph
            ·
              have he : j=355 := by omega
              subst j
              apply representative_graph_transport 355 (by decide)
              exact GroupedCase0355.no_ordered_weight_graph
        ·
          by_cases h358 : j<358
          ·
            by_cases h357 : j<357
            ·
              have he : j=356 := by omega
              subst j
              apply representative_graph_transport 356 (by decide)
              exact GroupedCase0356.no_ordered_weight_graph
            ·
              have he : j=357 := by omega
              subst j
              apply representative_graph_transport 357 (by decide)
              exact GroupedCase0357.no_ordered_weight_graph
          ·
            by_cases h359 : j<359
            ·
              have he : j=358 := by omega
              subst j
              apply representative_graph_transport 358 (by decide)
              exact GroupedCase0358.no_ordered_weight_graph
            ·
              have he : j=359 := by omega
              subst j
              apply representative_graph_transport 359 (by decide)
              exact GroupedCase0359.no_ordered_weight_graph
      ·
        by_cases h364 : j<364
        ·
          by_cases h362 : j<362
          ·
            by_cases h361 : j<361
            ·
              have he : j=360 := by omega
              subst j
              apply representative_graph_transport 360 (by decide)
              exact GroupedCase0360.no_ordered_weight_graph
            ·
              have he : j=361 := by omega
              subst j
              apply representative_graph_transport 361 (by decide)
              exact GroupedCase0361.no_ordered_weight_graph
          ·
            by_cases h363 : j<363
            ·
              have he : j=362 := by omega
              subst j
              apply representative_graph_transport 362 (by decide)
              exact GroupedCase0362.no_ordered_weight_graph
            ·
              have he : j=363 := by omega
              subst j
              apply representative_graph_transport 363 (by decide)
              exact GroupedCase0363.no_ordered_weight_graph
        ·
          by_cases h366 : j<366
          ·
            by_cases h365 : j<365
            ·
              have he : j=364 := by omega
              subst j
              apply representative_graph_transport 364 (by decide)
              exact GroupedCase0364.no_ordered_weight_graph
            ·
              have he : j=365 := by omega
              subst j
              apply representative_graph_transport 365 (by decide)
              exact GroupedCase0365.no_ordered_weight_graph
          ·
            by_cases h367 : j<367
            ·
              have he : j=366 := by omega
              subst j
              apply representative_graph_transport 366 (by decide)
              exact GroupedCase0366.no_ordered_weight_graph
            ·
              have he : j=367 := by omega
              subst j
              apply representative_graph_transport 367 (by decide)
              exact GroupedCase0367.no_ordered_weight_graph
    ·
      by_cases h376 : j<376
      ·
        by_cases h372 : j<372
        ·
          by_cases h370 : j<370
          ·
            by_cases h369 : j<369
            ·
              have he : j=368 := by omega
              subst j
              apply representative_graph_transport 368 (by decide)
              exact GroupedCase0368.no_ordered_weight_graph
            ·
              have he : j=369 := by omega
              subst j
              apply representative_graph_transport 369 (by decide)
              exact GroupedCase0369.no_ordered_weight_graph
          ·
            by_cases h371 : j<371
            ·
              have he : j=370 := by omega
              subst j
              apply representative_graph_transport 370 (by decide)
              exact GroupedCase0370.no_ordered_weight_graph
            ·
              have he : j=371 := by omega
              subst j
              apply representative_graph_transport 371 (by decide)
              exact GroupedCase0371.no_ordered_weight_graph
        ·
          by_cases h374 : j<374
          ·
            by_cases h373 : j<373
            ·
              have he : j=372 := by omega
              subst j
              apply representative_graph_transport 372 (by decide)
              exact GroupedCase0372.no_ordered_weight_graph
            ·
              have he : j=373 := by omega
              subst j
              apply representative_graph_transport 373 (by decide)
              exact GroupedCase0373.no_ordered_weight_graph
          ·
            by_cases h375 : j<375
            ·
              have he : j=374 := by omega
              subst j
              apply representative_graph_transport 374 (by decide)
              exact GroupedCase0374.no_ordered_weight_graph
            ·
              have he : j=375 := by omega
              subst j
              apply representative_graph_transport 375 (by decide)
              exact GroupedCase0375.no_ordered_weight_graph
      ·
        by_cases h380 : j<380
        ·
          by_cases h378 : j<378
          ·
            by_cases h377 : j<377
            ·
              have he : j=376 := by omega
              subst j
              apply representative_graph_transport 376 (by decide)
              exact GroupedCase0376.no_ordered_weight_graph
            ·
              have he : j=377 := by omega
              subst j
              apply representative_graph_transport 377 (by decide)
              exact GroupedCase0377.no_ordered_weight_graph
          ·
            by_cases h379 : j<379
            ·
              have he : j=378 := by omega
              subst j
              apply representative_graph_transport 378 (by decide)
              exact GroupedCase0378.no_ordered_weight_graph
            ·
              have he : j=379 := by omega
              subst j
              apply representative_graph_transport 379 (by decide)
              exact GroupedCase0379.no_ordered_weight_graph
        ·
          by_cases h382 : j<382
          ·
            by_cases h381 : j<381
            ·
              have he : j=380 := by omega
              subst j
              apply representative_graph_transport 380 (by decide)
              exact GroupedCase0380.no_ordered_weight_graph
            ·
              have he : j=381 := by omega
              subst j
              apply representative_graph_transport 381 (by decide)
              exact GroupedCase0381.no_ordered_weight_graph
          ·
            by_cases h383 : j<383
            ·
              have he : j=382 := by omega
              subst j
              apply representative_graph_transport 382 (by decide)
              exact GroupedCase0382.no_ordered_weight_graph
            ·
              have he : j=383 := by omega
              subst j
              apply representative_graph_transport 383 (by decide)
              exact GroupedCase0383.no_ordered_weight_graph
#print axioms no_saved_graphs_group005
end TanukiP62.SavedGraphCaseDispatch
