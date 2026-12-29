# Scope-enforced consumer contract for the 4D SU(2) Wilson E / mass-gap / H2 proof chain

## Summary

The consumer-facing proof chain for the 4D SU(2) Wilson mass gap uses two different objects that earlier bundles conflated: a finite-box free-energy seed and the terminal clustering hypothesis, which is exactly equivalent to a spectral gap. Separating them fixes the existence-plus-mass-gap frontier: scalar Wightman reconstruction consumes the gap-equivalent terminal clustering hypothesis, not the finite-box seed. Under the statement-locked frontier the unique existence bundle has 11 open leaves (12 for all compact simple groups), rather than the 8-leaf coarse bundle; the coarse count is reproduced when the Balaban input is collapsed to one leaf. The diagonal H2 bundle also needs the open coarse block-Poincaré input unless the quoted Corollary 166 tower range is assumed. Exact constants are updated to the sharpened optimal dyadic envelope, and the corrected Clay-collapse observation survives with its reason fixed: the mass-gap conjunct is redundant because the Wightman frontier already contains the gap-equivalent terminal clustering hypothesis.

**Scope.** This is an exact finite-graph theorem, an exact rational-arithmetic certificate, and conditional consumer theorem statements. It does not prove or refute any actual four-dimensional SU(2) Wilson estimate, mass gap, existence theorem, or Clay Millennium statement; every analytic input remains open.

## 1. The E-target split

Let `D_N(h;ell0) = 16 log Z_N(ell0) - log Z_N(2 ell0)` be Smith's fixed-box defect.

- **Source-faithful seed `E^+` (one-sided):** there are admissible `ell0` and `K` with `D_N(h;ell0) <= 2/137` for all `N >= K`; equivalently `D_infinity(h;ell0) < 2/137`, or the one-cutoff form `D_K <= 3/274` with `C_B e^{-dK} <= 1/274`.
- **Two-sided campaign target `E^{±}`:** the same with `|D_N(h;ell0)| <= 2/137`.
- `E^{±}` implies `E^+`, strictly: the positive family `log Z_r(S) ≡ -1/15` has defect `D = -1`, so it satisfies `E^+` at every box while `|D| = 1 > 2/137` fails `E^{±}`. A positive constant family has `D = 15c > 2/137` iff `c > 2/2055`.
- **Terminal clustering `E_HYP` (Smith Hypothesis 10.16):** equivalent to a positive spectral gap, `Delta_perp > 0`, and to `ker H = C Omega`, `spec H ⊂ {0} ∪ [m, infinity)` for every `0 < m <= Delta_perp` (Theorem 10.18). The seed implies `E_HYP` one way (Lemma 10.75 + Proposition 10.76); no converse is proved. Consumers must not call one-sided `D_infinity < 2/137` insufficient for Smith's chain: it is exact for `E^+`.

## 2. Consumer theorem cards and exact constants

### 2.1 Seed to mass gap

Under `E^+` at admissible `ell0`, with dyadic sides `ell_N = 2^{j_N} ell0`, `N 2^{-j_N} -> 0`, and the existence half:

| Item | Exact value |
|---|---|
| Printed Smith constants | `C_* = 1708/25`, `q_* = C_* · 2/137 = 3416/3425 < 1`, `1 - q_* = 9/3425`; gap `>= ell0^{-1} log(3425/3416) > 0.002631195/ell0` |
| Trace bound | `theta <= (50/1708) q^{2^{j-1}} = (25/854) q^{2^{j-1}}` |
| Exact optimal scalar envelope | `C_opt = 68.18220917410440074478...` (exact rational, 1449-digit numerator over 1447-digit denominator), `681822091741/10^10 < C_opt < 681822091742/10^10`; `q_opt = 2 C_opt/137 = 0.99536071787013723715...`; `x_opt := 1 - q_opt > 463/100000` |
| Optimal gap bound | `x_opt + x_opt^2/2 + x_opt^3/3 = 0.00465007688... > 93/20000`, hence `m >= ell0^{-1} log(1/q_opt) > 93/(20000 ell0) = 0.00465/ell0` |
| Fallback constant | `C_new = 426149/6250 = 68.18384`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000`, gap `> 23/(5000 ell0)`; `C_new - C_opt > 1/625` |
| Simpler optimal bound | `29/(6250 ell0) = 0.00464/ell0` (ratio `116/115` over `23/5000`) |
| Threshold | `2/137 < 25/1708 < s_opt_lo = 0.014658165750861829 < s_opt_hi < 6250/426149 = 1/C_new`, with `q(s_lo) < 1 < q(s_hi)` |
| Rate order | `93/20000 > 29/6250 > 23/5000 > log(3425/3416)` |

### 2.2 Wightman existence and the corrected frontier

The scalar-sector Wightman/E1 frontier is `{OS_BASE, E_HYP, I2}`: `E_HYP` supplies covariance and reconstruction (Theorem 1.2(a),(b)), `I2` supplies the stress tensor, and `I1` is only for the OPE. Full Wightman content adds `SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME`; only the scalar sector is covered by the printed theorem. `OS_BASE` consumes the four Balaban reading leaves `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11`, the reading `R47`, and constructible `UV_FEAS`; `BAL_PRINT` is imported printed input.

### 2.3 Single-cubic-torus Wall-I route

- `E^+` is equivalent to `(B_*(x))` for `x` in `[delta_10^max, x_W1]`; `x_W1 = 2.711571818314235e-3`, `sigma_W1 := e^{x_W1} - 1 = 2.715251454291e-3`, rational `x0 = 13/5000`; `1/35072 < 1/8192 < x0 < x_W1 < sigma_W1`.
- `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483...e-4 > 1/8192`: the claim that `1/8192` lies in the `j = 10` interval is false; the repair is dyadic level `j = 11`, where `delta_11^max = (25/1708)(3416/3425)^2048 = 6.6861...e-5 < 1/8192`.
- Rational certificate `Phi_*(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441340... < 2/137`.
- MAC(2): `X <= 1/35072` implies `D <= 512/35072 = 2/137`, using `512/(2/137) = 35072`.

### 2.4 Diagonal H2 to mass gap

Assume the quoted One-Cube implication (Corollary 102 / Theorem 84 / Corollary 166): `(H1)` gives `BP(n0, 1/2)`, and diagonal `(H2)_diag` with uniform `C_A < infinity`, `Gamma < infinity` gives `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Gamma`.

- **Route ceiling:** `varpi <= 1/2`, with equality iff `C_A <= 2` and `Gamma = 1`; any `C_A > 2` or `Gamma > 1` strictly lowers the constant.
- **Improved gap constant:** `m_*^{imp} = varpi/(16 e^2 ell) = min(1/2, 1/C_A)/(16 e^2 Gamma ell)`, bounded by `1/(32 e^2 ell) = 0.0042292276.../ell`.
- **Older constant:** `m_* = 16 varpi/(625 e^2 ell)`, bounded by `8/(625 e^2 ell) = 0.0017322916.../ell`; `m_*^{imp}/m_* = 625/256 = 2.44140625`, and `(625/256)(16/625) = 1/16`.
- **Actual-Wilson bundle:** `GAP_H2` requires `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`. The 3-leaf form `{H2_DIAG, DEF44_DIAG, REG_Z_AC}` is conditional on the quoted Corollary 166 tower range `k >= 12`, `0 <= beta_k <= k+2`, `2 n0 + 4 <= L_{0,k} <= exp(2^k/(17k))`; `(H1)` along the actual tuning is explicitly not proved by that source. No implication between the seed route and the diagonal H2 route is proved.
- **Model-class separators (not actual Wilson):** closed-flat pure-link law satisfies `(H2)` and `BP_loc` yet `D = 45 log 2 = 31.1916... > 30 > 2/137`; a reflection-positive two-sector model has `D = 15 log 2 = 10.3972...`; an inert multiplicity `M` has `D = 15 log M - 14 + o(1)` with exact budget `15·(128/137) - 14 = 2/137` and `5/2 < exp(128/137) = 2.5454... < 3`, so every asymptotic `M >= 3` fails `2/137`.

## 3. Exact bundles and cuts

Two consumer-graph granularities are compared: **statement-locked** (four Balaban reading leaves, `R47`, `E_HYP`, `I2`, four frame/sharp-time leaves; `BAL_PRINT` and constructible `UV_FEAS` are available, not open) and **coarse** (`BALABAN_B1_B3` as one leaf).

| Target | Statement-locked (actual Wilson, `H1` open) | Coarse (actual Wilson, `H1` open) | `H1` supplied (Cor.166 range) |
|---|---|---|---|
| `OS_BASE` | 5 leaves: 4 reading leaves + `R47` | 2: `BALABAN_B1_B3, R47` (1 if Balaban accepted) | same |
| Scalar Wightman `E1_SCALAR` | 7 leaves: `OS_BASE + E_HYP + I2` | 4 | 4 |
| `E1_FRAME` | 10 leaves | 7 | 7 |
| `WIGHTMAN_ALL` / existence | **11 leaves, 11 cuts** | **8 leaves, 8 cuts** (7 if Balaban accepted) | same |
| `CLAY_SU2` | unique bundle = existence bundle (11 / 11) | unique bundle (8 / 8) | same |
| `CLAY_ALL_G` | + `ALL_G_LIFT`: 12 leaves, 12 cuts | 9 / 9 (8 / 8) | same |
| `GAP_TARGET` | 7 bundles, **30 minimal cuts**; H2 diagonal bundle `{H1, H2_DIAG_IR, DEF44_LIMIT, REG_AC}` | 7 bundles, 30 cuts | 7 bundles, **18 cuts**, diagonal bundle size 3 |
| `GAP_H2` | 4 leaves | 4 leaves | 3 leaves |

The unique statement-locked existence bundle is

`{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`.

**Corrected Clay-collapse reason.** The Wightman frontier already contains `E_HYP`, and `E_HYP` is equivalent to the spectral gap (Theorem 10.18); hence the mass-gap conjunct of Clay adds no independent open leaf. This is not because the finite-box seed is in the bundle. A coarse 8-leaf bundle that places `E_WILSON` in its frontier is sufficient, since the seed implies `E_HYP`, but the exact frontier node is `E_HYP`. Under the statement-locked convention the coarse 8-leaf bundle is not sufficient because it collapses four distinct open Balaban reading leaves into one; the corrected bundle has 11 leaves (12 with `ALL_G_LIFT`). The earlier 18-cut Wall-II count is recovered exactly only when `H1` is supplied on the quoted Corollary 166 range.

## 4. Corrections register

1. **Existence frontier node:** `E_WILSON` is not what scalar `E1`/Wightman reconstruction requires; `E_HYP` is. The gap then follows from `E_HYP` via Theorem 10.18, not from the seed via the Wall-I gap rule. The Clay-collapse conclusion survives; the stated reason is corrected.
2. **Bundle granularity:** the 8-leaf existence bundle is coarse. The statement-locked bundle has 11 open leaves and 11 cuts (12 with the all-groups lift). A bundle that names `BALABAN_B1_B3` as one leaf omits the four open reading leaves.
3. **`E_HYP` versus the seed:** “Hypothesis 10.16, equivalently the seed” is one-way only: the seed implies terminal clustering; terminal clustering is equivalent to the spectral gap, not to the finite-box seed.
4. **Missing `H1`:** the diagonal H2 bundle `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}` and the H2 gap statement omit the open block-Poincaré input `H1`. Include it for actual Wilson; drop it only under the quoted Corollary 166 tower range.
5. **Constant routing:** quote the printed baseline `log(3425/3416)/ell0`, the sharpened exact-optimal floor `93/(20000 ell0)`, and the fallback `23/(5000 ell0)` separately from the Wall-II constants. The diagonal repaired route gives `m_*^{imp} = varpi/(16 e^2 ell)`; the `BP_loc`/older route gives `16 varpi/(625 e^2 ell)`; do not mix them.
6. **Notation:** use `s_seed = 2/137` for the seed and `sigma_W1 = 2.715251454291e-3` for the cubic-torus threshold; do not reuse `s_*` for both.

## 5. Verification and verdict

A pure standard-library exact certificate (114 checks, 0 failures) recomputes every rational identity and bracket, rebuilds the statement-locked, coarse, `H1`-supplied, and coarse-seed graphs, enumerates all inclusion-minimal bundles and minimal hitting sets, checks acyclicity and scope soundness, and confirms each errata test. Exact rational decisions are used throughout; transcendental bounds use explicit rational series with remainder bounds.

**Verdict.** The consumer E / mass-gap / H2 theorem cards, exact constants, corrected bundles, and errata register are established at finite-graph and rational-arithmetic scope, conditional on their named hypotheses. All actual four-dimensional SU(2) Wilson inputs - the one-sided seed, terminal clustering, scalar and frame Wightman inputs, the Balaban reading leaves, `R47`, `I2`, `H1`, diagonal `(H2)`, Def.-44 limit and regularity, and the all-groups lift - remain open. No mass-gap, existence, or Clay theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
