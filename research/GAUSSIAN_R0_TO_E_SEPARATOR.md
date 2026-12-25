# A solvable Gaussian-model separator for `(R_0) => E` (zero cutoff response but nonzero finite-size defect)

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact Gaussian model, integer side class).** On `𝒮 = {1,2,3,...}` (closed under `S -> 2S`), for `N = S^4` sites let `L_N` be the `N x N` Dirichlet tridiagonal matrix with diagonal `5/2` and off-diagonal `-1` (`alpha = 1/2`, `lambda = 2` solving `alpha + 2 = lambda + lambda^{-1} = 5/2`). Define `Z_r(S) := (2*pi)^{N/2} det(L_N)^{-1/2}` independently of the cutoff depth `r`. Then `Z_r(S) > 0`, the thermodynamic pressure exists and equals `F_r = (1/2)log(2*pi) - (1/2)log 2` for every `r`, and the canonical excess is
     `G_r(S) = (1/2) log[(3/4)/(1 - 4^{-(N+1)})] = o(S^4)`.
  2. **`PROVED` (identically zero cutoff response).** Because `G_r(S)` does not depend on `r`, `rho_{N,K}(S) := G_N(S) - G_K(S) = 0` for all `N >= K >= 1` and all `S in 𝒮`. Hence every residual bound `(R_p)` holds for **every** `p >= 0` (including `(R_0)`) with exact constant `C_p = 0`; every defect increment `D_N(S) - D_K(S) = 16 rho_{N,K}(S) - rho_{N,K}(2S)` vanishes identically; every response/oracle quantity is zero.
  3. **`PROVED` + certified exact computation (`COUNTEREXAMPLE` in the Gaussian-model class).** The cutoff-independent dilation defect is
     `D(N) = (15/2) log(3/4) - 8 log(1 - 4^{-(N+1)}) + (1/2) log(1 - 4^{-(16N+1)})`.
     For every `N >= 1`, using `-log(1 - 4^{-(N+1)}) <= -log(1 - 1/16)` and `log(1 - 4^{-(16N+1)}) <= 0`,
     `D(N) <= (15/2) log(3/4) + 8[-log(15/16)] =: D_max in [-1.641307374288, -1.641307374287] < -3/2`.
     Therefore `|D_N(S)| > 3/2 > 2/137` for every integer box `S >= 1` and every `N`; the fixed-box seed `E` fails at every box. This is a genuine Gaussian partition-function realization of `(R_0) !=> E`, with nonzero quadratic action, exact pressure, and a box-dependent canonical finite-size excess (not the abstract constant family `Z_r = e^c`).
  4. Actual 4D SU(2) Wilson `(R_p)` (`p < 4`), log-defect `b > 1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, and the mass gap remain **`OPEN`**.
- **Scope:** exact solvable Gaussian model on the integer side class `𝒮 = {1,2,3,...}`; not a 4D SU(2) Wilson Gibbs measure or gauge theory, and not an actual-Wilson counterexample. It separates the abstract/Gaussian-model implication `(R_0) => E` and shows that even zero cutoff response does not supply the absolute seed `E`.
- **Constants:** `alpha = 1/2`; `lambda = 2`; `det L_N = (2^{2N+2} - 1)/(3*2^N)`; `F = (1/2)log(2*pi) - (1/2)log 2`; `G(S) = (1/2)log[(3/4)/(1 - 4^{-(N+1)})]`; `D_max = (15/2)log(3/4) + 8(-log(15/16)) = -1.6413073742...`; `lim_{N->infinity} D(N) = (15/2)log(3/4) = -2.1576155430...`; failure threshold `2/137 = 0.0145985401...`; certified `|D| > 3/2`.
- **Files:** `REPORT.md`; `CLAIM.md`; `checks.py`; `checks.log` (pure Python 3 stdlib, deterministic, reads no files, `SUMMARY: PASS=58 FAIL=0`).
- **One-line public summary:** A solvable Gaussian Dirichlet-chain partition family with cutoff-independent mass has identically zero residual and defect response (`(R_0)` with constant `0`, and all `(R_p)` for `p >= 0`), yet its cutoff-independent finite-size defect obeys `|D| > 3/2 > 2/137` at every integer box, so `(R_0)` does not imply `E` even in a Gaussian model with zero response.
- **Opening exploited:** the remaining OPEN item "Gaussian-model C15 separator" (the seed corpus had only the abstract constant family `Z_r = e^c` for `(R_0) !=> E`) combined with the repaired-bridge separation `(R_0) !=> E`.
- **Ledger item moved:** `C15-L7` (Gaussian-model C15 separator: new Gaussian realization of `(R_0) !=> E` with zero response; completes a second, distinct Gaussian separator alongside the concurrent endpoint-tower Gaussian separator) and `C15-L2` (literal `(R_0) => E` arrow refuted in a genuine Gaussian partition model, not only by the abstract constant family). Actual-Wilson leaves of `C15-L1/L2/L7/L8` remain `OPEN`.

---

## 1. The Gaussian model

Let `𝒮 = {1,2,3,...}`; it is closed under `S -> 2S`. For `S in 𝒮` put `N := S^4`. Let `L_N` be the `N x N` symmetric tridiagonal matrix with diagonal entries `5/2` and off-diagonal entries `-1` (Dirichlet path graph Laplacian plus mass `alpha = 1/2`). Define, for every cutoff depth `r >= 1`,

```
Z_r(S) := integral_{R^N} exp(-(1/2) x^T L_N x) dx = (2*pi)^{N/2} det(L_N)^{-1/2}.
```

This is a positive normalizable Gaussian integral (`Z_r(S) > 0`). The parameter does not depend on `r`: equivalently `beta_r = log lambda = log 2` is constant, unlike a cutoff-dependent mass family.

The matrix `L_N` has `alpha + 2 = 5/2 = lambda + lambda^{-1}` with `lambda = 2`, so its determinant is the continuant

```
det L_N = (lambda^{N+1} - lambda^{-(N+1)})/(lambda - lambda^{-1})
        = (2^{2N+2} - 1)/(3*2^N).
```

## 2. Pressure and canonical excess

```
log Z_r(S) = (N/2) log(2*pi) - (1/2) log det L_N.
```

Since `log det L_N = (2N+2) log 2 - log 3 - N log 2 + o(1) = N log 2 + O(1)`, the thermodynamic pressure (`N = S^4 -> infinity`) exists and is independent of `r`:

```
F_r = lim_{S->infinity} S^{-4} log Z_r(S) = (1/2) log(2*pi) - (1/2) log 2.
```

The canonical excess is therefore

```
G_r(S) = log Z_r(S) - F_r S^4
       = (N/2) log 2 - (1/2) log det L_N
       = (1/2) log[2^N / det L_N]
       = (1/2) log[(3/4)/(1 - 4^{-(N+1)})].
```

As `S -> infinity`, `G_r(S) -> (1/2) log(3/4)`, so `G_r(S) = o(S^4)` is canonical. (The nonvanishing limit is the boundary free-energy contribution of the Dirichlet chain and is precisely what makes the defect box-dependent.)

## 3. Zero cutoff response: `(R_0)` and all `(R_p)` hold with constant zero

Because `Z_r(S)` and `G_r(S)` do not depend on `r`:

```
rho_{N,K}(S) = G_N(S) - G_K(S) = 0     for all N >= K >= 1, S in 𝒮.
```

Consequently:

- `(R_p)` holds for every `p >= 0` (including `p = 0` and the endpoint `p = 4`) with exact constant `C_p = 0`: `|rho_{N,K}(S)| = 0 <= C_p S^p x_K`.
- `(R_p^D)` holds with `C_p^D = 0`; indeed `D_N(S) - D_K(S) = T rho_{N,K}(S) = 0`.
- Every response/oracle quantity `G_{K,W} - G_K` or two-box response built from `rho_{N,K}` is identically zero. This is stronger than merely `(R_0)`; the zero-response hypothesis is satisfied in the strongest possible sense.

## 4. Nonzero cutoff-independent defect and failure of `E`

Using canonical pressure cancellation, the dilation defect is

```
D_r(S) = 16 log Z_r(S) - log Z_r(2S) = 16 G_r(S) - G_r(2S),
```

which depends only on `N = S^4`:

```
D(N) = (15/2) log(3/4) - 8 log(1 - 4^{-(N+1)}) + (1/2) log(1 - 4^{-(16N+1)}).
```

Put `L := log(3/4) = -0.2876820724...`, `u_N := -log(1 - 4^{-(N+1)}) > 0`, and `v_N := -log(1 - 4^{-(16N+1)}) > 0`. Then

```
D(N) = (15/2) L + 8 u_N - (1/2) v_N.
```

For every `N >= 1`, `0 < u_N <= u_1 = -log(15/16) = 0.0645385211...`, and `-(1/2) v_N <= 0`. Therefore

```
D(N) <= D_max := (15/2) log(3/4) + 8[-log(15/16)] = -1.6413073742... < -3/2.
```

Hence `|D_N(S)| = |D(S^4)| > 3/2` for every `S >= 1` and every cutoff `N`. Since `3/2 > 2/137`, the seed condition `E` (`exists l0 exists K0 for all N >= K0: |D_N(l0)| <= 2/137`) fails at **every** integer box `l0`.

The bound is certified exactly in `checks.py` using rational series brackets: `log(3/4) in [-0.287682072452, -0.287682072452]` (exact `Fraction` endpoints from the negative alternating-series tail bound), `-log(15/16) in [0.064538521138, 0.064538521138]`, and the resulting interval `D_max in [-1.641307374288, -1.641307374288] < -3/2`. The `N -> infinity` limit is `(15/2) log(3/4) = -2.1576155430...`, so the defect is bounded away from zero uniformly in `S` as well.

## 5. How this differs from inherited separators

- **Abstract constant counterexample (`Z_r(S) = e^c`, `D = 15c`):** the present model is a genuine Gaussian partition function with a nontrivial `S`-dependent determinant, exact nonconstant canonical excess `G_r(S)`, and exact pressure; it is not a constant shift.
- **Endpoint-tower Gaussian separator (concurrent cutoff-dependent `beta_r -> 0` construction):** that model uses a cutoff-dependent spectral mass to make `(R_p)` hold for every `p > 0` while `(R_0)` fails. Here `beta_r = log 2` is **constant** in `r`; all `(R_p)` including `(R_0)` hold with constant `0`, and the separation is between `(R_0)`/zero response and the absolute seed `E`, not between `p > 0` and `p = 0`.
- **Actual 4D SU(2) Wilson:** no transfer of this Gaussian separator to Wilson is claimed; it is an exact model-class counterexample only.

## 6. Reproducible checks

`checks.py` is pure Python 3 standard library (`fractions`), deterministic, reads no files; `checks.log` records `SUMMARY: PASS=58 FAIL=0`. Sections:

- **S0:** `alpha=1/2, lambda=2` solve `alpha+2=lambda+1/lambda=5/2`; independent continuant recurrence equals `(2^{2N+2}-1)/(3*2^N)` for `N=1..10,16`; exact canonical ratio `2^N/det L_N = (3/4)/(1-4^{-(N+1)})`; rational log brackets for `2G`.
- **S1:** `G_r` independent of `r`; `rho_{N,K}=0` implies `(R_p)` for every `p >= 0` with `C_p=0`; all defect increments vanish identically.
- **S2:** exact rational brackets `log(3/4)` and `-log(15/16)`; universal bound `D(N) <= D_max < -3/2`; direct brackets of `D(N)` at `N=1,2,3,4,16,81`.
- **S3:** arithmetic `3/2 > 2/137`; `E` failure at every integer box; pressure finiteness and cutoff independence.
- **S4:** corruption/negative controls (mutated determinant, spectral parameter, bound threshold, `E` threshold, canonical ratio) are all detected.

Run from the report directory:

```
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=58 FAIL=0
```

## 7. Opening -> result -> ledger change

| Ledger item | Opening exploited | Result here | Status change |
|---|---|---|---|
| `C15-L7` | Gaussian-model C15 separator listed as not produced in the seed corpus | Explicit exact solvable Gaussian partition family with zero cutoff response and nonzero finite-size defect | `OPEN` -> Gaussian separator supplied (`PROVED` algebra / `COUNTEREXAMPLE` in Gaussian-model class); actual-Wilson part remains `OPEN` |
| `C15-L2` | Literal `(R_0) => E` arrow refuted only by abstract constant family and response-independence profiles | Gaussian realization with `(R_0)` (indeed all `(R_p)`, `p >= 0`, and zero defect response) yet `E` fails at every box | Strengthened `COUNTEREXAMPLE` in a genuine Gaussian partition class; repaired `(UPT)` fork and actual-Wilson `E` unchanged `OPEN` |
| `C15-L3/L1/L4/L8` | Operator/tower/consumer boundaries | No change | Inherited ABS status; actual-Wilson all `OPEN` |

*All actual 4D SU(2) Wilson targets remain `OPEN`; no top-tier/a candidate result/Clay claim is made.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
