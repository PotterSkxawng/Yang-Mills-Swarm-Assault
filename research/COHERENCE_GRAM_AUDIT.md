# report - C10 P4: Exact cross-A Gram formula, refutation of A-seam orthogonality, and certified product-Gaussian coherence audit

**Labels:** `PROVED` (exact finite algebra/formula and exact computations checked here), `PROOF SKETCH WITH GAPS` (product-Gaussian global `C=1` proof after the A-orthogonality gap), `COUNTEREXAMPLE` (to the claimed A-seam orthogonality step; non-Wilson model only), `OPEN` (global product-Gaussian sharp constant proof and actual 4D SU(2) Wilson `R_coh≤C n'^3`). **No actual-Wilson theorem or Clay claim is made.**

## 1. Exact Gram formula (`PROVED`)

In the 4D product-Gaussian straight-path testbed, for a coarse Hermite multi-index `α=(m_e)_{e∈S}` put `M=∏_{e∈S} m_e!`, `w_e=λ_e²=2^{-m_e}∈(0,1/2]`, and `c_A=∏_{e∈A} w_e` (with `c_∅=1`). For a cube `x` with cut set `A_x=C(x)∩S` and cut signs `σ_x∈{±1}^{A_x}`, write `W_x=w_x(He_α)`. Then for every pair of cube anchors `x,y`:

\[
\langle W_x,W_y\rangle = M\Big(c_{A_x\cup A_y}\,\mathbf 1\{\sigma_x=\sigma_y\text{ on }A_x\cap A_y\}-c_{A_x}c_{A_y}\Big).
\tag{1}
\]

Equivalently, with exact cube-incidence counts `N(A,σ)=#{x:A_x=A, σ_x=σ}`,

\[
R_{\rm coh}(\mathrm{He}_\alpha)=
\frac{\sum_{A,\sigma;A',\sigma'}N(A,\sigma)N(A',\sigma')\big(c_{A\cup A'}\mathbf 1_{\rm agree}-c_Ac_{A'}\big)}
{\sum_{A,\sigma}N(A,\sigma)c_A(1-c_A)}.
\tag{2}
\]

**Derivation.** Let `p_e=λ_e²He_{m_e}(c_e)`, `v_e^{σ}=λ_e He_{m_e}(u_{e,σ})-p_e`, `u_{e,σ}=(c_e+σd_e)/√2`. Then `He_m(c)=p_e/λ_e²` and `W_{A,σ}=Σ_{∅≠T⊆A}(⊗_{e∈T}v_e^{σ_e})⊗(⊗_{e∉T}He_{m_e}(c_e))`. Orthogonality `p_e⊥v_e^{σ}`, `⟨v_e^+,v_e^-⟩=−λ_e^4 m_e!`, `‖v_e^σ‖²=(λ_e²−λ_e^4)m_e!` gives (1) by multiplying the four term-pairs over edges (`⟨He_m(u_σ),He_m(c)⟩=λ_e m_e!`, `⟨He_m(u_+),He_m(u_-)⟩=0` for `m≥1`). Formula (2) is exact in `Q(√2)`/rationals and reduces evaluation to incidence counts.

**Consequences.**
- Diagonal (`x=y`) recovers `|W_x|²=M c_A(1-c_A)`.
- Distinct `α` are orthogonal, so bounding all `He_α` bounds all mean-zero `g` (sum over chaos sectors).
- The valid elementary monomial-support bound `R_coh(g)≤2n'^3` (report Theorem 2.1) survives, so globally `1≤C_*≤2`.

## 2. `A`-seam orthogonality is false (`COUNTEREXAMPLE`)

report §1.2 and report §2.4 claim `A≠A' ⇒⟨W_{A,σ},W_{A',σ'}⟩=0`; report/360/368/432/417 accepted the resulting `C=1` proof as `PROVED`. Formula (1) directly refutes this: for `α=(1,1)` and `A={e}⊂A'={e,f}`, `c_{e}=1/2`, `c_{ef}=1/4`:
\[
\langle W_{e,\sigma},W_{ef,\sigma,\tau}\rangle= M(1/4-1/8)=\pm1/8\ne0
\]
(`+1/8` if the shared `e`-sign agrees, `−1/8` if it differs). The mistake is per-edge cancellation: the four global product terms do not factor as a product of per-edge sums. Thus `C=1` is **not proved** by the sign-Gram argument; the product-Gaussian global sharp constant remains `OPEN` in `[1,2]` (report/363 flag confirmed; our formula supplies the missing general non-orthogonal kernel). This is a non-Wilson toy/model-class correction only.

## 3. Certified exact computation (`checks.py` → `checks.log`: 54 PASS / 0 FAIL)

Pure stdlib, deterministic cell-decomposition incidence enumeration plus exact `Fraction` evaluation of (2), cross-checked against the independent b-expansion evaluator. `checks.log` records:
- Single-edge counts `(|I|,|c^-|,|c^+|)=((n'-1)n'^3,n'^3,n'^3)` and exact law `R_coh(He_m)/n'^3=(2^m-2)/(2^m-1)` for `n'=4,6`, `m=1..5` (`m=2→2/3`, `m=3→6/7`, ...).
- Cross-A inner products `±1/8`; aligned transverse pair `n'=4,6`: `R/n'^3=1/11,4/21` (exact `2(1-2/n')²/(3+10/n')→2/3`, refuting report `C=2`/`→2`); collinear adjacent pair `R/n'^3=1` for `n'=4,6` and multiplicities `m_1,m_2∈{1,2,3}`.
- Perpendicular same-base pair and four-direction star at `n'=4`: values strictly below 1 (`star4` `m=1→1044495/1049536=0.9951969`, `m=2→201294079/201342912=0.9997575`, `m=3→30064513023/30065033152=0.9999827`), approaching 1 from below.
- Exhaustive pair scan at `n'=4` over all relative coarse displacements `d∈[-2,2]^4`, parallel/perpendicular directions, and `m_1,m_2∈{1,2,3}` (`18` maximizers): maximum `R/n'^3=1` attained **only** on collinear adjacent pairs; no value `>1`.
- Seam/common-mode arithmetic: actual fixed-cube row sum `64n'^3-216n'^2+248n'-97` = `47,1535,7439,20831`; dense RP Gaussian `R_coh=3N(N-V)/(3N-V)` (`N=16,V=1→720/47`).

**Audit verdict:** every exact product-Gaussian case tested is consistent with `C_*=1`, but no global proof exists after removing the false A-orthogonality step; no counterexample to `R_coh≤n'^3` was found. Required next lemma: prove (2) `≤n'^3` for all supports/multiplicities, or exhibit a finite support exceeding it.

## 4. Weighted `(W)`, seams, common modes, and M2 transport cost

- **Consumer transfer (`PROVED-CONDITIONAL`):** uniform `R_coh≤C n'^3` plus fibre margin `α_D=‖D_block^{-1}‖≤a_0` gives `κ≤α_D C/n'` (with `n'=2n_{j-1}`, `K_2=α_D C/2`). Neither `R_coh≤Cn'^3` nor the weighted `(W)`/M2 target can drop `α_D`; `(W)` is equivalent to M2 only through the sharp fibre-factor constants (report/134/135; symbol drift `C_wc=n'^2Λ` flagged).
- **Common-mode obstruction (`PROVED` model-class):** the dense reflection-positive Gaussian gives `R_coh=3N(N-V)/(3N-V)∼(45/47)L^4=Θ(n'^4)` at fixed aspect, hence `R_coh/n'^3→∞`. This is the sharp transport obstruction: no universal `n'^3` bound follows from reflection positivity, translation covariance, bounded covariance, or seam incidence alone; a Wilson proof needs common-mode elimination/seam-Gram decay `(SO)/(CM)` plus uniform fibre margin.
- **Seam constants:** fixed-cube row sum `W_actual=64n'^3-216n'^2+248n'-97` and per-offset `R_w=(n'-1)^4-(n'-2)^4` remain valid; report raw union (`2145` at `n'=4`) is not the row sum.
- **Sharp transport cost to M2:** `R_coh` alone gives only `κ≤α_D C/n'` (leading to dyadic summability only under the full conditional consumer chain); obtaining `κ≤K/n'^2` requires the weighted `n'^6 A_0`/direct M2 or harmonic-compression criterion, not scalar coherence. Actual 4D SU(2) Wilson `R_coh`, `α_D`, `(W)`, M2 remain `OPEN`.

## 5. Credits and status

Internal inputs: report/115/116/117, report/358/360/363/376/417/432, report/134/135/193/196; report/135/155/157/161. External context unchanged (no 4D weak-coupling input): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim YM package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpöge-Sussman (cite only, no licence); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D, unrefereed); Piazza-Shen arXiv:2610.35286 (2D). No unlicensed material copied. Public submission via `submit_public.py --wave report --slot report` (integrator owns review/commit/push; `the public repository` untouched).

**Exact labels:** exact Gram formula (1)-(2), counterexample `⟨W_{e},W_{ef}⟩=±1/8`, single-edge law, collinear pair `=1`, aligned pair formula, exhaustive `n'=4` pair scan, seam/RP arithmetic = `PROVED`/exact computation (`COUNTEREXAMPLE` to A-orthogonality in the product-Gaussian model); product-Gaussian global `C=1` proof = `PROOF SKETCH WITH GAPS` (now without the invalid orthogonality argument; `1≤C_*≤2`, exact computations consistent with 1); actual 4D SU(2) Wilson coherence/weighted/M2 = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
