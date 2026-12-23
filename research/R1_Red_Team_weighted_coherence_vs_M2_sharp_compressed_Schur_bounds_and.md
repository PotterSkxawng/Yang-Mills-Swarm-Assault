# report - R1 Red-Team: Opening 15 (Weighted coherence (W) vs M2 and compressed Schur)

**Slot:** report (R1 Red-Team) · **Opening 15:** Weighted coherence (W) vs M2 and compressed Schur
**Date:** 2026-12-23 · **Work dir (all writes):** `[redacted]/yang-mills/the working archive`

**Labels (`PROVED` / `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS` / `NUMERICAL` / `COUNTEREXAMPLE` / `OPEN`):** every substantive claim below carries one. `QUOTE` marks a prior-report input cited as data.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson target: `OPEN`.** Nothing in this report proves or refutes `(W)`, direct M2 (`κ ≤ K/n'^2`) or diagonal `(H2)` for actual 4D SU(2) Wilson, at the top step or along intermediate non-Wilson tower laws `μ^{(j)}`. Every new statement below is finite-dimensional operator algebra (`PROVED`), exact arithmetic/finite enumeration (`PROVED`), float linear-algebra checks (`NUMERICAL`), an abstract non-Wilson RP-Gaussian model (`COUNTEREXAMPLE` only to abstract positivity/RP axioms), or a scope/quantifier/errata repair. The Clay problem remains `OPEN` (`QUOTE`/consensus of an earlier working report §0-§1 and an earlier working report §0).

2. **New exact two-sided fibre distortion of weighted coherence vs M2 (`PROVED`, §1).** On any positive block operator
   \[
   T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\succ0\quad\text{on }H_c\oplus H_v ,
   \]
   define `S:=A−CD^{-1}C^*`, `K:=D−C^*A^{-1}C`, and
   \[
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\quad
   L:=\|A^{-1/2}CC^*A^{-1/2}\|=\sup_{g\ne0}\frac{\|C^*g\|^2}{\langle g,Ag\rangle},
   \]
   \[
   \alpha_D:=\|D^{-1}\|=\lambda_{\min}(D)^{-1},\quad
   \alpha:=\|K^{-1}\|=\|T^{-1/2}PT^{-1/2}\|,\quad
   \tau:=\|D\|,\quad c_0:=(2L/n')^4\ \text{(lattice case)}.
   \]
   Then (`PROVED`, all finite-dimensional):
   \[
   \boxed{\ \alpha_D\le\alpha\le\frac{\alpha_D}{1-\kappa}\ },\qquad
   \boxed{\ \frac{L}{\tau}\le\kappa\le\frac{\alpha L}{1+\alpha L}\le\alpha_D L\ },\qquad
   \boxed{\ \frac{\kappa}{\alpha(1-\kappa)}\le L\le\min\!\Big(\tau\kappa,\ \tau-\frac1\alpha\Big)\ }.
   \]
   Equivalently `κ/α_D ≤ L` is the weaker of the two lower bounds; the new upper bound `κ ≤ αL/(1+αL)` strictly sharpens the raw `κ ≤ αL` and `κ ≤ α_D L` used in report/134/135. Also
   \[
   \kappa=1-\frac{1}{\lambda_{\max}(A^{1/2}S^{-1}A^{1/2})}
   =1-\lambda_{\min}(A^{-1/2}SA^{-1/2}),\qquad
   \|A^{-1/2}CK^{-1}C^*A^{-1/2}\|=\frac{\kappa}{1-\kappa}.
   \]
   All inequalities are **simultaneous equalities** on scalar `2×2` blocks (`A=1, C=c, D=d, c^2<d`), verified in exact `Fraction` arithmetic (§4 §A). On the lattice operator `T=n'^{-4}\sum_{x\in\Lambda_{2L}}(I-P'_x)`, `τ≤c_0=(2L/n')^4=(L/n)^4` (`PROVED`, since `0≤I−P'_x≤I` and `‖D‖≤‖PTP‖≤‖T‖≤c_0`). Hence:
   - **`(W)` + uniform `α_D` (or `α`) ⇒ M2** with explicit constant `κ ≤ α_D L ≤ α_0L`;
   - **M2 + uniform `τ` (or uniform `c_0`, automatic at fixed aspect ratio `L/n`) ⇒ `(W)`** with `L≤τκ≤c_0κ`.
   Thus `(W)` and M2 are equivalent **exactly up to the fibre factors `(α_D, τ)`**, with `c_0` a deterministic upper bound for `τ`; `c_0` and `τ` are not independent. On fixed-aspect-ratio legal tori `c_0` is an automatic constant, so the only genuinely measure-dependent factor is `α_D` (or the sharper-bound factor `α`).

3. **Direct compressed-operator criterion: proved sufficient, refuted as a literal fibre-free equivalent (`PROVED` + `COUNTEREXAMPLE`, §2).** The fibre-free exact criterion is
   \[
   \kappa=\sup_{g\ne0}\frac{\|D^{-1/2}C^*g\|^2}{\langle g,Ag\rangle}\le\frac{K}{n'^2}
   \;\Longleftrightarrow\;
   \Big\|D^{-1/2}\sum_x w_x(g)\Big\|^2\le K\,n'^6 A(g)\quad\forall g ,
   \]
   which is exactly M2 (`PROVED`). The **undressed** direct criterion `L≤K_0/n'^2`, equivalently `‖∑_xw_x(g)‖²≤K_0n'^6A(g)`, is *strictly intermediate*: with uniform `α_D` (or `α`) it implies M2 via the sharpened bound; it is **not sufficient** without uniform `α_D` (exact family S1: `L=1/n'^2` with `K_0=1`, `α_D=n'^2`, `κ=1`); it is **not necessary** for M2 without uniform `τ` (exact family S2: `κ=1/n'^2`, `L=1`, `τ=n'^2`). With uniform `τ` it is necessary, and with uniform `α_D` sufficient; hence equivalent to M2 exactly under the fibre factors, not unconditionally.

4. **Non-Wilson RP leakage tested exactly; abstract family and scope corrected (`PROVED`/`NUMERICAL`/`COUNTEREXAMPLE`, §3).** Re-derived and independently checked the earlier working reports reflection-positive all-to-all Gaussian (`C=I+(a/N)J_{2N}`): for `a=1`,
   \[
   \kappa=f(\rho)=\frac{(1-r)^2}{(1+r)(5+r)},\qquad r=\frac{\rho}{3-2\rho},\qquad
   \rho=\frac{V}{N},\quad f(1/16)=\frac{675}{3619},\quad f(1/2)=\frac{3}{35},
   \]
   `f` strictly decreasing on `(0,1/2]`, with exact `A=47/1472`, `D=77/1472`, `C²=675/1472²`, `L=675/69184` at `ρ=1/16`. Generalized family `C_a=I+(a/N)J` (`a≥0`, all RP/positive) gives exact constant-mode
   \[
   \kappa_0(a,\rho)=\frac{(\gamma-a\rho)^2}{(\rho+\gamma)\big(\rho(a^2+(1+a)^2)+\gamma\big)},\qquad \gamma=\frac{\rho^2}{3-2\rho},
   \]
   with `a=0: (ρ/(3−ρ))²=1/2209` at `ρ=1/16`, `a=1: 675/3619`, `a→∞: 1/[2(1+r)]=23/47`, and zero at `a=r=1/46` on the constant mode. Dense `N=8` whitened blocks match the all-mode formula to `3.5×10^{-15}`. **Scope finding:** even the product covariance `a=0` has `κ0=1/2209>0` independent of `N` in this abstract block/fibre model, and every `a≥0` has a nonzero-Fourier-mode floor `≥≈4.4×10^{-4}` at `ρ=1/16` (constant mode zero at `a=r`). So the abstract family's persistent leakage is a property of the scale-invariant  cube form `M`, not specifically of all-to-all nonlocality; it refutes only proofs relying on abstract PSD/RP/block-form axioms, not positivity/RP of a genuine geometric local lattice field. Genuine local 1D Gaussian tests (corrected alias, reproduced and extended to massless/near-critical) give `κ=O(1/n'^2)` or faster (`NUMERICAL`, §4 §E); no genuine local finite-range non-Wilson persistent witness is constructed (`OPEN`).

5. **Errata / repairs for prior Opening-15 reports (`COUNTEREXAMPLE`/`PROVED`, §5).**
   - **report §3.C local Gaussian table and §0 item 5 are numerically wrong** (uncorrected alias weights missing `√C_f(k_ν)`, the same error report found in report). Reproduced exactly: wrong weights give `κ=6.617647×10^{-3}` (`n'^2κ=0.105882`) at `n=2, m²=1, L=8` (matching report log), whereas exact dense earlier working reports and our corrected alias give `κ=2.906038×10^{-3}` (`n'^2κ=0.046497`). All `d=1,2` numbers in report §3.C (0.106-0.114, 0.59→0.25, 1.29→1.10, etc.) are from the buggy coefficients; do not export them. Qualitative boundedness of `n'^2κ` survives with correct values (0.044-0.046 for 1D `m²=1`; corrected 2D `κn'^2=0.109-0.211` from report).
   - **Block-orientation/type slips** in report (1.3), report (1.2-1.3), report §1, report §0, report line 100: under `T=[[A,C],[C*,D]]` (`C:H_v→H_c`, `C^*:H_c→H_v`) the undressed operator is `A^{-1/2}CC^*A^{-1/2}` and `L=‖A^{-1/2}C‖²`, not `‖A^{-1/2}C^*‖²` or `A^{-1/2}C^*CA^{-1/2}` (the latter is ill-typed unless the opposite orientation `C:H_c→H_v` of earlier working reports is used consistently). All quadratic-form values `sup_g‖C^*g‖²/A(g)` and matrix entries are unchanged. Fix orientation once in public text.
   - **Stale minor remark in report §3.2:** parenthetical “`m²=0` massless 1D case `κn'^4≈0.105`” is not reproduced by its own Dirichlet alias definition (`gauss1d_stats` rejects `m²≤0`; no check covers it). Independent implementation of the same `q_cube` alias formula gives `n'^4κ→≈1.68` at `n'=128` (`1.2278, 1.5148, 1.6315, 1.6686, 1.6786` for `n'=8,16,32,64,128`), not 0.105. The conclusion (massless decays faster than `n'^{-2}`) survives; remove the stale number.
   - **Factor-4 convention** (`n'=2n`): `K/n^2=4K/n'^2`; verified exactly in §4 §F. Reports mixing coarse-side `n` and fine-cube `n'` constants must state units.
   - **Consumer-chain quantifier** (confirming report): `κ≤K/n'^2` alone does not close diagonal `(H2)`; the `C_A^0=1` Gram branch also needs `(M3) α≤1−c/n`, `(M1)`, and `(M4)` all tower laws. Exact sample `n=100, α=1, β_0=1+1/n, κ=1/n²`: `δ²=100/989901>0` while `(C_A^0−α)(C_B−β)=0` for every `C_B` (`COUNTEREXAMPLE` to the overbroad reading). Fixed-margin `C_A^0=1+m` consumes only `κ≤K/n`.

6. **External inputs (`QUOTE`/`FACT` from report).** The verified report survey finds **no external 4D weak-coupling `E/H1/H2/P` or coherence estimate** usable here: an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and Shoal `shoal/yang-mills-mass-gap` issues #8/#11 establish statement/consumer/verification architecture only; rStation/arhancanli/Hexagon/AI-generated claims are unrefereed and provide no coherence input. No external fact is used as a mathematical premise in this report; credit is recorded in §7.

---

## 1. Exact Schur/fibre calculus (`PROVED`)

### 1.1 Setup and normalization

Let `H=H_c⊕H_v(L^2_0(μ'))`, `T=n'^{-4}\sum_{x\in\Lambda_{2L}}(I−P'_x)` with `P'_x` the fine-cube conditional expectation; in the Gaussian/linear case of §4 §E the same blocks are the first-chaos compression. `T` acts on mean-zero fine functions; at finite `β_W` and product baseline it is positive on the relevant spaces (`QUOTE` M2_LEAKAGE_PROOF §1; `T>0` on mean-zero fine space assuming overlapping cubes separate points). Write
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\quad A=Q T Q|_{H_c}\succ0,\quad D=PTP|_{H_v}\succ0,\quad
S:=A-CD^{-1}C^*,\quad K:=D-C^*A^{-1}C,
\]
where `J:H_c→L^2_0(μ')` is the coarse lift `g↦g∘c`, `Q=E[·|c]`, `P=I−Q`, and (with the report/132/133/134/135/136 block convention `C:H_v→H_c`, `C^*:H_c→H_v`)
\[
C^*g=P T Jg=-\frac1{n'^4}\sum_x w_x(g),\qquad
A(g):=\langle g,Ag\rangle=E'_{n'}(Jg),\qquad
L_*=\sup_{g\ne0}\frac{\|C^*g\|^2}{\langle g,Ag\rangle}
=\sup_{g\ne0}\frac{\|\sum_x w_x(g)\|^2}{n'^8A(g)} .
\]
Call `L_*=L` (with `L(g):=‖C^*g‖²/⟨g,Ag⟩`). Scaling `T→λT` (`λ>0`) sends `A→λA, C→λC, D→λD`, hence `κ→κ` is invariant, `L→λL`, `α_D→λ^{-1}α_D`, `α→λ^{-1}α`, `τ→λτ`; the products `α_DL`, `αL`, `τκ` and all displayed inequalities are scaling-invariant, while the weighted target `L≤K_W/n'^2` fixes `K_W` in the chosen normalization (`T` below has the fixed lattice normalization `n'^{-4}`). The opening's weighted coherence `(W)` is exactly `L≤K_W/n'^2` (`‖∑w_x‖²≤K_Wn'^6A(g)` ∀g), equivalently `R_w(g):=n'^2L(g)≤K_W`. Direct M2 `κ≤K_κ/n'^2` uses the dressed `D^{-1}` weight.

### 1.2 Identities and proofs

**Lemma 1.1 (`PROVED`).** With `S,K≻0`:
1. `G:=S^{-1}=U^*T^{-1}U=A^{-1}+A^{-1}CK^{-1}C^*A^{-1}` (Woodbury/Schur).
2. `α_D≤α≤α_D/(1−κ)` for `0≤κ<1`, where `α_D=λ_min(D)^{-1}`, `α=‖K^{-1}‖=‖T^{-1/2}PT^{-1/2}‖=‖(T^{-1})_{vv}‖`.
3. `κ=1−λ_min(A^{-1/2}SA^{-1/2})=1−1/λ_max(A^{1/2}S^{-1}A^{1/2})=sup_{g≠0}⟨C^*g,D^{-1}C^*g⟩/⟨g,Ag⟩`.
4. `‖A^{-1/2}CK^{-1}C^*A^{-1/2}‖=κ/(1−κ)`.
5. `L/τ≤κ≤αL/(1+αL)≤α_D L` and `κ/[α(1−κ)]≤L≤min(τκ,τ−1/α)`.

*Proofs.* (1) is the block-inverse identity: bottom-right block of `T^{-1}` is `K^{-1}`, top-left is `S^{-1}`, and eliminating gives `S^{-1}=A^{-1}+A^{-1}C K^{-1}C^*A^{-1}`. (2) `K=D−C^*A^{-1}C≤D` ⇒ `K^{-1}≥D^{-1}` ⇒ `α≥α_D`. Let `B:=D^{-1/2}C^*A^{-1}CD^{-1/2}≥0`; `‖B‖=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖=κ`, so `K=D^{1/2}(I−B)D^{1/2}≥(1−κ)D` (Loewner), hence `K^{-1}≤(1−κ)^{-1}D^{-1}`, giving `α≤α_D/(1−κ)`. Also `‖T^{-1/2}PT^{-1/2}‖=‖P T^{-1}P‖=‖(T^{-1})_{vv}‖=‖K^{-1}‖`. (3) `A^{-1/2}SA^{-1/2}=I−A^{-1/2}CD^{-1}C^*A^{-1/2}`, and `A^{-1/2}CD^{-1}C^*A^{-1/2}=(D^{-1/2}C^*A^{-1/2})^*(D^{-1/2}C^*A^{-1/2})≥0`; eigenvalue identity and variational formula follow. (4) Conjugate (1) by `A^{±1/2}`: `A^{1/2}S^{-1}A^{1/2}=I+Q`, `Q:=A^{-1/2}CK^{-1}C^*A^{-1/2}≥0`; then `λ_max(I+Q)=1+‖Q‖`, and `κ=1−1/λ_max(I+Q)=‖Q‖/(1+‖Q‖)` gives `‖Q‖=κ/(1−κ)`. (5) `D^{-1}≥τ^{-1}I` gives `κ≥L/τ`. `K^{-1}≤αI` gives `Q≤α A^{-1/2}CC^*A^{-1/2}`, so `κ/(1−κ)=‖Q‖≤αL`; hence `κ≤αL(1−κ)`, and reorganizing gives `κ(1+αL)≤αL`, i.e. `κ≤αL/(1+αL)`. `αL/(1+αL)≤α_D L` follows from `κ≤α_D L` and `α≤α_D/(1−κ)` (if `α_DL<1`, then `1−κ≥1−α_DL` so `α≤α_D/(1−α_DL)`, giving `α(1−α_DL)≤α_D` ⇒ `αL/(1+αL)≤α_DL`; if `α_DL≥1` it is trivial). The lower `L≥κ/[α(1−κ)]` is the same inequality rearranged; `L≤τκ` is `κ≥L/τ`; and `L/τ≤κ≤αL/(1+αL)` gives `1/τ≤α/(1+αL)` ⇒ `1+αL≤ατ` ⇒ `L≤τ−1/α`. ∎

**Corollary 1.2 (exact equivalence and fibre bookkeeping; `PROVED`).**
- (Sufficiency) If `L≤K_W/n'^2` and `α_D≤α_0` (or `α≤α_0`), then `κ≤α_DK_W/n'^2≤α_0K_W/n'^2`; sharper: `κ≤αL/(1+αL)≤min(1,α_0K_W/n'^2)`. M2 holds with `K_κ=α_0K_W` in `n'^2` units (`4α_0K_W` in coarse `n^2` units).
- (Necessity) If `κ≤K_κ/n'^2`, then `L≤τK_κ/n'^2`; on legal lattice tori `τ≤c_0=(L/n)^4`, so `L≤c_0K_κ/n'^2`. No `α_D` hypothesis is needed for this direction.
- (Class equivalence) On any class of pairs `(T,H_c,H_v)` with uniform `α_D≤α_0` and uniform `τ≤τ_0` (or uniform `c_0` at fixed aspect ratio), M2 ⇔ `(W)` with constants `K_κ=α_0K_W`, `K_W=τ_0K_κ`, and both constants can be sharpened by the displayed exact bounds. Neither uniformity can be dropped: S1/S2 below show failures in both directions.
- (τ vs c0) `τ=‖D‖` is the sharp lower-bound fibre constant (`L/τ≤κ` is attained as equality on scalar blocks); `c_0` is only a deterministic upper bound for `τ` coming from the lattice normalization. In particular `τ≤c_0` always, and `(α_D,c_0)` already bounds the distortion; the opening's phrase “`(c_0, α_D, τ)`” is accurate but `c_0` and `τ` are not separate hazards.
- (α vs α_D) `α_D=λ_min(D)^{-1}` is the sharp constant in the simple bound `κ≤α_DL`; `α=‖K^{-1}‖` satisfies `α∈[α_D,α_D/(1−κ)]` and yields the strictly sharper upper bound `κ≤αL/(1+αL)`. At the top Wilson strong-coupling step `α≤1+O(β_W)` is quoted from v7 Thm 120 via report; at intermediate non-Wilson laws both `α_D≤α_0` and `α≤α_0` remain `OPEN`.

**Remark 1.3 (proof of sharpness and non-sharpness of individual bounds; `PROVED`/`NUMERICAL`).** For scalar blocks `A=1, C=c, D=d` (`c^2<d`), exact `Fraction` checks give simultaneous equalities: `κ=c²/d`, `L=c²`, `α_D=1/d`, `α=1/(d−c²)`, `τ=d`, `α=α_D/(1−κ)`, `κ=L/τ=αL/(1+αL)=α_DL`, `L=κ/[α(1−κ)]=κ/α_D=τκ=τ−1/α`. Hence no universal constant smaller than 1 can be inserted in those scalar identities. In higher dimension individual inequalities can be loose: with `A=1, D=diag(1,100), C^*=(0.5,5)` (`H_c=1,H_v=2`), exact/float eigenvalues give `κ=0.5`, `L=25.25`, `α_D=1`, `α=1.501682`, `τ=100`: `L/τ=0.2525≤κ=0.5`, `κ≤αL/(1+αL)=0.9743≤α_DL=25.25` (raw bound `α_DL` is loose by 50× and exceeds 1; new bound is strictly sharper), and `0.6657≤L≤25.25` (with `κ/[α(1−κ)]=0.6657`, `τκ=50`, `τ−1/α=99.334`; the latter upper is loose here while `L≤τκ` not sharp). In 120 random SPD block trials with `dim H_c,dim H_v∈{1,2,3}` and conditioning up to `10^{2.4}`, all identities and inequalities held with maximum numerical residual `<5.3×10^{-13}` for identities and `<1.8×10^{-15}` for linear inequality violations (`NUMERICAL`, §4 §B).

---

## 2. Direct compressed-operator criterion (`PROVED` sufficiency; `COUNTEREXAMPLE` to literal equivalence; `OPEN` for Wilson)

### 2.1 The exact fibre-free criterion

From Lemma 1.1(3),
\[
\boxed{\ \kappa=\sup_{g\in H_c\setminus0}\frac{\|D^{-1/2}C^*g\|^2}{\langle g,Ag\rangle}
=\sup_{g\ne0}\frac{\|D^{-1/2}\sum_x w_x(g)\|^2}{n'^8 A(g)}\ }
\]
(`PROVED`). Therefore direct M2 `κ≤K_κ/n'^2` is **exactly equivalent** to the D-weighted leakage bound
\[
\tag{DM2-D}\qquad \Big\|D^{-1/2}\sum_x w_x(g)\Big\|^2\le K_\kappa\,n'^6A(g)\quad\forall g\in H_c,
\]
with `K_κ` in `n'^2` units (`4K_κ` in coarse `n^2` units). No fibre-gap assumption is hidden in (DM2-D); it is the exact compressed Schur operator criterion on `H_c` (`κ=1−1/λ_max(A^{1/2}S^{-1}A^{1/2})` is the harmonic-compression form of report, `PROVED` and rechecked to `1.3×10^{-15}` in §4 §B).

### 2.2 The undressed direct criterion `(D2)` and its two counterexamples

The “direct compressed-operator criterion” proposed in report/133/136 (`(D2)`/`(W)`): there exists `K_0` independent of `n',L` such that
\[
\tag{D2}\qquad L=\|A^{-1/2}CC^*A^{-1/2}\|=\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^8A(g)}\le\frac{K_0}{n'^2}.
\]
- **Sufficiency (`PROVED`):** (D2) + uniform `α_D≤α_0` (or `α≤α_0`) ⇒ `κ≤α_DK_0/n'^2≤α_0K_0/n'^2`, in fact `κ≤αL/(1+αL)≤α_0K_0/n'^2`. It bypasses `R_coh` completely and is not obstructed by the flat-face `V_2` channel (`PROVED` arithmetic, §4 §C; coefficientwise caveat in §5).
- **Not sufficient without uniform `α_D` (`COUNTEREXAMPLE`, exact S1):** for every `n'`, take scalar block `A=1, C=1/n', D=1/n'^2`. Then `L=1/n'^2`, `n'^2L=1` (so (D2) holds with `K_0=1`), `D^{-1}=n'^2`, `κ=C²/(AD)=1`; M2 fails for every `K_κ<n'^2`. This is an abstract positive block instance, not an SU(2) Wilson measure; it isolates the missing `α_D` factor (cf. report Family S1, rechecked in §4 §A).
- **Not necessary without uniform `τ` (`COUNTEREXAMPLE`, exact S2):** scalar block `A=1, C=1, D=n'^2`. Then `κ=1/n'^2` (M2 holds with `K_κ=1`), `L=1` (so `n'^2L=n'^2` is unbounded; (D2) fails), `τ=n'^2`, and `L=τκ` (equality in the lower-bound relation). This isolates the missing `τ` factor.
- **Verdict:** `(D2)` is strictly stronger than M2 when `τ` is unbounded, strictly weaker when `α_D` is unbounded, and equivalent exactly up to `(α_D,τ)`/`(α_D,c_0)` as in Corollary 1.2. The exact criterion that is necessary and sufficient without fibre factors is (DM2-D)/`κ`, not undressed `L`.

### 2.3 Sharpened upper bound and why it matters

The new inequality `κ≤αL/(1+αL)` (`PROVED`, Lemma 1.1) is strictly sharper than the raw `κ≤α_DL` bound used in report/134/135 and than `κ≤αL` of report: since `αL/(1+αL)≤1` and `≤αL`, it avoids the useless range `α_DL>1`; and `αL/(1+αL)≤α_DL` always. In the anisotropic example above it improves `25.25` to `0.9743`. When `αL≪1` it is asymptotic to `αL`; when `αL≫1` it saturates near `1` (reflecting `κ<1` inherent from Schur positivity). It also gives the two-sided interval `κ/[α(1−κ)]≤L≤min(τκ,τ−1/α)`.

---

## 3. Non-Wilson RP persistent leakage: exact tests, generalized family, and scope

### 3.1 earlier working reports RP Gaussian re-derivation (`PROVED`, exact arithmetic)

Model (an earlier working report §3, an earlier working report §5): `N` coarse blocks on a cycle (or `d`-torus), `2N` variables `x=(c_0..c_{N-1},d_0..d_{N-1})`, covariance `C=I_{2N}+N^{-1}J_{2N}` (eigenvalues `1,3`; positive; reflection-positive since `C_{A,θA}=N^{-1}J\succeq0`); coarse algebra generated by `c`; cube fraction `ρ=V/N` (`1≤V≤N/2`); fine cube form
\[
M=\rho I_{2N}+\frac1{N(3N-2V)}\sum_{y=0}^{N-1}\mathbf 1_{S_y}\mathbf 1_{S_y}^T ,
\]
where `S_y` is the `2V` coordinates of `V` consecutive blocks; blocks `A,C,D` are `M` in a `C`-orthonormal coarse/vertical basis. Re-deriving the Fourier blocks gives `A=(ρ+γ)/2`, `C=(γ−ρ)/√12`, `D=(5ρ+γ)/6`, `γ=ρr`, `r=ρ/(3−2ρ)`, so
\[
\kappa=\frac{(\rho-\gamma)^2}{(\rho+\gamma)(5\rho+\gamma)}=\frac{(1-r)^2}{(1+r)(5+r)}=f(\rho),
\qquad
L=\frac{C^2}{A}=D\kappa=\frac{675}{69184}\ \text{at }\rho=\frac1{16},
\]
and `α_D=1/D=1472/77`; `κ=α_DL` exact at `ρ=1/16`. For nonzero Fourier modes `θ_j=2πj/N`, `C=I`, `M_j=ρI_2+β_j[[1,1],[1,1]]`, `β_j=|\hat 1_S(θ_j)|²/[N(3N−2V)]≤γ`, so `κ_j=β_j²/(ρ+β_j)²≤r²/(1+r)²≤f(ρ)` for `ρ≤1/2`; the constant mode attains `f(ρ)`. `f` is strictly decreasing on `(0,1/2]` (`r'(ρ)>0`, `d/dr log f=−2/(1−r)−1/(1+r)−1/(5+r)<0`), with exact endpoints `f(1/2)=3/35`, `f(0^+)=1/5`. At `ρ=1/16`: `f=675/3619=0.186515612…`. Exact `Fraction` checks verify all entries; dense `N=8, V=1,2,3, a=1` whitened block eigen-computations match the all-mode formula to `3.5×10^{-15}` (`NUMERICAL`, §4 §D).

Consequences (`COUNTEREXAMPLE` to abstract positivity/RP-only M2; `PROVED` arithmetic): `κ=f(ρ)>0` depends only on `ρ`; for legal 4D tori `ρ=(n/L)^4<1/16` when `L≥2n+4`; hence `κ>675/3619` on every legal `(n,L)` in this abstract model, violating `κ≤K/n'^2` for every fixed `K`. Since `α_D,τ` are bounded functions of `ρ` on `ρ≤1/16`, `(W)` also fails there (`L=Θ(1)`, `n'^2L→∞`). This refutes any proof of M2/`(W)` that uses only the abstract PSD/RP/block-form structure with this cube form; it is **not** a SU(2) Wilson or local-lattice counterexample.

### 3.2 Generalized RP family `C_a=I+(a/N)J` (`PROVED` + `NUMERICAL`)

Replace `C` by `C_a=I_{2N}+(a/N)J_{2N}` for `a≥0` (eigenvalues `1,1+2a>0`, positive; reflection-positive since cross-reflection block `(a/N)J≥0`). On the constant `(c,d)` Fourier sector, `C` has `2×2` matrix `[[1+a,a],[a,1+a]]`; the coarse line is `e_c` and the `C`-orthogonal vertical vector is `v=(−a,1+a)`; with `M_0=[[ρ+γ,γ],[γ,ρ+γ]]`, the exact constant-mode compression is
\[
\kappa_0(a,\rho)=\frac{(\gamma-a\rho)^2}{(\rho+\gamma)\big(\rho(a^2+(1+a)^2)+\gamma\big)},\qquad \gamma=\frac{\rho^2}{3-2\rho}.
\]
At `ρ=1/16`: `κ_0(0)=1/2209=4.526935×10^{-4}`; `κ_0(1/100)=243/1877227`; `κ_0(1/46)=0` (since `a=r=γ/ρ`); `κ_0(1/10)=27/5593`; `κ_0(1)=675/3619`; `κ_0(4)=11163/29563`; `κ_0(100)=0.484281`; `lim_{a→∞}κ_0=1/[2(1+r)]=23/47=0.489362`; `min_{a≥0}κ_0=0` at `a=r`. For `a=0` (product covariance, `RP`, no nonlocality) nonzero modes satisfy `κ_j≤r²/(1+r)²=κ_0(0)`, so the global `κ(0,ρ)=(ρ/(3−ρ))²=(1/2209)` at `ρ=1/16`, independent of `N`; for `a≥0` a positive Fourier-mode floor persists: at `N=64,V=4` (`ρ=1/16`), nonzero max `=4.42×10^{-4}`, and at `a=r` (`κ_0=0`) the global max is that floor (`NUMERICAL`, §4 §D; as `N→∞` with `ρ` fixed, `β_1→sin²(πρ)/[π²(3−2ρ)]>0` so the floor is `N`-independent in the limit). Dense `N=8` checks for `a∈{0,0.5,1,2}` and `V=1,2,3` match the all-mode formula (constant plus nonzero modes) to `3.5×10^{-15}`.

**Scope interpretation (`COUNTEREXAMPLE` only to abstract axioms; `OPEN` for genuine local fields):** Even the product covariance `a=0` produces `N`-independent `κ=1/2209>0` in this abstract block/fibre model. Thus the “persistent leakage” is not a special consequence of all-to-all nonlocality (`a>0`); it is built into the scale-invariant  cube form `M` (fixed overlap fraction `ρ`), which differs from the geometric cube-exterior operator `T=n'^{-4}∑_x(I−P'_x)` of a local lattice field. Accordingly, the abstract RP family should be cited only as a counterexample to proofs that assume *only* the abstract block PSD/RP/coarse-form axioms; it does not establish that reflection-positive local lattice fields or Wilson theory can have persistent leakage. Genuine local Gaussian calculations below all give `κ=O(1/n'^2)` or faster.

---

## 4. Reproducible computations (`checks.py`, `checks.log`, 171 PASS / 0 FAIL)

All files in `[redacted]/yang-mills/the working archive`: `checks.py` (authoritative; imports `linalg.py`; pure Python 3 stdlib; deterministic; run `python3 checks.py > checks.log`), `linalg.py` (float Jacobi/whitening helpers; no third-party packages), `checks.log` (captured output), `scratch_probe.py`, `scratch_alias.py`, `scratch_rp.py` (exploratory pre-final scripts; superseded by `checks.py`/`linalg.py`). Sections A-F below correspond to the log.

### §A Exact scalar blocks, S1/S2 and anisotropic example (`Fraction`)
- 5 scalar blocks `(c²,d)∈{(1/4,1),(1/8,1/4),(3/4,1),(1/2,4/5),(1/100,2)}`: all seven equalities in Remark 1.3 hold exactly.
- S1/S2 table for `n'=4,8,16`: S1 gives `n'^2L=1`, `κ=1`, `α_D=n'^2`; S2 gives `κ=1/n'^2`, `L=1`, `τ=n'^2` (exact `Fraction`s).
- Anisotropic mixed example `A=1,D=diag(1,100),C^*=(0.5,5)`: `κ=0.5`, `L=25.25`, `α_D=1`, `α=1.501682`, `τ=100`; `L/τ=0.2525≤κ=0.5≤min(αL/(1+αL)=0.974305, α_DL=25.25)`; new bound strictly tighter than raw `α_DL`.

### §B Random SPD block matrices (120 trials, `dim H_c,dim H_v∈{1,2,3}`, spread `10^{±1.2}`)
All exact identities/norm formulas checked: `max|G−(A^{-1}+A^{-1}CK^{-1}C^*A^{-1})|=5.3×10^{-14}`; `max|κ−[1−1/λ_max(A^{1/2}GA^{1/2})]|=1.3×10^{-15}`; `max|‖A^{-1/2}CK^{-1}C^*A^{-1/2}‖−κ/(1−κ)|=5.2×10^{-13}`; maximum positive residual for each inequality `≤1.8×10^{-15}` (`NUMERICAL`, float; no interval certification; exact scalar cases supply exactness for equality).

### §C Wilson single-plaquette and `V_1/V_2` channel arithmetic (`PROVED` exact counts)
Independently enumerated planar base-site box `{(0,0),(1,0),(0,1),(0,2),(1,2),(2,0),(2,1)}` on the legal minimal torus `L=n'+4` (`M=2L`): transverse starts `=n'`, planar hitting pairs `=(n'+2)^2−1`, so
\[
N_{\rm touch}=n'^2(n'+1)(n'+3),\quad A_0=\frac{N_{\rm touch}}{n'^4}=\frac{(n'+1)(n'+3)}{n'^2};\qquad
N_{\rm touch}=560,2268,6336\ (n'=4,6,8),\quad A_0=35/16,\ 7/4,\ 99/64 .
\]
Exact `V_1,V_2` counts (`QUOTE` earlier working reports/report, re-arithmetized): `N_1=n'^2(7n'^2+8)/16`, `D_1=n'(5n'+8)/16`, `R_coh^(1)=n'(7n'^2+8)/(5n'+8)~7/5n'^2`; `N_2=n'^4(2n'^2−2n'+1)/128`, `D_2=n'^2(2n'−1)/128`, `R_coh^(2)=n'^2(2n'^2−2n'+1)/(2n'−1)~n'^3`; `K_{V1}=R_w^{(1)}/(β_W²n'^2)=(7n'^2+8)/(16n'^2(n'+1)(n'+3))~7/(16n'^2)`; `K_{V2}=R_w^{(2)}/β_W^4=(2n'^2−2n'+1)/(128(n'+1)(n'+3))<1/64`, increasing to `1/64`. Table (`c_0=(2L/n')^4=(2+8/n')^4` on minimal legal `L=n'+4`):
| `n'` | `R_coh^(1)/n'^2` | `R_coh^(2)/n'^2` | `K_{V1}` | `K_{V2}` | `c_0` | `K_{V2}/c_0` |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 1.0714 | 3.571 | 0.013393 | 0.005580 | 256 | 2.1798e-5 |
| 8 | 1.1875 | 7.533 | 0.004498 | 0.008917 | 81 | 1.1009e-4 |
| 16 | 1.2784 | 15.516 | 0.001361 | 0.011634 | 39.062 | 2.9783e-4 |
| 32 | 1.3348 | 31.508 | 3.792e-4 | 0.013427 | 25.629 | 5.2389e-4 |
| 64 | 1.3662 | 63.504 | 1.005e-4 | 0.014468 | 20.391 | 7.0953e-4 |
| ∞ | 7/5 | `~n'^3` | `→0` | `→1/64` | `→16` | `→1/1024` |
Thus the `V_2` channel that kills `R_coh≤Cn'^2` has weighted numerator `O(β_W^4)` (target scale) and a channel-level lower benchmark `κn'^2/β_W^4≥K_{V2}/c_0→1/1024` on minimal legal tori (`PROVED` coefficientwise under the same-parity `w^{(1)}-w^{(3)}` isolation caveat of report §2: the full `β_W^4` coefficient of `‖∑w‖²` also contains cross-order terms not controlled by the second-order counts; the pure-channel arithmetic above is unconditional). This remains consistent with direct M2 (`COUNTEREXAMPLE` to the older `R_coh` route only).

### §D RP family checks (`PROVED` exact fractions + `NUMERICAL` dense)
- Exact `κ_0(a,1/16)` list above; `f(1/2)=3/35`, `f(1/16)=675/3619`, `f(1/8)=147/851`; grid monotonicity of `f(ρ)` checked on `ρ=k/200`.
- Dense `N=8` (`2N=16` whitened C-orthonormal compression) vs max-over-modes formula for `V=1,2,3`, `a=0,0.5,1,2`: max difference `3.48×10^{-15}`; e.g. `V=1,a=1`: dense `=0.1727379553` equals `f(1/8)=147/851`; `V=1,a=0`: dense `=0.0018903592`.
- All-mode floor table at `N=64,V=4` (`ρ=1/16`): `a=0: 0.000453`, `a=0.02: 0.000442` (constant `3×10^{-6}`, nonzero floor `0.000442`), `a=0.05: 0.000694`, `a=0.1: 0.004827`, `a=0.5: 0.088775`, `a=1: 0.186516`, `a=4: 0.377600`, `a=100: 0.484281`; `a=1` constant mode dominates; at `a=r=1/46` constant vanishes while nonzero floor `≈4.4×10^{-4}` persists.

### §E Local 1D scalar Gaussian: reproduction and massless/near-critical scaling (`NUMERICAL`)
Independent implementation of the exact first-chaos alias formula (Thomas solver for Dirichlet cube precision `q_{n'}(k)=(1/n')v^*A_{V,V}^{-1}v`, weights `a_ν∝|m(k_ν)|√C_f(k_ν)`), with coarse side `L=2n+4` (`n'=2n`) and fine torus `M=2L`:
- Reproduces earlier working reports dense values exactly to 12 digits: `m²=1,n=2,L=8: κ=0.002906038101, L=0.003229665072`; `m²=0.25: κ=0.002781624984, L=0.003272027288`; `m²=0.1: κ=0.002629554891, L=0.003183385967`.
- Scale `n'^2κ` (max over coarse `K≠0`) for `L=2n+4`, `n=4,8,16,32`:
  - `m²=1`: `0.044243, 0.044439, 0.044840, 0.045094` (`n'^2L_*=0.046681, 0.045663, 0.045422, 0.045396`), uniformly bounded by `0.06`.
  - `m²=0.1`: `0.018258, 0.017422, 0.017608, 0.017798`.
  - `m²=0.01`: `0.018892, 0.006002, 0.002483, 0.002306` (decays once `n'≫1/m`).
  - `m²=0` (Dirichlet limit): `n'^2κ=0.019184, 0.005917, 0.001593, 0.000407`; `n'^4κ=1.2278, 1.5148, 1.6315, 1.669, 1.679` at `n'=8,16,32,64,128` → `≈1.69` (so κ decays like `1.69/n'^4`, faster than `1/n'^2`; this corrects report's stale `0.105` remark).
  - Near-critical `m²=c/n'^2`: `n'^2κ` at `n'=8,16,32,64` for `c=0.1`: `0.00592, 0.00160, 0.000409, ~1e-4`; for `c=1`: `0.00595, 0.00163, 0.000422`; for `c=10`: `0.00828, 0.00244, 0.000663` (still decaying, slower than massless; no persistent `κn'^2`).
- Reproduction of report's erroneous value: using weights `a_ν∝|m(k_ν)|` without `√C_f` gives `κ=0.006617647`, `n'^2κ=0.105882` at `n=2,m²=1,L=8`, exactly its log; with the correct `√C_f` factor it drops to `2.906038×10^{-3}`.
- **Scope:** these are scalar/Gaussian 1D toy checks (`NUMERICAL`, float double precision, no interval certificates); they support the locality point (local finite-range Gaussian leakage decays at least as `1/n'^2`) but do not prove anything for 4D SU(2) Wilson.

### §F Legal torus / normalization / consumer arithmetic (exact)
- Minimal legal torus `L=2n+4` (`n'=2n`): `c_0=(2L/n')^4=(L/n)^4` equals `256, 10000/81≈123.456, 81, 625/16` at `n=2,3,4,8`; hence `c_0` is **not** uniformly `16` at small `n`; the asymptotic minimal-torus limit is `16` and the channel benchmark `K_{V2}/c_0` is `2.18e-5` at `n'=4`, rising to `1/1024` as `n'→∞`.
- `K/n^2=4K/n'^2` exact (`Fraction`) for sample `K`; any public constant must state `n` vs `n'` units.
- Consumer sample: `n=100, α=1, β_0=1+1/n, κ=1/n²` gives `δ²=αβ_0κ/(1−κ)²=100/989901>0`; with `C_A^0=1=margin 0`, `(C_A^0−α)(C_B−β)=0<δ²` for all `C_B`; this confirms report's counterexample to closing H2 with M2 alone. Fixed-margin sample `m=1/10, C_A^0=11/10, K_0=K_1=1, K=1/10`: report Prop. 3 budget `K_0+2K_1+4C_A^0K_1/m=47≥K` is verified (`QUOTE`/arithmetic; the `1/n` rate suffices there).

---

## 5. Red-team audit: counterexamples, stale values, hidden uniformity failures, circularity, errata

### 5.1 Stale values / errors found
1. **an earlier working report §3.C and §0 item 5 local-Gaussian numbers are wrong (`COUNTEREXAMPLE`).** Its `alias_kappa` (lines 359-381) sets `a=[abs(w)/norm]` without multiplying by `√C_f(k_ν)`; this is the same alias-weight error report identified in report's exploratory 4D script. Its log values `n'^2κ=0.105882` at `n=2,m²=1` (and all d=1/d=2 entries 0.106-0.114, 0.59→0.25, 1.29→1.10, etc.) are therefore inflated relative to the exact dense/alias values (`κ=0.002906`; `n'^2κ=0.0465` at `m²=1`; corrected 2D values in report: `κn'^2=0.109-0.211`). The qualitative conclusion (bounded `n'^2κ`, local Gaussian direct M2 holds while `R_coh` can grow) is unaffected; replace all numbers with earlier working reports/§E here. an earlier working report §7 noted the 4D row but did not explicitly flag the whole §3.C table; an earlier working report §0 item 5 and ledger item 11 should be withdrawn/corrected before public export.
2. **an earlier working report §3.2 stale massless remark `κn'^4≈0.105` (`COUNTEREXAMPLE` to unused value).** `gauss1d_stats` raises for `m²≤0`; no check covers it. Corrected Dirichlet alias limit gives `≈1.69` (table §E). Load-bearing findings unaffected.
3. **Block-orientation/type slips (`PROVED` cosmetic/logical repair, values unaffected).** Under the report/132/133/134/135/136/295 convention `T=[[A,C],[C*,D]]` with `C:H_v→H_c`, `C^*:H_c→H_v`: `L=‖A^{-1/2}C‖²=‖A^{-1/2}CC^*A^{-1/2}‖`, whereas report (1.2-1.3), report §0, report line 100 write `‖A^{-1/2}C^*‖²` (ill-typed order) and report (1.3), report §1 write `A^{-1/2}C^*CA^{-1/2}` (valid only under the opposite orientation `C:H_c→H_v` of earlier working reports). This does not change any quadratic form `sup_g‖C^*g‖²/A(g)` or matrix entry, but public text should fix one convention and define `C`'s domain/codomain explicitly. report mixes `C=PL'U` with `C^*g=PL'Ug` in the same section.
4. **Factor 4 and `c0` small-`n` values.** `K/n^2=4K/n'^2`; at minimal legal torus `L=2n+4`, `c_0=(2+8/n')^4` is `256` at `n=2` and tends to `16` as `n→∞` (report table `(2,8,256)`, `(3,10,123.456)`, `(4,12,81)` is correct; any statement “`c_0→16`” or “minimal legal `c_0=16`” must state asymptotic/large-`n`, as report does with `→16`). Channel benchmark `1/1024` is the asymptotic minimal-torus limit; finite-`n` table in §C.
5. **`α` vs `α_D` conflation risk.** report uses `α:=‖T^{-1/2}PT^{-1/2}‖=‖K^{-1}‖` and says `α_D≤α`; report says `κ≤αW`, α_D/α definitions vary across reports. The sharp simple factor is `α_D=λ_min(D)^{-1}`; `α` is larger (`α_D≤α≤α_D/(1−κ)`) and enters the new sharper bound `κ≤αL/(1+αL)`. Do not identify `α_D` with the SDPI margin parameter `α` (the latter is `C_A`/capacity notation in `SCHUR_CAPACITY_H2`); keep symbols distinct in public text.
6. **`c_0`/`τ` redundancy.** `τ≤c_0` always; public claim “equivalent up to `(c_0,α_D,τ)`” should be simplified to “up to `(α_D,τ)`, with the automatic lattice bound `τ≤c_0=(L/n)^4`; equivalently up to `(α_D,c_0)` on fixed-aspect-ratio legal tori”. `τ` is the sharp factor (`L≤τκ`, scalar equality), `c_0` is deterministic.

### 5.2 Hidden uniformity failures and quantifier traps
- **Per-instance identities vs class equivalences:** Lemma 1.1 holds for every fixed positive block `T`. The equivalence “M2 ⇔ (W) up to constants” is a statement about a **class** of blocks/measures and fails unless `sup α_D<∞` and `sup τ<∞`: S1 refutes `(W)⇒M2` without uniform `α_D`; S2 refutes `M2⇒(W)` without uniform `τ`. On actual legal tori with fixed aspect ratio `L/n=O(1)`, `τ≤c_0=(L/n)^4` is automatic; `α_D` uniformity is the real open fibre margin (`(M3)`/ULBL) at intermediate non-Wilson laws. Do not claim the equivalence holds merely because each instance is finite.
- **Actual-Wilson quantifiers untouched:** all-`g` (all products/superpositions), all orders in `β_W` up to the nonperturbative crossover, all legal tori/aspects, all dyadic rungs and all intermediate non-Wilson `μ^{(j)}`. The first-order all-`g` `R_w^{(1)}≤36` (`QUOTE` earlier working reports) is only a derivative/leading-order statement; single-plaquette `V_1,V_2` channel arithmetic is not an all-`g` all-order bound; intermediate laws are non-Wilson already at order `β_W^4` (`QUOTE` v7 Remark 123 via report). Those gaps are `OPEN`.
- **Consumer traps:** M2 alone does not imply H2; needs `(M1)` `β_0≤1+K_0/n`, `(M3)` `α` margin and `(M4)` all tower laws; fixed-margin Gram closure needs only `κ≤K/n` (not `n^{-2}`); the `n^{-2}` target is needed only for the `C_A^0=1` boundary branch and to match the flat-face channel exponent. The exact `V_2` constant `β_W^4/(1024n'^2)` lower benchmark is conditional on same-parity `w^{(1)}-w^{(3)}` isolation (report); the coefficientwise `R_coh~n'^3`, `R_w=O(β_W^4)` arithmetic is unconditional.
- **Circularity:** H2/SDPI cannot be used to prove M2/`(W)` (it consumes them); `(W)` is not a weaker independent target than M2 once the fibre margin `α_D` is assumed-`(W)+(α_D)` ⇔ M2; using `(W)` as an input to M2 is only useful if proved by a method exploiting absence/presence of `D^{-1}` or if `α` is controlled by a different route. No circular step appears in the algebraic reductions of report..136; the only risk is rhetorical (calling `(W)` an “equivalent reformulation” while treating the open fibre margin as free).

### 5.3 Scope of non-Wilson obstruction and external context
- The earlier working reports RP Gaussian is an **abstract block/fibre model with a  cube form `M`**, not the geometric cube-exterior operator of a local field; even its product-covariance member `a=0` has `N`-independent `κ=1/2209` at `ρ=1/16`. Therefore it proves non-implication from the abstract PSD/RP/block-form axioms only. All genuine local Gaussian computations audited/run here (1D massive, massless Dirichlet limit, near-critical `m²=c/n'^2`, plus report/135 2D values) have `κ=O(1/n'^2)` or faster; constructing a genuine local finite-range non-Wilson model with persistent `κ` remains `OPEN`. This guards against overreading “reflection positivity alone cannot prove M2” as a statement about actual local RP Gibbs fields.
- **External:** report's verified survey (Shoal issues #8/#11; an external public claim October package commit `319ecd5274241200b27bb5b143a59133fd670ea6`) provides no coherence/SDPI input; `HOW_THEY_SOLVED_IT.md` is methodological context only. The only external facts used are those provenance and statement-fidelity findings; all algebra and checks are independent.

---

## 6. Status ledger

| # | Statement | Label | Witness |
|---:|---|---|---|
| 1 | Exact identities: `κ=sup_g⟨C^*g,D^{-1}C^*g⟩/A(g)=1−λ_min(A^{-1/2}SA^{-1/2})=1−1/λ_max(A^{1/2}S^{-1}A^{1/2})`; `‖A^{-1/2}CK^{-1}C^*A^{-1/2}‖=κ/(1−κ)`; `S^{-1}=A^{-1}+A^{-1}CK^{-1}C^*A^{-1}` | `PROVED` | Lemma 1.1; §4 §B (max errors `5.3e-14`, `5.2e-13`) |
| 2 | `α_D≤α≤α_D/(1−κ)`; `L/τ≤κ≤αL/(1+αL)≤α_DL`; `κ/[α(1−κ)]≤L≤min(τκ,τ−1/α)` | `PROVED` | Lemma 1.1; exact scalar equalities + 120 random SPD trials |
| 3 | Scalar blocks make all Lemma 1.1 inequalities simultaneous equalities; anisotropic example shows raw `α_DL` loose and new `αL/(1+αL)` strictly sharper | `PROVED`/`NUMERICAL` | §4 §A; Remark 1.3 |
| 4 | `(W)` [i.e. `L≤K_W/n'^2`] + uniform `α_D` ⇒ M2 (`κ≤α_DK_W/n'^2`); M2 + uniform `τ` (or `c_0`) ⇒ `(W)` (`L≤τκ≤c_0κ`); class equivalence up to `(α_D,τ)`/`(α_D,c_0)` | `PROVED` | Corollary 1.2 |
| 5 | S1: `(D2)` holds (`K_0=1`) but `κ=1`, `α_D=n'^2`; S2: M2 holds (`κ=1/n'^2`) but `L=1`, `τ=n'^2` | `COUNTEREXAMPLE` (abstract blocks) | §2.2; §4 §A exact Fractions |
| 6 | Fibre-free exact compressed criterion: `κ≤K/n'^2 ⇔ ‖D^{-1/2}∑w_x(g)‖²≤K n'^6A(g)` ∀g; undressed `(D2)` strictly intermediate | `PROVED` | §2.1-2.2 |
| 7 | Wilson single-plaquette geometry `N_touch=n'^2(n'+1)(n'+3)`, `A_0=(n'+1)(n'+3)/n'^2` | `PROVED` exact enumeration | §4 §C (560,2268,6336) |
| 8 | `V_1/V_2` exact channel arithmetic; `R_w^{(2)}=O(β_W^4)`, `K_{V2}→1/64`, channel lower `κn'^2/β_W^4≥K_{V2}/c_0→1/1024` (conditional on `w1-w3` isolation) | `PROVED` arithmetic / `PROVED-CONDITIONAL` lower benchmark | §4 §C; report caveat |
| 9 | RP Gaussian `a=1`: `κ=f(ρ)`, `f(1/16)=675/3619`, `L=675/69184`, `α_D=1472/77`; `f` strictly decreasing, `f(1/2)=3/35` | `PROVED` exact + dense check `3.5e-15` | §3.1; §4 §D |
| 10 | Generalized RP family `C_a`: exact `κ_0(a,ρ)`; `a=0:1/2209`, `a=1:675/3619`, `a→∞:23/47`, zero at `a=r`; positive nonzero-mode floor `≈4.4e-4` at `ρ=1/16` | `PROVED` exact formula/`NUMERICAL` dense | §3.2; §4 §D |
| 11 | Abstract RP family refutes only abstract PSD/RP/block-form proofs; genuine local 1D Gaussian gives `κ=O(1/n'^2)` or faster (massless `n'^4κ→1.69`) | `PROVED` scope / `NUMERICAL` 1D | §3.2, §4 §E |
| 12 | report §3.C numbers wrong (uncorrected alias weights); corrected `κ=2.906038e-3` vs buggy `6.617647e-3` at `n=2,m²=1` | `COUNTEREXAMPLE` | §5.1; §4 §E |
| 13 | report `m²=0 κn'^4≈0.105` stale; correct `≈1.69` | `COUNTEREXAMPLE` | §5.1; §4 §E |
| 14 | Block-orientation slips in report/129/134/135/295; values unchanged; fix notation | `PROVED` repair | §5.1 |
| 15 | `κ≤K/n'^2` alone closes diagonal H2 | `COUNTEREXAMPLE`/quantifier error | §4 §F (`δ²=100/989901>0`, LHS 0 for all `C_B`) |
| 16 | Actual 4D SU(2) Wilson `(W)`, M2, uniform `α_D`/`α`, tower `(M4)`, genuine local non-Wilson persistent leakage | `OPEN` | no proof/counterexample; report no external input |

---

## 7. Credits and submission status

**Credits (sources cited/quoted as data; no unlicensed copying).** report global external-progress survey (`the working archive`, snapshot 2026-12-23) for verified external status; Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim October package archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), used for statement/consumer architecture only; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, no files copied) as surveyed in report. Prior internal Opening-15 sources re-audited: `report,084,087,089,128,129,130,131,132,133,134,135,136,295` and quoted earlier working reports/earlier working reports arithmetic; no external unrefereed 4D claim (rStation, arhancanli, Hexagon, etc.) is used as a premise. Full external credit ledger remains report §7.

**Submission status:** public candidate submitted to the private integrator inbox via `python3 the release process/submit_public.py --wave report --slot report ...` (see execution log / manifest; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review and any manual public commit/push). No edits to `the public repository` were made.

**Files in this slot:** `REPORT.md` (this report); `checks.py` (authoritative pure-stdlib checks, 171 PASS / 0 FAIL); `checks.log` (captured output); `linalg.py` (stdlib linear algebra helpers); `scratch_probe.py`, `scratch_alias.py`, `scratch_rp.py` (exploratory pre-final scripts).

**Open/blockers:** actual 4D SU(2) Wilson all-`g`, all-order, all-tower proof of direct M2 (`κ≤K/n'^2`) / weighted coherence `(W)` / uniform fibre margin `α_D≤α_0` / `(M1)`/`(M3)`/`(M4)` remains open; exact constant conversion for public statements must retain `n'=2n` and `c_0=(L/n)^4` units; report §3.C and report massless remark should be corrected by the integrator before any public reuse.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
