# Tuned-box transfer ratios, effective multiplicity, and certified character truncation in exact Wilson testbeds

**Date:** 2026-12-23. **Scope and labels:** `PROVED` (exact finite-dimensional/finite-lattice algebra, elementary analysis, certified monotone series bounds), `NUMERICAL` (high-precision constants and interval tables), `OPEN` (actual 4D SU(2) Wilson target). No statement below proves or refutes actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, Smith `E`, a mass gap, or any Clay problem; those remain `OPEN`. The 0+1D and 2D Wilson-type models are exact solvable testbeds, not 4D results.

## 0. Verdict at a glance

1. **Actual 4D status (`OPEN`).** The exact one-box target `(B_tun)` is equivalent, up to fixed time rescaling and integer rounding, to the pinned trace bound `X_T(beta_N) <= 1/8192`. It remains `OPEN` for actual 4D SU(2) Wilson along the asymptotic-freedom tuning. The results here sharpen the quantitative criterion, supply certified truncation and exact solvable tuned-box evaluations, and expose two sharp obstructions to proposed proof strategies.

2. **Effective-multiplicity edge law and sharp two-sided bracket (`PROVED`).** For any positive normalized transfer spectrum with excited weights `b_j = r_j^T in (0,1]`, `theta = sum_j b_j`, `b_1 = max_j b_j`, define the **effective multiplicity** `M_eff := theta/b_1 = 1/p_max` (inverse maximum excited Gibbs weight), the **Renyi-2 effective multiplicity** `R_2 := theta^2 / sum_j b_j^2 = 1/sum_j p_j^2`, and the active rank `R = #{j: b_j>0}`. Then exactly
   \[
   X_T \le c \iff \theta\le\delta=e^c-1\iff d_{\rm edge}:=-T\log r_1 \ge a_*+\log M_{\rm eff},
   \qquad a_*=\log(1/\delta)=9.010852311502157306\ldots,
   \]
   and the sharp chain is
   \[
   1\le \sqrt{R_2}\le M_{\rm eff}\le R_2\le R .
   \]
   Consequently the true edge threshold `a_* + log M_eff` is bracketed by
   \[
   a_*+\tfrac12\log R_2\le a_*+\log M_{\rm eff}=d_{\rm edge}^{\rm crit}\le a_*+\log R_2 .
   \]
   Both endpoints are sharp (equal weights for the upper endpoint; one heavy state plus many vanishing states for the lower). At finite rank `R` the sharp lower endpoint is
   \[
   M_{\rm eff}\ge M_{\min}(R_2,R):=\frac{R}{1+\sqrt{(R-1)(R/R_2-1)}},
   \]
   attained by one weight `a_+` and `R-1` equal remaining weights. Thus, given only the edge exponent and the purity-effective rank `R_2`, the necessary threshold is `a_*+ (1/2) log R_2` and the sufficient threshold is `a_* + log R_2`, with neither improvable.

3. **Elementary Bessel ratio bounds and certified trace-tail majorant (`PROVED`).** With `I_nu` the modified Bessel function and `R_nu(x):=I_nu(x)/I_{nu-1}(x)`, for all real `x>0` and integers `nu>=1`:
   \[
   \frac{x}{2\nu+x} < R_\nu(x) < \frac{x}{2\nu}.
   \]
   The proof is self-contained from the positive power series and Jensen's inequality (Section 2). For `r_m(\beta)=I_{m+1}(\beta)/I_1(\beta)` this gives a quadratic lower bound on `-log r_m`, hence for every finite `M` a rigorous trace-tail majorant
   \[
   \sum_{m>M} p_m r_m(\beta)^T \le r_{M+1}^T\sum_{j\ge0}\bigl((M+2+j)\text{-weight}\bigr)\rho^j,
   \qquad \rho:=\Bigl(1+\frac{2(M+3)}{\beta}\Bigr)^{-T}<1,
   \]
   with `p_m=(m+1)^2` in the 0+1D model and `p_m=1` in the 2D lattice model. This brackets exact infinite sums using only a finite prefix and gives certified pass/fail intervals.

4. **Exact 0+1D single-plaquette Wilson convolution box (`PROVED` identities, `NUMERICAL` constants).** Let `Q_beta` be convolution on `L^2(SU(2),dg)` by the normalized single-plaquette Wilson density `q_beta = sum_{m>=0}(m+1)r_m(beta) chi_m`. Then `Q_beta` is a positive self-adjoint trace-class Markov operator with simple top eigenvalue `1` and eigenvalue `r_m(beta)` of multiplicity `(m+1)^2`. Its thermal trace is `X_T(beta)=log sum_{m>=0}(m+1)^2 r_m(beta)^T`. Along the tuned sequence `T=t beta`, `beta->infinity`, the dimensionless spectrum converges to `m(m+2)/2` with degeneracy `(m+1)^2`. The continuum-tuned threshold is
   \[
   \tau_B=6.931431159789\ldots,\qquad \frac{3\tau_B}{2}=10.397146739684\ldots=a_*+\log M_{\rm eff}(\tau_B),
   \quad M_{\rm eff}(\tau_B)=4.000000268248\ldots
   \]
   (the `m=2` term contributes `2.68248e-7`). At the naive edge threshold `tau=2a_*/3=6.007234874335...`, the edge criterion `d_edge=a_*` holds with equality yet `X/c=3.999270489` and `theta/delta=4.000002704`: the edge criterion fails by the exact factor `M_eff`. Finite-`beta` certified brackets (`M=12` tail majorant) confirm:
   - `tau=7`: `beta=20,50,100` give `X/c <= 0.69209, 0.81194, 0.85601` (all certified pass with margin, approaching the continuum limit 0.902);
   - `tau=2a_*/3`: `X/c >= 3.221, 3.693, 3.807` (certified fail while `d_edge>a_*`);
   - certified integer thresholds `T_c(20)=136`, `T_c(50)=344`, `T_c(100)=690`, i.e. `t_c=6.80, 6.88, 6.90 -> tau_B=6.9314...`.

5. **2D SU(2) Wilson finite-`N` tuned boxes and continuum calibration (`PROVED` finite-`N` identities, `NUMERICAL` intervals).** On a `2T x T` lattice torus with spatial length `L_x=2T`, the gauge-reduced transfer eigenvalues are `r_m(beta)^{L_x}` (multiplicity one), so `X_N = log sum_m r_m(beta)^{2T^2}` exactly, with normalized trace independent of the per-plaquette prefactor `e^{-beta}2I_1/beta`. Along `beta_N=4N^2/g^2`, `T_N=floor(Ns)`, `x=3g^2s^2/4`, the finite-`N` spectrum converges to `Z_2d(x)=sum_{m>=0}e^{-x m(m+2)/3}`. Certified brackets at fixed `x_eff=9.1875` (`N=2,4,6,8,10,12`, `M=12` tail majorant) show the error to `X_cont(x_eff)=1.0230511e-4` decreasing monotonically from `-2.58e-5` to `-8.13e-7`. Exact lattice threshold crossings `T_c(N)=ceil(N s_B)` satisfy certified fail/pass brackets for `N=4,6,8,10,12,16,20` (with `T_c=14,21,28,35,42,56,70`). In the continuum, the exact threshold is
   \[
   x_B=9.010852611921\ldots,\qquad x_B-a_*=3.004185\times10^{-7}=\log M_{\rm eff}(x_B),
   \]
   with `M_eff(x_B)=1.000000300419...`, `sqrt(R_2)=1.000000300418... <= M_eff <= R_2=1.000000600836...` (near-saturation of the new lower endpoint), and at `x=a_*` the edge criterion fails by `X(a_*)-c=3.6670e-11>0`.

6. **Fixed-degree truncation obstruction (`PROVED`).** For every fixed odd character degree `N=2k+1`, the truncated single-plaquette density satisfies
   \[
   q_N(\pi)=\sum_{m=0}^N (-1)^m(m+1)^2 r_m(\beta)\longrightarrow -(k+1)(2k+3)<0
   \quad(\beta\to\infty),
   \]
   so `q_N` is eventually negative and cannot define a positive intermediate law along weak coupling. Equivalently, for every fixed `N`, both the additive `L^2` error `eta_N(beta)^2=sum_{m>N}(m+1)^2 r_m(beta)^2` and the trace tail diverge as `beta->infinity` (since `r_m(beta)->1` for each fixed `m`). Degree must grow with `beta`: using the C06 positivity schedule `N_pos(beta)=alpha_* beta + [1/(2 asinh alpha_*)]log beta+O(1)`, `alpha_*=2.233423063746...`, along the asymptotic-freedom tuning `beta_N~c_1 log N` (`c_1=11/(3pi^2)`) the required degree grows like `alpha_* c_1 log N=0.829741 log N`. Numerically `q_22>0` at `beta=10` (min `8.9e-8`, C06 strict threshold `N_pos(10)=22`) while the same degree `q_22` has min `-1.456e-4<0` at `beta=20`; odd degrees `1,3,5,7` are negative at `pi` already for `beta=10,50`.

7. **Consumer statement for actual 4D Wilson (`OPEN`, no overclaim).** Along the actual tuned principal box the exact criterion is `s E_1 = tau m_phys >= a_* + log M_eff` with `M_eff` the inverse maximum excited Gibbs weight, bracketed by `R_2`. Neither `tau m_phys`, `M_eff`, nor `R_2` has a proved uniform weak-coupling bound for 4D SU(2); no actual 4D counterexample is known. The single-plaquette truncation obstruction shows any finite-degree uniform truncation theorem must be adaptive (degree growing at least linearly in `beta`/logarithmically in cutoff); the C06 additive Lemma T with exact norm `eta_N` remains the right finite-prefix error control. Actual 4D `B°`/`(B_tun)`, `(P)`, `E`, and the mass gap remain `OPEN`.

## 1. Effective multiplicity: proof of the sharp bracket

Let `b_j=r_j^T>0` with `sum_j b_j<infinity`, `theta=sum b_j`, `b_1=max b_j`. Set `p_j=b_j/theta`, `p_max=b_1/theta`. Then
`M_eff=1/p_max`, `R_2=1/sum p_j^2`, `R=#{j:p_j>0}`.

**Theorem 1.1 (`PROVED`).** (a) `B°` (`X_T<=c`) is equivalent to `d_edge=-T log r_1 >= a_*+log M_eff`, and `d_B:= -T log S_T = d_edge - log M_eff` where `S_T=theta`. (b) `1<=sqrt(R_2)<=M_eff<=R_2<=R`. (c) For finite rank `R`, `M_eff >= R/[1+sqrt((R-1)(R/R_2-1))]`, sharp. (d) Both thresholds `a_*+0.5 log R_2` (necessary) and `a_*+log R_2` (sufficient) are sharp and cannot be improved as functions of `(d_edge,R_2)` alone.

*Proof.* (a) `X_T=log(1+theta)` is monotone; `theta<=delta` iff `-log theta>=a_*`; `-log theta=-log b_1-log M_eff`. (b) `sum p_j^2 <= p_max sum p_j=p_max` gives `1/R_2<=1/M_eff`, i.e. `M_eff<=R_2`. Also `sum p_j^2 >= p_max^2` gives `R_2<=M_eff^2`, i.e. `sqrt(R_2)<=M_eff`. `R_2<=R` by Cauchy-Schwarz `sum p_j^2>=1/R`. (c) Fix `p_max=a`; the other `R-1` probabilities have sum `1-a`, so their squared sum is at least `(1-a)^2/(R-1)` with equality when equal. Hence `1/R_2 >= a^2+(1-a)^2/(R-1)`. Solving the equality quadratic `R a^2-2a+1-(R-1)/R_2=0` for the larger root gives `a_+= [1+sqrt((R-1)(R/R_2-1))]/R` and `M_eff=1/a>=1/a_+`, with equality at that distribution. (d) Equal weights give `M_eff=R_2` (upper sharp); the one-heavy-plus-tiny construction gives `M_eff->sqrt(R_2)` as `R->infinity` (lower sharp). ∎

The identity also gives the exact `R_2`-bracket for the critical edge exponent: `a_*+0.5 log R_2 <= d_edge^crit <= a_*+log R_2`. The bracket is strict unless weights are equal or the rank saturates; the 2D SU(2) continuum threshold nearly saturates the lower endpoint because one state dominates.

## 2. Bessel ratio bounds and certified trace-tail majorant

**Lemma 2.1 (`PROVED`).** For `x>0` and integer `nu>=1`, `x/(2nu+x) < I_nu(x)/I_{nu-1}(x) < x/(2nu)`.

*Proof.* Write `b_k=(x/2)^{2k}/(k!(k+nu-1)!)` and `B=sum_{k>=0}b_k`. From the positive series for `I_{nu-1}`, `I_nu=(x/2) sum_{k>=0} b_k/(k+nu)`, so `R_nu=(x/2) E[1/(k+nu)]` for the probability weights `b_k/B`. The ratio `b_{k+1}/b_k=(x/2)^2/((k+1)(k+nu))` gives
`E[(k+1)(k+nu)] = (x/2)^2(1-b_0/B) < (x/2)^2`.
Since `k^2 <= (k+1)(k+nu)` for `nu>=1`, `E[k]<=sqrt(E[k^2])<x/2`; convexity of `u -> 1/(u+nu)` gives `E[1/(k+nu)] >= 1/(E[k]+nu) > 1/(nu+x/2)`, proving the lower bound. Also `1/(k+nu)<=1/nu` gives `R_nu<=x/(2nu)`. ∎

**Corollary 2.2 (trace-tail majorant, `PROVED`).** `r_{m+1}/r_m = R_{m+2} >= 1/(1+2(m+2)/beta)`. Hence for any `M>=0`, `T>=1`, `m>=M+1`,
`r_m^T <= r_{M+1}^T rho^{m-M-1}` with `rho=(1+2(M+3)/beta)^{-T}<1`, and
\[
\sum_{m>M} p_m r_m^T \le r_{M+1}^T\sum_{j\ge0}p_{M+1+j}\rho^j ,
\]
which is a finite rational expression for `p_m=(m+1)^2` or `p_m=1`. This applies to `Q_beta` (0+1D) and to the 2D lattice transfer trace. It improves the C06 positivity majorant `r_{N+1+j}<=r_{N+1}q^j` with `q=beta/[2(N+2)]` (which requires `N` above `beta/2`): the quadratic lower bound is valid at every `M` and makes tail bounds tiny already at `M=8-12`.

**Corollary 2.3 (odd-degree positivity failure, `PROVED`).** Since `r_m(beta)=I_{m+1}/I_1 -> 1` for each fixed `m` as `beta->infinity` (standard Bessel asymptotic), `q_N(pi)->sum_{m=0}^N(-1)^m(m+1)^2`, which equals `-(k+1)(2k+3)` for odd `N=2k+1`. Thus `q_N(pi)<0` for all sufficiently large `beta`. Also `r_m->1` implies `eta_N(beta)^2=sum_{m>N}(m+1)^2r_m^2` diverges for fixed `N`. So no fixed character degree yields positivity or finite truncation error along weak coupling.

## 3. Exact 0+1D Wilson convolution tuned box

Let `chi_m` be normalized SU(2) characters and `r_m(beta)=I_{m+1}(beta)/I_1(beta)`. The normalized single-plaquette density is `q_beta=sum_{m>=0}(m+1)r_m(beta) chi_m` (`int q_beta dg=1`, `r_0=1`). Peter-Weyl gives `L^2(SU(2))=oplus_m V_m otimes V_m^*` with `dim=(m+1)^2`; convolution by the central function `q_beta` acts on the `m` block by scalar `(1/(m+1)) int q_beta chi_m dg = r_m(beta)`. Since `r_m>0` and decays superexponentially, `Q_beta` is positive self-adjoint trace-class Markov with spectrum `{r_m mult (m+1)^2}`. Therefore `Tr Q_beta^T = sum_{m>=0}(m+1)^2 r_m(beta)^T`, and this is an exact Wilson-type box with graded multiplicities, not the multiplicity-one 2D gauge-reduced circle trace.

For `T=t beta` and `beta->infinity`, `r_m(beta)=1-m(m+2)/(2beta)+O(beta^{-2})` for fixed `m`, giving `r_m^{t beta}->e^{-t m(m+2)/2}`. The limiting trace `Z_0(t)=sum_{m>=0}(m+1)^2 e^{-t m(m+2)/2}` has threshold `t_B` solving `log Z_0= c`; high-precision bisection gives `t_B=6.931431159789391...`, `M_eff(t_B)=4.000000268248...`, and `3t_B/2=a_*+log M_eff(t_B)` to 50 digits. At `t=2a_*/3=6.007234874335...`, `theta=delta*M_eff` with `M_eff=4.0000027`, hence `X/c=3.999270489` (exact edge exponent `=a_*`, B° fails by factor 4). Finite-`beta` certified brackets at `M=12` are in the table of Section 0; all satisfy `Xlo<=X<=Xup` with relative tail `<1e-100`.

## 4. 2D SU(2) Wilson lattice finite-N and continuum tuned box

The exact 2D lattice partition function on an `L_x x L_t` torus is `Z_{L_x,L_t}=e^{-beta L_xL_t} sum_{m>=0}(2I_{m+1}(beta)/beta)^{L_xL_t}`. Writing `a_0=e^{-beta}2I_1(beta)/beta` and `r_m=I_{m+1}/I_1` gives transfer eigenvalues `lambda_m=(a_0 r_m)^{L_x}`; normalized by `lambda_0=a_0^{L_x}`, `rho_m=r_m^{L_x}` (multiplicity one) and `X=log sum_m r_m^{L_x L_t}`. For `L_x=2T`, `L_t=T`, `X=log sum_m r_m^{2T^2}`. Along `beta_N=4N^2/g^2`, `T=floor(Ns)`, `x=3g^2s^2/4`, the exponent `-2T^2 log r_m -> x m(m+2)/3`, giving `Z_2d(x)=sum_{m>=0}e^{-x m(m+2)/3}`. Certified finite-`N` brackets (`M=12`) are listed in `checks.log`; at fixed `x_eff=9.1875` the finite-`N` error decays monotonically from `-2.58e-5` (`N=2`) to `-8.13e-7` (`N=12`); the exact integer threshold crossings `T_c(N)=ceil(N s_B)` are certified by fail/pass brackets for `N=4,6,8,10,12,16,20`. The continuum threshold `x_B=9.010852611921...` obeys `x_B-a_*=3.004185e-7=log M_eff(x_B)` with `M_eff=1.000000300419...` and `sqrt(R_2)=1.000000300418... <= M_eff <= R_2=1.000000600836...`; at `x=a_*`, `X-c=3.6670e-11>0`. This independently reproduces and places the earlier 2D SU(2) heat-kernel calibration inside the sharp `R_2` bracket.

## 5. Consequences, limitations, and consumer bridge

- **For the principal-box criterion:** the only exact scalar statement is `X_T<=c iff d_edge>=a_*+log M_eff`. The sharp `R_2` sandwich converts any two-sided control of `M_eff` (or of purity `Q=(1+S_{2T})/(1+S_T)^2`, since `R_2=S_T^2/S_{2T}`) into a two-sided threshold bracket. The 15-state counterexample of earlier work and the equal-multiplicity families show that `d_edge>=a_*` alone (or `a_*+epsilon` with fixed `epsilon`) is insufficient; the bracket quantifies exactly how much entropy information is needed.
- **For adaptive truncation:** fixed-degree truncation fails for odd degree (negative density at `theta=pi`) and for every fixed degree has divergent `L^2` error `eta_N` and trace tail. Adaptive degree `N(beta)` growing at least linearly in `beta` is necessary. The exact tail majorant of Corollary 2.2 is a reusable replacement for the geometric positivity majorant in trace certification; combining it with C06's certified `N_pos(10,50,100)=(22,112,224)` gives certified pass/fail boxes in both testbeds.
- **For actual 4D SU(2):** the tuned criterion is `tau m_phys >= a_*+log M_eff` at a physical box of time `tau`; the new bracket replaces unknown `M_eff` by the computable purity effective rank `R_2` only when `R_2` is bounded. No uniform weak-coupling bound on `tau m_phys`, `M_eff`, `R_2`, or the trace is proved here. Actual 4D `(B_tun)`, `(P)`, Smith `E`, and the mass gap are `OPEN`; the Clay problem is unsolved. The 0+1D and 2D lattice models are exact solvable Wilson-type testbeds and are not 4D proofs.

## 6. Reproducibility, credits, labels

**Inputs and credits:** internal prior corpus used as read-only starting points (constants `c,delta,a_*`; pinned box equivalence; C06 adaptive threshold constants `alpha_*=2.233423...`, `N_pos(10,50,100)=(22,112,224)`; multiplicity criterion and 2D SU(2) calibration). Standard Bessel ratio tools: D. E. Amos, "Computation of modified Bessel functions and their ratios", Math. Comp. 28 (1974), 239-242 (standard published bounds; no external code or files copied). External context (Clay unsolved; no external 4D weak-coupling input) follows the verified external survey; no external shortcut is used. No licensed third-party files were copied.

**Label ledger.** `PROVED`: Theorem 1.1 (identity, sandwich, finite-rank sharp endpoint, threshold bracket); Lemma 2.1 and Corollaries 2.2-2.3; 0+1D Markov/trace-class/spectrum identities and continuum threshold identities; 2D exact finite-`N` transfer eigenvalue identity; fixed-degree odd-`N` positivity obstruction. `NUMERICAL`/certified: all decimal thresholds, `x_B`, `tau_B`, finite-`beta` and finite-`N` interval tables, C06 threshold witness checks. `OPEN`: actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, `E`, mass gap, and any uniform weak-coupling bound on `tau m_phys`, `M_eff`, `R_2`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
