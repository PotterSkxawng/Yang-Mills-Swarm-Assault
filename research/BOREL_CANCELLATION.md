# BOREL_CANCELLATION - does the `t=2` Borel log branch cancel or persist in the full H2 forms?

**Working dir (all outputs):** `[internal archive]`
**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Finite-support/truncated objects: the `t=2` branch persists (`PROVED`, algebraic).** For any finite-support character observable that is a nonconstant rational function `Φ(R)` analytic at `R=1` (in the all-fundamental truncation; `R=R(z)=I_2(1/z)/I_1(1/z)`), the Borel transform has a branch point at `t=2`. If `Φ'(1)≠0`, its leading log coefficient is `C_Φ=-(2/π)Φ'(1)`; if `Φ'(1)=0`, the leading log cancels but the branch persists at `t=2` as a higher-order `(t-2)^{m-1}\log` singularity. This covers unnormalized correlators, normalized ratios, free-energy/logs, connected multi-plaquette cumulants, and finite-support H2-type quadratic forms built from them. Normalization/free-energy/multi-plaquette algebra alone never removes the `t=2` branch. For `G_{\le10}=2R^4+32R^8+224R^{10}` the exact coefficient is `-5008/π` and the lateral ambiguity is `10016\,e^{-2β}` up to `1+O(β^{-1})` (`PROVED` + `NUMERICAL`, §2).

2. **All area/spin sum at weak coupling: not a termwise weak-coupling object; cancellation cannot be decided by summing log coefficients (`PROVED` obstruction O-C1).** The character expansion is absolutely convergent at each fixed finite `β` on a finite torus (factorial large-spin tail), but it is nonuniform at `β→∞`: for fixed spin `j`, `R_j^{\rm norm}=I_{2j+1}/I_1→1` and the Wilson character ratio `r_j=(2j+1)R_j^{\rm norm}→2j+1`. For half-integer `j`, the leading `t=2` log coefficient of `r_j` is `-2(2j+1)/π`, which grows linearly with `j`; for integer `j` the leading log vanishes but the `t=2` branch remains of higher order. Hence the formal all-spin sum of `t=2` coefficients has no decaying terms and is not absolutely/convergently summable. The area≤10 all-fundamental partial sum at weak coupling gives `G_{\le10}(R=1)=258` and `z^1` coefficient `-3756`, whereas the exact observable has `<χ_{1/2}(V_P)>→2` and (on fine `L=4`, coarse plaquette) exact `z^1` coefficient `-63/16` (`QUOTE` report exact `Q(4,2)=63/16`). The exact weak-coupling series is therefore **not** the termwise sum of finite-support Borel logs; the "all area/spin cancellation" question has no finite termwise answer.

3. **Exact 4D finite-torus weak-coupling Borel transform: the local single-plaquette `t=2` saddle is forbidden by the 4D lattice Bianchi/cube constraint (`PROVED` for `{0,π}` saddles; `PROOF SKETCH WITH GAPS` for full real-saddle classification).** In the Laplace/pushforward representation, after factoring `e^{βP}`, the Borel singularities at nonzero `t` are singularities of the pushforward density `ρ_h(a)` of `A(U)=Σ_p(1-\cosθ_p)`, hence come from critical values of the complexified action (or pinches/cuts). A configuration with all plaquette holonomies `U_p∈{±I}` is critical, and its `-I` plaquettes form a mod-2 2-cocycle: every 3-cube must contain an even number of `-I` faces. A single `π` plaquette has four adjacent cubes with odd parity, so it is **not** a saddle of the full 4D action. On an `L^4` torus with `L≥3`, the smallest nonempty cocycle has support 6 (a single link flip, action `A=12`); wrapping `Z_2` planes have action `2L^2`; constant abelian flux saddles have `A=L^4(1-\cos(2π/L^2))≈2π^2`. Thus the finite-support Bessel `t=2` mechanism does not lift to any real `{0,π}` saddle of the full 4D action; in the real-saddle/Laplace sector the exact 4D `t=2` branch is absent/cancels.

4. **Sharp remaining obstruction (`PROVED-CONDITIONAL` + `PROOF SKETCH WITH GAPS`).** Exact cancellation of the `t=2` branch in the full finite-torus H2 forms follows (`PROVED-CONDITIONAL`) if no pushforward density `ρ_h` entering them has a singularity at `a=2` (equivalently no complex critical value of the complexified action at value `2` coupling to `h`), and if nonlinear operations (products, ratios, `log`, variances) do not convolve lower Borel singularities to `t=2` (e.g. `t_1+t_2=2`). Conversely any such complex critical value/cut or convolution producing `t=2` gives persistence. Complex critical values of the 4D complexified lattice action remain unclassified (`PROOF SKETCH WITH GAPS`, same gap O-B3 as report); non-`{0,π}` real critical points at `A=2` are not excluded by the cube-parity argument alone. So neither unconditional exact cancellation nor unconditional exact persistence in the full 4D weak-coupling Borel transform is proved here; the sharp criterion and the real-saddle obstruction below isolate exactly what remains.

5. **Exact solvable models show that normalization/free energy/multi-plaquette does not generically cancel `t=2` (`PROVED` + `NUMERICAL`).** For a single SU(2) plaquette (and decoupled/2D plaquettes, where the cube constraint is absent), `t=2` persists in the normalized ratio `R=I_2/I_1` (`C=-2/π`), `I_1/I_0` (`C=+2/π`), free energy `log I_0` (`C=-1/π`), and products (`I_0^2`: `C=-2/π`). This is a `COUNTEREXAMPLE` to any claim that normalization/free-energy/multi-plaquette algebra automatically cancels the `t=2` branch; in 4D the difference is the cube/Bianchi constraint.

**Bottom line (`PROVED`/`PROVED-CONDITIONAL` summary):** In every finite-support/truncated and solvable-model object the `t=2` log branch persists; in the full 4D exact weak-coupling series the local Bessel origin is removed by the 4D cube constraint, and the all-area/spin character sum cannot prove termwise cancellation because it is nonuniform at weak coupling. The exact 4D statement is conditional on the absence of complex critical values at `a=2` (and convolution coincidences); this is the sharp obstruction. No claim is made that the full 4D nonperturbative H2 forms are proved or disproved.

---

## 1. Conventions and Borel dictionary

We use report conventions:
\[
w_\beta(U)=e^{(\beta/2)\operatorname{ReTr}U}=e^{\beta\cos\theta},\qquad
\beta=\beta_W,\qquad z=\frac1\beta,\qquad
A(U):=\sum_p(1-\cos\theta_p)\ge 0,
\]
so the unnormalized SU(2) Boltzmann integral is
\[
Z(\beta)=e^{\beta P}\widetilde Z(\beta),\qquad
\widetilde Z(\beta)=\int e^{-\beta A(U)}\,d\mu_{\rm Haar}(U),
\]
with `P` the number of plaquettes. Every normalized finite-torus observable is a ratio of integrals `I_h(\beta)=\int e^{-\beta A(U)}h(U)\,d\mu_{\rm Haar}`.

For a formal power series `f(z)=\sum_{k\ge0} f_k z^k` in `z=1/β`, the Borel transform and lateral Laplace sum are
\[
\mathcal B f(t)=\sum_{k\ge0}\frac{f_k}{k!}t^k,\qquad
f^\pm(\beta)=\beta\int_0^{\infty e^{\pm i0}}e^{-\beta t}\,\mathcal Bf(t)\,dt .
\]
A logarithmic branch at `t=2`,
\[
\mathcal Bf(t)=C\log(1-t/2)+\text{analytic},
\]
has discontinuity `\operatorname{Disc}\mathcal Bf=2\pi i C` and lateral jump `2\pi i C e^{-2\beta}` (leading; higher `(t-2)^k\log` terms give `β^{-k}` corrections). We use the coefficient convention
\[
C(f):=\lim_{k\to\infty}\Bigl(-k\,2^k\,\frac{[z^k]f(z)}{k!}\Bigr)=-E(f),
\]
where report's `E(f)=k2^k[z^k]f/k!` tends to `-C(f)`.

**Quoted exact Bessel input (`QUOTE` report, used throughout).** With `c_n(\beta)=2I_{n+1}(\beta)/\beta`, `\nu=n+1`,
\[
c_n(\beta)\sim \frac{2}{\beta}\frac{e^\beta}{\sqrt{2\pi\beta}}S_\nu(\beta),\qquad
S_\nu(\beta)=\sum_{k\ge0}b_k^{(\nu)}\beta^{-k},\qquad
b_k^{(\nu)}=\frac{(\nu+\tfrac12)_k(\tfrac12-\nu)_k}{k!\,2^k},
\]
and the Borel transform of the pure `1/β` series `S_\nu` is the zero-balanced hypergeometric
\[
\mathcal B S_\nu(t)={}_2F_1\!\Bigl(\nu+\tfrac12,\tfrac12-\nu;1;\frac t2\Bigr)
\]
with leading log at `t=2` of coefficient
\[
C_{S_\nu}=-\frac{1}{B(\nu+\tfrac12,\tfrac12-\nu)}=\frac{(-1)^{\nu+1}}{\pi}\quad(\nu\in\mathbb Z_{\ge0}).
\]
For `R(z)=I_2(1/z)/I_1(1/z)=S_2/S_1` this gives
\[
\mathcal B R(t)=-\frac{2}{\pi}\log(1-t/2)+\text{analytic},\qquad
\mathcal B(R^A)(t)=-\frac{2A}{\pi}\log(1-t/2)+\text{analytic}
\]
under the report product/ratio closure rules (`PROVED` formal; numerical check in §2). In particular `C_R=-2/π`, and `R(0)=1`.

report §2.1 (`PROVED` analytic identity) gives the finite-torus Laplace representation: for each numerator/denominator there is a pushforward density/measure `\rho_h(a)` on `a\ge0` such that
\[
I_h(\beta)=\int_0^{2P}e^{-\beta a}\,\rho_h(a)\,da .
\]
If `\rho_h(a)=\sum_{n\ge0}\rho_n a^n` near `a=0` (after separating the `a=0` zero-mode sector), termwise integration gives `I_h(\beta)\sim\sum_n \rho_n n!\,\beta^{-(n+1)}` and `\mathcal B I_h(t)=\int_0^t\rho_h(s)\,ds` formally. Nonzero Borel singularities are singularities of the analytic continuation of `\rho_h` (critical values/complex saddles of `A`, or cuts/pinches), not artifacts of finite-support graph truncation.

---

## 2. Finite-support persistence: normalized, free-energy, multi-plaquette, H2-like forms

### 2.1 Chain-rule proposition (`PROVED`)

**Proposition 2.1 (finite-support chain rule).** Let `\Phi(R)` be a rational function of one variable, real-analytic at `R=1` (no pole there), and nonconstant. Let `O(z)=\Phi(R(z))` with `R=R(z)=I_2/I_1`, `R(0)=1`. Then:
1. `\mathcal B O(t)` has a branch point at `t=2`.
2. If `\Phi'(1)\ne0`, its leading logarithmic coefficient is
   \[
   C_O=-\frac{2}{\pi}\Phi'(1),\qquad
   \mathcal B O(t)=-\frac{2}{\pi}\Phi'(1)\log(1-t/2)+\text{analytic}.
   \]
3. If `\Phi'(1)=0` (but `\Phi` nonconstant), the leading log cancels, but the branch at `t=2` persists at higher order: writing `m\ge2` for the first nonzero Taylor coefficient of `\Phi` at `R=1`, `\mathcal B O(t)` has a `(t-2)^{m-1}\log(1-t/2)` branch at `t=2` and Borel radius still `2`.

**Proof.** Expand `\Phi(R)=\Phi(1)+\sum_{m\ge1}a_m(R-1)^m`. By report, `\mathcal B(R-1)` has log coefficient `-2/π`; for `m\ge1`,
\[
\mathcal B((R-1)^m)=-\frac{2}{\pi}\sum_{j=0}^m\binom mj(-1)^{m-j}j\,\log(1-t/2)+\text{analytic}
\]
whose coefficient is `-2m(1-1)^{m-1}/\pi`, equal to `-2/π` for `m=1` and `0` for `m\ge2`. This gives items 1-2. For `m\ge2`, the iterated convolution/derivative product rule of report (`B(fg)=d/dt\int_0^t Bf(s)Bg(t-s)\,ds`) with `B(R-1)(0)=0` and `B(R-1)` logarithmic at `t=2` yields a nonzero `(t-2)^{m-1}\log` term from the `m`-fold endpoint expansion; numerically `m=2` is checked below. The singularity location stays `t=2`. ∎

**Remark 2.2 (multivariate finite spin truncation).** If a finite-support truncation involves finitely many spin ratios `R_j=I_{2j+1}/I_1` (or Wilson `r_j=(2j+1)R_j`), the same chain rule gives
\[
C_\Phi=-\frac{2}{\pi}\sum_{j\in\mathbb Z+\frac12}2j+1\ \frac{\partial\Phi}{\partial r_j}\Big|_{\{r_j=2j+1\}}
\]
taking only half-integer spins for the leading log (integer-spin ratios have zero leading log but still branch at `t=2` at higher order). Thus any nonconstant finite-spin rational observable retains a `t=2` branch unless an explicit derivative cancellation occurs at `R=1`; there is no algebraic cancellation from normalization, logs, products, or connected subtraction.

### 2.2 Examples: unnormalized, normalized, free energy, multi-plaquette (`PROVED` algebra + `NUMERICAL`)

Let `G(R)=2R^4+32R^8+224R^{10}` (report area≤10 all-fundamental coarse-plaquette polynomial). Exact arithmetic:
\[
G(1)=2+32+224=258,\qquad
G'(1)=4\cdot2+8\cdot32+10\cdot224=2504.
\]
Using `R(0)=1`, `R'(0)=-3/2`, the exact low-order expansion is
`G(z)=258-3756 z+25662 z^2-\frac{216435}{2}z^3+\cdots`.

| observable `\Phi(R)` | `\Phi(1)` | `\Phi'(1)` | exact `C_\Phi` | `E_\Phi=-C_\Phi` | numerical `E` (N=80, 6-pt Rich.) |
|---|---:|---:|---:|---:|---:|
| unnormalized `G=2R^4+32R^8+224R^{10}` | 258 | 2504 | `-5008/π≈-1594.095910` | `1594.095910` | `1594.10757` (rel. `7.3×10^{-6}`) |
| free energy `\log(1+G)` | 0 (value `\log259`) | `2504/259` | `-5008/(259π)≈-6.154810` | `6.154810` | `6.154785` (rel. `4.1×10^{-6}`) |
| normalized `2R^4/(1+R^4)` | 1 | 2 | `-4/π≈-1.273240` | `1.273240` | `1.273243` (rel. `2.6×10^{-6}`) |
| connected toy `N_{12}/D-N_1N_2/D^2`* | `488/9` | `13600/27` | `-27200/(27π)≈-320.6677` | `320.6677` | `320.6684` (rel. `2.1×10^{-6}`) |

\* Connected multi-plaquette toy: `D=1+2R^4`, `N_1=N_2=2R^4`, `N_{12}=4R^8+160R^{12}`. At `R=1`: `D=3`, `N_1=N_2=2`, `N_{12}=164`, `C(1)=488/9`, `C'(1)=13600/27`. The `160R^{12}` term represents a connected two-plaquette contribution; the disconnected `4R^8` term cancels in `C=N_{12}/D-N_1N_2/D^2`, but the connected derivative at `R=1` is nonzero and the `t=2` log persists.

For each example, the numerical extraction uses the exact relation `E_k=k2^k[z^k]f/k!` and Richardson extrapolation over `k=75,\dots,79` from the float Bessel series to `N=80`; exact Fractions confirm `R_1=-3/2`, `R_2=3/8`, `G_0=258`, `G_1=-3756` and match the float series for `k≤12` (`checks_output.txt` §B-C). The exact singularity `C_\Phi` is fixed by report independently of the numerical extrapolation.

**Higher-order branch when `\Phi'(1)=0` (`PROVED` + `NUMERICAL`).** For `\Phi(R)=(R-1)^2`, `E_k=k2^k[z^k]\Phi/k!` tends to `0` as `k→∞` (values `-0.21276,-0.10058,-0.06587,-0.04961` at `k=20,40,60,79`), while `kE_k=-4.255,-4.023,-3.952,-3.920` tends to a nonzero constant; this is the `(t-2)\log` branch at `t=2` with leading log coefficient zero. So `\Phi'(1)=0` does not move the Borel radius above `2` and does not improve the exponential rate `2<c_*`.

**Corollary 2.3 (finite-support H2 forms; `PROVED` structural).** The H2 quadratic forms `A,B,C` (and normalized block ratios) are built from finitely many normalized expectations, conditional expectations, variances, products and ratios at any fixed finite support truncation. If the truncation is nonconstant in the face ratios, applying Proposition 2.1 (or Remark 2.2) term-by-term shows every such finite-support form carries a `t=2` branch; accidental cancellation for a special `f` would require the exact derivative combination to vanish, which is not an identity of the H2 definition and does not remove the branch for general trial functions/observables. In particular the `t=2` branch cannot be removed by passing from unnormalized correlators to normalized forms, free energies, or multi-plaquette connected combinations.

---

## 3. All-area/spin sum at weak coupling: nonuniformity and obstruction O-C1

### 3.1 Spin dependence of the `t=2` log coefficient (`PROVED`)

For spin `j\in\frac12\mathbb Z_{\ge0}`, set
\[
R_j^{\rm norm}(z):=\frac{I_{2j+1}(1/z)}{I_1(1/z)}=\frac{c_{2j}}{c_0},\qquad
r_j(z):=(2j+1)R_j^{\rm norm}(z)=\frac{a_j}{a_0},
\]
with `c_{2j}=2I_{2j+1}/β` and `2j` an integer. By §1:
\[
C_{R_j^{\rm norm}}=\frac{(-1)^{2j}-1}{\pi}
=\begin{cases}
-2/\pi,& j\in\mathbb Z+\frac12\quad(2j\ \text{odd}),\\[2pt]
0,& j\in\mathbb Z\quad(2j\ \text{even}),
\end{cases}
\]
and for the Wilson character ratio `r_j=(2j+1)R_j^{\rm norm}`:
\[
C_{r_j}=\frac{(2j+1)\bigl((-1)^{2j}-1\bigr)}{\pi}
=\begin{cases}
-2(2j+1)/\pi,& j\in\mathbb Z+\frac12,\\[2pt]
0,& j\in\mathbb Z.
\end{cases}
\]
For integer `j` the leading log cancels (`PROVED` report even-index ratio), but the branch at `t=2` remains of higher order (just as in Proposition 2.1(3)). The exact formula is verified by high-order extraction for `j=1/2,1,3/2,2,5/2` in `checks_output.txt` §D: `E_\lim=2(2j+1)/π` for half-integer `j` (`4/π,8/π,12/π`) and `E_\lim=0` for integer `j`.

### 3.2 Nonuniformity at weak coupling (`PROVED`)

At fixed finite `β` on a finite torus, the character expansion converges absolutely: for large `j`, `I_{2j+1}(β)∼(β/2)^{2j+1}/(2j+1)!`, so `r_j` decays factorially (at `β=10` in `checks_output.txt`, `r_j=1.01, 3.5×10^{-2}, 1.8×10^{-4}, 2.2×10^{-7}, 1.4×10^{-14}` for `j=2.5,5,7.5,10,15`). This is a fixed-`β` statement.

At weak coupling, for every fixed spin `j`,
\[
R_j^{\rm norm}(\beta)\longrightarrow 1,\qquad r_j(\beta)\longrightarrow 2j+1
\qquad(\beta\to\infty),
\]
confirmed by Bessel evaluation (`R_j^{\rm norm}` at `β=10,20,40` approaches 1; `checks_output.txt` §D). The spins dominating the sum scale with `β` (`j\sim\beta`), so no fixed-spin truncation is uniform at `β→∞`. Moreover, the formal `t=2` log coefficient of a term with a face of half-integer spin `j` contains the factor `(2j+1)` (times spin-network amplitude and other dimensions), which grows without bound; half-integer spins are present in every face where fusion permits them. Hence the formal sum over all spins of `C_{r_j}` is not absolutely summable (its terms do not tend to zero). This is obstruction O-C1: **there is no termwise all-spin cancellation theorem from local character data**, because the object being summed is not the weak-coupling series.

A sharp explicit check of nonuniformity uses the all-fundamental area≤10 polynomial: at `R=1` it evaluates to `G_{\le10}(1)=258`, while the exact coarse-plaquette expectation satisfies `<χ_{1/2}(V_P)>→χ_{1/2}(I)=2`; its `z^1` coefficient is `-3756`, while the exact fine `L=4` coarse-plaquette coefficient is `-63/16=-3.9375` (`QUOTE` report exact `Q(4,2)=63/16`, where `<χ>/2=1-(63/32)z+\cdots`). Higher-area/spin terms must cancel O(1) and O(1/β) discrepancies of this size; termwise Borel-log summation cannot see this cancellation.

### 3.3 Consequence for cancellation in the "full all-area/spin sum"

`PROVED` obstruction: the phrase "the `t=2` log coefficient of the full all-area/spin sum" is not defined by summing the finite-support log coefficients (the sum diverges/does not decay); it can only mean the `t=2` singularity of the analytic continuation of the exact finite-torus weak-coupling Borel transform, which is governed by the full action's Laplace/pushforward density, not by the character graph series. Therefore:
- finite-support persistence (Proposition 2.1) does **not** imply persistence in the exact full observable;
- absence of a termwise sum does **not** prove cancellation either;
- the exact question must be settled in the full 4D Laplace representation, done next.

---

## 4. Exact 4D finite-torus Laplace structure and the `t=2` obstruction

### 4.1 When can the exact Borel transform have a `t=2` branch? (`PROVED` criterion + `PROOF SKETCH WITH GAPS`)

By the report §2.1 Laplace dictionary, for a finite-torus unnormalized expectation `I_h(\beta)=\int e^{-\beta A(U)}h(U)\,d\mu_{\rm Haar}` (after factoring the trivial `e^{βP}`), write `I_h(\beta)=\int_0^{2P}e^{-\beta a}\rho_h(a)\,da`. After separating the `a=0` zero-mode sector (report `t=0` logs; O-B4), the pure-power Borel transform is `\mathcal BI_h(t)=\int_0^t \rho_h(s)\,ds` formally. A logarithmic branch at `t=2` requires a singularity of the analytic continuation of `\rho_h` at `a=2` (a critical value of the complexified action `A_{\mathbb C}` on `SL(2,\mathbb C)^{E}`, or a pinch/cut singularity reaching `2`). If `2` is not a critical value on the relevant continuation, `\rho_h` is locally holomorphic at `2` and `\mathcal BI_h` has no branch point at `t=2` (cuts from lower critical values are separate: they start below `2`, and any nonlinear operation can convolve lower singularities to `2`; see §4.4).

Labels: the Laplace representation and local analyticity statement are `PROVED` analytic identities under the standard pushforward/Laplace setup (report §2.1); the identification of all possible complex singularities of `A` is not proved.

### 4.2 Real `{0,\pi}` saddles: the single-plaquette `π` saddle is forbidden in 4D (`PROVED`)

Let `\theta_p` be the SU(2) plaquette angle (`\tfrac12\operatorname{Tr}U_p=\cos\theta_p`). At any configuration with every plaquette holonomy `U_p\in\{I,-I\}` (`\theta_p\in\{0,\pi\}`), `A(U)` is stationary: the first variation of `\cos\theta_p` vanishes because `\sin\theta_p=0` for every plaquette. Let `S=\{p:U_p=-I\}`.

**Cube parity.** For every elementary 3-cube (`3`-cell), the product of its six face holonomies around the cube boundary is `I` (contractible boundary; when all face holonomies are central `\pm I`, their product is the sign `(-1)^{|S\cap\partial\text{cube}|}`). Hence
\[
|S\cap\partial\text{cube}|\equiv 0\pmod 2
\qquad\text{for every cube.}
\]
Thus `S` is a mod-2 2-cocycle (dual closed 2-surface).

**Single `π` plaquette fails parity.** A single plaquette belongs to `4` cubes (two choices of either of the two transverse directions); each such cube sees exactly one `-I` face, odd. Hence action `A=2` (one `\theta_p=\pi`) is **not** a critical configuration of the full 4D lattice action on any torus with `L\ge2`.

**Minimal nonzero `{0,\pi}` action.** On an `L^4` torus with `L\ge3`, the minimum support of a nonempty cube-parity cocycle is `6`:
- a single link sign flip `U_e=-I` (all other links `+I`) gives the `6` plaquettes containing `e`; each cube containing `e` has exactly `2` of them, and all other cubes `0`, so parity holds; action `A=2\cdot6=12`;
- exhaustive enumeration of connected plaquette sets of size `≤5` in the infinite 4D cubic lattice finds `0` nonempty cube-parity cocycles (`checks_output.txt` §E, 291,786 connected sets checked); at size `6`, the single-link star is a cocycle;
- wrapping `Z_2` flux planes have support `L^2` (`≥9` for `L\ge3`, action `2L^2`); on `L=2` a wrapping plane has support `4`, action `8` (still `>c_*`).

Thus on legal fine tori (`L\ge8`), the minimal nonzero real `{0,\pi}` critical action is `A=12`, and the `t=2` single-plaquette Bessel saddle is absent. All nonzero `{0,\pi}` critical values are `2m` with `m\ge6` (`12,16,20,\ldots`), or `2L^2` for winding planes.

**Other real critical channels (`PROVED` for constant abelian; `PROOF SKETCH WITH GAPS` for full classification).** Constant `U(1)`-subgroup links with constant field strength `θ=2π n/L^2` in one plane satisfy the lattice Yang-Mills equations in all SU(2) directions (first variation in off-diagonal directions has zero trace against the `U(1)` plaquette), giving exact real critical points with
\[
A_{\rm flux}=L^4\Bigl(1-\cos\frac{2\pi n}{L^2}\Bigr)\xrightarrow[L\to\infty]{}2\pi^2 n^2
\]
(`L=4,8,16`, `n=1`: `19.486840, 19.723360, 19.738218`, all `>c_*` and approaching `2π^2=19.739209`). Continuum/lattice instanton sectors have action `\approx2\pi^2` (`QUOTE` report). We do not classify all non-`{0,\pi}` real critical points here; any such point with `A=2` is not excluded by the cube-parity argument, but the explicit local compact single-plaquette mechanism is excluded.

**Interpretation.** The exact 4D real-action/Laplace sector has no critical value at `A=2` from the `{0,\pi}` mechanism; the nearest nonzero real channels are at least `A\approx12` (or flux/instanton `\approx2\pi^2`). Thus the finite-support `t=2` log branch is a truncation artifact as far as real saddles are concerned: it cancels in the exact full 4D Laplace density if there is no complex critical value/cut at `a=2`. This is the main structural difference from 2D/decoupled plaquettes, where a single `π` plaquette is allowed (no cube constraint) and `t=2` persists (`COUNTEREXAMPLE` to universal cancellation in §5).

### 4.3 What is proved about exact full 4D H2 forms

**Proposition 4.1 (conditional exact cancellation at `t=2`; `PROVED-CONDITIONAL`).** Let `A,B,C` denote the exact finite-torus H2 quadratic forms (or normalized block differences/free-energy combinations) and let `\rho_h` be the pushforward densities of the unnormalized integrals entering them, after factoring the trivial `e^{βP}` and separating the `a=0` zero-mode sector (`QUOTE` report). Assume:
- **(C1)** for every such `h`, the analytic continuation of `\rho_h` has no singularity at `a=2` (in particular `2` is not a complex critical value on the relevant cycles);
- **(C2)** no two lower singularities of the relevant Borel transforms convolve to `t=2` in the finite products/ratios/logs/variances defining `A,B,C` (a condition that holds automatically if all nonzero singularities lie outside a disk containing `0` and `2` on their summands, e.g. if all `|t_{\rm sing}|>\sqrt2` or if the relevant sums avoid `2`).
Then the exact weak-coupling Borel transforms of `A,B,C` have no `t=2` logarithmic branch on every finite torus. In the character representation the nonzero finite-support `t=2` coefficients must cancel non-termwise (O-C1) in the exact sum.

**Proof sketch.** By §4.1, absence of `a=2` singularity in `\rho_h` makes each unnormalized Laplace transform analytic at `t=2` in the pure-power Borel variable; normalized expectations are ratios with nonzero denominator at `β=\infty` (or after factoring flat-connection zero modes), products are Borel convolutions whose singularities are sums of input singularities, and `\log`/variance operations preserve local analyticity at `t=2` under (C2); hence the forms have no `t=2` branch. Conversely, a nonzero singularity of `\rho_h` at `a=2` (or a convolution coincidence `t_1+t_2=2` in the nonlinear combinations) produces a `t=2` branch unless its Stokes coefficient cancels among terms. ∎ (`PROVED-CONDITIONAL` on (C1)-(C2).)

**Sharp obstruction / open gap (`PROOF SKETCH WITH GAPS`, `CONJECTURE` for actual 4D).** No input in report or the present data excludes:
1. a **complex** critical value of the complexified 4D lattice action `A_{\mathbb C}` at exactly `a=2` (or a non-`{0,\pi}` real critical point at `A=2`);
2. a lower complex singular `t_1` (with `|t_1|\le c_*`, O-B3) that survives in the exact series and appears directly at `2` via nonlinear convolution/ratios/free energy (e.g. `t_1+t_2=2`), even if `2` itself is not a critical value;
3. nonperturbative finite-volume/zero-mode/log-Borel structures (O-B4) that change the pure-power Borel transform before `t=2` is even defined.

Therefore:
- **Unconditional statement "the `t=2` branch cancels in the exact full 4D H2 forms" is not proved.** It is proved for the real `{0,\pi}` mechanism (which is the only mechanism visible in finite-support Bessel coefficients) and holds conditionally under (C1)-(C2).
- **Unconditional statement "the `t=2` branch persists" is false at the level of real `{0,\pi}` saddles; persistence is possible only via complex critical values/cuts at `a=2` (or convolution coincidences) and is not established by the all-area/spin character sum, which is nonuniform at weak coupling.**
- The sharp obstruction is the pair of conditions: (i) non-summability of the termwise all-area/spin log coefficient series (O-C1), and (ii) absence of a theorem excluding complex critical values/cuts at `a=2` (and lower singularities in `|t|\le c_*`) in the complexified 4D action (O-B3).

---

## 5. Solvable exact models: persistence in normalized/free energy/multi-plaquette when the local saddle is allowed

To separate normalization/free-energy/multi-plaquette algebra from 4D-specific cancellation, consider the exact single-plaquette SU(2) integral (and decoupled/2D plaquettes, where a single `\theta=\pi` plaquette is an allowed real saddle because there is no cube/Bianchi constraint).

For the asymptotic series `S_\nu` of `I_\nu` (after factoring `e^\beta/\sqrt{2\pi\beta}`), §1 gives `C_{S_\nu}=(-1)^{\nu+1}/π` for integer `\nu\ge0`. Hence (`PROVED` algebra; `NUMERICAL` extraction in `checks_output.txt` §F):

| single-plaquette quantity | weak-coupling Borel log coefficient `C` | lateral jump magnitude `2π|C| e^{-2β}` |
|---|---:|---:|
| `S_1` (`I_1`) | `+1/π` | `2 e^{-2β}` |
| `S_2` (`I_2`) | `-1/π` | `2 e^{-2β}` |
| `S_0` (`I_0`) | `-1/π` | `2 e^{-2β}` |
| normalized `R=I_2/I_1` | `-1/π-(+1/π)=-2/π` (`QUOTE` report) | `4 e^{-2β}` |
| normalized `I_1/I_0` | `+1/π-(-1/π)=+2/π` | `4 e^{-2β}` |
| free energy `\log I_0` | `-1/π` (constant/log prefactors analytic) | `2 e^{-2β}` |
| product `I_0^2` (two plaquettes) | `2(-1/π)=-2/π` | `4 e^{-2β}` |

Numerical extraction gives `E_\lim=-C=+0.63661975` for `I_1/I_0` vs `2/π=0.63661977` (`rel. 4.2×10^{-8}`) and `E_\lim=+1/π=0.31830988` for `\log S_0` vs `1/π=0.31830989` (`rel. 2.2×10^{-8}`). Thus:
- normalization does not cancel `t=2` (ratios keep nonzero `C`);
- free energy keeps `t=2`;
- multi-plaquette products keep `t=2`;
- in a 2D/decoupled-plaquette model the exact finite-volume observables have real `\pi`-plaquette saddles at action `2`, so the `t=2` branch is genuinely present in the exact weak-coupling series, not only in truncations.

This is a `COUNTEREXAMPLE` to the universal algebraic claim "normalization/free energy/multi-plaquette cancels the `t=2` branch". In 4D, the cube parity of §4.2 is what removes the local single-`π` saddle; it does not remove possible complex critical values, which is the open obstruction.

---

## 6. Status table

| Item | Result | Label |
|---|---|---|
| Finite-support chain rule `O=Φ(R)` | `C_Φ=-2Φ'(1)/π` if `Φ'(1)≠0`; if `Φ'(1)=0`, `t=2` branch persists at `(t-2)^{m-1}\log`; radius 2 remains | `PROVED` |
| `G_{\le10}=2R^4+32R^8+224R^{10}` | `G(1)=258`, `G'(1)=2504`, `C=-5008/π`, jump `10016 e^{-2β}`; numerical `E` rel. err `7.3×10^{-6}` | `PROVED` algebra + `NUMERICAL` |
| Normalized/free-energy/multi-plaquette finite-support examples | nonzero `C`: log(1+G) `-5008/(259π)`, `2R^4/(1+R^4)` `-4/π`, connected toy `-27200/(27π)`; checks `~10^{-6}` | `PROVED` + `NUMERICAL` |
| Spin dependence | `C_{R_j^{\rm norm}}=-2/π` for half-integer `j`, `0` leading for integer `j`; `C_{r_j}=-2(2j+1)/π` grows; integer-`j` branch remains at higher order | `PROVED` + `NUMERICAL` |
| All-area/spin weak-coupling sum | character expansion nonuniform as `β→∞`; formal log-coefficient sum has non-decaying/growing terms; `G_{\le10}(1)=258` vs exact `2`, `G_{\le10}` `z^1=-3756` vs exact L=4 `-63/16` | `PROVED` obstruction O-C1 (`QUOTE` report exact coefficient) |
| Exact 4D Laplace criterion | nonzero Borel singularities require `ρ_h` singularity at `a=2` (critical value/complex saddle) after zero-mode separation; cuts/convolution can also reach `2` | `PROVED` analytic identity / `PROOF SKETCH WITH GAPS` for complex classification |
| 4D `{0,π}` saddles | cube parity forces even `-I` faces per cube; single `π` plaquette forbidden; minimal support 6 (single link flip), action `12`; wrapping planes `2L^2`; local search ≤5 finds none | `PROVED` (local exhaustive check `NUMERICAL`/exact) |
| Constant abelian flux saddles | `A_flux=L^4(1-cos(2πn/L^2))≈2π^2 n^2` (`L=4,8,16`: `19.4868, 19.7234, 19.7382`); all `>c_*` | `PROVED` algebra / `QUOTE` channel context |
| Conditional exact cancellation in full H2 forms at `t=2` | holds under no singularity at `a=2` and no lower-singularity convolution to `2`; finite-support branch must cancel non-termwise | `PROVED-CONDITIONAL` |
| Complex critical value at `a=2` / lower complex saddles in `|t|≤c_*` | not excluded; exact persistence criterion; full real non-`{0,π}` saddle classification incomplete | `PROOF SKETCH WITH GAPS` / `CONJECTURE` gap |
| Solvable single-plaquette/decoupled models | `t=2` persists in `R` (`-2/π`), `I_1/I_0` (`+2/π`), `log I_0` (`-1/π`), `I_0^2` (`-2/π`); 2D single `π` saddle allowed | `PROVED` + `NUMERICAL`; `COUNTEREXAMPLE` to universal normalization cancellation |
| Full 4D `(H2)` | No proof and no counterexample produced here | - |

---

## 7. Files, reproducibility, and limits

- `BOREL_CANCELLATION.md` - this report.
- `borel_cancellation_checks.py` - pure-stdlib checks:
  - **A:** constants `c_*=3π²/11`, tuning slope, `2<c_*<12<2π²`;
  - **B:** exact Fraction Bessel ratio `R=I_2/I_1` (`R_1=-3/2,R_2=3/8`), exact low-order `G` coefficients (`G(0)=258,G_1=-3756`), `C=-5008/π`, float `N=80` Richardson extraction;
  - **C:** chain-rule examples (unnormalized, `log(1+G)`, normalized ratio, connected multi-plaquette toy), `(R-1)^2` higher-order branch;
  - **D:** half-integer/integer spin log coefficients, finite-`β` Bessel ratios and factorial spin cutoff, weak-coupling mismatch (`258` vs `2`, `-3756` vs `-63/16`);
  - **E:** 4D cube parity for single `π` plaquette, single-link star action `12`, exhaustive connected cocycle search through size `5` (none; size `6` star works), wrapping-plane and constant-abelian flux actions;
  - **F:** solvable single-plaquette `I_1/I_0`, `log S_0`, free-energy/ratio persistence checks.
- `checks_output.txt` - captured output of `python3 borel_cancellation_checks.py` (exit 0).

**Limits/caveats.** The exact area≤10 graph coefficients `2,32,224` and the exact L=4 `Q(4,2)=63/16` are quoted from report, not re-enumerated here; the Bessel series, chain-rule coefficients, spin logs, `{0,π}` parity, minimal cocycle search, and single-plaquette asymptotics are independently checked. The constant-abelian-flux critical values are exact for the stated `U(1)`-subgroup configurations; no exhaustive classification of all real or complex critical points of the 4D lattice action is claimed. The `t=2` absence statement for exact 4D observables is unconditional only for the `{0,π}` real saddle mechanism and conditional under (C1)-(C2) for the full Laplace/pushforward sector; complex critical values/cuts remain an open gap, and `t=0` zero-mode/log sectors (O-B4) are quoted from report. No fabricated proof of full 4D cancellation or persistence is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
