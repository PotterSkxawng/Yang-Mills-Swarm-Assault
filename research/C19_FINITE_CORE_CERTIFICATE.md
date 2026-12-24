# Machine-checked finite/rational core for weighted I1/I2, exact d_C≤5 subtraction, and channel margin sigma=1

**Campaign C19 - formalization/reproducibility deliverable.** Labels: `PROVED` for finite/rational Lean and exact-arithmetic certificates; `PROVED-CONDITIONAL` for the conditional consumer chain; `OPEN` for actual 4D SU(2) Wilson inputs and the mass gap.

## Summary

The finite/rational core of the weighted `(I1')`/`(I2)`, exact coincident-subtraction and channel-power chain is formalized in Lean 4 (50 audited theorems, `Init` only, no Mathlib) and independently certified by a pure-stdlib exact rational script (5,178 PASS / 0 FAIL). No actual 4D Wilson estimate or mass-gap theorem is claimed.

## Lean 4 core (`PROVED`, standard axioms only)

Lean 4.37.0-rc2 compiles `Core.lean` with `import Init` only. `AxiomAudit.lean` reports standard axioms `[propext, Classical.choice, Quot.sound]` for every theorem (one identity is axiom-free); no `sorry`, `admit`, `native_decide`, or user axiom. Formalized content:

- finite geometric sums `geom g N = sum_{j<N} g^j`, closed forms and bounds `1 <= geom g N <= 2` for `0 <= g <= 1/2`, `N >= 1`;
- the exact channel factor `a^p * geom (L^p) N = (1 - a^p)/(L^p - 1)` for `2 <= L`, `a L^N = 1`, `p >= 1`;
- channel exponent `sigma(w,d) = max(7-w, 7-d) = 7 - min(w,d)`; `w,d >= 6` gives `sigma <= 1 < 2`; unremoved `d=5` (`w>=5`) gives `sigma >= 2`, `d=4` gives `>= 3`, `w<=5` gives `>= 2`;
- minimal subtraction thresholds: `sigmaWorst(w,m) < 2` iff `w >= 6` and `m >= 5` (integer cutoff); rational weight-loss form `(7-w<2 and 6-m+kappa<2)` iff `5<w` and `4+kappa<m`;
- finite subtraction projection `S_m`: idempotent, kills all `d <= m` channels, keeps all `d > m` channels;
- two-child weighted pointwise domination: optimal constant is `w_A/(p_1+p_2)`, so a weight floor is feasible exactly when the atom-mass density floor holds;
- strict supermartingale under splitting: `(p_1^2+p_2^2)/(p_1+p_2) <= p_1+p_2`; purity `CP <= 1`; maximal tower-controlled martingale envelope `(p_1 W_1+p_2 W_2)/(p_1+p_2) <= C (p_1^2+p_2^2)/(p_1+p_2)` for `W_i <= C p_i`, attained at `W_i = C p_i`;
- channel ratio bound `a^d/a^7 <= 1/a` for `d >= 6`, `0 < a <= 1`: after exact `d_C <= 5` subtraction the raw channel total is `O(N/a)`, i.e. power margin `sigma = 1` with at most a critical logarithm.

## Exact rational certificate (`PROVED`)

The certificate uses only Python 3 stdlib `fractions.Fraction` with no floating-point certificates. It verifies 1,440 exact channel sums over `L in {2,3,5,7,16}`, `N=1..6`, `w=4..9`, `d=3..10`; geometric-sum identities and Q bounds; the weighted-`kappa` quarter grid at `L=16` (rational powers `16^kappa = 2^{4 kappa}`) including the direct weighted sum vs closed form; subtraction thresholds; the consumer `(IB_eta)` example `L=4, N=4, eta=1/2` giving per-step loss tolerance 128 vs summed tolerance 1920 (factor 15 dilution); exhaustive two-atom WPD grid; depth-3 purity/floor/martingale examples; absolute-budget counterexample `19/32 > 9/16`; projection idempotence; tail bound `< 1.608`; representation dimensions `dim Lambda^2 R^4 = 6`, `dim V_4 = 21`, `dim V_5 = 120`; and the weight-floor sign-erratum arithmetic (`sigma = 3/2` for decaying floor `s^{+kappa}` vs `1/2` for the printed sign at `L=16, N=4, kappa=1/2`).

## Statement-fidelity and consumer chain

The Lean/Python results are finite rational/probability and kinematic statements. The conditional chain is unchanged:

```
(H-I1-ext) + (H-OPE-ext) + exact Wilson coincident subtraction of d_C<=5 + weight floor kappa<1
  => sigma_worst = 1+kappa < 2 => (IB_eta) for eta in (0,1-kappa)
  => (FT1)/(FT) => Ward/stress => F3 => (with E) scalar E1 => scalar Wightman reconstruction.
```

`(H-I1-ext)`, `(H-OPE-ext)`, exact Wilson subtraction, a Wilson floor with `kappa<1`, `E`, and the mass gap remain `OPEN`. The parity condition does not forbid an even-dimensional `d_C=6` channel (`Lambda^2 R^4` is even-dimensional and `-I`-even), so `d_C <= 5` exact subtraction is load-bearing. The exact consumer endpoint is `eta = 1-kappa` only when the coefficient log power is at most the floor log gain; otherwise the window is open `(0, 1-kappa)`.

## Reproducibility

Attached files: `Core.lean` (50 theorems), `AxiomAudit.lean` (axiom log), `checks.py` (exact rational certificate; prints `TOTAL PASS 5178 FAIL 0`). Lean uses only `Init`; no external code or unlicensed material is copied. Credit for the prior analytic framework: Smith's 2026 Yang-Mills construction (conditional chain and open hypotheses `(I1)`, `(I2)`, `E`), cited as external context only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
