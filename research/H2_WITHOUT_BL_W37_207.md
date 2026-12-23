# H2 without uniform BL: exact Z2 tube closed form and rational certificates

**Slot:** report · **Wave:** report · **Role:** E3 Exploit-Computation
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every theorem below is a finite-lattice / operator-algebra / low-dimensional statement. **No claim below is an actual 4D SU(2) Wilson theorem.**

---

## 0. Bottom line

1. **New exact rational closed form for the 2D Z2 gauge tube (`PROVED` for the certified cases; all-even-`Lx` extension `OPEN`).** For the `Lx × 2` Z2 tube with base-link cubes `n'=2`, `u = tanh β = p/q ∈ (0,1)` rational, exact rational symmetric forms on the coarse orbit space (dimension `2^{Lx/2+1}`) give
   \[
   \varepsilon_X(u)=\frac{u^4}{1+u^4+u^8},\qquad
   \|S\|=2L_x\,\varepsilon_X(u)=\frac{2L_x u^4}{1+u^4+u^8}.
   \tag{0.1}
   \]
   `(0.1)` is **exactly certified for `Lx=4,6` and `u∈{1/2,1/5,1/10}`** by (i) an exact rational kernel/eigenvector certificate `Ssym y = ε Asym y`, `Ssym y = λ D y` and (ii) an exact rational Bareiss positive-definiteness bracket `(λ+δ)D−Ssym ≻ 0`, `(ε+δ)Asym−Ssym ≻ 0`. It matches all nine report float rows `(m=0.5,0.2,0.1; Lx=4,6,8)` to `≤2×10⁻⁹` (`checks.py` F). Consequence (`PROVED` for the certified cases, and conditional on `(0.1)` for all even `Lx`):
   - `||S|| = 2Lx ε_X → ∞` linearly at every fixed `u>0`, so **uniform-in-`Lx` absolute `(BL)` fails**;
   - `n' ε_X = 2u^4/(1+u^4+u^8) ≤ 2/3` (exact identity `2/3 − n'ε_X = 2(1−u^4)^2/[3(1+u^4+u^8)] ≥ 0`), so **normalized `p=1 (X_avg)` holds uniformly in `Lx` and `u` with `B=2/3`**;
   - `ε_X` is exactly `Lx`-independent and rational, upgrading report's `NUMERICAL` 2D tube table to exact arithmetic.

2. **Exact rational `p=1 (X_avg)` certificates for the 1D Ising block-product separator (`PROVED` finite certificates).** Working directly at rational `t=tanhβ=p/q` (not the float `β` of earlier reports):
   - `L=4,n=1,t=1/10`: exact rational Bareiss certificate gives
     `0.01016312762388 ≤ n' ε_X ≤ 2541/250000 = 0.010164` (gap `8.7×10⁻⁷`);
   - `L=4,n=1,t=1/3`: `0.12704850815 ≤ n' ε_X ≤ 127049/1000000 = 0.127049` (gap `4.9×10⁻⁷`);
   - `L=6,n=1,t=1/10`: rigorous outward-rounded interval LDL gives
     `0.01014726388 ≤ n' ε_X ≤ 1271/125000 = 0.010168` (gap `2.1×10⁻⁵`).
   Thus `n' ε_X(L)` is shown with exact/rigorous certificates to be stable to `<0.1%` between `L=4` and `L=6`, while the exact F-mode `⟨F,SF⟩/L → q_1(t)>0` proves `||S|| ≥ L(q_n(t)−o(1)) → ∞`. Combined with the trivial `S≤A` (`ε_X≤1`), this is a certified local-Gibbs separator: **uniform BL fails while normalized `(X_avg)` and finite-scale H2 constants stay tame**.

3. **1D Ising all-L BL divergence independently re-verified (`PROVED` analytic; exact F-mode enumeration checks).** The symbolic polynomial identity
   \[
   N_n(t)=2t(1-s)^2+2s(1-t)^2+(1-t)^2(1-s)^2=(1+t^2)(1+s^2)-4ts,\qquad s=t^{2n+1},
   \]
   is verified identically in `ℤ[t,s]` (`checks.py` A1, exact zero difference). Direct exact rational F-mode enumeration at `L=4,6`, `n=1,2`, rational `t∈{1/10,1/3,1/2,9/10}` satisfies `|⟨F,SF⟩/(LZ)−q_n(t)| ≤ 6t^{2L}/(1−t²)` in all tested rows and reproduces report's quoted values to `≤10⁻¹²` (`checks.py` B).

4. **Boundary-rank counterexample independently re-certified (`COUNTEREXAMPLE`, exact rational).** At `L=4,n=1,t=1/10`, exact `Fraction` Gaussian elimination on `D_x=M_x−P_T` gives `rank_Q(D_x)=8` (even cube, `|T|=1`) and `4` (odd cube, `|T|=2`); at `n=2` gives `4`/`2`; all equal `2^{L−|T(x)|}` and exceed the claimed `q²=4`. The step `g_x=(I−P_T)F` is not `σ(c_{T(x)})`-measurable (`F=c_0c_1,T={0}` gives `g(c)=c_0c_1` on the product baseline, varying with `c_1`). This confirms report/167/291 and **corrects the stale `rank≤q²` claim repeated in report/166/213**; no finite-boundary-rank bypass exists.

5. **BL vs H2 separation and actual-Wilson status.** On constant-aspect/minimal tori `p=1 (X_avg)` still implies `(BL)` with explicit factor `≤256` (`16λ⁴` general aspect; quoted report/165/167/169/172, checked here algebraically). On growing aspect the 1D Ising and exact 2D Z2 tube examples separate them: `(BL)` diverges linearly while normalized `(X_avg)` is `L`-independent and `(H2)` finite-scale constants are tame. **Actual 4D SU(2) Wilson `(BL)`, `p=1 (X_avg)`, `(H2)` at weak coupling/tuning remain `OPEN`; no breakthrough claim is made.**

---

## 1. Objects and exact identities (`QUOTE`/`PROVED`, restated)

Fine probability law `μ'`, block map `c`, coarse law `μ^c=c_*μ'`, `U F=F∘c`, `P'_x` fine cube-exterior conditional expectation, `P_T=E_{μ^c}[·|c_{E\setminus T(x)}]`:
\[
D_x=M_x-P_T=(I-P_T)M_x(I-P_T)\succeq0,\quad M_x=U^*P'_xU,\quad
S=\sum_xD_x,\quad A=\sum_x(I-P_T),\quad 0\le D_x\le I-P_T,\quad S\le A\le|X'|I .
\]
\[
(X_{\rm avg})(\varepsilon_X)\iff S\preceq\varepsilon_X A,\qquad
\varepsilon_X=\max\operatorname{eig}(S_{\rm sym},A_{\rm sym})\ \text{on }\mathbf 1^\perp,
\]
with value coordinates `S_sym = D_p S_val`, `A_sym = D_p A_val`, `D_p=diag(p_c)`, both symmetric rational matrices with kernel `span{1}`. For `F(c)=∏_y c_y`, `⟨F,SF⟩_μ = F^T S_val F` normalized by `Z=Σp_c`. `(H2)` is exactly `C_A^{-1}Π_V+C_B^{-1}T_c ⪯ L'` with sharp Schur constants (`QUOTE` `1D2D_THEOREM` Thm 1, `H2_RP_SPECTRAL`).

**No-bypass algebra (`PROVED`, report/167; checked by arithmetic in report reports):** if `ε_X ≤ B/n'`, then `||S|| ≤ (B/n')|X'| = B(2L/n')^4 n'^3` (`b=2,d=4`). On minimal `L=n'+4`, `C_∂ ≤ (2+8/n')^4 B ≤ 256B` (max `256` at `n'=4`, limit `16`). On growing aspect `L/n'→∞` the factor grows like `(L/n')^4`, so no `L`-uniform BL follows; the 1D Ising and exact Z2 tube examples realize exactly this linear-in-`L` BL divergence with bounded normalized `(X_avg)`.

---

## 2. Pillar A - 1D Ising product-block separator and exact rational certificates

Model (`QUOTE`/`PROVED`, report/167): periodic 1D Ising ring of `M=2L` spins, block-product map `c_y=σ_{2y}σ_{2y+1}`, `n'=2n`, `t=tanhβ=p/q∈(0,1)`, coarse law
\[
\mu^c(c)=2^{-L}\prod_y(1+tc_y)\,\frac{1+t^LF(c)}{1+t^{2L}},\qquad F(c)=\prod_yc_y,\quad \|F\|_{L^2(\mu^c)}=1 .
\]
For the full-support character, exact finite-`L` formulas give
\[
\lim_{L\to\infty}\frac{\langle F,S_LF\rangle}{L}=q_n(t)=\frac{t^{2n}[(1+t^2)(1+t^{4n+2})-4t^{2n+2}]}{1-t^{4n+2}}>0,\qquad
\lim_{L\to\infty}\frac{\langle F,A_LF\rangle}{L}=a_n(t)=2-t^{2n}(1+t^2)>0 .
\]

### 2.1 Symbolic positivity and direct exact F-mode checks (this slot)
- `checks.py` A1 expands both sides of the sum-of-squares identity in `ℤ[t,s]`, `s=t^{2n+1}`: difference `{}` (zero polynomial). Hence `N_n(t)>0` for all `t>0`, `q_n(t)>0`, and uniform BL fails (`PROVED` analytic via `||S_L||≥⟨F,S_LF⟩=L(q_n(t)+o(1))`).
- `ising_fmode.py` computes `⟨F,SF⟩`, `⟨F,AF⟩` directly from integer weights `w[s]=∏(q+pη_i)` and exact group sums, without dense matrices. Exact `Fraction` checks (`checks.py` B):
  - `L=4,n=1,t=1/10`: `qbar=0.01009600019510`, `q_n=0.01009602019602`, diff `−2.000×10⁻⁸`, bound `6.061×10⁻⁸`;
  - `L=6,n=1,t=1/10`: `qbar=0.01009602019402`, diff `−2.000×10⁻¹²`, bound `6.061×10⁻¹²`;
  - matches report quoted `qbar` (`0.0100960001951`, `0.0100960201940`) and ratio `⟨F,SF⟩/⟨F,AF⟩` (`0.00507362204`, `0.005073631938`) to `<10⁻¹²`.
  - `L=4,6`, `t=1/3,1/2`, `n=1`, plus `L=4,n=2,t=1/10,9/10`, all satisfy the exact finite-`L` bound with positive `qbar`. Table in `checks.log` §B.

### 2.2 Exact rational `p=1 (X_avg)` certificates (this slot; new)
At rational `t=p/q` all orbit sums `p_c`, group sums and `S_sym,A_sym` are exact rationals (`ising1d_exact.py`). For a rational value vector `v`, `v^T S_sym v / v^T A_sym v` is a rigorous lower bound on `ε_X`; positivity of `B A_sym − n' S_sym` on the complement of `1` (drop last row/column) certifies `n'ε_X ≤ B`. Certificates:

| `L` | `n` | `t` | certified lower bound on `n'ε_X` | certified upper `B` | method | gap |
|---:|---:|---:|---:|---:|---|---:|
| 4 | 1 | 1/10 | `0.010163127623880873` | `2541/250000 = 0.010164` | exact rational Bareiss (`exact_bareiss_pd`) | `8.7×10⁻⁷` |
| 4 | 1 | 1/3 | `0.12704850815426752` | `127049/1000000 = 0.127049` | exact rational Bareiss | `4.9×10⁻⁷` |
| 6 | 1 | 1/10 | `0.010147263876627309` (exact F-mode) | `1271/125000 = 0.010168` | outward-rounded interval LDL | `2.1×10⁻⁵` |

Additional diagnostics: float `L=4,n=1,t=1/10` gives `ε_X=0.0050815638119406`, `||S||=0.0403854751431`; float `L=6` gives `ε_X=0.00508157367118`, `||S||=0.0605783307404`; `n'ε_X≈0.01016313` at both `L`, while `||S||` grows linearly in `L` (`qbar>0` exact). At `L=4,t=1/3`: `ε_X=0.0635242540771`, `||S||=0.475598770593`; at `L=6`: `ε_X=0.0636536738228`, `||S||=0.714885345207`. All float diagnostics agree with exact operators to rounding. **Caveat:** earlier reports used `β=0.1,0.3` (where `t=tanhβ≈0.099668,0.291313`); this slot uses exact rational `t=1/10,1/3`, so its float `ε_X` values differ slightly (e.g. `0.00508156` vs quoted `0.00504735`) - both are correct for their respective parameters. `F`-mode values at `t=1/10` agree exactly with report.

**What is proved vs open (1D Ising).** `PROVED` (quoted analytic + exact checks): uniform-in-`L` `(BL)` fails for every `β>0,n≥1`; `ε_X≤1` universally; F-mode ratio `→q_n(t)/a_n(t)>0` finite `L`-independent; certified `p=1` upper bounds at the table rows show `n'ε_X` stays `O(1)` across `L=4,6` at `t=1/10`. `OPEN`: an all-`L`, all-`β` proof that `sup_L ε_X(L) ≤ C(t)/n'` (and all-`L` H2 uniform constants) for interacting 1D Ising; the finite certificates support but do not prove the uniform statement. Not claimed: any 4D Wilson consequence.

---

## 3. Pillar B - boundary-rank counterexample (`COUNTEREXAMPLE`, exact rational)

`ising_fmode.rank_Dx_exact` builds the value-coordinate matrix `D_x=M_x−P_T` in exact `Fraction` arithmetic and computes its rank over `ℚ` by exact Gaussian elimination (`exact_core.rank_q`). Results (`checks.py` §D):

| `L` | `n` | `t` | cube parity `x` | `|T|` | `rank_ℚ(D_x)` | `2^{L−|T|}` | `nc=2^L` |
|---:|---:|---:|---|---:|---:|---:|---:|
| 4 | 1 | 1/10 | even `0` | 1 | **8** | 8 | 16 |
| 4 | 1 | 1/10 | odd `1` | 2 | **4** | 4 | 16 |
| 4 | 2 | 1/10 | even `0` | 2 | 4 | 4 | 16 |
| 4 | 2 | 1/10 | odd `1` | 3 | 2 | 2 | 16 |

- The even `n=1` rank `8>4=q²` is an exact rational certificate refuting `1D2D_THEOREM` Thm 2(5)/Thm 3 (`rank≤q²=4`), independently confirming report/167/291 (and our `L=4,n=2` values).
- Non-measurability witness: on two coarse bits with `T={0}`, `F=c_0c_1`, `P_T` conditions on `c_1`; on the product baseline `E[c_0|c_1]=0`, so `g_x(c)=c_0c_1`, which changes when `c_1` changes (`g(1,1)=1`, `g(1,−1)=−1`): `g_x∉σ(c_{T})`. The valid exact frame is `D_x=A_xA_x^*` with `A_xh=(I−P_T)E_{\mu'}[h|c]` over the **full** fine exterior, whose rank grows as `2^{L−|T|}`; no `L`-independent finite boundary-rank reduction exists.

**Erratum carry-forward:** report item 3/§5 item 2b and report already flag report/166/213 for repeating the old `≤q²` claim; this report supplies the exact rational re-certificate and re-states the corrected statement.

---

## 4. Pillar C - exact 2D Z2 gauge tube (`PROVED` certified cases; new closed form)

### 4.1 Exact construction (`z2_exact.py`)
2D Z2 gauge on the fine `Lx×2` torus (`Lx` even), `Lc=Lx/2`, base-link cube `n'=2`, fine graph gauge-fixed on a spanning tree (`nbits=2Lx+1`, `Nf=2^{2Lx+1}`), coarse orbit space `nc=2^{Lc+1}`. For rational `u=tanhβ=p/q`, integer weights `w[a]=∏_p(q+pU_p)`. Conditional expectations use fundamental-cycle holonomies of exterior subgraphs (`cycle_masks`, copied conceptually from report but all arithmetic integer/rational). Symmetric forms `S_sym=D_pS_val`, `A_sym=D_pA_val` have rational entries with denominators only orbit-group sums, so exact Bareiss/rank arithmetic is fast for `nc=8,16`.

### 4.2 Exact rational certificates (this slot)
For each `(Lx,u)` below, `z2_certify.py` checks an **exact rational kernel** (`S_sym y = λ D_p y`, `S_sym y = ε A_sym y`) by `Fraction` RREF, and an **exact rational PD upper bracket** `(λ+δ)D_p−S_sym ≻0`, `(ε+δ)A_sym−S_sym ≻0` on `1^⊥` via `exact_bareiss_pd`. Exact results:

| `Lx` | `u=p/q` | `ε_X = u^4/(1+u^4+u^8)` | `||S|| = 2Lx ε_X` | exact cert |
|---:|---:|---|---:|---|
| 4 | 1/2 | `16/273` | `128/273` | kernel + Bareiss PD (`lam`, `eps`) |
| 4 | 1/5 | `625/391251` | `5000/391251` | exact |
| 4 | 1/10 | `10000/100010001` | `80000/100010001` | exact |
| 6 | 1/2 | `16/273` | `64/91` (`=192/273`) | exact |
| 6 | 1/5 | `625/391251` | `2500/130417` (`=7500/391251`) | exact |
| 6 | 1/10 | `10000/100010001` | `40000/33336667` (`=120000/100010001`) | exact |

- `ε_X` is identical for `Lx=4` and `Lx=6` (and matches report `Lx=8` floats).
- `||S||` satisfies `||S||(6,u)−||S||(4,u)=4ε_X(u)` and `||S||(4,u)=8ε_X(u)` exactly; i.e. `||S||=2Lx ε_X` on all six certified points.
- `||S||` kernel dimension is `1`; `ε_X` has nonconstant kernel (dimension 4 at `Lx=4`, 8 at `Lx=6`, reflecting spin/anchor symmetry), and the rational Rayleigh quotient equals the candidate exactly.

### 4.3 Exact consequences and report reconciliation
- **BL divergence (`PROVED` for certified cases; conditional on (0.1) all even `Lx`):** at fixed `u>0`, `||S|| = 2Lx ε_X(u) ≥ 2Lx u^4/3 → ∞` linearly; `C_∂=||S||/2 = Lx ε_X` diverges like `Lx`.
- **Uniform `p=1 (X_avg)` (`PROVED` for certified cases; verified numerically Lx=8):**
  \[
  n'\varepsilon_X = 2\varepsilon_X = \frac{2u^4}{1+u^4+u^8}\le \frac23,\qquad
  \frac23-n'\varepsilon_X = \frac{2(1-u^4)^2}{3(1+u^4+u^8)}\ge0,
  \]
  with equality only at `u=1`. So `ε_X ≤ (2/3)/n'` with `B=2/3` independent of `Lx` and `u`.
- **report float reconciliation (`checks.py` F):** exact formula reproduces all 9 quoted rows to `≤2×10⁻⁹`:
  `m=0.5`: `||S||=0.468864468864, 0.703296703297, 0.937728937729` (`Lx=4,6,8`), `ε_X=16/273=0.058608058608`;
  `m=0.2`: `ε_X=625/391251=0.001597440007`, `||S||=4,6,8 ×... = 0.012779520052, 0.019169280079, 0.025559040105`;
  `m=0.1`: `ε_X=10000/100010001=0.000099990001`, `||S||=0.000799920000, 0.001199880000, 0.001599840000`.
- **Status of all-`Lx` proof:** the closed form `(0.1)` is `PROVED` at the six exact points and `NUMERICAL`-consistent with `Lx=8`; a uniform all-even-`Lx` proof via transfer matrix/symmetry reduction is `OPEN` (would upgrade the tube to an all-`Lx` exact rational separator family). Even at the certified points, this is already a new exact rational instance of BL-divergent / normalized-`X_avg`-bounded gauge model.

---

## 5. Separation of `(BL)` from `(H2)` and what remains open

1. **Logic (`PROVED` algebra, quoted report/167/172):** `(BL)+(BP_f) ⇒ (X_avg)` with `ε_X≤C_∂/(ϖn')`; conversely `(X_avg)(B/n') ⇒ (BL)` on bounded-aspect tori with `C_∂≤B(bL/n')^d` (`≤256B` minimal `d=4`), and on growing aspect only `C_∂≤B(L/n')^d`. Therefore:
   - on minimal/bounded-aspect tori, `(BL)` and `p=1 (X_avg)` are equivalent up to explicit constants - **no bypass there**;
   - on arbitrary/growing aspect, `(BL)` is strictly stronger: 1D Ising (`||S||~L`, `ε_X` L-stable) and the exact Z2 tube (`||S||=2Lx ε_X`) separate them.
2. **H2 vs X_avg:** `(X_avg)` enters the H2 consumer chain `(F)+(D)+(X_avg) ⇒ S(n',n;C_A,C_B)`, but `(H2)` itself is exact Schur `C_A^{-1}Π_V+C_B^{-1}T_c⪯L'`; finite-scale `H2` constants in 1D Ising (`M=8`) are `L`-independent numerically while `||S||` grows, and in the tube `ε_X` is exact rational `Lx`-independent while `||S||` grows linearly. The full all-`L` uniform H2 constant proof for interacting 1D Ising and for the tube remains `OPEN`.
3. **Actual 4D SU(2) Wilson (`OPEN`):** neither `(BL)` `||S||≤C_∂n'^3`, nor `p=1 (X_avg)`, nor weak-coupling/tuned `(F),(BP_f),(D)` is proved. Known unconditional strong-coupling H2 windows remain `β_W<0.029683` (v7+shell) / `<0.045019` (refined) and `(F),(BP_f),(D)` only for `|β_W|<64/357≈0.17927` (`QUOTE` report reports); all far below crossover. No breakthrough result here.
4. **No-go kill status carried forward:** unweighted `(Loc)` false (strictly positive finite-range Gibbs; BL_BCK), `(BC_K)` with `L`-independent `K` false for actual Wilson `0≤β_W≤1/300`, `(WLE)_ξ` false at `β_W=0`; finite boundary rank `≤q²` false (this slot + report/167). Do not relaunch these routes.

---

## 6. External adaptation (method comparison only; independent arithmetic)

- **Yi Yu, Zenodo 25530047** (created 2026-12-22; certified SU(3) plaquette bounds at β=6; no licence → **cite only, no copy**; per report, AI agents, unrefereed, no Lean) uses a verification-package format: exact rational certificates plus two independent checkers and corruption tests. **Comparison:** our `checks.py` + `exact_core.py` + `z2_certify.py` adopt the same certificate pattern - explicit rational eigen/kernel vectors and exact rational PD brackets checked independently - but contain **no external numbers or code** from Yi Yu or rStation; their bounds are not used as inputs and are not a 4D mass-gap result. Our certificates certify only finite low-dimensional toy/separator identities.
- **rStation exact rational certificates** (AI-generated preprints, unrefereed, no explicit licence → cite URLs, no copy) similarly package finite arithmetic checks; our slot re-derives every quantity from scratch in stdlib Python, so all arithmetic in this report is independently verified here. No external estimate closes or bounds `(H2)`, `(BL)`, `(X_avg)`, or `E`.
- **Credit:** Shoal (`shoal.club/shoal/yang-mills-mass-gap`, issues #8/#11); OpenAI October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); rStation papers (AI-generated, no explicit licence, cite only); Yi Yu Zenodo 25530047 (no licence, cite only); report survey and report/165/167/169/172 internal reports.

---

## 7. Audit of inherited numbers and errata

- **report 2D Z2 tube floats:** all 9 rows (`m=0.5,0.2,0.1; Lx=4,6,8`) reconciled to exact closed form `(0.1)` within `2×10⁻⁹`; report's statement "`||S||` arithmetic in `Lx`" is exact with slope `2ε_X`, and `ε_X` is exactly `Lx`-independent for the certified cases (not just float). report's `Lx=8` remains `NUMERICAL` until exact build/certificate is run.
- **report 1D Ising quotes:** exact `qbar` and ratio values at `t=1/10,L=4,6` reproduced to `<10⁻¹²`; formula agrees with exact F-mode enumeration.
- **report/166/213 stale boundary-rank `≤q²` claim:** corrected/confirmed false by exact `rank_ℚ(D_x)=8>4` at `L=4,n=1` (and rank pattern `2^{L−|T|}`); non-load-bearing for report's main OPEN conclusion because delocalized modes already obstructed uniform BL, but must be corrected in any public export.
- **Parameter convention warning:** earlier 1D Ising tables use `β=0.1,0.3` (so `t=tanhβ`); this report's exact rational certificates use `t=1/10,1/3,1/2,9/10` directly. Do not compare `ε_X=0.00508156` (this report, `t=1/10`) with `0.00504735` (report, `β=0.1`) as a discrepancy - exact `F` mode at matching `t` agrees.
- **Interval certificate scope:** `L=4` 1D Ising and all six Z2 tube certificates use exact rational Bareiss (`exact_bareiss_pd`); only the `L=6` 1D Ising upper bracket uses outward-rounded IEEE-754 interval LDL (`float_interval_ldl_pd`, power-of-two scaling). Exact rational kernel/Rayleigh checks are used everywhere. Re-run with method `decimal` for arbitrary-precision directed-rounding Decimal verification if desired (`certify_ising.py ... decimal`).

---

## 8. Reproducibility

All files under `[internal archive]`; Python 3.9.6 stdlib only. Run from that directory:

```sh
python3 checks.py > checks.log 2>&1      # 68 PASS / 0 FAIL, ~21 s
python3 z2_certify.py                    # exact 2D Z2 tube certificates (6 cases)
python3 certify_ising.py                 # default L=4 exact 1D Ising certificates
python3 certify_ising.py 6,1,1,10,interval
python3 ising_fmode.py                   # exact F-mode tables and quote checks
python3 ising_fmode.py rank              # exact boundary-rank counterexample
```

Files:
- `exact_core.py` - rational Bareiss/rank/Jacobi helpers; `interval_cert.py` - exact Bareiss PD, Decimal interval LDL, outward-rounded float interval LDL.
- `ising1d_exact.py` - exact rational 1D Ising symmetric forms and F-mode; `ising_fmode.py` - fast exact F-mode enumeration + limit formulas + exact `rank_ℚ(D_x)`; `certify_ising.py` - exact/interval `p=1 (X_avg)` certificates.
- `z2_exact.py` - exact rational 2D Z2 tube weights/forms; `z2_certify.py` - exact closed-form kernel + PD certificates and reconciliation.
- `checks.py` → `checks.log` (**68 PASS / 0 FAIL**, includes sec A-F; full outputs/tables in the log).

---

## 9. Claim status table

| Claim | Label | Evidence |
|---|---|---|
| Symbolic SOS identity for `N_n(t)` and `q_n(t)>0`; all-`L` 1D Ising BL divergence | `PROVED` (analytic; quoted theorem + exact symbolic check) | `checks.py` A1-A2; report Thm 4.2 |
| 1D Ising exact F-mode finite-`L` values, bound `6t^{2L}/(1−t²)`, report reconciliation | `PROVED` (finite exact rational checks) | `checks.py` B; `ising_fmode.py` |
| 1D Ising `p=1 (X_avg)` upper/lower certificates at `(L=4,t=1/10,1/3)` | `PROVED` finite (`exact_bareiss_pd`) | `checks.py` C; table §2.2 |
| 1D Ising `p=1 (X_avg)` cert at `(L=6,t=1/10)` | `PROVED` finite with outward-rounded interval LDL | `checks.py` C |
| All-`L,β` uniform `n'ε_X≤C(t)` / all-`L` H2 constants for interacting 1D Ising | `OPEN` (finite certs + numerical support) | §2.2 caveat |
| `rank_ℚ(D_x)=2^{L−|T|}`; `rank=8>q²=4` at `L=4,n=1`; `g_x∉σ(c_T)` | `COUNTEREXAMPLE` / `PROVED` exact rational | `checks.py` D; `ising_fmode.rank_Dx_exact` |
| 2D Z2 tube exact `ε_X(u)=u^4/(1+u^4+u^8)`, `||S||=2Lx ε_X` at certified `(Lx,u)` | `PROVED` finite exact rational (kernel + Bareiss PD) | `checks.py` E; §4.2 |
| 2D Z2 tube all-even-`Lx` exact formula; `Lx=8` exact cert | `OPEN` (conjecture + float reconciliation; certified Lx=4,6) | §4.3; report quotes |
| Z2 tube uniform `p=1 (X_avg)` `B=2/3` (certified cases / conditional all-Lx) | `PROVED-CONDITIONAL` (for certified cases unconditional) | exact identity in `checks.py` E |
| General-aspect no-bypass `(X_avg)⇒(BL)` factor `16λ⁴`; minimal `≤256` | `PROVED` algebra (quoted/checked) | §1, §5 |
| Actual 4D SU(2) Wilson `(BL)`, `p=1 (X_avg)`, `(H2)` at weak coupling/tuning | `OPEN` | §5; no a breakthrough |

---

## 10. Blockers / OPEN

- Actual 4D SU(2) Wilson `(H2)`/`(BL)`/`p=1 (X_avg)` at `β_W>0`: **OPEN**; all results here concern low-dimensional exact models, finite certificates, and logical reduction.
- All-even-`Lx` proof of the 2D Z2 tube closed form `(0.1)` (certified `Lx=4,6`; matches `Lx=8` floats): **OPEN**; would yield an infinite rational family with uniform `B=2/3` and BL divergence.
- Uniform-in-`L` full `ε_X` upper bound / all-`L` H2 constants for interacting 1D Ising: **OPEN** (we provide exact finite certificates at `L=4,6` and F-mode asymptotics).
- The exact `H2` Schur constants for the Z2 tube at `Lx=6,8` (hot lead from report) were not computed here; fine Hilbert dimensions `2^{2Lx+1}` (`8192`, `131072`) make dense exact Schur computation infeasible with this stdlib slot. **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
