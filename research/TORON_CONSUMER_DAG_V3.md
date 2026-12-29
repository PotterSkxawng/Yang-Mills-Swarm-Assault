# Consumer DAG v3 for the toron/principal-box effective potential: K=420 constants, corrected escape lemma, and scope firewall

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every Ritz, trace, threshold and gap statement below concerns the reduced flat-chart constant-mode SO(3)-invariant toron Hamiltonian `H_cl(beta)` plus bounded SO(3)-invariant `U`, or the separately labelled compact/finite/abstract testbeds. **Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, flux gaps, the continuum mass gap and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

## Summary

This report maps the accepted and late toron/principal-box results to the Wall-I, Wall-II, constructive-existence and mass-gap consumer DAG, with exact constants and every missing hypothesis named.

1. **K=420 is the flat-chart leader (`PROVED`, certified computation).** From the full degree-4 parity-even/odd K=420 a=21/20 certificate (72 tight clusters, 420 states = 210 even + 210 odd, max width `1e-7`), independent exact fixed-point Taylor bounds reproduce `B420(1)/delta in (697.351845805, 697.351915540)`, `Omega_allow^(420)(1) in (6.547290, 6.547291)` and `lambda_1 < 4.8045937`. The certified `Omega=0` failure halfline is `beta >= 15625000000000/177191826009463 = 0.088181268583` (`X=56167/25000`, ratio `1.000012121>1`), one grid step sharper than the printed conservative `0.088182446`.

2. **Refreshed consumer constants (`PROVED`, reduced model).** `Omega <= 27/8 = 3.375` failure: `beta >= 10^15/3939146708385491 = 0.253862085886` (`X=157931/100000`, product `1.000028430>1`). Necessary-gap failure thresholds: `beta >= 0.151592105` (`Omega=0`) and `beta >= 0.619576385` (`Omega<=27/8`); allowance `a_*-lambda_1 > 4.2062586`; `beta=1` margin `> 0.8312586`. Escape factors `f_0 in (0.7887085,0.7887086)` (`Omega=0`) and `f_U in (0.5049362,0.5049363)` (`Omega<=27/8`); dyadic `l_0 > 3.8511e-4 e^{C(h)}` and `> 2.4655e-4 e^{C(h)}`. These supersede earlier K=238 constants `0.0882`, `0.25392`, `0.1516`, `0.61958`, `0.788668`, `0.504857`.

3. **Escape-window lemma corrected (`PROVED-CONDITIONAL` + `COUNTEREXAMPLE`).** The old fail side `theta_full(s) >= delta` for all `s in W_h` is false at boundary equality, omits the strong region `R_strong={beta_eff<=0}`, and a moving-witness quantifier is strictly weaker than the official fixed-box definition. The exact replacement `L_esc*` is a strict-pass / boundary-equality / strict-fail trichotomy for the full transfer trace on `W_h union R_strong` under pointwise trace convergence. Under `(P)`, `(P_hol)` with bounded oscillation `Omega`, exact `(SCAL)`, any `(B_tun)` witness box must satisfy `beta_eff < 0.253862085886`, i.e. `s > 0.504936.. e^{C(h)}` (or `beta_eff < 0.088181268583`, `s > 0.788708.. e^{C(h)}` when `Omega=0`); Smith `E` forces the dyadic box `2048 l_0` into the same window. These are necessity statements only; `L_esc*` is the minimal missing actual-Wilson input.

4. **Late errata folded (`PROVED`/`COUNTEREXAMPLE`).** Nonzero-momentum resonances `alpha=+-k/2` make the lift-derived determinant non-smooth across the holonomy cell, so `(P_hol)` needs soft-mode control; the `k=0` cone slope is non-uniform at the identity (`2` versus `3+sqrt3`); positive `cW` obeys `H_cl(1)+cW=(1+c)^{1/3}H_cl(1)` and lifts the reduced `(B°)` for large `c` (`c_*~20.48` numerical surrogate only), so the old "finite `cW` never lifts" claim and the free-rotor `8.4517` bound are wrong. Under the K=420 allowance, `|c|=14/625=0.0224` no longer exceeds the allowance (`3pi^4|c|=6.5459<6.547290`); `|c|=0.02241` does (`6.5488>6.547291`). The lift-derived heat coefficient has `osc(W_*)=3pi^4`; finite-box determinants are box/mass-dependent and individually link-inversion-even, so none matches the `V_nz` Weyl-wall cusp. A claimed global `V_nz` range proof conflicts with the unresolved scalar inequality `(S)`; that node is recorded `OPEN` and unused.

5. **Consumer DAG v3 (`PROVED` graph certificate).** The machine-audited graph has 71 nodes, 56 labelled edges (22 proof, 34 conditional), 17 root hypotheses, 30 result seeds, 9 conditional derived nodes, 15 Wall-I/Wall-II/existence/mass-gap targets, 285 blocked no-edge pairs and 12 pending sibling lanes. It is acyclic (Kahn sort covers 71/71); every conditional edge requires only root hypotheses and names at least one `OPEN` root; no target reaches a hypothesis; **no path exists from any result seed to any of the 15 targets**; proof-only reach excludes all conditional derived nodes and targets; every blocked pair has neither edge nor path.

## Wall-I / Wall-II / constructive existence verdict

- **Wall-I:** only the conditional chain `PRINCIPAL_BO -> ACTUAL_BTUN/SMITH_E_DEFECT`, `ACTUAL_BTUN -> MAC_ALONG -> SMITH_E_DEFECT`, `SMITH_E_DEFECT -> ACTUAL_GAP` (conditional on trajectory match `M2` and Balaban/Smith inputs) plus conditional witness exclusion/dyadic placement and `L_esc*`. Actual `(B°)`, `(B_tun)`, `E` remain `OPEN`.
- **Wall-II:** `(H2)_diag`, `BP_loc`, `SDPI`, `FB`, `RB` and the Wall-II gap receive **zero C03 edges and zero constants**. `1027/1028` is constrained restricted-flat pure-link algebra only.
- **Constructive existence:** `OS/OPE/FT-Ward/O4c/CFN-L10` roots receive **zero C03 edges and zero constants**. The reduced-model gap result is an upper bound used only to contradict a necessary `(B°)` gap; it gives no continuum mass-gap lower bound.

## Missing hypotheses (all named roots of the graph; actual-Wilson status)

- `(P)` principal spectral convergence - `OPEN`.
- `(P_hol)` principal holonomy reduction with bounded SO(3)-invariant `U` - `OPEN`.
- `(P_hol)` soft-mode/resonant-sector control across the holonomy cell - `OPEN`.
- Oscillation bound `Omega_eff <= 27/8` - `OPEN` (fails for `E_harm` 10.8828, large `cW`, lift-derived determinants).
- Renormalization/counterterm control at fixed `beta` - `OPEN` (positive `cW` rescales by `(1+c)^{1/3}`).
- Exact principal scaling `beta_eff(s)=c_1(C(h)-log s)` - `OPEN`.
- Compact-quotient analytic transfer/cutoff control - `PROOF SKETCH WITH GAPS`.
- Global `V_nz` sign/range on the Voronoi cell - `OPEN` (conflict).
- Corrected escape-window lemma `L_esc*` on `W_h union R_strong` - `OPEN`.
- Centre-sector `Z_2^3` projection; trajectory match `M2`; Wall-II bridges `FB`, `RB`, core `(H2)_diag/BP_loc/SDPI`; Balaban/Smith inputs; constructive-existence roots `I1,I2,CONT,SI+`, OPE/Ward/UV; eigenvalue lower bounds for non-failure - all `OPEN`.

## Scope and reproducibility

All Ritz/trace/threshold/gap inequalities are reduced flat-chart constant-mode model statements; compact `W_c` (`Omega_allow^c>7.79`), finite-box determinants (`L=2,4`) and finite-group counts are separate compact/finite/TOY results and are never mixed with the flat-chart leader. Pure Python 3 standard library, deterministic; exact rational fixed-point Taylor bounds, Machin `pi`, rational `atanh` log bounds and exact `Fraction` comparisons; all checks pass with 0 failures, including corruption-free graph audits. No external code or data was copied; internal model derivations only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
