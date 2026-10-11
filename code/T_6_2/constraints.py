#!/usr/bin/env python3
"""Reviewable T6/r13 packet generators; approval is a separate audit step."""
import hashlib
import importlib.util
from itertools import combinations
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "code/C_6_2"))
from encode import CNF, encode

_spec = importlib.util.spec_from_file_location(
    "wan_chan_shared_comparator", ROOT / "code/C_6_2/constraints.py")
_shared = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_shared)
ordered = _shared.ordered


def truncated_tensor(n=6):
    return [[[int(i + j == k) for k in range(n)] for j in range(n)]
            for i in range(n)]


def inputs(starting_variables):
    base, factors = encode(6, 13, truncated_tensor())
    if starting_variables < base.variables:
        raise ValueError("packet cannot overwrite base auxiliaries")
    extra = CNF()
    extra.variables = starting_variables
    return extra, factors


def packet(name, extra, starting_variables, artifacts, approved):
    if approved and (not artifacts or
                     not all((ROOT / path).is_file() for path in artifacts)):
        raise ValueError("approval requires reviewed formal artifacts")
    return {"name": name, "dimension": 6, "rank": 13,
            "tensor": "truncated", "input_variables": starting_variables,
            "variables": extra.variables, "clauses": extra.clauses,
            "lean_verified": approved, "lean_artifacts": list(artifacts),
            "lean_artifact_sha256": {
                path: hashlib.sha256((ROOT / path).read_bytes()).hexdigest()
                for path in artifacts}}


def normalization_packet(starting_variables, artifacts=(), *, approved=False):
    """Select term zero; order only terms 1..12, allowing repeated masks."""
    extra, (first, second, output) = inputs(starting_variables)
    for i, variable in enumerate(first[0]):
        extra.add(variable if i == 5 else -variable)
    extra.add(second[0][0])
    extra.add(*output[0])
    for s in range(1, 12):
        ordered(extra, first[s], first[s + 1])
    return packet("unit_first_form_normalization_and_tail_order", extra,
                  starting_variables, artifacts, approved)


def coupled_support_packet(starting_variables, artifacts=(), *, approved=False,
                           tail_only=False):
    """At least eight terms survive restriction of BOTH inputs to powers0..3.

    Each flag is exactly (OR first low4) AND (OR second low4). The two
    negative clauses force each nonzero word when the flag is true; the
    sixteen positive clauses force the flag whenever both words are nonzero.
    Every six-subset of thirteen flags contains a true flag iff at least
    eight flags are true. After the selected first word is fixed to32,
    term0 cannot survive; tail_only uses twelve flags and five-subsets.
    """
    extra, (first, second, _) = inputs(starting_variables)
    flags = []
    indices = list(range(1 if tail_only else 0, 13))
    for s in indices:
        flag = extra.new()
        flags.append(flag)
        extra.add(-flag, *first[s][:4])
        extra.add(-flag, *second[s][:4])
        for a in first[s][:4]:
            for b in second[s][:4]:
                extra.add(flag, -a, -b)
    for subset in combinations(flags, len(flags) - 8 + 1):
        extra.add(*subset)
    result = packet("local_factor_restriction_coupled_support", extra,
                    starting_variables, artifacts, approved)
    result["counted_terms"] = indices
    result["minimum_true_count"] = 8
    result["requires_selected_first_mask_32"] = tail_only
    return result


def calibrate_coupled_flags(count=13):
    """Check all word/flag assignments and all13-flag count assignments."""
    for a in range(16):
        for b in range(16):
            for flag in (False, True):
                av = [bool(a & (1 << i)) for i in range(4)]
                bv = [bool(b & (1 << i)) for i in range(4)]
                accepted = ((not flag or any(av)) and
                            (not flag or any(bv)) and
                            all(flag or not x or not y for x in av for y in bv))
                if accepted != (flag == (a != 0 and b != 0)):
                    raise AssertionError("coupled-membership clause mismatch")
    if count not in (12, 13):
        raise ValueError("reviewed counts are twelve or thirteen")
    subsets = list(combinations(range(count), count - 8 + 1))
    for mask in range(1 << count):
        accepted = all(any(mask & (1 << i) for i in subset)
                       for subset in subsets)
        if accepted != (mask.bit_count() >= 8):
            raise AssertionError("count-subset clause mismatch")
    return {"word_flag_assignments": 512, "count_assignments": 1 << count,
            "positive_subsets": len(subsets), "status": "CHECKED",
            "scope": "Boolean encoding only; no analytic approval or rank result"}


def monomial_weights_packet(starting_variables, artifacts=(), *, approved=False):
    """All eighteen coordinate counts on the full thirteen labeled terms.

    First/second coordinate i has at least6-i true values, output coordinate
    k has at leastk+1. Every(14-minimum)-subset must contain a true literal.
    No selected-term assumption, fresh variables or input-slot equality.
    """
    extra, factors = inputs(starting_variables)
    counts = []
    for slot, family in enumerate(factors):
        for coordinate in range(6):
            minimum = 6 - coordinate if slot < 2 else coordinate + 1
            variables = [family[s][coordinate] for s in range(13)]
            for subset in combinations(variables, 14 - minimum):
                extra.add(*subset)
            counts.append({"slot": slot, "coordinate": coordinate,
                           "minimum_true_count": minimum})
    result = packet("monomial_slot_weights", extra, starting_variables,
                    artifacts, approved)
    result["coordinate_minimum_counts"] = counts
    return result


def socle_split_packet(starting_variables, artifacts=(), *, approved=False):
    """Canonical term zero(32,1,32) and zero high bit in every tail alpha.

    This is a separate existence normalization, requiring selected alpha32
    and a proof of socle-slice replacement followed by whole-tail sorting.
    It is not asserted to be an isotopy of each individual original term.
    """
    extra, (first, second, output) = inputs(starting_variables)
    for i in range(1, 6):
        extra.add(-second[0][i])
    for i in range(6):
        extra.add(output[0][i] if i == 5 else -output[0][i])
    for s in range(1, 13):
        extra.add(-first[s][5])
    result = packet("canonical_socle_slice_and_tail_restriction", extra,
                    starting_variables, artifacts, approved)
    result["requires_selected_first_mask_32"] = True
    result["requires_tail_resorting_in_existence_proof"] = True
    return result


def ker_a2_exclusion_packet(starting_variables, artifacts=(), *, approved=False):
    """Necessary factor exclusions from the closed full-formula support bound.

    Each six-literal clause excludes precisely one unsigned coefficient mask.
    All thirteen positions and all three independent factors are included.
    """
    extra, factors = inputs(starting_variables)
    forbidden = [[0, 4, 5, 6, 7], [0, 4, 5, 6, 7], [0, 8, 24, 40, 56]]
    for family, masks in zip(factors, forbidden):
        for word in family:
            for mask in masks:
                extra.add(*(variable if not (mask & (1 << i)) else -variable
                            for i, variable in enumerate(word)))
    result = packet("ker_a2_necessary_factor_exclusions", extra,
                    starting_variables, artifacts, approved)
    result["forbidden_masks"] = forbidden
    return result


def tail_subspace_pair_packet(starting_variables, artifacts=(), *, approved=False):
    """Every pair of canonical first tails is active on two proved subspaces.

    The first parent uses coordinates0,1,3. The second uses coordinates0,1
    and the XOR of3,4; its four clauses exclude both equal-bit patterns.
    The existing selected alpha32 and zero top first-tail bits are required.
    """
    extra, (first, _, _) = inputs(starting_variables)
    for s, t in combinations(range(1, 13), 2):
        extra.add(first[s][0], first[s][1], first[s][3],
                  first[t][0], first[t][1], first[t][3])
        for e in (False, True):
            for f in (False, True):
                extra.add(first[s][0], first[s][1], first[t][0], first[t][1],
                          -first[s][3] if e else first[s][3],
                          -first[s][4] if e else first[s][4],
                          -first[t][3] if f else first[t][3],
                          -first[t][4] if f else first[t][4])
    result = packet("canonical_tail_subspace_pair_clauses", extra,
                    starting_variables, artifacts, approved)
    result["requires_selected_first_mask_32"] = True
    result["requires_zero_top_first_tail_bits"] = True
    result["counted_terms"] = list(range(1, 13))
    return result


def bilateral_socle_packet(starting_variables, artifacts=(), *, approved=False):
    """Canonical second term(1,32,32) and zero remaining second top bits.

    This existence normalization requires the earlier canonical first term
    and a joint proof preserving the old whole-tail ordering and packets.
    The top first bit at term1 is already fixed by the first normalization.
    """
    extra, (first, second, output) = inputs(starting_variables)
    for i in range(5):
        extra.add(first[1][i] if i == 0 else -first[1][i])
    for i in range(6):
        extra.add(second[1][i] if i == 5 else -second[1][i])
        extra.add(output[1][i] if i == 5 else -output[1][i])
    for s in range(2, 13):
        extra.add(-second[s][5])
    result = packet("bilateral_canonical_socle_normalization", extra,
                    starting_variables, artifacts, approved)
    result["requires_canonical_first_socle_packet"] = True
    result["requires_joint_packet_existence_proof"] = True
    return result


def all_nonzero_contraction_packet(starting_variables, artifacts=(), *, approved=False):
    """Nonmonomial evaluation counts; singleton counts are in packet three.

    Increasing selected bits define a parity with exactly popcount(mask)-1
    XOR gates. Every count uses all thirteen positions without assuming a
    canonical selected term. Final flag allocation is retained for reuse.
    """
    extra, factors = inputs(starting_variables)
    evaluations = []
    for slot, family in enumerate(factors):
        for mask in range(1, 64):
            if mask.bit_count() == 1:
                continue
            selected = [i for i in range(6) if mask & (1 << i)]
            minimum = (6 - ((mask & -mask).bit_length() - 1)
                       if slot < 2 else mask.bit_length())
            flags = []
            for word in family:
                flag = word[selected[0]]
                for bit in selected[1:]:
                    flag = extra.xor(flag, word[bit])
                flags.append(flag)
            for subset in combinations(flags, 14 - minimum):
                extra.add(*subset)
            evaluations.append({"slot": slot, "mask": mask,
                                "minimum_true_count": minimum, "flags": flags})
    result = packet("all_nonzero_contraction_support_counts", extra,
                    starting_variables, artifacts, approved)
    result["evaluations"] = evaluations
    result["singleton_counts_already_in_monomial_packet"] = True
    return result


def bilateral_output_weights_packet(starting_variables, contraction_evaluations,
                                    artifacts=(), *, approved=False):
    """Five active residual outputs for sixteen invertible Hankel contractions.

    Reuse the exact previously allocated output parity flags. Both canonical
    terms are prerequisites; only the eleven positions2..12 are counted.
    """
    extra, _ = inputs(starting_variables)
    masks = [33, 35, 37, 39, 41, 43, 45, 47,
             48, 50, 53, 55, 57, 59, 60, 62]
    outputs = {entry["mask"]: entry["flags"] for entry in contraction_evaluations
               if entry["slot"] == 2}
    for mask in masks:
        flags = outputs[mask]
        if len(flags) != 13 or any(type(v) is not int or not 0 < v <= starting_variables
                                   for v in flags):
            raise ValueError("output counts require the actual earlier parity flags")
        for subset in combinations(flags[2:], 7):
            extra.add(*subset)
    result = packet("bilateral_residual_output_support_counts", extra,
                    starting_variables, artifacts, approved)
    result["output_masks"] = masks
    result["counted_terms"] = list(range(2, 13))
    result["minimum_true_count"] = 5
    result["requires_bilateral_socle_packet"] = True
    result["requires_existing_output_parity_flags"] = True
    return result


def minimal_socle_pairs_packet(starting_variables, artifacts=(), *, approved=False):
    """A minimal length13 formula cannot merge a term with either fixed term.

    Exclude tail(beta,gamma)=(1,32) and residual(alpha,gamma)=(1,32).
    These clauses require the closed global lower13 and both canonical terms.
    """
    extra, (first, second, output) = inputs(starting_variables)
    for family, indices in [(second, range(1, 13)), (first, range(2, 13))]:
        for s in indices:
            literals = [(-v if i == 0 else v) for i, v in enumerate(family[s])]
            literals.extend(-v if i == 5 else v for i, v in enumerate(output[s]))
            extra.add(*literals)
    result = packet("minimal_formula_canonical_factor_pair_exclusions", extra,
                    starting_variables, artifacts, approved)
    result["requires_bilateral_socle_packet"] = True
    result["requires_global_ordinary_lower_thirteen"] = True
    return result


def minimal_socle_output_cap_packet(starting_variables, artifacts=(), *, approved=False):
    """At most four residual terms have exact output mask32 in a minimal formula.

    Each residual five-subset must contain one output differing from word32.
    This is an exact-word count, rather than a count of the top output bit.
    """
    extra, (_, _, output) = inputs(starting_variables)
    for subset in combinations(range(2, 13), 5):
        extra.add(*(-v if i == 5 else v
                    for s in subset for i, v in enumerate(output[s])))
    result = packet("minimal_formula_canonical_output_group_cap", extra,
                    starting_variables, artifacts, approved)
    result["counted_terms"] = list(range(2, 13))
    result["counted_output_mask"] = 32
    result["maximum_equal_count"] = 4
    result["requires_bilateral_socle_packet"] = True
    result["requires_global_ordinary_lower_thirteen"] = True
    return result
