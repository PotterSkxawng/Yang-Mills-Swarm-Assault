# FVC_VERIFY - independent verification of FVC_THEOREM.md and ZERO_FLUX_TRACE.md

**Labels here:** **VERIFIED**, **MISMATCH**, **ERROR**.
**Artifacts:** `fvc_verify.py` (151 checks), `fvc_verify.log` (`python3 fvc_verify.py > fvc_verify.log`, ~14 s, 149 pass / 2 intentional FAILs = the two mismatches below).

---

## 0. Verdict at a glance

| Area | Label | Finding |
|---|---|---|
| Exact identities, purity sandwich, twist/Fourier identities, neutral/flux split | **VERIFIED** | Re-derived; 150 random positive block tests: Walsh error ≤1.8e-16, defect identity ≤3.3e-16, zero sandwich/g violations. |
| `C_opt`, `eta_*`, `x_nec`, `s_m`, `r_all/r_single`, simplex slack, gap0/twist constants | **VERIFIED** | All printed digits reproduced (`C_opt=2054.5000405515`, etc.; see §1). |
| FVC single-time sufficiency/necessity and `S1_5 => E` / `=> FVC` | **VERIFIED** | Algebra and arithmetic confirmed; strictness counterexample `L` modes confirmed. Sharpness is in the abstract positive-spectrum class (see §2). |
| FVC flux gaps `log(7/t_i)` = 8.944419 … / old `8.943506` “valid” / general `(M-1)` | **ERROR** | Reversed inequality: factor 7 not implied by `E`. Explicit spectrum with `E` and `l0 Delta_flux=7.627544 < 8.944419`. Correct generic is `log(1/t_i)=6.998509`; 3-orbit conditional `8.097121`; exact 7-fold rank-one `8.944811` (also not 8.944419). Details §3. |
| FVC `l0 Delta_flux >= ...` and finite-volume string-tension claim | **ERROR** | All factor-7 occurrences (§0.3, Thm 2.1(c), Thm 2.4(3), §3.1, §6, App. A) invalid; `Delta_flux = sigma_l l0` identification also unsupported/overstated. |
| FVC dyadic `j>=12` arithmetic (`C_*=1708/25`, `qmax=3416/3425`) | **VERIFIED** | `qmax^4096=2.0866e-5`, boundary `j=12`; Step-5 anisotropic `b_i^S` are quoted Smith inputs, not re-proved here. |
| FVC 2D Z2 / 2D SU(2) thresholds and tables | **VERIFIED** except one root | All roots/tables match to printed precision except 2D SU(2) `x_gap0`: printed `2.1035485673`/`2.10354856261` vs true `2.1035535941` (**MISMATCH**, §4). |
| FVC 0+1D SU(2), strong-coupling checks, counterexamples | **VERIFIED** | All table rows and counterexample numbers reproduced. |
| FVC 2+1D Z2 transfer matrices 2×2/2×3 | **VERIFIED** | Independently rebuilt by brute-force gauge-orbit transfer matrix and cycle basis; power traces agree ≤6.5e-15; all table rows match. §5. |
| ZERO_FLUX all-twist identities, constants table, factor-7 correction | **VERIFIED** | Remark 1.3a correction is right; generic `6.998509`, 3-orbit `8.097121` (printed `8.097120` minor rounding, §7), exact 7-fold `8.944811`. |
| ZERO_FLUX Theorem 2.3, Lemma 2.1, Smith illustration, Counterexamples B/C | **VERIFIED** | `M=1572`, `A*=4.8118246e-4`, `Theta_max=0.8801713`, `M*=1591.1501`, C values all reproduced. Minor wording overstatement “every step saturates” (§7). |
| ZERO_FLUX solvable Z2 gauge / Counterexample A | **VERIFIED** | Exact formula vs enumeration; `L=2,b=3,M=3`: `b=0.692926`; `L=4,b=1,M=5`: `b=0.008583`. |
| ZERO_FLUX `L=4,b=1,M=5` “satisfies E-analogue” | **MISMATCH** | Only single-bracket `b<=2/137` holds; full 2D defect `D=2f(e^-x)+f(e^-2x)=0.0172027>2/137` (`x=5.4468<x_D=5.611303`). §6. |
| ZERO_FLUX Ising table / Z2^3 product / strong-coupling ratios | **VERIFIED** | Enumeration vs transfer ≤1.2e-15; all 6 rows, product numbers, ratio `6.97e8` match. |

---

## 1. Constants, thresholds, multiplicities (all **VERIFIED** unless marked)

- `D_*=2/137=0.0145985401459854`; exact `30/2055 = 2/137`; `D_*/30=1/2055`.
- `eta_*=e^{1/2055}-1=0.0004867364226148`; `C_opt=1/eta_*=2054.5000405515`; `log C_opt=7.62778780806`; `2055/C_opt=1.0002433189`, `log(2055/C_opt)=0.0002433189`.
- `x_nec=f^{-1}(2/2055)=0.000486854994155`; slack `1.1857154e-7` = `0.02436%`; `r_single=0.999027000749`; `r_all=0.999444000428`; `q(r_all)=eta_*`.
- `t_i=(0.000913242517156, 0.00182815764194, 0.00366303648935, 0.00735320719636)`; `t_i^up` matches; `r_min=(0.998175181468, 0.996350356839, 0.992700664753, 0.985400935553)`; `log(1/t_i)=(6.99850908596, 6.30444657228, 5.60946283363, 4.91261870769)`.
- `s_3=0.3854000181`, `s_4=0.6208059424`, `s_5=0.7879123951` (`s_5^32=eta_*`), `s_6=0.8876442954`; E_ROUTES `30*s^{2^m}=(0.010537,0.008463,0.010572)<2/137`.
- Simplex slack: exact vertex max `5.3668e-5` at weight-1 torus, rigorous bound `D_*^2/[4(1-D_*/2)^2]=5.4066e-5`, ratio `0.3676%`.
- `g(z,q)=2log[(1+z)(1+q)]-log[1+z^2+(1+z)^2q^2]` envelope holds (150/150 random tests); `f<=b<=2log(1+theta)`, `b>=log(1+theta)`, `theta(2t)<=theta(t)^2` verified.
- Theorem 2.6 counterexamples: neutral threshold `8f(t_0)=D_*`; degenerate flux `D=15log8=31.1916`; product-neutral `b` and `D_tot` for `N=1,10,100,1000` reproduced (`10.40,35.97,69.23,103.63`).

## 2. iff statements / sharpness scope (**VERIFIED**, with scope note)

- `D_N=sum_i w_i b_i` with `b_i=2log(1+theta_i(l0))-log(1+theta_i(2l0))` and `E iff D_N<=2/137 ∀N>=K` is exact given the quoted Smith telescoping/transfer identities; no algebra error found.
- Theorem 2.1(b) sufficiency/necessity holds. The upper boundary is sharp against **arbitrary positive transfer spectra** (many tiny eigenvalues make `theta(2l0)->0`). It is not proved sharp against the narrower class of actual lattice Wilson transfer matrices; “no single-time condition can do better” should be read with that abstract-class scope.
- Corollary 2.3 `C_opt` is sharp for the scalar full-gap+thermal data class (many modes at the gap saturate `2log(1+X)`), with the same abstract-realizability caveat.
- `S1_5` proof, `m_*=7.627787808/l0`, `Theta=s_5=eta_*^{1/32}`, and the `L`-mode counterexample (`FVC ⇏ S1_5`) are correct. Theorem 2.5 dyadic arithmetic is correct; anisotropic Step-5 constants `b_i^S` are external Smith inputs (quoted, not independently re-proved).
- Minor wording: §0.6 “78.8% of the allowed single-time excitation budget” conflates the trace value `s_5=0.788` with a fraction of the box-time budget; not used in any proof.

## 3. ERROR - remaining factor-7 flux-gap confusion in FVC_THEOREM

**Location:** `FVC_THEOREM.md` §0.3, Theorem 2.1(c) eq. (2.4) and its proof, Theorem 2.4(3), §3.1 text/table, §6 summary, Appendix A.
**Faulty step (Thm 2.1(c) proof):** “each sector has `a_{i,e}=sum_j lambda_{e,j}^n >= lambda_{e,max}^n`, hence `(M-1) max_{e≠0} lambda_{e,max}^n <= sum_{e≠0} a_{i,e}`.” This inequality is false: the sum bounds the **minimum** (or at least the largest single sector), not `(M-1)` times the **maximum**. For `Delta_flux=min_e Delta_e`, every sector satisfies `lambda_{e,max}^n <= e^{-l0 Delta_flux}`, so `sum_e lambda_{e,max}^n <= 7 e^{-l0 Delta_flux}`; only the sector(s) attaining the minimum give a lower bound.

**Explicit counterexample to the claimed theorem:** take four identical tori, vacuum `1` plus one rank-one flux eigenvalue `q=0.000486854994155` in a single sector, no neutral excitations. Then `D=15 f(q)=2/137` exactly (E holds at equality), while `l0 Delta_flux=log(1/q)=7.627544232 < log(7/t_0)=8.944419235`. Thus E does **not** imply `8.944419`.

**Valid corrections:** generic sharp bound `l0 Delta_flux >= log(m_f/t_i)`, where `m_f` is the total degeneracy of the **lowest** flux level (not the number of sectors). For `m_f=1`: `log(1/t_i)=(6.998509086, 6.304446572, 5.609462834, 4.912618708)`. Conditional on the minimum being a single 3-orbit (`m_f>=3`): `log(3/t_i)=(8.097121375,7.403058861,6.708075122,6.011230996)`. Conditional on exact sevenfold rank-one degeneracy at `i=0`: solve `2log(1+7x)-log(1+7x^2)=1/548` gives `x=0.000130412102`, `Delta=8.944811110` (so even conditionally `8.944419` is not sharp). The old report `8.943506` uses the same invalid direction and is also not valid generically; `FVC_THEOREM` line 276 (“8.943506 remains valid”) contradicts `E_WILSON_LOOPS_ROUND2` §2.1 and `ZERO_FLUX_TRACE` Remark 1.3a - **ERROR**. The same replacement `7 -> M-1 -> m_f` is required for general compact simple `G`; `q*=(M-1)delta/[M-(M-1)delta]` in (2.7) is fine (that is a sufficient twist implication, not the gap bound).

**String-tension overstatement:** §3.1 “finite-volume string tension satisfies `sigma_l l0^2=Delta_flux l0 >= 8.944419+log(d/7)`” fails both because the base bound is invalid generically and because `Delta_flux = sigma_W l0` is not proved (FVC §6 itself calls it CONJECTURE; `E_WILSON_LOOPS_ROUND2` §4). Label **ERROR** as written; only the conditional flux-gap statement (with degeneracy) is defensible.

## 4. 2D checks and the `x_gap0` MISMATCH

- 2D Z2: `D(x)=4log(1+e^-x)-log(1+e^-4x)=2f(e^-x)+f(e^-2x)` exact; `x_D=5.61130272161`, `x_suff=5.61313252201` (relative width `0.0326%`); table rows, `D(0)=3log2`, `r`, `theta` all match.
- 2D SU(2): `Z(x)=sum_{m>=0}e^{-x m(m+2)/3}`, `D2=4logZ(x)-logZ(4x)`, `x_D=5.61138948229`, `x_r=x_Q=5.60946251497` (exact equality since `r=(1-q)/(1+q)`), `x_nec^single=5.61138916400`, `x_suff^single=5.61321870296`, `at x_D` values, table rows all match; twist window nonempty.
- **MISMATCH (minor, 10-digit root):** FVC §4.2.2/Appendix states `zero-flux trace f(theta0)<=1/137 iff x>=x_gap0=2.1035485673` (Appendix `2.10354856261`). With `theta0=Z_even-1=sum_{even m>=2}e^{-x m(m+2)/3}`, the true root is **`x_gap0=2.10355359413`**. The printed values solve only the leading `m=2` approximation `e^{-8x/3}=t_2` (`0.375 log(1/t_2)=2.10354856261`), omitting the `m=4` term `e^{-8x}=4.87e-8`; at `x=2.1035485673`, `f(theta0)=0.00729936756 > 1/137=0.00729927007` (excess `9.75e-8`). The headline rounded value `x>=2.10355` remains true at 5 d.p. (2.1035536 rounds to 2.10355), but the stated ⇔ and 10-digit value are not exact. Text and Appendix also disagree by `4.7e-9`.
- Product-neutral counterexample values and 2D Z2/SU2 large-x values verified.

## 5. 3D Z2 transfer matrices (**VERIFIED** independently)

Rebuilt both representations from scratch:
1. **Gauge-orbit brute force:** orbit basis of spatial link configurations mod gauge (`dim 32` for 2×2, `128` for 2×3); temporal links summed exactly as an Ising slab `sum_V exp(beta sum_e s_e V_h V_t)`; spatial plaquette half-weights; transfer kernel summed over gauge group. Its eigenvalues equal the cycle-basis eigenvalues times a global constant `2^{E+P}` (`4096` for 2×2, `262144` for 2×3); power traces `k=1..4` agree to relative error `<=6.5e-15` at all tested `beta∈{0.2,0.6,0.8,1.5}` (2×3 tested at 0.2,0.6,1.5).
2. **Cycle basis:** blocks by homology `(hx,hy)` (8 or 32 each), nonnegative spectra (min eigenvalue >0), gaps/traces recomputed for `n=2,4`.
All 2×3 `n=4` rows (`beta=0.2,0.6,0.8,1.5`) and all quoted 2×2 `n=2,4` values match to stated precision (e.g. `beta=0.6`: `theta=.19407, b_full=.32790, b_zero=.001549, n Delta0=7.2447`; `beta=1.5`: `b_full=1.38539, b_zero=1.30e-9`). Minor text typo: FVC §4.3 writes limit `log4=1.385` (value is `1.386294`; line 35 has correct `1.386`).

## 6. ZERO_FLUX_TRACE - certificate, solvable models, one MISMATCH

- **VERIFIED:** all-twist identities (1.1)-(1.13), Parseval/variance/defect (random block tests), Corollary 1.3 table and `q_i=t_i`, factor-two sharpening vs `D>=8logQ` (`e^{1/548}-1=0.001826484 ≈ 2q*`), Remark 1.3a correction.
- **VERIFIED:** Lemma 2.1 (`A*` convex bound; 2000 random spectra max excess `<=0`), Theorem 2.3 algebra, Smith illustration (`S=5,t*=2.5,gamma=3,Theta=0.87`: `M=1572`, `A*=4.8118246e-4`, `D=0.0144320<2/137`, `Theta_max=0.8801713`, `D(0.8801)=0.0145978`), Counterexamples B/C all numbers (`B1600 D=0.014679717`, `M*=1591.1501`, `Theta_half=0.884935`; C `N=1e5: D=0.335729`, `N=1e7: D=22.62`). The 1.156% figure is relative `(Theta_max-0.87)/Theta_max`; relative D-margin is 1.14% (definition note only).
- **VERIFIED:** solvable 2D Z2 gauge formula vs direct enumeration at `(3,2),(3,3)`, and at `(2,3),beta=3` (rel. err ≤3e-16); Counterexample A `L=2,beta=3,M=3`: `x=0.029745, r=0.014871, b=0.692926`; `L=4,beta=1,M=5`: `x=5.4468, b=0.008583`.
- **MISMATCH (overstatement):** ZERO_FLUX §3.1 says `L=4,beta=1,M=5` (`x=5.4468`) “satisfies the E-analogue”. It satisfies only the **single-bracket** inequality `b<=2/137`; the 2D defect used by FVC §4.2.1 is `D(x)=2f(e^-x)+f(e^-2x)`, which at `x=5.4468` is `0.01720275 > 2/137` (the 2D Z2 threshold is `x_D=5.611303`). Likewise “condition (2.7) reduces exactly to `2log(1+e^-x)<=2/137`” holds only for a one-bracket/per-torus test, not the weighted four-torus (or 2D two-torus) sum. Counterexample A itself is unaffected.
- **VERIFIED:** Ising enumeration values `(4705.3544, 2325.6940, 2325.6940, 1538.4947)`, transfer/enum agreement `~1e-15`, all six `(K,L,n,m)` rows (gamma0, Theta, actual theta, A*, ratio, b0), strictly positive spectra; product Z2^3 numbers (`4.03887584e17`, `2.85624535e17`, `1.182630e17`, `b_full=2.271428, b0=0.258304, F=2.013124`, identity rel err `6e-16`).
- **VERIFIED:** 0+1D SU(2) heat-kernel table (all rows; `f` row omitted at kappa=0.2 in source but `f(2.641)=0.508` satisfies sandwich); 2D Z2/SU2 large-x values; strong-coupling ratio `e^{20}/2 / 0.348 = 6.97e8`.
- **Minor overstatement:** §0.3/line 50 “every step saturates on an explicit extremal spectrum” is only asymptotic: `b_i0=2log(1+A*)-log(1+A*(2k))` and flux `Q(2n)>=1` make (0.4) strict at finite `u^k`; Prop. 2.6 correctly states asymptotic sharpness. Minor rounding: Remark 1.3a prints `8.097120` for `log(3/q0)=8.097121375` (should be `8.097121`). Literature windows (`beta_W<=0.348`, SZZ `<1/12`, SU(3) `<3/16`) and RP/chessboard no-go are quoted assessments, not numerically re-proved.

## 7. Bottom line

FVC_THEOREM’s exact identities, single-time envelope, `C_opt`, `s_m`, dyadic arithmetic, 2D/3D checks and counterexamples are sound, **except** the factor-7 flux-gap theorem/numbers and the attached string-tension/old-value claims are **ERROR** and must be replaced throughout by `log(m_f/t_i)` (generic `6.998509…`, 3-orbit `8.097121…`, conditional exact 7-fold `8.944811…`). Minor **MISMATCH**: FVC’s 10-digit 2D SU(2) `x_gap0` (`2.10354856` vs exact `2.10355359`). ZERO_FLUX_TRACE correctly identifies the factor-7 error and all its certificate/counterexample/Ising/gauge numbers verify, with one **MISMATCH** in calling `L=4,beta=1,M=5` an E-analogue pass; its “every step saturates” wording should be read asymptotically.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
