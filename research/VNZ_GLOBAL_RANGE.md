# Rigorous global range of `V_nz` on the fundamental Voronoi cell

## Integrator card

- **Role / campaign:** Exploitation Lead - Theory (L1), Campaign C03 (toron and principal-box effective potential: full spectral decision).
- **Ledger item moved:** **C03-L2** - global `V_nz` sign/range on the fundamental Voronoi cell. Status changes from `NUMERICAL/OPEN` (the prior grid study grid `[-3.374903942,0]`; the prior erratum audit invalid lower-bound derivation) to **`PROVED` (certified interval proof, reduced one-loop commuting-holonomy model)**: `-Omega_nz <= V_nz(d) <= 0` on the whole FVC, with the unique extrema `V_nz(0)=0` and `V_nz(+-1/2,+-1/2,+-1/2)=-Omega_nz`. Compact-quotient analytic transfer remains `PROOF SKETCH WITH GAPS`; actual 4D SU(2) Wilson remains `OPEN`.
- **Exact claims / labels:** (i) `PROVED` - coordinatewise strict monotonicity of `F(d)=2*pi*|d|-U_1l(d)` on `[0,1/2]^3`, hence exact range `V_nz in [-Omega_nz,0]` on `FVC=[-1/2,1/2]^3` with unique extrema; (ii) `PROVED` - row-norm extension `F_row` (the row-norm extension report) has exact range `[-Omega_nz,0]` and oscillation `Omega_nz=pi*sqrt(3)-Omega_1l=3.374903941761...` (closing the numerical caveat in the row-norm extension report Cor. 2.2 and the gap flagged by the prior erratum audit); (iii) `PROVED` - uniqueness of the extrema points modulo lattice translations/reflections.
- **Constants:** `Omega_1l = U_1l(1/2,1/2,1/2) = 2.066494150940...` (the anisotropic one-loop extrema theorem exact theorem; reproduced in `checks.log`); `pi*sqrt(3)=5.441398092703...`; `Omega_nz = 3.374903941761...`; certified interval lower bounds for the monotonicity quotient: `0.918368` on an 8-box cover, `0.661629` on a 64-box cover (margin `>0.66` against a `1e-12` rounding slop and explicit tails `7.80e-6` + `1e-9`).
- **Files:** `REPORT.md`; `cert.py` -> `cert.log` (deterministic pure-stdlib interval certification); `checks.py` -> `checks.log` (10 numeric cross-checks); `explore.py` (independent Ewald evaluator + grid scan), `qformula.py` (numerical paired-formula validation); exploratory scripts `qcheck.py`, `deriv_check.py`, `boundcheck.py`. Seed reads: the anisotropic one-loop extrema theorem, the prior grid study, the row-norm extension report, the prior erratum audit; no external material used.
- **One-line public summary.** A certified interval proof of the monotonicity of `2*pi*|d|-U_1l(d)` establishes the exact global range `[-3.374903941761...,0]` of the non-harmonic one-loop holonomy potential `V_nz` on the whole fundamental Voronoi cell, with exact extrema at the centre and the Voronoi corners.
- **Opening exploited -> result -> ledger change.** the prior grid study's grid-only range conjecture and the prior erratum audit's flag that the inherited `V_nz >= -Omega_nz` derivation was invalid (giving only `-pi*sqrt(3)`) are exploited via the exact Ewald representation and an interval-proved paired quotient formula; this proves the full range on FVC and upgrades C03-L2's global sign component to `PROVED`, transferring the exact oscillation `Omega_nz` to the canonical commuting extension `F_row` (C03-L3/L5 consequence).

## 1. Setting and the exact Ewald representation

Let `d = alpha/pi in R^3/Z^3` denote the commuting holonomy coordinate of the cubic principal box (`L_1=L_2=L_3=1`, `T=1/2`, `V=1`). The continuum one-loop holonomy potential is (the anisotropic one-loop extrema theorem eq. (0.1))
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}{|m|^4}.
\]
The periodic non-harmonic (non-zero-mode) potential and the function we certify are
\[
V_{nz}(d)=U_{1\ell}(d)-2\pi\,|d|,\qquad F(d):=-V_{nz}(d)=2\pi |d|-U_{1\ell}(d),
\]
on the fundamental Voronoi cell `FVC=[-1/2,1/2]^3` (periodic extension to `R^3`). `U_1l` is even and coordinate-permutation symmetric, so `F` is also even and symmetric; it suffices to certify `F` on `[0,1/2]^3`.

**Lemma 1 (Ewald decomposition).** For every `d` with `|d|>0` and every `d` in the limiting sense at `0`,
\[
U_{1\ell}(d)=\frac{W(d)}{\pi^2}+\frac{1}{\sqrt\pi}\sum_{n\in\mathbb Z^3}
\bigl[g(\pi^2|n|^2)-g(\pi^2|n+d|^2)\bigr],
\]
where
\[
W(d)=\sum_{m\ne0}\frac{(|m|^2+1)e^{-|m|^2}}{|m|^4}(1-\cos(2\pi m\cdot d)),
\qquad g(a)=2e^{-a}-2\sqrt{\pi a}\,\operatorname{erfc}(\sqrt a).
\]
*Proof.* Use `|m|^{-4}=\int_0^\infty t e^{-t|m|^2}dt`, write `K_t(d)=\sum_m e^{-t|m|^2}e^{2\pi i m\cdot d}`, split the integral at `t=1`, apply Poisson summation `K_t(d)=(\pi/t)^{3/2}\sum_n e^{-\pi^2|n+d|^2/t}` to the `t in (0,1)` piece, and integrate `t`-terms analytically: `\int_0^1 t^{-1/2}e^{-c/t}dt = g(c)` and `\int_1^\infty t e^{-q^2 t}dt=(q^2+1)e^{-q^2}/q^4`. The `m=0` and `n` terms give the two sums above. `\square`

**Lemma 2 (elementary properties).** For `q>0` define `h(q)=\operatorname{erfc}(\pi\sqrt q)/\sqrt q`. Then:
1. `g'(a)=-\sqrt{\pi/a}\,\operatorname{erfc}(\sqrt a)<0`; hence `g` is positive and strictly decreasing.
2. `h` is positive and strictly decreasing; more precisely
\[
-h'(q)=\frac{1}{2}q^{-3/2}\operatorname{erfc}(\pi\sqrt q)+\sqrt\pi\,q^{-1}e^{-\pi^2 q}>0
\]
is strictly decreasing in `q`.
3. `\phi(r)=\operatorname{erf}(\pi r)/r` is strictly decreasing on `r>0`, with `\lim_{r\downarrow0}\phi(r)=2\pi/\sqrt\pi`.
*Proof.* (1) direct differentiation. (2) differentiate `h`; both summands are products of strictly positive decreasing functions. (3) `\phi'(r)\le0` is equivalent to `2\sqrt\pi\,r e^{-\pi^2r^2}\le \operatorname{erf}(\pi r)`, i.e. `2/\sqrt\pi\int_0^{\pi r} e^{-x^2}dx \ge (2/\sqrt\pi)\,\pi r\,e^{-(\pi r)^2}`, true because `e^{-x^2}\ge e^{-(\pi r)^2}` on `[0,\pi r]`; and `\operatorname{erf}(\pi r)/r\to 2\pi/\sqrt\pi` as `r\downarrow0`, so `\lim_{r\downarrow0}2\pi\phi(r)=4\pi^{3/2}`. `\square`

## 2. Coordinate monotonicity and the paired quotient formula

`F` is `C^1` away from the lattice points (where the cone `2\pi|d|` cancels the singularity of `U_1l`; in particular `F` is even in every coordinate and `\partial_i F(0)=0`). For `x_i>0` define the continuous even quotient
\[
Q_i(d):=\frac{\partial_i F(d)}{x_i}.
\]
By evenness, proving `Q_i(d)>0` for all `d in [0,1/2]^3` with `x_i>0` proves `\partial_i F=d_i Q_i>0` on `(0,1/2]^3`, and continuity extends it to the faces.

Differentiating Lemma 1 with respect to `x_i`, using `g'`, pairing lattice vectors `m` and `m*` obtained by flipping the `i`-th coordinate (`m_i=k>0`), and pairing `n=(k,n_\perp)` with `(-k,n_\perp)`, gives the exact identity (valid for `x_i>0` and continuously at `x_i=0`):

\[
\begin{aligned}
Q_i(d)&=\frac{2\pi\,\operatorname{erf}(\pi r)}{r}
-\frac{4}{\pi}\sum_{k\ge1}\sum_{m_\perp\in\mathbb Z^2}
c_{k,m_\perp}\,k\,\cos(2\pi m_\perp\cdot x_\perp)\,
\frac{\sin(2\pi k x_i)}{x_i} \\
&\quad-2\pi\sum_{\substack{n_\perp\in\mathbb Z^2\\(k=0,\,n_\perp\ne0)}} h(x_i^2+q_\perp)
-2\pi\sum_{k\ge1}\sum_{n_\perp\in\mathbb Z^2}
\left[
k\,\frac{h(q_+)-h(q_-)}{x_i}+h(q_+)+h(q_-)
\right],
\end{aligned}
\]
where `r=|d|`, `x_\perp=(d_j,d_\ell)`, `n_\perp=(n_j,n_\ell)`, `q_\perp=|n_\perp+x_\perp|^2`, `q_\pm=(k\pm x_i)^2+q_\perp`, `c_{k,m_\perp}=(|m|^2+1)e^{-|m|^2}/|m|^4` with `m=(k,m_\perp)`. The first term is the combined `2\pi/r` singular term minus the `n=0,k=0` dual term `2\pi h(r^2)`; subtracting `2\pi\mu` and adding `2\pi h` are the only non-absolutely convergent pieces and cancel exactly. The `k>=1` bracket may be written with the mean-value form
\[
k\,\frac{h(q_+)-h(q_-)}{x_i}=4k^2\cdot\frac{1}{q_+-q_-}\int_{q_-}^{q_+}(-h')(t)\,dt,
\]
which is the negative of `4k^2` times an average of `-h'>0` on `[q_-,q_+]`; its contribution with the leading minus sign is positive, while the `h(q_+)+h(q_-)` part is bounded above using the monotonicity of `h`.

## 3. Certified interval lower bound for `Q_i`

By permutation symmetry it suffices to certify `Q_0` on `[0,1/2]^3`. `cert.py` implements outward-rounded float64 intervals (`math.nextafter` plus `SAFE=1e-12` on every elementary operation) for the following rigorous lower bound on a box `B=[x_0^-,x_0^+]\times...`:

1. **First term.** Since `\phi(r)` is decreasing (Lemma 2.3), `2\pi\phi(r)\ge 2\pi\operatorname{erf}(\pi r_{\max})/r_{\max}` where `r_{\max}=\max_{B}|d|` (limit `4\pi^{3/2}` if `r_{\max}=0`).
2. **Real-space sum `R_W`.** For `|m|^2\le16` (104 paired terms), evaluate `c k \cos(2\pi m_\perp\cdot x_\perp)\sin(2\pi kx_i)/x_i` with interval `cos`/`sin` ranges and outward rounding; the `1/x_i` and face `x_i\to0` cases use `\sin(2\pi kx_i)/x_i` bounded by its monotone decreasing range on the face boxes (`2\pi k x_i\le\pi`). The tail `|m|^2>16` is bounded by `8\sum_{|m|^2>16}c_m k^2 = 7.796363...\times10^{-6}` (`RW_TAIL`), computed with the same pairing and a generous `10^{-9}` safety margin; the omitted shells beyond `|m|_\infty=8` are `<10^{-30}`.
3. **Dual sums.** For `k\le2`, `n_\perp\in[-2,2]^2` (all terms with `k=0,n_\perp\ne0` and all `k=1,2` pairs), bound `h(q)\in[h(q_{\max}),h(q_{\min})]` using Lemma 2.2 (decreasing `h`), and bound the divided difference `k(h(q_+)-h(q_-))/x_i` below using `-4k^2(-h')(q_+^{\max})` (because `-h'` is decreasing, so its average over `[q_-,q_+]` is at least its value at the largest possible `q_+`). For `n_\perp` or `k` outside these ranges, `q\ge 6.25` and the omitted contribution is bounded by `DUAL_TAIL=10^{-9}` (crude `h(q)\le e^{-\pi^2q}/(\pi^{3/2}q)` bound).
4. Every subtraction of an upper bound is performed with outward-rounded interval arithmetic; `cert.py` returns a strict lower bound on `Q_0` over the box.

`cert.py` covers `[0,1/2]^3` by uniform boxes and prints:
- `N=2` (8 boxes): `pass=8 fail=0 min_lower_bound=0.918368` at box `[0,0.25]\times[0.25,0.5]\times[0.25,0.5]`;
- `N=4` (64 boxes): `pass=64 fail=0 min_lower_bound=0.661629` at box `[0.125,0.25]\times[0.375,0.5]\times[0.375,0.5]`.

Both covers certify `Q_0>0` on all of `[0,1/2]^3` with margin `>0.66`, far above the numerical slop and explicit tails. By cube permutation symmetry `Q_i>0` for every coordinate `i` on `[0,1/2]^3`.

## 4. Theorem: global range and unique extrema

**Theorem.** For the cubic principal box (`L=(1,1,1), T=1/2`) and every `d` in the fundamental Voronoi cell `[-1/2,1/2]^3`,
\[
-\Omega_{nz}\le V_{nz}(d)\le 0,
\qquad
\Omega_{nz}=\pi\sqrt3-\Omega_{1\ell}=3.374903941761\ldots,
\]
with equality `V_nz(d)=0` iff `d\in\mathbb Z^3` and `V_nz(d)=-\Omega_{nz}` iff `d\in(1/2+\mathbb Z)^3` (mod coordinate reflections/permutations, i.e. the Voronoi corners).

*Proof.* On `[0,1/2]^3`, `\partial_i F(d)=d_i Q_i(d)` with `Q_i>0` by §3. Hence `F` is strictly increasing in each coordinate on `(0,1/2]^3`, continuous to the faces, so for every `d in [0,1/2]^3`
\[
0=F(0)\le F(d)\le F(1/2,1/2,1/2)=\pi\sqrt3-\Omega_{1\ell},
\]
with equality only at `d=0` (for the lower end: if some coordinate is in `(0,1/2]`, strict increase gives `F>0`) and `d=(1/2,1/2,1/2)` (upper end). By evenness in each coordinate and cube symmetry, the same holds on the whole FVC, with `F(d)=0` iff all coordinates are `0` modulo `1` and `F(d)=Omega_nz` iff all coordinates are `\pm1/2` modulo `1`. Since `V_nz=-F`, the stated range and equality cases follow. `\square`

**Corollaries.**
1. The the row-norm extension report row-norm extension `F_row(V)=V_nz(\phi(|v_1|),\phi(|v_2|),\phi(|v_3|))` with `\phi(r)=\min(r,\pi-r)/\pi` has exact range `[-Omega_nz,0]` (not only numerically), because `V_nz` on the commuting cell has that exact range. Combined with the row-norm extension report's observation that every extension agreeing with `V_nz` on the commuting torus has oscillation at least `Omega_nz`, its oscillation is exactly `Omega_nz`, and the minimal-oscillation class is rigorously nonempty with value `Omega_nz`.
2. The the prior erratum audit erratum is resolved in the positive direction: the lower bound `V_nz >= -Omega_nz` is now proved by a genuine argument (coordinate monotonicity of `F`), rather than the invalid inherited derivation from `U_1l >= 0` (which gave only `-\pi\sqrt3`).
3. **Scope.** Everything proved is for the reduced commuting one-loop holonomy potential `U_1l` on the cubic torus; the compact-quotient analytic transfer and noncommuting determinants remain `PROOF SKETCH WITH GAPS`/`OPEN`, and actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E` and the mass gap remain `OPEN`.

## 5. Verification and reproducibility

```sh
in this report directory
python3 cert.py > cert.log      # 8-box and 64-box certified interval covers: PASS=2 FAIL=0
python3 checks.py > checks.log  # independent numeric identities: PASS=10 FAIL=0
python3 explore.py > explore.log # independent Ewald evaluator + N=24 grid scan
```

`checks.log` verifies the Ewald evaluator against the anisotropic one-loop extrema theorem exact values (`U(1/2,1/2,1/2)=2.066494150940`, `U(1/4,0,0)=1.195340002775`, `U(1/2,0,0)=1.605240974361`), the corner/oscillation constants, the `N=16` grid extrema, and the paired `Q_i` formula against finite differences (10 PASS, 0 FAIL). `cert.log` records the certified interval covers and tail constants (`RW_TAIL=7.796e-06`, `DUAL_TAIL=1.000e-09`, 104 real-space terms, `min_lower_bound=0.918368` at `N=2`, `0.661629` at `N=4`).

**Label summary.** `PROVED` (reduced one-loop cubic commuting model, certified interval proof): exact global range `[-Omega_nz,0]` on FVC, unique extrema at centre and corners, exact oscillation `Omega_nz` of `F_row`. `OPEN`: compact-quotient analytic transfer, noncommuting determinants, actual 4D SU(2) Wilson and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
