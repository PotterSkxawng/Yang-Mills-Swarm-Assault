# Certified Exact Testbed and Constant/Interval Table for the UV-OS → Reconstruction → Mass-Gap Chain

## Summary card

- **Claims and labels:**
  1. **PROVED (finite-dimensional exact testbed).** For the two-state reversible transfer family `K_N(t)` with `s_N=2/(2N+1)`, `r_N=(2N-1)/(2N+1)`, `π=(1-t,t)`, `t∈[0,1]`: symbolic identities `K1=1`, `tr K=1+r_N`, `det K=r_N`, `πK=π`, detailed balance, Cayley-Hamilton, `Tr K_N(t)^n=1+r_N^n` (`n=1..10`), and `Kv=r_N v` for the mean-zero vector `v=(t,-(1-t))`; an exact finite-volume **reflection-positivity Gram-matrix testbed** (path weights sum to 1, reflection invariance, exact factorization `G[y,z]=Σ_a π(a)v_a[y]v_a[z]`, positive semidefiniteness by exact rational elimination, quadratic-form identity `F^T G F=Σ_a π(a)(E[F|x_0=a])^2≥0`); exact **OS reconstruction** in `L^2(π)` (`K` self-adjoint, spectrum `{1,r_N}`, `C_f(k)=Var(f)r_N^k`, `Var(f)=t(1-t)(f_1-f_2)^2`); **Lemma A finite sharp threshold** (`sup_f C_f(1)/Var(f)=r_N`, so `C_f(1)≤e^{-c/N}Var(f)` for all `f` iff `c≤Δ_N=N(-log r_N)`, checked by exact rational powers `r_N^2≤r_N<1<1/r_N`); **Lemma B finite vacuum projection** (`P_0=(K-r_N I)/(1-r_N)` is the exact rank-one vacuum orthogonal projection; `P_{[0,c)}(H)=P_0` iff `c≤γ_N`, with exact rational tests at `c=log 2`, `c=γ_N/2`, `c=2γ_N`).
  2. **PROVED (certified exact constant/interval table).** Outward exact-rational interval certificates for all load-bearing constants: `c=1/8192`; `δ=e^c-1=1.22077763383771076…e-4`; `a_*=log(1/δ)=9.0108523115022…`; `ε_c=log(1+δ^2)=1.490298020173459e-8…`; `2c-1/4097=1/16781312`; `g'(1)=-0.363457660702…<0` (monotonicity of `g` up to `ln 2=0.693147180559945…`); `x_M=g^{-1}(1/4097)=1.22047966213827…e-4`; `D_*=2/137`, `C_*=1708/25`, `q_max=3416/3425`, `log(1/q_max)=0.002631195788…`; exact `δ_10^max=9.892662648326594e-4`, `δ_11^max=6.68612138…e-5`, chain `δ_11^max<1/8192<1/4097<δ_10^max<13/5000<x_*`; `x_*=0.0027115718183142…` (root of `Φ_*(x)=2/137`), `s_*=0.0027152514542912…`; `x_0=13/5000` with `Φ_*(x_0)=0.013389842535…<0.014300116441 (valid rational upper bound)<2/137`; `q_*=0.0009132425171340…`, flux gaps `6.998509086…`, `8.097121…`, `8.944419…`; `η_*=4.867364226148e-4…`, `s_5=0.787912395…`, S1_5 witness `D=0.014596763304…<2/137` and `(19/10)^{32}<2^{31}<(196/100)^{32}`; H2 rates `m(n)=\varpi/(e^2(2+1/n)^4\ell)` with `m(2)=16\varpi/(625e^2\ell)`, limit `\varpi/(16e^2\ell)`, ratio `625/256=2.44140625`, `(2+1/n)^4` strictly decreasing (`m(n)` strictly increasing, minimum at `n=2`); trace-pair `{0,3,5,6}` vs `{1,2,4,7}` (sums 14, squares 70, cubes 368 vs 416; gaps `log(6/5)`, `log(7/4)`).
  3. **COUNTEREXAMPLE (finite-state model class).** The `(NT)`-drop family `t_N^+=(N-1)/N` (or mirror `t_N^-=1/N`): strictly positive, stochastic, reversible, reflection-positive at every finite `N≥2`; identical all-order traces/spectrum/rescaled gap to the nontrivial `t=1/2` family; satisfies `(UG-W)_sub(1)` and the one-box trace bound `r_N^{10N}<δ` for every `N`; yet `ω_N(f)→f_2`, all connected correlations factorize, and the sharp variance bound `Var_{ω_N}(f)≤(N-1)/N^2<1/N` for `f∈[0,1]` forces `Var→0` along every bounded sequence. Hence `(NT)` cannot be dropped and pointwise finite-volume positivity cannot supply `(NT-W)`.
  4. **PROVED (finite-state model class).** The `(UG-W)`-drop alternating family: `t=1/2`, `s_N=2/(2N+1)` for even `N` and `s_N=1/N^2` for odd `N`. Even: `Δ_N∈(1,2N/(2N-1)]`; odd: `r_N=(N^2-1)/N^2`, `Δ_N=N log(N^2/(N^2-1))<N/(N^2-1)≤2/N→0`, while `(NT)` holds exactly (`Var=1/4`, `C_f(k)=r_N^k/4`) and `r_N^N=(1-1/N^2)^N≥1-1/N→1` yields a nontrivial **gapless** limit. Thus `(UG-W)_all(c)` fails for every `c>0` while `(UG-W)_sub(1)` holds, localizing the mass-gap failure to the uniform subsequential gap lemma.
  5. **Verified two-sided class-extremum testbed and Bessel/interval table.** On `D=diag(5,3,1)`, `m=1/10`, `M=10`, `K_*=mI+(M-m)P_0` attains `Tr(T_D^T)/λ_0^T=1+(3/500)^T+(1/500)^T` exactly for `T=1,2,3`, with termwise inequalities for admissible diagonal `K`; certified `S_1=4.423925317880…`, `S_2=1.558870650273…`, `S_3=1.126231900185…`; `A_1=0.212134467081…>23δ`, `A_2=1.713115040596e-5…<0.141δ` (`log(1+A_2)/c=0.140337…`), `A_3=6.526208058570e-9…`; `Q_1∈(1.136,1.137)`, `e^{-6}Q_1=2.8159289878e-3…>23δ`, `e^{-12}Q_2=1.192039484e-6…`.
  6. **Deterministic checks and corruption controls.** Self-contained pure-Python checker: **118 PASS / 0 FAIL / 23 corruption controls rejected**; isolated double run byte-identical (`run1.log == run2.log`, sha256 `f431ea87…00a90`; checker sha256 `9ccd6958…2d39`).
  7. **OPEN (actual 4D SU(2) Wilson).** `(E-OS)_sub`, `(UG-W)_sub(c)`, `(NT-W)`, existence/uniqueness/continuum/Wightman reconstruction, mass gap and the Clay problem remain **OPEN**. No finite testbed, model-class counterexample, certified constant or conditional step is promoted to an actual-Wilson theorem.
- **Scope:** finite-dimensional exact algebra; certified rational interval arithmetic; finite 0+1D two-state reversible transfer testbed (finite-dimensional OS reconstruction); actual 4D SU(2) Wilson lattice gauge theory remains untouched and OPEN.
- **One-line summary:** An exact-rational finite OS/transfer testbed and certified constant/interval table verify the conditional UV-OS/reconstruction/mass-gap chain, isolate the `(NT)`-drop (trivial limit) and `(UG-W)`-drop (nontrivial gapless limit) failure modes, and leave actual 4D SU(2) Wilson existence and mass gap OPEN.

---

## 1. Verdict and failing-lemma localization

The constructive mass-gap chain under study is the abstract conditional theorem `(E-OS)_sub + (UG-W)_sub(c) + (NT) ⇒ nontrivial OS theory with unique vacuum and mass gap ≥ c`. This work supplies a clean-room exact finite testbed and a complete certified constant/interval table, and isolates which hypothesis carries which conclusion:

| Dropped hypothesis | Exact finite testbed witness | What survives | What fails |
|---|---|---|---|
| `(NT)` | `K_N(t_N^+)`, `t_N^+=(N-1)/N` (or `t_N^-=1/N`), `N≥2` | reflection positivity, strict positivity, detailed balance, all traces `1+r_N^n`, `(UG-W)_sub(1)` (`Δ_N>1`), one-box trace bound `X<c`, pointwise `Var=(N-1)/N^2>0` | limit state evaluation at state 2 (`ω(f)=f_2`), all correlations factorize, `Var≤(N-1)/N^2<1/N→0`, `(NT-W)` fails, reconstructed `H=0` |
| `(UG-W)_sub(c)` | alternating `t=1/2`: even `N` gap `Δ_N>1`; odd `N` `s_N=1/N^2`, `r_N=(N^2-1)/N^2`, `Δ_N<N/(N^2-1)≤2/N→0` | reflection positivity, positivity, `(NT)` exactly (`Var=1/4`), `(UG-W)_sub(1)` on even subsequence | odd subsequence `r_N^N≥1-1/N→1` gives a nontrivial **gapless** limit; `(UG-W)_all(c)` fails for every `c>0` |
| `(NT-W)` uniform variance | trivial-limit family: `Var=(N-1)/N^2=1/N-1/N^2` at every finite `N`, supremum on `[0,1]` at `f=(1,0)` | pointwise finite-volume nondegeneracy | no uniform `v>0` |
| `(E-OS)_sub` | not testable/refutable in a finite-state testbed (finite state spaces are compact; a limit state always exists) | finite reconstruction is exact | `(E-OS)_sub` remains the actual-Wilson existence leaf, OPEN |

No finite-state counterexample can refute `(E-OS)_sub`.

---

## 2. Finite OS testbed

For `K_N(t)=[[1-t s_N, t s_N],[(1-t)s_N,1-(1-t)s_N]]`, `s_N=2/(2N+1)`, `r_N=(2N-1)/(2N+1)`, `π=(1-t,t)`:

- **Algebra (exact in `t`):** stochastic, `πK=π`, detailed balance, `tr K=1+r_N`, `det K=r_N`, Cayley-Hamilton, `Tr K^n=1+r_N^n` identically in `t` (`n=1..10` on `N=1,2,3,7,10,100`), `Kv=r_Nv` for `v=(t,-(1-t))` with `π·v=0`; strict positivity for `t∈(0,1)`; endpoints rank-one with `π` a point mass and zero variance.
- **Reflection-positive Gram matrix:** for window `m=2,3`, enumerate all `2^{2m+1}` two-sided paths `x_{-m},…,x_m` with weight `w(x)=π(x_{-m})∏_{j=-m}^{m-1}K_{x_j,x_{j+1}}`. Exact arithmetic verifies `Σw=1`, `w(θx)=w(x)`, and `G[y,z]=E[1_{x_{1..m}=y}1_{x_{-1..-m}=z}]=Σ_a π(a)v_a[y]v_a[z]` for `v_a[y]=∏K_{y_{j-1},y_j}`, `y_0=a`. `G` is PSD by exact rational symmetric elimination; `F^T G F=Σ_a π(a)(E[F|x_0=a])^2≥0` on a deterministic rational grid.
- **Reconstruction:** in `L^2(π)`, `Ω=1`, `ω(f)=<1,f>_π`, `K` self-adjoint, `f_0=(f_1-f_2)v`, `C_f(k)=<f_0,K^k f_0>_π=Var(f)r_N^k` (`k=0..6`), `Var(f)=t(1-t)(f_1-f_2)^2>0` for nonconstant `f`.
- **Lemma A finite sharp threshold:** `0≤C_f(1)≤r_N Var(f)`, `Var(f)-C_f(1)=(1-r_N)Var(f)`, equality for every mean-zero `f`; `sup_f C_f(1)/Var(f)=r_N`. Thus `C_f(1)≤e^{-c/N}Var(f)` for all `f` iff `c≤Δ_N`; checked exactly by rational powers at `c=Δ_N/2` (`r_N^2≤r_N` holds) and `c=2Δ_N` (`r_N≤r_N^2` fails).
- **Lemma B finite projection:** `P_0=(K-r_N I)/(1-r_N)` satisfies `P_0^2=P_0`, `P_0 1=1`, `P_0v=0`, `P_0 f=ω(f)1`; `P_{[0,c)}(H)=P_0` iff `c≤γ_N`. Exact rational tests: at `c=log 2`, `P_{[0,c)}=P_0` iff `2r_N≤1` (true exactly at `N=1`); at `c=γ_N/2` it is `P_0`, at `c=2γ_N` it is `I`.
- **Sectoral note:** these are full-space statements; the extremal ratio is the global gap `γ_N`. Sectoral Poincaré constants can be larger and do not control the global `(UG-W)_sub(c)` unless the sector carries the vacuum-relevant spectrum.

---

## 3. `(NT)`-drop family and sharp variance bound

For `t_N^+=(N-1)/N` (and mirror `t_N^-=1/N`), `N=2..200`: all entries positive, stochastic, reversible, spectrum `{1,r_N}`, `Δ_N∈(1,2N/(2N-1)]`; exact variance `Var(f)=(N-1)/N^2(f_1-f_2)^2`; sharp bound `Var(f)≤(N-1)/N^2<1/N` for `f∈[0,1]` (attained at `f=(1,0)`), so no uniform `(NT-W)` lower bound exists although `Var>0` at every finite `N`; `ω_N(f)=f_2+(f_1-f_2)/N→f_2`, `C_{fg,N}(k)=Cov(f,g)r_N^k` with `|C|≤(1/4)r_N^k→0`; all power traces equal those of the nontrivial `t=1/2` family; one-box trace bound `θ_T=r_N^T≤r_N^{10N}=e^{-10Δ_N}<e^{-10}<δ` for `T=floor(Ns)≥10N`, `s≥10`, so `X=log(1+θ_T)<c`. At `N=100`: `r_100=199/201`, `r_100^{100}=0.367876375…`, trivial `C(100)=0.003641976…`, nontrivial `C(100)=0.091969094…`.

## 4. `(UG-W)`-drop alternating family

For `t=1/2`, even `N`: `s_N=2/(2N+1)`, `Δ_N>1`; odd `N`: `s_N=1/N^2`, `r_N=(N^2-1)/N^2`, `Δ_N=N log(N^2/(N^2-1))<N/(N^2-1)≤2/N` (samples: `<1/10` at `N=21`, `<1/100` at `N=201`, `<1/1000` at `N=2001`). `(NT)` holds exactly (`Var(1_{state1})=1/4`, `C_f(k)=r_N^k/4`); Bernoulli `r_N^N=(1-1/N^2)^N≥1-1/N→1` gives `C(τ)=1/4·e^{-τΔ_N}→1/4`: a nontrivial gapless limit. So `(UG-W)_all(c)` fails for every `c>0` while `(UG-W)_sub(1)` holds on the even subsequence.

## 5. Certified constants (selected; all exact rational outward intervals)

`c=1/8192`; `δ=1.22077763383771076…e-4`; `a_*=9.0108523115022…`; `ε_c=1.490298020173459e-8…`; `2c-1/4097=1/16781312`; `g'(1)=-0.363457660702…`; `x_M=1.22047966213827…e-4`; `D_*=2/137`; `C_*=1708/25`; `q_max=3416/3425`; `log(1/q_max)=0.002631195788…`; `δ_10^max=9.892662648326594e-4`; `δ_11^max=6.68612138…e-5`; `x_*=0.0027115718183142…`; `s_*=0.0027152514542912…`; `Φ_*(13/5000)=0.013389842535…<0.014300116441<2/137`; `q_*=0.0009132425171340…`; flux gaps `6.998509086…`, `8.097121…`, `8.944419…`; `η_*=4.867364226148e-4…`; `s_5=0.787912395…`; `D_{S1_5}=0.014596763304…`; H2 rates `16/625` (baseline `n=2`), `1/16` (limit), ratio `625/256=2.44140625`; model pair cubes `368` vs `416`, gaps `log(6/5)`, `log(7/4)`. Bessel/class-extremum table: `S_1=4.423925317880…`, `S_2=1.558870650273…`, `S_3=1.126231900185…`; `A_1=0.212134467081…`, `A_2=1.713115040596e-5…` (`log(1+A_2)/c=0.140337…`), `A_3=6.526208058570e-9…`; `e^{-6}Q_1=2.8159289878e-3…`, `e^{-12}Q_2=1.192039484e-6…`.

## 6. Deterministic checks, clean-room rerun, corruption controls

- Self-contained pure-Python 3 standard-library checker, deterministic, no file/network reads: **`SUMMARY PASS=118 FAIL=0 CORRUPTIONS=23/23`**, exit 0.
- Isolated clean-room double run (`python3 -I`) is byte-identical: `run1.log == run2.log`, sha256 `f431ea870a1096743753dd50be202c2568b14dc9dcb73b3df0f35493a3800a90`; checker sha256 `9ccd6958dd728de2be97c0ebf2d32806b151b7fb4e223f6848de8f3f232e1d39`.
- 23 tampered certificates rejected: interval endpoint orientation (including the known negative-argument exp orientation pitfall), decimal-digit corruption, off-by-`1/10` matrix entry, swapped stationary vector, trace polynomial with `t`-dependence, positivity claimed at endpoint `t=1`, fake uniform variance lower bound, false variance upper bound `1/N^2`, odd-family gap `≥1`, swapped root bracket, loose upper bound misreported as the exact value, inverted H2 ratio, Gram-matrix tamper, trace-pair cube tamper, `A_2` bound tamper, sharp-threshold flip, factor-7 generic flux claim, `S1_5` sign tamper, trivial-family max-variance tamper, Bessel lower-bound tamper, and three interval-engine orientation/tail controls.

## 7. Scope and limitations

All `PROVED` statements are finite-dimensional algebra, exact rational arithmetic, or finite-state (0+1D two-state) model-class theorems. `(E-OS)_sub` is not finitely testable and remains OPEN for actual 4D SU(2) Wilson, as do `(UG-W)_sub(c)`, `(NT-W)`, existence, uniqueness, continuum limit, Wightman reconstruction, mass gap, and the Clay problem. No toy, finite-state, certified constant or conditional result is promoted to an actual-Wilson theorem.

**Final labels.** Finite OS/transfer testbed `PROVED` (finite/exact); certified constant/interval table `PROVED` (certified rational computation); `(NT)`-drop family `COUNTEREXAMPLE` (finite-state model class); `(UG-W)`-drop family `PROVED` (finite-state model class); actual 4D SU(2) Wilson existence, UV-OS/reconstruction, mass gap and Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
