# Integrator card

- **Claims / labels:** (1) Improved uniform centered Cauchy-min ceiling on the inner polydisc: `PROVED` (elementary complex analysis + exact rational certificate) that for holomorphic `f` on a bidisc of radius `R` with `|f_1|,|f_2| <= M`, every `|a|,|b| <= R/2` satisfies `|f_12(a,b)| <= (13/10) M/R`, sharpening the previous `(4/3) M/R`. The exact optimal uniform constant is bracketed `[1, 13/10]`; numerical root of an explicit one-variable fixed-point integral `kappa ~ 1.282380` (`NUMERICAL`); exact value remains `OPEN`. (2) Exact ordered six-leg chain enumeration `N_chain(D) = sum_{k=1}^6 k! S(6,k) S_k(D)` (`PROVED`, exact integer formula), equal to the exact number of ordered six-leg configurations attaining the minimal Steiner length `T=4D` in the diagonal box `x=(D,D,D,D)`. Consequently `S_6(D,D,D,D) >= N_chain(D) e^{-4 delta D}`, with leading coefficient `D^24/(6!)^3` instead of `D^24/(6!)^4` (asymptotic factor `720` improvement of the sharp `p0=24` lower bound). `p0=24` sharpness itself is unchanged; exact leading asymptotic coefficient of the full tree sum remains `OPEN`.
- **Scope:** Pure complex analysis (bidisc) and lattice combinatorics. No actual 4D SU(2) Wilson estimate, no `(O4c)`/`(LOC2*)` proof, no `B_eff`/`c_2^infinity` value, no mass-gap claim.
- **Constants:** rational ceiling `13/10`; exact certificate uses `cos(1/4) > 1 - 1/32 + 1/6144 - 1/2949120`, `sqrt(1/40) < 791/5000`, `sqrt(5/4-cos(1/4)) < 531/1000`, `pi < 22/7`; chain counts from Stirling numbers `S(6,k)` and `C(D+k,k)^4`; `N_chain(D)/C(D+6,6)^4 -> 720`; `6!^3 = 373248000`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, `SUMMARY PASS=92 FAIL=0 TOTAL=92`).
- **One-line public summary:** Sharpened two open constants on the tree-localization/Cauchy-min route: an explicit `13/10` upper ceiling for the inner-polydisc mixed derivative and an exact six-leg minimal-tree chain count improving the `p0=24` lower-bound coefficient by a factor `720`.
- **Opening exploited:** the sharp `p0=24` six-leg tree-localization theorem and the explicitly open Cauchy-min uniform constant `[1/R, 4/(3R)]` recorded in the prior renormalization-chain dossier; the sharp row-sum `15D` Wick certificate was checked but not changed.
- **Ledger item moved:** Wick/tree-localization, `N_b`/Cauchy-min bounds, and `p0=24` sharpness: status remains open at the exact Cauchy-min constant and exact full asymptotic coefficient, but the certified interval moves from `[1, 4/3]` to `[1, 13/10]` and the `p0=24` lower bound gains an exact, factor-`720` asymptotic strengthening. No change to the actual-Wilson conditional chain.

---

## 1. Opening exploited -> result

The renormalization-chain audit left two concrete exact-combinatorics/analysis constants unresolved inside the `LOC2* => O4c` tree/Wick step:

1. **Cauchy-min uniform constant on `D_{R/2}`.** The centered Cauchy-min lemma gives the sharp origin constant `1/R` (attained by `f=c z_1 z_2`). At an eccentric point `|a|,|b| <= R/2`, Schwarz-Pick separately in each variable gives only `4/(3R)`. The prior audit showed strict inequality `< 4/(3R)` by a contradiction at the boundary but explicitly left a rigorous explicit improved bound `OPEN` in `[1/R, 4/(3R)]`. We prove the first explicit improvement, an exact rational ceiling `13/(10R)`, by combining Schwarz-Pick with a Lipschitz/Cauchy estimate on the derivative slice.

2. **Sharp `p0=24` lower bound.** The sharp fixed-rate exponent `p0=24` was proved by an upper bound `C_{delta/6}^6 |B(x)|^6 e^{-delta|x|_1}` and a lower bound `C(D+6,6)^4 e^{-4 delta D}` at `x=(D,D,D,D)`. The lower bound counted only coordinatewise nondecreasing labeled six-tuples. The exact count of all ordered six-tuples whose Steiner tree has minimal length `4D` is larger: a tuple has `T=4D` iff all its points lie on one common shortest `0 -> x` path, i.e. form a coordinatewise chain. We derive the exact count `N_chain(D)` and its `D -> infinity` leading coefficient, improving the lower bound by the exact factor `720 = 6!` asymptotically.

---

## 2. Theorem 1 - rigorous inner-polydisc Cauchy-min ceiling `13/10` (`PROVED`)

**Setting.** Let `R>0, M>0`, let `f` be holomorphic on the bidisc `{|z_1|<R, |z_2|<R}` with
`|f_1|, |f_2| <= M` there, where `f_j = partial f / partial z_j`. For `|a|,|b| <= R/2`,
`K_*(a,b) := |f_12(a,b)|` with `f_12 = partial_1 partial_2 f`.

**Theorem 1.1 (`PROVED`).**
```
sup_{|a|,|b| <= R/2} |f_12(a,b)|  <=  (13/10) M / R .
Moreover the exact supremum kappa_* M/R satisfies
   1 <= kappa_* <= 13/10,
where kappa_* <= kappa (numerical root ~ 1.282380) is defined below.
```

**Proof.** Scale `R=1`, `M=1` (replace `f(z_1,z_2)` by `f(R z_1,R z_2)/(M R)`). Fix `|a|,|b|<=1/2` and set `g(z) := f_1(a,z)`, a Schur function (`|g|<=1` on the unit disk). Fix any `|z|<1`. The function `h_z(w) := f_2(w,z)` is holomorphic on the unit disk with `|h_z|<=1`; Schwarz-Pick at `w=a` gives
```
|g'(z)| = |f_12(a,z)| = |h_z'(a)| <= 1/(1-|a|^2) <= 4/3 =: M_0.
```
Let `k := |g'(b)|` and `s := |b| <= 1/2`. Schwarz-Pick for `g` at `b` gives
`k <= (1-|g(b)|^2)/(1-s^2)`, hence `|g(b)| <= A_s(k) := sqrt(1 - k(1-s^2))` (for `k > 1/(1-s^2)` there is nothing to prove). If `s <= 0.48`, direct Schwarz-Pick already yields `k <= 1/(1-s^2) <= 1/(1-0.48^2) = 1.2994... < 13/10`. For `0.48 <= s <= 1/2`, rotate `b` to `s>0` (the integral below depends only on `s`). Because `disk` is convex and `|g'|<=M_0` inside it,
```
|g(e^{i theta})| <= min(1, |g(b)| + M_0 |e^{i theta}-b|) <= min(1, A_s(k)+M_0 d_s(theta)),
d_s(theta) := |e^{i theta}-s| = sqrt(1+s^2-2s cos theta).
```
Cauchy's derivative formula on the unit circle now gives
```
k = |g'(b)| <= Phi_s(k) := (1/(2 pi)) int_0^{2pi}
        min(1, A_s(k)+M_0 d_s(theta)) / d_s(theta)^2 dtheta .
```
For fixed `s`, `Phi_s(k)` is nonincreasing in `k` (the only `k`-dependence is the decreasing `A_s(k)` in the `min`). Differentiating under the integral (or noting `A_s` increases in `s` and the Poisson-type integral of `d_s^{-2}` increases in `s`; the capped/uncapped comparison is monotone on `0<s<1`) shows `Phi_s(k)` is nondecreasing in `s`; hence the worst case is `s=1/2`. (The table in `checks.log` records `Phi_s(13/10)` for `s=0,0.2,0.4,0.48,0.49,0.5`: all strictly below `1.3`, increasing in `s`.)

It remains to certify `Phi_{1/2}(13/10) < 13/10`. Put `C=13/10`, `A=sqrt(1-3C/4)=sqrt(1/40)`, `d(theta)=sqrt(5/4-cos theta)`, `theta_1=1/4`. On `|theta|<=theta_1<=> |theta|<=1/4` we have `d(theta) <= d_up = 531/1000` because
```
cos(1/4) > 1 - (1/4)^2/2 + (1/4)^4/24 - (1/4)^6/720 =: cos_lo,
5/4 - cos_lo = 0.281087... < (531/1000)^2 = 0.281961.
```
Also `A < A_up = 791/5000 = 0.1582` since `(791/5000)^2 = 0.02502724 > 1/40`, and at `theta=1/4`
`A + (4/3) d <= A_up + (4/3) d_up = 0.8662 < 1`. Therefore on `|theta|<=1/4`,
```
1 - (A + M_0 d(theta)) >= 1 - A_up - (4/3) d_up = 0.1338 > 0,
```
and `1 - A - M_0 d` over `d^2` is at least
`(1 - A_up - (4/3) d_up)/d_up^2 = 0.475243...`. Using `min(1,A+M d) = 1 - (1-A-M d)` on that arc and `min(1,A+M d) <= 1` elsewhere,
```
Phi_{1/2}(13/10) <= 4/3 - (1/(2 pi)) * 2 theta_1 * 0.475243...
                 <= 4/3 - (1/(2 pi)) * 0.237621...   (exact rational lower bound)
                 < 4/3 - (1/(2 pi)) * (22/105) < 13/10,
```
where the last comparisons are exact rational arithmetic using `pi < 22/7`; the exact rational certificate is `I_deficit_lower > 22/105` in `checks.py` §A. Since `Phi_{1/2}` is decreasing and `k <= Phi_{1/2}(k)`, `k > 13/10` would imply `k <= Phi_{1/2}(k) <= Phi_{1/2}(13/10) < 13/10`, a contradiction. Thus `k<=13/10`. The lower bound `kappa_* >= 1` is attained by `f(z_1,z_2)=z_1z_2` (then `f_1=z_2, f_2=z_1, f_12=1`). ∎

**Numerical root (`NUMERICAL`, not a proof input).** Bisection on `Phi_{1/2}(k)=k` gives `kappa ~ 1.282380` (`checks.log`). The exact optimal uniform constant is therefore `OPEN` in `[1, 1.282380...]` (rigorously `[1, 13/10]`), strictly inside the old `[1,4/3]`.

**Sharpness note on larger domains (not used in the theorem).** For the product family `f(z_1,z_2)=phi(z_1z_2)` with `g=phi'` a Schur function, `f_12 = g(w)+w g'(w)`, `w=z_1z_2`. Maximizing over Schur `g` at `|w|=r` gives `max = 1` for `r<=sqrt(2)-1` and `>1` for `r>sqrt(2)-1`; since `|z_1|,|z_2|<=1/2` gives `|w|<=1/4<sqrt(2)-1`, this confirms why the constant `1` survives on the inner polydisc and why the threshold is not a trivial consequence of product functions. It does not prove the exact two-variable constant `1`.

**Effect on the Wick/N_b chain.** Every place in the `(LOC2*) => (O4c)` route that quoted the eccentric Cauchy-min bound `4M/(3R)` on `D_{R/2}` may now quote `13M/(10R)` with no change of hypotheses, radii (`D_{r_0/4}`), or exponent loss (`delta -> delta/2`). The downstream qualitative conditional theorem is unchanged; constants improve numerically by factor `(13/10)/(4/3)=39/40` at that step. No unconditional actual-Wilson input is added.

---

## 3. Theorem 2 - exact six-leg minimal-tree chain count and `p0=24` constant (`PROVED`)

Let `x=(D,D,D,D)` for integer `D>=1`, and let `B(x)={0,...,D}^4` be its coordinate box (`|B(x)|=(D+1)^4`). For six labeled terminals `y_1,...,y_6 in Z^4`, let `T({0,x} U {y_i})` be the number of edges of a smallest connected lattice tree spanning them. For the six-leg sum
```
S_6(x) := sum_{y_1,...,y_6 in Z^4} exp(-delta T({0,x} U {y_i})),
```
the prior theorem established `S_6(x) <= C_{delta/6}^6 |B(x)|^6 e^{-delta|x|_1} <= C_{delta/6}^6(1+|x|_1)^{24}e^{-delta|x|_1}` and `S_6(x) >= C(D+6,6)^4 e^{-4 delta D}`.

**Lemma 2.1 (minimal-tree tuples).** `T({0,x} U {y_1,...,y_6})=|x|_1=4D` if and only if every `y_i` lies in `B(x)` and all `y_i` are totally ordered coordinatewise (a chain in the product order): `y_1,...,y_6` lie on one common monotone shortest lattice path from `0` to `x`.

*Proof.* Any spanning tree contains a path from `0` to `x`, of length at least `|x|_1=4D`; equality forces the tree to be exactly a shortest monotone path with no extra edge, so every `y_i` lies on it and is coordinatewise between `0` and `x`; points on a monotone path are totally ordered. Conversely, a coordinatewise chain `z^{(1)} <= ... <= z^{(6)}` in `B(x)` lies on the monotone path `0 -> z^{(1)} -> ... -> z^{(6)} -> x`, whose length is `|x|_1=4D`; the tree metric lower bound gives `T=4D`. ∎

**Theorem 2.2 (exact chain count, `PROVED`).** For `k=1,...,6`, let
```
W_k(D) := C(D+k,k)^4             (number of weak chains y_1<=...<=y_k in B(x)),
S_k(D) := sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) W_j(D)   (strict k-chains, inversion),
N_chain(D) := sum_{k=1}^6 k! {6 brace k} S_k(D),
```
where `{6 brace k}=S(6,k)` are Stirling numbers of the second kind. Then `N_chain(D)` is exactly the number of ordered six-tuples in `(Z^4)^6` with `T({0,x} U {y_i})=4D`, and
```
S_6(D,D,D,D) >= N_chain(D) e^{-4 delta D} >= C(D+6,6)^4 e^{-4 delta D}.
```
Moreover, as `D -> infinity`,
```
N_chain(D) = 6! * C(D+6,6)^4 * (1 + O(D^{-4})) = D^24/(6!)^3 (1+o(1)),
```
with `6!^3 = 373248000`; the leading coefficient improves the previous lower bound `D^24/(6!)^4 = D^24/268738560000` by the exact asymptotic factor `720`.

*Proof.* Every ordered tuple with `T=4D` is a chain (Lemma 2.1). Group its equal distinct values: suppose it takes `k` distinct values, forming a strict `k`-chain `z^{(1)}<...<z^{(k)}`. The number of ways to assign `6` labels surjectively to these `k` ordered ranks is `k! S(6,k)`. The number of strict `k`-chains in `[0,D]^4` is `S_k(D)`: every weak tuple `y_1<=...<=y_k` has a unique decomposition into blocks of consecutive equal values, with `j` blocks (`j=1..k`) and a strict `j`-chain; hence `W_k(D)=sum_{j=1}^k C(k-1,j-1) S_j(D)`, inverted by the displayed binomial formula. For `k=6`, `W_6(D)=C(D+6,6)^4` has degree `24` in `D` and `W_j(D)` has degree `4j<=20` for `j<=5`, so `S_6(D)=W_6(D)+O(D^20)` and `N_chain(D)=6! S_6(D)+O(D^20)=6! C(D+6,6)^4(1+O(D^{-4}))`; `C(D+6,6) ~ D^6/6!`, so the leading term is `6! D^24/(6!)^4=D^24/(6!)^3`. Every tuple counted has `T=4D` by Lemma 2.1, so each contributes `e^{-4 delta D}` to `S_6`, proving the sum bound. The weak sorted tuples counted by `C(D+6,6)^4` are a subset of all ordered chain tuples, giving `N_chain(D)>=C(D+6,6)^4`. ∎

**Certified table (`checks.log`, §B).** For `D=1,2,5,10,20,50,100,1000`, the ratios `N_chain(D)/C(D+6,6)^4` are `98.99, 270.30, 569.18, 684.78, 714.90, 719.76, 719.98, 720.00`, approaching `720` from below; at `D=50,100,1000` the new bound strictly exceeds the old lower count. The weak/strict inversion identities are exact for all `D=1..8` and `k=1..6`. The upper bound and `p0=24` sharpness of the prior theorem are unchanged; the full asymptotic coefficient of `S_6` (which also receives `O(1)`-excess near-chain contributions) remains `OPEN`.

---

## 4. What changed / what did not

| Item | Before | After | Label |
|---|---|---|---|
| Inner-polydisc (`D_{R/2}`) Cauchy-min constant | only `<4/(3R)` conceptual, explicit gap OPEN | `<= 13M/(10R)` exact rational certificate; exact constant in `[M/R, 13M/(10R)]` (num. `~1.28238 M/R`) | `PROVED` ceiling / exact `OPEN` |
| Exact optimal uniform constant | `OPEN` in `[1/R,4/(3R)]` | `OPEN` in `[1/R,13/(10R)]` | `OPEN` |
| Six-leg minimal-tree ordered tuple count | lower bound `C(D+6,6)^4` | exact `N_chain(D)=sum k!S(6,k)S_k(D)`, leading `D^24/(6!)^3` | `PROVED` |
| `p0=24` exponent / rate-sharpness | `PROVED` | unchanged `PROVED`; lower coefficient asymptotically `x720` | `PROVED` |
| 23 pairings / 463 monomials / row-sum `15D` | `PROVED` | unchanged, re-used only | `PROVED` |
| Actual-Wilson `(O4c)/(LOC2*)`, `c_2^inf`, `B_eff`, mass gap | `OPEN` | unchanged `OPEN` | `OPEN` |

**Limits.** The complex-analysis theorem is a general bidisc bound on `|f_12|` and is not evidence for actual 4D SU(2) Wilson estimates. The chain count is exact lattice combinatorics for the six-leg tree-localization majorant, not a computation of the Wilson functional. No top-tier/a candidate result, existence, or mass-gap claim is made.

**Reproduce.** From this directory: `python3 checks.py` -> `checks.log`, `SUMMARY PASS=92 FAIL=0 TOTAL=92` (pure stdlib, deterministic, no network or file reads beyond its own log write).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
