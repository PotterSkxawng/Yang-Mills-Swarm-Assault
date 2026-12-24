# report - C25 Bridge/Consumer 1: Strictly Positive Perron-Normalized Trace Obstructions and mass-gap route / block-averaging route Transfer Chains

**Campaign:** C25 (Moonshot: independent proof/refutation from scratch) · **Role:** B1 Bridge/Consumer 1 · **Wave:** report
**Labels (stated once):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. `PROVED` below refers to exact finite algebra/rational certificates or stated model-class theorems. **Actual 4D SU(2) Wilson lattice gauge theory, its mass gap, and the Clay problem remain `OPEN`; no result below proves or refutes an actual 4D Wilson input.**

---

## 0. Verdict

1. **New certified strict-positivity obstruction (`PROVED` + `COUNTEREXAMPLE`).** Two rational symmetric **5×5 strictly positive** transfer matrices `T_A,T_B` with common simple Perron eigenvalue `1` and spectra
   `{1, 1/13, 5/13, 8/13, 12/13}` and `{1, 2/13, 3/13, 10/13, 11/13}`
   satisfy `Tr T_A^n=Tr T_B^n` for `n=1,2,3` (`3, 31/13, 27/13`), first differ at `n=4` by `720/28561`, and have distinct positive mass gaps `log(13/12)=0.0800427...` and `log(13/11)=0.1670541...` (ratio `2.08706...`). This upgrades the C25 trace-bootstrap no-go from diagonal/abstract or positive-but-shifted pairs to the **entrywise-positive Perron-Frobenius class with equal dimension and common Perron eigenvalue**.
   A second certified pair of **8×8 strictly positive rational symmetric** matrices with Thue-Morse spectra `{0,3,5,6,9,10,12,15}` and `{1,2,4,7,8,11,13,14}` has equal traces `60,620,7200` through `n=3` and difference `1536` at `n=4`, closing the chief-dossier open item “positive realization for K=3” (top eigenvalue differs `15` vs `14`; the 5×5 pair has common Perron `1`).
2. **mass-gap route bridge (trace criteria, fixed box, exact RG, finite torus).** The positive one-moment shortcut is exact: `X(s)=log Tr R^s<=c=1/8192` implies `b_s=Tr R^s-1<=δ=e^c-1` and `sE_1>=L=log(1/δ)=9.010852311502157...`. Outside `b_s<1`, finite trace data do not determine a gap (our 5×5 pair has `b_s=2,18/13,14/13` equal for `s=1,2,3`). Exact RG on 2D SU(2) does not close on the Wilson family (adjoint mismatch `-x^4/24`), forcing multi-loop/adjoint couplings in any 4D RG truncation. The exact `2^4` wrapping defect `log Z_{2^4}-16f_bulk=(3/32)β^4+O(β^6)` refutes naive `L=2` bulk calibration.
3. **block-averaging route bridge (coherence → weighted coherence/M2; loop moments; dynamics).** The repaired product-Gaussian theorem (report, independently verified in C25 by report/419) gives all-`g` `R_coh(g)<=n'^3` with sharp `C=1`, and the product-Gaussian fibre margin is `α_D=1`. With `\widetilde W:=||A^{-1/2}CC^*A^{-1/2}||` (report) and `W:=n'^2\widetilde W=n'^2||C^*A^{-1/2}||^2` (report), the exact identity `\widetilde W=R_coh L/n'^4` gives, on the chaos-2 trial `g=c^2-1`, exact `L=3/[4(2n'+1)]`, `\widetilde W=1/[2n'(2n'+1)]<=1/(4n'^2)`, hence `W<=1/4` and `κ<=1/(4n'^2)` (M2 with `K=1/4` on that trial). For **all** `g`, the exact remaining missing lemma is a short-tail bound `L(g)<=C_L/n'`; if proved, it yields `\widetilde W<=C_L/n'^2`, `(W)` with constant `C_L`, and `κ<=C_L/n'^2` by the sharp fibre sandwich. No actual-Wilson coherence, fibre margin, or M2 input is proved.
4. **Files/checks.** `checks.py -> checks.log`: **26 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, reads no files. Public candidate submitted through `release-process/submit_public.py --wave report --slot report`.

---

## 1. Strictly positive rational transfer-matrix pairs (`PROVED` / `COUNTEREXAMPLE`)

### 1.1 Perron-normalized PTE 5×5 pair

Take
\[
D_A=(1,\tfrac1{13},\tfrac5{13},\tfrac8{13},\tfrac{12}{13}),\qquad
D_B=(1,\tfrac2{13},\tfrac3{13},\tfrac{10}{13},\tfrac{11}{13}).
\]
Let
\[
A_A=\begin{pmatrix}
0&5/4&-21/10&1/4&-12/5\\
-5/4&0&-31/20&-2&-39/20\\
21/10&31/20&0&3/2&-11/20\\
-1/4&2&-3/2&0&-53/20\\
12/5&39/20&11/20&53/20&0
\end{pmatrix},\quad
A_B=\begin{pmatrix}
0&39/10&239/20&-283/20&239/20\\
-39/10&0&3/20&-11/4&-2/5\\
-239/20&-3/20&0&-7&-51/20\\
283/20&11/4&7&0&89/10\\
-239/20&2/5&51/20&-89/10&0
\end{pmatrix}.
\]
Both are rational skew-symmetric. Define the rational orthogonal Cayley matrices
\[
H_A=(I-A_A)(I+A_A)^{-1},\qquad H_B=(I-A_B)(I+A_B)^{-1},
\]
and put `T_A=H_A diag(D_A) H_A^T`, `T_B=H_B diag(D_B) H_B^T`.

**Theorem 1 (`PROVED`; exact rational certificate).**
1. `H_A^T H_A=H_B^T H_B=I`, so `T_A,T_B` are rational symmetric with spectra exactly `D_A,D_B`.
2. Every entry of `T_A` and `T_B` is strictly positive: the minimum entries are approximately `1.65558e-2` and `2.65656e-2` (exact positive rationals in `checks.log`). Both are primitive Perron-Frobenius matrices with simple Perron eigenvalue `1`.
3. `Tr T_A^n=Tr T_B^n` for `n=1,2,3`, with values `3, 31/13, 27/13`; at `n=4`,
   \[
   \operatorname{Tr}T_A^4-\operatorname{Tr}T_B^4=\frac{720}{28561}=\frac{720}{13^4}\ne0.
   \]
4. The mass gaps differ: `g_A=log(13/12)=0.080042707674...`, `g_B=log(13/11)=0.167054084663...`, ratio `2.087061888817...`.

*Proof/certificate.* The PTE identity `{1,5,8,12}` vs `{2,3,10,11}` gives equal power sums `26,234,2366` through degree 3 and difference `720` at degree 4; scaling by `1/13` and adjoining the common Perron eigenvalue `1` gives (3). Rational orthogonality of the Cayley transform of a skew matrix gives (1); exact `Fraction` evaluation of all 25 entries verifies (2). `checks.py` performs every check exactly. ∎

**Consumer meaning.** Even in the class of strictly positive, primitive, finite-dimensional reflection-positive transfer matrices with a common simple Perron eigenvalue and known dimension, **three exact power traces do not bound the mass gap** (here by a factor `2.087`). This strictly strengthens the abstract/diagonal no-go and complements report Theorem 2; it sits exactly in the `b_s>1` regime outside the one-moment trace shortcut of §2.1.

### 1.2 Thue-Morse K=3 strictly positive 8×8 pair (closing C25 dossier item 1)

Let
\[
D_A^{(3)}=(0,3,5,6,9,10,12,15),\qquad D_B^{(3)}=(1,2,4,7,8,11,13,14),
\]
the even/odd popcount subset sums of `{1,2,4,8}`. With the rational skew matrices `A_A^{(3)},A_B^{(3)}` recorded in `checks.py` (denominators 20), the Cayley construction gives rational symmetric strictly positive `8×8` matrices `T_A^{(3)},T_B^{(3)}` with these exact spectra (minimum entries approximately `2.170e-2` and `1.342e-1`), satisfying
\[
\Tr(T_A^{(3)})^n=\Tr(T_B^{(3)})^n=60,620,7200\quad(n=1,2,3),\qquad
\Tr(T_A^{(3)})^4-\Tr(T_B^{(3)})^4=89924-88388=1536.
\]
This is `PROVED`/`COUNTEREXAMPLE` (strict positivity) and supplies the strictly positive K=3 realization requested in the C25 dossier; top eigenvalues are `15` vs `14`, so for Perron-normalized comparison use the 5×5 pair above.

---

## 2. mass-gap route consumer chains (fixed box, traces, exact RG, finite torus)

### 2.1 Trace criterion: one-moment positive vs finite-moment obstruction

Let `R=T/λ_max(T)` have simple top eigenvalue `1`, excited `1>λ_1>=...`, `X(s)=log Tr R^s`, `b_s=Tr R^s-1`, `sE_1=-log λ_1^s`.

**Transfer theorem (`PROVED`; consumer form of report Thm 1/3).**
- If `b_s<1`, one moment gives `sE_1>=log(1/b_s)`. Under the one-box target `X(s)<=c=1/8192`, `b_s<=δ=e^c-1=1.220777633837710765...e-4` and
  \[
  sE_1\ge L=\log(1/\delta)=9.010852311502157306... .
  \]
- If `b_s>=1`, no finite list of trace moments alone bounds the gap without a rank/tail hypothesis: our 5×5 primitive positive pair gives identical `Tr T^n` (`n=1,2,3`) and gaps `log(13/12)` vs `log(13/11)`; report/425/420 give the general-K and continuous `eps->0` families.

**mass-gap route implication.** C02/C03 trace-based tests must either use the single-time bound `X_T<=c` (then `sE_1>=L` immediately) or supply a certified `(rank,tail)`/operator-norm approximation (`K>=D` via Newton-Weyl). Sampling several finite traces `T=1..K` and inferring a gap is invalid even for primitive positive transfer matrices. Exact constants `c,δ,L` were rechecked in `checks.py` (rational `c<δ<c/(1-c)` and arithmetic).

### 2.2 Exact RG non-closure (2D SU(2); 4D bridge `OPEN`)

C25-02/report proves the exact two-plaquette shared-link fusion
\[
W_x(V)=\sum_j b_j(x)\chi_j(V),\quad b_j=\frac{c_j(x)^2}{2j+1},\quad c_j=\frac{(2j+1)I_{2j+1}(2x)}{x},
\]
and shows no real `y` and `A` make this Wilson form `A exp(y χ_{1/2})`: matching `j=1/2` forces `y(x)` and leaves
\[
\frac{b_1}{b_0}-\frac{c_1(y)}{c_0(y)}=-\frac{x^4}{24}+O(x^6),\qquad
\frac{b_{3/2}}{b_0}-\frac{c_{3/2}(y)}{c_0(y)}=-\frac{x^6}{72}+O(x^8).
\]
Because `{χ_j}` are orthonormal in `L^2(SU(2))`, any Wilson-form approximation `A exp(y χ_{1/2})` to the exact decimated weight has `L^2` error at least `|b_1-b_0 c_1(y)/c_0(y)| = b_0 x^4/24+O(x^6)`. Thus dropping the adjoint/multi-loop channel has a fixed nonzero local error at order `x^4`.

**mass-gap route consumer consequence (`PROVED` model class; 4D `OPEN`).** For C08/C06/C19, exact RG must carry at least the adjoint/multi-loop couplings (in 4D, each link sits in `2(d-1)=6` plaquettes, so one-link integration produces multi-plaquette operators); a single-coupling Wilson truncation cannot be exact. Necessary missing lemma: uniform control of the generated multi-loop coupling tail / `(CF)_SN` positivity (C08), or a rigorous 4D six-plaquette fusion estimate. This is not a 4D Wilson closure claim.

### 2.3 Exact finite-torus wrapping defect (consumer warning to C02/C03/C09)

report proves on the `2^4` SU(2) Wilson torus (16 sites, 64 links, 96 plaquettes) that there are 24 weight-4 closed `GF(2)` 2-chains (coordinate 2-tori) and no weight-2/3/5 chains, hence
\[
\log Z_{2^4}(\beta)=96\log c_1(\beta)+24(c_2/c_1)^4+O(\beta^6),\qquad
\log Z_{2^4}-16f_{\rm bulk}=24(c_2/c_1)^4+O(\beta^6)=\frac{3}{32}\beta^4+O(\beta^6),
\]
and for the plaquette `P_{2^4}-P_bulk=+(1/256)\beta^3+O(\beta^5)`.

**Consumer consequence.** A `2^4` finite torus differs from bulk already at order `β^4` because a wrapping 2-torus has area 4, below the first bulk closed surface (unit 3-cube boundary, area 6). Any C02/C03/C09 `L=2` bulk calibration must subtract the exact 24-plane counterterm or use `L>=3`. Additionally, weight-6 census is `64` (8 cube boundaries + 56 non-cube wrapping sheets), so the `β^6` finite-volume coefficient must include the 56 wrapping surfaces.

### 2.4 Dynamics benchmark (single plaquette only)

C25-04/report proves the single-plaquette central heat-bath spectral gap is exactly
\[
g(x)=1-\frac{I_2(2x)}{I_1(2x)},
\]
with certified brackets `g(1)∈[0.566872573278,0.566872573278]` (width `<2e-70`) and `g(1/2)∈[0.759806276130,0.759806276130]`. The corresponding single-plaquette Poincaré constant is `C_P(x)=1/g(x)`, numerically `1.764064883608` at `x=1` and `1.316124953710` at `x=1/2`. This is a benchmark only: the 4D local link heat bath has overlapping plaquettes and no tensorization; volume-uniform Poincaré/LSI `(LP)` remains `OPEN`.

---

## 3. block-averaging route consumer chains

### 3.1 Repaired product-Gaussian coherence input and remaining short-tail lemma

**Input (`PROVED`, product-Gaussian straight-path testbed).** The repaired pair-certificate proof (report; independently report, report) gives
\[
R_{\rm coh}(g)\le n'^3\qquad\text{for all mean-zero coarse }g,
\]
with sharp `C=1`. It supersedes the gapped report `A`-orthogonality proof (cross-`A` entries such as `1/8` are nonzero; report/418 audit valid). The product-Gaussian fibre spectrum is exact `{1}` in chaos 1, `{1,1+1/(2n')}` in chaos 2, `{1,1+2^{1-m}/n',1+1/n' (m-2)}` in chaos `m>=3`, hence `λ_min(D_block)=1`, `α_D=1` (report).

**Exact transfer identity (report; re-stated for the repaired input).** With `D(g)=Σ_x||w_x(g)||²`, `L(g)=D(g)/(n'^4 A(g))∈[0,1]`, define
\[
\widetilde W:=\|A^{-1/2}CC^*A^{-1/2}\|=\sup_g\frac{\|\sum_x w_x(g)\|^2}{n'^8A(g)},\qquad
W:=n'^2\widetilde W=n'^2\|C^*A^{-1/2}\|^2.
\]
Then exactly
\[
\widetilde W(g):=\frac{R_{\rm coh}(g)L(g)}{n'^4},\qquad W=n'^2\widetilde W,
\]
and the sharp fibre sandwich (report) is `W/(c_0 n'^2)<=κ<=α_D W/n'^2` in that normalization.

**Consequence 1 (exact chaos-2 trial, `PROVED`).** For `g=c_e^2-1` (`He_2` single edge):
\[
R_{\rm coh}=\frac23 n'^3,\qquad L=\frac{3}{4(2n'+1)}\le\frac{3}{8n'},\qquad
\widetilde W_{\rm trial}=\frac{1}{2n'(2n'+1)}\le\frac{1}{4n'^2}.
\]
Hence on this trial `W_trial=n'^2\widetilde W_trial=n'/(2(2n'+1))<=1/4` and `κ<=1/(4n'^2)` using `α_D=1`, giving M2 with explicit `K=1/4` on the trial channel. With the repaired all-`g` `C_R=1` inserted for the same `L`, one gets the weaker unconditional-on-trial `\widetilde W<=3/(8n'^2)`, `W<=3/8`, `κ<=3/(8n'^2)` (`K=3/8`).

**Missing lemma for all-`g` M2 (`OPEN`; exact statement).**
\[
\text{(Short-tail lemma)}\qquad \sup_{g\in H_c\setminus0} n'L(g)<\infty
\quad\Longleftrightarrow\quad
L(g)\le\frac{C_L}{n'}\quad\forall g .
\]
If proved with constant `C_L`, then the repaired `C=1` theorem immediately gives all-`g` `\widetilde W<=C_L/n'^2`, `(W)_{C_L}`, and with `α_D=1` all-`g` M2 with `κ<=C_L/n'^2`. Without it, `R_coh<=n'^3` and `L<=1` alone give only `\widetilde W<=1/n'` (`W<=n'`, `κ<=1/n'`), one power short: exactly the missing input flagged by report. Exploratory exact-geometry checks on small supports (`n'=4,6,8`) found `n'L(g)<=0.86` (single edge exact `n'L=1/2`; multi-edge values up to `~0.86`), supporting `C_L=1` but not proving it. This is the precise block-averaging route gap between C25's repaired coherence theorem and the C11/C12 consumer chain.

**Connection to C11/C12 constants (`PROVED-CONDITIONAL`).** If the short-tail lemma holds with `C_L`, then in report coarse units `n'=n_j=2n_{j-1}`, `κ_j<=C_L/(4n_{j-1}^2)<=C_L/(8n_{j-1})`, so `K_1=C_L/8` feeds the report Consumer Theorem 5.1 with `a_0=1,K_W=C_L` (sample trial `C_L=3/8` gives `K_1=3/64`; exact chaos-2 trial `C_L=1/4` gives `K_1=1/32`). Together with `(S)` SDPI margin `α_SDPI<=u-m`, `(B)` `β_0<=1+K_0/n`, and the report sharp Gram closure, this produces explicit `C_B*`, `Γ_k`, `ϖ`, and repaired gap `m_*^imp`. Actual-Wilson `(F),(W),(S),(B)` remain `OPEN`.

### 3.2 Loop-moment indeterminacy and finite-loop block-averaging route tests

C25-03/report gives the positive atomic class measure
\[
\nu=\frac1{10}(\delta_{\sqrt3}+\delta_{-\sqrt3})+\frac25(\delta_{1/\sqrt2}+\delta_{-1/\sqrt2})
\]
on `SU(2)` whose Wilson-loop expectations `W_n=∫χ_{1/2}(U^n)dν` match Haar for `n=1,...,5` (`0,-1,0,0,0`) and differ at `n=6` by exactly `+1/2` (`1/2` vs `0`). Consequently any finite-loop-moment OPE/Ward/H2/`BP_loc` truncation retaining only winding `<=5` cannot distinguish this positive measure from Haar, while the next loop differs by `1/2`. Consumer consequence for C19/C14/C22: a finite moment/Schwinger-Dyson truncation must be augmented by analyticity, the full infinite hierarchy, or a uniform tail/multiplicity estimate; finite loop data alone do not determine `(H2)`/loop-law inputs.

### 3.3 Other C25→block-averaging route / mass-gap route interfaces

- **C25-01/our 5×5 pair → C02/C03/block-averaging route bootstrap:** trace-only inference of gap is blocked even in primitive positive Perron class; use one-moment `X(s)<=c` or `(rank,tail)` Newton-Weyl interface (report Thm 3).
- **C25-02 → C08/C06/C19:** exact RG non-closure forces multi-loop/adjoint couplings; missing uniform coupling tail.
- **C25-04 → dynamics/Glauber block-averaging route:** single-plaquette exact gap only; missing volume-uniform Poincaré/LSI and multi-plaquette overlap control.
- **report → C02/C03/C09:** exact `2^4` wrapping counterterm; fixed-cutoff character tail table `(4,7,11)` at β=1, `(6,9,15)` at β=11/5, `(8,13,20)` at β=5, `(12,17,26)` at β=10 for `ε=10^{-3},10^{-6},10^{-12}` quantifies truncation wall at crossover.

---

## 4. Explicit consumer-chain ledger (C25 → C01-C25)

| C25 result (source) | Consumer campaign/node | Explicit implication / transfer constant | Necessary missing lemma |
|---|---|---|---|
| Our PTE-5×5 (Theorem 1), TM-8×8 | C02 fixed-box traces; C03 `(CTL)_s`; C22 bridge | Strictly positive primitive Perron-1 matrices: `Tr T^n` equal `n=1,2,3`, gaps `log(13/12)` vs `log(13/11)` | rank/tail `K>=D` or `η`; or direct `X_T<=c` (then `sE_1>=L`) |
| One-moment theorem (report Thm1) | C02/C03/`(B_tun)`; C05 | `X(s)<=c=1/8192 => b_s<=δ=e^c-1 => sE_1>=L=9.010852311502157...` | actual-Wilson `X_N(s)<=c` uniform along principal tuning; `b_s<1` in physical box |
| C25-02 exact RG (report) | C08 CFN; C06 truncation; C19 OPE | exact 2D adjoint mismatch `-x^4/24`; Wilson-only single-coupling exact RG impossible; 4D link has 6 plaquettes | 4D six-plaquette fusion + uniform multi-loop/adjoint tail `(CF)_SN` |
| C25-03 loop moments (report) | C19 Ward/OPE; C14 H2; C22 | `W_1..W_5` Haar-matched by positive `ν`, `W_6` differs `+1/2`; finite loop data underdetermine next loop | full IBP/SD hierarchy + positivity/analyticity/tail |
| C25-04 heat-bath gap (report) | block-averaging route dynamics; C12/C13 | exact `g(x)=1-I_2(2x)/I_1(2x)`; `C_P(1)≈1.76406488`, `C_P(1/2)≈1.31612495` | local link/block heat-bath volume-uniform Poincaré or LSI; not single-plaquette |
| report `2^4` wrapping | C02/C03/C09 | `logZ-16f_bulk=24(c_2/c_1)^4+...=(3/32)β^4+...`; `P_{2^4}-P_bulk=+β^3/256+...`; 24 weight-4, 64 weight-6 chains | subtract 24-plane counterterm; `L>=3` bulk calibration; β^6 surface weights |
| Repaired product-Gaussian `C=1` (report/416/419) | C10/C14; block-averaging route M2 | `R_coh(g)<=n'^3` all `g`; with exact trial `L=3/[4(2n'+1)]`, `\widetilde W=1/[2n'(2n'+1)]<=1/(4n'^2)`, `W<=1/4`, `κ<=1/(4n'^2)` | all-`g` short-tail lemma `L(g)<=C_L/n'` (and actual-Wilson coherence/`α_D`) |
| report fibre sandwich + spectra | C11/C12 | `α_D=1` product-Gaussian; `κ<=α_D W/n'^2`; if `L<=C_L/n'` then all-`g` M2 `K=C_L` | actual-Wilson `α_D`, `(S)`, `(B)`, `(H1)` and intermediate laws |

---

## 5. Red-team audit, scope, credits

- **No toy-to-Wilson overclaim.** The 5×5 and 8×8 pairs are abstract finite transfer matrices, not local 4D lattice gauge transfer matrices; they refute moment-only implications in the primitive positive symmetric class, not any Wilson-specific theorem. The product-Gaussian coherence theorem is a product-measure testbed theorem; actual 4D SU(2) Wilson `R_coh`, `α_D`, `(W)/(M2)`, `(H1)`, `E`, `(B_tun)`, `(O4c)`, `(SI+)`, `c_2^∞=B_L`, `L10` remain `OPEN`.
- **Constant/quantifier audit.** `c=1/8192`, `δ=e^c-1`, `L=9.010852311502157...`; PTE `{1,5,8,12}/{2,3,10,11}` sums `26,234,2366`, fourth difference `720`; traces and gaps exact; `T_A,T_B` dimensions both 5 (and 8), Perron simple 1 for the 5×5 pair. The 8×8 Thue-Morse pair has distinct top eigenvalues `15,14`; do not use it as Perron-normalized evidence (use the 5×5 pair).
- **Conflict audit.** report's “C=1 OPEN” was written before the report repair; report/419 independently re-derive and certify the pair-certificate repair. report `A`-seam orthogonality is false (`1/8`) and must not be cited; cite report/416/419. C10 dossier/report status `OPEN in [1,2]` is superseded. report's `(C_R,C_L)=(2/3,3/8)` was for the `He_2` trial; with repaired all-`g` `C_R=1`, the same trial gives `K=3/8` (weaker than exact chaos-2 `W=1/[2n'(2n'+1)]`, `K=1/4`) and does not prove all-`g` `L<=C_L/n'`.
- **Credits/inputs read (read-only):** internal report/117/130/134/171/222/360/376/417/421 and report/171/222/409/416/418/419/422/425; external work only as comparator/context from the report/HANDOFF ledger (Shoal, an external public claim existence-only package, Alpöge-Sussman cite-only, Goldstein-Guevara/balaban-lean, Francescato 3D SU(2), Piazza-Shen, Smith/One Cube, rStation/arhancanli cite-only); no external code or unlicensed material copied. No new external fetch was made in this slot.

## 6. Files and reproducibility

- `working archive/report/REPORT.md` - this report.
- `working archive/report/checks.py` → `checks.log` - pure stdlib exact rational certificate: **26 PASS / 0 FAIL** (PTE identity, 5×5 Cayley orthogonality/positivity/spectra/traces/gaps, 8×8 Thue-Morse Cayley certificate, bridge constant arithmetic).
- Public submission via `release-process/submit_public.py --wave report --slot report`; `public repository` untouched.

**Final status line:** Theorem 1 (PTE-5×5 positive Perron-1 pair) and TM-8×8 certificate: `PROVED` / `COUNTEREXAMPLE` (finite transfer class); trace one-moment theorem and exact RG/torus/dynamics statements: `PROVED` (model class); consumer chains: `PROVED` or `PROVED-CONDITIONAL` with named missing lemmas; actual 4D SU(2) Wilson / Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
