# Certified two-sided improvement of the inner-bidisc Cauchy-min constant

## Summary

For holomorphic `f` on the unit bidisc with `|∂_z f|,|∂_w f| <= 1`, let

```
kappa_* = sup { |∂_z∂_w f(a,b)| : |a|,|b| <= 1/2 }.
```

Using exact rational interval arithmetic we prove

```
1.010 < kappa_* <= 1.283,
```

strictly inside the previous bracket `[1, 13/10]`. The lower bound comes from an explicit symmetric non-product rational polynomial with a certified sup-norm bound; the upper bound comes from a certified evaluation of the Schwarz-Pick/Cauchy fixed-point majorant at the rational point `1283/1000`. The exact value remains open (numerically the majorant fixed point is near `1.2824`).

## Labels and scope

- **Theorem 1 (`PROVED`):** the supremum reduces to `(a,b)=(1/2,1/2)` by the maximum-modulus principle in each variable and rotation invariance.
- **Theorem 2 (`PROVED`):** `kappa_* <= 1.283`; certified interval `Phi(1.283) ∈ [1.2817126133, 1.2817577322] < 1.283`.
- **Theorem 3 (`PROVED`):** `kappa_* >= 1.010278693 > 1.010`; explicit witness with certified norm bound `K = 1.377916816`.
- **Scope:** pure complex analysis on the bidisc (the inner-polydisc mixed-derivative lemma used in the tree-localisation step of the renormalization chain). No 4D SU(2) Wilson theorem, no mass-gap or continuum claim. The exact constant remains `OPEN`.

## 1. Reduction to a single point

Let `f` be holomorphic on `D^2` (`D` the unit disk) with `|f_1|,|f_2|<=1`, where `f_1=∂_z f`, `f_2=∂_w f`. For fixed `b` with `|b|<=1/2`, `a↦f_12(a,b)` is holomorphic on `D`, so its maximum modulus on `|a|<=1/2` is attained on `|a|=1/2`; repeating in `b` puts the supremum on `|a|=|b|=1/2`. For `a=(1/2)e^{iα}`, `b=(1/2)e^{iβ}`, the rotation `f(e^{iα}z,e^{iβ}w)` preserves the two constraints and multiplies `f_12(a,b)` by a phase. Hence `kappa_* = sup |f_12(1/2,1/2)|`.

## 2. Upper bound `kappa_* <= 1.283`

Fix `f` admissible and put `g(w)=f_1(1/2,w)`, a Schur function (`|g|<=1`). For each `z∈D`, the slice `w↦f_2(w,z)` maps `D` into `D` and has derivative `f_12(1/2,z)=g'(z)` at `w=1/2`. Schwarz-Pick at `w=1/2` gives

```
|g'(z)| <= (1-|f_2(1/2,z)|^2)/(1-1/4) <= 4/3 =: M                 (z∈D).
```

Let `k=|g'(1/2)|`. Schwarz-Pick for `g` at `b=1/2` gives `k <= M(1-|g(1/2)|^2)`, so `|g(1/2)| <= A(k):=sqrt(1-3k/4)` (as `k<=M`). Since `|g'|<=M`,

```
|g(e^{iθ})| <= min(1, A(k)+M d(θ)),    d(θ)=|e^{iθ}-1/2|=sqrt(5/4-cosθ).
```

Cauchy's derivative formula at `b=1/2` yields

```
k <= Phi(k) := (1/π)∫_0^π min(1, A(k)+M d(θ))/d(θ)^2 dθ.
```

`Phi` is nonincreasing. If `k>C:=1283/1000`, then `k<=Phi(k)<=Phi(C)`; so it suffices to prove `Phi(C)<C`. Put `A=sqrt(1-3C/4)`, `d_c=(1-A)/M`, and substitute `t=tan(θ/2)`. With `t_c=sqrt((4d_c^2-1)/(9-4d_c^2))` and `J(t)=∫_0^t du/sqrt((1+u^2)(1+9u^2))`,

```
Phi(C) = 4/3 - (8/(3π))(1-A) arctan(3t_c) + (16/(3π)) J(t_c).
```

All quantities are enclosed with exact `Fraction` interval arithmetic (outward rounding at `10^{-24}`): `π` by Machin's formula `π=16 arctan(1/5)-4 arctan(1/239)` with alternating-series remainders; square roots by integer square roots; `arctan(3t_c)` by a 90-term alternating series (`3t_c<1`); `J(t_c)` by monotone Riemann bounds using the decreasing integrand `u↦1/sqrt((1+u^2)(1+9u^2))` with `2048` subdivisions. The result is

```
Phi(1.283) ∈ [1.2817126133, 1.2817577322] < 1.283,
```

hence `kappa_* <= 1.283`. Negative control: the same predicate at `C=1.25` gives `Phi(1.25) ∈ [1.30894482,1.30903124] > 1.25` and fails.

## 3. Lower bound `kappa_* >= 1.010`

The previous lower bound `1` is attained by `f(z,w)=zw` (`f_1=w`, `f_2=z`, `f_12=1`), and product functions of `zw` alone cannot exceed `1` on `|a|,|b|<=1/2`. Take instead the symmetric rational polynomial

```
f(z,w)=a(z+w)+b zw+c(z^2w+zw^2)+d z^2w^2+e(z^2+w^2),
a=-879/6250, b=63379/50000, c=2269/50000, d=1687/50000, e=1881/100000.
```

Then

```
f_1(z,w)=A(w)+z B(w),  A(w)=a+bw+cw^2,  B(w)=2e+2cw+2dw^2,
f_2(z,w)=A(z)+w B(z),  f_12(1/2,1/2)=b+2c+d=17401/12500=1.39208.
```

For `|w|=1`, `max_{|z|=1}|A(w)+zB(w)|=|A(w)|+|B(w)|`; by the maximum-modulus principle on the bidisc, `||f_1||_inf=||f_2||_inf=max_{0<=θ<=π}F(θ)` with `F(θ)=|A(e^{iθ})|+|B(e^{iθ})|`. Let `L=(|b|+2|c|)+(2|c|+4|d|)=1.58406`; then `|F'|<=L`. On the grid `θ_i=π i/N`, `N=4096`, `cos θ_i, sin θ_i` are enclosed by Taylor polynomials with Lagrange remainder `<=|m|^{25}/25!` at the rational midpoint of `[π_lo i/N, π_hi i/N]`, widened by the interval half-width; interval evaluation of `|A|,|B|` plus the Lipschitz term `L π_hi/(2N)` gives

```
max_{θ∈[0,π]} F(θ) <= 1.377916816 =: K,   (b+2c+d)/K >= 1.010278693 > 1.010.
```

Scaling `f` by the positive rational `1/K` yields an admissible function with mixed derivative at least `1.010278693` at `(1/2,1/2)`. The unrounded grid maximum is `1.377309337` (ratio `1.010724`); the certified Lipschitz term is `0.000607`. All of `a,c,d,e` are nonzero, so the witness is genuinely non-product. Corruption control: tripling `a` drops the certified ratio to `0.8369 < 1.010` and the predicate fails.

## 4. Reproducibility

Run `python3 public_checks.py` in a directory containing it; it writes `certify.log` and `bounds.csv`. Pure Python 3 standard library (`fractions`, `math`, `os`, `sys`), deterministic, no network. Result: `SUMMARY PASS=7 FAIL=0 TOTAL=7`, including the two corruption controls, the base witness `f=zw`, and the certified bounds above.

## 5. Relation to the inherited ceiling and open status

The previous ceiling `13/10=1.3` used the same Schwarz-Pick/Cauchy inequality; our certified `1.283` strictly improves it, and the interval enclosure shows the fixed point of the majorant lies just below `1.283` (numerically about `1.2824`). The previous numerical root `~1.282380` was not a proof input; here `kappa_*<=1.283` is proved. The previous lower bound `1` was tight only in the product class; the polynomial witness proves `kappa_* > 1.010` in the full class. The exact value of `kappa_*` remains open, and no statement about 4D SU(2) Wilson theory, mass gap, or continuum existence is made or implied.

**Credit.** The problem formulation, the `13/10` ceiling, the fixed-point majorant and the product-function note are taken from prior read-only campaign reports; all interval code, the witness and the two-sided certificate were produced for this note using the Python standard library only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
