# 4D SU(2) Wilson Six-Plaquette Star Fusion: Exact Connected Couplings and Certified Non-Closure of Single-Plaquette / Low-Body RG Kernels

## Integrator card

- **Role / lane:** Computation/Certification 2 (E2), Campaign C20.
- **Ledger item moved:** `C20-L2` (actual-Wilson-compatible no-go to a load-bearing bridge lemma), with certified data for related `C20-L6`.
- **Exact claims and labels:**
  - `PROVED` (formal power series near x = 0, actual 4D SU(2) Wilson local link integral): for the six-plaquette star kernel `W_x(A_1,...,A_6)=int dU prod_{k=1}^6 exp(x chi_{1/2}(U A_k))`, the connected m-plaquette central-sign cumulants are `C_2(x) = 4 x^2 - (100/3) x^4 + (2408/9) x^6 + ...`, `C_4(x) = -16 x^4 + (640/3) x^6 - (9856/5) x^8 + ...`, `C_6(x) = 320 x^6 - 3584 x^8 + ...` (exact rational series through x^20). Hence `C_2, C_4, C_6` are all nonzero; the exact fused kernel is not a product/sum of single-plaquette weights and cannot be represented as a sum of terms depending on at most five of the six plaquettes.
  - `PROVED` + certified interval computation (actual 4D SU(2) Wilson local star kernel at standard Wilson couplings `beta_W = 1, 2, 4`, i.e. `x = 1/4, 1/2, 1`): rigorous rational Bessel/atanh intervals and an independent exact rational product-sign check certify `C_6 > 0` at all three couplings (e.g. `C_6(1/4) = 0.043568762750574293182`, `C_6(1) = 8.3228560358354856605`, each certified to 20 digits) and nonzero signs for `C_2` and `C_4`.
  - `PROVED` exact constants: `G(y)=log F(y)= y^2/2 - y^4/24 + y^6/144 - ...`, where `F(y)=int dU exp(y chi_{1/2}(U))=I_1(2y)/y`; `M_6 = int chi_{1/2}^6 dU = dim Inv(V_{1/2}^{tensor 6}) = 5`; finite-difference sum `delta_6 = 46080`; `C_6[6] = (delta_6/6!) M_6 = 64*5 = 320`.
- **Scope:** exact local star-fusion kernel of the actual 4D SU(2) Wilson action on one lattice link shared by six plaquettes (outer link sets disjoint, verified on the `L=4` torus). Formal series near `x=0` and certified at `beta_W=1,2,4`. No global infinite-volume, continuum, existence or mass-gap theorem is claimed; the Clay problem remains `OPEN`.
- **Constants:** `4`, `-100/3`, `-16`, `640/3`, `320`, `-3584`, `M_6=5`, `delta_6=46080`, `64*5=320`; certified values at `x=1/4,1/2,1` as listed below.
- **Files:** `CLAIM.md`, `REPORT.md`, `certify_star4d.py`, `certify_star4d.log`, `certificate.json`.
- **One-line public summary:** exact 4D SU(2) Wilson link integration generates genuine connected 2-, 4- and 6-plaquette couplings (leading `320 x^6`) and is certified non-factorizable at `beta_W=1,2,4`.
- **Opening exploited:** the C25 moonshot result that 2D exact RG leaves the Wilson form, whose 4D analog was left `OPEN` with the named next target "4D six-plaquette local fusion expansion (Clebsch-Gordan/6j) and the first generated multi-loop coupling"; the C08 report naming a rigorous 4D six-plaquette fusion estimate as a missing lemma; exact local intertwiner count `N_e(1^6)=5` and the cube-seam positivity data.
- **Check command:** `python3 certify_star4d.py` -> `certify_star4d.log`, `certificate.json`; pure Python 3 standard library, deterministic, reads no input files, **40 PASS / 0 FAIL**, including 13 rejected corrupted certificates.

---

## 1. Setup: actual 4D SU(2) Wilson star kernel

Let `SU(2)` carry normalized Haar measure. Put `chi_{1/2}(U) = Tr_fund(U) = 2 cos(theta) in [-2,2]` and let the single-plaquette Wilson weight be

\[
w_x(h) = \exp(x\, \chi_{1/2}(h)), \qquad x \ge 0 .
\]

This is the standard Wilson weight: `beta_W = 4 x` under `w = exp((beta_W/4) Tr U_p) = exp((beta_W/2) cos theta_p)`.

Fix a lattice link `e` in `Z^4` (or on an `L^4` torus with `L >= 3`). Exactly six plaquettes contain `e`. Write their holonomies as `U A_k`, `k=1,...,6`, where `U` is the link variable of `e` and `A_k` is the product of the other three link variables of plaquette `k`. On the `L=4` torus the six plaquettes have 18 distinct non-`e` links, three for each `A_k`, and these sets are pairwise disjoint (`six_plaquette_combinatorics(4)` in `certify_star4d.py`, PASS); hence `A_1,...,A_6` are independently specifiable link products and every tuple of central elements is realized by a genuine 4D Wilson link configuration.

Exact integration over the shared link gives the six-plaquette star kernel

\[
W_x(A_1,\dots,A_6) = \int_{SU(2)} dU \prod_{k=1}^6 w_x(U A_k).
\]

The remaining effective action on the six plaquettes is `log W_x`. We test its plaquette-body structure at the central configurations

\[
A_k = \varepsilon_k I, \qquad \varepsilon_k \in \{+1,-1\}\quad (k=1,\dots,6).
\]

Because `chi_{1/2}(U (-I)) = - chi_{1/2}(U)`, for these configurations

\[
W_x(\varepsilon_1 I,\dots,\varepsilon_6 I)
 = \int dU \exp\!\left(x \Big(\sum_{k=1}^6 \varepsilon_k\Big) \chi_{1/2}(U)\right)
 = F\!\left(x \sum_{k=1}^6 \varepsilon_k\right),
\]

where

\[
F(y) := \int_{SU(2)} dU \, e^{y \chi_{1/2}(U)}
 = \frac{I_1(2y)}{y}
 = \sum_{m=0}^{\infty} \frac{y^{2m}}{m!\,(m+1)!}. \tag{1}
\]

`F` is even, entire, `F(0)=1`, and `F(y)>0` for real `y`.

---

## 2. Exact connected cumulants and their leading coefficients

Let `G(y) := log F(y)`. Exact rational series from `F(y)` give

\[
G(y) = \frac{y^2}{2} - \frac{y^4}{24} + \frac{y^6}{144} - \frac{y^8}{720} + \frac{13 y^{10}}{43200} + O(y^{12}). \tag{2}
\]

For `m in {2,4,6}` define the connected m-plaquette central-sign cumulant (flipping the signs of `m` selected plaquettes and keeping the other `6-m` at `+I`):

\[
C_m(x) := \sum_{k=0}^{m} (-1)^k \binom{m}{k} G\!\left((6-2k)x\right). \tag{3}
\]

Explicitly, using evenness of `G`,

\[
C_2(x) = G(6x)-2G(4x)+G(2x), \qquad
C_4(x) = G(6x)-4G(4x)+7G(2x),
\]
\[
C_6(x) = 2\bigl(G(6x)-6G(4x)+15G(2x)\bigr).
\]

Exact `Fraction` power-series arithmetic through `x^20` (`certify_star4d.py`, `certificate.json`) gives:

\[
C_2(x) = 4 x^2 - \frac{100}{3} x^4 + \frac{2408}{9} x^6 - \frac{19360}{9} x^8 + \dots, \tag{4}
\]
\[
C_4(x) = -16 x^4 + \frac{640}{3} x^6 - \frac{9856}{5} x^8 + \dots, \tag{5}
\]
\[
C_6(x) = 320 x^6 - 3584 x^8 + \frac{163072}{5} x^{10} + \dots. \tag{6}
\]

The coefficients are exact rationals in `certificate.json` (`C2_series`, `C4_series`, `C6_series`).

### 2.1 Independent SU(2) fusion check of `C_6[6] = 320`

The order-`x^6` coefficient of `W_x` at the central signs is, before logarithms,

\[
[x^6]\,W_x(\varepsilon)
 = \frac{1}{6!}\Big(\sum_k \varepsilon_k\Big)^6
   \int dU \, \chi_{1/2}(U)^6
 = \frac{S^6}{720} M_6,
\]

where `M_6 = int chi_{1/2}(U)^6 dU = dim Inv(V_{1/2}^{tensor 6})`. The SU(2) Clebsch-Gordan recursion (`singlet_multiplicity(6)` in the script) gives

\[
M_6 = 5 .
\]

The sixth finite difference of `S^6 = (6-2k)^6` over the 6 signs is

\[
\delta_6 = \sum_{k=0}^{6} (-1)^k \binom{6}{k} (6-2k)^6 = 46080 .
\]

Because `C_6` is the sixth mixed difference of `log W`, its leading order equals that of `W`, hence

\[
C_6[6] = \frac{\delta_6}{6!}\,M_6 = \frac{46080}{720}\cdot 5 = 64\cdot 5 = 320. \tag{7}
\]

This independently reproduces the row `C6 = 320 x^6 + ...` and is consistent with the local six-valent intertwiner multiplicity `N_e(1^6)=5` and the cube-seam `6j`/cube amplitude `1/16` data of the C08 red-team and spin-network reports (different spin-network graph, same local SU(2) representation theory).

### 2.2 Structural no-go

For any function `Phi(A_1,...,A_6)` that is a sum of terms each depending on at most `5` of the six arguments, the mixed difference `Delta_1 ... Delta_6` over the two-point flips `A_k in {+I,-I}` annihilates every term (each term omits some `A_j`, and summing over its two values cancels). Since `C_6(x)` is exactly this mixed difference applied to `log W_x`, and `C_6(x) = 320 x^6 + O(x^8) != 0`, we obtain:

**Theorem (4D six-plaquette fusion non-closure).** For the exact 4D SU(2) Wilson single-link integration kernel:

1. `log W_x` is not a sum of functions each depending on at most five of the six plaquette transports (in particular not a sum of single-plaquette terms); the failure is already visible in `C_2(x) = 4 x^2 + ... != 0` for single-plaquette factorization, in `C_4(x) = -16 x^4 + ... != 0` against every at-most-3-body representation, and in `C_6(x) = 320 x^6 + ... != 0` against every at-most-5-body representation.
2. The exact single-link RG kernel therefore generates genuine connected multi-plaquette couplings: a `2`-plaquette coupling starting at `4 x^2`, a `4`-plaquette coupling starting at `-16 x^4`, and a `6`-plaquette coupling starting at `320 x^6`.
3. This is a local no-go to the load-bearing bridge lemma "exact 4D SU(2) Wilson link integration preserves a single-plaquette (or bounded-body) form" and supplies the first explicit 4D six-plaquette fusion coefficients left open by the 2D C25 exact-RG non-closure result.

Scope note: the theorem is exact as a formal power series near `x=0`; the certified intervals below extend the non-vanishing of `C_2, C_4, C_6` to `beta_W = 1, 2, 4` for the same local star kernel. It does not assert a global nonperturbative RG or mass-gap theorem at `beta ~ 1`.

---

## 3. Rigorous interval certification at `beta_W = 1, 2, 4`

`certify_star4d.py` certifies nonzero signs of `C_2, C_4, C_6` by two independent routes:

1. **Exact rational product signs.** Since `C_2 = log(F_6 F_2 / F_4^2)`, `C_4 = log(F_6 F_2^7 / F_4^4)`, and `C_6 = 2 log(F_6 F_2^{15} / F_4^6)` with `F_S := F(Sx) > 0`, comparing exact rational interval products of `F(2x), F(4x), F(6x)` certifies the sign without any logarithm (`product_sign`).
2. **Rigorous Bessel and atanh intervals.** `F(y)` is summed through `m=55` with the positive geometric tail bound `term_M * r/(1-r)`, `r = y^2/((M+1)(M+2))`; the endpoints are rounded outward to a `10^-30` rational grid; `ln` is bracketed by the positive atanh series with rigorous geometric remainder and `ln 2` bounds (`log_frac_bounds`, `round_out_interval`). All arithmetic uses `fractions.Fraction`.

Certified values (`x=1/4,1/2,1` correspond to standard `beta_W=1,2,4`):

| `x` | `beta_W` | `C_2(x)` certified | `C_4(x)` certified | `C_6(x)` certified |
|---:|---:|---:|---:|---:|
| `1/4` | 1 | `+0.16333357259232973170` | `-0.029940216085305588850` | `+0.043568762750574293182` |
| `1/2` | 2 | `+0.31180508045374029365` | `-0.073568915345554806765` | `+0.93865207189493916267` |
| `1` | 4 | `+0.38957406894093805321` | `+0.69041062489121365876` | `+8.3228560358354856605` |

(The table prints the certified enclosures to 20 digits; the exact `Fraction` endpoints are in `certificate.json`.) At all three couplings `C_6 > 0`, so the genuine six-plaquette coupling is certified nonzero at `beta_W = 1, 2, 4`, not only as a formal leading term.

Related exact star values at the symmetric point `A_k = I` (all six): `W_x(I,...,I) = F(6x)` is certified as `2.6355801449350729310` at `x=1/4`, `20.447312259213412620` at `x=1/2`, and `3023.5581302731386002` at `x=1`.

---

## 4. Corruption tests and verifier

`verify_certificate` recomputes from definitions: `F_series`, two independent `log` series algorithms (recurrence `A'=G'A` and derivative/reciprocal `A'/A`), all `C_m` series, the leading coefficients, the SU(2) fusion `M_6=5`, `delta_6=46080`, the identity `C_6[6]=64*5=320`, the `L=4` disjoint-link combinatorics, all interval enclosures and exact product signs. The good certificate passes.

Thirteen deliberately corrupted certificates are each rejected by the verifier and logged as PASS:
- `C2_series[2]` `4 -> 5`;
- `C4_series[4]` `-16 -> -15`;
- `C6_series[6]` `320 -> -320`;
- `G_series[2]` `1/2 -> 1/3`;
- `G_series[4]` `-1/24 -> 0`;
- `M_6` `5 -> 6`;
- `delta_6` `46080 -> 46000`;
- `C_6(1/4)` interval mutated to a negative bracket;
- `C_2(1/4)` exact product sign flipped;
- `x` value `1/4 -> 1/3`;
- `beta_W` value `1 -> 1/2`;
- `combinatorics.disjoint` set `False`;
- `C6_series` truncated by one entry.

Output: `SUMMARY PASS=40 FAIL=0` (`certify_star4d.log`).

---

## 5. Opening -> result -> ledger change

- **Opening exploited:** C25 2D exact-RG non-closure (`W_x` not of Wilson form; mismatch `-x^4/24`), whose 4D analog was explicitly left `OPEN`, and the named missing 4D six-plaquette fusion estimate.
- **Result:** exact 4D SU(2) Wilson six-plaquette star-fusion expansion with connected cumulants `C_2 = 4x^2 - (100/3)x^4 + ...`, `C_4 = -16x^4 + (640/3)x^6 + ...`, `C_6 = 320x^6 - 3584x^8 + ...`; exact SU(2) fusion identity `C_6[6]=64*M_6=320`; rigorous certified nonzero signs at `beta_W=1,2,4`; 13 corruption tests rejected.
- **Ledger change (C20-L2):** from `OPEN` to a checked actual-Wilson-compatible local no-go: the load-bearing "single-plaquette / bounded-body Wilson closure under exact link RG" bridge fails already at order `x^2` and has a genuine six-plaquette obstruction of leading order `320 x^6`; certified non-vanishing at `beta_W=1,2,4` extends this local obstruction into the `beta ~ 1` regime. The global actual 4D SU(2) Wilson measure, infinite-volume limit, mass gap, and Clay problem remain `OPEN`.
- **Related ledger change (C20-L6):** supplies certified exact local star weights at `beta_W=1,2,4` (`x=1/4,1/2,1`), usable as benchmark values for finite-box star/transfer codes.

## 6. Files and reproduction

Run from this slot directory:

```sh
python3 certify_star4d.py
```

Outputs: `certify_star4d.log` (40 PASS / 0 FAIL, deterministic, pure Python 3 standard library, no file reads, no network) and `certificate.json` (exact rational series, constants, interval endpoints, combinatorics certificate). The check script itself contains the independent verifier and the 13 corruption tests.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
