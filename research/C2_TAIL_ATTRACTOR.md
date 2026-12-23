# report - E1 Exploit-Recent: Opening 29 (`c_2^∞ = B_L`, history, tail attractor)

**Slot:** report (E1 Exploit-Recent, Opening 29) · **Wave:** report · **Snapshot:** 2026-12-23 ~10:55 IST
**Labels (strict):** `PROVED` = exact algebra/arithmetic or complete proof here; `EXACT-CERTIFIED` = rational interval enclosure with explicit remainders; `PROVED-CONDITIONAL` = from explicitly named inputs; `NUMERICAL` = finite float testbed only; `COUNTEREXAMPLE` = explicit model in a stated class; `OPEN`.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** No top-tier/a candidate result, no unconditional `c_2^∞=B_L`, no unconditional history-independence, no proof of `B_eff≤B_L` or `B_eff=B_L`, no Smith `E`, no mass gap. All new positive statements below are finite-dimensional/local/exact or conditional on the inherited audited inputs; all new counterexamples are in explicitly stated ansatz/model classes, not 4D Yang-Mills.

2. **Inherited reduction (audited, unchanged):** under the Smith/Balaban readings plus the report repair `(SI+)` (step-homogeneity of the pure-background vertex/covariance functional `c_{2,k}≡c_2`), the tail dynamics contracts to `R_*^G=(I-\mathcal L)^{-1}G`, and the single uncomputed tuning constant is
   `B_eff=c_2(R_*^G)=c_2^0+L(R_*^G)+Q(R_*^G)`.
   `B_eff-B_L` is scheme-invariant (an earlier working report Lemma 1); upper tuning holds iff `B_eff≤B_L`, two-sided normal-form pinning iff `B_eff=B_L`. Evidence: `research/C2_RG.md`, `C2_UNIFORM.md`, `C2_ATTRACTOR.md`, `C2_TAIL.md`, `SHOOTING_ERROR.md`; `the working archive`, `report/REPORT.md`, `report/REPORT.md`, `report/REPORT.md`, `report/REPORT.md`, `report/REPORT.md`. report global survey confirmed no external theorem supplies `B_eff≤B_L` or 4D weak-coupling estimates (`the working archive` §7). Opening-29 sibling files `report..258,260,261` were skeletons/in-progress at this snapshot; no overlap with the results below.

3. **Four new rigorous/model-class deliverables (details in §2):**
   - **Tail invisibility (`PROVED`, exact rational local plaquette; NEW):** for stationary gauge-invariant Wilson tails `O=f(S_W)` in the `m²=1` one-plaquette model, `f(s)=O(s^3)` gives `L=Q=0`; explicitly `c_2(τ;S_W^3)≡c_2(τ;S_W^4)≡c_2^pure=1507/6144` (verified by exact `Fraction` Wick arithmetic; generalizes the earlier `Q(S_W^2)=0` identity). Nonzero gauge-invariant tails need not feed `c_2` at all.
   - **C^∞ flat all-orders Taylor counterexample (`COUNTEREXAMPLE` in C^∞ block-map class; `PROVED` optimality in real-analytic class; NEW):** the maps `f_θ(v)=v/2+1+θ e^{-1/v}` (`f_θ(0)=1`, flat perturbation) are contractions on a common tube `[0,3]`, have **identical Taylor series at `v=0` to all orders**, yet `v_*(+1/20)=2.0615655…` and `v_*(-1/20)=1.9402733…` yield `B_eff(+1/20)=0.18769155 > B_L(13)` and `B_eff(-1/20)=0.11188393 < B_L(13)` (certified rational straddle). In the real-analytic class no such all-orders pair exists (identity theorem), so the finite-`M` jet obstruction is sharp.
   - **Refined shooting asymptotic / finite limit constant (`PROVED` for the exact linear-feedback recurrence; `PROVED-CONDITIONAL` on `(A-RG)`; NEW):** the `O_h(1)` in `e_N=(B_eff/A_L)\log N+O_h(1)` can be replaced by a **finite limit constant** `C_h(B_eff)` independent of the initial tail; explicit linear-model table `dev_N→99.1381…` and leading formula `h+(B/A)\log(A/h)-B(B/A+1/2)/(A h)+O(1/h^2)` accurate to `5.9×10^{-4}` at `h=100`.
   - **Forcing/tail phase diagram (`PROVED` summation-by-parts + slow/log-oscillatory asymptotics; `NUMERICAL` tables; NEW):** the weighted shooting sum `W_N[Δ]=\sum_{m=1}^N Δ_{N-m}/(h+A_L m)` is bounded by `2M/h` whenever partial sums of `Δ` are bounded by `M` (e.g. `(-1)^j`, `\cos ωj`), bounded-nonconvergent at `Δ_j=\cos(\omega\log(j+2))/\log(j+2)`, log-power divergent for `Δ_j=(\log j)^{-q}`, `q<1`, boundary-constant for `q=1`, and slowly vanishing for `q>1`. Exact-shooting checks confirm `Δe_N=W_N+O(1/N)` to `<5.4×10^{-4}`.

4. **Public submission:** `the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/W37_259_C2_TAIL_ATTRACTOR.md` (see §6 for status). `the public repository` was not edited.

---

## 1. Exact setting, inherited objects, and scope audit

### 1.1 Constants and scheme covariance (`PROVED` / `EXACT-CERTIFIED`)

With `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, `A_L=c_G\log L`, `B_L=c_*\\log L`:
`c_G²γ_2=c_*` (`121/9·51/121=17/3` in π-symbolic rationals) and `B_L/A_L=17/(11π²)`.

Exact `Fraction` interval arithmetic (Machin π, atanh log series with explicit remainders; §1 of `w37_259_checks.py`, independent reimplementation of the method credited to report) certifies (`EXACT-CERTIFIED`, `table_constants.csv`):

| L | `A_L=c_G log L` | `B_L=c_* log L` |
|---:|---|---|
| 3 | `[0.408146557323,0.408146557324]` | `[0.063910560808,0.063910560809]` |
| 5 | `[0.597923899050,0.597923899051]` | `[0.093627279278,0.093627279279]` |
| 7 | `[0.722927038400,0.722927038401]` | `[0.113201181337,0.113201181338]` |
| 13 | `[0.952906917895,0.952906917896]` | `[0.149213105997,0.149213105998]` |
| 25 | `[1.195847798102,1.195847798102]` | `[0.187254558556,0.187254558556]` |

(Displays rounded; CSV stores exact Fraction endpoints, widths `<3×10^{-30}` for `c_G,c_*` and `<10^{-29}` for `A_L,B_L`.)

### 1.2 Inherited logical chain (`QUOTE`/audited, not re-proved for 4D Wilson)

- `(B3)(b)`/Smith: `W(g,U,B)=g^{-2}\mathcal V_U(gB)+\mathcal W_U(gB)`, `\mathfrak W_{A,n}=V_{A,n+2}+\mathsf W_{A,n}`, parity `(-1)^n`; old tail enters `c_2` only via `a_i,q_{ij}` (first/second `B`-derivatives at background). Exact 23-pairing Wick formula `z_2=qC+\frac18rK+\frac12aaC+\frac16avK+\frac1{72}vvC^3` (`C2_RG` §0-2; `WILSON_C2`; `SHOOTING_ERROR` §3).
- Quadratic tail law `c_2^{(N)}(j)=c_2^{loc}(V_j)=c_2^0+L(V_j)+Q(V_j)`, `L(O)=D_2[q^O C+\frac16 a^O v K]`, `Q(O)=D_2[\frac12 a^O a^O C]` (`C2_TAIL` (0.2)).
- Gaussian-determinant cascade `V_\infty=(I-M_0)^{-1}R_G`, `c_2^\infty=c_2^{loc}(V_\infty)` conditional on `(S),(L),(LIN)` (`C2_UNIFORM` Theorem §3.2); nonlinear `O(1/u)` feedback and `g^2`-suppressed forcing change only `O_h(1)`, not the log coefficient (`C2_UNIFORM` §5; an earlier working report Lemma 4 and §3.3).
- Scheme covariance `B_eff-B_L` invariant under tangent-to-identity, log-transported, and tail-coboundary changes (an earlier working report `C2_ATTRACTOR` Lemma 1).
- report repair: `(SI)` alone does not fix `c_{2,k}` across steps; add `(SI+)` (`c_{2,k}≡c_2`) for Theorem T / `B_eff` universality. an earlier working report recaps T1/T2/T3 split; literal pointwise original-coordinate `(E1)` is strictly stronger and transient-obstructed (an earlier working report, an earlier working report, an earlier working report).
- Actual Wilson remains `OPEN` at `(LIN)`/`(O4c)`/`(LOC2*)`, tail contraction for actual nonlinear map, `(SI+)` for actual step map, and the single inequality `B_eff≤B_L`/`=B_L`.

### 1.3 External scope check (`FACT`/`QUOTE` from report, not re-proved)

- **Goldstein-Guevara 3D abelian Higgs / scalar QED3** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0): rigorous 3D gauge-Higgs continuum limit + Hardy gap + nontrivial 4-point in a deep Higgs-phase window, with a 396-file Lean formalisation (no sorry, standard axioms; reuses `balaban-lean`). It is **not pure 4D Yang-Mills**; its renormalisation is Higgs-phase block averaging with no two-loop `c_2`/`B_L` tuning-attractor statement. It supplies no theorem or constant for `B_eff≤B_L`; only methodological context (block-average RG + OS→gap + non-free four-point).
- **an external public claim October package** (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0), **Alpöge-Sussman** (`ethanwsussman/Yang--Mills-LLM-experiment`, no licence - cite only), **Shoal** issues #8/#11, **Francescato** 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2`, **rStation** 20 AI preprints, **arhancanli** WIP (no licence; cite only), **da Silva Jr**, **Smith** Zenodo 24094979: per report §7, none provides a verified 4D weak-coupling estimate closing `c_2`, `(H1)/(H2)/(P)`, or the mass gap. We did not use any unlicensed material.

---

## 2. New results

### 2.1 Tail invisibility: stationary Wilson polynomials of order ≥3 do not feed `c_2` (`PROVED`, exact local model; **NEW**)

**Model and exact check.** Same one-plaquette SU(2) Wilson model with two background components on links 0 and 2, regulator `m^2=1`, exact mixed background jet through total matrix order 6, exact covariance jet `C_A=(H_2(A)+I)^{-1}`, exact rational Gaussian moments (`w37_259_checks.py` §2; independent reimplementation of report §4.2 machinery). Computed exact `Fraction` results (`table_plaquette_tails.csv`):

| tail `O` | `L(O)` | `Q(O)` | meaning |
|---|---:|---:|---|
| `S_W` | `-167/384` | `1/8` | reproduces report / report |
| `S_W^2` | `5/8` | `0` | reproduces report; positive linear feedback |
| `S_W^3` | **`0`** | **`0`** | **NEW: c_2-invisible** |
| `S_W^4` | **`0`** | **`0`** | **NEW: c_2-invisible** |

and `c_2^pure=1507/6144` (identical checks pass; 35 PASS total).

**General statement (`PROVED`, local stationary Wilson class).** Let `S_W(A,B)` be the pure Wilson action near the trivial connection. Since `S_W(A,B)=O(|A|^2+|A||B|+|B|^2)` and its linear-`B` part satisfies `S_{W,1}(A,B)=O(|A||B|)` (trace cyclicity: no linear `B` term at `A=0`), for a stationary polynomial tail `O=f(S_W)` with `f(s)=O(s^2)` the tail coefficients obey `a^O(A)=O(|A|^3)` and `q^O(A)=O(|A|^2)`. Hence:
- `Q(O)=D_2[\frac12 a^O_i a^O_j C_{ij}]=0` for all `f(s)=O(s^2)` (the report stationary identity, extended);
- if `f(s)=O(s^3)`, additionally `q^O(A)=O(|A|^4)`, so `L(O)=D_2[q^O C]=0` and `Q(O)=0`; by the exact quadratic tail law `c_2(\tau)=c_2^pure+\tau L+\tau^2 Q` one has `c_2(\tau)\equiv c_2^pure` for every `\tau`.

**Consequence and limits.** The map from gauge-invariant stationary Wilson tails to the `c_2` feedback coefficient has a nontrivial kernel containing `S_W^3,S_W^4,\ldots`; "nonzero old tail" is weaker than "nonzero `\Delta_j`". This is a four-link one-plaquette regulator model, **not** Balaban's 4D block covariance and not a statement about actual generated old actions. `OPEN` for actual 4D Wilson.

### 2.2 C^∞ flat all-orders Taylor counterexample; real-analytic optimality (`COUNTEREXAMPLE` + `PROVED`; **NEW**)

**Real-analytic-class optimality (`PROVED`).** Fix a tube `[0,3]` containing `0` and the attracting fixed point. If two real-analytic tail maps `f,g` on a connected complex/real-analytic neighbourhood of `[0,3]` have identical Taylor series at `0`, the identity theorem gives `f≡g`; hence their unique fixed points and `B_eff=B_0+\ell v_*` coincide. Thus the inherited finite-`M` jet obstruction (report, report, report: for every finite `M`, some analytic pair agrees to order `M` and has opposite tuning) **cannot be upgraded to an all-orders obstruction in the real-analytic class**. Any all-orders counterexample must leave real-analyticity at the pure point (C^∞/non-analytic or singular).

**C^∞ construction (`COUNTEREXAMPLE` in the stated C^∞ block-map class).** Let
`f_\theta(v)=\tfrac12 v+1+\theta e^{-1/v}` for `v>0`, `f_\theta(0)=1`, with `\theta\in[-1/20,1/20]`.
1. **Flat perturbation (`PROVED`):** `e^{-1/v}` is C^∞ at `0^+` with all derivatives `0`; the recursion `P_0=1`, `P_{k+1}(w)=w^2(P_k(w)-P_k'(w))` gives `f_\theta^{(k)}(v)=e^{-1/v}P_k(1/v)` with integer polynomial `P_k` (checked symbolically `k=0..8` in `w37_259_checks.py` §5), so all `f_\theta` have the **same Taylor series at 0 to all orders** (`f(0)=1,f'(0)=1/2,f^{(k)}(0)=0` for `k≥2`).
2. **Common invariant tube and contraction (`PROVED`):** `f_\theta'(v)=\tfrac12+\theta e^{-1/v}/v^2`. On `(0,3]`, `\max e^{-1/v}/v^2=4e^{-2}` at `v=1/2`; using `e^2>4`, `|\theta|4e^{-2}<1/2`, so `f_\theta'\in(0,1)` on `[0,3]`; `f_\theta(0)=1`, `f_\theta(3)\le 2.5+0.05<3`, so `[0,3]` is invariant and there is a unique attracting fixed point `v_*(\theta)\in(1,3)`. Monotonic comparison `f_\theta(v)-f_{\theta'}(v)=(\theta-\theta')e^{-1/v}` gives `v_*(1/20)>v_*(0)=2>v_*(-1/20)`.
3. **Opposite tuning sides with rational certificate:** let `\ell=5/8`, `L_b=149213105997/10^{12}` (certified inside the `B_L(13)` interval `[L_b,L_b+10^{-12}]`), `B_0=L_b-2\ell`, and `B_eff(\theta)=B_0+\ell v_*(\theta)=L_b+\ell(v_*(\theta)-2)`. Numerically (`table_flat_counterexample.csv`): `v_*(1/20)=2.061565517018`, `v_*(-1/20)=1.940273316564`; `B_eff(+1/20)=0.187691554 > B_L(13)` and `B_eff(-1/20)=0.111883929 < B_L(13)`. Crude rational root bounds `v_*(1/20)-2\in(0.04,0.12)`, `v_*(-1/20)-2\in(-0.12,-0.04)` (from `y=\pm 0.1e^{-1/(2+y)}`) give `B_eff(+1/20)\ge L_b+0.025=0.174213106>B_L(13)` and `B_eff(-1/20)\le L_b-0.025=0.124213106<B_L(13)`, an exact rational straddle against the certified `B_L(13)` interval.

**Scope (`COUNTEREXAMPLE` only).** This refutes any claim that *all-order Taylor data at the pure point* decide `B_eff≤B_L` in a C^∞ tail class; it does **not** assert the actual Balaban/Smith map is non-analytic or has such a flat term. Whether actual 4D Wilson is real-analytic in the relevant tail chart is unverified/`OPEN`; actual `B_eff` remains `OPEN`.

### 2.3 Refined shooting asymptotic: finite limit constant and vanishing initial-history effect (`PROVED` linear; `PROVED-CONDITIONAL` on `(A-RG)`; **NEW**)

**Theorem 2 (linear-feedback limit constant; `PROVED`).** Let `A>0,B\in\mathbb R,h>0`, and define `u_N=h`, `u_{j+1}=u_j-A-B/u_j` (`j=N-1,\ldots,0`) along the exact shooting recurrence with `c_2(j)\equiv B`. Then the limit
`C_h(A,B):=\lim_{N\to\infty}[u_0(N)-AN-(B/A)\log N]`
exists and is finite, with
`C_h(A,B)=h+(B/A)\log(A/h)-B(B/A+1/2)/(A h)+O(1/h^2)`
as `h\to\infty` (for fixed `A,B`). Moreover `u_0-h-AN=B\sum_{j=0}^{N-1}1/u_j` exactly.

*Proof sketch (`PROVED` algebra).* Set `t_j=(A+B/u_j)/u_j`. Since `u_{j+1}=u_j(1-t_j)`, `\log(u_j/u_{j+1})=t_j+t_j^2/2+t_j^3/3+O(u_j^{-4})`, so summing gives
`\log(u_0/h)=A S_1+(B+A^2/2)S_2+(AB+A^3/3)S_3+O(S_4)`, `S_k=\sum_{j<N}u_j^{-k}`.
Telescoping with `G(u)=-1/(Au)+(B+A^2)/(2A^2u^2)` gives `S_2=G(u_0)-G(h)+O(u_0^{-3})=1/(Ah)-(B+A^2)/(2A^2h^2)+O(h^{-3})`; similarly `S_3=1/(2Ah^2)+O(h^{-3})` and `S_4=O(h^{-3})`. Substituting in `S_1` and `u_0-h-AN=BS_1`, then solving `u_0=AN+(B/A)\log N+C_h+O(\log N/N)` gives the displayed constant. ∎
Numerical verification (`NUMERICAL`, `h=100`, `A=A_L(3)=0.4081465573`, `B=B_L(3)=0.0639105608`, `table_shooting_limit.csv`):

| N | `u_0` | `dev_N=u_0-AN-(B/A)\log N` |
|---:|---:|---:|
| 100 | 140.8681474980 | 99.3323806748 |
| 1,000 | 508.4007308414 | 99.1725068815 |
| 10,000 | 4182.0496235107 | 99.1418280936 |
| 100,000 | 40915.5969006408 | 99.1383905610 |
| 300,000 | 122545.0801359844 | 99.1381324853 |

Successive increments shrink by factor `~3` per `10×`; `C_{\rm lead}=h+(B/A)\log(A/h)-B(B/A+1/2)/(Ah)=99.1375383771` differs from `dev_{300k}` by `5.94×10^{-4}` (the expected `O(h^{-2})` correction plus `O(\log N/N)`); the identity `u_0-h-AN=B\sum1/u_j` holds to residual `1.08×10^{-11}` at `N=1000`. The closed backward step `u_j=((u_{j+1}+A)+\sqrt{(u_{j+1}+A)^2+4B})/2` makes the table exact to float rounding.

**Corollary (nonlinear `(A-RG)` limit constant; `PROVED-CONDITIONAL` on `(A-RG)`).** In the report `(A-RG)` chart (`R'=F(R)+\Psi(u,R)`, `u'=u-A-C(u,R)/u+\eta`, `C(u,R)=B_eff+\ell(R-R_*)+\ldots`), the cohomological identity `\ell(\delta_j)=a(\delta_{j+1})-a(\delta_j)+O(u_j^{-1}\log^{M_\psi}u_j)` gives
`\sum_{j<N}\ell(\delta_j)/u_j=a(\delta_N)/u_{N-1}-a(\delta_0)/u_0+\sum_{j=1}^{N-1}a(\delta_j)(1/u_{j-1}-1/u_j)+O(\sum u_j^{-2}\log^M u_j)`.
As `N\to\infty`, `u_0\sim A_LN`, so `a(\delta_N)/u_{N-1}\to0` and `a(\delta_0)/u_0\to0`; every remaining sum converges to a finite `h`-dependent constant. Hence `e_N=(B_eff/A_L)\log N+C_h(B_eff)+o(1)` with `C_h` **independent of the initial tail**; finite-`N` initial-tail dependence is `O_h(1/N)`. This sharpens C2_ATTRACTOR Theorem 1's `O_h(1)` to a limit constant (the linear-model calculation gives its canonical prototype). `B_eff≤B_L`/`=B_L` remains `OPEN` for actual Wilson.

### 2.4 Forcing/tail phase diagram: log divergence, boundary, oscillation, and summation by parts (`PROVED` + `NUMERICAL`; **NEW**)

Let `W_N[\Delta]:=\sum_{m=1}^N \Delta_{N-m}/(h+A_Lm)` be the exact-shooting forcing sum (`SHOOTING_ERROR` (0.3)); `e_N-c_G\gamma_2\log N=O_h(1)+W_N[\Delta]+O_h(1)` with `\Delta_j=c_2(j)-B_L`. (`h=100`, `A=A_L(3)` in numerics; `H=h/A≈245.0`.)

**(a) Bounded partial sums ⇒ bounded response (`PROVED`).** If `|S_j|\le M_0` where `S_j=\sum_{i=0}^j\Delta_i`, summation by parts gives
`W_N[\Delta]=S_{N-1}w_1+\sum_{j=0}^{N-2}S_j(w_{N-j}-w_{N-j-1})`, `w_m=1/(h+A_Lm)`;
since `w_m` decreases and `\sum_{j=0}^{N-2}(w_{N-j}-w_{N-j-1})=w_1-w_N\le w_1\le1/h`,
`|W_N[\Delta]|\le 2M_0/h`.
Consequently:
- `\Delta_j=(-1)^j` has `M_0=1`, `|W_N|\le2/h=0.02`; in fact `W_N=(-1)^NS_N`, `S_N=\sum_{m=1}^N(-1)^m/(h+A_Lm)\to S_\infty=-0.0049960…`, so `W_N` oscillates between two nonzero limits `\pm0.0049960` and does not converge (`NUMERICAL` `max|W_N|=0.00996` over `N\le10^5`). **Boundedness does not imply convergence.**
- `\Delta_j=\cos(\omega j)` has `M_0\le1/|\sin(\omega/2)|`; for `\omega=0.9`, bound `2M_0/h=0.04598`, observed `max|W_N|=0.01611` (`N\le20000`). Rapid zero-mean oscillation is harmless even with `O(1)` amplitude.

**(b) Constant / slow coherent forcing (`PROVED` classification; `NUMERICAL`).**
- `\Delta_j=c`: `W_N=(c/A_L)\log N+O_h(1)` (up to exact harmonic constant `-(c/A_L)\psi(1+h/A_L)`); numerically `W_{10^5}-W_{10^4}=5.588146` matches `(1/A_L)\log((10^5+H)/(10^4+H))=5.588254`.
- `\Delta_j=c(\log(j+2))^{-q}`, `0<q<1`: `W_N=(c/A_L)(\log N)^{1-q}(1+o(1))` (`PROVED` by splitting `m\le N/2` and `m>N/2`; report C2_TAIL §4 gives the same monotone law). Numerically `q=0.5`: `0.445,1.608,3.091,4.399` at `N=10^2,10^3,10^4,10^5`; finite-`H` envelope `(c/A_L)\log(N/H)/(\log N)^q=4.341` matches within `1.3\%`.
- `q=1`: `W_N\to c/A_L` (`PROVED` by the same split; the `h/A` cutoff makes convergence `1/\log N` slow: `0.245,0.657,1.048,1.315` at `10^2..10^5`, envelope `1.279` vs `1/A_L=2.450`; monotone increasing below `1/A_L`). **Boundary value nonzero bounded**, not log divergence.
- `q>1`: `W_N\to0` (`PROVED`; bound on `m\le N/2` is `O((\log N)^{1-q})`, on `m>N/2` is `O((\log N)^{-q})`); numerically `0.143,0.274,0.357,0.394` at `10^2..10^5` because `(\log N)^{1-q}` decays very slowly (envelope `0.377` at `10^5`; asymptotic decrease set in later). Thus `\Delta_j\to0` alone is not enough for quick summability; the exact threshold is `q>1`, with `q=1` the bounded boundary and `q<1` diverging.

**(c) Log-oscillatory forcing (`PROVED` asymptotic; `NUMERICAL`).** For `\Delta_j=(\log(j+2))^{-q}\cos(\omega\log(j+2))` (`\omega\ne0` fixed),
`W_N[\Delta]=\frac{1}{A_L}\cos(\omega\log N)\frac{\log(N/H)}{(\log N)^q}+O((\log N)^{-q})`
(`PROVED` by splitting `m\le N/2`; the derivative `\Delta'_{N-m}=O(1/(N\log^qN))` gives `O((\log N)^{-q})` error, and the `m>N/2` part is `O((\log N)^{-q})`). Hence `q<1`: oscillatory growth `\sim(\log N)^{1-q}`; `q=1`: bounded nonconvergent oscillation; `q>1`: `\to0`. Numerically at `\omega=1.7`, `N=10^5`: predicted envelope×phase `env\cdot\cos(\omega\log N)` vs observed:
`q=0.5`: `3.252` vs `3.256`; `q=1`: `0.960` vs `0.964`; `q=1.5`: `0.283` vs `0.285` (all `<0.5%`; `table_forcing_frontier.csv`). This extends report's monotone log classification to signed log-oscillatory and rapid periodic classes: **the log coefficient is controlled by slow coherent forcing near `j=N`, while bounded-partial-sum oscillation cancels it; `q=1` is the exact bounded frontier for sign-coherent log tails.**

**(d) Exact-shooting confirmation (`NUMERICAL`).** Backward exact shooting with `c_2(j)=B_L+\Delta_j` (`u_j` solves `u_j^2-(u_{j+1}+A)u_j-c_2(j)=0`) at `N=5000` gives `(u_0(\Delta)-u_0(0))-W_N[\Delta]`:
alternating `\Delta_j=(-1)^j`: `-5.35×10^{-5}`; slow `\Delta_j=(\log(j+2))^{-3/2}`: `-3.49×10^{-4}`; consistent with `O(1/N)` exact-shooting error. No 4D Wilson claim is made.

---

## 3. Status ledger

| Statement | Status | Witness |
|---|---|---|
| Exact 23-pairing Wick formula; quadratic tail law; stationary `Q(S_W^2)=0`; `S_W` `L=-167/384,Q=1/8`; `S_W^2` `L=5/8` | `PROVED` local model (`QUOTE` Smith inputs) | inherited `C2_RG`, `C2_TAIL`; reproduced independently in §2 / `checks.log` |
| **NEW:** `L(S_W^3)=Q(S_W^3)=L(S_W^4)=Q(S_W^4)=0` in exact `m²=1` plaquette model; general `f(S_W)=O(S_W^3)` tail invisibility to `c_2` | `PROVED` (exact rational local model + degree proof) | §2.1, `table_plaquette_tails.csv` |
| **NEW:** real-analytic all-orders Taylor identity ⇒ `B_eff` determined (finite-jet obstruction optimal in analytic class) | `PROVED` | §2.2 |
| **NEW:** C^∞ flat counterexample `f_\theta(v)=v/2+1+\theta e^{-1/v}`: identical all-orders jets, common contracting tube, `B_eff` straddles `B_L(13)` with rational certificate | `COUNTEREXAMPLE` in C^∞ model class | §2.2, `table_flat_counterexample.csv` |
| **NEW:** linear-feedback exact shooting limit constant `C_h(A,B)` finite; leading formula & table; nonlinear `(A-RG)` limit constant independent of initial tail | `PROVED` (linear) / `PROVED-CONDITIONAL` on `(A-RG)` | §2.3, `table_shooting_limit.csv` |
| **NEW:** summation-by-parts bound `|W_N|\le2M_0/h`; slow/log-osc/rapid forcing phase classification (`q<1` growth, `q=1` boundary, `q>1` decay; bounded partial sums harmless) | `PROVED` + `NUMERICAL` | §2.4, `table_forcing_frontier.csv` |
| Certified rational intervals `A_L,B_L` `L=3..25`, `c_G`, `c_*`, `B_L/A_L=17/(11π²)` | `EXACT-CERTIFIED` | §1.1, `table_constants.csv` |
| Scheme covariance `B_eff-B_L`; report `(SI+)` repair; T1/T2/T3 split | inherited `PROVED`/`PROVED-CONDITIONAL`/`COUNTEREXAMPLE` local | `C2_ATTRACTOR`, `report/239/242/244` |
| Actual 4D SU(2): `(LIN)`, `(O4c)/(LOC2*)`, `(SI+)`, tail contraction, `B_eff` value/sign, `B_eff≤B_L` (T1), `B_eff=B_L` (T2), literal `(E1)` (T3) | `OPEN` (no actual Wilson theorem) | §4 |
| Smith `E`, v4 `(P)`, `(H1)`, `(H2)`, `BP_loc`, mass gap, Clay | `OPEN` | untouched |

---

## 4. Open / blockers (explicit)

1. **Actual Wilson coefficient (`OPEN`, central):** evaluate or bound `B_eff=c_2^0+L((I-M_0)^{-1}R_G)+Q((I-M_0)^{-1}R_G)` for the actual Balaban/Smith straight-path block map: compute `R_G` (Gaussian determinant source) and `M_0` (linearized `g=0` transport) uniformly in step/history/torus, then decide `B_eff≤B_L` or `B_eff=B_L`. The local plaquette computations in §2.1 are a four-link mass-regulated model, not the 4D block covariance; `c_2^pure=1507/6144`, `B_eff(S_W/S_W^2)` straddle in report, and the C^∞ counterexample are not 4D Wilson evidence.
2. **Step-homogeneity `(SI+)`** (`c_{2,k}≡c_2`) and the uniform-in-history/torus localized activity/readings (`(O4c)`, `(LOC2*)`/`(OP)+(ACT)`) are unproved for the actual printed map; without them Theorem T's single step-independent `B_eff` fails in the report step-dependent Gaussian model.
3. **Analyticity/global attractor:** the C^∞ §2.2 counterexample shows all-orders Taylor data at the free point fail unless the actual map is real-analytic on a tube containing both `0` and the attractor `R_*`; the latter is unverified/`OPEN` for the actual infinite-dimensional tail chart. Real-analytic full-germ identity, if established, would make finite-jet data sufficient in principle, but no actual all-order computation exists.
4. **External lower-dimensional results do not transfer:** Goldstein-Guevara scalar QED3/3D abelian Higgs (Higgs phase, Hardy gap, Lean) and Francescato 3D SU(2) are adjacent-dimensional; neither supplies a 4D weak-coupling `B_eff` or `(H2)` bound. report §7 stands.
5. **Literal pointwise `(E1)`** remains strictly stronger than normal-form/averaged bounds and is transient-obstructed in the exact block-map model class (`report/239/242`); only T1/T2 are natural targets conditional on `B_eff` input.

---

## 5. Reproducibility and check inventory

From `[redacted]/yang-mills/the working archive`:

```sh
python3 w37_259_checks.py
```

Pure Python 3 stdlib (`fractions`, `decimal`, `math`, `csv`); no network, no third-party imports, no reads/writes outside this slot. Output `checks.log` and `run_stdout.log` end `SUMMARY: PASS=35 FAIL=0`. Checks cover:
- certified `Fraction` intervals for π/log/c_G/c_*/A_L/B_L and exact `17/3` rational identity (8 checks);
- exact rational single-plaquette Wick computation: `c2^pure=1507/6144`, `S_W,S_W^2` inherited values, new `S_W^3,S_W^4` invisibility `L=Q=0` (8 checks; ~13 s);
- linear-feedback limit constant table (`N=100..300000`), leading-formula agreement, convergence, exact identity (3 checks);
- forcing frontier: constant, slow `q=0.5,1,1.5`, log-oscillatory `q=0.5,1,1.5` phase-envelope matches, rapid cosine bound, alternating two-limit bound, exact-shooting agreement (13 checks);
- C^∞ flat derivatives polynomial recursion, contraction margin, fixed points, exact rational `B_L(13)` straddle (6 checks).

**Limits.** All float tables are finite-dimensional illustrations, not simulations of 4D SU(2) Wilson. Exact rational plaquette numbers are local four-link mass-regulated algebra, not Balaban block averages. The C^∞ and forcing/limit-constant models are exact statements in their stated abstract classes; no actual 4D Wilson counterexample or theorem is claimed.

---

## 6. Public submission status

Submission command (from `[redacted]/yang-mills`, `--theme existence`; `the public repository` never edited):

```sh
python3 the release process/submit_public.py --wave report --slot report \
  --title "report tail attractor, forcing frontier, invisible Wilson tails" \
  --summary "Opening 29: exact tail invisibility S_W^3, C^infinity all-orders jet counterexample, shooting limit constant, forcing phase diagram; actual B_eff<=B_L OPEN" \
  --theme existence --src the working archive --dest research/W37_259_C2_TAIL_ATTRACTOR.md \
  --results-note "Exact local S_W^3 tail invisibility, C^infinity flat all-orders Taylor counterexample, finite shooting limit constant, and forcing phase diagram (35 checks); 4D Wilson B_eff<=B_L remains OPEN."
```

Status: see final slot reply / inbox path (`integration/inbox/W37__W37-259__...`); integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, manual commit, and push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
