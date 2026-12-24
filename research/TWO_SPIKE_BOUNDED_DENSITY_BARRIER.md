# Sharp necessity of both density bounds in the resampling-Poincaré barrier: a two-spike counterexample with fixed lower density bound

## Integrator card

- **Exact claims/labels:**
  1. **Two-spike counterexample theorem (`COUNTEREXAMPLE`, exact theorem/proof and exact rational checks).** For every `a∈(0,1)` and every `N≥2`, on `Ω_N={±1}^N` with uniform product `ν`, let `u=(+1,…,+1)`, `v=(-1,…,−1)` (Hamming distance `N`), set
     `M_N(a)=2^{N-1}(1−a)+a`, and define the density `ρ(u)=ρ(v)=M_N(a)`, `ρ=a` on `Ω_N∖{u,v}`, with `μ=ρν`. Then `E_ν[ρ]=1`, `inf ρ = a>0`, `sup ρ = M_N(a)<∞` for each fixed `N` (but `M_N(a)→∞` as `N→∞`), and for `f=1_u−1_v` with singleton cubes (`m=1`, one anchor per coordinate; on a 4D torus `N=L^4` anchors),
     `E_1^μ(f)/Var_μ(f) = aN/[2^{N-1}(1−a)+2a] ≤ aN/[2^{N-1}(1−a)] → 0` super-exponentially in `N`.
     In particular, with lower density bound `a=1/2` fixed and no upper density bound, a sequence of 4D torus measures (`N=L^4`, `L→∞`) has `λ_1(μ_L)≤8/16385≈4.88×10^{-4}` at `L=2`, `≤81/(2^{80}+2)≈6.70×10^{-23}` at `L=3`, and `→0`. **No positive uniform resampling-Poincaré constant can depend only on the lower density bound `a>0`; the upper density bound `b<∞` is essential.**
  2. **General cube side (`COUNTEREXAMPLE`, exact).** On the 4D torus `Λ_L`, `N=L^4` sites, cube side `n<L` (`m=n^4`), with the same two-spike measure and `f=1_u−1_v`,
     `E_n^μ(f)/Var_μ(f) = (N/m)·a(2^m−1)/[2^{N-1}(1−a)+a2^m] → 0` along any sequence `L→∞` with `n<L` (e.g. fixed `n`, or `n=L−1`). For `n=L` the cube is the whole torus and `E_n=Var`, so `λ=1`; the obstruction is for `n<L`.
  3. **Complementary upper-bound-only boundary (`COUNTEREXAMPLE`, exact; re-verified).** Uniform even-parity measure on `{±1}^N` has density `ρ=2·1_{∏x_i=1}` (`a=0,b=2`) and `λ_1=0` for `f=x_1`. Thus **neither one-sided density condition alone** implies a positive uniform resampling-Poincaré constant: both `a>0` and `b<∞` are individually necessary, while the two-sided condition `0<a≤ρ≤b<∞` suffices with `λ_n≥a/b` (prior bounded-density theorem).
  4. **Constant `a/b` comparison (`PROVED` exact algebra on finite models; sharp-constant question `OPEN`).** On the 2-site checkerboard/two-spike tilt (`ρ=2−a` on `++ ,−−`, `ρ=a` on `+−,−+`, upper bound `b=2−a`), the test `f=(x_1+x_2)/2` gives `λ_1=a` and ratio `λ_1/(a/b)=2−a>1` for `a<1`, tending to `1` as `a↑1`; the test `f=x_1` gives `λ_1=2a−a²` and ratio `(2−a)²`. Hence `a/b` is asymptotically sharp as `a↑1` on this family, but is not attained by these boundary models for fixed `a<1`. Whether `inf λ_1 = a/b` over all `[a,b]`-densities for fixed `a<1` is left `OPEN`.
- **Scope:** Abstract finite product probability measures `μ=ρν` on `{±1}^N` and their 4D-torus product testbed, with exact density bounds. The test function `f=1_u−1_v` is a product-space function, **not** a gauge-invariant Wilson loop or an actual lattice gauge observable; there is no SU(2) holonomy/Wilson action in this construction. **No actual 4D SU(2) Wilson theorem, counterexample, mass gap, or Clay claim is made.** Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- **Constants:** `M_N(a)=2^{N-1}(1−a)+a`; `Var_μ(f)=2M_N(a)/2^N=1−a+2a/2^N`; `E_1^μ(f)=2aM_N(a)N/[2^N(M_N(a)+a)]`; singleton-cube ratio `aN/(M_N(a)+a)`; general cube volume `m=n^4` ratio `(N/m)a(2^m−1)/[2^{N-1}(1−a)+a2^m]`; headline `a=1/2,N=16=L^4` (torus `L=2`) exact ratio `8/16385`; `N=81=L^4` (`L=3`) ratio `81/(2^{80}+2)`; N=2 two-spike ratio `a`, `a/b` ratio `2−a`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction`, deterministic, **156 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** A sparse two-spike density with fixed positive lower bound but unbounded upper density drives the single-site resampling-Poincaré ratio to zero, proving both density bounds in the bounded-density barrier are individually essential.
- **Opening exploited → result → ledger change:** Two-sided bounded-density resampling-Poincaré barrier theorem (`E_n^μ(f)≥(a/b)Var_μ(f)` for `0<a≤ρ≤b<∞`) and its parity `a=0,b=2` boundary, together with the smooth covariance-only counterexample and bounded-spectrum Gaussian barrier → new exact two-spike counterexample showing the upper density bound is essential (`ρ≥a>0` alone permits `λ_1→0` super-exponentially along 4D tori), plus complementary parity boundary and exact `a/b` comparison on boundary models → moves the campaign's bounded-density/resampling-Poincaré barrier item: the two-sided hypothesis is sharp; no barrier for this class may rely on a lower density bound alone; actual-Wilson scope unchanged (`OPEN`).
- **Ledger item moved:** bounded-density/resampling-Poincaré barrier item (primary lane), with boundary cross-implication for the covariance-lower-bound/no-go item. Status change: model-class sharp-hypothesis obstruction `COUNTEREXAMPLE` / `PROVED` exact; actual 4D SU(2) Wilson targets remain `OPEN`.

## 1. Setting and exact statement

Let `ν` be uniform probability on `Ω_N={±1}^N` (`N≥2`) and let `μ=ρν` with density `ρ:Ω_N→(0,∞)`, `E_ν[ρ]=1`. For a cube family `{V_x}` in which every site lies in exactly `m` cubes, write
\[
E_n^\mu(f)=\frac1m\sum_x \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid \mathcal F_{V_x^c})\right],
\qquad
\lambda_n(\mu)=\inf_{\substack{f\ \mathrm{bounded}\\\mathrm{nonconstant}}}\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)}.
\]
This is the normalization of the bounded-density barrier theorem (which proved `λ_n(μ)≥a/b` for `0<a≤ρ≤b<∞`). For singleton cubes on `N` coordinates, `m=1` and there are `N` anchors (`N=L^4` on the 4D torus of side `L`); for a cube of side `n` on `Λ_L`, `m=n^4` and there are `N=L^4` anchors.

**Theorem 1 (two-spike counterexample; `COUNTEREXAMPLE`, exact).** Fix `a∈(0,1)` and `N≥2`. Let `u=(1,…,1)`, `v=(−1,…,−1)` and
\[
M_N(a):=2^{N-1}(1-a)+a,\qquad
\rho(\omega):=\begin{cases}M_N(a),&\omega\in\{u,v\},\\ a,&\text{otherwise},\end{cases}
\qquad \mu:=\rho\,\nu.
\]
Then:
1. `E_ν[ρ]=(2M_N(a)+(2^N−2)a)/2^N=1`, `inf ρ=a>0`, and `sup ρ=M_N(a)`.
2. For `f:=1_{\{u\}}−1_{\{v\}}`, `E_μ f=0`,
   `Var_μ(f)=2M_N(a)/2^N=1−a+2a/2^N`.
3. For singleton cubes,
   \[
   E_1^\mu(f)=\frac{2aM_N(a)N}{2^N(M_N(a)+a)},\qquad
   \frac{E_1^\mu(f)}{\operatorname{Var}_\mu(f)}=\frac{aN}{M_N(a)+a}
   =\frac{aN}{2^{N-1}(1-a)+2a}
   \le \frac{aN}{2^{N-1}(1-a)}.
   \]
   Hence `λ_1(μ)≤aN/(M_N(a)+a)→0` super-exponentially in `N`. On 4D tori of side `L` (`N=L^4`), `λ_1(μ_L)→0` as `L→∞` at fixed `a>0`; at `a=1/2`: `L=2` gives `8/16385<10^{-3}`, `L=3` gives `81/(2^{80}+2)<10^{-22}`.

**Theorem 2 (general cube side; `COUNTEREXAMPLE`, exact).** On `Λ_L` (`N=L^4` sites), let `V_x` be the cube of side `n<L`, volume `m=n^4`. With the same `μ` and `f=1_u−1_v` (possible since the Hamming distance `d(u,v)=N>m`),
\[
E_n^\mu(f)=\frac{N}{m}\cdot\frac{2a(2^m-1)M_N(a)}{2^N(M_N(a)+a(2^m-1))},
\qquad
\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)}
=\frac{N}{m}\cdot\frac{a(2^m-1)}{2^{N-1}(1-a)+a2^m}.
\]
For any sequence `L→∞` with `n<L` and `N−m→∞` (e.g. fixed `n`, or `n=L−1`), `λ_n(μ)≤E_n^\mu(f)/Var_μ(f)→0` super-exponentially in `N−m`. (For `n=L`, `V_x` is the whole torus and `E_n=Var`, so `λ_n=1`; the counterexample concerns `n<L`.)

**Corollary 3 (sharp dichotomy of one-sided hypotheses; `PROVED` from Theorem 1/2 plus the two-sided theorem and the parity boundary).** For product-space measures with the stated cube families:
- upper-bound-only (`a=0,b=2`, even parity) gives `λ_1=0` (prior parity boundary; re-verified here);
- lower-bound-only (`a>0`, `b=∞`) gives `λ_1→0` along 4D tori by Theorem 1;
- two-sided `0<a≤ρ≤b<∞` gives `λ_n≥a/b>0` (prior bounded-density theorem).
Therefore **both density bounds are individually essential** for the bounded-density resampling-Poincaré barrier; the two-sided hypothesis cannot be relaxed to either one-sided condition.

## 2. Proof of Theorem 1

Let `S=2^N`, so each atom has `ν`-probability `1/S`. Verify normalization:
`2M_N(a)+(S−2)a = 2[2^{N-1}(1−a)+a]+2^N a−2a = 2^N−2^N a+2^N a=2^N= S`, so `E_νρ=1`. Since `a∈(0,1)`, `M_N(a)−a=2^{N-1}(1−a)>0`, so `inf ρ=a` and `sup ρ=M_N(a)`.

Symmetry `u↔v` with `f(u)=1`, `f(v)=−1`, `f=0` elsewhere gives `E_μ f = (M_N(a)−M_N(a))/S=0` and `E_μ f²=2M_N(a)/S`, hence `Var_μ(f)=2M_N(a)/2^N`.

For a singleton anchor at coordinate `i∈{1,…,N}`, conditioning on `X_{-i}` (all coordinates except the `i`-th) partitions `Ω_N` into fibers `{ω,ω^{(i)}}`, where `ω^{(i)}` flips coordinate `i`. Under `μ`, a fiber has weights `ρ(ω)/S` and `ρ(ω^{(i)})/S`.

- If a fiber contains neither `u` nor `v`, both atoms have density `a` and `f=0` at both atoms, so `Var_μ(f|\text{fiber})=0`.
- If a fiber contains `u` (and not `v`), write its other atom as `u^{(i)}`. Since `d(u,v)=N≥2`, `u^{(i)}≠v`, so `ρ(u^{(i)})=a` and `f(u^{(i)})=0`; also `ρ(u)=M_N(a)`, `f(u)=1`. The fiber's `μ`-mass is `(M_N(a)+a)/S`, and the conditional law is `p=M_N(a)/(M_N(a)+a)` on `f=1` and `1−p=a/(M_N(a)+a)` on `f=0`, with conditional variance
  \[
  p(1-p)=\frac{aM_N(a)}{(M_N(a)+a)^2}.
  \]
  Its contribution to `E_μ Var_μ(f|X_{-i})` is therefore
  \[
  \frac{M_N(a)+a}{S}\cdot\frac{aM_N(a)}{(M_N(a)+a)^2}
  =\frac{aM_N(a)}{S(M_N(a)+a)}=\frac{aM_N(a)}{2^N(M_N(a)+a)}.
  \]
- If a fiber contains `v` (and not `u`), the same computation applies with `f(v)=−1`, giving the same contribution. A fiber cannot contain both `u` and `v`, because that would require `u` and `v` to differ in exactly one coordinate, whereas `d(u,v)=N≥2`.

Hence, for every anchor `i`,
\[
\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{-i})\right]
=\frac{2aM_N(a)}{2^N(M_N(a)+a)}.
\]
Summing over the `N` singleton anchors (`m=1`) gives
\[
E_1^\mu(f)=\frac{2aM_N(a)N}{2^N(M_N(a)+a)}
=\frac{2aM_N(a)N}{2^N(2^{N-1}(1-a)+2a)}.
\]
Dividing by `Var_μ(f)=2M_N(a)/2^N` yields the exact identity
\[
\frac{E_1^\mu(f)}{\operatorname{Var}_\mu(f)}
=\frac{aN}{M_N(a)+a}
=\frac{aN}{2^{N-1}(1-a)+2a}.
\]
Since `2a≥0`, `M_N(a)+a=2^{N-1}(1-a)+2a\ge 2^{N-1}(1-a)`, giving the upper bound `aN/[2^{N-1}(1-a)]`. For fixed `a∈(0,1)`, `N/2^N→0`, so this ratio tends to `0` super-exponentially. ∎

**Remark (N=2 equality case).** For `N=2`, `M_2(a)=2(1−a)+a=2−a`, and the ratio is `2a/((2−a)+a)=a`. The two-spike distribution is exactly the checkerboard tilt `ρ(++ )=ρ(−−)=2−a`, `ρ(+−)=ρ(−+)=a`; the test `f=(x_1+x_2)/2` (`+1` on `++`, `−1` on `−−`, `0` on the other two) attains `λ_1≤a`.

## 3. Proof of Theorem 2 (cube side `n<L`)

On `Λ_L`, `N=L^4`; a cube `V_x` of side `n` has `m=n^4` sites. Conditioning on `V_x^c` gives fibers of `2^m` states (all values on the `m` sites of `V_x` with fixed outside). If `n<L`, then `m=n^4<L^4=N=d(u,v)`. Two distinct atoms in the same fiber can differ only on the `m` sites of `V_x`, hence have Hamming distance at most `m`; because `d(u,v)=N>m`, `u` and `v` lie in distinct fibers, and no fiber contains both. Moreover, if a fiber contains `u`, its other `2^m−1` atoms are not `v` and have density `a`, hence `f=0`; the same holds for `v`.

Fix an anchor `x`. The fiber containing `u` has `μ`-mass `[M_N(a)+a(2^m−1)]/2^N`; conditional probability on `u` is `p=M_N(a)/[M_N(a)+a(2^m−1)]` (with `f(u)=1`) and `1−p=a(2^m−1)/[M_N(a)+a(2^m−1)]` on the `2^m−1` atoms with `f=0`. Its conditional variance is `p(1−p)=a(2^m−1)M_N(a)/[M_N(a)+a(2^m−1)]^2`, so its contribution is
\[
\frac{a(2^m-1)M_N(a)}{2^N(M_N(a)+a(2^m-1))}.
\]
The fiber containing `v` contributes identically; every other fiber has `f=0` identically and contributes zero. Hence for every anchor `x`,
\[
\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\right]
=\frac{2a(2^m-1)M_N(a)}{2^N(M_N(a)+a(2^m-1))}.
\]
There are `N=L^4` anchors, so
\[
E_n^\mu(f)=\frac1m\sum_x \mathbb E_\mu[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})]
=\frac{N}{m}\cdot\frac{2a(2^m-1)M_N(a)}{2^N(M_N(a)+a(2^m-1))}.
\]
Dividing by `Var_μ(f)=2M_N(a)/2^N` gives
\[
\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)}
=\frac{N}{m}\cdot\frac{a(2^m-1)}{M_N(a)+a(2^m-1)}
=\frac{N}{m}\cdot\frac{a(2^m-1)}{2^{N-1}(1-a)+a2^m}.
\]
For `N=L^4`, `m=n^4`, any sequence `L→∞` with `n<L` has `N−m→∞` (at least for fixed `n`, or `n=L−1` where `N−m≈4L^3`), and the ratio is `O((N/m)2^{m−N})→0` super-exponentially. ∎

## 4. Sharpness of the constant `a/b` and exact finite comparisons

The two-sided theorem gives `λ_n(μ)≥a/b`. The one-sided counterexamples approach `a/b` only in the trivial limit `a↑1` along the explicit families below; for fixed `a<1` they have a strict gap.

For `N=2`, the two-spike measure has density `M=2−a` on `++ ,−−` and `a` on `+−,−+`, so `b=2−a`. Direct exact enumeration of the two singleton anchors gives:
- `f_1=(x_1+x_2)/2`: `Var_μ(f_1)=(2−a)/2`, `E_1^μ(f_1)=a(2−a)/2`, hence `λ_1=a` and
  \[
  \frac{\lambda_1}{a/b}=\frac{a}{a/(2-a)}=2-a>1\quad(0<a<1),\qquad 2-a\to1\ \text{as }a\uparrow1.
  \]
- `f_2=x_1`: `λ_1=2a−a²=a(2−a)` and `λ_1/(a/b)=(2−a)^2`.

Thus `a/b` is asymptotically sharp as `a↑1` (equivalently `b↓1`, where the density constraint collapses to `ρ≡1` and `λ=1=a/b`), and the two boundary models lie strictly above `a/b` for every fixed `a<1`. The exact infimum of `λ_1` over all `[a,b]`-densities for fixed `0<a<1<b` is not determined here and remains `OPEN`; what is proved is that the two-sided constant `a/b` is a valid dimension-independent lower bound and is approached by the explicit `N=2` family as `a↑1`.

## 5. Exact checks and reproducibility

`checks.py` is pure Python 3 standard library (`fractions.Fraction`), deterministic, reads no files, and prints **156 PASS / 0 FAIL** (exit 0); full output is in `checks.log`. It verifies:

1. **Section 0 (exact brute force, singleton cubes):** for `N=2,3,4,5` and `a=1/2,1/3,3/4,1/5`, exhaustive enumeration of all `2^N` atoms verifies `E_νρ=1`, `minρ=a`, `maxρ=M_N(a)`, `Var_μ(f)=2M_N(a)/2^N`, and exact equality of the brute-force ratio with `aN/(M_N(a)+a)` (e.g. `N=2,a=1/2 → 1/2`; `N=3,a=1/3 → 3/10`; `N=4,a=1/2 → 2/5`; `N=5,a=1/2 → 5/18`); it also checks `λ_1≥a/M` (strict) in every case, and the `a=1` product limit (`N=2` ratio `1`).
2. **Section 1 (4D torus scaling):** explicit construction of `Z_L^4` cubes verifies `#sites=#anchors=L^4` and each site lies in `m=n^4` cubes for `(L,n)=(2,1),(3,1),(3,2),(4,1),(4,2),(4,3)`. Exact Fractions evaluate the Theorem 2 bound: `(L,n)=(2,1)` `λ≤8/16385≈4.8825×10^{-4}`; `(3,1)` `λ≈6.7002×10^{-23}`; `(3,2)` `λ≈2.7443×10^{-19}`; `(4,3)` `λ≈1.3199×10^{-52}`; `(5,4)` `λ≈4.0607×10^{-111}`; all lie strictly above `a/b` and below `10^{-3}`. The `a=1/2` singleton sequence is checked exactly for `N=2..6` (`1/2,1/2,2/5,5/18,3/17`) and the bound `λ_N≤aN/(2^{N-1}(1-a))` is checked for `N=16,32,64,81`.
3. **Section 2 (complementary parity boundary):** for `N=3,4`, exhaustive enumeration of the even-parity states gives `Var_μ(x_1)=1`, `E_1^μ(x_1)=0`, hence `λ_1=0` with `a=0,b=2` (re-verifying the upper-bound-only boundary and its exact count `2^{N-1}`).
4. **Section 3 (`a/b` comparison):** for `a=1/2,1/3,3/4`, exact enumeration of the 2-site checkerboard measure verifies `λ(f=(x_1+x_2)/2)=a`, ratio `2−a`; `λ(f=x_1)=2a−a²`, ratio `(2−a)^2`; both satisfy `λ≥a/b` and strict gap `>1`; `a=9/10` gives `2−a=11/10`.

Reproduce: run `python3 checks.py` in the report's directory; expected last lines: `TOTAL: 156 PASS / 0 FAIL`.

## 6. Ledger and consumer meaning (scope-restricted)

- **Bounded-density/resampling-Poincaré barrier item:** the two-sided `[a,b]` hypothesis of the prior barrier theorem is sharp at the level of one-sided relaxations. Removing the lower bound (`a=0`) gives the exact parity counterexample `λ_1=0`; removing the upper bound (`b=∞`, fixed `a>0`) gives the two-spike family with `λ_1→0` super-exponentially along 4D tori. Any future bounded-density barrier must retain both bounds (or replace them by a genuinely different non-Gaussian/smoothness/spectral hypothesis).
- **Covariance-lower-bound/no-go item (boundary):** no positive uniform lower bound for `E_n(f)/Var(f)` can be proved for classes constrained only by a density floor (`ρ≥a>0`) or by covariance/second-moment data alone; an upper density/spectral-control hypothesis (or genuine holonomy structure) is necessary.
- **Actual-Wilson scope (`OPEN`):** the constructed `μ` is an abstract product-space measure with an artificial two-atom density spike; it is not a 4D SU(2) Wilson measure, and `f` is not gauge-invariant. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` remain `OPEN`; no Wilson theorem, Wilson counterexample, mass-gap, or Clay claim is made. In particular, the failure of one-sided density bounds does not obstruct Wilson-specific non-Gaussian/holonomy mechanisms.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
