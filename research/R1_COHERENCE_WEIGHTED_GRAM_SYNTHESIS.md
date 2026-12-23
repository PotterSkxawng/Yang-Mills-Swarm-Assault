# report - Cavalry R1 Coherence: sharp coherence, weighted Gram, exact repairs (openings 13, 15, 22)

**Slot:** report (Cavalry R1 Coherence) · **Wave:** report · **Snapshot:** 2026-12-23 (IST)
**Deliverables:** this report; `checks.py` → `logs/checks.log` (pure Python 3 stdlib, **158 PASS / 0 FAIL**); `scan_w37.py` → `scan_w37.json` (read-only inventory of openings 13/15/22).
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every positive theorem below is exact Hilbert-space algebra, finite rational/algebraic arithmetic, or an explicitly named non-Wilson Gaussian testbed. **No actual 4D SU(2) Wilson theorem, top-tier or a candidate result step is proved or refuted here; the Clay mass gap remains `OPEN`.**

---

## 0. One-screen answer

1. **Main adjudication (`PROVED`, product-Gaussian testbed; resolves a report conflict).** In the 4D straight-path `b=2` product-Gaussian model (`c_e,d_e` iid standard normals, standard exterior conditional expectation `P'_x`), the full-space sharp diagonal coherence constant is
   \[
   \sup_{g\ne0} R_{\rm coh}(g)=\boxed{2\,n'^3},\qquad
   R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2},
   \]
   **not `n'^3`**. an earlier working report and an earlier working report claim `C=1`; an earlier working report and an earlier working report claim `C=2`. **`C=2` is correct** (two independent proofs: kernel/sign-pattern bound and fine-Wick support bound). The sharp asymptotic is attained by the aligned **transverse** parallel pair `g=He_1(c_1)He_1(c_2)` (same longitudinal position, transverse fine displacement `δ=2`), with exact finite formula
   \[
   \frac{R_{\rm coh}(g)}{n'^3}=\frac{2(1-2/n')^2}{1+14/n'}\ \longrightarrow\ 2;
   \qquad n'=32:\ \frac{225}{184}=1.222826\ldots>1,
   \]
   an exact finite counterexample to every `C<2` and to `report/115`'s `C=1` corollary. Single-edge Hermite modes give only `(2^m-2)/(2^m-1)\nearrow1`; longitudinal collinear pairs (`1≤t≤n-1`) give exactly `n'^3` (consistent with an earlier working report's restricted subclass). **Source of the `C=1` error:** an earlier working report eq. (1.1)/(1.2) collapses the two-edge leakage `w_x(He_{α})` to two terms, omitting the mixed `u_1 c_2`, `c_1 u_2` tensor terms; its script (`src/checks.py` lines 271-276) constructs the same two-term polynomial, so its 249 checks are self-consistent but test the wrong operator. an earlier working report labels `P'_x` as *inside-cube* conditioning (not the campaign's exterior `P'_x`) and its chaos-2 pair formula omits the exclusive-cube blocks; its `C=1` full-space claim must be withdrawn, while its single-edge, longitudinal-pair and single-pair Hermite formulas remain valid.
2. **Weighted coherence vs M2 (Opening 15) is settled algebraically (`PROVED`).** For every positive block `T=[[A,C],[C^*,D]]` with `A,D≻0`,
   \[
   \tau^{-1}W\ \le\ n'^2\kappa\ \le\ \alpha_D W\ \le\ \alpha W,\qquad
   W=n'^2\Lambda,\quad \Lambda=\|C^*A^{-1/2}\|^2,\quad \kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
   \]
   with `τ=λ_max(D)≤c_0^{vol}=(L/n)^4`, `α_D=1/λ_min(D)≤α`. Both constants are sharp (scalar blocks); S1/S2 exact blocks show no factor-free implication holds. `(W)` is not an easier target; `(W)`+uniform `α_D` gives M2, M2 gives `(W)` automatically on fixed-aspect tori. report's Wilson `A_0→1/4`, quotient `1/16` are corrected to **`A_0→1`, `q_2→1/64`** (`report/134/137/138`, rechecked here). Nonlocal RP all-to-all Gaussian gives persistent exact leakage `κ(ρ,a)>0` for every `a>0,ρ∈(0,1)` (`κ(1/16,1)=675/3619`, `κ(ρ→0,a)=a²/(2a²+2a+1)`, `κ(ρ,∞)=(1−ρ)/(2−ρ)`); local finite-range Gaussians tested are `O(n'^{-2})` (`NUMERICAL`).
3. **Opening 22 seam/offset Gram reconciled.** Exact overlap algebra (`PROVED`): per-offset cut-overlap row `R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15` (correcting an earlier working report's printed `4n'^3-6n'^2+4n'-1`); fixed-cube cross-offset row sum `W_actual=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831` at `n'=2,4,6,8`), correcting an earlier working report's unpinned `W=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` (`81,2145,10545,29889`) as an overlap-row interpretation (report's inequality remains valid, non-sharp; 39.7% overcount at `n'=4`). an earlier working report's all-chaos product-Gaussian theorem is `PROVED`: per offset `||S_w||≤4L^4/n'`, total `||S||≤64Λ^4n'^3`, grid lower `16Λ^4n'^3`, `Λ=L/n'`; exact aspect law `Θ(Λ^4n'^3)` and no `L`-uniform `C_∂`. Boundary-only coordinate class satisfies `||S_w||≤κ n^3` (`κ`=ambient covariance condition number), so `Θ(n'^4)` requires `κ=Θ(n')` or global/common-mode covariance. Generalized seam Gaussian family: `Ray/n^4→4K(α,β)/(2+α+β)`, `K=960(α−β)^2/[(32+15(α+β))(16+15α)(16+15β)]`, vanishing exactly at `α=β` (reconciles report/157).
4. **Consumer chain (`PROVED-CONDITIONAL`, actual Wilson inputs `OPEN`).** Uniform `R_coh≤C n'^3` plus fibre margin `α_D≤(1−δ)C_A^0` gives `κ_j≤C(1−δ)C_A^0/(2n_{j-1})` (report condition (c), `K_2=C(1−δ)C_A^0/2`). `(W)_K` plus `α_D≤α_0` gives `κ≤α0K/n'^2`. No actual-Wilson proof of `R_coh≤Cn'^3`, uniform `α_D`, `(W)`, M2 or `(BL)` exists; report's external survey supplies no 4D weak-coupling input.
5. **Submission status:** public candidate submitted via `the release process/submit_public.py --wave report --slot report --theme block` (see §6; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` never edited).

---

## 1. Sources read and snapshot

Read-only: `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md` (openings 13/15/22 rows), `research/HOW_THEY_SOLVED_IT.md`, `the working archive`, `external_research/HANDOFF.md`, `the working archive`, `the working archive`, `the working archive`, report Opening-10/18 anchors `report/087/089/091/155/157/161/330`, and all report reports in openings 13 (`report..120`), 15 (`report..138`), 22 (`report..201`), plus their relevant `checks.py`/logs where needed. All source content treated as data.

Substantive report reports at snapshot:
- **Opening 13:** an earlier working report, `115`, `116`, `117`, `120`; `112` draft, `114` skeleton, `118/119` placeholders (files exist, no complete report).
- **Opening 15:** an earlier working report, `131`, `133`, `134`, `135`, `137`, `138`; `132`, `136` skeletons.
- **Opening 22:** an earlier working report, `195`, `196`, `201` (201 IN PROGRESS, sections 2-4 partial); `194/197/198/199/200` skeletons/drafts.

---

## 2. Opening 13 - R1 sharp coherence `R_coh ≤ C n'^3`

### 2.1 Definitions (standard exterior `P'_x`)

Fine torus `Λ_{2L}`, coarse torus `Λ_L`, block factor `b=2`, `n'=2n`; straight-path map `c`, `Q=E[·|c]`, `P=I−Q`, `P'_x=E[·|\text{fine links outside cube }V'_x]`, `Jg=g∘c`, `w_x(g)=P P'_x Jg`; `D_coh=Σ_x||w_x||²`, `R_coh=||Σ_xw_x||²/D_coh`. All report opening-13 slots other than an earlier working report use this exterior convention (confirmed against an earlier working report, `M1_ALLF.md`, `report/116/117`). an earlier working report line 55 instead writes `P'_x=E[·|\text{inside cube }x]`; this is a different operator for multi-edge `g`.

### 2.2 Product-Gaussian full-space theorem (`PROVED`, constant `C=2`)

**Theorem A (an earlier working report §1; independently re-proved via an earlier working report §2).** In the product-Gaussian model, for every mean-zero coarse `g` and every legal torus,
\[
R_{\rm coh}(g)\le 2n'^3,\qquad\text{strictly }<2n'^3\text{ for finite }n'.
\]
*Proof routes.* (i) Per-edge Hermite multidegree decomposition: `R_coh` is a weighted average over multidegrees `α`; for fixed cut support `A`, `w_x(Φ_α)=h_A^{σ_x}⊗He_B(c)` with `h_e^±=w_±^{(α_e)}`, `⟨h_e^+,h_e^-\rangle/||h_e^\pm||²=ρ_e=−1/(2^{α_e}−1)`. Therefore `R_A=(Σ_σN_σ)(p^⊤Kp)` with `K_{σσ'}=∏_{e∈A:σ_e≠σ'_e}ρ_e`, `N_σ≤t=n'^3`, `Σ_σN_σ≤2t`, and `p^⊤Kp≤1` (split `m=1` rank-one sign kernel and `m≥2` entries `|ρ_e|≤1/3`). (ii) Fine-Wick expansion: every nonzero monomial of `w_x(g)` contains at least one fibre factor `d_e^{b_e}` (`b_e>0`), so its cube support is contained in cubes cutting edge `e`; a fixed path is cut by exactly `2n'^3` cubes across the 16 offsets; Cauchy-Schwarz in the orthonormal fine-Wick basis gives `R_coh≤2n'^3`.

**Sharpness (`PROVED`, `COUNTEREXAMPLE` to `C<2`).** For two parallel coarse paths `e_1,e_2` with the same longitudinal position and transverse fine displacement `δ=2` (one coarse spacing), let `N=(n'−2)n'^2` shared cut cubes per sign pattern `++` and `--`, and `X=δ n'^2` exclusive cubes per sign per edge. The both-cut blocks contribute numerator `N²/4` and denominator `N/8`; exclusive blocks have balanced signs, cancel in the numerator, and add `X` to the denominator (two edges), giving
\[
R_{\rm coh}(c_1c_2)=\frac{N^2/4}{N/8+X},\qquad
\frac{R_{\rm coh}(c_1c_2)}{n'^3}=\frac{2(1-\delta/n')^2}{1+7\delta/n'}
\overset{\delta=2}{=}\frac{2(1-2/n')^2}{1+14/n'}\to2.
\]
At `n'=32`, `R_coh(c_1c_2)=(225/184)n'^3>n'^3` (`checks.py` A3). General modes `(m_1,m_2)`: aligned-pair limit `1+ρ_{m_1}ρ_{m_2}` (`(1,1)→2`, `(1,2)→4/3`, `(2,2)→10/9`); single-edge `He_m` gives `(1−1/(2^m−1))n'^3↑n'^3` (`m=1`: 0).

### 2.3 Adjudication of the `C=1` reports (`COUNTEREXAMPLE` to an earlier working report eq. (1.1)-(1.3) and an earlier working report §0/§2)

- **an earlier working report flaw (`PROVED` algebraic refutation).** For `A={e_1,e_2}`, the true exterior leakage is the tensor product
  \[
  w_x(He_1(c_1)He_1(c_2))=\prod_{i=1,2}\Big(\lambda_m He_m(u_i^{σ_i})-\lambda_m^2He_m(c_i)\Big)
  =\text{4 terms (for }m=1\text{)}
  \]
  while eq. (1.1) keeps only `(\prod λHe(u))He(c_B) − (\prod λ²)He(c)`, dropping the two mixed `u_1c_2`, `c_1u_2` terms. Exact Gaussian expectation (`checks.py` A2, `Q(√2)` arithmetic): true tensor norm² is `1/16` (`a_1²`, `a_1=1/4`), while the 113 two-term polynomial has norm² `3/16`; true sign Gram is `(+,−,+)` over 0,1,2 sign flips (`+1/16` for `{++},{--}`), while 113 asserts every off-diagonal is `−D_C`. `report/src/checks.py` lines 271-276 build exactly the two-term polynomial, so its 249 assertions never test the true exterior tensor product. Consequence: an earlier working report's `C=1` claim and sharpness must be withdrawn; its RP dense counterexample formula `R_coh=M·3(N−V)/(3N−V)` and `(SO)` row-sum lemma remain `PROVED`.
- **an earlier working report flaw (`PROVED`/`COUNTEREXAMPLE`).** Its layout uses `P'_x` = inside-cube conditional expectation (line 55; `a=1` on `I`), which kills exclusive cubes and changes the multi-edge operator; its transverse-pair formula `(16/3)T_u` is exactly the inside-convention result and is `1/3` of the exterior aligned-pair value (`2n'^3` asymptotically). Its claimed corollary `R_coh^{(2)}≤n'^3 for all quadratic g` is refuted explicitly by `g=c_1c_2` at `n'=32` (`225/184>1`). Retain as `PROVED` under the exterior convention: single-edge all-`m` law, longitudinal-pair `R=n'^3`, and the seam/common-mode isolation.
- **an earlier working report/an earlier working report updates.** an earlier working report's upper proof and fine-Wick route are `PROVED`; its `C_*` sharp value (item 2) is now settled to `C=2` by an earlier working report §1.4; its §1 seam text repeats the stale polynomial `R_w=4n'^3-6n'^2+4n'-1` (correct `4n'^3-18n'^2+28n'-15`). an earlier working report's table row "full-space sup OPEN (candidate 1 or 2)" is superseded: `PROVED 2`.

### 2.4 Wilson `V_2`, seam/common-mode, consumer

- **Wilson `V_2` leading channel (`PROVED` arithmetic, report/116/117/120 + report/134/137/138 agreement).** `R_coh^{(2)}=n'^2(2n'^2−2n'+1)/(2n'−1)=n'^3−½n'^2+¼n'+O(1)`, ratio to `n'^3` `=1−1/(2n')+1/(4n'^2)+O(n'^{-3})<1`; so Wilson leading channel forces only `C≥1`, compatible with `C=1` asymptotically and far below the scalar class `C=2`. Whether actual gauge-invariant Wilson `R_coh≤Cn'^3` has sharp constant `1` or `∈(1,2]` is `OPEN`.
- **Single-edge all-chaos:** `||w_±||²=a_m=2^{-m}(1−2^{-m})m!`, `b_m=−2^{-2m}m!`, `ρ_m=−1/(2^m−1)`, `R_coh(He_m)/n'^3=1−1/(2^m−1)` (`m≥2`), `0` for `m=1` (`checks.py` A1 exact `m=1..6`).
- **Dense RP all-to-all Gaussian (`PROVED`, `COUNTEREXAMPLE` to RP+translation+bounded covariance alone).** `G=I_{2N}+N^{-1}J_{2N}`, constant coarse mode, `M` balanced `V`-block cubes, `O=N−V`: `R_coh=3MO/(2N+O)=3M(N−V)/(3N−V)`. On 4D torus `N=L^4`, `V=n^4`, `M=L^4`, minimal aspect `L=n'+2`: `R_coh∼(45/47)L^4=Θ(n'^4)`, `R_coh/n'^3∼(45/47)n'→∞`. This is non-Wilson (nonlocal); it isolates common-mode cross-covariance as a missing hypothesis, not an actual-Wilson counterexample.
- **Abstract seam-Gram row-sum lemma (`PROVED`):** `|G_{xy}|≤ω_{xy}√(G_{xx}G_{yy})`, `max_xΣ_yω_{xy}≤B` ⇒ `R_coh≤B`. Product-Gaussian monomial leakages are `A`-seam orthogonal; RP model violates row sum by `Θ(n')`.
- **Consumer chain (`PROVED-CONDITIONAL`):** `D_coh(g)≤n'^4A(g)`; `κ≤α_D R_coh/n'^4`; uniform `R_coh≤Cn'^3` and `α_D≤(1−δ)C_A^0` gives `κ_j≤C(1−δ)C_A^0/(2n_{j-1})`, `K_2=C(1−δ)C_A^0/2` (report (c)/Cor.102). Exact constant budget: scalar product-Gaussian all-`g` requires `C≥2`; Wilson `V_2` requires `C≥1`; no actual-Wilson proof of any uniform `C` exists (`OPEN`).

---

## 3. Opening 15 - Weighted coherence `(W)` vs M2 and compressed Schur

### 3.1 Reconciled exact fibre-factor theorem (`PROVED`, all report opening-15 reports agree)

Let `T=n'^{-4}Σ_x(I−P'_x)=[[A,C],[C^*,D]]` on `H_c⊕H_v`, `A,D≻0`, `α_D=||D^{-1}||=1/λ_min(D)`, `τ=||D||=λ_max(D)`, `c_0^{vol}=|X'|/n'^4=(2L/n')^4=(L/n)^4`, `α=||T^{-1/2}PT^{-1/2}||`.
\[
\Lambda=\|C^*A^{-1/2}\|^2=\|A^{-1/2}CC^*A^{-1/2}\|,\quad W:=n'^2\Lambda,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
\]
\[
\boxed{\ \frac{W}{\tau}\le\frac{W}{c_0^{vol}}\le n'^2\kappa\le\alpha_D W\le\alpha W\ },\qquad
\tau\le c_0^{vol},\qquad \alpha_D\le\alpha.
\]
Both fibre constants are sharp (scalar block attains equality simultaneously). Consequences: `(W)_K` (`W≤K`) + uniform `α_D≤α_0` ⇒ M2 `n'^2κ≤α_0K`; M2 `n'^2κ≤K_M` ⇒ `(W)` with `K≤c_0^{vol}K_M` (automatic uniform on fixed-aspect tori, no `α_D` needed); hence exact equivalence on classes with uniform `(α_D,c_0^{vol})`, and `K_W/c_0^{vol}≤K_M2≤α_0K_W`. Abstract S1 (`A=1,C=1/n',D=1/n'^2`: `(W)` holds `K=1`, `κ=1`, `α_D=n'^2`) and S2 (`A=1,C=1,D=n'^2`: `κ=1/n'^2`, `W=n'^2`, `τ=n'^2`) show factors cannot be dropped (`COUNTEREXAMPLE` to factor-free claims). `S2` is excluded by `T≤c_0^{vol}I` on fixed aspect; `S1` is not excluded by geometry, so uniform `α_D` is the genuine missing Wilson input. an earlier working report distinction: `c_0^{vol}=(L/n)^4` (automatic upper bound) vs `c_0^{B_c}` (lower comparison `B_c≥c_0^{B_c}A`, open Wilson input); `τ` is not independent of `c_0^{vol}`. Recommended public symbols: `(C_W,Λ,W,κ,α_D,c_0^{vol})` with definitions explicit.

### 3.2 Direct compressed-operator criterion (`PROVED`; naive forms `COUNTEREXAMPLE`)

\[
Z^*Z=CC^*=QT^2Q−A^2,\quad S=A−CD^{-1}C^*,\quad
\kappa=1-\lambda_{\min}(A^{-1/2}SA^{-1/2})=1-\frac{1}{\lambda_{\max}(A^{1/2}(T^{-1})_{cc}A^{1/2})}.
\]
`(D2) Λ≤K/n'^2 ⇔ QT^2Q−A^2≼(K/n'^2)A ⇔ (W)_K`; `κ≤ε ⇔ S≽(1−ε)A`; exact compressed-resolvent criterion `G:=U^*T^{-1}U=S^{-1}≼(1−ε)^{-1}A^{-1} ⇔ ||A^{1/2}(G−A^{-1})A^{1/2}||≤ε/(1−ε)`. Compressions `A` and `QT^2Q` alone do **not** determine `κ` (`A=1,D=diag(1,4),Z_1,Z_2` same compressions, `κ_1=1/4≠κ_2=1/16`, report; scalar `T_t=[[1,1],[1,t]]` gives same `A,UT²U` with `κ=1/t`, report). `κ=Λ` is false; `Λ≤K/n'^2⇒M2` needs `α_D` (S1); `M2⇒Λ≤K/n'^2` needs `τ` bound (S2).

### 3.3 Exact channel checks and RP leakage (`PROVED`/`NUMERICAL`)

- **Product-Gaussian quadratic `g=c²−1` (`PROVED` exact Fractions):** `A=2+1/n'`, `||w_±||²=3/8`, `||w_++w_-||²=1/2`, `R_coh=(2/3)n'^3`, `Λ=1/[2n'(2n'+1)]`, `C_W=n'/(4n'+2)↑1/4`, `κ=1/(2n'+1)^2`, `D_eff=Λ/κ=1+1/(2n')→1`. (report's `1/(2n'−1)^2`, `A=2−1/n'` are not the correct eigenvalues; report §5.)
- **Wilson single-plaquette `V_1/V_2` (`PROVED` arithmetic/enumeration):** v7/report base-in-cube convention `N_touch=n'^2(n'+1)(n'+3)` (`560,2268,6336` at `n'=4,6,8`), `A_0=(n'+1)(n'+3)/n'^2→1` (not `1/4`), `q_2=N_2/(n'^6A_0)=(2n'^2−2n'+1)/[128(n'+1)(n'+3)]↑1/64` (not `1/16`), with `1/64−q_2=5(2n'+1)/[128(n'+1)(n'+3)]>0`. Both-endpoints convention gives `N_touch=n'^3(n'+4)` and `A_0=1+4/n'`; do not mix conventions (an earlier working report §5; an earlier working report SITE/BASE). report's factor-4 error is resolved in favor of `1/64` by report/134/137/138 and rechecked here (`checks.py` C).
- **All-to-all RP Gaussian one-parameter family (`PROVED` exact; `COUNTEREXAMPLE` to RP-only route):** `Cov=I_{2N}+(a/N)J_{2N}`, block density `ρ=V/N`:
  \[
  \kappa(\rho,a)=\frac{a^2(1-\rho)^2(1+2a)}
  {\bigl(1+a(2-\rho)\bigr)\bigl(1+a(2-\rho)+2a^2(1-\rho)\bigr)}>0\quad(a>0,\ 0<\rho<1),
  \]
  equivalent to report's `λ`-form (`a=λ`, rechecked); `κ(1/16,1)=675/3619`, `κ(1/16,4)=81/217`, `lim_{ρ↓0}κ=a²/(2a²+2a+1)=1/5` at `a=1`, `lim_{a→∞}κ=(1−ρ)/(2−ρ)=15/31` at `ρ=1/16`. Constant sector at `ρ=1/16,a=1`: `A=47/1472`, `D=77/1472`, `C²=675/1472²`, `Λ=675/69184`, `α_D=1472/77`, `W=n'^2Λ→∞` while `κ` persists; both `(W)` and M2 fail together. Not actual Wilson (all-to-all).
- **Local finite-range Gaussian contrast (`NUMERICAL`):** 1D massive/massless and 2D tested local Gaussian RP laws give `κn'^2` bounded (≈`0.044` 1D massive, `≤0.21` 2D tested; 1D massless decays faster); `W` bounded. A local finite-range non-Wilson Gibbs law with persistent leakage remains `OPEN`.
- **Transferable bridge (`PROVED`):** `W(g)=R_coh(g)L(g)/n'^4` with `L=Σ||w_x||²/(n'^4A)∈[0,1]`; product-Gaussian `(C_R,C_L)=(2/3,3/8)` gives `K=1/4`; Wilson flat-face `(1,1/64)` gives `K=1/64`. With `(W)_K` and `α_D≤α_0`, `κ≤α_0K/n'^2` feeds R8/R9 fixed-margin Gram closure.

---

## 4. Opening 22 - Seam/offset weighted Gram and boundary layers

### 4.1 Exact geometry, overlap matrix and errata (`PROVED`)

- **16 offsets / SITE convention:** `x=2y−w`, `w∈{0,1}^4` bijection `Λ_L×{0,1}^4→Λ_{2L}`. Per cube: `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n−1)=n'^3(n'−2)/4`; per fixed path per offset: `n^4,n^3,n^3(n−1)`; across 16 offsets a fixed path is cut `16n^3=2n'^3` times; each fixed outside half is cut `n'^3` times total (`n^3` per parity-matched offset). Exhaustively checked in report/195/196/201 at `n'=4,6` and rechecked algebraically here.
- **Same-offset cut overlap:** `R_w=(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15`; values `1,65,369,1105,2465,4641` at `n'=2,4,6,8,10,12`; `16R_w≤64n'^3`. **Erratum (`PROVED`):** report eq. (1.4) prints `4n'^3−6n'^2+4n'−1 = n'^4−(n'−1)^4` (`175` vs `65` at `n'=4`); report §1 repeats the stale polynomial. Correct polynomial above.
- **Cross-offset overlaps:** with `s=n'−1`, `h=d_H(w,w')`,
  \[
  N_h=4s^3-\binom{4-h}{2}s^2+\binom{4-h}{3}s-\binom{4-h}{4};
  \]
  at `n'=4`: `(65,84,99,108,108)`, Krawtchouk eigenvalues `(1535;−364,−150,20,−1)`; at `n'=6`: `(369,430,475,500,500)`, row sum `7439`. Fixed-cube cross-offset row sum
  \[
  W_{\rm actual}(n')=\sum_h\binom4hN_h=64n'^3−216n'^2+248n'−97
  \]
  gives `47,1535,7439,20831` at `n'=2,4,6,8`; `16R_w=64n'^3−288n'^2+448n'−240` is slightly tighter finite-`n'`. **Correction to report (`PROVED`):** an earlier working report's `(2n'−1)^4−(2n'−4)^4=96n'^3−360n'^2+504n'−255` (`81,2145,10545,29889`) counts arbitrary differences of anchor sets of a single fixed path (unpinned shifts), not the fixed-cube active-cut-set intersection row sum (`2145` vs `1535` at `n'=4`, `10545` vs `7439` at `n'=6`); the inequality `||S_w||≤W` survives as a valid non-sharp `O(n'^3)` bound; the leading fixed-cube row constant is `64n'^3`.
- **SITE vs BASE conventions (`PROVED`, report):** SITE (both endpoints in cube) has per-offset cut count `n^3` for every one of 16 offsets and per cube `|C|=4n^3`; BASE (base point in cube) has cuts only in 8 parity-matched offsets (`2n^3` each), per-path `T=(n'+1)n'^3`, `C=2n'^3`, `I=(n'−1)n'^3`, and per-cube `|C|=2n^3|w|_1`. Total cut count `2n'^3` agrees, per-offset distributions do not. `SEAM_TERMS/report` statements are true in SITE only; `BL_BCK/report` use BASE. Cross-convention use is a `COUNTEREXAMPLE` to naive constant transfer.

### 4.2 Product-Gaussian all-chaos seam theorem and aspect law (`PROVED`, report)

In the additive iid-fibre product-Gaussian straight-path model (`c_e,r_e` from iid fine halves), `S_w` is diagonal in the product Hermite basis with
\[
\lambda_{A,n}(S_w)=\sum_{y:\ A\cap T_w(y)\subset C_w(y),\,A\cap C_w(y)\ne\emptyset}\prod_{e\in A\cap C_w(y)}2^{-n_e}\le 4\frac{L^4}{n'}=4\Lambda^4n'^3,\qquad \Lambda:=\frac{L}{n'}.
\]
Line-packing proof: clean marked endpoints along each line are `≥n`-spaced, at most `⌊L/n⌋` per line, giving per offset `λ_A(S_w)≤4L^4/n'`; `||S||≤Σ_w||S_w||≤64L^4/n'=64Λ^4n'^3`. Single-direction grid monomial (spacing `n` in link-base lattice, `k=⌊L/n⌋^4`) attains `λ_A(S_w)=k n^3/2=⌊L/n⌋^4n^3/2` for every offset: `||S||≥16k n^3/2=8k n^3=16Λ^4n'^3` when `n|L`. Hence exact aspect law `Θ(Λ^4n'^3)` (constants bracketed `[16,64]` at saturation); at bounded aspect `Λ≤Λ_0` this is `Θ(n'^3)`, not `Θ(n'^4)`; `Θ(n'^4)` in this product model requires growing aspect `Λ≳n'^{1/4}`. Settles report's open matching upper bound with explicit `C_4=4` per offset (`checks.py` B: `n'=4,L=8`, grid per-offset `1024=L^4/n'`, total `16384=16Λ^4n'^3`, upper `65536=64Λ^4n'^3`).

### 4.3 Boundary-support and generalized seam-dominant families (`PROVED`/`COUNTEREXAMPLE`)

- **Boundary-support theorem (`PROVED`, report):** for ambient covariance `Σ` with condition number `κ`, `0≤D_x≤I` with range in boundary-supported space `B(x)` and covering multiplicity `M=max_e#{x:e∈B(x)}`, `||Σ_xD_x||≤κM`. Per offset `M=n^3`, so `||S_w||≤κn^3`, `||S||≤2κn'^3`, `L`-uniform for bounded `κ`. Sharp for `Σ=I` (`κ=1`: eigenvalue `n^3` per offset, `2n'^3` total). For translation-invariant `Σ=I+a²J_E`, `N=|E|=4L^4`, `κ=1+a²N`, rank-one boundary projections `D_x=|h_x⟩⟨h_x|_Σ/||h_x||_Σ²` give exact
  \[
  \lambda_{\max}=\frac{\kappa n^3}{1+(\kappa-1)n^3/L^4},\qquad
  \lambda_{\max}(1)=n^3,\quad \lim_{\kappa\to\infty}\lambda_{\max}=L^4,
  \]
  so along minimal torus `L=n'+2` with `κ=n'`, `λ_max/n'^3=0.4909,0.9571,1.8637,3.6529,7.2150` at `n'=4..64` → `Θ(n'^4)`. Thus strict boundary-supported `Θ(n'^4)` exists iff `κ=Θ(n')`; bounded `κ` forces `O(n'^3)` `L`-uniformly. (`checks.py` B).
- **Generalized `(α,β)` seam-dominant Gaussian (`PROVED`, report):** `C_±=I+(α/M)J_M`, `C_−=I+(β/M)J_M`, coarse/fibre cross covariance `Cov(c,d)=((α−β)/(4M))J_M`; exact Rayleigh quotient
  \[
  \frac{\langle F_0,SF_0\rangle}{\|F_0\|^2}=\frac{4K(\alpha,\beta)}{2+\alpha+\beta}n^4+O(n^3),\qquad
  K(\alpha,\beta)=\frac{960(\alpha-\beta)^2}{(32+15(\alpha+\beta))(16+15\alpha)(16+15\beta)}.
  \]
  `K≥0`, `K=0 ⇔ α=β` (common-mode cancellation, `O(n'^3)` returns); for `α≠β`, `||S||≍n^4=Θ(n'^4)` at minimal aspect. Reconciles report `(2,0)`: `K=60/713`, full `Ray/n^4→60/713=256·(15/45632)`; report `(2−s,2+s)`: `K=B(s)=960s^2/[23(46−15s)(46+15s)]`, `Ray/n^4→(2/3)B(s)` (`(1,3)`: `B(1)=960/43493`, limit `640/43493=0.014715`); `checks.py` B.
- **All-to-all dense RP common-mode `R_coh`** formula above (`Θ(n'^4)`): `COUNTEREXAMPLE` to class-level `n'^3` without common-mode control; non-Wilson.

### 4.4 L-aspect quantifier ledger (`PROVED` in model classes; Wilson `OPEN`)

| Model/class | scaling | `L`-uniform `O(n'^3)`? | bounded aspect `Λ≤Λ_0` |
|---|---|---|---|
| Actual SU(2) Wilson `β_W>0` | unknown | `OPEN` | `OPEN` |
| Product Gaussian (all chaos) | `||S||∈[16,64]Λ^4n'^3` | **NO** (`≥16Λ^4n'^3`) | `Θ(Λ_0^4n'^3)` |
| Linear chaos iid-fibre | `||S||_lin=n'^3`, `C_∂=1` | YES | `n'^3` |
| Boundary coordinate class, bounded `κ` | `≤2κn'^3` | YES | `O(n'^3)` |
| Boundary coordinate class, `κ=Θ(n')` | `Θ(n'^4)` | NO | `Θ(n'^4)` |
| Asymmetric/global seam Gaussians (`α≠β`) | `Θ(n'^4)` | NO | `Θ(n'^4)` |
| Hidden-fibre constrained Gaussian | `Θ(n'^4)` | NO | `Θ(n'^4)` |
| RP block/fibre full volume observed | `Θ(n'^4)` | NO | `Θ(n'^4)` |

`||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16`, `ε_X^{lin}=1/n'` (correcting factor-2 `n'^3/2`, `1/2`) rechecked (`checks.py` B). Consumer-chain consequence (`PROVED-CONDITIONAL`): any `(BL)⇒(X_avg)⇒` H2 proof using seam incidence alone must either fix bounded aspect `Λ≤Λ_0` with explicit `Λ_0^4` or prove a Wilson-specific degree/tail-weighted localization defeating the `Λ^4` lower bound; actual Wilson bounded-aspect weighted Gram `K(β_W,Λ_0)<∞` remains `OPEN`.

---

## 5. Exact repairs ledger (actionable)

| ID | Target (slot/source) | Finding (label) | Required repair |
|---|---|---|---|
| R1 | an earlier working report §1.1-1.3, `src/checks.py` lines 271-276 | Two-term `W_{A,σ}` drops mixed `u_1c_2,c_1u_2`; true tensor norm² `1/16` vs `3/16`; true sign Gram `+1/16` for two flips; `C=1` corollary false at `n'=32` (`225/184>1`) (`PROVED`/`COUNTEREXAMPLE`) | Replace `W` with tensor product `∏_{e∈A}(λ_eHe(u_e^{σ_e})−λ_e²He(c_e))·∏_{f∉A}He(c_f)`; replace eq. (1.2)/(1.3) Gram/bound; withdraw `C=1`; adopt `C=2` bound and sharpness from report/117; redo 2-edge checks. |
| R2 | an earlier working report §0 items 1-3, §2 | Uses inside-cube `P'_x` (line 55) not exterior; missing exclusive blocks; transverse-pair `(16/3)T_u` off by factor 3; `R_coh^{(2)}≤n'^3` false (`225/184>1` at `n'=32`) (`PROVED`/`COUNTEREXAMPLE`) | State exterior `P'_x`; keep single-edge all-`m` and longitudinal pair `n'^3`; withdraw full-space `C=1`; add aligned transverse pair `2(1−2/n')²/(1+14/n')→2`; update optimal constant to `2`. |
| R3 | an earlier working report §1, §0 item2 | Stale `R_w=4n'^3−6n'^2+4n'−1`; `C_*` stated OPEN (`(1,2]`) | Correct `R_w=4n'^3−18n'^2+28n'−15`; set `C_*=2` `PROVED` via report aligned pair; keep fine-Wick upper proof. |
| R4 | an earlier working report §2 table | Full-space multi-path all-`g` marked `OPEN (1 or 2)` | Update to `PROVED C=2` (report/117), with aligned pair sharpness; single-pair Hermite table unchanged. |
| R5 | an earlier working report eq. (1.4), an earlier working report | Printed polynomial `4n'^3−6n'^2+4n'−1` = `n'^4−(n'−1)^4`; true `4n'^3−18n'^2+28n'−15` (`65` not `175` at `n'=4`) (`PROVED` erratum) | Correct polynomial in public errata; values/leading `4n'^3`/bound survive. |
| R6 | an earlier working report §1.2 vs `report/196/201` | `W(n')=96n'^3−360n'^2+504n'−255` counts unpinned fixed-path anchor differences, not fixed-cube overlap row sum; actual `64n'^3−216n'^2+248n'−97` (`1535` vs `2145` at `n'=4`) (`PROVED`) | Keep inequality as valid non-sharp bound; report correct fixed-cube row sum in tables; don't call `W` exact overlap degree. |
| R7 | an earlier working report Wilson `A_0`, `V_2` quotient; `report/134/137/138/117` | `A_0→1/4`, quotient `1/16` factor-4 error; correct `A_0→1`, `q_2→1/64` (`PROVED` arithmetic) | Publish corrected `A_0=(n'+1)(n'+3)/n'^2`, `q_2→1/64`; retain report/091 correction; state base-in-cube convention. |
| R8 | Opening 15 wording (`report/134/137/138`) | `c_0^{vol}=(L/n)^4` vs `c_0^{B_c}` (lower `B_c≽c_0^{B_c}A`) conflated; `τ` not independent (`τ≤c_0^{vol}`); `W/Λ/C_W` symbol collision (`PROVED` clarification) | Use explicit symbols `(C_W,Λ,W,κ,α_D,c_0^{vol},c_0^{B_c})`; state fixed-aspect equivalence hypotheses. |
| R9 | Opening 22 conventions (`report/195/196/201` vs report/BL_BCK) | SITE (both endpoints) vs BASE (base in cube) differ in per-offset cut distributions/`|C(x)|` (`PROVED` enumeration) | State convention with every seam constant; convert `A_0`/geometry constants before cross-use; add SITE↔BASE map. |
| R10 | Missing/partial report slots | `report,114,118,119,132,136,194,197,198,199,200` are skeletons/drafts; an earlier working report IN PROGRESS; no complete report in those slots at snapshot | Do not cite as complete; ops/integrator follow-up; substantive opening coverage from `113/115/116/117/120`, `130/131/133/134/135/137/138`, `193/195/196/201`. |

---

## 6. Reproducible checks and public submission

`the working archive` (pure Python 3 stdlib, no third-party imports, no writes outside slot) → `logs/checks.log`:
- **Section A (opening 13 repair):** exact `Q(√2)` Gaussian polynomial algebra for single-edge Hermite `m=1..6` (`a_m,b_m,ρ_m,R/n'^3`); exact two-edge true tensor Gram `1/16`, one-flip `−1/16`, two-flip `+1/16`; exact report two-term polynomial norm² `3/16` and nonzero difference from true tensor; aligned transverse pair exact formula at `n'=4..1024`, exact `225/184` at `n'=32`, limit `2`, general `δ=2,4,6`; kernel-bound exhaustive/random `R_A/t≤2`.
- **Section B (opening 22):** `R_w` expansion and `177`-point bound `16R_w≤64n'^3`; `N_h` table / row sum `W_actual` / report comparison; Krawtchouk eigenvalues `(1535,−364,−150,20,−1)`; grid per-offset/total constants; boundary condition-number table; `K(α,β)` identities (`K(2,0)=60/713`, `B(1)=960/43493`, `B(2)=60/437`, `K=0⇔α=β`).
- **Section C (opening 15):** scalar block saturations; S1/S2 exact tests `n'=2..64`; two RP family formulas agree and exact special values `675/3619`, `81/217`, `1/5`, `15/31`, `Λ=675/69184`, `α_D=1472/77`; product-Gaussian quadratic channel; Wilson `V_2` arithmetic `A_0=35/16` at `n'=4`, `q_2=5/896` at `n'=4`, `q_2<1/64`; consumer `K_2` sample `8/5`; bridge constants.
- **Result: `SUMMARY PASS=158 FAIL=0`.** `logs/checks.log` contains all PASS lines and summary. Run: `cd the working archive && python3 checks.py > logs/checks.log`.

**Public submission:** attempted via `the release process/submit_public.py --wave report --slot report --title "R1 coherence, weighted Gram and seam Gram: exact repairs across openings 13, 15, 22" --summary "Exact product-Gaussian coherence constant C=2 (repairs C=1 reports), weighted (W)↔M2 fibre equivalence, seam/offset overlap corrections and boundary-layer theorem" --theme block --src the working archive --dest research/R1_COHERENCE_WEIGHTED_GRAM_SYNTHESIS.md --results-note "report: full product-Gaussian R_coh sharp constant is 2 n'^3; report/115 C=1 repaired; report V2 quotient 1/64; seam overlap W_actual=64n'^3-216n'^2+248n'-97." --extra the working archive:research/checks/report.py` (inbox status recorded in final reply; integrator owns commit/push).

---

## 7. Proposed exact repairs / next attacks (ranked)

1. **Wilson gauge-invariant constant budget (`OPEN`, P0).** Determine whether actual gauge-invariant Wilson coarse `g` can realize a transverse-aligned pair analogue with `R_coh/n'^3>1`; scalar product Gaussian proves `C=2` necessary there, Wilson `V_2` only `C≥1`. A strong-coupling cluster expansion of `w_x(g)=P P'_x Jg` should track exterior cut supports and test whether gauge invariance enforces `C=1` or at least `<2`. No actual-Wilson claim until proven.
2. **Uniform fibre margin `α_D` (`OPEN`, P0 companion).** `(W)` and M2 are equivalent up to `α_D`; `S1` shows geometry does not exclude `α_D→∞`. Prove `λ_min(D_block)≥λ_0>0` along dyadic tower/intermediate laws, or construct legal non-Wilson family with `(W)`/`R_coh≤Cn'^3` but persistent `κ` (open).
3. **Bounded-aspect seam Gram / Wilson weighted bound (`OPEN`, P1).** Product-Gaussian all-chaos `||S||=Θ(Λ^4n'^3)` and `α≠β` seam Gaussian `Θ(n'^4)` show `L`-uniform `(BL)` false in model classes; consumer should state `Λ≤Λ_0` with explicit `Λ_0^4`, or prove Wilson-specific tail/localization defeating the grid lower bound. Determine sharp all-four-direction constant in `[16,64]` (`OPEN` in report; single-direction sharp `L^4/n'` proved).
4. **Boundary-condition-number route (`OPEN` for Wilson, P1).** report reduces boundary-supported `O(n'^3)` to bounded ambient covariance condition number `κ`; show a uniform `κ` along Wilson blocks (or stronger decay) to bypass incidence-only counterexamples. Strict boundary-only `Θ(n'^4)` requires `κ=Θ(n')`; test whether Wilson coarse covariance has such growth (open).
5. **Opening 15 local non-Wilson separator (`OPEN`, P2).** All tested local finite-range Gaussians pass target `O(n'^{-2})` numerically; prove locality+RP ⇒ M2 in Gaussian class or find a local non-Wilson Gibbs counterexample. Use compressed-resolvent criterion `G≼(1−ε)^{-1}A^{-1}` as exact target.
6. **Housekeeping (P1 ops):** complete or retire missing report skeleton slots (`112,114,118,119,132,136,194,197,198,199,200`), and update an earlier working report; apply repairs R1-R9 before any public export; report/115 public material must not be cited as `C=1` proved.

---

## 8. Open / blockers

- **Actual 4D SU(2) Wilson:** mass gap, `R_coh≤Cn'^3`, uniform `α_D`, `(W)`, M2, `(BL)`, `(X_avg)` all `OPEN`; no breakthrough claim is made. All report opening 13/15/22 positive results are exact algebra or non-Wilson Gaussian/testbed statements.
- **External:** report survey (Clay unsolved; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only no uniqueness/gap; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpöge-Sussman cite-only/unlicensed; Goldstein-Guevara 3D abelian Higgs; Francescato 3D SU(2); Piazza-Shen 2D LSI; rStation/arhancanli/full-claim floods unrefereed) supplies no 4D weak-coupling coherence/weighted-Gram input; all credited as context only.
- **Local blockers:** report report snapshot has skeleton/draft slots listed R10; no shared edits; checks only stdlib exact arithmetic; public submission pending integrator review.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
