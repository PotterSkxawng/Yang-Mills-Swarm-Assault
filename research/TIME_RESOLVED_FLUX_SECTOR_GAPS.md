# Time-resolved flux-sector gaps: moment constraints, sharp single-snapshot no-go, and genuine thermal switching

## Integrator card

- **Exact claims / labels.**
  1. **Sector moment theorem (`PROVED`, finite-volume reflection-positive transfer algebra).** For every centre-flux sector `e in Z_2^3`, the sector trace sequence `Z_e(T) = Tr(Pi_e R^T)` over integer Euclidean times is a Hausdorff moment sequence (nonnegative atoms in `[0,1]`): all alternating finite differences are nonnegative, all Hankel matrices are positive semidefinite, and `Z_e(T)^2 <= Z_e(T-1) Z_e(T+1)`. Equivalent exact multi-time inequalities hold for the Walsh-inverted twisted ratios `r_k(T)` and neutral traces `X_T`.
  2. **Finite-time gap sandwich and convergent bounds (`PROVED`, finite-volume).** With `E_{e,0}` the flux-sector ground gap,
     `-(1/T) log Z_e(T) <= E_{e,0} <= -log[Z_e(T+1)/Z_e(T)]` for every `T >= 1` (trace-class/infinite-rank) and additionally `E_{e,0} <= -(1/T) log[Z_e(T)/d_e]` in finite sector rank `d_e`; both trace-class bounds converge monotonically to `E_{e,0}` as `T -> infinity`. In actual-data form the lower bound is `(1/T)(log(1/p_e(T)) - X_T)`. Under `X_T <= c` and orbit symmetry factor `g` it recovers the inherited orbit gap constant `(L + log g)/T`.
  3. **Gap-order certificates (`PROVED`, finite-volume).** Dimension-free multi-time certificate: `Z_{e'}(T) < (Z_e(T+1)/Z_e(T))^T` implies `E_{e,0} < E_{e',0}`. Finite-rank certificate: if `d_e < infinity` and `Z_e(T) > d_e Z_{e'}(T)` then `E_{e,0} < E_{e',0}`; the factor `d_e` is sharp.
  4. **Sharp single-snapshot non-identifiability no-go (`PROVED` finite-rank interval; `COUNTEREXAMPLE` in the reflection-positive block class).** At a single time `T`, even all seven twisted ratios and the neutral trace (hence `Z_e(T)`) determine `E_{e,0}` only up to the sharp finite-rank interval `[-(1/T)log Z_e(T), -(1/T)log(Z_e(T)/d_e)]` (width `log(d_e)/T`), with both endpoints and every interior point attained; without a rank cap the attainable gap set is `[-(1/T)log Z_e(T), infinity)`, so no finite upper bound on the gap follows from a single snapshot. Thus single-time data cannot certify upper gap bounds or flux-vacuum gap ordering beyond the stated dimension/rank conditions.
  5. **Genuine thermal switching witness (`COUNTEREXAMPLE`, reflection-positive positive-twist block class with differing sector ranks, tangentially outside the rank-one strictly positive convolution subclass and outside actual dynamics).** An exact rational reflection-positive centre-graded block operator on 8 sectors with strictly positive twisted ratios, strict zero-flux dominance at every `T >= 1`, and no spatial symmetry has: gap ordering `E_1 < E_2` fixed, but unique nonzero thermal dominance at `T=1` by the higher-gap sector `2`, then by the lower-gap sector `1` for all `T >= 2`. This shows reflection positivity plus centre grading plus positivity of twists do not forbid thermal/gap mismatch or genuine (non-symmetry-protected) thermal switching; both must be decided by actual dynamics.
  6. **No uniform fixed-`T` rank bound (`PROVED` family).** Degenerate sector blocks of arbitrarily large rank `d` at eigenvalue `1/2` show the single-time lower-bound error `log d / T` is unbounded at fixed `T` across the reflection-positive class; convergence is pointwise at fixed operator, not uniform over the untruncated lattice gauge Hilbert space.
- **Scope.** All exact theorems hold for finite-volume reflection-positive transfer operators with commuting centre twists and simple Perron eigenvalue `1` (the finite-volume lattice gauge setting). The rank-factor statements require finite sector rank `d_e`. Counterexamples are in the abstract reflection-positive centre-graded block class, not in actual 4D SU(2) Wilson dynamics. **No actual principal-box values of `z, r_k, E_{e,0}` or continuum gap are claimed; those remain `OPEN`.**
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `L = log(1/delta) = 9.010852311502157`; `L + log 2 = 9.703999492062`; `L + log 3 = 10.109464600170`; `r_min = (1-delta)/(1+delta) = 0.9997558742755549`; `r_all = (7-delta)/(7(1+delta)) = 0.9998604995860314`; witness eigenvalues `1, 2/5, 1/4 (mult. 2), 1/100 (mult. 5)`.
- **Files.** `REPORT.md`, `spectral_checks.py`, `spectral_checks.log`.
- **One-line public summary.** Sector traces are Hausdorff moments in Euclidean time; this yields a sharp finite-time gap window, a single-snapshot gap no-go, and an exact reflection-positive witness of genuine thermal flux-sector switching.
- **Opening exploited.** Finite-volume reflection-positive transfer matrix and Walsh/twist dictionary; predecessor trace-positivity and flux-moment bounds; new opening: sector-resolved multi-time spectral moment structure (Hausdorff/Hankel/log-convexity) across Euclidean times.
- **Ledger item moved.** Flux/twist sector gap and flux-vacuum ordering target: leg 1 (single-snapshot gap inference/ordering) is closed by a sharp finite-time two-sided theorem plus a single-snapshot no-go; leg 2 (anisotropic/thermal switching) receives a genuine positive-twist reflection-positive switching counterexample and sharp symmetry-vs-thermal separation; actual 4D SU(2) principal-box values and uniform continuum transfer remain `OPEN` with the missing dynamical input named below.

---

## 0. Verdict at a glance

1. **New exact theorem (`PROVED` finite-volume Wilson algebra): sector traces are Hausdorff moments.** For each centre-flux sector `e in K = Z_2^3` and integer Euclidean time `T >= 1`, `Z_e(T) = Tr(Π_e R^T) = sum_j e^{-T E_{e,j}}` with `0 <= E_{e,1} <= ... <= ∞`. Therefore `T -> Z_e(T)` is a completely monotone (Hausdorff moment) sequence: `(-1)^m Δ^m Z_e(T) >= 0` for all `T >= 1, m >= 0`, all Hankel matrices `(Z_e(T_0+i+j))_{i,j}` are PSD, and `Z_e(T)^2 <= Z_e(T-1)Z_e(T+1)`. Via the exact Walsh inversion `p_e(T) = (1/8) sum_k χ_e(k) r_k(T)`, this gives explicit exact multi-time inequalities among the measured twisted ratios and `X_T = log Z(T)`, e.g.
   \[
   p_e(T)^2 \le e^{X_{T-1}+X_{T+1}-2X_T}\,p_e(T-1)\,p_e(T+1)
   \qquad(T\ge2).
   \tag{0.1}
   \]
2. **New exact gap sandwich and convergent bounds (`PROVED` finite-volume).** For every `T >= 1` with `Z_e(T) > 0`,
   \[
   \boxed{\ -\frac1T\log Z_e(T)\ \le\ E_{e,0}\ \le\ -\log\frac{Z_e(T+1)}{Z_e(T)}\ }
   \tag{0.2}
   \]
   and, when `d_e = dim H_e < infinity`,
   \[
   E_{e,0}\ \le\ -\frac1T\log\frac{Z_e(T)}{d_e}
   \qquad\text{and}\qquad
   -\frac1T\log Z_e(T)\le E_{e,0}\le -\frac1T\log Z_e(T)+\frac{\log d_e}{T}.
   \tag{0.3}
   \]
   The left side of (0.2) is the previously known lower gap estimate; the ratio upper bound and the finite-rank width `log(d_e)/T` are new. Both trace-class bounds converge monotonically to `E_{e,0}` as `T -> infinity` at fixed finite-volume operator. In actual finite-volume data the lower bound is `(1/T)(log(1/p_e(T)) - X_T)`. Under `X_T <= c` and a symmetry orbit of size `g`, `Z_e(T) <= delta/g` and (0.2) reproduces the inherited orbit constant `E_{e,0} >= (L + log g)/T` (with `m_e` bottom multiplicity: `(L + log g + log m_e)/T`), matching the algebra of the prior orbit gap bound at time scale `T` and multiplicity `m_e = 1`.
3. **New gap-ordering certificates (`PROVED` finite-volume).**
   - *Dimension-free, two consecutive times:* if `Z_{e'}(T) < (Z_e(T+1)/Z_e(T))^T`, then `E_{e,0} < E_{e',0}`.
   - *Finite-rank dimension factor:* if `d_e < infinity` and `Z_e(T) > d_e Z_{e'}(T)`, then `E_{e,0} < E_{e',0}`.
   - *Sharpness:* thermal dominance `Z_e(T) > Z_{e'}(T)` alone does **not** imply gap ordering; the factor `d_e` and the need for multi-time data are both sharp (witness in §4).
4. **Sharp single-snapshot no-go (`PROVED` endpoints and full interval; `COUNTEREXAMPLE` block class).** At fixed single time `T` and fixed sector trace `Z_e(T)=z`, the attainable set of ground gaps `E_{e,0}` over reflection-positive sector blocks is:
   - with finite rank `d`: exactly `[-(1/T)log z,\; -(1/T)log(z/d)]` (both endpoints and every interior point attained);
   - without a rank cap (trace-class/infinite-rank sector blocks): exactly `[-(1/T)log z,\; infinity)` for `z < 1` (and `(0, infinity)` with infimum `0` for `z >= 1`).
   Consequently single-time twisted ratios plus neutral trace at any one `T` give a **lower** gap bound but no finite **upper** gap bound without a sector-rank cap; in a fixed finite-rank model the residual uncertainty is exactly `log(d_e)/T`. Singular: at `T -> infinity` at fixed operator this shrinks; at fixed `T` it is arbitrarily large over the reflection-positive class (degenerate blocks of rank `d` at eigenvalue `1/2`: error `log d / T`).
5. **Genuine thermal switching witness (`COUNTEREXAMPLE`, reflection-positive positive-twist block class).** Exact rational centre-graded blocks `R_0=[1]`, `R_1=[2/5]`, `R_2 = diag(1/4,1/4)`, `R_3 = ... = R_7 = [1/100]` satisfy: all eigenvalues in `[0,1]`, Perron `1` simple in sector `0`, strict zero-flux dominance `p_0(T) > p_e(T)` for all `T >= 1`, all seven twisted ratios `r_k(T) > 0` for all `T >= 1`, and no spatial symmetry (sector ranks differ: `d_1=1` vs `d_2=2`). The gap ordering is fixed: `E_{1,0} = log(5/2) = 0.916291 < E_{2,0} = log 4 = 1.386294`. Nevertheless:
   - `T=1`: `Z_2(1) = 1/2 > Z_1(1) = 2/5`, so the **higher-gap** sector `2` is the unique dominant nonzero flux sector (thermal dominance disagrees with gap ordering);
   - `T>=2`: `Z_1(T) > Z_2(T)` because `Z_2(T)/Z_1(T) = 2(5/8)^T < 1`, strictly decreasing for `T >= 2`, and all other sectors are `(1/100)^T`; so sector `1` is the unique dominant nonzero flux sector for every integer `T >= 2`.
   Hence the unique thermally dominant nonzero flux sector switches genuinely from `2` to `1` between `T=1` and `T=2`, with no symmetry relation, while zero-flux dominance and twist positivity persist. This is a model-class obstruction to any positivity-only "no thermal switching" claim; symmetry-protected switching consists of exact ties inside a spatial symmetry orbit (equal spectra for all `T`), which is absent here.
6. **Actual 4D SU(2) Wilson status (`OPEN`, exact missing input named).** The exact theorems are finite-volume algebra and require measured twisted ratios/neutral trace at one or more Euclidean times (or a sector-rank cap). Actual principal-box values `z_N(s), r_{k,N}(s), E_{e,0}(s)`, sector-resolved convergence, and a uniform continuum gap transfer remain open. Positivity plus the moment identities gives the convergent window (0.2) at fixed finite box; it does not supply the values, nor a uniform-in-cutoff rank/spectral-profile bound. The missing dynamical input is a cutoff-uniform sector-resolved spectral profile (multi-time sector traces or rank/multiplicity caps alongside `(P_sec)`) at the fixed physical box.

---

## 1. Finite-volume setting and exact moment theorem

### 1.1 Setting (inherited finite-volume dictionary)

Let `N` be a finite spatial lattice, `β>0`, and `R` the normalized reflection-positive transfer operator on the gauge-invariant Hilbert space `H` (`R` self-adjoint, positive compact/trace-class, spectrum in `[0,1]`, top eigenvalue `1` simple with vacuum in the trivial centre sector). Let `C_k` (`k in K = Z_2^3`) be the commuting centre-twist unitary operators, with joint orthogonal projections `Π_e` (`e in K`),
\[
C_k=\sum_{e\in K}\chi_e(k)\Pi_e,\qquad \chi_e(k)=(-1)^{e\cdot k},\qquad \sum_e\Pi_e=I.
\]
The twist operators commute with `R`; hence `R = ⊕_e R_e` with `R_e = Π_e R Π_e = R Π_e >= 0`, and each `H_e = Ran Π_e` is `R`-invariant. Define for integer `T >= 0` (with `R^0 = I`):
\[
Z_e(T):=\operatorname{Tr}_{H_e}(R_e^T),\qquad
Z(T):=\sum_e Z_e(T),\qquad
X_T:=\log Z(T)\quad(T\ge1),
\]
\[
p_e(T):=\frac{Z_e(T)}{Z(T)},\qquad
r_k(T):=\sum_e\chi_e(k)p_e(T)\quad(k\ne0),\qquad r_0(T):=1.
\]
Spectral theorem: `H_e` has an orthonormal eigenbasis of `R_e` with eigenvalues `mu_{e,j} in [0,1]` (finite multiplicities; they accumulate only at `0`), so
\[
Z_e(T)=\sum_j \mu_{e,j}^T=\sum_j e^{-T E_{e,j}},\qquad E_{e,j}:=-\log\mu_{e,j}\in[0,\infty].
\tag{1.1}
\]
For `e != 0` no eigenvalue equals `1` (simple Perron vacuum in `H_0`), so `0 < E_{e,0} := inf_j E_{e,j} <= infinity`; for `e=0`, `E_{0,0}=0` (vacuum) and `E_{0,j}>0` for `j>=2`. In the untruncated finite-`N` lattice gauge Hilbert space `dim H_e = infinity`, so `Z_e(0) = infinity` and formulas at `T=0` are interpreted separately; all statements below with `T>=1` use only finite trace-class sums. In finite-dimensional truncations `d_e := dim H_e < infinity`, `Z_e(0)=d_e`.

The Walsh dictionary is exact:
\[
p_e(T)=\frac18\sum_{k\in K}\chi_e(k)r_k(T),\qquad
p_0(T)=\frac18\sum_k r_k(T),\qquad
\sum_{k\ne0}(1-r_k(T))=8(1-p_0(T)).
\tag{1.2}
\]
It is inherited finite-volume algebra (cited prior finite-volume transfer results); no assumption about actual values is made.

### 1.2 Theorem 1 (sector Hausdorff moment structure; `PROVED`)

**Theorem 1.** For every `e in K` and every `T_0 >= 1`:
1. *Absolute monotonicity.* For all integers `T >= T_0` and `m >= 0`,
   \[
   (-1)^m\Delta^m Z_e(T)=\sum_j e^{-T E_{e,j}}\bigl(1-e^{-E_{e,j}}\bigr)^m\ \ge\ 0,
   \tag{1.3}
   \]
   where `Δ` is the forward difference `(Δ f)(T)=f(T+1)-f(T)`.
2. *Hankel positivity.* For every `m >= 0` and `T_0 >= 1`, the `(m+1)x(m+1)` Hankel matrix
   \[
   \mathbf H^{(e,T_0)}_{ab}:=Z_e(T_0+a+b),\qquad 0\le a,b\le m,
   \tag{1.4}
   \]
   is positive semidefinite; if `d_e < infinity`, its rank is at most `d_e`. Equivalently `Z_e(T) = integral_0^1 lambda^T d nu_e(lambda)` for a nonnegative measure `nu_e` of mass `Z_e(0)` (finite `d_e`; otherwise locally finite with divergent mass) supported on the spectrum.
3. *Log-convexity.* For every integer `T >= 2` (and also `T=1` if `d_e<∞`),
   \[
   Z_e(T)^2\le Z_e(T-1)Z_e(T+1),
   \qquad
   \frac{Z_e(T+1)}{Z_e(T)} \text{ is nondecreasing in }T.
   \tag{1.5}
   \]
   The same statements hold for the total `Z(T)=sum_e Z_e(T)`.
4. *Multi-time twisted-ratio inequality.* For `T >= 2` (and `T=1` in finite rank), with `p_e(T)=1/8 sum_k χ_e(k) r_k(T)` and `R_T := exp(X_{T-1}+X_{T+1}-2X_T) = Z(T-1)Z(T+1)/Z(T)^2 >= 1`,
   \[
   \bigl(1-e^{-E_{\min}}\bigr)\text{-free form:}\qquad
   p_e(T)^2\le R_T\,p_e(T-1)\,p_e(T+1),
   \tag{1.6}
   \]
   equivalently
   \[
   \Bigl(\sum_{k}\chi_e(k)r_k(T)\Bigr)^2
   \le e^{X_{T-1}+X_{T+1}-2X_T}
   \Bigl(\sum_{k}\chi_e(k)r_k(T-1)\Bigr)
   \Bigl(\sum_{k}\chi_e(k)r_k(T+1)\Bigr),
   \tag{1.7}
   \]
   with `r_0=1` in every sum. Also `Z_e(T+1) <= Z_e(T)` and, when `d_e<∞`,
   \[
   \frac{Z_e(1)^2}{d_e}\le Z_e(2)\le Z_e(1),\qquad
   Z_e(T)^{1/T}\ \text{is nonincreasing in }T.
   \tag{1.8}
   \]

**Proof.** (1.1) gives (1.3) termwise since `Δ^m λ^T = (λ-1)^m λ^T`. For (1.4), for real `c_0,...,c_m`,
\[
\sum_{a,b}c_a c_b Z_e(T_0+a+b)=\sum_j \mu_{e,j}^{T_0}\Bigl(\sum_a c_a\mu_{e,j}^a\Bigr)^2\ge0,
\]
which is PSD; finite `d_e` bounds the number of nonzero atoms/rank. The measure representation is the spectral measure `nu_e = sum_j δ_{μ_{e,j}}`. Log-convexity (1.5) is Cauchy--Schwarz applied to `μ^{(T-1)/2}` and `μ^{(T+1)/2}` (or Hölder for the measure), and the ratio monotonicity is the standard consequence of a log-convex positive sequence; `Z_e(T+1)<=Z_e(T)` because `0<=μ<=1`. (1.8) follows from `μ^2<=μ`, `(sum μ)^2 <= d sum μ^2` and Lyapunov's inequality for `(sum μ^T)^{1/T}`. Dividing (1.5) by `Z(T)^2` and using `Z_e(T)=p_e(T)Z(T)` gives (1.6); substituting the Walsh inversion (1.2) gives (1.7). The total-trace statements follow identically with `nu = sum_e nu_e`. `□`

**Remarks.** (i) The total-trace log-convexity and effective-rank inequalities are known positivity facts; Theorem 1 gives the sector-resolved Hausdorff/Hankel structure and the multi-time twisted-ratio form (1.7) across all seven twists simultaneously. (ii) Equality in log-convexity holds iff the spectral measure in sector `e` is a point mass (rank-one in the relevant support), so strict inequality is generic. (iii) At `T_0=0` in finite rank, the moment inequalities involving `Z_e(0)=d_e` also hold and give e.g. the second inequality of (1.8).

---

## 2. Finite-time gap bounds and ordering certificates

### 2.1 Theorem 2 (gap sandwich; `PROVED`)

**Theorem 2.** Fix `e in K` and integer `T >= 1` with `Z_e(T)>0`.
1. *Trace-class lower bound.*
   \[
   E_{e,0}\ \ge\ -\frac1T\log Z_e(T)\ =\ \frac1T\Bigl(\log\frac1{p_e(T)}-X_T\Bigr).
   \tag{2.1}
   \]
2. *Trace-class ratio upper bound.* If `Z_e(T+1)>0`,
   \[
   E_{e,0}\ \le\ -\log\frac{Z_e(T+1)}{Z_e(T)}
   = -\log\frac{p_e(T+1)e^{X_{T+1}}}{p_e(T)e^{X_T}}.
   \tag{2.2}
   \]
3. *Finite-rank upper bound.* If `d_e = dim H_e < infinity`,
   \[
   E_{e,0}\ \le\ -\frac1T\log\frac{Z_e(T)}{d_e}
   = \frac1T\Bigl(\log\frac1{p_e(T)}-X_T+\log d_e\Bigr).
   \tag{2.3}
   \]
4. *Monotone convergence.* With `L_T:=-(1/T)\log Z_e(T)` and `U_T:=-log[Z_e(T+1)/Z_e(T)]`, `L_T` is nondecreasing, `U_T` is nonincreasing, `L_T <= E_{e,0} <= U_T`, and `L_T -> E_{e,0}`, `U_T -> E_{e,0}` as `T -> infinity` at fixed finite-volume transfer operator.
5. *Recovery of the inherited orbit bound.* If at time `T`, `X_T <= c` and spatial symmetry gives an orbit of `g` sectors related by isospectrality (equal traces `Z_e(T)`), then `Z_e(T) <= delta/g` and
   \[
   E_{e,0}\ \ge\ \frac{L+\log g}{T}
   \qquad\Bigl(\ge \frac{L+\log(g\,m_e)}{T}\ \text{if the bottom multiplicity }m_e\text{ is used}\Bigr),
   \tag{2.4}
   \]
   with `L=log(1/delta) = 9.010852311502...`; for `g=1,2,3` the numerators are `9.0108523115`, `9.7039994921`, `10.1094646002`, matching the inherited orbit constants at time scale `T` and `m_e=1`.
6. *Sharpness.* Both inequalities in (2.1)--(2.2) are sharp: equality in (2.1) is attained by a single sector eigenvalue `μ_max = Z_e(T)^{1/T}` (all other sector eigenvalues `0`, or absent in the trace-class limit), and equality in (2.2) is attained when the sector trace is carried by eigenvalues all equal to `μ_max` (then `Z_e(T+1)/Z_e(T)=μ_max`). The finite-rank width is exactly `log(d_e)/T`; at fixed `Z_e(T)`, (2.3) is attained when all `d_e` eigenvalues equal `(Z_e(T)/d_e)^{1/T}`.

**Proof.** From (1.1), `Z_e(T) >= μ_max^T = e^{-T E_{e,0}}`, giving (2.1). Also `Z_e(T+1)/Z_e(T)` is the weighted average of `μ_{e,j}` with nonnegative weights `w_j=μ_{e,j}^T/Z_e(T)`, hence `<= μ_max = e^{-E_{e,0}}`, giving (2.2). For `d_e<∞`, `Z_e(T) <= d_e μ_max^T`, giving (2.3). Monotonicity of `L_T` is the Lyapunov inequality `Z(T)^{1/T}` decreasing; monotonicity of `U_T` is (1.5), and for compact trace-class `R_e` with top eigenvalue `μ_max` of finite multiplicity, both `Z_e(T)^{1/T}` and the weighted average `Z_e(T+1)/Z_e(T)` converge to `μ_max` as `T->∞` (the remaining eigenvalues are summable and `o(μ_max^T)` after normalization, since each `μ_j/μ_max<1` and the sum is trace-class/finite). Under `X_T<=c`, `Z(T)<=1+delta` and `Z_0(T)>=1`, so `sum_{e!=0}Z_e(T)<=delta`; `g Z_e(T)<=delta` by orbit isospectrality, giving (2.4). Sharpness constructions are direct from (1.1). `□`

**Remarks.** (i) The lower bound (2.1) at `T=1` is the elementary positivity inequality `E_{e,0} >= -log Z_e(1)`; taking larger `T` strictly improves it whenever the sector has more than one eigenvalue (by (1.5)/(1.8)). (ii) The ratio upper bound (2.2) is valid even in the untruncated infinite-dimensional lattice Hilbert space because only the weighted-average identity for trace-class positive operators is used. (iii) For `T` along a principal trajectory, `T` is the Euclidean time extent in lattice units and the energy is the lattice gap; the algebra is unchanged by rescaling.

### 2.2 Corollary 3 (gap-ordering certificates; `PROVED`)

**Corollary 3.** Fix `T>=1` and two sectors `e, e'` with `Z_e(T)>0`.
1. *Dimension-free multi-time certificate.* If
   \[
   Z_{e'}(T)\ <\ \Bigl(\frac{Z_e(T+1)}{Z_e(T)}\Bigr)^T,
   \tag{2.5}
   \]
   then `E_{e,0} < E_{e',0}`. In measured-data form this is
   \[
   e^{X_T} p_{e'}(T)\ <\ \Bigl(\frac{p_e(T+1)e^{X_{T+1}}}{p_e(T)e^{X_T}}\Bigr)^T.
   \tag{2.6}
   \]
2. *Finite-rank dimension-factor certificate.* If `d_e<∞` and
   \[
   Z_e(T)\ >\ d_e\,Z_{e'}(T)\qquad(\Longleftrightarrow\ p_e(T)>d_e\,p_{e'}(T)),
   \tag{2.7}
   \]
   then `E_{e,0} < E_{e',0}`.
3. *Non-implication.* Neither single-time thermal dominance `Z_e(T)>Z_{e'}(T)` nor `p_e(T)>p_{e'}(T)` alone implies gap ordering; the factor `d_e` in (2.7) is sharp, and the two-time condition (2.5) is genuinely stronger than any single-time condition in the class (witness §4).

**Proof.** For (1), `E_{e',0} >= -(1/T)\log Z_{e'}(T)` by (2.1); `E_{e,0} <= -\log(Z_e(T+1)/Z_e(T))` by (2.2). If `Z_{e'}(T) < ρ_e^T` with `ρ_e=Z_e(T+1)/Z_e(T)`, then `-(1/T)\log Z_{e'}(T) > -\log ρ_e`, hence `E_{e',0}>E_{e,0}`. For (2), `E_{e,0} <= -(1/T)\log(Z_e(T)/d_e) < -(1/T)\log Z_{e'}(T) <= E_{e',0}`. Non-implication is proved by the witness in §4: at `T=1`, `Z_2(1)=1/2 > Z_1(1)=2/5` yet `E_{2,0}>E_{1,0}`; the finite-rank condition would require `Z_2>2 Z_1` (`1/2>4/5`, false), and the multi-time condition at `T=1` also fails (`Z_2 < (Z_1(2)/Z_1(1))^1 = (4/25)/(2/5)=2/5` is `1/2<2/5`, false). At `T=2`, both certificates fire and give the true order `E_1<E_2`. `□`

---

## 3. Single-snapshot non-identifiability no-go

### 3.1 Theorem 4 (attainable gap interval at one time; `PROVED` finite-rank; `COUNTEREXAMPLE` and sharpness in reflection-positive sector blocks)

**Theorem 4.** Fix `T>=1`, a sector `e`, and a value `z>0` with `Z_e(T)=z`.
1. *Finite rank `d_e=d`.* The set of numbers `E_{e,0}` attainable by nonnegative `d` eigenvalues `(μ_1,...,μ_d) in [0,1]` with `sum_j μ_j^T = z` and `μ_max=max_j μ_j` is exactly the closed interval
   \[
   \mathcal I_d(z,T):=\Bigl[-\frac1T\log z,\; -\frac1T\log\frac{z}{d}\Bigr]
   \quad\text{(provided }z\le d\text{)}.
   \tag{3.1}
   \]
   Both endpoints are attained by `(z^{1/T},0,...,0)` and by `d` copies of `(z/d)^{1/T}`; every interior value is attained by `(μ, λ,...,λ)` with `μ in [(z/d)^{1/T}, z^{1/T}]` and `λ=((z-μ^T)/(d-1))^{1/T} in (0,μ]`.
2. *Unbounded/infinite rank.* Without a bound on `d`, for `z<1` the attainable set of ground gaps is exactly `[-\frac1T\log z, infinity)`; for `z>=1` it is `(0,infinity)` with infimum `0` (or `[0,infinity)` if a non-simple top sector eigenvalue is allowed). Every finite value above the lower endpoint is realized by a finite-rank block `(μ, λ,...,λ)` with `n` sufficiently large; letting `n` grow produces `E_{e,0} -> infinity` at fixed `z`.
3. *Consequence (single-snapshot no-go).* Knowledge of all seven twisted ratios `r_k(T)`, the neutral trace `X_T`, and hence `p_e(T)` and `Z_e(T)` at one single time `T` determines `E_{e,0}` at best up to the width `log(d_e)/T` (finite rank), and supplies no finite upper bound at all without a rank cap. Multi-time data (Theorem 2/Corollary 3) is indispensable for upper gap bounds and gap-order certification.
4. *Sharpness.* Both finite-rank endpoints and an interior point at fixed `T=1,z=9/10,d=2`: `(9/20,9/20)` gives upper endpoint `E=log(20/9)`, `(9/10,0)` gives lower endpoint `E=log(10/9)`, and `(3/5,3/10)` gives interior `E=log(5/3)`; the interval width is `log 2`. At `z=9/20`, `(9/20,0)` attains the lower endpoint `E=log(20/9)` while `(9/20,9/20)` at `z=9/10` attains the upper endpoint for its own `z`; both are exact rational spectra.

**Proof.** For any `μ_max=m`, `m^T <= z` (since `sum μ_j^T >= m^T`) and `z <= d m^T` (since `μ_j <= m`), so `(z/d)^{1/T} <= m <= z^{1/T}`. Conversely for any `m` in this interval, `z-m^T in [0,(d-1)m^T]`, so `λ=((z-m^T)/(d-1))^{1/T} in [0,m]` and `(m,λ,...,λ)` has `sum μ^T=z`; `E=-log m` fills the interval continuously. For unbounded rank, fix any `μ in (0,z^{1/T}]`; choose `n >= (z-μ^T)/μ^T` (for `μ^T <= z`) and `λ=((z-μ^T)/n)^{1/T} <= μ`, giving a finite block with top eigenvalue `μ` and trace `z`; letting `μ -> z^{1/T}` gives the lower endpoint `E -> -(1/T)log z` (attained by rank one when allowed), while letting `μ` range down to arbitrarily small positive numbers (for `z` fixed) gives `E -> infinity`. All these blocks are PSD (diagonal nonnegative) reflection-positive centre-graded blocks with simple top eigenvalue in the vacuum sector; they are finite-rank model transfer operators, not asserted to be actual Wilson transfer matrices. `□`

**Remark 4.1.** For a *single* snapshot, `E_{e,0}` can be made arbitrarily large at fixed trace `Z_e(T)` by spreading the trace over many very small eigenvalues (rank `d` huge); it can be made as small as the lower bound by concentrating on one eigenvalue. The finite-rank interval (3.1) is equivalent to the width statement in (0.3); both endpoints are sharp. This closes the hope that `(X_T, r_k(T))` at one time can upper-bound sector gaps or decide flux-vacuum gap ordering without a dimension/multiplicity bound or a second time.

---

## 4. Exact witness: thermal/gap mismatch and genuine thermal switching

### 4.1 The operator (`COUNTEREXAMPLE`; reflection-positive centre-graded block class)

Let `K=Z_2^3` with bits `1=001`, `2=010`, `4=100`. Define a finite-dimensional centre-graded Hilbert space `H=⊕_{e=0}^7 H_e` with `d_0=1`, `d_1=1`, `d_2=2`, `d_e=1` for `e in {3,4,5,6,7}`, and `R=⊕_e R_e` with rational nonnegative blocks
\[
R_0=[1],\qquad R_1=\Bigl[\frac25\Bigr],\qquad
R_2=\begin{pmatrix}\frac14&0\\0&\frac14\end{pmatrix},\qquad
R_3=\cdots=R_7=\Bigl[\frac1{100}\Bigr].
\tag{4.1}
\]
Then:
- `R` is self-adjoint, positive semidefinite, spectrum `{1, 2/5, 1/4, 1/4, 1/100 (x5)} subset [0,1]`; eigenvalue `1` is simple and lies in `H_0`.
- `R` commutes with the diagonal centre twists `C_k = sum_e χ_e(k) Π_e`; it is a legitimate reflection-positive centre-graded block transfer operator (finite-dimensional model class; not an actual Wilson transfer matrix).
- There is **no spatial permutation symmetry** relating sectors `1` and `2`, since `d_1=1 != 2=d_2`; all ranks/orbits are fixed (generic anisotropic box, trivial symmetry group).

### 4.2 Exact sector traces and properties

With `W` denoting (4.1):
\[
Z_0(T)=1,\quad Z_1(T)=\Bigl(\frac25\Bigr)^T,\quad
Z_2(T)=2\Bigl(\frac14\Bigr)^T,\quad
Z_e(T)=\Bigl(\frac1{100}\Bigr)^T\ (e=3,\ldots,7).
\tag{4.2}
\]
At `T=1`: `Z(1)=1+2/5+1/2+5/100 = 39/20 = 1.95`, `p_0(1)=20/39 ≈ 0.51282`, `p_2(1)=10/39 ≈ 0.25641`, `p_1(1)=8/39 ≈ 0.20513`, `p_e(1)=1/195 ≈ 0.00513` (`e=3..7`).
- **Zero-flux strict dominance at all `T>=1`:** `Z_0(T)=1 > Z_e(T)` for every `e != 0` and every `T>=1` (maximum nonzero trace is `Z_2(1)=1/2`), so `p_0(T)>p_e(T)` for all `e!=0,T>=1`.
- **Positive twisted ratios at all `T>=1`:** `Z(T)` is strictly decreasing in `T` for `T>=1` (all nonzero eigenvalues `<1`), so `Z(T) <= Z(1)=1.95<2` and `p_0(T)=1/Z(T) > 1/2`. Hence for every `k!=0`,
  \[
  r_k(T)=1-2\sum_{e:\,k\cdot e=1}p_e(T)\ \ge\ 1-2(1-p_0(T))\ =\ 2p_0(T)-1\ >\ 0,
  \]
  with exact minimum at `T=1`: `r_k(1) >= 2(20/39)-1 = 1/39 > 0` (exact values in `spectral_checks.log`). Thus all seven twisted ratios are positive at every `T>=1`, matching the positivity required by reflection positivity.
- **Moment/log-convexity:** all sequences (4.2) are single exponentials `c_e μ_e^T` (with `c_2=2`), hence satisfy all Theorem 1/Hankel/absolute-monotonicity/log-convexity identities exactly, including the `T=0` anchors `Z_e(0)=d_e` when included.

### 4.3 Thermal switching and thermal/gap mismatch

Ground gaps:
\[
E_{1,0}=-\log\frac25=\log\frac52=0.9162907319\ldots,\qquad
E_{2,0}=-\log\frac14=\log4=1.3862943611\ldots,
\tag{4.3}
\]
so the gap ordering `E_{1,0}<E_{2,0}` is fixed, independent of `T`.

**Thermal (trace) dominance by sector:**
- `T=1`: `Z_2(1)=1/2 = 0.5 > Z_1(1)=2/5 = 0.4`, and `Z_2(1)` exceeds every other nonzero `Z_e(1)` (`<=0.01`). Thus sector `2` is the **unique dominant nonzero flux sector at `T=1`**, even though it has the **larger** ground gap. This is an exact thermal-vs-gap inversion (`p_2(1)>p_1(1)>0` while `E_{2,0}>E_{1,0}`).
- `T>=2`: `Z_1(T)>Z_2(T)` iff `(2/5)^T > 2(1/4)^T` iff `2(5/8)^T < 1`, which holds for all `T>=2` because `2(5/8)^2=50/64<1` and `(5/8)^T` decreases. Also `Z_1(T) >= (2/5)^T > (1/100)^T = Z_e(T)` for `e=3..7`. Thus sector `1` is the **unique dominant nonzero flux sector for every integer `T>=2`**.
- Therefore the unique thermally dominant nonzero flux sector **switches genuinely from sector `2` at `T=1` to sector `1` at `T>=2`** (a crossing between consecutive integer time slices `T=1` and `T=2`). This switching is not symmetry-protected: sectors `1` and `2` have different ranks and no symmetry relates them; it is driven by the rank/multiplicity vs. eigenvalue competition (`d_2=2, μ_2=1/4` versus `d_1=1, μ_1=2/5`).

### 4.4 Relation to the certificates and to symmetry-protected switching

- At `T=1`, finite-rank certificate (2.7) does **not** fire for `2` over `1`: `Z_2(1)=1/2` is not `> d_2 Z_1(1)=4/5`; dimension-free certificate (2.5) also fails (`1/2 < 2/5` is false); correctly no certificate of `E_2<E_1` is possible.
- At `T=2`, both certificates fire for the true order: `Z_1(2)=4/25=0.16 > d_1 Z_2(2)=1/8=0.125`; and dimension-free `Z_2(2)=1/8=0.125 < (Z_1(3)/Z_1(2))^2 = (2/5)^2=0.16`, certifying `E_1<E_2`.
- **Symmetry-protected vs genuine switching.** On any box with a residual spatial symmetry `G`, sectors in one `G`-orbit are isospectral (`Z_e(T)=Z_{e'}(T)` for all `T`), so any change of argmax inside an orbit is an exact tie for all `T` and carries no thermodynamic information; it is a relabelling of symmetry-related sectors. The witness (4.1) has `G={1}` on its two active sectors (`d_1 != d_2`), so its `T=1 -> T=2` argmax change is a genuine thermal crossing without symmetry. Consequently reflection positivity, centre grading, positive twists (twisted ratios), simple Perron eigenvalue, and zero-flux dominance do not imply "no thermal switching"; any no-switching theorem for actual Wilson must use additional gauge-dynamics input.

### 4.5 Convergence is not uniform over the class

For every integer `d>=1`, sector block `diag(1/2,...,1/2)` of rank `d` has `Z_e(T)=d 2^{-T}` and gap `E_{e,0}=log2`, while the lower bound (2.1) reads `L_T=log2 - (log d)/T`. At any fixed `T`, choosing `d > exp(T)` makes the lower-bound error `log d/T > 1`; choosing `d` arbitrarily large makes the single-snapshot interval width `log d/T` arbitrarily large. Hence Theorem 2 gives pointwise convergence at fixed finite-volume operator but **no uniform finite-`T` gap extraction over the reflection-positive class**, and the finite-rank width does not vanish uniformly along a trajectory where effective sector rank grows. This identifies the precise missing input for a actual-Wilson gap transfer: uniform control of sector spectral profiles/multiplicity (or multi-time twisted data at fixed physical box) in addition to positivity.

---

## 5. Reduction to inherited constants and reproducibility

### 5.1 Constants checked

`c = 1/8192 = 1.220703125e-4`;
`delta = e^c-1 = 1.220777633837710765...e-4`;
`L = log(1/delta) = 9.010852311502157...`;
`L+log2 = 9.703999492062...`; `L+log3 = 10.109464600170...`;
`r_min=(1-delta)/(1+delta)=0.9997558742755549...`;
`r_1c=(3+delta)/(3(1+delta))=0.99991862475851...`;
`r_23=(5+delta)/(5(1+delta))=0.99990234971022...`;
`r_13=1/(1+delta)=0.99987793713778...`;
`r_all=(7-delta)/(7(1+delta))=0.9998604995860314...`.
All match the inherited finite-volume finite-size threshold constants to the stated precision. Witness values are exact rationals: eigenvalues `1, 2/5, 1/4 (x2), 1/100 (x5)`, `Z(1)=39/20`, `p_0(1)=20/39`, `r_k(1)>0`, `min r_k(1) >= 1/39`.

### 5.2 Reproducible check script

`spectral_checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `itertools`, `random`), deterministic (seed `20261223`), reads no files. Sections:
- `S0`: inherited constants (`c, delta, L, L+log2, L+log3, r_min, r_1c, r_23, r_13, r_all`).
- `S1`: random exact rational sector spectra: absolute monotonicity, Hankel PSD, log-convexity, Walsh inversion, multi-time inequality (1.7), `T=0` anchors, `Z_e(2)<=Z_e(1)`.
- `S2`: finite-rank sandwich, trace-class two-sided bounds, dimension-free order certificate, finite-rank order certificate, sharp endpoints and full attainable interval, unbounded-gap family without rank cap.
- `S3`: witness `W`: dominance at `T=1` vs `T>=2`, gap order, zero-flux dominance and positive twists `T=1..12`, moment/Hankel checks, certificate behavior at `T=1/2`, slow two-level convergence, exact `T=1` table.
- `S4`: inherited orbit lower-bound constants `L+log g` for `g=1,2,3`.
- `S5`: finite-rank `T=1,2` moment sandwich.
Output ends with `PASS=... FAIL=0` and `ALL CHECKS PASSED` (see `spectral_checks.log`).

Run from the report directory:
```sh
python3 spectral_checks.py
```

### 5.3 Labels summary

- `PROVED` (finite-volume reflection-positive transfer algebra, including untruncated trace-class sectors): Theorem 1 moment/Hankel/absolute-monotonicity/log-convexity; Theorem 2 lower bound (2.1), ratio upper bound (2.2), finite-rank upper bound (2.3), monotone convergence at fixed operator, orbit-bound recovery (2.4); Corollary 3 certificates (2.5)-(2.7); Theorem 4 finite-rank attainable interval (3.1) and unbounded-rank attainable set `[ -(1/T)log z, infinity )`; nonuniformity family.
- `COUNTEREXAMPLE` (reflection-positive centre-graded block class, not actual dynamics): witness (4.1) showing thermal/gap inversion at `T=1`, genuine unique thermal switching from sector `2` to sector `1` across `T=1 -> 2`, zero-flux dominance and positive twists all `T>=1`; degenerate-rank family showing unbounded single-snapshot uncertainty.
- `OPEN`: actual 4D SU(2) Wilson principal-box values `z, r_k, E_{e,0}`, sector-resolved convergence `(P_sec)`, continuum limit, and uniform-in-cutoff spectral-profile/rank input. No actual-Wilson gap value, gap-order verdict, or continuum theorem is claimed.

---

## 6. What this changes and what remains

**Changes.**
1. It replaces single-snapshot reasoning about sector gaps by the exact finite-time window (0.2)/(0.3): the lower gap bound is measured trace data at any `T`, and the upper bound requires either a second time `T+1` (dimension-free) or a finite sector-rank cap `d_e`. Both bounds converge to `E_{e,0}` at fixed finite-volume operator.
2. It gives exact multi-time moment/Hankel constraints (1.3)-(1.8) that any actual-Wilson twisted-ratio table must satisfy across times; these are checkable model-independent necessary conditions.
3. It proves a sharp single-snapshot no-go: one time `(X_T, r_k(T))` cannot upper-bound gaps or decide flux-vacuum gap ordering without rank/multiplicity or a second time; the finite-rank uncertainty is exactly `log(d_e)/T` and can be arbitrarily large without a rank cap.
4. It constructs an exact rational reflection-positive positive-twist witness where thermal dominance at `T=1` is anti-correlated with the fixed gap ordering and genuinely switches to the lower-gap sector for all `T>=2` without symmetry, separating symmetry-protected ties from genuine thermal switching.

**Remaining `OPEN` for actual 4D SU(2) Wilson.**
- Actual values `z_N(s)`, `r_{k,N}(s)`, `Z_{e,N}(T)` at the principal box and their principal/continuum limit; `(P_sec)`.
- A cutoff-uniform bound on the sector spectral profile/rank (or uniform multi-time twisted-ratio data with controlled `T` scaling relative to the growing spatial volume) that would let (0.2)/(0.3) yield a continuum gap or gap ordering. In the untruncated finite-`N` Hilbert space, sector rank is infinite and the fixed-`T` interval does not close uniformly; positivity/reflection positivity/centre symmetry alone cannot supply this input (as the witness and rank family show).
- Whether actual Wilson dynamics forbids thermal switching/mismatch of the kind exhibited by (4.1); this requires dynamical (strong-coupling/transfer/spectral) input beyond the finite-volume positivity algebra.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
