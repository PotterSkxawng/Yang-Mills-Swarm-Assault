# Moonshot frameworks for 4D SU(2) Yang-Mills: state map, three concrete attacks, and an all-K moment-bootstrap no-go

**Focus:** independent alternate-framework assessment and an exact finite-dimensional obstruction to moment-only transfer-matrix bootstrapping.
**Labels:** `PROVED` = exact algebra/Vandermonde theorem and checked finite identities; `COUNTEREXAMPLE` = explicit finite constructions/refuted assertions; `PROOF SKETCH WITH GAPS` / `OPEN` for proposed attacks and actual Wilson inputs. **No actual 4D SU(2) Wilson existence, uniqueness or mass-gap step is proved or refuted; the Clay problem remains `OPEN`.**

---

## 1. State map of alternate frameworks

The sharpest exact obstructions and missing inputs currently available are:

| Framework | Sharpest exact content / obstruction | Missing input |
|---|---|---|
| Constructive QFT / Balaban-Smith RG | Wall-I chain `E`, `(B°)`/`(B_tun)`, `(CF)_SN`, `(UCA*)`, `(O4c)`, `c_2^∞=B_L`, `L10` all open; Theorem T fails under bare `(SI)` (exact finite counterexample `B_eff=3/10` vs `4/5`) and is repaired by `(SI+)`; 23 pairings/463 monomials. | Uniform weak-coupling `(O4c)`/`(SI+)` or terminal `(T)+(CL)`/seed. |
| Stochastic quantization / Langevin / gradient flow | Finite-lattice Langevin invariant measure is Wilson; free Maxwell rescaled gap `4 sin²(π/L)~4π²/L²→0`; one-link Bakry-Émery tensor `(2−6β_W)g` negative for `β_W>1/3`; gradient flow fixes flat toron moduli `(S¹)^4/S₂` and is not measure-preserving; conditional `(LP)+(FP)⇒BP`. | Uniform `(LP)`/`(FP)` or non-curvature global Poincaré; 4D renormalised flow (`SQ4D-STATE`, `LANG-P`, `LANG-BRIDGE`, `GF-LIFT` open). |
| Stochastic localization | No YM-specific theorem exists. Heat-bath LSI is `+∞` at every β; free-Maxwell covariance/susceptibility diverges in volume; 4D compact U(1) Coulomb phase kills group-blind weak-coupling criteria. | Gauge-covariant localized covariance bound uniform in time/volume/coupling + martingale-to-Poincaré lemma on loop algebra. |
| Random-cluster / loop equations / Ward | Unmarked SU(2) link Schwinger-Dyson equation is `0=0` (adjoint has no invariant vector); marked loop equations are exact moment identities. Exact positive/RP Maxwell and compact U(1) Villain models satisfy exact SD/Ward/loop identities and fail BP/H2/BL. SU(2) character gas is signed: `6j` symbols include `{1/2 1/2 1;1/2 3/2 1}=−1/3`; no positive local pairing-factorized loop gas. | Nonabelian-specific estimate beyond Ward/SD; global positive connected-support gas with domain Markov property. |
| Transfer-matrix bootstrap / moments / purity | One-box constants `c=1/8192`, `δ=e^c−1`, `1/4096=2c`; sharp rank-R purity maxima `1−e^{−2c}=0.0002441108<1/4096`; certified `N_pos(10,50,100)=(22,112,224)`; **all-K moment-matching no-go below**. Product-Gaussian coherence sharp constant still open (`1≤C_*≤2`) because the cross-`A` inner product is `1/8≠0`. | Uniform rank/multiplicity or spectral-tail control for the physical transfer matrix; product-Gaussian cross-`A` Gram bound. |
| Exact RG / TRG / tensor networks | Exact character expansion/MPO at finite V,β with explicit Bessel tail; exact D=2 tensor network for 2D Z2 gauge with area law and gap `−L log tanh β→0`; 2D SU(2) Wilson not closed under character blocking (`r_j→r_j^{b²}`, mismatch factor 2.6-3.5 at β=1,2); RP+area law+low-D TN do not imply H2/BL (exact counterexamples); Fisher-zero criterion requires uniform complex-β spectral separation; no 4D gap computation exists. | Uniform-in-β representation-tail + positivity-preserving truncation + uniform complex-β gap/continuum control. |
| Semiclassical / toron | Exact anisotropic one-loop global maximum at `d=(1/2,1/2,1/2)`; reduced constant-mode Ritz K=28/20/10 obstructs `B°` for `β≥0.102/0.105/0.21`; `V_nz` oscillation `3.374904<√3π` below every allowance; flat moduli remain. | Beyond-Ritz actual Wilson nonperturbative analysis; lifting the `(S¹)^4/S₂` moduli with a gap at `β_eff=O(1)`. |
| Dynamics / Glauber / Dobrushin | Single-link heat-bath `C_P=1`, `C_LSI=+∞`; VMF gradient spectral reduction `λ_1=min(λ_{0,1},λ_{1,0})`, `C_P(0)=1/3`; single-site Poincaré does not tensorize (two-bit pair `1/(2ε)→∞`); high-Casimir ratio `8j(j+1)/(1+2/n')→∞`; terminal Dobrushin `(D)/(D^ga)` fail at weak coupling (block-Jacobi `ρ(K)=1`; curvature/Bianchi `C^ga≥1−o(1)`); free loop-coordinate cube-chain gap scales `L^{-(d+2)}`. | Non-Dobrushin multi-scale/RG influence propagation or direct uniform cube Poincaré; nonabelian-specific input. |

---

## 2. Top three concrete attacks

**A. Rank/multiplicity-controlled transfer-matrix bootstrap + one-box purity (`PROOF SKETCH WITH GAPS`).**
Given finite-volume traces `τ_j=Tr(T^j)` of the reflection-positive physical transfer matrix `T` (simple Perron eigenvalue `1`), prove an explicit extremal bound on the gap from `τ_1..τ_K` together with either `N_ε(T):=#{i:λ_i≥1−ε}≤M_ε` or a spectral-tail bound `Σ_{i≥1}λ_i^{2K}≤δ_K`. The truncated Hausdorff/Chebyshev moment problem gives an explicit finite SDP/LP and rational dual certificates in testbeds. Feed the exact one-box/purity coefficients `b_i(n)=2 log Tr A_i^n−log Tr A_i^{2n}` and exact 2D Z2/2D SU(2) character traces into this bound. *Kill test:* the theorem below shows that without the rank/tail hypothesis no finite number of moments suffices for any K; with dimension `≤K`, Newton identities recover the full spectrum, marking the sharp boundary. If purity supplies no rank/tail control, the bootstrap step fails.

**B. Gauge-covariant stochastic localization on the loop algebra (`PROOF SKETCH WITH GAPS`).**
Tilt the finite-torus Wilson measure by a time-dependent external source coupled to block-averaged loop/adjoint observables and prove a uniform localized covariance/susceptibility bound `Cov_{μ_t}(F_t)≼C(t)` for all `t`, torus `L` and coupling along tuning. Combine with the exact single-link von Mises-Fisher spectral reduction (`λ_1(κ)=min(λ_{0,1},λ_{1,0})`, `C_P(0)=1/3`) and a martingale-to-Poincaré/LSI lemma on the gauge-invariant loop algebra. *Kill tests:* free-Maxwell susceptibility diverges as `L²` (`4 sin²(π/L)`), heat-bath LSI is infinite, and the 4D compact U(1) Coulomb phase kills any group-blind localization lemma; if pointwise Bakry-Émery curvature is needed, it is blocked for `β_W>1/3`.

**C. Positivity-preserving exact RG / channel-projector tensor network with certified complex-β strip (`PROOF SKETCH WITH GAPS`).**
Replace SVD truncation (which can violate reflection positivity) by exact character expansion plus the termwise-positive channel-projector basis `T=P_0⊗P_0+(1/3)P_1⊗P_1` (not the signed strand-pairing `6j` basis), with interval-certified Bessel tails and explicit Weyl/Rouché error propagation, to certify a finite-step contraction/zero-free strip in a finite-volume model. The smallest honest milestone is a certified finite-volume 2D SU(2) character/torus calibration and first RG step; no 4D gap run is credible without tail/positivity control. *Kill tests:* the exact 2D Z2 gauge `D=2` tensor network has area law and RP yet lattice-unit gap closes exponentially; 2D SU(2) Wilson is not closed under character blocking; signed `6j` symbols are unavoidable; the reported 4D Fisher-zero evidence (`L=4,6`, density of states) is numerical, not TRG proof.

---

## 3. Exact theorem: all-K moment-matching no-go for moment-only gap bootstrap (`PROVED`)

**Theorem.** Let `K≥2` and let `M>K+2` be an integer. There exist two diagonal positive semidefinite contractions `T_A,T_B` on `C^d` with the same dimension `d`, entrywise nonnegative entries, simple top eigenvalue `1`, and all other eigenvalues in `(0,1)`, such that
\[
\operatorname{Tr}(T_A^j)=\operatorname{Tr}(T_B^j)\quad (j=1,\dots,K),
\]
while their excited spectral maxima and lattice gaps are
\[
\lambda_{\max}^{+}(T_A)=\frac{M-1}{M},\quad
\lambda_{\max}^{+}(T_B)\le\frac{K+1}{M},\qquad
g_A=\log\frac{M}{M-1}\le\frac1{M-1},\qquad
g_B\ge\log\frac{M}{K+1}.
\]
Thus the gap ratio is unbounded as `M→∞`.

**Proof.** Let `x_i=(i+1)/M` for `i=0,…,K` and `x_{K+1}=1−1/M=(M−1)/M`; these `K+2` distinct nodes lie in `(0,1)` with `x_K=(K+1)/M<x_{K+1}`. Let `V` be the `(K+1)×(K+2)` Vandermonde matrix `V_{j,i}=x_i^j` (`0≤j≤K`). Its cofactor null vector `w_i=(-1)^i∏_{a<b,\ a,b≠i}(x_b−x_a)` satisfies `Σ_i w_i x_i^j=0` for `j=0..K` by column expansion of a determinant with a repeated column. The leading cofactor `w_{K+1}=∏_{a<b≤K}(x_b−x_a)>0`. Clearing denominators and dividing by the gcd gives nonzero integers `w_i` with `Σ_i w_i x_i^j=0` (`j=0..K`) and `w_{K+1}>0`. Put `m_i^+=max(w_i,0)`, `m_i^-=max(−w_i,0)`. The `j=0` identity gives `Σm_i^+=Σm_i^-=:D`, and `m_{K+1}^+>0=m_{K+1}^-`. Define
\[
T_A=\operatorname{diag}\big(1,\ \{x_i\text{ with multiplicity }m_i^+\}\big),\qquad
T_B=\operatorname{diag}\big(1,\ \{x_i\text{ with multiplicity }m_i^-\}\big),
\]
both of dimension `d=D+1`. They are diagonal PSD contractions with nonnegative entries and simple Perron eigenvalue `1`. For `1≤j≤K`,
\[
\operatorname{Tr}T_A^j-\operatorname{Tr}T_B^j=\sum_i w_i x_i^j=0.
\]
The top excited eigenvalue is `x_{K+1}` in the positive side and at most `x_K` in the negative side; at order `K+1` the traces differ because a nonzero degree-`(K+1)` polynomial with `K+2` roots has nonzero leading coefficient. ∎

**Exact integer certificates (Fraction arithmetic):**

| K | M | nodes | integer null weights | d | gapA | gapB | first differing moment |
|---:|---:|---|---|---:|---:|---:|---:|
| 2 | 12 | 1/12,1/6,1/4,11/12 | `[-36,80,-45,1]` | 82 | 0.087011 | 1.386294 | 3 |
| 3 | 16 | 1/16,1/8,3/16,1/4,15/16 | `[286,-924,1001,-364,1]` | 1,289 | 0.064539 | 1.386294 | 4 |
| 4 | 20 | 1/20,1/10,3/20,1/5,1/4,19/20 | `[-2380,10080,-16065,11424,-3060,1]` | 21,506 | 0.051293 | 1.386294 | 5 |
| 5 | 24 | 1/24,1/12,1/8,1/6,5/24,1/4,23/24 | `[20349,-106590,223839,-235620,124355,-26334,1]` | 368,545 | 0.042560 | 1.386294 | 6 |

K=2 gap collapse with `M` (each pair matches exactly `Tr T`, `Tr T²`): `M=12`: d=82, gaps `0.087011` vs `1.386294` (ratio 15.93); `M=24`: d=442, `0.042560` vs `2.079442` (48.86); `M=48`: d=2,026, `0.021053` vs `2.772589` (131.69); `M=96`: d=8,650, `0.010471` vs `3.465736` (330.97); `M=192`: d=35,722, `0.005222` vs `4.158883` (796.42).

**Consequence.** No lower bound on the spectral gap follows from any fixed finite number K of exact transfer-matrix power traces plus positivity/reflection positivity alone; a moment bootstrap needs an independent rank/multiplicity cap or spectral-tail hypothesis. This is an abstract positive-self-adjoint transfer-operator statement (diagonal matrices allowed) and not a counterexample to actual 4D Wilson theory.

---

## 4. Replication and errata notes

- Exact product-Gaussian cross-`A` inner product for `α=(1,1)`, `A={e}`, `A'={e,f}` with matching sign on `e` is `1/8≠0`; hence the published `A≠A'` orthogonality proof of `R_coh≤n'^3` is invalid, the product-Gaussian sharp constant remains open (`1≤C_*≤2`), and earlier non-(1,1) coherence table entries (`13/37,20/63,95/282`; `415/959,508/1533,663/2170`; `1/5,16/63,31/98`) are wrong. Exact full-Gram values are `55/111,92/189,143/282` (He2He2), `73/137,100/219,951/2170` (He3He3), `11/35,8/21,43/98` (He1He2).
- Rechecked constants: `1/8192=2^{-13}`, `1/4096=2c`, `2/137<1/64`; Bakry-Émery sign change at `β_W=1/3`; free-Maxwell gap `4 sin²(π/L)`; 2D Z2 gauge `e^{−gap}=tanh(β)^4` at `L=4`; product-Gaussian `He_2` single-edge ratio `2/3`, aligned transverse `He_1He_1` `1/11` at `n'=4` and `4/21` at `n'=6`.

**External context and credits:** Clay page "Unsolved"; KITP statements 3 (2026-11-09) and 4 (2026-11-25) (formal existence only; not an endorsement); October 2026 package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson lattice for compact simple G, explicit no unique infinite-volume limit and no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no copied material; SU(2), subsequential, one observable, no gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0) + S. Armstrong `balaban-lean` (Apache-2.0), 3D abelian Higgs/scalar QED3 only; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, unrefereed, 3D); Piazza-Shen `2610.35286`, Shen `2611.39042`, Nissim `2510.22788`, Misumi `2612.00849`, Aronow-Lopatto `2610.00512v1`, Meurice `2612.06189`, Grover `2611.07400`, an external public claim Haldane (purity protocol); Smith Zenodo 24094979 (CC-BY-4.0), One Cube `2610.00341v7` (CC-BY-4.0), v4 Preprints 202611.1282.v4 / `anaxia-research/4Y-M` (MIT), da Silva Jr Zenodo 25508176 (MIT), Maloney/George/Rémondière Zenodo (CC-BY-4.0), rStation 20 AI preprints and `arhancanli/yang-mills-mass-gap` and Yi Yu Zenodo 25530047 (no licence; cite only). All external assets are lower-dimensional, small-coupling fixed-spacing, conditional with open seeds, or background; none gives a 4D weak-coupling input.

**Reproduce:** pure Python 3 stdlib `checks.py` → `checks.log`, 34 PASS / 0 FAIL. All actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
