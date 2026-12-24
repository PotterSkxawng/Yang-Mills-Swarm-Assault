# Principal-box route `(ALIM-mod-C)+(SCH_p)`: exact Schatten-tightness equivalence, uniform analytic-kernel bound, and sharp obstruction

## Integrator card

- **Exact claims / labels:**
  1. Exact Schatten-block-trace identity and equivalence `(SCH_p) ⇔ (U)_ray` on the fixed coarse torus for exact block-spin Wilson coarse actions (`PROVED`, Theorem 1).
  2. Uniform analytic-kernel Schatten bound on a fixed finite coarse torus: `(ALIM-mod-C)` + uniform fixed-tube analyticity `⇒ sup_K ‖R_{K,e}‖_p ≤ C_p` for all `p>0`, with explicit `C_p` (`PROVED`, Theorem 2); consequence `(ALIM-mod-C)+(analytic tube) ⇒ (CTL)_s+(P)` along the floor-compatible ray, conditionally on injectivity of the limit operator (`PROVED`, Corollary 2.1).
  3. `(ALIM-mod-C)` with uniform `C^r` action convergence (every finite `r`, real-analytic limit, shrinking complex strip) does not imply `(SCH_p)`: explicit 2D U(1) and SU(2) positive gauge families with exact threshold `t_U=c` (`PROVED`/`COUNTEREXAMPLE` in the gauge-action class, Theorem 3).
  4. `(ALIM-mod-C)` alone gives pointwise ordered eigenvalue convergence along the ray; limits are finite whenever the limiting normalized operator is injective on the sector, while a finite-rank limit forces escape (`PROVED`, Theorem 4).
  5. Minimal missing lemma: for actual 4D SU(2) Wilson exact coarse actions, `(SCH_p)` is exactly ray-restricted uniform tightness `(U)_ray`, and the route still requires `(ALIM-mod-C)`; both are `OPEN` for actual 4D Wilson (`PROVED` equivalence + `OPEN` verdict, Theorem 5).
- **Scope:** exact finite-torus block-spin identities, exact analysis of positive transfer operators on a fixed compact coarse torus, and explicit 2D U(1)/SU(2) lattice-gauge testbeds. **No actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)` or Smith `E` theorem is claimed; all remain `OPEN`.**
- **Constants:** `c=1/8192`; U(1)-family threshold `t_U=1/4` with `M_K=2^{⌊K/4⌋}`, `a_K=2^{-K}`; SU(2)-family threshold `t_U=1/10` with `D_K=2^{⌊K/10⌋}`, `a_K=2^{-K}`; sharp positive-matrix threshold `p*=3/2`; analytic-kernel dimension `D=dim X` (`X=SU(2)^{3(2T_0)^3}` spatial-link configuration space).
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, no file reads; **40 PASS / 0 FAIL**).
- **One-line public summary:** On the fixed coarse torus the Schatten-`p` hypothesis for exact block-spin Wilson actions is exactly ray-restricted uniform trace tightness; a fixed-tube analyticity bound proves it, while uniform `C^r` action convergence alone is insufficient.
- **Opening exploited:** all-`L` exact straight-path block-spin equivariance and block-spin Schatten exponent rescaling; exact finite-`N` trace dictionary; repaired Schatten-to-trace tail lemma; sharp Poisson-character UV-tail counterexamples; principal-box tightness / integer-moment / finite-sampling theory.
- **Ledger item moved:** principal-box leading route `(ALIM-mod-C)+(SCH_p)` - Schatten/analytic bounds on the fixed coarse torus; sharpened to the exact equivalence `(SCH_p) ⇔ (U)_ray`, proved the analytic-kernel sufficiency theorem, proved failure from `(ALIM-mod-C)` alone in the gauge class, and isolated the minimal missing actual-Wilson inputs (`(ALIM-mod-C)` and `(U)_ray`, with injectivity or infinitely many limit atoms for `(P)`).

---

## 0. Verdict at a glance

1. **Exact identification of `(SCH_p)` (`PROVED`, Theorem 1).** Fix `N_0≥1`, integer `L≥2`, `N_K=L^K N_0`, and a floor-compatible box scale `s` with `N_0 s∈Z` (so `T_{N_K}=L^K T_{N_0}`). Let `A_K=A_K^{(N_0)}=B_L^K A_{W,\beta_{N_K}}` be the exact straight-path block-spin coarse actions on the fixed coarse torus with `N_0` sites per unit length, and let `R_{K,e}=Π_e T_{A_K}Π_e/λ_1(A_K)` be the normalized sector transfer operators. Then the coarse excited eigenvalues satisfy
   \[
   r^{\rm coarse}_{K,e,j}=(r^{\rm fine}_{N_K,e,j})^{L^K}=e^{-E_{e,j}^{(N_K,s)}/N_0},
   \]
   and for every `p>0`
   \[
   \|R_{K,e}\|_p^p=\delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0),\qquad
   L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}.
   \tag{0.1}
   \]
   Consequently
   \[
   (SCH_p)\ \bigl[\forall p>0\ \sup_K\|R_{K,e}\|_p<\infty\bigr]
   \iff
   (U)_{\rm ray}\ \bigl[\forall t>0\ \sup_K L_{e,N_K}^{(s)}(t)<\infty\bigr].
   \tag{0.2}
   \]
   Thus `(SCH_p)` on the fixed coarse torus is **not** an independent analytic estimate: it is exactly the ray-restricted uniform UV-tightness condition on the fine Wilson traces.

2. **Uniform analytic-kernel Schatten bound (`PROVED`, Theorem 2).** On a fixed finite coarse lattice torus, if `(ALIM-mod-C)` holds with constants `c_K` and the actions `A_K-c_K` are holomorphic and uniformly bounded on a **fixed** complex tube of radius `ρ>0` around the compact real link-configuration space `X`, then the transfer kernels are uniformly holomorphic on a fixed tube, Taylor finite-rank approximation gives an explicit stretch-exponential singular-value tail, and
   \[
   \sup_K\|T_{A_K}\|_p\le C_p<\infty\quad(\forall p>0),
   \]
   hence `sup_K ‖R_{K,e}‖_p≤C'_p<∞` uniformly in `K` and sector `e`. Together with the repaired Schatten tail lemma and `(ALIM-mod-C)` this proves `(CTL)_s` along the block ray, with `(P)` on the ray if the limiting normalized operator is injective on each sector.

3. **Sharp obstruction to `(ALIM-mod-C)` alone (`COUNTEREXAMPLE`, Theorem 3).** In the gauge-action class on a fixed torus, `(ALIM-mod-C)` with uniform `C^r` convergence of actions for every preassigned finite `r` (and a real-analytic limit action) does **not** imply `(SCH_p)`. For the 2D U(1) Poisson+cosine family `q=1/2`, `a_K=2^{-K}`, `M_K=2^{⌊K/4⌋}`, actions converge uniformly in `C^2`, the limit is analytic, yet with exact rational bounds
   \[
   D_K(1/8)\ge \tfrac16(1-K/M_K)\,2^{K/8}\to\infty,\quad
   D_K(1/4)\le 2\ \text{and}\ \ge \tfrac13(1-K/M_K),\quad
   D_K(1/2)\le 2\cdot2^{-K/4}\to0,
   \]
   so the exact threshold is `t_U=1/4`: `sup_K‖R_K‖_p<∞` iff `p≥1/4`. The 2D SU(2) rational Poisson-character family has the same phenomenon with `c=1/10`, and the analyticity strip shrinks to zero (`ρ_K=(K log 2)/M_K→0`) even though the limit action is analytic on `|Im θ|<log 2`. A canonical positive-matrix family (`p*=3/2`) shows the same threshold logic abstractly.

4. **Structural consequence and minimal missing lemma (`PROVED` + `OPEN`, Theorems 4-5).** `(ALIM-mod-C)` alone implies uniform kernel convergence and pointwise ordered eigenvalue convergence along the ray; finite limits hold exactly when the normalized limit operator is injective on every sector. For actual 4D SU(2) Wilson coarse actions, uniform fixed-tube analyticity (F3) is a sufficient condition for `(SCH_p)`, but the minimal tail-side missing lemma is precisely `(U)_ray` (equivalent to `(SCH_p)`), and the action side still requires `(ALIM-mod-C)`. Both are `OPEN`. Full `(CTL)_s` additionally needs cross-ray/full-sequence control (uniform analyticity on the full sequence or convergence on a Blaschke-divergent/arithmetic-progression time set), not just one ray.

---

## 1. Setting and inherited exact facts

We use the principal-box dictionary of the campaign (`QUOTE`/`PROVED`; all finite-`N` identities hold for every `β_N>0`). Fix a physical box scale `s>0`, lattice spacing `1/N`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, spatial torus side `2T_N`, normalized positive trace-class Wilson transfer operator `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T‖` on gauge-invariant spatial wavefunctions, centre decomposition `e∈Z_2^3`, and `H_{N,s}=-N log R_{N,s}` with ordered excited levels `E_{e,j}^{(N,s)}` (`j≥j_e`, `j_0=1`, `j_e=0` for `e≠0`). Set
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0).
\]
`(CTL)_s` asserts `L_{e,N}^{(s)}(t)→L_{e,\infty}^{(s)}(t)<∞` for every sector `e` and `t>0`. `(P)_ord` asserts ordered convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for every `e,j`; `(P)_strong=(CTL)_s∧(P)_ord`. Uniform exponential tightness `(U)` is `∀t>0 sup_N L_{e,N}^{(s)}(t)<∞`; along a ray `{N_K}` define `(U)_ray` by `sup_K L_{e,N_K}^{(s)}(t)<∞`.

**Exact straight-path block-spin identity (quoted; all `L≥2`).** Let `B_L` be the exact straight-path block-spin map on positive gauge-invariant actions with trace-class transfer operators. For `L≥2`, `N` divisible by `L`, all sectors `e` and all `t>0`,
\[
E_{e,j}^{(N/L,s)}(B_L A)=E_{e,j}^{(N,s)}(A),\qquad
L_{e,N/L}^{(s)}(t;B_L A)=L_{e,N}^{(s)}(t;A),\qquad
r^{\rm coarse}_{e,j}=(r^{\rm fine}_{e,j})^{L}
\tag{1.1}
\]
for normalized transfer eigenvalues; the spatial centre label is preserved for aligned-plane twists even for odd `L` (straight-path map). Composition gives `B_MB_L=B_{L\circ M}`.

**Exact coarse actions on the fixed coarse torus.** Fix `N_0≥1` and require `N_0 s∈Z` (equivalently `T_{L^K N_0}=L^K T_{N_0}` for all `K≥1`; for general `s` the block-spin box carries fixed ratio `s_0=T_{N_0}/N_0` and floor corrections are the separate floor-correction lane). Define
\[
A_K:=A_K^{(N_0)}=B_L^K A_{W,\beta_{N_K}},\qquad N_K=L^K N_0,\ K\ge1,
\]
as actions on the fixed coarse torus (lattice spacing `1/N_0`, spatial side `2T_0`, `T_0=N_0 s`). Note `A_K` is defined up to an additive constant; all normalized spectra/operators are unchanged by constants.

**The `(ALIM-mod-C)` and `(SCH_p)` hypotheses.**
- `(ALIM-mod-C)_{s,L,N_0}`: there exist a continuous finite-range gauge-invariant positive action `A_∞` on the fixed coarse lattice, constants `c_K∈R`, and `ε_K↓0`, such that `A_K-A_∞-c_K→0` uniformly on every compact local link cylinder (including twisted spatial boundary conditions) with range uniformly bounded in `K`; equivalently all local plaquette/loop action differences vanish in `L^∞` on the fixed coarse torus.
- `(SCH_p)`: for every `p>0` there is `C_p<∞` with `sup_K‖R_{K,e}‖_p≤C_p` for every sector `e`, where `‖R‖_p^p=Tr((R^*R)^{p/2})` (for the positive self-adjoint transfer operators here, `‖R_{K,e}‖_p^p=Σ_j r_{K,e,j}^p` including the vacuum).

**Inherited finite-`N` consequences used below.** `(CTL)_s⇔(U)+(V)⇔(U)+(I)` with `(I)` convergence at all positive integers; Theorem AP: `(U)` plus convergence at all multiples of a fixed `s_0>0` implies full `(CTL)_s`; dense-time convergence implies full `(CTL)_s`; convergence along all geometric rays does not imply full `(CTL)_s` (prime/non-ray obstruction). No actual 4D Wilson limit is assumed.

---

## 2. Main results

### Theorem 1 (Exact Schatten-block-trace identity; `PROVED`)

Assume `N_0 s∈Z`, `L≥2`, `N_K=L^K N_0`. With `A_K=A_K^{(N_0)}` the exact block-spin coarse actions and `R_{K,e}=Π_e T_{A_K}Π_e/λ_1(A_K)`:
1. For every `e`, `j≥j_e` (with `j_0=1` for the neutral excited tower and `j_e=0` for `e≠0`; the neutral vacuum is separate), `r^{\rm coarse}_{K,e,j}=(r^{\rm fine}_{N_K,e,j})^{L^K}=e^{-E_{e,j}^{(N_K,s)}/N_0}`.
2. For every `p>0` and every sector `e`,
   \[
   \boxed{\ \|R_{K,e}\|_p^p=\delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0)\ }
   \tag{2.1}
   \]
   (with `δ_{e,0}=1` the vacuum eigenvalue `1` in the neutral sector and `0` otherwise; on the excited subspace `R_{K,e}` has eigenvalues `e^{-E/N_0}`).
3. Consequently,
   \[
   \boxed{\ (SCH_p)\ \Longleftrightarrow\ (U)_{\rm ray}\ }
   \tag{2.2}
   \]
   where `(SCH_p)` is `∀p>0 ∃C_p: sup_K‖R_{K,e}‖_p≤C_p`, and `(U)_ray` is `∀t>0 ∀e: sup_K L_{e,N_K}^{(s)}(t)<∞`. Quantitatively, `sup_K L_{e,N_K}^{(s)}(t)<∞` for `t>0` iff `sup_K ‖R_{K,e}‖_{N_0 t}<∞`.
4. If `(SCH_p)` fails, it fails at the exact time `t=p/N_0` for some `p>0`; conversely any divergence of ray traces at time `t>0` is divergence of the coarse Schatten norm at exponent `p=N_0 t`.

*Scope note.* If `N_0s∉Z`, the same proof applies on the block-spin torus with fixed ratio `s_0=T_{N_0}/N_0` (using `T_{L^K T_0}`); the comparison with the floor box `T_{N_K}=⌊L^KN_0s⌋` is the separate floor-correction problem.

### Theorem 2 (Uniform analytic-kernel Schatten bound; `PROVED`)

Let `X=G^{m}` be the compact real-analytic manifold of spatial link variables on the fixed coarse torus (`G=SU(2)`, `m=3(2T_0)^3` spatial links, `dim X=D=3m=9(2T_0)^3`). Let `U_ρ` be a fixed complex tube of radius `ρ>0` around `X` in the complexification (matrix entries near `SU(2)⊂SL(2,C)`). Suppose `A_K-c_K` and `A_∞` extend holomorphically to the tube around the full coarse link configuration space (including temporal links) and
\[
\sup_{K\ge1}\ \sup_{z\in U_\rho} \bigl|\operatorname{Re}\,(A_K-c_K)(z)\bigr|\le M<\infty .
\tag{2.3}
\]
Then the temporal transfer kernels
\[
K_K(U,U'):=\int_{G^{m_t}} dV\,\exp\bigl(-A_K(U,V,U')\bigr)
\]
extend holomorphically to `U_ρ×U_ρ` with a uniform bound `|K_K|≤e^{M}\operatorname{Vol}(G^{m_t})`, and there exist constants `C_p<∞` (depending only on `G,m,ρ,M,p`) such that
\[
\boxed{\ \sup_K\|T_{A_K}\|_p\le C_p\quad\text{and}\quad \sup_K\|R_{K,e}\|_p\le C'_p<∞\qquad(\forall p>0)\ }.
\tag{2.4}
\]
Explicitly, with `D=dim X` for the spatial configuration space and a finite product chart covering, the Taylor finite-rank approximation gives for every integer `m≥1` a rank-`r_m` kernel approximation with uniform error
\[
r_m\le C_X\binom{m+2D}{2D}\le C_X'(m+1)^{2D},\qquad
\varepsilon_m\le M_X(m+1)^{2D}2^{-m},
\tag{2.5}
\]
so singular values satisfy `s_{j}(T_{A_K})≤ε_{m-1}` for `j>r_{m-1}` and
\[
\|T_{A_K}\|_p^p=\sum_j s_j(T_{A_K})^p
\le 1+\sum_{m\ge1} r_m\,\varepsilon_{m-1}^p<\infty
\tag{2.6}
\]
uniformly in `K`. The explicit constant is `C_p=1+\sum_{m\ge1} C_X'(m+1)^{2D}\,[M_X(m+1)^{2D}2^{-(m-1)}]^p`, finite for every `p>0` because `2^{-pm}` beats every polynomial.

### Corollary 2.1 (`(ALIM-mod-C)` + uniform analytic tube ⇒ ray `(CTL)_s`; `PROVED`)

Assume `(ALIM-mod-C)_{s,L,N_0}` and the uniform fixed-tube analyticity (2.3), with `N_0s∈Z`. Then `(SCH_p)` holds along `{N_K}`, and for every sector `e` and every `t>0`,
\[
L_{e,N_K}^{(s)}(t)=L_{e,N_0}^{(s)}(t;A_K)\longrightarrow L_{e,\infty}^{(s)}(t):=\operatorname{Tr}_{e,\rm exc}R_{\infty,e}^{\,tN_0}<∞ .
\]
Hence `(CTL)_s` holds along `{N_K}` and equals `(RG-LIM)_{s,L,N_0}`. If additionally the limiting normalized operator `R_{\infty,e}` is injective on each sector `e` (F4), then every sector limit has infinitely many atoms and `(P)` holds along the ray. More generally it suffices that `R_{\infty,e}` have infinitely many positive eigenvalues in every sector; if `R_{\infty,e}` has only finitely many positive eigenvalues, escape occurs beyond that index and `(P)` fails.

*Proof.* Theorem 4 below gives pointwise ordered eigenvalue convergence `r^{\rm coarse}_{K,e,j}→r_{\infty,e,j}` from `(ALIM-mod-C)`; Theorem 2 gives `sup_KΣ_j r_{K,e,j}^p=sup_K‖R_{K,e}‖_p^p≤C_p` for every `p>0`. Fix `t>0`; choose `p<tN_0` and apply the Schatten tail lemma (Lemma S): for each `J`,
\[
\sum_{j>J}r_{K,e,j}^{tN_0}\le C_p\Bigl(\frac{C_p}{J}\Bigr)^{(tN_0-p)/p}\to0
\]
uniformly in `K`, while the first `J` terms converge termwise. Hence `Tr_{exc}R_{K,e}^{tN_0}→Tr_{exc}R_{\infty,e}^{tN_0}<∞`, which is `L_{e,N_K}^{(s)}(t)→L_{e,\infty}^{(s)}(t)`. Injectivity of `R_{∞,e}` means `r_{∞,e,j}>0` for all `j`, hence infinitely many finite atoms `E_{∞,j}=-N_0 log r_{∞,j}<∞`; ordered convergence then gives no escape and `(P)`. ∎

### Theorem 3 (Sharp obstruction: `(ALIM-mod-C)` with uniform `C^r` convergence does not imply `(SCH_p)`; `PROVED`/`COUNTEREXAMPLE` in gauge-action class)

There exist positive, even, real-analytic gauge-invariant single-plaquette actions on a fixed torus (2D U(1) and 2D SU(2) lattice gauge, one spatial link) satisfying:
1. `(ALIM-mod-C)` with uniform convergence of actions in `C^r` for every preassigned finite `r` (choosing `c<1/(r+1)` in the construction), and `A_∞` real-analytic; yet
2. `(SCH_p)` fails for every `p<c` and holds for every `p≥c`: the exact Schatten threshold is `t_U=c>0`.

Explicit certified instance (2D U(1); `q=1/2`, `a_K=2^{-K}`, `M_K=2^{⌊K/4⌋}`, `c=1/4`):
\[
f_\infty(\theta)=\frac{1-q^2}{1-2q\cos\theta+q^2}=1+2\sum_{m\ge1}q^m\cos(m\theta)>0,\quad
f_K=f_\infty+2a_K\sum_{m=1}^{M_K}\cos(m\theta),\quad
A_K=-\log\frac{f_K}{\|f_K\|_\infty}.
\]
The one-link spatial-circle U(1) transfer operator is convolution by `f_K`, so its normalized eigenvalues are
\[
\operatorname{spec}(R_K)=\{1\}\cup\{q^m+a_K:1\le m\le M_K,\ \mathrm{mult}\ 2\}
\cup\{q^m:m>M_K,\ \mathrm{mult}\ 2\}.
\]
Then:
- `f_K>0` because `‖f_K-f_\infty‖_∞≤2a_KM_K` and `min f_\infty=(1-q)/(1+q)=1/3`; for `K≥4`, `2a_KM_K≤2^{-3K/4+1}<1/3`.
- `A_K→A_∞` uniformly in `C^2`: `‖f_K''-f_∞''‖_∞≤2a_KΣ_{m≤M_K}m^2≤2a_KM_K^3=2·2^{-K/4}→0`; the `C^3` bound `2a_KM_K^4=2` is constant (so `C^3` fails in general, matching `c(r+1)<1`).
- For `D_K(t):=L_K(t)-L_∞(t)=2Σ_{m=1}^{M_K}[(q^m+a_K)^t-q^{mt}]`:
  * `0<t<c=1/4`: for `m≥K`, `q^m≤a_K` and `(1+x)^t-x^t≥2^t-1` on `x∈[0,1]`; since `(13/12)^8<2`, `2^{1/8}-1>1/12`, so
    \[
    D_K(1/8)\ge 2(M_K-K)\cdot\tfrac1{12}\cdot a_K^{1/8}
    =\tfrac16(1-K/M_K)2^{K/8}\to\infty .
    \]
  * `t=c=1/4`: subadditivity `(x+y)^t≤x^t+y^t` gives `D_K(1/4)≤2Σ_{m=1}^{M_K}a_K^{1/4}=2M_Ka_K^{1/4}=2`; and `(7/6)^4<2` gives `2^{1/4}-1>1/6`, so
    \[
    D_K(1/4)\ge 2(M_K-K)\cdot\tfrac16\cdot a_K^{1/4}
    =\tfrac13(1-K/M_K)\to\tfrac13 .
    \]
  * `t=1/2`: `D_K(1/2)≤2M_Ka_K^{1/2}=2·2^{-K/4}→0`.
  Hence `sup_KD_K(t)<∞` iff `t≥1/4`; by Theorem 1 (`N_0=1`, one-link coarse torus) `sup_K‖R_K‖_p<∞` iff `p≥1/4`.

The 2D SU(2) rational Poisson-character analogue (`q=1/2`, `D_K=2^{⌊K/10⌋}`, `a_K=2^{-K}`, `c=1/10`) has normalized spectrum
\[
\{1\}\cup\{q^{d-1}/d+a_K:2\le d\le D_K\}\cup\{q^{d-1}/d:d>D_K\},
\]
finite positive lower bound `f_K≥1/3-(3/4)a_KΣ_{d=2}^{D_K}d^2>1/4`, and
\[
D_K(1/20)\ge\tfrac{1}{15}(1-K/D_K)2^{K/20}\to\infty,\quad
D_K(1/10)\le 2,\quad D_K(1/5)\le 2·2^{-K/10}\to0,
\]
so `t_U=1/10`. In both families the analyticity strip of `f_K` shrinks: for U(1), the coefficient bound `a_Ke^{ρM_K}` grows for any fixed `ρ>0` (at `ρ=log2/2`, `2^{M_K/2}2^{-K}→∞`), so the strip radius `ρ_K≈(K log2)/M_K→0` while `f_∞` is analytic on `|Im θ|<log2`.

### Theorem 4 (`(ALIM-mod-C)` ⇒ pointwise ordered spectral convergence; `PROVED`)

Assume `(ALIM-mod-C)_{s,L,N_0}` and `N_0s∈Z`, with `(ALIM-mod-C)` including the twisted spatial boundary conditions and uniform range. Then the normalized transfer kernels of `A_K` converge uniformly on the compact spatial configuration space, hence in Hilbert-Schmidt norm, and the sector operators satisfy
\[
\|R_{K,e}-R_{\infty,e}\|_2\to0,\qquad
\sum_j(r^{\rm coarse}_{K,e,j}-r_{\infty,e,j})^2\le\|R_{K,e}-R_{\infty,e}\|_2^2\to0 .
\]
Thus `r^{\rm coarse}_{K,e,j}→r_{\infty,e,j}` for every fixed `j`, and along `{N_K}`
\[
E_{e,j}^{(N_K,s)}=-N_0\log r^{\rm coarse}_{K,e,j}\longrightarrow E_{e,j}^{(\infty,s)}:=-N_0\log r_{\infty,e,j}\in[0,\infty]
\]
in the extended-real sense. The convergence is finite for every `e,j` (i.e. ray `(P)_ord` holds) exactly when `r_{\infty,e,j}>0` for every finite `j`; this holds in particular if `R_{\infty,e}` is injective on every sector `e` (F4). If `R_{\infty,e}` has only finitely many positive eigenvalues, then `r_{\infty,e,j}=0` for all sufficiently large `j` and those levels escape to `+\infty`.

### Theorem 5 (Minimal missing lemma and closure verdict for actual 4D SU(2) Wilson; `PROVED` reductions + `OPEN` verdict)

For the exact 4D SU(2) Wilson coarse actions `A_K=B_L^KA_{W,\beta_{L^KN_0}}` on the fixed coarse torus (floor-compatible `N_0s∈Z`), consider:
- **(F1)** `(ALIM-mod-C)` for `A_K`;
- **(F2)** ray-uniform tightness `(U)_ray`: `∀t>0 sup_K L_{e,N_K}^{(s)}(t)<∞`;
- **(F3)** uniform fixed-tube analyticity (2.3) of `A_K-c_K`;
- **(F4)** injectivity of the limiting normalized operators `R_{\infty,e}` on every sector (sufficient for infinitely many limit atoms; weaker sufficient condition: infinitely many positive eigenvalues of every `R_{\infty,e}`).

The following implications are `PROVED`:
\[
\text{(F3)}\Rightarrow\text{(F2)}\iff\text{(SCH_p)},\qquad
\text{(F1)}+\text{(F2)}+\text{(F4)}\Rightarrow\text{ray }\bigl((CTL)_s+(P)\bigr),
\]
\[
\text{(F1)}\Rightarrow\text{ray pointwise ordered spectral convergence; finite for all }j\text{ if (F4), and escape if only finitely many positive eigenvalues.}
\]
None of (F1), (F2)/(SCH_p), (F3), (F4) is proved for actual 4D SU(2) Wilson; they are `OPEN`. Theorem 3 shows `(F1)` alone-even with uniform `C^r` action convergence for every finite `r` and an analytic limit-cannot imply `(F2)/(SCH_p)`. The minimal tail-side missing lemma is therefore **(F2) itself** (equivalently `(SCH_p)`), not a finite-order action estimate; uniform fixed-tube analyticity (F3) is a natural sufficient hypothesis whose verification for exact Wilson coarse actions is open. Full-sequence `(CTL)_s` (all `N`, not just one ray) needs in addition cross-ray uniformity/full-sequence analyticity or a Blaschke-divergent time set via Theorem AP, and remains `OPEN`.

---

## 3. Proofs and quantitative details

### 3.1 Proof of Theorem 1

Fix `K,N_0,L,N_K=L^KN_0`. Exact blocking gives coarse normalized transfer operator satisfying `T_{A_K}` on the coarse spatial torus `(2T_0)^3` with time extent `T_0` having the same non-vacuum spectrum as the `L^K`-th power of the fine Wilson transfer step on the fine torus (`L^KT_0` time, `2L^KT_0` spatial sites, lattice spacing `1/(L^KN_0)`). More precisely the normalized eigenvalues obey `r^{\rm coarse}_{e,j}=(r^{\rm fine}_{N_K,e,j})^{L^K}` (exact straight-path block-spin equivariance and exponent rescaling; §1). Since `H_{N_K,s}=-N_K log R_{N_K,s}` and `H_{N_0,s}^{\rm coarse}=-N_0 log R^{\rm coarse}`, identical physical energies give
\[
r^{\rm coarse}_{e,j}=\exp(-E_{e,j}/N_0)
=\exp(-E_{e,j}^{(\rm fine)}/N_0)
=(e^{-E_{e,j}^{(\rm fine)}/N_K})^{L^K}=(r^{\rm fine}_{e,j})^{L^K}.
\]
For the neutral sector the top eigenvalue is `1`; excluding it, and for each nonzero sector with vacuum absent, the `p`-th power sum is
\[
\|R_{K,e}\|_p^p=\delta_{e,0}+\sum_{j\ge j_e}e^{-pE_{e,j}^{(N_K,s)}/N_0}
=\delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0),
\]
using `L_{e,N}^{(s)}(t)=Σ_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}`. This proves (2.1). The map `p↦t=p/N_0` is a bijection `(0,∞)→(0,∞)`; hence `∀p>0 sup_K‖R_{K,e}‖_p<∞` is equivalent to `∀t>0 sup_K L_{e,N_K}^{(s)}(t)<∞`. ∎

**Exact check.** `checks.py` §S1 verifies (i) the exact Q8 character spectrum (`Λ=(16,10,2,0,3)`) block identity `Σ(r^L)^p=Σr^{Lp}` for `S=1..3,L=2..4,p=1..3`; (ii) a rational U(1) convolution spectrum with the same identity; (iii) the Fraction identity `‖R_coarse‖_p^p=L_fine(p/N_0)` for `N_0=1..3,L=2..3,K=1..3` and dyadic `p` where exponents are integers; and (iv) the monotone geometric-spectrum sanity check.

### 3.2 Proof of Theorem 2 (analytic kernel ⇒ uniform Schatten bounds)

**Step 1 (holomorphic transfer kernel).** For each `K`, the transfer kernel in temporal gauge is `K_K(U,U')=∫_{G^{m_t}}dV exp(-A_K(U,V,U'))`. Under (2.3), `A_K` is holomorphic on `U_ρ` in all coarse link variables; for fixed complex `(U,U')∈U_ρ×U_ρ`, the integrand is holomorphic in `V` and continuous in `(U,U',V)` with uniform bound `e^{M}`. Dominated convergence over the compact integration domain gives holomorphicity of `K_K` in `(U,U')` and `|K_K(U,U')|≤e^M Vol(G^{m_t})=:M_0`.

**Step 2 (Taylor finite-rank approximation).** Cover `X` by finitely many real-analytic coordinate charts `ψ_j: B_j(2ρ)⊂C^D→X_C` (after shrinking `ρ` and embedding `X` in a fixed complexification), with a fixed smooth partition of unity `{χ_j}` subordinate to the real charts. Shifting charts, each `h_{jk}:=K_K∘(ψ_j×ψ_k)` is holomorphic on the product polydisc `D(2ρ)^{2D}` and bounded by `M_0`. Its total-degree-`m` Taylor polynomial `P_{jk,m}` at the chart center satisfies on `D(ρ)^{2D}` by Cauchy's estimate
\[
|h_{jk}-P_{jk,m}|
\le M_0\sum_{|\nu|=m+1}\Bigl(\frac{\rho}{2\rho}\Bigr)^{|\nu|}
\le M_0\sum_{\ell=m+1}^\infty\binom{\ell+2D-1}{2D-1}2^{-\ell}
\le M_X(m+1)^{2D}2^{-m}.
\]
Set `\widetilde K_m(x,y):=Σ_{j,k}χ_j(x)χ_k(y)P_{jk,m}(ψ_j^{-1}(x),ψ_k^{-1}(y))`. Each monomial in local `x`-coordinates times a monomial in `y`-coordinates separates, so `\widetilde K_m` has rank at most
\[
r_m\le \binom{m+2D}{2D}\,R^2\le C_X'(m+1)^{2D}
\]
(where `R` is the number of charts). And `|K_K-\widetilde K_m|≤Σ_{j,k}χ_jχ_k|h_{jk}-P_{jk,m}|≤M_X(m+1)^{2D}2^{-m}=:ε_m` uniformly on `X×X`, so the integral operator `\widetilde T_m` of kernel `\widetilde K_m` satisfies `‖T_{A_K}-\widetilde T_m‖≤ε_m` in operator norm. Therefore by the Eckart-Young/Mirsky singular-value inequality, the ordered singular values `s_j(T_{A_K})` obey `s_{r_m+1}(T_{A_K})≤ε_m`.

**Step 3 (`p`-summability).** Splitting the sum into blocks `r_{m-1}<j≤r_m` and using `s_j≤s_{r_{m-1}+1}≤ε_{m-1}`,
\[
\sum_j s_j(T_{A_K})^p\le s_1^p+\sum_{m\ge1}r_m\varepsilon_{m-1}^p
\le C_p:=1+\sum_{m\ge1}C_X'(m+1)^{2D}\bigl(M_X(m+1)^{2D}2^{-(m-1)}\bigr)^p<∞
\]
uniformly in `K` for every `p>0`. Since `ε_{m-1}^p=2^{-p(m-1)}·(poly)^p` is summable for every `p>0`, `C_p<∞`.

**Step 4 (normalization and sectors).** Under `(ALIM-mod-C)`, the kernels `K_{A_K}−c_K` converge uniformly to `K_{A_∞}` (uniform action convergence and bounded volume), hence `T_{A_K}` converges in operator norm to a nonzero compact positive operator; its top eigenvalue satisfies `lim λ_1(A_K)=λ_1(A_∞)>0` (Perron-Frobenius/Jentzsch; positivity gives strict positivity of the top eigenfunction). The initial finitely many `K` have finite `‖T_{A_K}‖_p` since each `T_{A_K}` is trace class (continuous kernel on compact `X`), so `sup_K‖T_{A_K}‖_p/λ_1(A_K)≤C'_p<∞`. For each sector projector `Π_e` (orthogonal, commuting with the positive self-adjoint transfer operator) the compression `Π_eT_{A_K}Π_e` has eigenvalues interlacing those of `T_{A_K}`; hence `‖R_{K,e}‖_p≤C'_p`. ∎

**Remark.** Uniform `C^r` bounds (any finite `r`) are insufficient: only `C^{2D+2}` would give polynomial decay, not all-`p` Schatten bounds; the counterexample of Theorem 3 shows even `C^∞` real convergence can fail when the complex strip shrinks. Fixed-tube analyticity (or a uniform Gevrey estimate of order `<1/p` for the target `p`) is exactly what supplies `2^{-m}` decay.

### 3.3 Proof of Theorem 4 and the Schatten tail lemma

Under `(ALIM-mod-C)`, `sup_{z∈X}|A_K(z)−A_∞(z)−c_K|≤ε_K→0`. The temporal links `V` form a compact integration domain; the transfer kernels satisfy
\[
|e^{-(A_K-c_K)}-e^{-A_∞}|\le e^{|c_K|} e^{\|A_∞\|_\infty+\varepsilon_K}\,\varepsilon_K
\]
uniformly, so `K_{A_K}` converges uniformly on `X×X` after normalizing, hence in `L^2(X×X)`; therefore `‖T_{A_K}/λ_1(A_K)-T_{A_∞}/λ_1(A_∞)‖_2→0`. Sector projections are finite linear combinations of centre-twist unitaries fixing the action; the same HS convergence holds for `R_{K,e}`. For self-adjoint Hilbert-Schmidt operators, Hoffman-Wielandt/Weyl gives `Σ_j(r_{K,e,j}−r_{\infty,e,j})²≤‖R_{K,e}−R_{\infty,e}‖_2²→0`. This yields Theorem 4. The Schatten tail lemma (Lemma S, quoted): if `r_{K,j}→r_{∞,j}` pointwise and `sup_KΣ_jr_{K,j}^p≤C_p<∞`, then for `t>p`
\[
\sum_{j>J}r_{K,j}^t\le C_p(C_p/J)^{(t-p)/p}\to0
\quad\text{uniformly in }K,
\]
since `J r_{K,J}^p≤Σ_{i≤J}r_{K,i}^p≤C_p`. This proves Corollary 2.1. ∎

### 3.4 Proof of Theorem 3 (exact obstruction)

The exact spectrum follows by Fourier expansion of `f_K` on `U(1)`: `f_∞(θ)=1+2Σ_{m≥1}q^m\cos(mθ)` has constant Fourier coefficient `1` and coefficients `q^{|m|}` at modes `±m`, while the perturbation `2a_KΣ_{m=1}^{M_K}\cos(mθ)` contributes `a_K` to each mode `±m`, `1≤m≤M_K`. Hence `\hat f_K(0)=1` and the normalized eigenvalues `\hat f_K(m)/\hat f_K(0)` are `q^m+a_K` for `1≤m≤M_K` (both signs, multiplicity 2) and `q^m` for `m>M_K`, matching the spectrum listed in Theorem 3 and the checks.

Positivity: `f_∞(θ)=(1-q²)/(1−2q cosθ+q²)>0` for `q<1`, min at `θ=π`: `(1−q)/(1+q)`. `f_K−f_∞=2a_KΣ cos mθ` has sup norm `≤2a_KM_K`. `q=1/2`, `M_K=2^{⌊K/4⌋}`, `a_K=2^{-K}`: `2a_KM_K≤2·2^{-3K/4}≤1/4<1/3` for K≥4; positive. C^r: derivative `r` adds `m^r`; sup `≤2a_KΣ_{m=1}^{M_K}m^r≤2a_KM_K^{r+1}`; with `M_K≤2^{K/4}`, exponent `−K+(r+1)K/4=K((r+1)/4−1)<0` for `r<3`. Then `A_K−A_∞=−log(f_K/f_∞)+log(‖f_K‖_∞/‖f_∞‖_∞)`; smooth since `f_K,f_∞≥c>0` and converges uniformly in `C^r` for `r<3` (for `r=2` in our instance). The general parameter `c∈(0,1)` with `M_K=2^{⌊cK⌋}`, `a_K=2^{-K}` gives uniform `C^r` for all `r<1/c−1`; so every finite `r` is attainable.

Bounds on `D_K(t)`:
For `x=q^m/a_K`. At `m≥K` (`q=1/2`, `a_K=2^{-K}`), `q^m=2^{-m}≤2^{-K}=a_K`, so `x∈[0,1]`. For `0<t<1`, the function `x↦(1+x)^t−x^t` is decreasing on `[0,1]` (derivative `t[(1+x)^{t-1}−x^{t-1}]<0`), so `(q^m+a_K)^t−q^{mt}=a_K^t[(1+x)^t−x^t]≥a_K^t(2^t−1)`. Counting `m=K,…,M_K` gives `M_K−K+1` terms; using `≥M_K−K` for `M_K>K` yields the claimed bounds. At `t=c=1/4`, subadditivity `(x+y)^t≤x^t+y^t` (`0<t<1`) gives each difference `≤a_K^t`, sum over `M_K` terms with mult 2: `D_K(1/4)≤2M_Ka_K^{1/4}=2` since `a_K^{1/4}=2^{-K/4}=1/M_K` (K multiple of 4). Lower bound with `(7/6)^4<2 ⇒ 2^{1/4}−1>1/6` gives `≥2(M_K−K)(1/6)a_K^{1/4}= (1/3)(1−K/M_K)`. At `t=1/8`, `(13/12)^8<2 ⇒ 2^{1/8}−1>1/12` gives `D_K(1/8)≥2(M_K−K)(1/12)2^{-K/8}=(1/6)(1−K/M_K)2^{K/8}→∞`. At `t=1/2`, `D_K(1/2)≤2M_Ka_K^{1/2}=2·2^{K/4}2^{-K/2}=2·2^{-K/4}→0`. For `t>1/4`, more generally `D_K(t)≤2M_Ka_K^t=2·2^{K(1/4−t)}→0`, and `L_∞(t)<∞` so `D_K+L_∞` bounded. For `t<1/4`, lower bound `≥2(M_K−K)(2^t−1)2^{-Kt}` diverges exponentially since `2^{K(1/4−t)}≫poly(K)`. SU(2) family: analogous with representation labels `d=2,3,…`, character coefficients; `f_∞` Poisson kernel on `SU(2)` has character expansion `(1−q²)Σ_{d≥1}q^{d−1}χ_{(d−1)/2}` with all coefficients positive; perturb `(1−q²)a_KΣ_{d=2}^{D_K}dχ_{(d−1)/2}` positive coefficients; normalized transfer eigenvalues in spin `j=(d−1)/2` are `q^{d−1}/d` with the perturbation adding `a_K`, giving the spectrum listed in Theorem 3 (inherited character expansion, rechecked exact in `checks.py`). Positivity bound `|χ_j|≤d` and `Σ_{d=2}^{D_K}d²=D_K(D_K+1)(2D_K+1)/6−1`; `f_K≥1/3−(3/4)a_KΣd²>1/4` verified exact for K=10..100. Threshold bounds analogous with `D_K=2^{⌊K/10⌋}`: for `d≥K`, `q^{d−1}/d=2^{-(d−1)}/d≤2^{-K}` (since `2^{K-d+1}/d≤2/d≤1` for `d≥2`), so count `D_K−K`; lower at `t=1/20`: `≥2(D_K−K)(2^{1/20}−1)a_K^{1/20}`, and `(31/30)^20<2 ⇒ 2^{1/20}−1>1/30`, giving `≥(1/15)(1−K/D_K)2^{K/20}`; at `t=1/10` `≤2D_Ka_K^{1/10}=2`; at `t=1/5` `≤2D_Ka_K^{1/5}=2·2^{-K/10}→0`. Hence `t_U=1/10`. ∎

**Sharp positive-matrix family (`COUNTEREXAMPLE`, exact).** On `n=K³+1` dimensions let `P_n=J_n/n` and `R_K=P_n+K^{-2}(I-P_n)`. All entries are positive rationals; eigenvalues are `1` (simple) and `K^{-2}` with multiplicity `K³`. Then `‖R_K-P_n‖_HS²=K³·K^{-4}=K^{-1}→0`, `Tr_exc R_K=K`, `Tr_exc R_K^{3/2}=1`, `Tr_exc R_K²=1/K`; thus `sup_K‖R_K‖_p<∞` iff `p≥3/2`. This shows a single `p`-bound cannot be weakened to `p=2` or `p=3/2` for target times, and the exact threshold logic mirrors `t_U` in Theorem 1. Exact checks `K=2,4,8,16` in `checks.py` §S3d.

---

## 4. Certified computation (`checks.py` → `checks.log`)

Pure Python 3 stdlib, deterministic, no file reads, no randomness; **40 PASS / 0 FAIL**. Sections:
- **S0:** exact constants (`c=1/8192`, exact rational lower bound `log2>c`), exact rational witnesses `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2`, floor-compatible rays (`N_0s∈Z`) and the floor-mismatch witness `L=3,N_0=2,s=7/10`.
- **S1:** Theorem 1 identity checks on exact Q8 characters, exact rational U(1) convolution spectrum, Fraction check of `‖R_coarse‖_p^p=L_fine(p/N_0)`, geometric-spectrum monotonicity, and non-trace-class harmonic partial-sum growth.
- **S2:** analytic-kernel Taylor combinatorics: remainder bound `R≤128(m+1)^{D-1}` exact for `D=1..5,m=0..7`, rank bound `binom(m+D,D)≤(m+1)^D`, block-series contraction at `m=100,200` (float sanity), exact Poisson-circle `p=1/4` Schatten sum `=3` for `q=1/16`.
- **S3:** U(1) Poisson+cosine family exact positivity (`2a_KM_K<1/3`), `C^2` derivative rate `2a_KM_K^3=2·2^{-K/4}`, exact closed-form Schatten bounds at `t=1/8,1/4,1/2` with table (divergent lower bound at `t=1/8` exceeding `40` at `K=64`; `D_K(1/4)≤2` and finite positive lower bound increasing); analyticity strip strict decrease; SU(2) Poisson-character positivity (`K=10..100`) and exact bounds at `t=1/20,1/10,1/5` with table; sharp positive-matrix family exact values (`K=2,4,8,16`).
- **S4:** Lemma S majorant sanity on `r_j=1/j²`, `p=1,t=2,J=2,4,8` exact partial sums; exact threshold summary.

Selected certified numbers:
- `D_K(1/4)≤2` for all tested `K` multiples of 4; lower `(1/3)(1−K/M_K)` (e.g. `K=64: 0.33301`).
- `D_K(1/8)` lower bound: `0.833` at `K=24`, `2.33` at `K=32`, `10.54` at `K=48`, `42.63` at `K=64` (grows as `2^{K/8}/6`).
- `D_K(1/2)` upper bound: `2^{-K/4}` times 2 (`K=64: 3.125×10^{-5}`).
- SU(2): `D_K(1/10)≤2`; `D_K(1/20)` lower bound `1.93` at `K=100`, `68.25` at `K=200`; `D_K(1/5)≤2·2^{-K/10}` (`K=200: 1.91×10^{-6}`).
- Positive-matrix family: `HS²=1/K`, `Tr_exc R_K=K`, `Tr_exc R_K^{3/2}=1`.

---

## 5. Minimal missing lemma, consumer bridge, and ledger verdict

### 5.1 What is closed and what remains

**Closed (`PROVED`):**
1. The exact identity `‖R_{K,e}‖_p^p=δ_{e,0}+L_{e,N_K}^{(s)}(p/N_0)` on the fixed coarse torus and the equivalence `(SCH_p)⇔(U)_ray` (Theorem 1). This removes the illusion that `(SCH_p)` is a separate analytic bound: it is exactly the fine Wilson uniform tightness restricted to the block ray, with time-exponent rescaling `t=p/N_0`.
2. The uniform analytic-kernel Schatten bound with explicit `C_p` and full proof of the previously conditional analytic-kernel lemma (Theorem 2), plus `(ALIM-mod-C)+(analytic tube)⇒ray (CTL)_s+(P)` under injectivity (Corollary 2.1), using the repaired Schatten tail lemma.
3. The sharp negative result: `(ALIM-mod-C)` plus uniform `C^r` convergence for every finite `r` (and an analytic limit) does not imply `(SCH_p)`, with exact `t_U=c` computations in 2D U(1)/SU(2) gauge and a positive-matrix family (Theorem 3).
4. `(ALIM-mod-C)` alone gives pointwise ordered eigenvalue convergence on the ray, finite iff the limit operator is injective (Theorem 4).

**Still `OPEN` (minimal missing lemmas for actual 4D SU(2) Wilson):**
- **(M1) Exact coarse-action convergence `(ALIM-mod-C)`** for `A_K=B_L^KA_{W,\beta_{L^KN_0}}` on the fixed coarse torus (uniform mod constants on all compact local cylinders with uniform range). No theorem here proves or refutes it for actual principal-tuned 4D SU(2) Wilson.
- **(M2) Ray-restricted uniform tightness `(U)_ray`** (equivalently `(SCH_p)` by Theorem 1): `∀t>0 sup_K L_{e,L^KN_0}^{(s)}(t)<∞`. This is the exact minimal tail-side input. A convenient sufficient stronger lemma is **(M2′) uniform fixed-tube analyticity (F3)** of `A_K-c_K` (proved sufficient by Theorem 2), but `(M2)` does not require proving `(M2′)`.
- **(M3) Injectivity of the limiting normalized operator** on each sector if `(P)`/no-escape is wanted beyond `(CTL)_s`; and **(M4) cross-ray/full-sequence uniformity** (or convergence on a Blaschke-divergent/arithmetic-progression time set) to upgrade a single ray `{L^KN_0}` to full `(CTL)_s` over all `N`. Neither follows from single-ray results (prime/non-ray obstruction).

The principal-box route `(ALIM-mod-C)+(SCH_p)` is therefore **conditionally closed** with all analytic steps proved, but **not closed for actual 4D SU(2) Wilson**, because both (M1) and (M2)/(SCH_p) remain open; finite-order `C^r` action convergence cannot substitute for (M2) even in the gauge class (Theorem 3).

### 5.2 Consumer bridge

- For the principal-box campaign: Theorem 1 gives the exact dictionary between coarse-action Schatten bounds and fine-trace tightness; any future proof of `(U)` along a ray immediately yields `(SCH_p)` with no extra work, and any proof of uniform fixed-tube analyticity yields explicit `C_p` and all-`t` trace convergence via Lemma S.
- For mass-gap route `(B_tun)`/Smith `E`: nothing here proves actual-Wilson `X_cont(s)<c`; the results sharpen the required input to the route (`(U)_ray` and `(ALIM-mod-C)`) and show `(P)` is not needed for `(CTL)`/`(B_tun)` trace limits but requires injectivity only for infinite atoms. Constants `c=1/8192`, `δ=e^c−1`, `a*=9.010852311502157` are unchanged.
- For formalization/reproducibility: Lemma 1 traces to exact finite-dimensional identities (Q8, U(1), Fraction); Theorem 2/3 proofs are checkable from `checks.py` and the displayed inequalities; no external data or Lean build was used.

---

## 6. Credits, labels, and reproducibility

**Credits (internal lineage, quoted/proved where cited).** Exact principal-box dictionary and definitions (earlier continuum-Hamiltonian/principal-box line); straight-path all-`L≥2` block-spin equivariance and orthogonality of odd-`L` restriction; exact rational Schatten/block identities; repaired Schatten-to-trace lemma with sharp positive-matrix counterexample and block-spin Schatten exponent rescaling; `(ALIM-mod-C)` criterion and Theorem C; tightness propagation, integer-moment/Blaschke theorems, prime/all-ray obstruction, floor compatibility witness; sharp 2D U(1)/SU(2) Poisson-character UV-tail counterexamples (`t_U=c`). External comparators (an external public claim October package pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Cohen one-phase note cite-only; unlicensed `arhancanli/yang-mills-mass-gap` cite-only; 3D comparators) supply no 4D Wilson principal-box estimate and are not used as proofs here. All inherited constants (`c=1/8192`, `δ`, `a*`, `2/137`, etc.) match their seed values; no new external material copied.

**Labels.**
- `PROVED`: Theorem 1 identity/equivalence; Theorem 2 analytic-kernel Schatten bound; Corollary 2.1; Theorem 4; Lemma S quoted; floor-compatibility and Taylor bound algebra.
- `PROVED-CONDITIONAL`: `(ALIM-mod-C)+(F3)⇒ray (CTL)_s+(P)` (conditional on open (F1),(F3),(F4)).
- `COUNTEREXAMPLE`: Theorem 3 2D gauge and positive-matrix families (explicitly NOT actual 4D Wilson trajectories).
- `OPEN`: actual 4D SU(2) Wilson `(ALIM-mod-C)`, `(SCH_p)`/`(U)_ray`, uniform analytic tube, injectivity, principal-box `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap.

**Reproduce.** From this slot directory: `python3 checks.py > checks.log`; pure Python 3 stdlib, deterministic, no file reads, **40 PASS / 0 FAIL**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
