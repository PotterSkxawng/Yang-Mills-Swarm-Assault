# Exact boundary counterexamples and robustness certificates for the principal-box / toron / transfer / flux bridge lemmas

## Integrator card

- **Exact claims and labels.**
  1. **`COUNTEREXAMPLE` (finite-N flux LP, positive centre-graded class).** The literal unnormalised primal LP in the multi-defect twist frontier theorem (Theorem 1(1)-(2) of that report) omits the probability normalisation `sum_e p_e = 1` (`0 <= p_flux <= 1`). Consequences: (a) for `S = all 7` and `eps_k = 2`, the dual value is `tau_S(eps) = 7/4` while the maximum over actual sector probabilities is `1`; hence the asserted equality `tau_S^P(eps) = tau_S(eps)` for every `eps >= 0` is false. (b) For non-spanning `S = {100}`, actual sector probabilities have `p_flux <= 1`, not `p_flux = M` for arbitrary `M`; the normalised primal maximum is `1`, not `+infinity`. **Repaired theorem (`PROVED`):** in the bridge region `tau_S(eps) <= 1` (in particular whenever `tau_S(eps) <= P = delta/(1+delta) < 1/2`) the equality is exact; and whenever `tau_S(eps) > P`, a strictly positive symmetric group-circulant sharp kernel exists by scaling the unnormalised optimizer to `p_flux in (P, min(1/2, tau_S(eps)))`. Thus the qualitative flux-budget bridge is robust; only its overbroad literal LP quantifiers fail.
  2. **`COUNTEREXAMPLE` (proof-step positivity in the multi-defect twist-frontier sharpness theorem).** For `S = all 7`, uniform `eps_k = 3/5`, `tau = 21/40 = 0.525 > 1/2`, the symmetric primal optimizer has `p_0 = 19/40 < p_flux = 21/40`; its group-circulant kernel has exact entry `kappa(g != 0) = -1/76 < 0`, so the literal optimizer kernel is not strictly positive. A repaired positive witness with `p_flux = 49/100 < 1/2` has `kappa(g != 0) = 1/204 > 0`, `d_k = 14/25 <= 3/5`, and `X > c`.
  3. **`PROVED` robustness certificates (exact finite algebra).** Exhaustive rational active-set enumeration over all `C(14,7)=3432` bases finds exactly `64` vertices of `W_all`, splitting under `GL(3,2)` into orbits of sizes `1, 7, 28, 28`; at the boundary `tau = P` the symmetric kernel is strictly positive with total trace `Z = 1/(1-P) = 1+delta`, i.e. `X = c` exactly. For the cubic `S3` slice, the true coefficient matrix is twice the printed matrix of the multi-defect twist-frontier report (confirming its erratum E7); exact enumeration gives exactly the 5 listed symmetric vertices. For the rectangular `S2` slice, exact enumeration gives exactly the 14 listed vertices.
  4. **`ERRATUM` / logic counterexample (toron Lemma T).** The identity `V_nz(d) = -sqrt(pi) int a^{-3/2} Delta(a,d) da` makes pointwise `Delta(a,d) >= 0` **sufficient** for `V_nz(d) <= 0`, not equivalent to the integral inequality `V_nz(d) <= 0`. An explicit compactly supported rational toy (`h(a)=1` on `[1,11/10]`, `h(a)=-1` on `[2,201/100]`) has positive weighted integral `> 47/600` while taking a negative value; the inference `integral >= 0 => pointwise >= 0` is invalid. No counterexample to `Delta(a,d) >= 0` itself was found in a 40-digit Decimal sample of corners/edges/random points (minimum positive sample `0.0069755...`); analytic proof of Lemma T remains `OPEN`.
  5. **Boundary sharpness and robustness (`PROVED`/abstract).** For the two-sided compression theorem, the strict improvement fails exactly at `s=1` (`Phi(1,mu)=1=s/(2-s)`); interior rational tests satisfy the bound. For the principal-box floor criterion, the strict boundary `{N_0 s}=1/L=1/2` fails exactness while `1/3<1/2` passes; the variable-block criterion `M_K {N_0 s}<1` is exact on rational scans. These check that no stated theorem is weakened.
- **Scope.** Claims 1-3 are finite-N positive centre-graded transfer algebra (abstract kernels, not actual 4D SU(2) Wilson transfer matrices). Claim 4 is a toron reduced-model statement/logical counterexample plus a numerical sample, not a proof or refutation of Lemma T. Claim 5 is exact finite/abstract algebra. No result here proves or refutes actual 4D SU(2) Wilson `(B_tun)`, `(P)`, `(B°)`, `E`, mass gap, or Clay; all actual-Wilson targets remain `OPEN`.
- **Constants.** `c=1/8192`; `delta=e^c-1` exact rational bracket width `< 1e-80` (rational stand-in `122077763383771/10^18`, agreement `< 1e-17`); `P=delta/(1+delta)=0.00012206286222255865... < 1/2`; `tau(all7, eps=2)=7/4`; `tau(all7, eps=3/5)=21/40`; `kappa(g!=0)=-1/76`; repaired positive kernel `kappa(g!=0)=1/204`; boundary trace `1/(1-P)=1+delta`; floor witness `L=2,N_0=1,s=1/2`; toy integral margin `47/600`.
- **Files.** `REPORT.md` (this report), `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log` (`SUMMARY PASS=29 FAIL=0`), `probe_lemmaT.py` (exploratory float scan, not a certificate).
- **One-line public summary.** The finite-N twist-frontier LP needs the probability-simplex constraint and a positivity rescaling outside the tiny-threshold region; with those repairs the flux budget is robust, while the toron pointwise-vs-integral "equivalence" is correctly only a sufficient one-way criterion.
- **Opening exploited -> result -> ledger change.** Opening: the prior-wave bridge-lemma suite for flux/twist fields (64-vertex fractional Fano cover catalogue, S3/S2 slices, sharpness kernels), the toron heat-kernel Lemma T reduction, the two-sided compression bound, and the principal-box floor criterion. Result: exact rational counterexamples to the literal unnormalised LP equality and to positivity of the primal-optimizer kernel, explicit repaired frontier theorem on the bridge domain, exhaustive vertex/slice robustness certificates, toron equivalence erratum with toy logic counterexample, and boundary sharpness checks. Ledger status change: the principal-box/toron/transfer/flux bridge-lemma attack moves from `OPEN` to partially decided - the literal overbroad flux LP statements and the toron equivalence inference are killed/repaired, while the actual-Wilson bridge inputs and analytic Lemma T remain `OPEN`.

---

## 1. Flux/twist LP: exact boundary counterexamples and repair

The Walsh dictionary sets `d_k = 2 sum_{e: k.e=1} p_e`, `p_flux = sum_{e != 0} p_e = (1/8) sum_{k != 0} d_k`, with `p_e >= 0` and `sum_e p_e = 1` (equivalently `0 <= p_flux <= 1`). For `S subset of F_2^3 \ {0}` and `eps >= 0`, define the unnormalised dual
`W_S = {w >= 0 on S : sum_{k in S: e.k=1} w_k >= 1/2 for all e != 0}`, `tau_S(eps) = min_{w in W_S} w.eps`.
The bridge criterion (Theorem 1(3) of the multi-defect twist-frontier report) says: if `tau_S(eps) <= (delta-A)/(1+delta)` and `z <= A`, then `X <= c`; this direction uses only `p_flux <= sum_k w_k d_k <= tau_S(eps)` and is valid without normalisation assumptions.

### 1.1 Exact counterexample to the literal primal-dual equality

Take `S = all 7` and `eps_k = 2` for every `k`. Summing the seven cover inequalities `sum_{k:e.k=1} w_k >= 1/2` gives `4 sum_k w_k >= 7/2`, so `sum w_k >= 7/8`; equality at the uniform vertex `w_k = 1/8`, hence `tau_S(eps) = 2 * 7/8 = 7/4`. Now take the actual probability vector `p_0 = 0`, `p_e = 1/7` for all `e != 0`. Then `p_e >= 0`, `sum_e p_e = 1`, `p_flux = 1`, and every `d_k = 2 * 4 * (1/7) = 8/7 <= 2`. No probability vector can have `p_flux > 1`; hence the normalised primal maximum is `1`, not `7/4`. The unnormalised optimizer `p_e = 1/4` has `p_flux = 7/4` and `p_0 = 1 - 7/4 = -3/4 < 0`, so it is not a sector probability vector.

### 1.2 Non-spanning support: bounded probability, unbounded unnormalised mass

For `S = {100}` and `eps = 1`, choose `e = 010 in S^perp` and `p_e = 1`, all other `p = 0`. Then `d_k = 0 <= 1` for `k in S` and `p_flux = 1`. Since `p_flux <= 1` for every probability vector, the claim "for any `M` there is a nonnegative sector vector with `p_flux = M`" is literally false as a statement about sector **probabilities**. (In unnormalised trace weights the statement holds only with a negative `p_0` for `M > 1`, outside the positive centre-graded probability class.)

### 1.3 Repaired theorem (`PROVED`)

Let `S` be spanning and `0 <= eps` with `tau_S(eps) <= 1`. Then the unnormalised primal linear program `max sum_{e != 0} p_e` subject to `p_e >= 0`, `d_k(p) <= eps_k` (`k in S`) has optimal value `tau_S(eps)` by LP duality (Theorem 1(2) proof of that report), and its optimizer satisfies `p_flux = tau_S(eps) <= 1`, so `p_0 = 1 - p_flux >= 0`. Thus it is a genuine probability vector, and the frontier equality holds. In particular in the bridge region `tau_S(eps) <= P = delta/(1+delta) < 1/2`, the optimizer has strictly positive kernel entries and `X = c` exactly at `tau = P` (checked F7: `Z = 1/(1-P) = 1+delta`).

If `tau_S(eps) > P` (including `tau_S(eps) >= 1/2` and large `eps`), choose any `p_flux' in (P, min(1/2, tau_S(eps)))`. Scale an unnormalised optimizer `p*` by `lambda = p_flux' / tau_S(eps)`. Then `lambda p*` has total flux `p_flux'`, satisfies `d_k(lambda p*) = lambda d_k(p*) <= lambda eps_k <= eps_k`, and `p_0 = 1 - p_flux' > 1/2`. The group-circulant kernel
`kappa(g) = (1/(8 p_0))(p_0 + sum_{e != 0} p_e chi_e(g))`
is symmetric, row-stochastic, and its smallest entry is `(p_0 - p_flux')/(8 p_0) > 0`; its total trace is `Z = (1+A)/(1-p_flux')` after tensoring with the neutral block of eigenvalues `(1,A)`, so `X > c` whenever `p_flux' > (delta-A)/(1+delta)`. This proves the qualitative sharpness statement for every `tau_S(eps) > P` without requiring `tau_S <= 1`.

### 1.4 Optimizer-kernel positivity failure (`COUNTEREXAMPLE` to proof step)

For `S = all 7`, `eps_k = 3/5`, the dual optimum is `tau = (7/8)(3/5) = 21/40 = 0.525` (uniform vertex). The symmetric primal optimizer has `p_e = 3/40` for each `e != 0`, `p_0 = 19/40`, `d_k = 8*(3/40) = 3/5`. For every nonzero `g in F_2^3`, `sum_{e != 0} chi_e(g) = -1`, so
`kappa(g) = (p_0 - sum_{e != 0} p_e)/(8 p_0) = (19/40 - 21/40)/(8 * 19/40) = -1/76 < 0`.
Thus the literal optimizer kernel is not strictly positive. The repaired witness `p_e = 7/100` (`p_flux = 49/100`, `p_0 = 51/100`) has `d_k = 56/100 = 14/25 <= 3/5`, `kappa(g != 0) = (51/100 - 49/100)/(8*51/100) = 1/204 > 0`, and `X = log(100/51) > log(1+delta) = c`.

### 1.5 Catalogue and shape-slice robustness certificates

Exact fraction-free active-set enumeration over all 3432 seven-element active sets (7 cover rows plus 7 nonnegativity rows in scaled variables `y = 2w`) leaves exactly 64 feasible vertices. Under `GL(3,2)` (168 invertible 3x3 binary matrices), their orbits have sizes `1,7,28,28`, covering all 64. For the cubic `S3` slice the true coefficient matrix is
`[[2/3, 4/3, 2], [4/3, 4/3, 0], [2, 0, 2]] = 2 * (printed matrix in the multi-defect twist-frontier report)`, confirming its erratum E7; exact enumeration of the dual polytope gives exactly the five listed vertices. For the rectangular `S2` slice the exact matrix matches the printed integer matrix, and exact enumeration gives exactly the 14 listed vertices.

---

## 2. Toron Lemma T: one-way criterion, not equivalence

The toron heat-kernel reduction report derives the exact identity `V_nz(d) = -sqrt(pi) int_0^inf a^{-3/2} Delta(a,d) da`, then writes that pointwise `Delta(a,d) >= 0` for all `a>0,d in C` is "sufficient - and, by the displayed identity, equivalent" to `V_nz(d) <= 0`. This is a logical error: positivity of `a^{-3/2} Delta(a,d)` pointwise implies a nonnegative integral, but a nonnegative integral does not imply pointwise nonnegativity. An exact rational toy counterexample to this inference: let `h(a)=1` on `[1,11/10]`, `h(a)=-1` on `[2,201/100]`, and `h=0` elsewhere. On `[1,11/10]`, `a^{-3/2} >= 1/(11/10)^{3/2} > 5/6` since `(11/10)^3=1331/1000<144/100=1.44`, so the positive contribution exceeds `(1/10)(5/6)=1/12`. On `[2,201/100]`, `a^{-3/2} < 2^{-3/2} < 1/2` and length `1/100`, so the negative contribution is `> -1/200`. Hence `int a^{-3/2} h(a) da > 1/12 - 1/200 = 47/600 > 0` although `h(201/100)=-1<0`. The same inference pattern in that report is therefore invalid; pointwise Lemma T remains a valid sufficient (not necessary) criterion.

We also sampled `Delta(a,d)` in 40-digit Decimal at corners, edges and interior points for `a in {0.05,0.1,0.2,0.5,1,2,5}`; all sampled values are positive (minimum positive sample `0.0069755...`). This is `NUMERICAL`, not a proof; the analytic proof of Lemma T remains `OPEN`.

---

## 3. Transfer and principal-box boundary checks

- **Two-sided compression bound.** At the excluded boundary `s=1` (`b=a`), both the sharp norm-only constant `s/(2-s)` and the improved branch value `Phi=s^2` equal `1`; strict improvement does not extend to `s=1`. At interior `s=9/10, mu=1/10` (`s <= t = sqrt(9/10)`), `Phi = 0.8121386891... < 0.8181818181... = s/(2-s)`. Forty deterministic rational random 2x2 matrices with `mI <= K <= MI` satisfy the Theorem 1 bound (high-precision check).
- **Principal-box floor criterion.** Single-step exactness condition `{N_0 s} < 1/L`: at `L=2, N_0=1, s=1/2`, `{N_0 s}=1/2` is not `<1/2` and `T_2=1 != 2 T_1=0`; at `s=1/3`, `1/3<1/2` and `T_2=0=2 T_1`. For two equal blocks `L=2`, exactness of both steps agrees on all `x=j/20` (`1<=j<=19`) with `M_2 x < 1`, i.e. `x<1/4`.

---

## 4. Reproducibility, labels, and scope

Run `python3 checks.py > checks.log`: pure Python 3 standard library, deterministic, no file reads or network; `SUMMARY PASS=29 FAIL=0` and `ALL CHECKS PASSED`. `probe_lemmaT.py` is an exploratory float/Decimal scan, not part of the certified count.

Labels: Claims 1.1-1.2 and 1.4 are `COUNTEREXAMPLE` to literal statements in the finite-N positive centre-graded LP class only. Claim 1.3 is `PROVED` finite-N algebra. Claim 1.5 is `PROVED` exact finite enumeration. Claim 2 is an `ERRATUM`/logic counterexample plus `NUMERICAL` sample; Lemma T itself remains `OPEN`. Claim 3 is `PROVED` boundary/abstract algebra. Actual 4D SU(2) Wilson inputs remain `OPEN` and are never claimed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
