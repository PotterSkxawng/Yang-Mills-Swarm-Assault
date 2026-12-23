# Tuned-box entropy identity, exact 2D SU(2) Wilson calibration, and zero-free/multiplicity gap

**Wave:** report · **Campaign:** C05 (zero-free to B°/tuned-box criterion for actual Wilson) · **Role:** Proof/Breach 1 (P1)
**Files in slot:** `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib + `decimal`, deterministic, no file reads), `checks.log`.
**Canonical labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All actual 4D SU(2) Wilson targets are `OPEN`; the 2D SU(2) and 4D free-gas results below are exact lower-dimensional/solvable comparators, never promoted to 4D interacting Wilson.

---

## 0. Verdict at a glance

1. **Exact tuned-box identity (`PROVED`).** At any reflection-positive/positive-self-adjoint box with normalized spectrum `1=r_0>r_1≥…`, put `δ:=e^{1/8192}−1=1.220777633837710765…×10^{-4}`, `a_*:=log(1/δ)=9.010852311502157306…`, `E_0=0`, ordered `0<E_1≤E_2≤…`, `q(s):=sE_1(s)`, and the **effective multiplicity**
   `M_eff(s):=Σ_{j≥1} e^{−s(E_j−E_1)} ∈ [1,∞)`. Then
   `X(s):=log(1+Σ_{j≥1}e^{−sE_j})`, and
   `B°(s) ⇔ Σ_{j≥1}e^{−sE_j}≤δ ⇔ q(s)−log M_eff(s)≥a_*`
   (equivalently `q(s)=a_*+log M_eff(s)` at the boundary). The bare edge criterion `q(s)≥a_*` is necessary but strict unless `M_eff=1`; the corrected **entropy-corrected** criterion is exact. Exact staircase consequences: `B°` implies `sE_j≥log(j/δ)` for every `j≥1` (in particular `sE_1≥a_*`), and with seven degenerate flux-sector bottoms `sE_flux≥log(7/δ)=10.956762460557…`; without degeneracy only `a_*` is forced.
2. **Zero-free half-plane is strictly weaker than B° (`PROVED`, general tower theorem).** For any positive Dirichlet tower `Z(x)=1+Σ_{n≥1}w_n e^{−xα_n}` (`w_n>0`, `0<α_1<α_2↑∞`), let `x_0` solve `Σ_{n≥1}w_n e^{−x_0α_n}=1` and `x_B` solve the same sum `=δ`. Then `x_B>x_0` (gap factor `1/δ≈8191.6`), `Z` is zero-free in the half-plane `Re x>x_0`, yet `B°` fails on the whole band `(x_0,x_B)`. A zero-free half-plane (hence any zero-free strip) cannot replace the tail/multiplicity budget. This sharpens the report..057 abstract counterexamples to an exact canonical threshold gap.
3. **Exact 2D SU(2) Wilson continuum/principal tuned box (`PROVED` calibration + certified finite-`N` table).** The exact 2D SU(2) Wilson transfer tower has principal limit
   `Z(x)=Σ_{m≥0}e^{−x m(m+2)/3}=e^{x/3}(θ_3(0|ix/(3π))−1)/2`, `x=2σs²`,
   with lowest exponent `x`. Certified constants:
   `x_B=9.01085261192110745…`, `x_B−a_*=log M_eff(x_B)=3.004189501454…×10^{-7}`,
   `M_eff(x_B)=1.00000030041899527…`, and exact expansion `M_eff−1=e^{−5x_B/3}(1+7.39×10^{-10})=δ^{5/3}(1+o(1))`.
   The zero-free half-plane boundary is `x_0=0.486569500586…`; at `x=a_*`, `Z` is entire and zero-free on the whole half-plane `Re x>x_0` and the bare edge criterion `q=x=a_*` holds with equality, yet `B°` **fails** by the exact positive margin `X(a_*)−c=3.6670020788…×10^{-11}>0`. Thus even an exact reflection-positive Wilson gauge theory with an entire zero-free half-plane and perfect lowest-level control fails the bare criterion at the B° boundary; the multiplicity shift is load-bearing. Exact finite-`N` thresholds `x_N^*(σ=1)=9.01085261752, 9.01085261225, 9.01085261194, 9.01085261192` at `N=4,8,16,32` converge to `x_B` at the proved `O(N^{-4})` rate (`x_N^*−x_B` ratios `16.9,16.2,16.05`); each finite-`N` threshold is certified by a positive Bessel power-series truncation with explicit super-exponential tail majorant (at `N=4`, `A_7=20.8122`, `e^{-x A_7}=3.58×10^{-82}`, tail `<10^{-81}`; adaptive-truncation interface to C06).
4. **4D massive free SU(2) gluon benchmark (`NUMERICAL`, rigorous tail bound).** On the principal aspect-2 box `(2T)^3×T`, for `6` free massive gauge modes
   `X_T(M)=6Σ_{n∈Z³∖{0}}−log(1−e^{−√(M²+π²|n|²)})`, `M=mT`.
   The exact threshold `X_T(M_*)=1/8192` is `M_*=14.19973478310921…` (`=τm_phys`), with edge exponent `q=T E_1=√(M_*²+π²)=14.5431108196194…`, `q−a_*=5.532258508117…`, and `M_eff=252.7140236529…` (`log M_eff=q−a_*`). The lowest single-particle shell alone is `36`-fold (`36e^{−q}=1.739×10^{-5}`, about `14.25%` of `δ`); all single-particle shells give `θ_1=0.9999388606·δ`, and thermal multiparticle entropy supplies the remaining `7.46×10^{-9}`. At `M=13.9`, `q−a_*=5.2397…>0` yet `X_T=1.5981×10^{-4}>c`: a concrete 4D reflection-positive free field with `q≫a_*` and failing `B°`. The true box aspect threshold `14.20` is far above the naive `a_*=9.01`.
5. **Actual 4D SU(2) Wilson: `OPEN`; conditional positive criterion and exact obstruction bundle.** Under `(P)_s` (principal spectral convergence) the continuum identity in item 1 is exact, and a uniform gap `m` plus density bound `N(E)≤A e^{γE}` (`γ<s`) at one box gives the explicit sufficient `B_tun` margin `(s−γ)m−log(A/(1−γ/s))≥a_*` (`PROVED-CONDITIONAL` on `(P)_s` and the density input); equivalently `B_tun ⇔ ∃s>0: X_cont(s)≤c` under `(P)`. No zero-free/single-gap/positivity-only hypothesis suffices (item 2; exact 2D Wilson item 3; 4D free gas item 4; report abstract rank-`d` counterexamples). No actual 4D SU(2) proof or counterexample is claimed.

---

## 1. Exact tuned-box entropy identity and consequences (`PROVED`)

Let `R_s` be the normalized Wilson (or any positive self-adjoint trace-class) transfer operator at a box of physical time `s`, with spectrum `1=r_0≥r_1≥…≥0`, `r_j→0`, and set `E_j:=−s^{-1}\log r_j` (`E_0=0`). Put `Λ(s):=Σ_{j≥1}e^{−sE_j}<∞`. The exact principal-box trace identity (`report/033`; re-derived from `Tr R_s^{Ns}`) gives
`X(s)=log(1+Λ(s))`, and with `δ=e^c−1`, `c=1/8192`, `a_*=log(1/δ)`:
`B°(s) ⇔ X(s)≤c ⇔ Λ(s)≤δ`. Order `0<E_1≤E_2≤…` (with multiplicity) and define
`q(s):=sE_1(s)` and `M_eff(s):=Σ_{j≥1}e^{−s(E_j−E_1)}`.
Since `Λ=e^{−q}M_eff`,
`B°(s) ⇔ q(s)−log M_eff(s)≥a_*`. (1.1)
At equality `q=a_*+log M_eff` gives `X(s)=c` exactly. If `E_1` is simple but higher levels exist, `M_eff>1`; `M_eff=1` only for a two-state spectrum (one excited state). Hence the bare criterion `q≥a_*` is necessary, sufficient only when `M_eff≤1`, and the exact shortfall is the **multiplicity gap** `log M_eff`.

**Staircase lemma.** If `Λ(s)≤δ`, then for every `j≥1`, `sE_j≥log(j/δ)`, since `δ≥Σ_{i≥1}e^{−sE_i}≥j e^{−sE_j}`. Consequently the level-counting function satisfies `N(E):=#{j:E_j≤E}≤δ e^{sE}` for every `E>0`. The staircase bound is sharp: the spectrum `E_j=(1/s)\log(j/δ)` (with `j` multiplicities as needed; or single atom at `j`) saturates the finite-j inequality.

**Center/flux sectors.** If the transfer operator decomposes into the eight `Z_2^3` centre sectors with bottoms `E_{e,0}`, then `B°` implies `Σ_{e≠0,j}e^{−sE_{e,j}}≤δ`; in particular every nonzero-sector bottom obeys `sE_{e,0}≥a_*`. If all seven nontrivial flux bottoms are degenerate at `E_f`, then `7e^{−sE_f}≤δ`, i.e. `sE_f≥log(7/δ)=a_*+log 7=10.956762460557…`; the factor `7` is not forced without a degeneracy assumption (only the sector-sum bound is exact).

**Sufficient gap+density form.** Suppose `E_j≥m>0` for all `j≥1` and `N(E)≤A e^{γE}` for all `E≥m`, with `0≤γ<s`. Then
`Λ(s)=∫_{[m,∞)}e^{−sE}dN(E)=s∫_m^∞e^{−sE}N(E)dE≤\frac{sA}{s−γ}e^{−(s−γ)m}=\frac{A}{1−γ/s}e^{−(s−γ)m}`. (1.2)
Thus `B°` holds if `(s−γ)m≥log(A/[δ(1−γ/s)])=a_*+log(A/(1−γ/s))`. This is exact (integration by parts; no semiclassical assumption) and reduces to `sm≥a_*+log A` when `γ=0`.

---

## 2. Zero-free half-plane vs B°: exact threshold separation (`PROVED`)

**Theorem 2.1 (Dirichlet-tower zero-free gap).** Let `w_n>0` (`n≥1`), `0<α_1<α_2↑∞`, `F(x):=Σ_{n≥1}w_n e^{−xα_n}`, `Z(x):=1+F(x)`. Assume `F(x)<∞` for `x>0` and `F(0^+)=∞`. Let `x_0` be the unique solution of `F(x_0)=1`, `x_B` the unique solution of `F(x_B)=δ=e^{1/8192}−1`.
(i) `0<x_0<x_B`, `x_B−x_0>0`, and for every `Re x>x_0`, `|F(x)|≤F(Re x)<1`, so `Z(x)≠0`; hence `Z` is zero-free on the entire half-plane `{Re x>x_0}`.
(ii) `B°` (i.e. `Σ w_n e^{−xα_n}≤δ`, equivalently `q:=α_1 x` obeying the entropy identity `q−log M_eff(x)≥a_*`) holds **iff** `x≥x_B`. On the nonempty band `x∈(x_0,x_B)`, `Z` is zero-free in `Re x>x_0` and `B°` fails; at `x=a_*` (whenever `a_*∈(x_0,x_B)`) the bare edge criterion `q=x=a_*` holds with equality while `B°` fails.
(iii) The threshold gap is canonical: `F(x_0)=1` versus `F(x_B)=δ`, a factor `1/δ=8191.6…` in tail weight. No zero-free strip/half-plane can substitute for the multiplicity-weighted tail `≤δ`.

*Proof.* Strict decrease/continuity of `F` gives uniqueness and `x_0<x_B` because `δ<1`. For `Re x>x_0`, the triangle inequality gives `|F(x)|≤Σ w_n e^{−Re(x)α_n}=F(Re x)<F(x_0)=1`, while `Z=0` would give `|F(x)|=1`. Part (ii) is the definition of `x_B` and monotonicity. Part (iii) restates `F(x_0)/F(x_B)=1/δ`. □

**Remark 2.2 (comparison with report).** report..057 constructed entire two-state/multi-state PF families whose zero-free strip is attained independently of the B° parameter `a` and refuted every `ε>0` single-gap criterion. Theorem 2.1 gives the exact canonical answer for any positive exponential tower: the zero-free half-plane boundary is set by tail `=1`, B° by tail `=δ`; the two constants differ by `1/δ`. It also shows why finite-order/zero-free-only data cannot see `a_*`: the zero-free boundary is `x_0=0.4866…` in the exact Wilson tower below, while B° is at `x_B=9.01085…`.

---

## 3. Exact 2D SU(2) Wilson tuned-box calibration (`PROVED` spectrum; certified computation)

### 3.1 Exact finite-`N` and principal tower

For 2D SU(2) Wilson on an `L×T` torus with spatial cycle `L=2Ns` and temporal extent `Ns` (principal tuning `σ=N²[−log(I_2(β_N)/I_1(β_N))]`), the exact gauge-invariant class-function transfer eigenvalues are (`report/033`, verified here)
`r_j^{(N,s)}=(I_{2j+1}(β_N)/I_1(β_N))^{2Ns}`, `j∈½Z_{≥0}`, multiplicity 1; hence
`sE_{m/2}^{(N,s)}=−2N²s² log(I_{m+1}(β_N)/I_1(β_N))=x A_m(β_N)`, with `x=2σs²`, `A_1=1`, `A_m(β_N):=log(I_{m+1}(β_N)/I_1(β_N))/log(I_2(β_N)/I_1(β_N))`.
As `N→∞`, `β_N→∞` and `A_m(β_N)→m(m+2)/3` (`m≥1`), so the principal box trace is
`Z(x)=Σ_{m≥0}e^{−x m(m+2)/3}`. (3.1)
Equivalently `m(m+2)=(m+1)²−1` gives the exact theta identity
`Z(x)=e^{x/3}(θ_3(0|ix/(3π))−1)/2` (the `−1` removes the `k=0` term; `θ_3=1+2Σ_{k≥1}q^{k²}` with `q=e^{−x/3}`). The lowest excited exponent is `q=x` (`m=1`), so the bare edge criterion is `x≥a_*`; the exact B° threshold is `F(x_B)=δ`, `F(x)=Σ_{m≥1}e^{−x m(m+2)/3}`.

### 3.2 Certified constants (90-digit Decimal; `checks.py` B)

Towers from Theorem 2.1 apply with `w_m=1`, `α_m=m(m+2)/3`, so `F` is entire and `Z` is zero-free on `Re x>x_0`. Certified values:
```
δ            = 1.2207776338377107650351967040531696518757...e-4
a_*          = 9.0108523115021573060907973896759175739148...
x_B (F=δ)    = 9.0108526119211074515233484911863370035563...
x_B - a_*    = 3.0041895014543255110151e-7   (= log M_eff(x_B))
M_eff(x_B)   = 1.0000003004189952712099...  (= δ e^{x_B})
M_eff-1      = 3.0041899527120987e-7 = e^{-5x_B/3}(1+7.39e-10)
x_0 (F=1)    = 0.4865695005863180511254...   (zero-free boundary)
X(a_*) - c   = 3.6670020788767534773e-11 > 0  (B° fails at bare edge q=a_*)
```
`M_eff−1 = e^{−5x_B/3}+O(e^{−4x_B})` is explicit (`m=2` difference `5/3`, `m=3` difference `4`), and `x_B−a_* = log M_eff = δ^{5/3}(1+O(δ^{5/3}))`. The exact threshold `s_* = sqrt(x_B/(2σ))`; for `σ=1`, `s_*=sqrt(x_B/2)=2.122598950805…`.

**Counterexample statement (exact 2D SU(2) Wilson, not 4D):** at `x=a_*` (i.e. `s=sqrt(a_*/(2σ))`), `Z` is entire and zero-free on the whole half-plane `{Re x>x_0}` with `x_0=0.4866<a_*=9.0109`, and the bare gap criterion `q=x=a_*` is satisfied with equality, yet `Σ_{m≥1}e^{−a_* m(m+2)/3}=F(a_*)>δ` and `X(a_*)−c=3.667×10^{-11}>0`. Adding the exact multiplicity term fixes the ledger: `x_B=a_*+log M_eff(x_B)`.

### 3.3 Exact finite-`N` thresholds and adaptive Bessel truncation (certified table)

For `σ=1` and `N=4,8,16,32`, solve `N²[−log(I_2(β_N)/I_1(β_N))]=1` with positive power series `I_n(β)=Σ_{k≥0}(β/2)^{n+2k}/[k!(n+k)!]` truncated when the next-term geometric majorant is `<10^{-85}` (all terms positive; tail ratio decreases monotonically in `k`). Then solve `Σ_{m=1}^{6}e^{−x A_m(β_N)}=δ`; the omitted `m≥7` tail is bounded by `e^{−x A_7}/(1−e^{−xΔ_7})` with `A_7(β_4)=20.8122…`, hence `<10^{-81}` at `x≈9` (`checks.log` prints `A_7(β_4)`, `A_8(β_4)`). Results:
```
N     beta_N                 x_N*(σ=1)             s_N*=sqrt(x_N*/2)
4     24.49420980318559...    9.010852617521848...  2.122598951465143
8     96.49866343588370...    9.010852612252767...  2.122598950844550
16    384.4996723510949...    9.010852611941586...  2.122598950807899
32    1536.499918487200...    9.010852611922384...  2.122598950805637
∞                             x_B=9.010852611921107  s_*=2.122598950805...
```
`x_N^*−x_B` equals `5.60×10^{-9}, 3.32×10^{-10}, 2.05×10^{-11}, 1.28×10^{-12}`; ratio successive `16.9,16.2,16.05`, confirming the proved `O(N^{-4})` asymptotic (report Theorem A) and convergence from above. Each finite-`N` trace is also zero-free on `{Re x>x_{0,N}}` by Theorem 2.1 applied to the positive weights `e^{−xA_m}`.

**C06 adaptive-truncation interface.** The Bessel-tail majorant used here is the exact one-dimensional additive majorant: for `β≥β_N`, `I_n` series has all positive terms and term ratio `ρ_k=(β/2)²/[(k+1)(n+k+1)]` decreasing in `k`; once `ρ_k<1`, the remainder after `K` is `≤t_K ρ_{K+1}/(1−ρ_{K+1})`. In the tuned tower, for `m≥7` the exponent `x A_m(β_N)≥(m(m+2)/3)x−O(m³/β_N)` grows quadratically in `m`, so the character-tail majorant is super-exponential; no truncation error affects the table above. This is the finite-2D instantiation of the C06 engine; the 4D extra-dimensional character tail remains open.

---

## 4. 4D massive free SU(2) gluon benchmark (`NUMERICAL` with rigorous lattice tail bound)

On the principal aspect-2 box `(2T)^3×T` with physical mass `m` and `M:=mT`, the exact free-gas transfer trace for 6 massive vector modes (3 adjoint colours × 2 polarizations, nonzero momenta) is
`X_T(M)=6Σ_{n∈Z³∖{0}}−log(1−e^{−ε_n})`, `ε_n=√(M²+π²|n|²)`. (4.1)
Equation (4.1) is exactly `log Tr R_T^T` for a tensor product of free bosonic oscillators; its excited spectrum is multiparticle (`E_1` is the lowest single-particle energy `ε_1/T`).

Certified evaluation (`checks.py` D): sum all `|n|_∞≤20`; tail `|n|_∞>m` bounded by `12·Σ_{m≥21}(24m²+2)e^{−√(M²+π²m²)} +` geometric remainder (rigorous count `#{|n|_∞=m}=24m²+2`, `|n|≥m`), `<10^{-24}` at `M≈14`. Results:
```
M_* = solution X_T(M_*)=1/8192 = 14.19973478310920662979...
X_T(M_*) - c = -1.40e-23 (numeric; rigorous tail < 6.59e-25)
q = T E_1 = sqrt(M_*^2+pi^2) = 14.5431108196193989556...
q - a_* = 5.5322585081172416495... = log M_eff
M_eff = δ e^q = 252.7140236529343859...
lowest single-particle shell (36 states): 36 e^{-q} = 1.7390406e-5 = 0.14246 δ
single-particle theta_1 = 0.99993886063089 δ; multi-particle theta = 7.4637574e-9
```
At `M=13.9`, `X_T=1.5981011293×10^{-4}>1/8192` while `q=14.2506001418`, `q−a_*=5.23974783>0` (`M_eff=188.62`): a 4D reflection-positive free massive theory with a large single-particle gap satisfying the bare criterion yet failing `B°`. The true threshold `τ m_phys=14.1997…` exceeds the naive `a_*=9.01085…` by `5.19`, and `q` exceeds `a_*` by `5.53`; the gap is entirely the 36-fold lowest shell plus thermal multiparticle entropy (`log M_eff=5.53`). This is a solvable benchmark, not interacting Wilson; it shows quantitatively why the entropy-corrected criterion is the correct one and why `τ m_phys≥a_*` is not a valid substitute.

---

## 5. Actual 4D SU(2) Wilson: conditional theorem and exact obstruction map

Let `(P)_s` be principal spectral convergence at fixed physical time `s` (`PRINCIPAL_BOX_ATTACK` §1.2; `OPEN` for 4D SU(2)). Under `(P)_s`, the continuum excited spectrum `0<E_1(s)≤E_2(s)≤…` exists with finite multiplicities and `E_j^{(N,s)}→E_j(s)`, so `X_N(s)→X_cont(s)=log(1+Σ_j e^{−sE_j(s)})` and the exact identity (1.1) becomes
`X_cont(s)≤c ⇔ q_∞(s):=sE_1(s) ≥ a_*+log M_eff,∞(s)`. (5.1)
Under `(P)_s` for all `s`, `(B_tun) ⇔ ∃s>0: X_cont(s)<c` (`PROVED-CONDITIONAL`, as in `BTUN_SUFFICIENT`/`EFFECTIVE_HAM`).

**Conditional positive theorem (`PROVED-CONDITIONAL`).** Suppose at one box `s>0`: `(P)_s` holds, the continuum spectrum has uniform gap `E_j(s)≥m>0`, and density `N_s(E)≤A e^{γE}` with `0≤γ<s`. Then (by (1.2) and convergence) `X_N(s)≤c` for all large `N` whenever
`(s−γ)m−log(A/(1−γ/s)) ≥ a_*`; (5.2)
hence `(B_tun)` holds. All inputs `(P)_s`, gap `m>0`, and a uniform density bound for actual 4D SU(2) Wilson are `OPEN` and amount to the weak-coupling crossover/IR wall.

**Exact necessary consequences for actual Wilson (finite `N`, no hypothesis).** If any box `(T_0,β_N)` satisfies `X≤c`, then its ordered dimensionless energies obey `sE_j≥log(j/δ)` and `M_eff=δ e^{q}` is exact; if the seven flux bottoms are degenerate, `sE_flux≥log(7/δ)`. If `(B_tun)` fails, then for every `t_0>0` and every `N_0` there exists `N≥N_0` such that for all `T_0∈[3,Nt_0]`, `Σ_j e^{−sE_j(T_0;β_N)}>δ`; this is a precise negation, not a counterexample.

**Obstruction bundle (what cannot prove `(B_tun)`).**
- Zero-free strips/half-planes: Theorem 2.1 and the exact 2D SU(2) Wilson calibration (`x_0=0.4866`, `x_B=9.01085`, entire zero-free half-plane, bare edge fails at `a_*`).
- Bare single-gap criterion `q≥a_*+ε`: report..057 rank-`d` positive PF families for every `ε>0` with `d>1+e^ε`; here the exact 2D Wilson tower gives `M_eff−1=δ^{5/3}+…`, and 4D free gas gives `q−a_*=5.53` at threshold / fails at `M=13.9` with margin `5.24`.
- Reflection positivity + exact slice factorization alone: massless free Maxwell (4D) fails all boxes (`report`/`B_ALONG_TUNING`); 2D SU(2) Wilson with `σ_N→0` fails `(B_tun)` for every `s>0` (exact 2D gauge theory; report §2.4.2/§3.4); 4D free massive gas fails at fixed `M<M_*`.
- Strong-coupling/fixed-box input: v4 Prop. 108 gives `liminf_{β→∞}X(T;β)≥log2` for fixed `T`; base box must grow (`T_0∼Ns`).

**Actual-Wilson verdict.** No actual 4D SU(2) Wilson `(B_tun)` proof or refutation follows from these lower-dimensional/abstract results; `(B_tun)`, `(P)`, gap/density, and Smith `E` remain `OPEN`.

---

## 6. Red-team audit and reproducibility

- **Constants audited:** `c=1/8192=1.220703125e-4`; `δ=e^c−1=1.2207776338377107650…e-4` (not the stale 1.220777633836878e-4); `a_*=9.010852311502157306…` (not the 8.4e-13-rounded `…1503`); `log(7/δ)=10.956762460557470611…`; `log8192−a_*=6.10357771317e-5=1/16384+6.209e-10`. Verified to 75-90 digits in `checks.py` A/B/E.
- **2D checks:** finite-`N` Bessel power series positive-term truncation with explicit geometric remainder `<10^{-85}`; `x_B` solved by 400-step bisection with tail bound `8.9e-631`; `x_0,F(x_B),M_eff` residuals `<1e-75`; `X(a_*)−c` sign positive `3.667e-11`; finite-`N` thresholds monotone from above with `O(N^{-4})` ratios.
- **4D free-gas checks:** lattice shell enumeration up to `|n|_∞≤20`; rigorous max-norm tail bound `<6.59e-25` at threshold; reproduce `M_*=14.1997347831`, `M=13.9` failure. `M_*` reproduces report/`X_PINNED_BOX` value `14.1997`.

**Labels (final):** Theorem 1, Theorem 2.1, staircase/flux bounds, exact 2D theta tower & constants, finite-`N` Bessel truncation bounds: `PROVED` (2D calibration and exact 2D tower; finite-`N` table `NUMERICAL` with rigorous `PROVED` tail bounds). 4D free-gas threshold and `M_eff`: `NUMERICAL` with rigorous tail majorant. Conditional 4D Wilson sufficiency: `PROVED-CONDITIONAL` on `(P)_s`+gap+density. Actual 4D SU(2) Wilson `(B°)`/`(B_tun)`: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
