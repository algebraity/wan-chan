# The mu-one point-six rank-three-defect split is impossible

In the precise SEM13 near-five setup, let `A(x)=5`, let the selected `B` family have radical-live count thirteen on the radical `W` of the SEM input `x`, and assume `mu=1`, `C(x)=6`, outside support `P2` and inside support `H4`. This entire support split is impossible in an ordinary expression of length at most eighteen.

The different `P3/H3` rank-two-defect split remains open. This package does not exclude arbitrary mu-one point-six configurations without the support-split reduction, the whole SEM13 branch, or ordinary rank eighteen globally. The inherited analytic FLAG chain and pending Lean composition are explicit.

The [reviewed full-factor rank-three-defect argument](../semisimple_near5_thirteen_mu1_six_rank3_defect18/README.md) proves that all four selected restrictions on `H4` equal a common nonzero covector `beta` on `W`, and that `beta(x)=1`. It excludes `beta(x)=0` using strict opposite radical-live counts, full absorption and the analytic SEM12 closure. None of those frozen files is modified here.

Now `ker(beta)` is a three-dimensional subspace of `W` avoiding `x`. Every such subspace contains an actual pencil of ordinary restriction rank at least ten. On that pencil all five original outside selected factors vanish, because they annihilate `W`; all four `H` selected factors vanish as well, because their restrictions equal `beta`. Thus at most `18-5-4=9` original terms survive on a tensor whose ordinary rank is at least ten. This is a contradiction.

Equivalently, in any selected thirteen-live restriction a nonzero radical covector evaluating one at `x` has multiplicity at most three. This bound was already calibrated in the [small-support packet](../semisimple_near5_thirteen_zero_mu_small_support18/README.md). The current package composes it with the newly proved `beta(x)=1` conclusion, closing the entire `P2/H4` split. The negative does not depend on a bound on the selected point weight `B(x)`.

The verifier checks all28 actual SEM inputs and all eight radical covectors per input evaluating one at `x`, for an exact224-case cover. It reconstructs each full kernel and checks the supplied rank-ten physical pencil and its immutable capacity witness. Every original full factor extension remains free; zero factors and repeats are retained. The only restriction used in the final contradiction is the original selected-factor evaluation on an actual input subspace. No local matrix ansatz, factor independence assumption, solver, Boolean polynomial reduction or field-extension classification is added.

Global lower eighteen is not needed once `P2/H4` is assumed. Its earlier use to exclude a unit outside kernel when reducing all point-six support splits remains separate. The present composition inherits the analytic SEM12 closure through its zero-`beta(x)` dependency, rather than treating local SEM restriction rank twelve as impossible. The genuine local rank-twelve controls remain valid.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_rank3_obstruction18/verify.py`.

Data SHA256: `28f1c5c511172ccdd5519755a2eea345a5e6dca38fc25633ca195667c34dcddf`.
Verifier SHA256: `5b638cda7184825bc50f5daa43702f7f40b7fba098875105fec8de42d2e0b65c`.

Primary freezing, ordinary replay and [independent review](INDEPENDENT_REVIEW.md) pass. The peer checks all224 physical kernel/pencil cases. Final Lean composition remains pending. The certified global interval remains18–19.
