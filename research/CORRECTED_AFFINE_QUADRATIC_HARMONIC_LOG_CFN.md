# Corrected Affine-Quadratic Harmonic-Log Theorem, Factor-`A` Erratum, and All-`L` Straddle Certificate for C16/C17

**Scope.** This note repairs and strengthens the finite-dimensional affine-quadratic tail classification used in the C16/C17 existence-side chain (`c_2^\infty=B_L`, history independence, `B_eff`, L10 normal form). All actual 4D `SU(2)` Wilson targets remain untouched. The results are: an exact erratum/repair to the harmonic-log coefficient in earlier report, a complete corrected theorem with explicit remainder bounds and proof, an all-`L` certified straddle for the local Gaussian counterexample model, and consumer normalization theorems linking C16 weighted averages to the C17 normal-form coefficient. Labels are listed once in §7.

---

## 0. Bottom line

1. **Erratum (exact, `PROVED`).** earlier report Theorem 1 defines `B_eff(V_0):=lim_N (1/log N) sum_{j<N} c_2(V_j)/u_j` with `u_j=h+A(N-j)+O(1)` and equates it to `c_0+L·V_*+V_*^T Q V_*+...`. The raw limit is `1/A` times that expression; the factor `A` is missing. Explicit counterexample: `A=2,h=1,M=0,c_0=1,L=Q=0,R=0` gives `c_2≡1`, raw limit `1/2`, claimed formula `1`. The proof conflates the raw sum `S_N/log N` with the normalized harmonic average `S_N/T_N`, `T_N=sum_{j<N}1/u_j`; the normalized average does equal the RHS.
2. **Corrected theorem (new proof, explicit constants, `PROVED`).** Theorem H below gives the exact identity `A·lim S_N/log N = lim S_N/T_N = B_eff(V_0)` for every real semisimple `M` with spectrum in the closed unit disc, arbitrary `A>0`, semisimple unit-circle modes (including repeated angles and non-normal real matrices), and an affine fixed point. It includes explicit finite-`N` remainder bounds, replacing the confused summation-by-parts paragraph of earlier report.
3. **Model M2 repaired and certified for every `L` (`PROVED`).** In the local Gaussian model of earlier report, the actual normal-form coefficient is `B_eff(Δ)=A_L(9/100+Δ^2)` (with `c=s=0`, `R_j=3/10+(-1)^j Δ`), not `9/100+Δ^2`; the displayed `0.09, 0.34` were normalized harmonic averages. Nevertheless `B_L/A_L=17/(11π^2)` is independent of `L`, and exact rational bounds `3.1415<π<3.1416` certify `9/100<17/(11π^2)<17/50`. Hence `B_eff(0)<B_L<B_eff(1/2)` holds for **every** admissible block factor `L`, not only `L=13`. Numerically: `L=3` gives `0.03673319 < 0.06391056 < 0.13876983`; `L=13` gives `0.08576162 < 0.14921311 < 0.32398835`.
4. **Consumer bridge (`PROVED`).** The C16 harmonic average `\mathcal{A}_N:=S_N/T_N` converges to the C17 normal-form coefficient `B` in `v_{k+1}=v_k-A_L-B/v_k+e_k`; the raw log-limit is `B/A_L`. Threshold comparison `B_eff<=B_L` / `=B_L` is equivalently `\mathcal{A}_\infty<=17/(11π^2)` / `=17/(11π^2)`, and `\lim S_N/\log N<=17/(11π^2 A_L)`. This removes the unit mismatch between earlier report/260, earlier report, and earlier report.
5. **Audit items.** earlier report's `2C_M` bound is correct as written (telescoping `M^jw=M^jz-M^{j+1}z`; no erratum). earlier report §4's prose "approaches `2M/h` as `v_0->∞`" is only valid with `v_{N-1}->h`; under the exact shooting profile `v_j=h+A(N-j)` the sharp supremum is `2M/(h+A)` (consistent with earlier report); the bound `2M/h` is valid but loose. earlier report's `B_orb` and earlier report's isotypic criterion are recovered/certified as corollaries.

---

## 1. Erratum E-481-01: exact factor-`A` loss in earlier report Theorem 1

earlier report (C16/X3) states in Theorem 1: with `V_{j+1}=MV_j+R`, `c_2(V)=c_0+L·V+V^TQV`, `u_j=h+A(N-j)+O(1)`, `A>0`,
\[
B_{\rm eff}(V_0):=\lim_{N\to\infty}\frac{1}{\log N}\sum_{j=0}^{N-1}\frac{c_2(V_j)}{u_j}
= c_0+L·V_*+V_*^TQV_*+\ell_1(\Delta_1)+Q_1(\Delta_1)+Q_{{\rm avg},u}(\Delta_u).
\tag{1.1}
\]
The formula on the right is correct for the **normalized harmonic average** and for the C17 normal-form coefficient, but not for the raw `\log N` sum.

**Exact counterexample.** Take `X=R`, `M=0`, `R=0`, `L=0`, `Q=0`, `c_0=1`, `V_0=0`. Then `V_j=0`, `c_2(V_j)=1`, `V_*=\Delta_1=0`, and (1.1)'s right side is `1`. With `h=1,A=2`, `u_j=1+2(N-j)`,
\[
S_N:=\sum_{j=0}^{N-1}\frac{1}{1+2(N-j)}=\sum_{m=1}^N\frac{1}{1+2m}
=\frac12\log N+O_1(1),
\]
so the raw limit is `1/2`, not `1`. For `A=1/2` the raw limit is `2`, not `1`. The error is exactly the factor `A`.

**Diagnosis.** Put `T_N:=\sum_{j=0}^{N-1}1/u_j=(1/A)\log N+r_N` with `|r_N|\le A^{-1}(1+\pi^2h/(6A))` (earlier report Lemma 3, verified in §5-C). The proof of earlier report writes `w_{j,N}=1/(u_jH_N)`, `H_N\sim A^{-1}\log N`, and evaluates the normalized weighted average `\sum w_j c_2(V_j)`. That average converges to the right side of (1.1), call it `B_eff`, whereas
\[
\frac{1}{\log N}\sum_{j<N}\frac{c_2(V_j)}{u_j}=\frac{T_N}{\log N}\cdot\frac{\sum c_2/u_j}{T_N}
\longrightarrow \frac{1}{A}\cdot B_{\rm eff}.
\tag{1.2}
\]
Thus the fix is purely `\times A` (or redefining the left side as `lim S_N/T_N`). All qualitative history-independence conclusions of earlier report survive; only the numerical normalization and the model-M2 displayed values need correction.

---

## 2. Theorem H (corrected harmonic-log coefficient with explicit remainder)

**Setting.** Let `d<∞`, `M\in R^{d\times d}` be diagonalizable over `\mathbb C` with all eigenvalues in `\{|λ|\le1\}`. Let `R\in R^d` and assume an affine fixed point exists: `V_*=MV_*+R` (equivalently `R\in{\rm ran}(I-M)`; with semisimplicity this is `P_1R=0` for the eigenvalue-`1` spectral projection `P_1`). Let `Q\in R^{d\times d}` be symmetric, `L\in R^d`, `c_0\in R`, `c_2(V)=c_0+L·V+V^TQV`. Let `V_0\in R^d`, `V_j:=M^jV_0+\sum_{a=0}^{j-1}M^aR`, `\Delta:=V_0-V_*`. Let `h,A>0` and `u_j:=h+A(N-j)`, `j=0,\dots,N-1`. Define
\[
S_N:=\sum_{j=0}^{N-1}\frac{c_2(V_j)}{u_j},\qquad
T_N:=\sum_{j=0}^{N-1}\frac1{u_j},\qquad
\mathcal L(V_0):=\lim_{N\to\infty}\frac{S_N}{\log N},\qquad
\mathcal A_N:=\frac{S_N}{T_N}.
\tag{2.1}
\]

**Theorem H (`PROVED`).** Decompose `\Delta=\Delta_1+\Delta_u+\Delta_c` by the spectral projections of `M`: `\Delta_1=P_1\Delta` (eigenvalue `1`), `\Delta_u=P_u\Delta` (eigenvalues `|λ|=1,λ\ne1`), `\Delta_c=P_c\Delta` (`|λ|<1`). Then:
1. `\mathcal L(V_0)` and `\lim_N\mathcal A_N` exist and
   \[
   \mathcal L(V_0)=\frac1A\,B_{\rm eff}(V_0),\qquad
   \lim_{N\to\infty}\mathcal A_N=B_{\rm eff}(V_0),
   \tag{2.2}
   \]
   where
   \[
   B_{\rm eff}(V_0)=c_0+L·V_*+V_*^TQV_*+(2QV_*+L)·\Delta_1+\Delta_1^TQ\Delta_1
   +Q_{{\rm avg},u}(\Delta_u),
   \tag{2.3}
   \]
   and, for `M=\sum_{\lambda\in\sigma(M)}\lambda P_\lambda` the complex spectral decomposition,
   \[
   Q_{{\rm avg},u}(\Delta_u)
   =\lim_{N\to\infty}\frac1N\sum_{j=0}^{N-1}(M^j\Delta_u)^TQ(M^j\Delta_u)
   =\sum_{\substack{\lambda,\mu\in\sigma(M)\\|\lambda|=|\mu|=1,\ \lambda\mu=1}}
   (P_\lambda\Delta)^TQ(P_\mu\Delta).
   \tag{2.4}
   \]
2. **Explicit remainder.** Let `\sigma_u=\{\lambda\in\sigma(M):|\lambda|=1,\lambda\ne1\}`, `K_u:=\max(1,\max_{\lambda\in\sigma_u}\|P_\lambda\|)` (if `\sigma_u=\emptyset`, set `K_u=1` and read all `\sigma_u`-sums as `0`), and choose `C_c,\rho` with `\|M^j\Delta_c\|\le C_c\rho^j` for all `j\ge0` (`0\le\rho<1`). Put
   \[
   B_1:=|\sigma_u|\,\bigl(\|2QV_*+L\|+2\|Q\|\,\|\Delta_1\|\bigr)K_u\|\Delta\|,\qquad
   B_2:=|\sigma_u|^2\,\|Q\|K_u^2\|\Delta\|^2,
   \]
   \[
   K_{\rm lin}:=\max_{\lambda\in\sigma_u}\frac{4}{|1-\lambda|},\qquad
   K_{\rm quad}:=\max_{\substack{\lambda,\mu\in\sigma_u\\\lambda\mu\ne1}}\frac{4}{|1-\lambda\mu|},
   \]
   (empty maxima set to `0`) and
   \[
   C_{\rm dec}:=\frac{\bigl(\|2QV_*+L\|+2\|Q\|\,\|\Delta_1\|\bigr)C_c}{1-\rho}
   +\frac{\|Q\|C_c^2}{1-\rho^2}
   +\frac{2\|Q\|\,|\sigma_u|\,K_u\|\Delta\|C_c}{1-\rho}.
   \]
   Then for every `N\ge1`,
   \[
   \left|S_N-\frac{B_{\rm eff}}{A}\log N\right|
   \le \frac{|B_{\rm eff}|}{A}\Bigl(1+\frac{\pi^2 h}{6A}\Bigr)
   +\frac{B_1K_{\rm lin}+B_2K_{\rm quad}+C_{\rm dec}}{h+A}.
   \tag{2.6}
   \]
   Consequently `|\mathcal A_N-B_{\rm eff}|\le[\,|B_{\rm eff}|A^{-1}(1+\pi^2h/(6A))+(B_1K_{\rm lin}+B_2K_{\rm quad}+C_{\rm dec})/(h+A)\,]/T_N=O_h(1/\log N)`.

### Proof

Since `R=(I-M)V_*`, induction gives `V_j=V_*+M^j\Delta` exactly. Put `W_j^u=M^j\Delta_u=\sum_{\lambda\in\sigma_u}\lambda^jP_\lambda\Delta` and `W_j^c=M^j\Delta_c`. Then `V_j=V_*+\Delta_1+W_j^u+W_j^c` and expansion of the quadratic yields
\[
c_2(V_j)=C_*+R_j,\qquad
C_*:=c_0+L·V_*+V_*^TQV_*+(2QV_*+L)·\Delta_1+\Delta_1^TQ\Delta_1,
\]
\[
R_j=(2QV_*+L)·(W_j^u+W_j^c)+2\Delta_1^TQ(W_j^u+W_j^c)
+(W_j^u)^TQW_j^u+2(W_j^u)^TQW_j^c+(W_j^c)^TQW_j^c.
\]
Expand `(W_j^u)^TQW_j^u=\sum_{\lambda,\mu\in\sigma_u}(\lambda\mu)^jA_{\lambda\mu}` with `A_{\lambda\mu}:=(P_\lambda\Delta)^TQ(P_\mu\Delta)`. The resonant terms `\lambda\mu=1` sum to the constant `Q_{{\rm avg},u}(\Delta_u)` of (2.4) (because each such term is `1^j`, and the finite Cesàro limit selects exactly `\lambda\mu=1`; for `|\lambda\mu|<1`, the geometric average is zero). Hence `C_*+Q_{{\rm avg},u}=B_{\rm eff}`.

It remains to bound the harmonic-weighted nonconstant part. We use three elementary bounds for `W_N(\nu):=\sum_{j=0}^{N-1}\nu^j/(h+A(N-j))`, `w_j=1/u_j` increasing in `j`, `w_{N-1}=1/(h+A)`, `w_0=1/(h+AN)`:

* **Unit root `\nu=1`:** `W_N(1)=T_N=\frac1A\log N+r_N`, `|r_N|\le\frac1A(1+\frac{\pi^2h}{6A})`. Proof: `T_N=\frac1A\sum_{m=1}^N1/(m+h/A)` and
  `0\le H_N-\sum_{m=1}^N1/(m+h/A)\le(h/A)\sum_{m\ge1}1/(m(m+h/A))\le(h/A)\pi^2/6`, `0\le H_N-\log N\le1`.
* **Unit root `\nu\ne1`, `|\nu|=1`:** summation by parts with partial sums of `\nu^j` bounded by `2/|1-\nu|` gives
  \[
  |W_N(\nu)|\le\frac{2}{|1-\nu|}\bigl(w_{N-1}+\sum_{j=1}^{N-1}(w_j-w_{j-1})\bigr)
  =\frac{2}{|1-\nu|}(2w_{N-1}-w_0)\le\frac{4}{|1-\nu|(h+A)}.
  \tag{2.7}
  \]
* **Contraction `|\nu|<1`:** `|W_N(\nu)|\le w_{N-1}\sum_{j\ge0}|\nu|^j\le1/((h+A)(1-|\nu|))`.

Now bound each nonconstant contribution to `S_N`:
(i) the unit-circle linear terms have coefficients bounded by `B_1` and each frequency `\lambda\in\sigma_u` satisfies `|W_N(\lambda)|\le K_{\rm lin}/(h+A)` by (2.7), giving `B_1K_{\rm lin}/(h+A)`;
(ii) the nonresonant quadratic terms `\lambda\mu\ne1` have coefficients bounded by `B_2` and `|W_N(\lambda\mu)|\le K_{\rm quad}/(h+A)`, giving `B_2K_{\rm quad}/(h+A)`;
(iii) all terms containing `W_j^c` have geometric bounds: `\sum_j|c_j^c|/(h+A)\le C_{\rm dec}/(h+A)` because `w_j\le(h+A)^{-1}`, `\|W_j^u\|\le|\sigma_u|K_u\|\Delta\|`, and `\sum\rho^j=1/(1-\rho)`, `\sum\rho^{2j}=1/(1-\rho^2)`.
The resonant quadratic part contributes `Q_{{\rm avg},u}T_N`; the constant `C_*` contributes `C_*T_N`. Hence
\[
|S_N-B_{\rm eff}T_N|\le\frac{B_1K_{\rm lin}+B_2K_{\rm quad}+C_{\rm dec}}{h+A}.
\]
Using `T_N=(1/A)\log N+r_N` yields (2.6). Since `T_N/\log N\to1/A` and the error is `O_h(1)`, (2.2)-(2.4) follow by dividing (2.6) by `\log N` or `T_N`. ∎

**Remarks.**
* If `u_j=h+A(N-j)+O(1)` with uniformly bounded perturbation and `u_j` eventually monotone with `u_j\ge h+A-c_0>0` for `j\le N-1`, then `1/u_j-1/(h+A(N-j))=O((N-j)^{-2})` has summable total `O(1)`, so both limits and the value in (2.3) are unchanged. Thus Theorem H covers the `+O(1)` profile in earlier report without changing the constant.
* Non-normal semisimple `M` is included: `P_\lambda` need not be orthogonal; only `\|P_\lambda\|<\infty` enters `K_u`. The counterexample of earlier report (`M=[[0,-1],[1,1]]`, `M^6=I`, orbit mean `0` vs naive orthonormal trace `5/4`) is certified in §5-B5.
* The Jordan-block case is genuinely excluded: for `M=[[1,1],[0,1]]`, `R=(0,1)`, `L=(1,0)`, one has `c_2(V_j)=j(j-1)/2`, `S_N/\log N~N^2/(A\log N)\to\infty`; no finite `B_eff` exists (§5-B7).

---

## 3. Corollaries and repairs

### 3.1 C16/C17 normalization dictionary (`PROVED`)

In the C17 normal form `v_{k+1}=v_k-A_L-B_{\rm eff}/v_k+e_k`, the coefficient `B_{\rm eff}` is the **normalized harmonic average**, not the raw log-limit. Thus for any sequence satisfying the hypotheses of Theorem H (or any sequence in the CFN class with weighted limit), with `A=A_L=c_G\log L`, `c_G=11/(3\pi^2)`, `c_*=17/(3\pi^4)`:
\[
\frac{B_L}{A_L}=\frac{c_*}{c_G}=\frac{17}{11\pi^2},\qquad
B_{\rm eff}=A_L\lim_{N\to\infty}\frac{1}{\log N}\sum_{j<N}\frac{c_2(V_j)}{u_j}
=\lim_{N\to\infty}\frac{\sum c_2(V_j)/u_j}{\sum1/u_j}.
\tag{3.1}
\]
Consequently `B_{\rm eff}\le B_L` is equivalently `\mathcal A_\infty\le17/(11\pi^2)` and `\lim S_N/\log N\le17/(11\pi^2A_L)`; similarly for `=` and `>`. This is consistent with earlier report/264 (`S_N/T_N` is the coefficient; raw `S_N/\log N` is `B/A`) and corrects earlier report's extra factor.

### 3.2 Model M2 corrected and all-`L` certified (`PROVED`/`COUNTEREXAMPLE` in the local Gaussian class)

The local Gaussian model M2 of earlier report has `c_2(R)=(c+R)^2+s` (exact mixed derivative of `F_2`, rechecked in §5-F). With `c=s=0`, `R_j=3/10+(-1)^j\Delta`, period-2 orbit, the **normalized average** is `\mathcal A_\infty=(3/10)^2+\Delta^2`, while the actual CFN coefficient is
\[
B_{\rm eff}(\Delta)=A_L\bigl(9/100+\Delta^2\bigr).
\tag{3.2}
\]
The straddle with `B_L` is decided by
\[
\frac{B_{\rm eff}(\Delta)}{B_L}=\frac{9/100+\Delta^2}{17/(11\pi^2)}.
\tag{3.3}
\]
Using exact rational `\pi` bounds `314159/100000<\pi<314160/100000`, we verify `9/100<17/(11\pi^2)<17/50` (Section 5-D). Therefore, for **every** `L` in the admissible range,
\[
B_{\rm eff}(\Delta=0)=\frac{9A_L}{100}<B_L<\frac{17A_L}{50}=B_{\rm eff}(\Delta=1/2).
\tag{3.4}
\]
Thus the logical counterexample `(SI+)+(O4a-c)+(LOC2)+(NF1)` not implying history independence or a uniform sign of `B_{\rm eff}-B_L` survives the factor repair, and is now certified uniformly in `L`. For display: at `L=3`, `(B_eff(0),B_L,B_eff(1/2))=(0.03673319,0.06391056,0.13876983)`; at `L=13`, `(0.08576162,0.14921311,0.32398835)`.

### 3.3 Repeated angles and non-normal modes

Equation (2.4) is the spectral-projection form of earlier report's isotypic orbit average: grouping `\sigma_u` into `\{\theta,-\theta\}` with multiplicity `m_\theta`, `Q_{{\rm avg},u}` equals `\sum_\theta\bar Q_\theta(A_\theta)`, and history independence requires `\bar Q_\theta\equiv0` as a quadratic form on the `2m_\theta`-dimensional isotypic space (not merely `\operatorname{tr}(P_\theta QP_\theta)=0`). Exact check B4 reproduces earlier report's counterexample: `M=J_{90}\oplus J_{90}`, `Q(z)=x_1x_2+y_1y_2`, `A=(1,0,1,0)` gives `Q(M^jA)\equiv1` with both plane traces zero (`Q_{avg}=1` vs `0` for `A'=(1,0,-1,0)`). Check B5 reproduces earlier report's non-normal order-6 example: `M=[[0,-1],[1,1]]`, `Q=[[1,1/2],[1/2,-1/2]]`, `v=(2,1)` gives exact orbit mean `0`, while the naive orthonormal trace formula gives `5/4`.

### 3.4 Periodic non-centered contractions (compatibility with earlier report)

If `\rho(M)<1` and `R_j` is `p`-periodic, then `V_{j+1}=MV_j+R_j` has a unique `p`-periodic orbit `V_j^*`, and `V_j-V_j^*=M^j\Delta\to0`. Hence `c_2(V_j)` converges to the `p`-periodic sequence `c_2(V_j^*)`, and both harmonic limits in Theorem H equal the period average `p^{-1}\sum_{s=0}^{p-1}c_2(V_s^*)`. For time-independent `c_2`, this recovers earlier report's `B_{\rm orb}` (which adds step-dependent `c_k` and is the correct replacement for earlier report's centered period-mean wording when `G_k\ne0`). Check E verifies the `p=2` example `\delta^*=(1/3,2/3)`, `B_{\rm orb}=b+1/2`, and an explicit bounded coboundary `a_0(\delta)=-2\delta`, `a_1(\delta)=1/2-2\delta`.

---

## 4. Red-team audit of adjacent C16/C17 claims

* **earlier report Theorem 1:** factor `A` missing as above; proof paragraph has self-corrected confusion about whether `1/u_j` increases or decreases; corrected by Theorem H. No other change to the classification or to the qualitative counterexample.
* **earlier report model M2:** displayed `B_eff` values omit `A_L`; corrected in (3.2). Structural verification (`O4a`, `O4b+`, `O4c`, `LOC2`, `(SI+)` constants) is untouched; the exact mixed derivative `(c+R)^2+s` is rechecked in §5-F.
* **earlier report (audited, no erratum):** the bound `|S_N(\delta)-S_N(\delta')|\le2C_M\|\ell\|\|(I-M)^{-1}(\delta-\delta')\|/(h+A)` is correct; the telescoping `M^jw=M^jz-M^{j+1}z`, `w=(I-M)z`, and earlier report Lemma 2 give `2C_M\|\ell\|\|z\|/(h+A)` exactly. Lemma 3's harmonic-mass constant is also correct.
* **earlier report §4 prose (minor):** the sharp Abel extremal attains `2M/v_{N-1}-M/v_0`. Under the exact shooting profile `v_j=h+A(N-j)`, `v_{N-1}=h+A`, so the supremum is `M(2/(h+A)-1/(h+AN))->2M/(h+A)` (as earlier report states), not `2M/h`; the bound `2M/v_{N-1}-M/v_0\le2M/h` is valid but loose. Check E verifies the exact identity and strict inequality at `h=1,A=2`.
* **earlier report normalization obstruction:** exact `\max(|3/10-B|,|4/5-B|)\ge1/4`, equality at `B=11/20`; check E confirms. No flaw found.
* **earlier report non-centered periodic case:** exact period orbit `(1/3,2/3)`, `B_orb=b+1/2`, and explicit quadratic/linear coboundary checked. No flaw found.
* **Actual Wilson:** none of these finite-dimensional/model-class statements proves or refutes actual 4D `SU(2)` Wilson `(O4c)`, `(LOC2*)`, `(SI+)`, `c_2^\infty=B_L`, history independence, `B_eff<=B_L`, `B_eff=B_L`, literal L10/(E1), Smith `E`, or mass gap.

---

## 5. Certified computation (`checks.py`, pure Python 3 stdlib)

`checks.py` is deterministic, reads no files/network, and uses exact `fractions.Fraction` arithmetic plus 60-digit `Decimal` only for `\log N` displays/interval checks. Last line: **`SUMMARY PASS=79 FAIL=0 TOTAL=79`** (log in `checks.log`). Sections:

* **A (erratum):** `A=2,M=0,c_2=1` exact `S_N/T_N=1`; raw `S_N/\log N` at `N=100,400,1600` stays near `1/2` and far from `1`; `A=1/2` gives raw near `2`, far from `1`.
* **B (Theorem H cases):** eigenvalue `1` constant case (`51/2`); `M=-1` exact period-2 values `0,3/4,2`; `J_{90}` indefinite `Q` with exact `Q_avg=2`; repeated-angle `J_{90}\oplus J_{90}` trace-zero `Q_avg=\pm1`; non-normal order-6 `M^6=I` exact orbit mean `0` vs naive trace `5/4`; decaying `4^{-j}` invisibility with exact bound; Jordan `j(j-1)/2` sum `(N-1)N(N-2)/6`; periodic Abel bound at `N=60`.
* **C (harmonic bounds):** exact `\nu=-1` and Gaussian-rational `\nu=i` sums satisfy (2.7); harmonic-mass bound `(1/A)(1+5h/(3A))` verified at two parameter sets.
* **D (all-`L` straddle):** exact rational `\pi` interval proves `9/100<17/(11\pi^2)<17/50`; Decimal checks for `L=3,13` display corrected `B_eff` brackets around `B_L`; identity `B_L/A_L=17/(11\pi^2)`.
* **E (C16/C17 consumers):** sharp Abel extremal exact equality `M(2/(h+A)-1/(h+AN))`; saturated-model minimax `1`, partial sums `4(1-2^{-N})`; parity obstruction `\ge1/4`; non-centered period-2 orbit and coboundary exact.
* **F (model M2):** exact mixed-derivative coefficient `(c+R)^2+s`; period-2 mean `(3/10)^2+\Delta^2`; corrected raw means `9/100,17/50`.

---

## 6. Consumer bridge and exact residual

* **C16:** replace every raw `\lim S_N/\log N` claim (in particular earlier report Theorem 1 and M2 values) by `\mathcal A_N=S_N/T_N` or multiply by `A_L`. The conclusions of earlier report/260/263/264/265 and earlier report's structural model survive; only the display `B_eff` in earlier report and M2 changes. Public text should quote `B_{\rm eff}=A_L\mathcal A_\infty`, `B_L/A_L=17/(11\pi^2)`, and the all-`L` straddle (3.4).
* **C17:** the normal-form coefficient `B` entering `v_{k+1}=v_k-A_L-B/v_k+e_k` equals the normalized average, so the conditional `L10` threshold is `B\le/=\ge B_L` with the same `B_L=c_*\log L`; earlier report's theorems need no change, and the minor `2M/h` wording can be tightened to `2M/(h+A)`.
* **Residual (unchanged):** actual Wilson readings `(W),(H),(A),(TL),(B5')`, actual `(O4c)` print-only, actual semisimple spectrum/tail contraction or quadratic-channel closure, `(SI+)`/moving coboundary, value/sign of `B_eff-B_L`, transient condition, `(I1),(I2)`, and mass gap remain open.

---

## 7. Exact labels

`PROVED`: Theorem H and its proof/remainder bound (2.2)-(2.6); erratum E-481-01 exact counterexample and diagnosis; normalization dictionary (3.1); model M2 exact coefficient (3.2) and all-`L` inequality (3.4) via exact rational `\pi` interval; earlier report `B_orb` compatibility and explicit period-2 coboundary; earlier report isotypic formula and repeated-angle/non-normal examples; earlier report audited bound; earlier report Abel extremal identity and parity obstruction; all exact `Fraction` checks in §5. `COUNTEREXAMPLE` (stated model classes only): earlier report local Gaussian model M2 with corrected `B_eff(\Delta)=A_L(9/100+\Delta^2)` straddling `B_L` for every `L`; repeated-angle trace-zero `Q_avg=1`; non-normal order-6 orbit mean `0` vs trace `5/4`. `NUMERICAL`: Decimal displays of `A_L(L),B_L(L)` and `L=3,13` straddle values, and finite-`N` raw-limit illustrations. `OPEN`: all actual 4D `SU(2)` Wilson existence-side targets, `B_eff\le/\ge B_L` for actual Wilson, `(O4c)/(LOC2*)` print-only, `(SI+)`, literal L10/(E1), and mass gap. No top-tier/a candidate result or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
