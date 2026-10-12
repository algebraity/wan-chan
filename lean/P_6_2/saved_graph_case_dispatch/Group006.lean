import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.output_graph_branch_cover_verification.GroupedCaseRows006
open TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_saved_graphs_group006 : SavedGraphsExcludedOn 384 448 := by
  intro j hlo hhi
  by_cases h416 : j<416
  ·
    by_cases h400 : j<400
    ·
      by_cases h392 : j<392
      ·
        by_cases h388 : j<388
        ·
          by_cases h386 : j<386
          ·
            by_cases h385 : j<385
            ·
              have he : j=384 := by omega
              subst j
              apply representative_graph_transport 384 (by decide)
              exact GroupedCase0384.no_ordered_weight_graph
            ·
              have he : j=385 := by omega
              subst j
              apply representative_graph_transport 385 (by decide)
              exact GroupedCase0385.no_ordered_weight_graph
          ·
            by_cases h387 : j<387
            ·
              have he : j=386 := by omega
              subst j
              apply representative_graph_transport 386 (by decide)
              exact GroupedCase0386.no_ordered_weight_graph
            ·
              have he : j=387 := by omega
              subst j
              apply representative_graph_transport 387 (by decide)
              exact GroupedCase0387.no_ordered_weight_graph
        ·
          by_cases h390 : j<390
          ·
            by_cases h389 : j<389
            ·
              have he : j=388 := by omega
              subst j
              apply representative_graph_transport 388 (by decide)
              exact GroupedCase0388.no_ordered_weight_graph
            ·
              have he : j=389 := by omega
              subst j
              apply representative_graph_transport 389 (by decide)
              exact GroupedCase0389.no_ordered_weight_graph
          ·
            by_cases h391 : j<391
            ·
              have he : j=390 := by omega
              subst j
              apply representative_graph_transport 390 (by decide)
              exact GroupedCase0390.no_ordered_weight_graph
            ·
              have he : j=391 := by omega
              subst j
              apply representative_graph_transport 391 (by decide)
              exact GroupedCase0391.no_ordered_weight_graph
      ·
        by_cases h396 : j<396
        ·
          by_cases h394 : j<394
          ·
            by_cases h393 : j<393
            ·
              have he : j=392 := by omega
              subst j
              apply representative_graph_transport 392 (by decide)
              exact GroupedCase0392.no_ordered_weight_graph
            ·
              have he : j=393 := by omega
              subst j
              apply representative_graph_transport 393 (by decide)
              exact GroupedCase0393.no_ordered_weight_graph
          ·
            by_cases h395 : j<395
            ·
              have he : j=394 := by omega
              subst j
              apply representative_graph_transport 394 (by decide)
              exact GroupedCase0394.no_ordered_weight_graph
            ·
              have he : j=395 := by omega
              subst j
              apply representative_graph_transport 395 (by decide)
              exact GroupedCase0395.no_ordered_weight_graph
        ·
          by_cases h398 : j<398
          ·
            by_cases h397 : j<397
            ·
              have he : j=396 := by omega
              subst j
              apply representative_graph_transport 396 (by decide)
              exact GroupedCase0396.no_ordered_weight_graph
            ·
              have he : j=397 := by omega
              subst j
              apply representative_graph_transport 397 (by decide)
              exact GroupedCase0397.no_ordered_weight_graph
          ·
            by_cases h399 : j<399
            ·
              have he : j=398 := by omega
              subst j
              apply representative_graph_transport 398 (by decide)
              exact GroupedCase0398.no_ordered_weight_graph
            ·
              have he : j=399 := by omega
              subst j
              apply representative_graph_transport 399 (by decide)
              exact GroupedCase0399.no_ordered_weight_graph
    ·
      by_cases h408 : j<408
      ·
        by_cases h404 : j<404
        ·
          by_cases h402 : j<402
          ·
            by_cases h401 : j<401
            ·
              have he : j=400 := by omega
              subst j
              apply representative_graph_transport 400 (by decide)
              exact GroupedCase0400.no_ordered_weight_graph
            ·
              have he : j=401 := by omega
              subst j
              apply representative_graph_transport 401 (by decide)
              exact GroupedCase0401.no_ordered_weight_graph
          ·
            by_cases h403 : j<403
            ·
              have he : j=402 := by omega
              subst j
              apply representative_graph_transport 402 (by decide)
              exact GroupedCase0402.no_ordered_weight_graph
            ·
              have he : j=403 := by omega
              subst j
              apply representative_graph_transport 403 (by decide)
              exact GroupedCase0403.no_ordered_weight_graph
        ·
          by_cases h406 : j<406
          ·
            by_cases h405 : j<405
            ·
              have he : j=404 := by omega
              subst j
              apply representative_graph_transport 404 (by decide)
              exact GroupedCase0404.no_ordered_weight_graph
            ·
              have he : j=405 := by omega
              subst j
              apply representative_graph_transport 405 (by decide)
              exact GroupedCase0405.no_ordered_weight_graph
          ·
            by_cases h407 : j<407
            ·
              have he : j=406 := by omega
              subst j
              apply representative_graph_transport 406 (by decide)
              exact GroupedCase0406.no_ordered_weight_graph
            ·
              have he : j=407 := by omega
              subst j
              apply representative_graph_transport 407 (by decide)
              exact GroupedCase0407.no_ordered_weight_graph
      ·
        by_cases h412 : j<412
        ·
          by_cases h410 : j<410
          ·
            by_cases h409 : j<409
            ·
              have he : j=408 := by omega
              subst j
              apply representative_graph_transport 408 (by decide)
              exact GroupedCase0408.no_ordered_weight_graph
            ·
              have he : j=409 := by omega
              subst j
              apply representative_graph_transport 409 (by decide)
              exact GroupedCase0409.no_ordered_weight_graph
          ·
            by_cases h411 : j<411
            ·
              have he : j=410 := by omega
              subst j
              apply representative_graph_transport 410 (by decide)
              exact GroupedCase0410.no_ordered_weight_graph
            ·
              have he : j=411 := by omega
              subst j
              apply representative_graph_transport 411 (by decide)
              exact GroupedCase0411.no_ordered_weight_graph
        ·
          by_cases h414 : j<414
          ·
            by_cases h413 : j<413
            ·
              have he : j=412 := by omega
              subst j
              apply representative_graph_transport 412 (by decide)
              exact GroupedCase0412.no_ordered_weight_graph
            ·
              have he : j=413 := by omega
              subst j
              apply representative_graph_transport 413 (by decide)
              exact GroupedCase0413.no_ordered_weight_graph
          ·
            by_cases h415 : j<415
            ·
              have he : j=414 := by omega
              subst j
              apply representative_graph_transport 414 (by decide)
              exact GroupedCase0414.no_ordered_weight_graph
            ·
              have he : j=415 := by omega
              subst j
              apply representative_graph_transport 415 (by decide)
              exact GroupedCase0415.no_ordered_weight_graph
  ·
    by_cases h432 : j<432
    ·
      by_cases h424 : j<424
      ·
        by_cases h420 : j<420
        ·
          by_cases h418 : j<418
          ·
            by_cases h417 : j<417
            ·
              have he : j=416 := by omega
              subst j
              apply representative_graph_transport 416 (by decide)
              exact GroupedCase0416.no_ordered_weight_graph
            ·
              have he : j=417 := by omega
              subst j
              apply representative_graph_transport 417 (by decide)
              exact GroupedCase0417.no_ordered_weight_graph
          ·
            by_cases h419 : j<419
            ·
              have he : j=418 := by omega
              subst j
              apply representative_graph_transport 418 (by decide)
              exact GroupedCase0418.no_ordered_weight_graph
            ·
              have he : j=419 := by omega
              subst j
              apply representative_graph_transport 419 (by decide)
              exact GroupedCase0419.no_ordered_weight_graph
        ·
          by_cases h422 : j<422
          ·
            by_cases h421 : j<421
            ·
              have he : j=420 := by omega
              subst j
              apply representative_graph_transport 420 (by decide)
              exact GroupedCase0420.no_ordered_weight_graph
            ·
              have he : j=421 := by omega
              subst j
              apply representative_graph_transport 421 (by decide)
              exact GroupedCase0421.no_ordered_weight_graph
          ·
            by_cases h423 : j<423
            ·
              have he : j=422 := by omega
              subst j
              apply representative_graph_transport 422 (by decide)
              exact GroupedCase0422.no_ordered_weight_graph
            ·
              have he : j=423 := by omega
              subst j
              apply representative_graph_transport 423 (by decide)
              exact GroupedCase0423.no_ordered_weight_graph
      ·
        by_cases h428 : j<428
        ·
          by_cases h426 : j<426
          ·
            by_cases h425 : j<425
            ·
              have he : j=424 := by omega
              subst j
              apply representative_graph_transport 424 (by decide)
              exact GroupedCase0424.no_ordered_weight_graph
            ·
              have he : j=425 := by omega
              subst j
              apply representative_graph_transport 425 (by decide)
              exact GroupedCase0425.no_ordered_weight_graph
          ·
            by_cases h427 : j<427
            ·
              have he : j=426 := by omega
              subst j
              apply representative_graph_transport 426 (by decide)
              exact GroupedCase0426.no_ordered_weight_graph
            ·
              have he : j=427 := by omega
              subst j
              apply representative_graph_transport 427 (by decide)
              exact GroupedCase0427.no_ordered_weight_graph
        ·
          by_cases h430 : j<430
          ·
            by_cases h429 : j<429
            ·
              have he : j=428 := by omega
              subst j
              apply representative_graph_transport 428 (by decide)
              exact GroupedCase0428.no_ordered_weight_graph
            ·
              have he : j=429 := by omega
              subst j
              apply representative_graph_transport 429 (by decide)
              exact GroupedCase0429.no_ordered_weight_graph
          ·
            by_cases h431 : j<431
            ·
              have he : j=430 := by omega
              subst j
              apply representative_graph_transport 430 (by decide)
              exact GroupedCase0430.no_ordered_weight_graph
            ·
              have he : j=431 := by omega
              subst j
              apply representative_graph_transport 431 (by decide)
              exact GroupedCase0431.no_ordered_weight_graph
    ·
      by_cases h440 : j<440
      ·
        by_cases h436 : j<436
        ·
          by_cases h434 : j<434
          ·
            by_cases h433 : j<433
            ·
              have he : j=432 := by omega
              subst j
              apply representative_graph_transport 432 (by decide)
              exact GroupedCase0432.no_ordered_weight_graph
            ·
              have he : j=433 := by omega
              subst j
              apply representative_graph_transport 433 (by decide)
              exact GroupedCase0433.no_ordered_weight_graph
          ·
            by_cases h435 : j<435
            ·
              have he : j=434 := by omega
              subst j
              apply representative_graph_transport 434 (by decide)
              exact GroupedCase0434.no_ordered_weight_graph
            ·
              have he : j=435 := by omega
              subst j
              apply representative_graph_transport 435 (by decide)
              exact GroupedCase0435.no_ordered_weight_graph
        ·
          by_cases h438 : j<438
          ·
            by_cases h437 : j<437
            ·
              have he : j=436 := by omega
              subst j
              apply representative_graph_transport 436 (by decide)
              exact GroupedCase0436.no_ordered_weight_graph
            ·
              have he : j=437 := by omega
              subst j
              apply representative_graph_transport 437 (by decide)
              exact GroupedCase0437.no_ordered_weight_graph
          ·
            by_cases h439 : j<439
            ·
              have he : j=438 := by omega
              subst j
              apply representative_graph_transport 438 (by decide)
              exact GroupedCase0438.no_ordered_weight_graph
            ·
              have he : j=439 := by omega
              subst j
              apply representative_graph_transport 439 (by decide)
              exact GroupedCase0439.no_ordered_weight_graph
      ·
        by_cases h444 : j<444
        ·
          by_cases h442 : j<442
          ·
            by_cases h441 : j<441
            ·
              have he : j=440 := by omega
              subst j
              apply representative_graph_transport 440 (by decide)
              exact GroupedCase0440.no_ordered_weight_graph
            ·
              have he : j=441 := by omega
              subst j
              apply representative_graph_transport 441 (by decide)
              exact GroupedCase0441.no_ordered_weight_graph
          ·
            by_cases h443 : j<443
            ·
              have he : j=442 := by omega
              subst j
              apply representative_graph_transport 442 (by decide)
              exact GroupedCase0442.no_ordered_weight_graph
            ·
              have he : j=443 := by omega
              subst j
              apply representative_graph_transport 443 (by decide)
              exact GroupedCase0443.no_ordered_weight_graph
        ·
          by_cases h446 : j<446
          ·
            by_cases h445 : j<445
            ·
              have he : j=444 := by omega
              subst j
              apply representative_graph_transport 444 (by decide)
              exact GroupedCase0444.no_ordered_weight_graph
            ·
              have he : j=445 := by omega
              subst j
              apply representative_graph_transport 445 (by decide)
              exact GroupedCase0445.no_ordered_weight_graph
          ·
            by_cases h447 : j<447
            ·
              have he : j=446 := by omega
              subst j
              apply representative_graph_transport 446 (by decide)
              exact GroupedCase0446.no_ordered_weight_graph
            ·
              have he : j=447 := by omega
              subst j
              apply representative_graph_transport 447 (by decide)
              exact GroupedCase0447.no_ordered_weight_graph
#print axioms no_saved_graphs_group006
end TanukiP62.SavedGraphCaseDispatch
