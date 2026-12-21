"""Preparation controls for complete balanced SEM13 k10 completion queries.

Synthetic targets calibrate the encoder; they are not actual rank18 witnesses.
No SAT solver is invoked here.
"""
import argparse
from itertools import product
import json
from pathlib import Path
import time

import prepare
import query as Q

HERE = Path(__file__).resolve().parent


def direct_terms(data, profile, frame, mask):
    normal = data["canonical_outside_normal_form"]
    X, N = normal["Annx_basis7"], normal["AnnW_basis"]
    a = normal["a_origin"] ^ Q.lin(X, mask & 127)
    d = Q.lin(X, (mask >> 7) & 127)
    terms = []
    for t, first in enumerate(data["selected_profiles309"][profile]):
        start = 14+18*t
        terms.append((Q.lin(X, (mask >> start) & 127),
                      Q.lin(data["W_basis"], first) ^ Q.lin(N, (mask >> (start+7)) & 15),
                      Q.lin(X, (mask >> (start+11)) & 127)))
    frame = normal["all168_binary_fiveframe_records"][frame]
    terms.extend((a ^ u, b, a ^ d ^ u) for u, b in
                 zip(frame["canonical_u_columns5"], frame["full_B_columns5"]))
    return terms


def geometry(data):
    # Actual coefficients from the fixed trace-zero 3x3 matrix basis.
    basis = [2, 4, 8, 32, 64, 128, 17, 272]
    def mul(a, b):
        return sum((sum((a >> (3*i+k) & 1)*(b >> (3*k+j) & 1)
                        for k in range(3)) % 2) << (3*i+j)
                   for i, j in product(range(3), repeat=2))
    def tau(a, b, c):
        return ((mul(mul(a, b) ^ mul(b, a), c) & 273).bit_count() % 2)
    target = sum(tau(a, b, c) << (64*i+8*j+k)
                 for i, a in enumerate(basis) for j, b in enumerate(basis)
                 for k, c in enumerate(basis))
    assert target == data["actual_tau512"]
    def actual(a, b, c):
        return tau(Q.lin(basis, a), Q.lin(basis, b), Q.lin(basis, c))
    transports = data["all28_actual_SEM_normalizations"]
    assert len(transports) == len({r["point"] for r in transports}) == 28
    for row in transports:
        images = row["images"]
        assert len({Q.lin(images, v) for v in range(256)}) == 256
        assert Q.lin(images, 64) == row["point"]
        assert all(actual(images[i], images[j], images[k]) ==
                   actual(1 << i, 1 << j, 1 << k)
                   for i, j, k in product(range(8), repeat=3))
    assert prepare.build() == data
    return dict(actual_tensor_cells=512, actual_normalizations=28,
                count_candidates=62720, selected_profiles=309,
                outside_frames=168, raw_parameter_cases=51912)


def layouts(data):
    # Exhaust all joint cases with mixed coefficients. The literal affine
    # coordinate formulas retain all248 parameters; the independent audit
    # separately rebuilds their symbolic coefficient lists.
    masks = [int.from_bytes(bytes(range(31)), "little"),
             int.from_bytes(bytes(255-i for i in range(31)), "little")]
    count = 0
    for profile, frame in product(range(309), range(168)):
        forms = Q.factor_expressions(profile, frame)
        for mask in masks:
            assert Q.terms_from_coefficients(forms, mask) == direct_terms(data, profile, frame, mask)
        count += 1
    return dict(complete_joint_layouts=count, mixed_full_factor_controls=2*count,
                factor_coordinates=248, zero_and_repeated_factors_retained=True)


def controls(data):
    cases = [(p, 0) for p in range(309)] + [(0, f) for f in range(1, 168)]
    assert len(cases) == len(set(cases)) == 476
    manifests, clauses, models = [], 0, 0
    for index, (profile, frame) in enumerate(cases):
        query = Q.encode_case(profile, frame)
        targets = []
        for mask in (0, (1 << 248)-1):
            terms = direct_terms(data, profile, frame, mask)
            target = Q.tensor_bits(terms)
            result = Q.verify_model(Q.retarget(query, target), query.intended_model(mask), include_hash=False)
            assert result["terms"] == terms
            clauses += len(query.clauses)
            models += 1
            targets.append(str(target))
        manifests.append(dict(profile=profile, frame=frame, variables=query.nvars,
                              clauses=len(query.clauses), cnf_sha256=query.cnf_hash(),
                              synthetic_targets=targets))
        if index % 100 == 99:
            print("CONTROL_CASES", index+1, flush=True)
    # Complete threshold truth table, including every false case.
    counter = Q.CNF()
    raw = [counter.free() for _ in range(13)]
    threshold = Q.threshold(counter, raw, 9)
    for mask in range(1 << 13):
        model = counter.intended_model(mask)
        val = lambda literal: model[abs(literal)] == (literal > 0)
        assert val(threshold) == (mask.bit_count() >= 9)
        assert all(any(val(v) for v in clause) for clause in counter.clauses)
    guarded = Q.encode_case(0, 0, inside_nine=True)
    mask = (1 << 248)-1
    terms = direct_terms(data, 0, 0, mask)
    Q.verify_model(Q.retarget(guarded, Q.tensor_bits(terms)), guarded.intended_model(mask), include_hash=False)
    zero_model = guarded.intended_model(0)
    assert all(not zero_model[abs(v)] == (v > 0) for v in guarded.derived_units)
    # Genuine rank19 calibration of exactly the same inherited AND/XOR/
    # parity gadget, independent of the balanced branch normal form.
    genuine, model = Q.G.generic_tau19_control()
    witness = Q.G.verify_model(genuine, model)
    assert witness["terms"] == [tuple(t) for t in data["actual_tau19_terms"]]
    (HERE/"controlled_instance_manifest.json").write_text(json.dumps(manifests, indent=2)+"\n")
    return dict(controlled_actual_queries=476, synthetic_models=models,
                synthetic_clauses_checked=clauses, all13_bit_counter_inputs=8192,
                guarded_positive_synthetic_control=True, guarded_zero_negative_control=True,
                genuine19_gadget_variables=genuine.nvars,
                genuine19_gadget_clauses=len(genuine.clauses),
                manifest_sha256=Q.sha(HERE/"controlled_instance_manifest.json"))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--layouts", action="store_true")
    parser.add_argument("--controls", action="store_true")
    args = parser.parse_args()
    tick = time.monotonic()
    data = Q.load_input()
    if args.layouts:
        mode, details = "layouts", layouts(data)
    elif args.controls:
        mode, details = "controls", controls(data)
    else:
        mode, details = "geometry", geometry(data)
    report = dict(status="BALANCED_SEM13_TEN_QUERY_"+mode.upper()+"_PREPARATION_PASS",
                  mode=mode, input_sha256=Q.sha(HERE/"input.json"),
                  query_source_sha256=Q.sha(HERE/"query.py"),
                  verifier_sha256=Q.sha(Path(__file__)), details=details,
                  solver_calls=0, independent_review_pending=True,
                  actual_Lean_encoder_and_case_cover_pending=True,
                  full_case_cover_refuted=False, global_rank_claim=None,
                  seconds=time.monotonic()-tick)
    (HERE/f"verification_{mode}.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
