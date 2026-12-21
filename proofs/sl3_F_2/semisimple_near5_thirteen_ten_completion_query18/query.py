"""Full ordinary18 tensor queries for the balanced SEM13 selected-ten branch.

The fourteen outside parameters are shared across all five outside terms.
All thirteen selected factor extensions remain free. This module asserts no
case exclusion or completed encoder/case-cover formalization.
"""
from functools import lru_cache
import hashlib
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
GADGET = HERE.parent / "semisimple_minimal12_six_completion_query18/query.py"
GADGET_SHA = "c19d92e231389e45dc1c5ac28c5fa533f9293f1d992757ed653f7a501725e20e"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert sha(GADGET) == GADGET_SHA
spec = importlib.util.spec_from_file_location("frozen_full_tensor_gadgets", GADGET)
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)
CNF = G.CNF
dot, lin, tensor_bits = G.dot, G.lin, G.tensor_bits


@lru_cache(maxsize=1)
def load_input():
    data = json.loads((HERE / "input.json").read_text())
    assert data["query_source_sha256"] == sha(Path(__file__))
    for name, digest in data["dependencies"].items():
        assert sha(ROOT/name) == digest, name
    return data


def factor_expressions(profile, frame):
    """Each physical coordinate is an affine form in all248 free bits.

    Bit0 is the constant; bit(k+1) is coefficient parameter k. First fourteen
    parameters are a,d; each selected slot then has A7,B4,C7 parameters.
    """
    data = load_input()
    assert type(profile) is int and 0 <= profile < 309
    assert type(frame) is int and 0 <= frame < 168
    normal = data["canonical_outside_normal_form"]
    annx, annW = normal["Annx_basis7"], normal["AnnW_basis"]
    def vector(basis, start, offset=0):
        return [((offset >> i) & 1) ^ sum(1 << (start+j+1)
                for j, b in enumerate(basis) if b >> i & 1) for i in range(8)]
    a = vector(annx, 0, normal["a_origin"])
    d = vector(annx, 7)
    first = data["selected_profiles309"][profile]
    result = []
    for t, restriction in enumerate(first):
        start = 14 + 18*t
        result.append([vector(annx, start),
                       vector(annW, start+7, lin(data["W_basis"], restriction)),
                       vector(annx, start+11)])
    record = normal["all168_binary_fiveframe_records"][frame]
    for b, u in zip(record["full_B_columns5"], record["canonical_u_columns5"]):
        result.append([[a[i] ^ ((u >> i) & 1) for i in range(8)],
                       [(b >> i) & 1 for i in range(8)],
                       [a[i] ^ d[i] ^ ((u >> i) & 1) for i in range(8)]])
    assert len(result) == 18 and all(len(t) == 3 for t in result)
    assert all(0 <= v < 1 << 249 for t in result for f in t for v in f)
    return result


def terms_from_coefficients(expressions, bits):
    assert 0 <= bits < 1 << 248
    return [tuple(sum(((v & 1) ^ ((v >> 1) & bits).bit_count() % 2) << i
                      for i, v in enumerate(f)) for f in t) for t in expressions]


def threshold(q, literals, minimum):
    """Exact dynamic-programming threshold with full equivalence gates."""
    values = [1] + [-1]*minimum
    for literal in literals:
        values = [1] + [-q.AND(-values[k], -q.AND(values[k-1], literal))
                        for k in range(1, minimum+1)]
    return values[minimum]


def encode_case(profile, frame, *, target=None, inside_nine=False):
    data = load_input()
    q = G.Query()
    q.params = {"profile": profile, "frame": frame, "inside_nine": inside_nine}
    q.expressions = factor_expressions(profile, frame)
    coefficients = [q.free() for _ in range(248)]
    def raw(expression):
        return q.parity(([1] if expression & 1 else []) +
            [v for j, v in enumerate(coefficients) if expression >> (j+1) & 1])
    q.raw_literals = [[[raw(v) for v in f] for f in t] for t in q.expressions]
    q.derived_units = []
    if inside_nine:
        point = data["regular_pair"][0]
        for mode in (0, 2):
            active = [q.parity([q.raw_literals[t][mode][i] for i in range(8)
                                if point >> i & 1]) for t in range(13)]
            q.derived_units.append(threshold(q, active, 9))
    q.derived_unit_start = len(q.clauses)
    q.clauses.extend((v,) for v in q.derived_units)
    q.target_is_actual = target is None
    q.input_sha256 = sha(HERE / "input.json")
    q.query_source_sha256 = data["query_source_sha256"]
    G.add_tensor_equations(q, data["actual_tau512"] if target is None else target)
    assert len(q.coefficient_variables) == 248
    return q


def verify_model(q, model, *, include_hash=True):
    if not isinstance(model, dict):
        model = {abs(v): v > 0 for v in model if v}
    assert set(range(1, q.nvars+1)) <= set(model) and model[1]
    val = lambda literal: bool(model[abs(literal)]) == (literal > 0)
    assert all(any(val(v) for v in clause) for clause in q.clauses)
    bits = sum(bool(model[v]) << j for j, v in enumerate(q.coefficient_variables))
    terms = [tuple(sum(val(v) << i for i, v in enumerate(f)) for f in t)
             for t in q.raw_literals]
    assert terms == terms_from_coefficients(q.expressions, bits)
    assert tensor_bits(terms) == q.target
    data = load_input()
    first = data["selected_profiles309"][q.params["profile"]]
    W = data["W_basis"]
    assert [sum(dot(b, w) << i for i, w in enumerate(W))
            for a, b, c in terms[:13]] == first
    assert all(not any(dot(b, w) for w in W) for a, b, c in terms[13:])
    assert sum(dot(b, 64) for a, b, c in terms) == 10
    assert all(not dot(a, 64) and not dot(c, 64) for a, b, c in terms[:13])
    assert all(dot(a, 64) and dot(c, 64) for a, b, c in terms[13:])
    if q.params["inside_nine"]:
        point = data["regular_pair"][0]
        assert all(sum(dot(t[mode], point) for t in terms[:13]) >= 9 for mode in (0, 2))
    return dict(status="MODEL_FULL512_PASS", terms=terms, variables=q.nvars,
                clauses=len(q.clauses), factor_coordinates=248,
                cnf_sha256=q.cnf_hash() if include_hash else None,
                target_is_actual=q.target_is_actual,
                inside_nine=q.params["inside_nine"])


def retarget(q, target):
    """Synthetic controls change only512 labelled target units; guards retained."""
    import copy
    result = copy.copy(q)
    result.clauses = q.clauses[:q.equation_clause_start] + [
        (v if target >> i & 1 else -v,) for i, v in enumerate(q.output_literals)]
    result.target = target
    result.target_is_actual = False
    return result
