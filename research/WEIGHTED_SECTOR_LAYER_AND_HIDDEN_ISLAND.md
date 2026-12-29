# Weighted sector-layer theorem for direct X_avg and a closed-form hidden-island family

**Scope.** Exact algebra and finite-dimensional testbed results. They sharpen the bookkeeping of the `(LD)+(SC) => (X_avg)` bridge and record a closed-form family of hidden-latent counterexamples to uniform `(SC)` in a site-cube toy. No actual 4D SU(2) Wilson estimate is proved here: `(LD)`, `(SC)`, `(X_avg)`, `(BL)`, `(H2)`, existence, and mass gap for the Wilson law remain open.

**Source and dedupe.** This note harvests two exact items from a late B2 working report on the direct `X_avg` route that were not carried into the public archive. The same working report's all-`V` hidden-fibre formula `ldr2_last = 3/[4(V+1)]` and its `V <= 128` long-correlation Gaussian table already appear in public E2/E3 notes and are not claimed as new here. The single-weight bridge `B_dir = C_L^2 q^2 C_sec/(1-rho)`, the legal-torus hidden-island construction, and the product covering theorem are already public and are quoted only as context.

---

## 1. Two-parameter weighted sector-layer theorem

Use the standard layer notation of the direct `X_avg` route: `Delta_{x,r}` are the orthogonal layer increments of `g_x = (I-P_T)F`, `q = xi/(1-xi)`, and `(X_avg)` means `S <= (epsilon_X/n') A` with `epsilon_X <= B_dir/n'`.

**Theorem 1.1 (`PROVED`, exact algebra).** Let `0 < rho_L < 1` and `rho_L^2 < rho_S < 1`. Assume the weighted bounds

- `(LD)_{rho_L}`: `||P'_x(h o c)|| <= C_L q rho_L^r ||h||` for `h in Ran Delta_{x,r}`;
- `(SC)_{rho_S}`: `sum_x sum_{r>=0} rho_S^r ||Delta_{x,r}F||^2 <= (C_sec(rho_S)/n') sum_x ||g_x||^2`.

Then `(X_avg)` holds with

\[
epsilon_X \le \frac{B_{\rm dir}}{n'},\qquad
B_{\rm dir}=\frac{C_L^2 q^2 C_{\rm sec}(\rho_S)}{1-\rho_L^2/\rho_S}.
\tag{1.1}
\]

**Proof.** Put `h_r = Delta_{x,r}F`. By `(LD)_{rho_L}` and the triangle inequality,

\[
\|P'_x(g_x\circ c)\|\le C_L q\sum_{r\ge0}\rho_L^r\|h_r\|.
\]

Write `rho_L^r = (rho_L^r/rho_S^{r/2}) rho_S^{r/2}` and apply Cauchy-Schwarz:

\[
\Bigl(\sum_{r\ge0}\rho_L^r\|h_r\|\Bigr)^2
\le \Bigl(\sum_{r\ge0}(\rho_L^2/\rho_S)^r\Bigr)
\Bigl(\sum_{r\ge0}\rho_S^r\|h_r\|^2\Bigr)
=\frac{1}{1-\rho_L^2/\rho_S}\sum_{r\ge0}\rho_S^r\|h_r\|^2.
\]

Summing over `x`, using `(SC)_{rho_S}` and the exact layer identities, gives (1.1). The single-weight theorem is the special case `rho_S = rho_L = rho`. QED.

**Corollary 1.2 (`PROVED` calculus; exact Decimal verification).** For the product single-link lower bound `C_sec(rho) = 2(d+1-rho)/(1-rho)`, put `a = rho_L^2`. Minimizing `B_dir` over `rho_S in (a,1)` is equivalent to minimizing

\[
g(\rho)=\frac{\rho(d+1-\rho)}{(1-\rho)(\rho-a)}.
\]

Its derivative numerator is

\[
N'D-ND'=(d-a)\rho^2+2a\rho-(d+1)a,
\]

which is negative as `rho -> a+` and positive at `rho = 1`, so the unique stationary point is the minimum:

\[
\rho_S^*=\frac{\sqrt{a\,d\,(d+1-a)}-a}{d-a}.
\tag{1.2}
\]

The optimized coefficient is `B_dir = 2 C_L^2 q^2 g(rho_S^*)`; the single-weight allocation is `2 C_L^2 q^2 g(rho_L) = C_L^2 q^2 C_sec(rho_L)/(1-rho_L)`.

| `rho_L` | `rho_S^*` from (1.2) | old factor `/ (C_L^2 q^2)` | new factor `/ (C_L^2 q^2)` | old/new gain |
|---:|---:|---:|---:|---:|
| `9/20` | `0.465776866423` | `30.082645` | `30.031388` | `1.001707` |
| `9/16` | `0.575056658488` | `46.367347` | `46.302469` | `1.001401` |
| `1/10` | `0.109465202525` | `12.098765` | `12.087608` | `1.000923` |
| `3/4` | `0.755579975256` | `136.000000` | `135.911051` | `1.000654` |

Thus within this geometric-weight family the single-weight allocation loses at most `0.171%` on the tested values (`<= 0.2%`); a larger improvement requires a different representation or weight, not a multiplicative reweighting.

## 2. Closed-form hidden-island family in the site-cube toy

**Definition (`site-cube toy`, non-Wilson).** Coarse links are sites of a `d`-dimensional torus, and the cube at `x` is `T(x) = x + {0,...,n-1}^d`. The depth of a site at offset `k` is `min_i min(k_i, n-1-k_i)`. Fix an axis-aligned island `S` of `m^d` sites (`m <= n`) carrying a latent Rademacher variable `Z`, with slack `s = n-m`. The exterior reveals `Z` iff some link of `S` lies outside `T(x)`; hence `g_x = Z` if `S subset T(x)` and `g_x = 0` otherwise. When `S subset T(x)`, the island first appears at layer `r_min(x) = min_{e in S} depth_x(e)`.

**Theorem 2.1 (`PROVED` counting; exact enumeration check).** Let `Q_0 = #{x : S subset T(x)}` and `Q_1 = sum_x rho^{r_min(x)} 1[S subset T(x)]`. In the site-cube geometry above,

\[
Q_0=(s+1)^d,
\qquad
Q_1=\sum_{a\in\{0,\ldots,s\}^d}\rho^{\min_i\min(a_i,s-a_i)}
=(s+1)^d-(1-\rho)\sum_{r=1}^{\lfloor s/2\rfloor}\rho^{r-1}(s-2r+1)^d,
\]

and the required `(SC)` constant is

\[
C_{\rm sec}^{\rm island}(n,m,d,\rho)=n\,\frac{Q_1}{Q_0}.
\tag{2.1}
\]

**Consequences (`PROVED`).**

1. `s = 1` (`m = n-1`): `Q_1 = Q_0`, so `C_sec^island = n` exactly for every `d` and every `rho`; the island saturates the trivial ceiling `C_sec <= n`.
2. Fixed `s >= 1`: `C_sec^island/n -> c(s,d,rho) := 1-(1-rho)(s+1)^{-d}\sum_{r=1}^{\lfloor s/2\rfloor}\rho^{r-1}(s-2r+1)^d > 0`. At `d = 4, rho = 1/2`: `c(2)=161/162`, `c(4)=0.934800`, `c(8)=0.791657`.
3. Regime `1 << s << n`: `Q_1/Q_0 ~ 2d/[(1-rho)s]`, hence `C_sec^island ~ 2dn/[(1-rho)s] -> infinity` for any slack `s = o(n)`. Example: `d = 4, rho = 1/2, s = 64, n = 2000` gives `C_sec^island = 429.9323`.

This is a finite site-cube testbed statement about non-Wilson laws with a shared latent bit. It does not contradict any public Wilson estimate and does not assert a counterexample to `(SC)` for the actual 4D SU(2) Wilson law.

## 3. Reproduction

`weighted_sector_layer_checks.py` is pure Python 3 standard library (exact `Fraction`, `Decimal`, finite enumeration; deterministic; reads no files):

- exact finite-prefix Cauchy-Schwarz checks for the weighted theorem;
- exact derivative-polynomial identity for `d = 1..5` and bisection root/minimum certificates for the table in Corollary 1.2;
- direct enumeration of `Q_0, Q_1` for `d = 1,2,3` and several slacks and `rho`, confirming the closed form (2.1), the `s = 1` saturation, the displayed constants, and the large-slack value;
- dedupe consistency checks of `ldr2_last = 3/[4(V+1)]` for `V = 4,8,16,32,64,128` and the already-public `V = 16` list.

Log: `128 PASS / 0 FAIL`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
