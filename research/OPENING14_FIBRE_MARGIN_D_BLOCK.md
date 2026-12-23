# report - S Scout: Opening 14 (R2 fibre margin α_D and λ_min(D_block))

**Slot:** report (`S Scout`, Opening 14) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` marks a cited result not re-derived here.

---

## 0. Verdict at a glance

1. **Exact object and reduction (`PROVED`).** With fine cube Dirichlet form `L'=n'^{-4}Σ_x(I−P'_x)` decomposed on `H=H_c⊕H_v` (`Q=E[·|c]`, `P=I−Q`), the vertical/fibre operator is `D_block=P L'P|_{H_v}`. Its inverse norm is the fibre margin `α_D:=‖D_block^{-1}‖=1/λ_min(D_block)`. The exact H2 Schur threshold is `λ_min(S_V)` with `S_V=D_block−C^*A^{-1}C⪯D_block`, so `λ_min(S_V)≤λ_min(D_block)` and `α_D≤C_A^{min}`. Thus a uniform lower bound on `λ_min(D_block)` is a **strictly weaker, conservative sufficient** fibre margin, not equivalent to the exact H2 `(A)` constant. Restricting any split inequality `S(n',n;C_A,C_B)` to vertical functions gives the exact lower bound `λ_min(D_block)≥1/C_A` (`PROVED` algebra, §1).
2. **Product-Haar baseline (`PROVED`).** At `β_W=0` on any compact group, any dimension, any torus and `n'≥2`: `λ_min(L'|_{1^\perp})=λ_min(D_block)=1` with exact eigenfunctions from a single fine link (e.g. `ReTr U_e` minus its mean, or `He_m` of one fine Gaussian variable), eigenvalue `1`. This is independent of volume/aspect and saturates `α_D=1`.
3. **Gaussian chaos `m≤4` exact (`PROVED` + exact numeric checks).** In the local product-Gaussian pair model of report/088/089/135, the **full exact `D_block` spectrum** in Hermite chaos degree `m` is:
   - `m=1`: `{1}`;
   - `m=2`: `{1, 1+1/(2n')}`;
   - `m≥3`: `{1, 1+2^{1−m}/n', 1+1/n'` with multiplicity `m−2}`.
   Hence `λ_min(D_block)=1` for every `m≥1` and every `n'`, with exact eigenvector `He_m(φ_0)−He_m(φ_1)` (vertical by `φ_0↔φ_1` symmetry at fixed `c=(φ_0+φ_1)/√2`). Numerics reproduce all spectra to ≤`2.2×10^{-16}` for `m=1..4`, `n'=2,4,8,16,64` (`checks.py §A`).
4. **Massive scalar first-chaos Gaussian (`NUMERICAL`, exact alias formula).** On finite periodic tori, `D_block` is diagonal/compressed per coarse momentum. Tables:
   - 1D: `λ_min(D_block)` increases with `n'` toward `1` from above (e.g. `m²=0.01`: `1.188185` at `n'=4`, `1.106614` at `n'=8`, `1.055838` at `n'=16`); exactly `L`-independent for `m²=1` (`1.063636` at `n'=4`).
   - 2D: `λ_min(D_block)` is `L`-independent and around `0.906-0.99`; massless `n'=4` gives exactly `10/11=0.909090909...`; `m²=0.01,0.1,1,4` give `0.90882, 0.90694, 0.90955, 0.93874` at `n'=4`, rising to `0.960-0.98` at `n'=8`.
   - 4D (`n'=4, L=8`, all `8^4` coarse momenta, 61,440 eigenvalues): `λ_min=0.627953` (`m²=0.01`), `0.636588` (`0.1`), `0.704477` (`1`), `0.816258` (`4`); `λ_max∈[1.115,1.150]`.
   These local scalar models obey a positive uniform lower bound numerically, but no analytic all-`L` theorem is claimed here (`OPEN`).
5. **2D Z2 gauge (`NUMERICAL` exact enumeration + float eig; matches earlier working reports).** Fine `4×2→2×1`, `n'=2`, gauge-invariant algebra, exact rational weights: `λ_min(D_block)=1, 1.00010, 1.001597, 1.008034, 1.058608, 1.159744, 1.259672, 1.314440` at `m=tanhβ=0, 0.1, 0.2, 0.3, 0.5, 2/3, 0.8, 0.9`; `λ_max(D_block)=2` throughout. Exact Schur `C_A^{min}=1` in all rows while `1/λ_min(D_block)` falls from `1` to `0.76078`, explicitly separating the Schur threshold from the conservative D-only margin. Uniform lower bound holds (`≥1`) in this toy.
6. **Wilson trial (`PROVED` at β_W=0; `PROVED-CONDITIONAL` strong coupling).** For a `1×2` six-link residual loop `h`, `L'χ_h=c_h(n')χ_h` at product Haar with exact `N_h=n'^4+3n'^3+n'^2`, `c_h=1+3/n'+1/n'^2→1^+`; `χ_h` is vertical, hence `D_block χ_h=c_hχ_h`. The same holds on all four `V_2` residual loops (`∫χ_{h_i}χ_{h_j}=δ_{ij}`), giving trial `λ_min(D_block)=1+3/n'+1/n'^2>1` (values `11/4, 29/16, 89/64,…` for `n'=2,4,8`). Nonperturbatively, the top-step strong-coupling v7 Thm. 120 split certificate `C_A=1/((1−η)(1−α_{n'}))` gives `λ_min(D_block)≥1/C_A=(1−η)(1−α_{n'})`, e.g. `≥0.72476` (`β_W=0.01,n'=8`) and `≥0.80149` (`n'=64`) (`QUOTE`/`PROVED-CONDITIONAL`). Actual Wilson all `β_W,L,n'`, all intermediate tower laws: `OPEN`.
7. **vMF/compression lower bound: partial positive, class-level `COUNTEREXAMPLE` (`PROVED`/`COUNTEREXAMPLE`).** The exact single-link Wilson conditional law is vMF `ν_{B,q}`, whose heat-bath kernel is rank-one (gap `1`), while Bessel ratios `I_d/I_1` are convolution multipliers, not heat-bath spectrum (report/197); single-link vMF Poincaré `1/3` does not tensorize (two-bit `1/(2ε)`, report). Passing from single-link conditional variances to the cube form `L'` loses a factor `n'^4` by Efron-Stein/covering (block-Poincaré tensorization retired). Concrete counterexamples to a uniform lower bound in the gauge-invariant class:
   - **Flat-fibre SU(2) measure** (H2_TENSORIZE §4 / report): gauge-invariant, product-Haar coarse law and Haar path links, but the Polyakov trace of a non-path fibre line is measurable outside every legal cube, so `E'_{n'}(f)=0` while `E[f|c]=0, E[f²]=2`; `f` is vertical with `D_block f=0` ⇒ `λ_min(D_block)=0` exactly (`COUNTEREXAMPLE`, non-Wilson, fibre supported on flat connections).
   - **2D-transverse cyclic-Ising hidden-line family** (report/330; full support, gauge-invariant, Haar path links, product-Haar coarse law, nonlocal winding-line Ising coupling `J`): `f=(1/N)Σσ` is gauge-invariant, `E[f|c]=0`, and for `Ly=Lz=4, n'=4`: `Var(f)=0.0625,0.7614,0.99865,0.99998,1.0` and `E'_{n'}(f)=0.125,0.05063,1.8855e−4,3.1185e−6,5.6381e−8,1.8876e−11` at `J=0,0.4407,1,1.5,2,3`. Thus `λ_min(D_block)≤E'/Var` decays from `2` to `1.9e−11` (`COUNTEREXAMPLE` to any uniform lower bound from gauge invariance + full support + locally-Haar/product-Haar structure; not Wilson, and the winding coupling is nonlocal).
   Hence **no uniform lower bound for actual 4D SU(2) Wilson follows from vMF/compression/general positivity alone**; it would have to use Wilson-specific curvature coupling and remains `OPEN` for all β.
8. **Block counterexample catalogue (`PROVED`/`COUNTEREXAMPLE`).** (i) Abstract S1 `A=1,C=1/n',D_block=1/n'^2`: weighted bound holds (`K=1`) but `κ=1` and `α_D=n'^2→∞`; (ii) abstract S2 `A=1,C=1,D_block=n'^2`: `κ=1/n'^2` holds but weighted quotient `n'^2` diverges; (iii) reflection-positive nonlocal Gaussian (earlier working reports/135): `D=77/1472`, `α_D=1472/77≈19.117` finite, `κ=675/3619≈0.18652` persists; (iv) flat-fibre `D_block` zero mode; (v) hidden-line family `λ_min(D)→0` exponentially in `J`. Conversely local product-Gaussian, 1D/2D/4D first-chaos scalar, 2D Z2 `4×2` and Wilson residual-loop trial all keep `λ_min(D_block)≥c>0` (values above).
9. **Consumer impact.** A uniform `λ_min(D_block)≥λ_0>0` alone does not close M2; it supplies the needed `α_D≤1/λ_0` factor once weighted coherence `(W)` or `R_coh≤C n'^3` holds (`κ≤α_D R_coh/n'^4`). S1 shows `(W)` without the fibre margin leaves `κ=1`. Actual 4D Wilson `(W)`/`R_coh≤Cn'^3`, uniform `λ_min(D_block)` over all rungs/tori/couplings, `(H2)`, and the mass gap remain `OPEN`; no breakthrough claim is made is made.

---

## 1. Exact operator algebra

Let `H=L²₀(μ')`, `Q=E[·|c]`, `P=I−Q`, `L'=n'^{-4}Σ_{x∈Λ_fine}(I−P'_x)`, `P'_x=E[·|outside cube V'_x]`. On `H_c=QH` and `H_v=PH` write (all forms on gauge-invariant algebra `A'`; compression `A'=UA^c⊕H_⊥` from report/207 is exact and does not change these operators):
\[
L'=\begin{pmatrix}A&C^*\\ C&D_{\rm block}\end{pmatrix},\qquad
A=U^*L'U,\quad C=PL'U,\quad D_{\rm block}=PL'P|_{H_v}.
\]
The Schur complement on coarse mean-zero functions is `S_V=D_block−C^*A^{-1}C⪯D_block` (exact whenever `A>0` on `H_c`, in particular at finite torus/β; report `ker A={constants}`). Therefore
\[
\lambda_{\min}(S_V)\le\lambda_{\min}(D_{\rm block}),\qquad
\alpha_D:=\|D_{\rm block}^{-1}\|=\frac1{\lambda_{\min}(D_{\rm block})}
\le \frac1{\lambda_{\min}(S_V)}=C_A^{\min}\quad(\text{exact Schur constant}).
\]
Restricting the split inequality `(1/C_A)P+(1/C_B)T_c⪯L'` (v7 Def. 99) to `f∈H_v` kills `T_c` (`T_c=UL_cU^*` has range in `H_c`, so `⟨f,T_c f⟩=⟨Qf,T_c f⟩=0` for `Pf=f`) and gives the **compression lower bound**
\[
\boxed{\ \lambda_{\min}(D_{\rm block})=\inf_{0\ne f\in H_v}\frac{\langle f,L'f\rangle}{\|f\|^2}\ \ge\ \frac1{C_A}\ }\qquad\text{(whenever }S(n',n;C_A,C_B)\text{ holds).}
\]
`PROVED`; this is the exact engine behind the strong-coupling lower bound in §4.

Also, for every measure with positive continuous density at fixed finite torus and finite `β_W`, `L'>0` on `H` (no exact null modes, report/207) and `D_block>0`, so `λ_min(D_block)>0` at each finite instance; uniformity is the issue.

### 1.1 Product-Haar exact spectrum (`PROVED`)

At `β_W=0` (product Haar on fine links, any compact `G`, any `d≥1`, torus `Λ`, cube side `n'`): decompose `L²` into link-support ANOVA components `f_S` (`S⊆E_fine` nonempty, mean-zero in each link in `S`). Then `P'_x f_S=f_S` if `S∩V'_x=∅` and `0` otherwise, hence
\[
L'f_S=\frac{|\{x:V'_x\cap S\ne\varnothing\}|}{n'^4}\,f_S.
\]
For `|S|=1` the numerator is exactly `n'^4`, giving eigenvalue `1`. For every nonempty `S`, every cube intersecting `S` is among the `|S|n'^4` incidences, so `L'≥I` on the mean-zero fine space, and `λ_min(L'|_{0})=1`. A single-link mean-zero function (e.g. `ReTr U_e` minus `E[ReTr U_e]`) is vertical: conditional on its coarse paired product, `U_e` is Haar-conditional with mean zero, so `E[ReTr U_e|c]=0`; hence it lies in `H_v` and has `D_block` eigenvalue `1`. Thus `λ_min(D_block)=1` (`PROVED`). The same cube-incidence count is the source of `c_h` for loops in §4.

---

## 2. Gaussian chaos `m≤4`: exact `D_block` spectra (`PROVED`)

Take two iid `N(0,1)` fine variables `φ_0,φ_1` on one straight coarse path, with `c=(φ_0+φ_1)/√2`, `d=(φ_1−φ_0)/√2` (independent standard normals). On chaos degree `m`, let `H_m` be the space of degree-`m` Hermite polynomials in `(c,d)` (dimension `m+1`), with orthonormal basis `e_{a,b}=He_a(c)He_b(d)/√(a!b!)`, `a+b=m`. A cube of side `n'` on a `d`-dimensional torus has:
- `(n'−1)n'^{d−1}` starts containing both `φ_0,φ_1` (conditional expectation `E`; killed on mean-zero chaos);
- `n'^{d−1}` starts containing `φ_0` only, projecting onto `σ(φ_1)`;
- `n'^{d−1}` starts containing `φ_1` only, projecting onto `σ(φ_0)`;
- all other starts give `I−P'_x=0` on functions of the pair.

Thus on mean-zero chaos `m≥1`,
\[
L'=\Big(1+\frac1{n'}\Big)I-\frac1{n'}(\Pi_++\Pi_-),
\]
where `Π_+=E[·|\phi_1]` and `Π_-=E[·|\phi_0]` restricted to chaos degree `m` are orthogonal rank-one projections onto the unit vectors
\[
v_+[a,b]=\frac{\sqrt{\binom ma}}{2^{m/2}},\qquad
v_-[a,b]=(-1)^b\frac{\sqrt{\binom ma}}{2^{m/2}}.
\]
Because `φ_0,φ_1` are independent standard normals, `v_+⊥v_-`, so `Π_++Π_-` is an orthogonal projection onto `W_m=span(v_+,v_-)`. The coarse algebra in chaos degree `m` is `span(q)` with `q=e_{m,0}` (functions of `c` only), so the vertical subspace is `V_m=q^\perp` and `D_block=P_{V_m}L'P_{V_m}`. Since `0≤Π_++Π_-≤I`, `L'≥(1+1/n'−1/n')I=I` on all chaos `m≥1`; hence `λ_min(D_block)≥1`. The vector `f_m=He_m(φ_0)−He_m(φ_1)` satisfies `E[f_m|c]=0` (exchange symmetry `φ_0↔φ_1` fixes `c`), lies in `W_m∩V_m` and is nonzero, and `L'f_m=f_m`; thus `λ_min(D_block)=1`.

The full spectrum follows from `Tr(P_{V_m}Π_WP_{V_m})=2−‖Π_Wq‖²` and `‖Π_Wq‖²=2·2^{−m}=2^{1−m}`:
\[
\sigma(D_{\rm block},m)=
\begin{cases}
\{1\},&m=1,\\
\{1,\ 1+2^{1-m}/n'\},&m=2\ (\text{second }=1+1/(2n')),\\
\{1,\ 1+2^{1-m}/n',\ \underbrace{1+1/n',\dots,1+1/n'}_{m-2\text{ times}}\},&m\ge3.
\end{cases}
\]
This proves the `m≤4` values (and all `m`) exactly; `checks.py §A` verifies all entries to `<1e−15` for `m=1..4`, `n'=2,4,8,16,64`.

### 2.1 Massive scalar first-chaos finite-torus alias model (`NUMERICAL`)

For a translation-invariant centred Gaussian scalar on a `d`-dimensional torus with precision `A_f(k)=m²+2d−2Σ_i cos k_i`, covariance `C_f=1/A_f`, block average `b=2`, cube symbol `q_{n'}(k)=(n')^{-d}v^*A_{VV}^{-1}v` (`v_r=e^{ik·r}` on the Dirichlet cube, implemented by the exact separable Dirichlet eigenbasis), the fine alias modes at coarse momentum `K` have `T` eigenvalues `r_ν=q_{n'}(k_ν)/C_f(k_ν)` and coarse weights `a_ν²∝|∏_i(1+e^{ik_{ν,i}})/2|² C_f(k_ν)`. `D_block` is the compression `P_{a^\perp} diag(r_ν)P_{a^\perp}`. Exact finite-sum enumeration (`explore_alias*.py`; `alias_out.txt`, `alias_out2.txt`, `alias4d_out.txt`) gives:

| model | parameters | `λ_min(D_block)` | `λ_max(D_block)` |
|---|---|---|---:|
| 1D `m²=0.01` | `n'=4,8,16` (`L=8,12,20`) | `1.188185, 1.106614, 1.055838` | `1.22999, 1.12028, 1.06017` |
| 1D `m²=0.1` | `n'=4,8,16` | `1.166873, 1.086622, 1.043442` | `1.21062, 1.10630, 1.05270` |
| 1D `m²=1` | `n'=4,8,16` (exact `L`-independent at fixed `n'`) | `1.063636, 1.031830, 1.015915` | `1.13636, 1.06908, 1.03455` |
| 1D `m²=4` | `n'=4,8,16` | `1.014298, 1.007149, 1.003574` | `1.07317, 1.03661, 1.01831` |
| 2D massless | `n'=4`, any `L=4..24` | `10/11 = 0.909090909` | `1.160000` |
| 2D `m²=0.01` | `n'=4` / `n'=8` | `0.908821` / `0.979673` | `1.15973` / `1.07657` |
| 2D `m²=0.1` | `n'=4` / `n'=8` | `0.906941` / `0.973458` | `1.15735` / `1.07548` |
| 2D `m²=1` | `n'=4` / `n'=8` | `0.909545` / `0.960164` | `1.13710` / `1.06613` |
| 2D `m²=4` | `n'=4` / `n'=8` | `0.938738` / `0.970065` | `1.09649` / `1.04706` |
| 4D `m²=0.01` | `n'=4,L=8`, all `8^4` K (61,440 eig) | `0.627953` | `1.149676` |
| 4D `m²=0.1` | same | `0.636588` | `1.148662` |
| 4D `m²=1` | same | `0.704477` | `1.139238` |
| 4D `m²=4` | same | `0.816258` | `1.115009` |

All entries are double-precision `NUMERICAL` (exact weights/aliases, floating-point eigensolve); 1D `m²=0.01,0.1,1` match earlier working reports `λ_D` values at `n=2` to the printed digits (`1.188185,1.166873,1.063636`). No analytic all-`(L,n',m²)` lower bound is proved; the tested local scalar family stays bounded below by `≈0.628`.

---

## 3. 2D Z2 gauge `4×2→2×1` exact enumeration (`NUMERICAL` exact weights)

Using the exact orbit enumeration of report (512 fine gauge orbits, 8 coarse orbits, exact rational Boltzmann weights, cube side `n'=2`, base-in-cube convention) and a fresh driver `z2_run.py` (output `z2_out.txt`), on the gauge-invariant algebra `A'`:

| `m=tanhβ` | `β` | `λ_min(D_block)` | `λ_max(D_block)` | `1/λ_min(D)` | exact Schur `C_A^{min}` | `C_B^{sep}` | `κ` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1.000000000 | 2.000000000 | 1.000000 | 1.000000 | 1.000000 | 0 |
| 1/10 | 0.1003 | 1.000099990 | 2 | 0.999900 | 1.000000 | 1.000200 | 9.998e−5 |
| 1/5 | 0.2027 | 1.001597440 | 2 | 0.998405 | 1.000000 | 1.003200 | 1.5949e−3 |
| 3/10 | 0.3095 | 1.008034394 | 2 | 0.992030 | 1.000000 | 1.016199 | 7.970e−3 |
| 1/2 | 0.5493 | 1.058608059 | 2 | 0.944637 | 1.000000 | 1.124514 | 5.536e−2 |
| 2/3 | 0.8047 | 1.159743621 | 2 | 0.862260 | 1.000000 | 1.380226 | 1.377e−1 |
| 4/5 | 1.0986 | 1.259672391 | 2 | 0.793857 | 1.000000 | 1.701507 | 2.061e−1 |
| 9/10 | 1.4722 | 1.314439907 | 2 | 0.760780 | 1.000000 | 1.917323 | 2.392e−1 |

Checks: `T·1=0` error ≤`1e−15`; `C^*` identity error ≤`3e−15`; `λ_min(D_block)` and `C_A^{min}=1` match earlier working reports tables to displayed digits. In this toy the D-only fraction `1/λ_min(D_block)` is strictly below the exact Schur constant `1`, and `λ_min(D_block)` increases monotonically from `1`; no fibre-margin failure. It is a sub-legal `n=1` toy (not 4D Wilson); larger `4×4` exact enumeration is not done here and remains a useful next test.

---

## 4. Wilson residual-loop trial (`PROVED` at β_W=0; strong-coupling `PROVED-CONDITIONAL`)

For a single `1×2` six-link residual rectangle `h` (the `V_2` flat-face channel of earlier working reports/report), at `β_W=0` product Haar:
- the number of fine cube anchors whose cube meets at least one link of `h` is exactly `N_h(n')=n'^4+3n'^3+n'^2` (report exact anchor enumeration; `checks.py §C`);
- `χ_h=χ_{1/2}(h)` is a single-loop character with nonzero mean in each link of `h`, so in the link-ANOVA it is a top component on support `|h|=6`; hence `L'χ_h=(N_h/n'^4)χ_h=c_hχ_h` with
\[
c_h(n')=1+\frac3{n'}+\frac1{n'^2}\in(1,2.75]\quad(n'\ge2),\qquad c_h\to1^+.
\]
- `χ_h` contains unpaired fibre links (not a function of coarse products `c`), so `Qχ_h=0` and `χ_h∈H_v`; hence `D_blockχ_h=c_hχ_h` exactly at `β_W=0`. The same holds for all four residual rectangles `h_L,h_R,h_B,h_T` (`∫χ_{h_i}χ_{h_j}=δ_{ij}`); the trial subspace has `λ_min(D_block)=c_h(n')>1` (`11/4, 29/16, 89/64` at `n'=2,4,8`). Combined with the single-coarse-plaquette geometry `A_0=1+4/n'+3/n'^2` (`N_touch=n'^2(n'+1)(n'+3)`, checked), this confirms the exact `V_2` channel constants quoted in report/135 (`c_h`, `A_0`).
- For `β_W>0`, the top-step strong-coupling split certificate v7 Thm. 120/Cor. 121 (`QUOTE` report/EXTRA_ASSUMPTIONS_IMPLY_H2: `C_A=1/((1−η)(1−α_{n'}))`, `C_B=(1−q²−η)^{-1}`, `q²+η<1`, in the v7 strong-coupling domain; explicit `β_W=0.01` values) gives via §1
\[
\lambda_{\min}(D_{\rm block})\ \ge\ (1-\eta)(1-\alpha_{n'}\,)
\quad\text{at the top Wilson step, uniformly in }n',L\text{ in that domain},
\]
e.g. `≥0.72476` (`n'=8`), `≥0.80149` (`n'=64`), `≥0.80904` (`n'=256`) at `β_W=0.01`. This is only a fixed strong-coupling window and top step; strong-coupling windows do not reach the weak-coupling tuning, and intermediate tower laws `μ^{(j)}` are non-Wilson with no vMF/character certificate (report/198, v7 Remark 123). Actual Wilson uniform `λ_min(D_block)` for all `β_W,L,n'` and all rungs is `OPEN`.

---

## 5. vMF/compression lower bound: what survives and what fails

**What the vMF route gives.** With Wilson weight `exp((β_W/2)ReTr U_p)`, the fixed-staple one-link conditional density on `SU(2)≅S³` is vMF `ν_{B,q}(du)=f_B(uq^{-1})du`, `B=β_W|Σ|∈[0,6β_W]`; its conditional heat-bath kernel `P_e g=∫g dν_{B,q}` is rank one (spectrum `{1,0}`, gap `1` for every `B`); Bessel ratios `λ_d(B)=I_d(B)/I_1(B)` are convolution/character multipliers, not heat-bath eigenvalues; the intrinsic vMF gradient Poincaré constant is `C_P(0)=1/3` (`PROVED`/corrected in report/197, report). These are exact one-link facts.

**Why vMF cannot yield a uniform `λ_min(D_block)` lower bound.**
1. `L'` is the **cube** conditional-variance form, not a single-link gradient/heat-bath form; `C_LSI=∞` on torus/cube forms, and the intrinsic gradient Poincaré constant does not compare uniformly to `L'` (high-Casimir ratio `8j(j+1)/(1+2/n')→∞`, report/197).
2. Passing from single-link conditional variances `Var(f|all links except e)` to `E'_{n'}(f)=n'^{-4}Σ_x E[Var(f|outside cube x)]` gives only
\[
E'_{n'}(f)\ \ge\ n'^{-4}\sum_e E[\operatorname{Var}(f\mid\text{all except }e)],
\]
by averaging over the `n'^4` links in each cube; the loss `n'^{-4}` is exactly the block-Poincaré/Cheeger capacity loss (`8c_0`, `c_0=(L/n)^4`) documented in report and report/197. It cannot yield an `n'`-uniform positive constant from one-link vMF bounds.
3. `C_P=1` of a single vMF link does not tensorize: the two-bit pair law `P(X_1=X_2)=1−ε` has single-site conditional constant `1` but `C_P=1/(2ε)→∞` (report exact).

**Class-level counterexamples (not Wilson, but rigorous).**
- **Flat-fibre SU(2) measure (`PROVED` in H2_TENSORIZE §4; re-quoted in report).** Let `μ'=λ_{E'\setminus E_0'}⊗τ'_0`: Haar on all straight-path links, and the non-path-link marginal of the flat connection `U_{x,μ}=ĝ(x)h_θ(x,μ)ĝ(x+e_μ)^{-1}` (`h_θ(x,0)=diag(e^{iθ},e^{-iθ})`, `θ` uniform, `ĝ` Haar). Then `μ'` is gauge-invariant, `c_*μ'=λ_E` (product Haar coarse), and the Polyakov trace `f=ReTr∏_{t}U_{(t,y_⊥),0}` at a non-path transverse line has `E[f|c]=0`, `E[f²]=2`, while every legal cube (`L≥2n+4`, `n'=bn`, `b≥2`; `n'^3=b^3n^3<(b^3−1)L^3=M^3−L^3`) misses an entire non-path line, so `f` is measurable outside every cube: `P'_x f=f` for all `x`, `E'_{n'}(f)=0`. Hence `f∈H_v` and `D_block f=0`: **`λ_min(D_block)=0` exactly**, `C_A=∞`. This refutes any uniform lower bound derived from gauge invariance + product-Haar coarse + Haar path links + exact SU(2) local integrals (measure is not Wilson; fibre is supported on flat connections, not full support).
- **Full-support hidden-line family (report `transverse2d.py`; exact enumeration reproduced in `hidden_out.txt`).** Fine torus `(Z_{2L_x})×(Z_{2L_y})×(Z_{2L_z})`, `L_y=L_z=4`, straight-path `b=2` coarse map; hidden x-winding lines at `(y=2j+1,z=2k)` have holonomies `σ_{j,k}` weighted by zero-field ferromagnetic nearest-neighbour Ising weight `w_J` on the transverse `4×4` torus (`J>0`), all path links untouched Haar. `μ_J` is gauge-invariant, has full support, locally-Haar marginals on any link set containing no complete hidden line, and product-Haar coarse law. The trial `f=(1/N)Σσ_{j,k}` is gauge-invariant, `E[f|c]=0`, `Var(f)=Var(f|c)`; exact enumeration (`N=16`, `n'=4`, `L_x=4`):

| `J` | `Var(f)` | `E'_{n'}(f)` | `E'/Var` (`≥λ_min(D_block)`) |
|---:|---:|---:|---:|
| 0 | 0.062500000 | 1.250000e−1 | 2.000000 |
| 0.4406868 | 0.761358924 | 5.063254e−2 | 6.650285e−2 |
| 1.0 | 0.998648670 | 1.885536e−4 | 1.888088e−4 |
| 1.5 | 0.999976744 | 3.118525e−6 | 3.118597e−6 |
| 2.0 | 0.999999577 | 5.638108e−8 | 5.638111e−8 |
| 3.0 | 1.000000000 | 1.887630e−11 | 1.887630e−11 |

Thus `λ_min(D_block)≤1.8876×10^{-11}` at `J=3` (and decreases with `J`). This is a **full-support gauge-invariant `COUNTEREXAMPLE`** to any uniform lower bound relying only on gauge invariance/full support/locally-Haar/product-Haar coarse structure. It is not actual 4D Wilson: the Ising coupling of winding holonomies is nonlocal in link variables (though locally Haar) and there is no Wilson plaquette curvature coupling of fibre to path links; Wilson curvature is precisely what could restore a uniform margin.

**Actual 4D SU(2) Wilson:** fixed-torus positivity gives `λ_min(D_block)>0` at each finite instance; strong coupling gives an explicit uniform lower bound in the top-step window (§4); product Haar gives exactly `1`; all-`β_W`/all-torus/all-rung uniformity is `OPEN`. No proof or actual-Wilson counterexample is obtained.

---

## 6. Block counterexample catalogue

| # | Model / block data | Data | `α_D=1/λ_min(D)` | `κ` / weighted | Label |
|---:|---|---|---:|---|---|
| 1 | Abstract S1 (an earlier working report) | `A=1, C=1/n', D=1/n'^2` | `n'^2→∞` | `κ=1`; weighted `n'^2C^2/A=1` holds | `COUNTEREXAMPLE` to weighted⇒M2 without margin |
| 2 | Abstract S2 (an earlier working report) | `A=1, C=1, D=n'^2` | `1/n'^2` | `κ=1/n'^2` holds; weighted quotient `n'^2→∞` | weighted strictly stronger/not necessary |
| 3 | Nonlocal RP Gaussian (an earlier working report; `report/135`) | `A=47/1472, C²=675/1472², D=77/1472` | `1472/77≈19.117` | `κ=675/3619≈0.186516`, `L_*=675/69184` persist as `N,n'→∞` | `COUNTEREXAMPLE` to positivity/RP-only M2; not Wilson |
| 4 | Flat-fibre SU(2) (`H2_TENSORIZE §4`) | `f∈H_v`, `E'(f)=0`, `Var=2` | `∞` exact | `D_block f=0`; S fails every finite `C_A` | `COUNTEREXAMPLE` (gauge-invariant, product-Haar coarse) |
| 5 | Hidden-line Ising `J` (an earlier working report) | `f∈H_v`, `E'=1.8876e−11`, `Var≈1` at `J=3` | `≥5.3e10` | `D_block` trial eigen ≤`1.89e−11` | `COUNTEREXAMPLE` (full-support gauge-invariant; nonlocal winding coupling) |
| 6 | Local product-Gaussian chaos `m≥1` (§2) | exact spectrum above | `1` | `D_block≥I`, `λ_min=1` | `PROVED` positive testbed |
| 7 | 1D/2D/4D scalar first-chaos Gaussian (§2.1) | compressed alias blocks | `≤1.19, ≤1.10, ≤1.59` | `λ_min≥0.628` tested | `NUMERICAL` positive testbeds |
| 8 | 2D Z2 gauge `4×2` (`m=0..0.9`) | exact gauge-invariant blocks | `1→0.761` | `λ_min=1→1.314`, exact Schur `C_A^{min}=1` | `NUMERICAL` positive testbed |
| 9 | Wilson `V_2` trial (`β=0`) | `Dχ_{h_i}=c_hχ_{h_i}` | `1/c_h<1` | `c_h=1+3/n'+1/n'^2>1` | `PROVED` positive testbed |
| 10 | Top-step Wilson strong coupling (§4) | H2 split `C_A` | `≤C_A` | `λ_min(D)≥1/C_A≈0.72-0.81` at `β=.01` | `PROVED-CONDITIONAL`/`QUOTE` fixed window |

Abstract S1/S2 are block operators, not probability measures; #3/#4/#5 are non-Wilson measures. Only #10 addresses actual Wilson and only a fixed strong-coupling, top-step window.

---

## 7. Consumer implications and top three concrete attacks

**Consumer statement (`PROVED-CONDITIONAL`).** On every dyadic tower step, if `λ_min(D_block,j)≥λ_0>0` uniformly (so `α_D=1/λ_min(D)≤1/λ_0≤(1−δ)C_A^0` choosing `C_A^0=1/((1−δ)λ_0)`) and the weighted/diagonal coherence input holds:
- `(W)` `‖Σ_x w_x(g)‖²≤K n'^6 A(g)` for all coarse gauge-invariant `g` gives `κ_j≤α_D K/n'^2` (an earlier working report/`135`), or
- `R_coh≤C n'^3` gives `κ_j≤α_D C/n'≤C/(λ_0·2n_{j-1})`,
then `κ_j` is summable/`O(1/n_{j-1})` and report/Cor. 102 can proceed (still requiring `(H1)`, defect bound `(b)`, all intermediate laws, and Def.-44/Theorem A′ inputs). Without `λ_0`, S1 shows `(W)` leaves `κ=1`; without a uniform lower bound the chain stops. Actual Wilson `(W)`/`R_coh≤Cn'^3` and `λ_min(D_block)≥λ_0` on all rungs/tori remain `OPEN`.

**Top three concrete attacks for report+ (actionable).**
1. **Decide actual-Wilson `λ_min(D_block)≥λ_0` away from strong coupling.** Compute exact/transfer-matrix or certified small-torus spectra on `4×4` Z2 and small SU(2) character-truncated transfer, and 4D Z2 gauge at ordered coupling; test if `λ_min(D)` ever drops below 1 or toward 0 as `β`/`L` grows. On the analytic side, attempt a lower bound from a *curvature-coupled* Poincaré inequality (plaquette/fibre coupling) rather than single-link vMF, or prove a negative result by adapting hidden-line ordering to a local Wilson plaquette-coupled hidden sector (e.g. product gauge group `SU(2)×Z2` with `c` forgetting the Z2 layer, local Z2 gauge in its ordered phase) - if that local gauge-invariant model has `λ_min(D)→0`, uniform Wilson-only bounds must use exact SU(2) nonabelian curvature.
2. **Separate exact Schur margin `λ_min(S_V)` from `λ_min(D_block)` and isolate the true consumer.** For each testbed compute both `λ_min(S_V)=1/C_A^{min}` and `λ_min(D_block)`; our 2D Z2 table shows they differ already at `m=0.5` (`1.0586` vs exact Schur threshold `1`). Determine whether known H2 proofs (v7 Thm 120, product Haar) can be sharpened to a D-only bound and whether `κ`/M2 actually needs `λ_min(S_V)` or only `λ_min(D_block)`; then target the weaker object.
3. **Quantitative block/tower counterexample search for `(W)/R_coh≤Cn'^3` with `κ` persisting via `α_D→∞`.** Combine the hidden-line or flat-fibre family with a weak coupling that mixes its slow vertical mode into `C^*g` for a coarse `g`, on legal `L=2n+4` tori, to realize the S1 scaling `α_D→∞` while weighted coherence still holds; or prove no legal positive Gibbs torus can do so (then state the needed Wilson-specific pinning/curvature condition). Also test `4×4` Z2 exact enumeration and local `G×Z2` gauge models as the cleanest local testbeds.

---

## 8. External adaptation / credits (per slot instruction)

- **report global external survey** (`the working archive`, snapshot 2026-12-23 04:20Z): verified no external 4D pure-YM mass-gap proof or usable `E/H1/H2/P` estimate; Clay still "Unsolved"; KITP statements 3rd/4th validate existence statement only, not uniqueness or gap; an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves Wightman QFT construction, no unique infinite-volume limit and no mass gap; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy files) SU(2) subsequential existence only; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) verification only; Goldstein-Guevara 3D abelian Higgs/scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0) is 3D adjacent, not pure 4D YM; Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0) 3D, unrefereed; rStation AI preprints #2/#4/#10/#11 (no explicit licence; cite only, unrefereed) fixed-spacing strong-coupling comparators; arhancanli/yang-mills-mass-gap (no licence; WIP conditional, no mass gap), Yi Yu Zenodo 25530047 (no licence; fixed-β SU(3) plaquette certificate), Smith Zenodo 24094979, da Silva Jr Zenodo 25508176 (MIT) - none supplies a 4D weak-coupling `D_block`/fibre margin input.
- **Piazza-Shen arXiv:2610.35286** (Jack Piazza, Hao Shen, 2D SU(N) Wilson volume-uniform LSI at all β via two-scale disintegration): strongest external method analogy for Opening 14/22; not 4D, no transferable `λ_min(D_block)` lower bound extracted here.
- **Nissim arXiv:2510.22788** (U(N) 't Hooft regime, large-N gap/uniqueness) and **Shen arXiv:2611.39042** (anisotropic semi-strong couplings): large-N/anisotropic mechanisms only; no direct `D_block` estimate for 4D finite-N weak coupling.
- Internal primary sources credited in text: report (S1/S2, weighted/κ algebra), report (2D Z2 exact block code/table), report (exact referee corrections `A_0`, `c_h`, 1D Gaussian), report (Wilson flat-face `c_h`/`A_0`), report/091/133 (direct M2/weighted), report/330 (hidden-line transverse Ising exact enumeration), `H2_TENSORIZE`/report/197/198 (flat-fibre counterexample, vMF heat-bath corrections, strong-coupling certificate), report/207 (gauge compression), report `SCHUR_CAPACITY_H2` (relative Schur-capacity dyadic criterion), report R2 card, report/294 triage corrections.

---

## 9. Files and reproduction (all in `the working archive`)

| File | Purpose |
|---|---|
| `REPORT.md` | this report |
| `checks.py`, `checks.log` | fast pure-stdlib deterministic checks (`checks.py` exit 0, `ALL report FAST CHECKS PASS`): exact Gaussian chaos closed-form spectra, S1/S2/strong-coupling arithmetic, Wilson trial `c_h`/`A_0`, 1D alias values, hidden-line ratio table |
| `explore_gauss_chaos.py`, `gauss_chaos_full.py` (+ `gauss_chaos_full_out.txt`) | local product-Gaussian `m≤4` diagonalization vs closed form |
| `explore_alias.py`, `explore_alias2.py`, `explore_alias4d.py` (+ `alias_out.txt`, `alias_out2.txt`, `alias4d_out.txt`) | 1D/2D/4D massive scalar first-chaos alias `D_block` tables |
| `z2_run.py` (+ `z2_out.txt`) | exact 2D Z2 `4×2→2×1` gauge-invariant `D_block`/Schur table (imports report `src/z2gauge.py` read-only) |
| `hidden_run.py` (+ `hidden_out.txt`) | hidden-line counterexample exact enumeration (imports report `transverse2d.py` read-only) |
| `debug4d.py`, `debug_out.txt` | debugging artifact (not load-bearing) |

**Limitations.** Local Gaussian/scalar/2D Z2 computations are exact-algorithm/double-precision eigensolves (`NUMERICAL`); only product-Haar, local product-Gaussian chaos spectrum, Wilson residual-loop eigenfunctions and S1/S2/flat-fibre algebra are `PROVED` exactly. No actual 4D SU(2) Wilson `(H2)`, `λ_min(D_block)≥λ_0`, `(W)`, `R_coh≤Cn'^3`, or mass gap is proved; no breakthrough claim is made. No unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
