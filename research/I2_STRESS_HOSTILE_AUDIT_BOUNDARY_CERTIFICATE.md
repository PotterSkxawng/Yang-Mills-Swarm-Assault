# Exact weight-6 channel, corrected boundary, and hostile audit certificates for the Wilson increment-birth/stress-tensor input

## Summary

An independent hostile audit re-derives the actual weight-6 local-polynomial dictionary and the first-order `d_C=6` channel multiplicity of the four-dimensional Wilson lattice gauge theory in exact integer arithmetic, recomputes the weighted Taylor-order channel algebra in exact rational arithmetic, line-locks the primary source and formalization status of the increment-birth input `(IB)`, and adjudicates the inherited `d_C=6`/`kappa<1` kill-test wording.

**Main findings.** (1) The actual weight-6 dictionary `V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF)` has dimension `500 = 20+270+210` (the differentiated Bianchi relations in `Sym^2(R^4) (x) L^2` have exact rank 15, so `dim J_4 = 45`); the exact `B4` first-order multiplicity is `Hom_{B4}(Sym^1 R^4 (x) R^4 (x) V_4, V_6) = 889 = 36+473+380 > 0`. Ambient `1373` and bosonic `1048` are not the actual multiplicity. No pure weight-6/`B4` computation can vanish this channel. (2) Exact rational sums verify the order-aware exponent `sigma_m = max(7-w-theta, 7-m-d+kappa-theta)`; after exact `{0,4,5}` subtraction the fixed-source exponent is `sigma_fixed(kappa,theta) = max(1,kappa)-theta`, with exact threshold `kappa<2` at `theta=0` and `eta_max = min(1, 2-max(1,kappa))`. Removing `d_C=6` alone is power-neutral. (3) The inherited `kappa<1` boundary and `H_VANISH_D6` load-bearing claim use the `m`-dropped formula and are refuted at `kappa=3/2` (true `sigma=3/2<2` with `a^{3/2} Raw = (64/3)(1-a^{1/2})`, versus stale `5/2`). (4) The primary source explicitly states that the residual operator-product expansion is not proved and that the dictionary does not contain the residual field; the formalization ledger marks the relevant proposition and theorem as `bridge` with extra inputs. (5) The `d_C=6`-vanishing branch of the frozen kill test is void; the increment-birth/Ward identity remains open, so the actual-Wilson stress-tensor leaf is OPEN.

## Exact certificates and reproduction

- `B4` representation: all 384 signed permutation matrices; exact integer characters; relation rank 15 and invariance on all 384 elements; `J_4` quotient character equals `h_3 h_1 - h_4`. Hom table for `S_m = Sym^m R^4 (x) R^4 (x) V_4`: `Hom_{B4}(S_m,V_6) = (0,889,0,4413,0,12326,0)` for `m=0..6`; ambient `V_6big` dim 780 gives `(0,1373,0,6841,0,19142,0)`; kernel 484.
- Channel sums: exact rational arithmetic on 4,752 grid cases (`L in {16,81}`, `N=1..4`, `m=0..2`, six `(w,d)` pairs, quarter `kappa`, half `theta`), showing direct sum equals closed form and exact scaling with `sigma_m`. Boundary witnesses at `kappa=1, 3/2, 2`; fixed-subtraction grid 165 cases; per-step tolerance grid 1,280 cases; adaptive cutoff formula `q_min(M)=M-4` (even) / `M-3` (odd) and width-2 staircase.
- Source locks: local manuscript section 7 (quantifiers, frame-transport definition, increment-birth proposition, remark on channel counts, Ward theorem), section 1 input list, and formalization ledger `bridge` status with named extra inputs `hid`, `hMzU` and 19 Ward-data hypotheses.
- Deterministic checks: `SUMMARY PASS=83 FAIL=0 TOTAL=83` (pure standard-library exact arithmetic); corruption controls `SUMMARY corruption_controls PASS=9 FAIL=0 TOTAL=9` (clean positive control plus 8/8 targeted mutations rejected: dimension, multiplicity, threshold, power-neutrality, source anchor, kill verdict, sector split, order-zero multiplicity).

## Scope

All results are exact finite algebra, finite-group representation theory, exact rational arithmetic, and line-locked source/artifact audit. They neither prove nor refute any analytic estimate of the four-dimensional SU(2) Wilson measure. The actual increment-birth bound, coincident subtraction, residual operator-product expansion, stress tensor/Ward identity, mass gap, and Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
