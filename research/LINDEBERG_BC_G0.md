# report - Opening 24: Lindeberg/cumulant boundary budget (B3 Breach-Constructive/Adversarial)

**Slot:** report (Opening 24, B3 Breach-Constructive/Adversarial) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` - general product-measure diagonalization theorem in d dimensions (block side 2, B=2^d fine sites per block).** For the product 2-state law `mu_p=⊗ nu_p` on the fine torus `(Z/2m)^d` with block-product coarse map `c_y=∏_{x∈B_y}X_x`, the three split forms `A,B,C` are simultaneously diagonal in the orthonormal product ANOVA basis `psi_S`; the eigenvalues are
   \[
   a_S=1-\lambda_S^2,\quad b_S=\lambda_S^2\rho_{T(S)},\quad c_S=\gamma_S,\qquad
   \lambda_S^2=\prod_{y}\lambda_{k_y}^2,\quad
   \lambda_k^2=\frac{(1-t^2)^k t^{2(B-k)}}{1-t^{2B}}\quad(1\le k\le B),\quad \lambda_0^2=1,
   \tag{0.1}
   \]
   with `t=2p-1`, `k_y=|S∩B_y|`, `gamma_S` the fine-cube hit fraction, `rho_T` the coarse-cube hit fraction, `T(S)={y:k_y>0}`. This extends report from the 1D 2-site block (`B=2`) to arbitrary `d`, in particular the 4D block `B=16`. Brute-force exact Fraction verification: 171 eigenvalue triples in 1D (`N=4,6`, `p=2/3,3/4`) reproduce report; the general formula is proved in §1.

2. **`PROVED` - exact 4D product-toy ratios; boundary/local budget is volume-independent while the global density-ratio budget is exponentially lossy.** In 4D (`B=16`, `p=2/3`, `t=1/3`) one has `lambda_k^2=8^k/(3^32-1)` exactly, hence `lambda_1^2=1/231627523606480≈4.3173e-15` and
   \[
   \frac{C_A^{\min}(\mu_p)}{C_A^{\min}(\mu_{1/2})}=1-\lambda_1^2=\frac{231627523606479}{231627523606480},
   \tag{0.2}
   \]
   for every `n` with `lambda_1^2≤1/(2n+1)` (verified for all `n≤10^12`; in particular all legal small-`n` testbed values), while the report global density-ratio transfer pays `kappa^3=(p/q)^{3N_f}=2^{48m^4}` on coarse side `m` (`m=2`: `2^768≈10^231.2`; `m=4`: `2^12288≈10^3699`). On the same 4D toy, at `C_A=2C_A^{\min}` the exact optimal `C_B^{\min}` is rigorously squeezed in `[0.0753,0.3038]` at `n=2` (bounds (0.4), volume-independent; lower bound rises to `0.2374` at `n=32`, upper fixed `0.3038`). In 1D `n=3` the exact `C_B^{\min}` at fixed relative `C_A` is identical at `N=12,16` (`tau=4/5`: `11/10,72/89,72/95`; `tau=3/5`: `198/115,9/10,432/665`), confirming exact volume stabilization.

3. **`COUNTEREXAMPLE` - the candidate 4D product-Gaussian cube-dilation lemma in public `research/GAUSSIAN_4D_ALLCHAOS.md` §2.1 eq. (2.1) is false.** The exact 16-block inner-corner support `S_beta={0,1}^4`, `T_B={t(B)}`, `t(B)_i=1_{B_i=0}`, i.e. `S_alpha={1,2}^4`, gives
   \[
   N'(S_\alpha)=(2n+1)^4,\qquad N^c(S_\beta)=(n+1)^4,\qquad
   \frac{16N^c}{N'}=\Big(\frac{2(n+1)}{2n+1}\Big)^4>1+\frac2n\quad(n\ge2),
   \tag{0.3}
   \]
   e.g. `n=2: 1296/625=2.0736>2` (`(1+2/n)N'/(16Nc)=0.964506<1`), `n=4: 10000/6561=1.52416>1.5`, `n=16: 1336336/1185921=1.12683>1.125`. Hence `(1+2/n)N'(S_alpha)≥16N^c(S_beta)` fails for every `n≥2`, invalidating the stated proof of `Theorem 2.1` (`C_B≤1+2/n`) of that public report. Also eq. (2.3) undercounts a single site: the exact count is `N'=(2n)^4` (e.g. `256` at `n=2`), not `(2n-1)^4` (`81`); a single site has `16Nc/N'=1`, so the claimed single-block `2/n` deficit is an undercount artifact. The sector algebra (`Theorem 1.1`, `C_A=1` Cor. 1.2) and the numerical table values are **reproduced exactly** (e.g. `n=2` sector `C_B=8260706/8059993=1.024902379`), and a Monte-Carlo value for the 16-block sector `beta=1^16` is `C_B^{sec}≈0.7747` (`n=2`), so this is a counterexample to the **lemma/proof**, not (yet) to the bound `C_B≤1+2/n` itself; the corrected candidate constant is `R_{\max}(n)=[2(n+1)/(2n+1)]^4=1+2/n+O(n^{-2})` (proof of the corrected counting inequality is `OPEN`).

4. **Cumulant matching / operator `BC` and `G0` audit.**
   - **`G0` (product-Gaussian all-chaos baseline):** the sector Schur formula of `GAUSSIAN_4D_ALLCHAOS` Thm 1.1 is `PROVED` and our exact rational replication matches its table; the tree `Lemma 2.1 → Theorem 2.1 (C_B≤1+2/n)` is broken by (0.3). Conditional on a corrected counting lemma with `R_{\max}(n)` one still gets the weaker `C_B≤R_{\max}(n)=1+2/n+O(n^{-2})`; proving the corrected lemma is `OPEN`, as is the actual bound `C_B≤1+2/n`. This is a genuine open gap in the product-Gaussian `G0` testbed, not a Wilson counterexample.
   - **`BC` (normalized boundary cumulant/source budget):** in the exact product toy, `A,B,C` diagonalize mode-by-mode, bulk blocks cancel and all extremal modes in tested regimes are local (`|S|=1`, one full block, or two singly-occupied blocks); `C_A^{\min}` and `C_B^{\min}` are independent of torus volume `m`. The normalized dyadic sum `Σ g_j^2/n_j=c_0 ln2/2=5.383420582` is finite, while the global-density-ratio cost on the 4D toy is `2^{48m^4}` and on non-product SU(2) is blocked (`ess inf r=0` at the compact cut locus, report/175). Cumulant order separation in 4D: `lambda_1^2=O(t^{30})` means a 16-site coarse block map is blind to single-site tilts until order 16, whereas the global ratio sees `O(t^2)`; this explains quantitatively why local cumulant matching helps (report) but cannot rescue global DR. Actual 4D SU(2) Wilson `(BC)`, `(G0)`, `(XS)`, `(P)`, `(BL)` remain `OPEN`.
   - **rStation/cross-check context (from report survey):** rStation #2/#10/#11 Dobrushin/LSI windows are strong-coupling, AI-generated, unrefereed, no explicit licence; they are not weak-coupling 4D `BC/G0` estimates and nothing in our results relies on them. report found no new usable external estimate closing `E/H1/H2/P`; none is used here.

5. **Scope.** Everything new above is exact finite-dimensional/toy/Gaussian-model mathematics or a counterexample inside a product-Gaussian model. No claim is made for actual 4D SU(2) Wilson H2, BC, G0, or the Clay mass gap; all remain `OPEN`.

---

## 1. Exact product-measure diagonalization in d dimensions (`PROVED`)

Let `d≥1`, coarse torus `Λ_m=(Z/m)^d`, fine torus `Λ_{2m}=(Z/2m)^d`, block `B_y=2y+{0,1}^d` (`B=2^d` sites), `c_y=∏_{x∈B_y}X_x`. Let `mu_p=⊗_{x∈Λ_{2m}}ν_p`, `ν_p(±1)=(1±t)/2`, `t=2p-1∈(-1,1)`. Fine cube side `n'=2n`, coarse cube side `n`. Forms (v7 normalizations):
\[
A(f)=\mu_p(\operatorname{Var}(f|c)),\quad
B(F)=\frac1{m^d}\sum_y \mu^c\big((F-R_yF)^2\big),\quad
C(f)=\frac1{(2m)^d}\sum_x \mu_p\big((f-P_xf)^2\big).
\]
Orthonormal product ANOVA basis: `psi_S=∏_{x∈S}psi_1(X_x)`, `psi_1=(X-t)/s`, `s=sqrt(1-t^2)`, `S≠∅`.

**Theorem 1.1 (`PROVED`).** For every nonempty `S⊂Λ_{2m}`, with `k_y=|S∩B_y|`, `T(S)={y:k_y>0}`,
`a_S=1-∏_y λ_{k_y}^2`, `b_S=(∏_y λ_{k_y}^2)ρ_{T(S)}`, `c_S=γ_S`, where `λ_k^2=(1-t^2)^k t^{2(B-k)}/(1-t^{2B})` for `1≤k≤B` (and `λ_0^2=1`), `γ_S=#{x:W_x∩S≠∅}/(2m)^d`, `ρ_T=#{y:Y_y∩T≠∅}/m^d`. All three forms are diagonal in `{psi_S}`. Consequently the split inequality `A(f)/C_A+B(Qf)/C_B≤C(f)` holds for all real `f` iff
\[
\frac{a_S}{C_A}+\frac{b_S}{C_B}\le c_S\quad\text{for every nonempty }S,
\]
so `C_A^{\min}=max_{S:a_S>0}a_S/c_S` and `C_B^{\min}(C_A)=max_{S:b_S>0}b_S/(c_S-a_S/C_A)`.

*Proof.* On one block, for `k≥1`, `g_k(c)=E[∏_{i=1}^k psi_1(X_i)|c]` has mean `0` and is a scalar multiple of `c-Ec`. Its squared `L²` norm is `Cov(∏_{i∈S_block}psi_1, c)^2/Var(c)`. By independence `Cov(∏_{i∈S_block}psi_1,c)=s^k t^{B-k}` (the remaining `B-k` sites contribute `E[X]=t`; `E[psi_1 X]=s`), and `Var(c)=1-t^{2B}`; hence `λ_k^2=s^{2k}t^{2(B-k)}/(1-t^{2B})`. Products over blocks give `||Q psi_S||^2=λ_S^2`, `a_S=1-λ_S^2`, and `Q psi_S` is proportional to the coarse product character `∏_{y∈T(S)}e_{c_y}`. For product measure, cube residual projections obey `(I-P_x)psi_S=psi_S` iff `W_x∩S≠∅` (else 0), and `(I-R_y)∏_{T}e_{c}=` itself iff `Y_y∩T≠∅`; averaging gives `c_S=γ_S`, `b_S=λ_S^2ρ_T`. ∎

**Finite exact verification.** `w37_213_checks.py` §[1] enumerates all `2^N` states in exact `Fraction` arithmetic for `(N,n,p)=(4,1,2/3),(4,2,2/3),(6,1,2/3),(6,2,2/3),(4,1,3/4)` and checks all `171` nonempty modes: all pass exactly. This is report's `Theorem 1.1` plus the general-`d` formula; the `d=4,B=16` specialization is exact algebra (tested by `λ_k^2=8^k/(3^32-1)` for `k=1..16`).

**Boundary/cumulant localization corollary (`PROVED`).** For product reference, if `g` is measurable on a coordinate set `E` and `V_z` depends on coordinates disjoint from `E`, `Cov(g,V_z)=0`; hence in the exact first variation `R_{1,1}=dot C-dot A-dot B` of H2_NONGAUSSIAN_RG, local bulk perturbations disjoint from the trial support and cube boundary layer cancel identically (report). The remaining contributions are the hit-fraction/avoidance boundary terms.

---

## 2. Exact 4D product-toy ratios and boundary localization

Set `d=4`, `B=16`, `p=2/3`, `t=1/3`, coarse side `m` (fine side `2m`), cube side `2n` (`n≥2`). By Theorem 1.1,
\[
\lambda_k^2=\frac{(1-t^2)^k t^{2(16-k)}}{1-t^{32}}
=\frac{8^k}{3^{32}-1}\quad(1\le k\le16),
\]
because `(8/9)^k (1/9)^{16-k}=8^k/3^{32}`. In particular `λ_1^2=1/231627523606480≈4.3173e-15`, `λ_16^2=8^16/(3^32-1)=2199023255552/14476720225405≈0.1519006530`. Thus `λ_16^2/λ_1^2=8^15=2^45`.

**Exact `C_A^{\min}` ratio (`PROVED`).** For `p=1/2` (`t=0`), `λ_k^2=0` (`1≤k<16`), `λ_16^2=1`; single-site modes give `a/c=1/c_1` with `c_1=(2n)^4/(2m)^4=(n/m)^4`, while any `S` uses at least one fine site so `c_S≥c_1`, and modes that are unions of full blocks have `a_S=0`; hence `C_A^{\min}(\mu_{1/2})=1/c_1=(m/n)^4`. For `t=1/3`: any `S` with `|S|≥2` has `c_S≥(1+1/(2n))c_1` (minimum hit-cube union over two distinct fine sites is `(2n+1)(2n)^3`, attained by adjacent sites) and `a_S≤1`; single site has `a_1/c_1=(1-λ_1^2)/c_1`. Therefore single site (hence (0.2)) dominates all `|S|≥2` whenever `λ_1^2≤1/(2n+1)`, which holds for every `n≤(1/(2λ_1²)-1)/2≈1.158×10^14` (checked explicitly for `n=2..10^12` in `checks.log` §[2]). The ratio is independent of the number `m^4` of blocks. By contrast the literal report density-ratio transfer from product Haar to `mu_p` has `r(x)=∏2ν_p(x_i)`, `κ=(p/q)^{N_f}=2^{16m^4}`, `κ^3=2^{48m^4}`: at `m=2`, `N_f=256`, `κ^3=2^768≈10^231.19`; at `m=4`, `2^12288≈10^3699.06`. This is an exact finite-model `COUNTEREXAMPLE` to sharpness of global DR: the true optimum changes by `1-4.3e-15`, while global DR pays `10^231` at the smallest nonzero 4D torus.

**Exact `C_B^{\min}` bounds at `C_A=2C_A^{\min}` (`PROVED`).** For every nonempty `S`, `a_S/c_S≤C_A^{\min}=C_A/2`, so `c_S-a_S/C_A≥c_S/2`. Also `b_S/c_S=λ_S^2ρ_T/γ_S≤λ_S^2` because the map sending a coarse cube anchor `y` hitting `T(S)` to the fine anchor `2y` hitting some site of `S` is injective (`γ_S≥ρ_T`). Since `λ_S^2≤λ_16^2` for every nonempty `S`,
\[
C_B^{\min}(2C_A^{\min})\le 2\lambda_{16}^2=\frac{4398046511104}{14476720225405}\approx0.303801306.
\tag{0.4a}
\]
For the local full-block mode `S=B_0`, `T={one block}`, `c_S=c_1(1+1/(2n))^4`, `b_S=λ_16^2 c_1`, `a_S=1-λ_16^2`, so at `C_A=2C_A^{\min}` its quotient gives the rigorous lower bound
\[
C_B^{\min}(2C_A^{\min})\ge
\frac{\lambda_{16}^2}{(1+\frac1{2n})^4-\frac{1-\lambda_{16}^2}{2(1-\lambda_1^2)}}:
\quad n=2:0.075296878,\ n=4:0.128974531,\ n=8:0.178626868,\ n=32:0.237370551,
\tag{0.4b}
\]
(exact values in `checks.log` §[2]); the bound is volume-independent in `m`. In the 1D toy, `w37_213_checks.py` §[4] extends report's exact frontier to `n=3`: for `tau=4/5`, `N=12,16` both give `C_B^{\min}=(11/10,72/89,72/95)` at `C_A/C_A^{\min}=(11/10,5/4,2)`; for `tau=3/5`, both give `(198/115,9/10,432/665)`. Extremal `S` are local (`k_1=1` or `k_1=2` singly occupied blocks), and `C_B^{\min}` stabilizes exactly by `N=12`, confirming boundary localization for `n=3` beyond report's `n=2`.

**Cumulant-order interpretation (`PROVED`).** `λ_1^2=O(t^{30})` (here `1/231627523606480`) is the squared norm of `E[psi_{single}|c]`; a single-site perturbation is invisible to the 16-site block product until 16th-order correlation, whereas `d log r/d(t^2)` and the global ratio respond at leading `O(t^2)`. In 1D (`B=2`) the corresponding `λ_1^2=(1-τ)/2=t^2/(1+t^2)` gave report's moderate ratio `1/(1+t^2)`; in 4D the block product suppresses the local input by `t^{2(B-1)}`, making the global-DR loss vastly larger. This is an exact 1D-vs-4D localization/order separation.

---

## 3. Counterexample to the public 4D product-Gaussian cube-dilation lemma (`COUNTEREXAMPLE`)

Public file inspected (read-only): `the public repository/research/GAUSSIAN_4D_ALLCHAOS.md`, §2.1 ("Cube-dilation lemma (4D, candidate)", eq. (2.1),(2.3)), §0 item 3, Theorem 2.1.

**Setup of the public lemma.** Coarse blocks `B∈Z^4` of `16` fine sites `B=2B0+{0,1}^4` (so relative to the coarse lattice, a fine site is `2B+t`, `t∈{0,1}^4`); active coarse blocks `S_beta`; fine support `S_alpha={2B+t:B∈S_beta, t∈T_B≠∅}`; `N'(S)=#{fine cube anchors x: x+[0,2n-1]^4 meets S}`, `N^c(S)=#{coarse cube anchors y: y+[0,n-1]^4 meets S}`. The candidate lemma (2.1):
\[
(1+2/n)\,N'(S_\alpha)\ \ge\ 16\,N^c(S_\beta)\quad\text{for all }S_\beta, S_\alpha.
\]
Its claimed consequence (2.2)/(Thm 2.1): product Gaussian all-chaos `C_B≤1+2/n` uniformly in chaos degree.

**Counterexample (`PROVED` exact).** Take `S_beta={0,1}^4` (16 blocks) and one fine site per block at the inner corner `t(B)_i=1` if `B_i=0`, `t(B)_i=0` if `B_i=1`. Then `S_alpha={1,2}^4`. The number of fine cube anchors hitting `{1,2}^4` is `(2n+1)^4` (per coordinate anchors lie in `[2-2n,2]`, `2n+1` values); the number of coarse cube anchors hitting `{0,1}^4` is `(n+1)^4` (per coordinate anchors in `[1-n,1]`, `n+1` values). Hence
\[
\frac{16N^c(S_\beta)}{N'(S_\alpha)}
=\left(\frac{2(n+1)}{2n+1}\right)^4,\qquad
\frac{(1+2/n)N'(S_\alpha)}{16N^c(S_\beta)}
=\left(1+\frac2n\right)\left(\frac{2n+1}{2(n+1)}\right)^4.
\]
For every `n≥2`, `(2+2/n)/(2+1/n)?` explicitly the ratio `[2(n+1)/(2n+1)]^4 > 1+2/n` because `[1+1/(2n+1)]^4 > 1+2/n` (leading expansion `1+2/n+1/(2n^2)+…`). Exact values in `checks.log` §[3]:

| `n` | `N'=(2n+1)^4` | `N^c=(n+1)^4` | `16N^c/N'` | `1+2/n` | `(1+2/n)N'/(16N^c)` |
|---:|---:|---:|---:|---:|---:|
| 2 | 625 | 81 | 1296/625 = 2.073600 | 2 | 0.964506 |
| 3 | 2401 | 256 | 4096/2401 = 1.705956 | 5/3 | 0.976969 |
| 4 | 6561 | 625 | 10000/6561 = 1.524158 | 3/2 | 0.984150 |
| 8 | 83521 | 6561 | 104976/83521 = 1.256882 | 5/4 | 0.994525 |
| 16 | 1185921 | 83521 | 1336336/1185921 = 1.126834 | 9/8 | 0.998373 |

Thus the candidate counting lemma (2.1) is false for every `n≥2`, and the printed `PROVED-CONDITIONAL` chain `Lemma 2.1 ⇒ Theorem 2.1 (C_B≤1+2/n)` is invalid. The numerical probe reported in the public file (minimum ratio `1.085` at `n=8`, all `>1`) missed this 16-block inner-corner extremal pattern; the true ratio there is below `1` (e.g. `0.9945` at `n=8`, `0.9645` at `n=2`).

**Second erratum: single-site count in eq. (2.3) (`PROVED` exact).** For `S_beta={B}`, `S_alpha={2B}` (single fine site), the exact number of fine cube anchors containing `2B` is `(2n)^4` (`256` at `n=2`), not `(2n-1)^4` (`81`). The public derivation only parameterizes anchors whose coarse anchor `y` contains `B`; it omits fine anchors whose coarse cube is adjacent (e.g. coarse anchor `B-n` with parity `1`, whose fine cube `[2B-2n+1,2B]` hits `2B`). With the exact count `16N^c/N'=16n^4/(2n)^4=1`, so the claimed single-block `2/n` boundary deficit used to motivate `1+2/n` is an undercount artifact. Exact single-site values are in `checks.log` §[3] (`N'=(2n)^4`, `16Nc/N'=1`).

**What survives (`PROVED`).** The exact sector reduction Theorem 1.1/eq. (0.1) of `GAUSSIAN_4D_ALLCHAOS` is not affected: for fixed block-degree sector `beta`, `C_B^{sec}=c_beta s_beta/(1+s_beta)`, `s_beta=Σ_{alpha} p_alpha/(f_alpha-1)`, `c_beta=N^c(S_beta)/n^4`, `f_alpha=N'(S_alpha)/(2n)^4`. Our exact `Fraction` enumerator reproduces the public table rows to all printed digits: `n=2` worst `C_B=8260706/8059993=1.024902379`; `n=3` `1.003899904`; `n=4` `1.005421591`. For the 16-block sector `beta=1^16` on the counterexample geometry, a fixed-seed Monte-Carlo evaluation (`20000` samples at `n=2`, `5000` at `n=3`, `checks.log` §[3]) gives `f∈[4.97,7.82]`, `s≈0.18069±0.00009`, `C_B^{sec}≈0.7747` at `n=2` and `≈0.7615` at `n=3`, far below `1+2/n`; the rare extremal support `f_min=625/256=2.441` carries probability `16^{-16}` and does not raise the harmonic average. Thus no counterexample to the actual inequality `C_B≤1+2/n` is found; only to the lemma and its proof.

**Corrected candidate (`OPEN`/`PROOF SKETCH`).** The extremal geometry suggests replacing `1+2/n` in the counting lemma by `R_{\max}(n)=[2(n+1)/(2n+1)]^4=1+2/n+O(n^{-2})`; if
\[
R_{\max}(n)\,N'(S_\alpha)\ge 16\,N^c(S_\beta)\quad\text{for all structured }(S_\beta,S_\alpha)
\tag{3.1}
\]
holds, the same Schur algebra gives `C_B^{sec}≤R_{\max}(n)` for all sectors (Theorem 2.1 with the weaker constant `R_{\max}`). We have not proved (3.1) in general: random structured tests (`n=2`, 120 patterns) reached max `16N^c/N'=1.0557` (well below `R_{\max}=2.0736`), and 1D exhaustions up to `L=4` show the analogous 1D extremum; but a general multi-block union proof is `OPEN`. The public claim `C_B≤1+2/n` should not be exported as `PROVED-CONDITIONAL` on Lemma 2.1; either replace by `C_B≤R_{\max}(n)` conditional on (3.1), or leave `C_B≤1+2/n` `OPEN`.

---

## 4. Operator `BC/G0` estimates, cumulant matching, and comparison to external work

**`G0` (all-chaos Gaussian baseline).** In the product-Gaussian model, `G0` requires uniform-in-chaos `C_A^0≤A_0`, `C_B^0≤1+K_0δ_n` with `δ_n=O((log n)^p/n^q)`, `q>0` (`H2_NONGAUSSIAN_RG` §1). The exact product-sector theorem proves `C_A=1` all chaos in every dimension (`PROVED`, Cor. 1.2 of `GAUSSIAN_4D_ALLCHAOS`; also direct from `N'(S)≥(2n)^4`). For `C_B`, our counterexample (0.3) shows the published counting reduction does not prove `C_B≤1+2/n`; the corrected candidate `R_{\max}(n)=1+2/n+O(n^{-2})` is still of the required summable `O(1/n)` shape if (3.1) is proved. Exact small-chaos sectors (`m=2,3,4`) are `O(1+1/n)` and all our sampled high-chaos cluster sectors are `<1`; no actual failure of `G0` is found. For actual 4D SU(2) Wilson (massless photon/transverse Maxwell, straight-path map), all-chaos `(G0)` and the first-chaos `L²` volume growth obstruction (`C_A^min~0.79L²`, report/320) remain `OPEN`/`COUNTEREXAMPLE` to naive clauses, not addressed by the product-Gaussian model.

**`BC` (normalized boundary source) and `BL`.** Exact product-mode diagonalization plus covariance localization (§1) proves the operator-level boundary mechanism at the toy level: for a product measure, conditional covariances with block-disjoint perturbations vanish, `C_A^min` and `C_B^min` are independent of the number of blocks, and only local modes set the frontier; the normalized dyadic sum `Σ_j g_j^2/n_j = c_0 ln2/2=5.383420582` is summable (`checks.log` §[5]; `c_tune=0.257511807`, `c_0=15.533268355`). This is consistent with report/177/178/181: raw global density-ratio budgets (even boundary-supported ones, `n^α g^2~8^j/j`) are non-summable and literal compact-SU(2) density ratios fail (`ess inf r=0`), while the normalized form defect `|R_{1,1}|/B=O(δ_n)` is the viable budget. None of this proves `(BC)` for actual 4D Wilson intermediate non-Wilson laws; `(BC),(XS),(P),(G0)` remain `OPEN` (`PROOF SKETCH WITH GAPS` in `H2_NONGAUSSIAN_RG`), and `BL_BCK` still refutes `L`-independent `(BC_K)` for actual Wilson for `0≤β_W≤1/300` and `(Loc)` for positive finite-range Gibbs. The sparse-bundle/coherent-patch warnings (report; BULK_CANCELLATION) show any boundary budget must remain normalized/degree-weighted or fixed-aspect.

**Cumulant matching.** report showed (i) a quartic-matched single-plaquette surrogate converts local `O(g_j^2)` mismatch to `O(g_j^4)` (summable locally), (ii) but over `n_j^4` plaquettes `V_j(g_j^2)^{m+1}` diverges for every fixed matching order `m`, and (iii) the global sup-norm ratio still hits the compact cut locus. Our exact 4D product result adds a sharp order statement: the coarse 16-site block-product map sees a single-site tilt only through `λ_1^2=t^{30}(1-t^2)/(1-t^{32})`, i.e. order 30 in `t` (`16`-th order correlation), whereas the global density ratio responds at order `t^2`. Thus finite-order cumulant matching is even less able to rescue global DR in 4D than in 1D; only operator-normalized boundary localization can accommodate it. This is `PROVED` in the product toy and a heuristic/structural warning for Wilson (not a Wilson theorem).

**External context (report survey, integrated).** The 2026-12-23 external survey found no new verified estimate usable for `E/H1/H2/P`; the 4D strong-coupling LSI/Dobrushin windows (rStation #2/#10/#11, AI-generated, unrefereed, no explicit licence; Shoal/an external public claim/Alpöge-Sussman are existence/formalization or lower-dimensional work) do not supply weak-coupling 4D `BC/G0` inputs. We cite rStation only as context (`https://rstation.ai/problems/yang_mills/papers/2/v1` etc., AI-generated, no licence), and recall the required credit lines: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> (issues #8,#11); an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed); rStation, arhancanli, Yi Yu, Goldstein-Guevara `qed3-mass-gap` (Apache-2.0), Armstrong `balaban-lean`/`yang-mills-informalization` (Apache-2.0), Hairer `humanise-yang-mills` (CC-BY-4.0), Francescato Hexagon (CC-BY-4.0), and other sources with URL/licence as catalogued in report. No external material is copied; no external claim is upgraded.

---

## 5. What is closed, what remains `OPEN`, and blockers

- **Newly closed/proved (toy/Gaussian-model level):**
  - General-`d` product-measure diagonalization (§1), exact finite verification; exact `d=1` frontier at `n=3` (§2).
  - Exact 4D product-toy ratio `C_A^{\min}(mu_p)/C_A^{\min}(mu_{1/2})=231627523606479/231627523606480` vs global `κ^3=2^{48m^4}`, and exact `C_B^{\min}(2C_A^{\min})∈[0.0753,0.3038]` (n=2) bounds (§2).
  - `COUNTEREXAMPLE` to `GAUSSIAN_4D_ALLCHAOS` Lemma 2.1 eq. (2.1) for all `n≥2` and erratum to eq. (2.3); exact sector replication and corrected candidate `R_{\max}(n)` (§3).
- **Open / blockers:**
  1. Prove or refute corrected counting inequality (3.1) with `R_{\max}(n)` for all structured supports; decide actual product-Gaussian `C_B≤1+2/n` (our MC sectors are far below). Until then `GAUSSIAN_4D_ALLCHAOS` Theorem 2.1 must be relabelled `OPEN`/`PROOF SKETCH WITH GAPS`, not `PROVED-CONDITIONAL` on Lemma 2.1.
  2. Actual 4D SU(2) Wilson `(BC)`, `(G0)`, `(XS)`, `(P)`, `(BL)` at weak coupling and along the dyadic tuning; all 1D/4D product and Gaussian theorems here are non-Wilson testbeds.
  3. Exact global `C_B^{\min}` in the 4D product toy for `p≠1/2` is only bounded (lower local mode, upper `2λ_16^2`), not computed over all `S`; single-site `C_A` extremality proved for `n≤1.58×10^14` only (for larger `n` or `t` near 1 the full-block/cluster extremal family can change; boundary-local behavior is expected but not classified).
  4. No Wilson counterexample or lower bound for `(BC)`/`(G0)` is produced; no top-tier/a candidate result or Clay claim.

---

## 6. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `w37_213_checks.py` - pure-stdlib exact/Numerical checks for §[1]-[5].
- `checks.log` - recorded output of `python3 w37_213_checks.py` (exit 0).
- `fast_checks.py`, `fast_out.txt`, `mc_out.txt`, `explore_counts.py`, `explore_4d.py`, `explore_clusters.py`, `run_mc.py` - exploration logs/scripts retained for traceability (not required for reproduction).

```sh
cd [redacted]/yang-mills/the working archive
python3 w37_213_checks.py > checks.log
```

**Labels summary.** Theorem 1.1, formula (0.1), (0.2), (0.4a/b), 171-triple brute-force, sector exact values, counterexample (0.3), single-site count erratum, and n=3 1D frontier are `PROVED` exact. Corrected counting inequality (3.1) and corrected `C_B≤R_{\max}` theorem are `OPEN`/`PROOF SKETCH WITH GAPS`; actual product-Gaussian `C_B≤1+2/n` is `OPEN`; Monte-Carlo 16-block sector values and random tests are `NUMERICAL`; the false Lemma 2.1 / eq. (2.3) of the public report are `COUNTEREXAMPLE`/erratum; all actual 4D SU(2) Wilson targets are `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
