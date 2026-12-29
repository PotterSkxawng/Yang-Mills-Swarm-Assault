# Pressure-defect doubling route to the Wilson finite-box defect criterion: exact telescoping, sharpness, and a strong-coupling finite-box positive control

**Scope.** This report studies the source-faithful one-sided finite-box defect criterion `E` for the periodic four-dimensional `SU(2)` Wilson torus: there exist an admissible physical side `\ell_0` and a cutoff `K` such that

```
D_N(h;\ell_0) := 16 log Z_N(\ell_0) - log Z_N(2\ell_0) <= 2/137    for every N >= K,
```

where `Z_N(S)` is the periodic 4D `SU(2)` Wilson torus partition function at lattice spacing `a_N = L^{-N}`, physical side `S`, and exact-shooting coupling `\beta_N(h)`. Everything proved here is exact finite-volume algebra, an exact sharpness construction in an abstract positive-partition class, or a strong-coupling finite-box bound for actual `SU(2)` Wilson tori. The exact-shooting criterion itself, along with continuum existence, UV-OS, mass gap and the Clay problem, remains **OPEN**. No finite-box, abstract-class, strong-coupling or conditional result is promoted to an exact-shooting continuum theorem.

## 1. Pressure-defect reformulation

Let `p_N(S) := S^{-4} log Z_N(S)`. Since `(2S)^4 = 16 S^4`,

```
D_N(h;S) = 16 log Z_N(S) - log Z_N(2S) = 16 S^4 [ p_N(S) - p_N(2S) ].
```

Hence the one-sided criterion `E` is exactly equivalent to

```
there exist admissible \ell_0 and K such that
p_N(\ell_0) - p_N(2\ell_0) <= 1/(1096 \ell_0^4)    for every N >= K,
```

because `16/(1096) = 2/137` and `1096 = 8·137`. This is a one-scale statement about the finite-volume pressure density under box doubling, not a transfer-spectrum or trace-ratio statement.

On a finite periodic 4D torus with `n` sites per direction, `P_n = 6 n^4` plaquettes, `P_{2n} = 16 P_n`. Writing `\varphi_n = (\log Z_{n^4})/P_n` gives the per-plaquette identity

```
D_n = 16 P_n ( \varphi_n - \varphi_{2n} ).
```

## 2. Weighted dyadic telescoping and the summability route

For `S > 0` put `S_j = 2^j S` and `D_j = D_N(h;S_j)`. Since `S_j^4 = 16^j S^4` and `D_j = 16 S_j^4(p_N(S_j) - p_N(S_{j+1}))`,

```
sum_{j=0}^{M-1} 16^{-j} D_N(h; 2^j S)
    = 16 S^4 [ p_N(S) - p_N(2^M S) ].
```

The weights `16^{-j} = 2^{-4j}` are forced by four-dimensional volume scaling. If the thermodynamic pressure limit `p_N(\infty) = lim_{M\to\infty} p_N(2^M S)` exists, then

```
sum_{j>=0} 16^{-j} D_N(h; 2^j S) = 16 S^4 [ p_N(S) - p_N(\infty) ].
```

**Dyadic-summability route.** Suppose there exist admissible `\ell_0` and `K` such that for every `N >= K`, `p_N(\infty)` exists and

```
sum_{j>=0} 16^{-j} | D_N(h; 2^j \ell_0) | <= 2/137.
```

The `j=0` term has weight one, so `|D_N(h;\ell_0)| <= 2/137` for all `N >= K`; the one-sided criterion `E` follows (and so does the stronger two-sided criterion). If in addition the finite-volume pressure is monotone along dyadic boxes, `p_N(2^j\ell_0) >= p_N(2^{j+1}\ell_0)` for all `j,N`, then every `D_j >= 0` and the weighted absolute sum equals the signed telescoping sum, so the hypothesis is exactly a uniform thermodynamic pressure-excess bound

```
16 \ell_0^4 [ p_N(\ell_0) - p_N(\infty) ] <= 2/137    for all N >= K,
equivalently  p_N(\ell_0) - p_N(\infty) <= 1/(1096 \ell_0^4).
```

Consequently the exact missing analytic input of this route is a uniform dyadic pressure-defect summability (or pressure-excess) bound for actual Wilson boxes at the exact-shooting couplings. It is independent of the transfer-trace/tuned-box route and of the fixed-side cutoff-convergence handoff: it takes a box-doubling (`S -> infinity`) limit at fixed cutoff `N`, not a cutoff limit at fixed `S`. Using clustering or a mass gap derived from the defect criterion to prove it would be circular.

## 3. Exact strictness and sharp threshold in an abstract positive-partition class

Take an abstract dyadic tower `S_j = 2^j S_0` with positive partition functions defined by

```
log Z(S_j) = S_j^4 p_\infty + c_j,   Z(S_j) = exp(log Z(S_j)) > 0,
p(S_j) = p_\infty + c_j / S_j^4,
```

for arbitrary real `p_\infty, c_j`. Then `D_j = 16 c_j - c_{j+1}`. These are exact positive partition functions, not claimed to be Wilson or reflection-positive; in particular negative-`D` examples below are abstract positive-partition sharpness witnesses only (in the physical reflection-positive Wilson setting the purity form gives `D_N >= 0`).

- **Strictness.** Choose any `a > 0` and set `c_0 = 0`, `c_j = a/j` for `j >= 1`. Then `D_0 = -a <= 2/137`, so the criterion holds at `S_0` for every `a > 0`; the pressure `p(S_j) = p_\infty + a/(j S_j^4)` has limit `p_\infty`, though it rises from `j=0` to `j=1`; the weighted absolute sum has `j=0` term `a > 2/137` whenever `a > 2/137`, so the summability hypothesis fails. For a strictly monotone-pressure example, set `c_0 = a/16` and `c_j = a/j` for `j >= 1`. Then `p_0 = p_1 > p_2 > ...` decreases to `p_\infty` (monotone pressure and a pressure limit both hold), `D_0 = 16 c_0 - c_1 = 0 <= 2/137` so the criterion holds at `S_0`, yet the weighted absolute sum equals `a > 2/137` for `a > 2/137`, so the summability hypothesis fails. Even with `0 < D_0 <= 2/137`, the choice `D_0 = 1/137`, `D_1 = 32/137`, `D_j = 0` for `j >= 2`, with `p` decreasing to `p_\infty`, gives weighted absolute sum `1/137 + (1/16)(32/137) = 3/137 > 2/137` while the criterion holds at `S_0`.
- **Sharp threshold.** For every `T > 2/137`, set `p_0 = p_\infty + T/(16 S_0^4)` and `p_j = p_\infty` for all `j >= 1`. Then pressure decreases to `p_\infty`, `D_0 = T`, `D_j = 0` for `j >= 1`, the weighted absolute sum equals `T`, and the criterion fails at `S_0`. Thus no threshold larger than `2/137` can replace `2/137`, monotone pressure plus a limit alone does not imply the criterion, and the summability route is strictly stronger than the criterion. At `T = 2/137` the boundary is accepted because the inequality is non-strict.

## 4. Actual `SU(2)` Wilson strong-coupling finite-box positive control

For an integer `n >= 1`, let `\Lambda_n` be the periodic 4D lattice torus with `n` sites in each direction, spacing `a = 1`, `P_n = 6 n^4` plaquettes, normalized Haar link measure, and

```
Z_n(\beta) = integral product_l dU_l  exp( beta sum_p (1/2) Re tr U_p ).
```

Replacing the exponent by `beta sum_p (1 - (1/2) Re tr U_p)` multiplies `Z_n` by `e^{-beta P_n}` and leaves `D_n = 16 log Z_n - log Z_{2n}` unchanged since `P_{2n} = 16 P_n`; the bound below is therefore independent of constant-per-plaquette action shifts. For every `U_p` in `SU(2)`, `|(1/2) Re tr U_p| <= 1`, so `e^{-beta P_n} <= Z_n <= e^{beta P_n}` and `|log Z_n| <= beta P_n`. Hence

```
|D_n(\beta)| <= 16 beta P_n + beta P_{2n} = 192 beta n^4.
```

For every `n >= 1` and `0 <= beta <= 1/(13152 n^4)` (since `192/13152 = 2/137` and `13152 = 96·137`),

```
|D_n(\beta)| <= 2/137.
```

This proves the one-sided criterion and its two-sided strengthening on a genuine infinite family of periodic 4D `SU(2)` Wilson finite-box pairs in the strong-coupling regime `beta <= 7.6e-5/n^4`. It is a finite-box positive control: the exact-shooting sequence has `beta_N(h)` growing linearly with `N`, so this bound does not prove the exact-shooting criterion and makes no continuum or mass-gap claim.

## 5. Reproduction and labels

- Exact deterministic checks (pure Python 3 standard library, `fractions`, no file reads or network) cover threshold arithmetic, the pressure-defect identity, weighted telescoping, summability implications, monotone-pressure equivalence, sharpness families, the strong-coupling finite-box constant `1/13152`, and negative/corruption controls. Command: `python3 checks.py`.
- Labels: pressure identities, weighted telescoping, and sharpness constructions are exact algebra; the dyadic-summability implication is conditional on its stated uniform pressure-defect hypothesis; the strong-coupling bound is exact for actual `SU(2)` finite-box tori only. Actual `SU(2)` exact-shooting `E`, existence, UV-OS, mass gap and Clay remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
