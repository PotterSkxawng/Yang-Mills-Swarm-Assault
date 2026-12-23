# report - R1 Red-Team: Opening 18 (Higher-chaos exact truncation)

**Slot:** report (R1 Red-Team) · **Wave:** report · **Date:** 2026-12-23

---

## 0. Verdict at a glance

1. **First-chaos truncation is never an automatic upper bound; the general quantifier is settled (`PROVED`).** In any centred Gaussian block-averaging model the Wiener chaos spaces `H_m = Sym^m(H_1)` are mutually orthogonal and invariant under every conditional expectation `Γ(P)`; hence `T_0, T_A, T_B, S, A` are block diagonal in `m`, and each constant is
   `c_all = sup_{m>=1} c_m`, while any truncated value `c_{<=D} = max_{m<=D} c_m <= c_all` is a **lower bound**. Thus "first-chaos truncation is an upper bound" is true for a model/constant **iff** `c_1 = sup_m c_m` (an equality theorem about that model), never a truncation principle. Strict exact rational counterexamples exist (details §1): product `L=4` `(beta, delta^2, eps_D, ell)` go from `(1,0,0,0)` at `m=1` to `(15/14,1/100,1/16,1/48)` at `m=2`; massive `m^2=1` `alpha, delta^2, ell` exceed their `m=1` values at `m=2` and (our M=6 brackets) at `m=5,6`; product legal-window `L=8` `||S||_3=9/4 > 1=||S||_1` (`COUNTEREXAMPLE` to first-chaos upper bounds for BL and SDPI); `eps_X` and product `alpha=1` are exact equality cases (`PROVED`).

2. **First exact rational PSD brackets at massive chaos `m=5` and `m=6` (`PROVED`, exact `Fraction`; finite-torus algebra).** We built a fresh exact reduced algorithm (`src/exact_reduced.py`) using Woodbury for `T_0^{-1}` and exact symmetric-pivot PSD tests, reducing all seven constants at `M=6, L=3, n'=4, n=2, m^2=1` to rational matrices of size `r<=28` (coarse) and `q<=42` (exterior rank). `m=1` exact rational anchors reproduce earlier working reports; `m=2,3,4,5,6` give two-sided exact rational brackets (upper: PSD of an exact rational pencil; lower: exact rational witness with negative quadratic form). Highlights at `m=5` (`N=252`) and `m=6` (`N=462`, first exact rational PSD result at massive chaos `m>=5`/`m=6`):
   - `m=5`: `alpha in (0.984431172,0.984431179]`, `beta in (1.064994391,1.064994397]`, `eps_D in (0.050752037,0.050752044]`, `delta^2 in (0.010672122,0.010672132]`, `ell in (0.014967598,0.014967620]`, `||S|| in (0.338780351,0.338780358]`, `eps_X in (0.066849798,0.066849805]`.
   - `m=6`: `alpha in (0.987541771,0.987541775]`, `beta in (1.051663982,1.051663985]`, `eps_D in (0.040400897,0.040400898]`, `delta^2 in (0.008889464,0.008889467]`, `ell in (0.011861980,0.011861982]`, `||S|| in (0.246425998,0.246426001]`, `eps_X in (0.046842105,0.046842106]`.
   All match report's double-precision M=6 rows `m<=5` to its `~1e-8` numerical accuracy; `m=6` is new. **Caveat:** this torus (`L=3 < 2n+4=8`) is outside the legal window, so these are finite-torus exact algebra certificates, **not** SDPI/Wilson estimates. `OPEN`: legal-window massive `m>=5` (still numerical only) and massive `m>=7`.
   - **Red-team algebra correction found while deriving the exact reduction:** `alpha` is not `(1/a)/(1-lambda_max(H R))` from compressing `T_0` to `V^\perp`; the generalized eigenproblem `lambda T_0 v = T_A v` couples `V` and `V^\perp`. The correct exact reduction is `lambda_max = (1/a)` times `lambda_max` of the compression of `T_0^{-1}` to `V^\perp`, i.e. `PSD((a*alpha-1)(H^{-1}-GE)-R)` (used in code; report's Schur-complement/Lanczos route was consistent). Also `beta`'s pencil is `lambda*GB*MB^{-1}*GB - S_0`, not `-MB`.

3. **Product Gaussian `m>=5` independently audited (`PROVED`, exact rational).** A fresh independent implementation (`src/product_fiber_audit.py`) of the report fiber formulas reproduces every earlier working reports/report product entry at `L=4` (`m=5..12`) and `L=8` (`m=5,6`): e.g. `L=4,m=5`: `beta=29/28`, `delta^2=559/117600`, `eps_D=1/32`, `ell=79/6144`; `L=4,m=6`: `1927/470400`, `287/24576`; `L=4,m=12`: `1315019/385351680`, `1050623/100663296`; cumulative maxima remain `D=2`: `(15/14,1/100,1/16,1/48)`. Legal-window `L=8,m=5`: `beta=883/840`, `delta^2=559/117600`, `eps_D=3/64`, `ell=5/256`; `m=6`: `353/336`, `1927/470400`, `3/64`, `7/384`; exact `||S||` all-chaos maximum `floor(8/3)+1/4=9/4` at `m=3` > first-chaos `1`. All exact rational fiber-Gram identities asserted in code.

4. **SU(2) character chaos audited and tightened (`PROVED`, exact formal series + rigorous rational Bessel bounds).** Independent code (`src/su2_character_exact.py`) verifies: `t_n(beta)=(n+1)I_{n+1}/I_1=beta^n/(2^n n!)+...`, all coefficients positive at leading order for `n=1..8`; fusion table `c_{k,n}` through `k=16` (e.g. `X^2=1+t_2`, `X^4=2+3t_2+t_4`, `X^6=5+9t_2+5t_4+t_6`, `X^12=132+297t_2+275t_4+154t_6+54t_8+11t_10+t_12`); exact identity `E_full[X^k]-E_{D<=1}[X^k]=sum_{n>=2} c_{k,n} t_n > 0` for every `k>=2, beta>0` (all `t_n>0`; `c_{k,k}=1`), in particular `Var_full-Var_{D<=1}=t_2>0`. Rigorous rational Bessel intervals with exact geometric tail certify `t_1(1)=0.4803874477<1/2`, `t_1(2)=0.8662548534>17/20`, `t_2(1)>0.1176753>0`, `t_2(2)>0.4012354>0`; the `t_1=1/2` crossing is bracketed `beta* in [140184627/134217728, 1121477017/1073741824] = [1.044456862,1.044456863]` (inside sibling `[1.044434,1.044678]`, tightened). Positivity failure at `beta=2` is an exact rational certificate: `q(X)=(2-X)^5>=0` on `[-2,2]` has Haar moments `E[q]=132`, `E[Xq]=-165`, so `E_{D<=1}[q]=132-165 t_1 < 132-165*17/20 = -33/4 < 0` (and `E[(X^2-1)q]=110` shows the `D<=2` test is inconclusive). Actual 4D SU(2) Wilson/lattice character chaos remains `OPEN`.

5. **Sibling audit (`VERIFIED` with caveats).** earlier working reports/report's product tables, massive `m=1,2` rational anchors, `m=5` numerical rows (`L=4`), exact `m=9` Wick-witness fraction `2469624.../2590578...` (`0.953310058>110/117`), SU(2) series/fusion/threshold/positivity witness, and their quantifier settlement all check out against our independent code (`checks.py`, 110 PASS). Caveats: (i) massive `L=4,m^2=1,m=4,5` rows are **outside** the legal window `L>=2n+4=8`; legal-window massive `m>=3` is only `NUMERICAL` (`L=8,m=2` from report) and legal-window massive `m>=5` is `OPEN`; (ii) report's old statement that first chaos is worst for `||S||` is already refuted by report (`L=8,m=2`: `||S||=3.3354>1.8294`); (iii) report's M=6 float log differs from our exact brackets by `~1e-8` (roundoff/eigensolver tolerance, not a mathematical contradiction); (iv) all earlier working reports "massive" computations here use the 1D Gaussian toy model, not 4D Wilson.

---

## 1. Quantifier settlement and exact counterexamples (`PROVED`)

Model: centred Gaussian on `R^M`, covariance `C`; `L^2(mu)=⊕_{m>=0} Sym^m(H_1)`. For a Gaussian conditional expectation onto a linear subspace `Γ(P)=⊕_m Sym^m(P)` commutes with the chaos projection. By report definitions `T_0=I-M^{-1}Σ_x Γ(Q'_x)`, `T_A=I-Γ(Q_par)`, `T_B=Γ(Q_par)(I-L^{-1}Σ_y Γ(Q^c_y))Γ(Q_par)`, and `S,A` are built from the same `Γ`'s; all preserve each `Sym^m(H_1)`. Hence each Rayleigh/generalized eigenvalue supremum over `L^2(mu)` equals `sup_m c_m`, and `max_{m<=D} c_m <= sup_m c_m`.

Strict exact failures of first-chaos upper bounds (all `PROVED` exact rational except noted):
- **Product Gaussian `L=4,n=2` (`M=8,a=2`)**: `m=1` gives `(beta,delta^2,eps_D,ell)=(1,0,0,0)`; `m=2` gives `(15/14,1/100,1/16,1/48)`; `m=5` gives `(29/28,559/117600,1/32,79/6144)`; `m=12` gives `(29/28,1315019/385351680,1/32,1050623/100663296)`. Exact `||S||_m=1/2+2^{-(m-1)}` (`m>=2`), `eps_X,m=||S||_m/7`, both cumulative-worst at `m=1`.
- **Product Gaussian legal window `L=8,n=2`**: exact full-space `max ||S||=9/4` (at `m=3`), first chaos `1`; exact rational gap `9/4>1`.
- **Massive `m^2=1, M=6,L=3` (our exact brackets)**: `alpha_1~0.919696 < alpha_5~0.984431 < alpha_6~0.987542`; `delta^2` rises `0.0022497 -> 0.0138545 -> 0.0141660` (peak `m=3`) then `0.0126050 -> 0.0106721 -> 0.0088895` (`m=4..6`), still `3.95x` first chaos at `m=6`; `ell` peaks `m=3` at `0.0186537` (`9.42x` first chaos) then decays to `0.0118620` (`5.99x`); `beta,eps_D,||S||,eps_X` decrease from `m=1` on this torus.
- **Massive `m^2=1, L=4,M=8` (earlier working reports, numerical)**: `alpha_5~0.98419>0.94017`; `delta^2_5~0.01658` (`5.69x`), `ell_5~0.02760` (`9.47x`); peak `m=3` (`delta^2~0.020416`, `ell~0.030341`).
- **Massive other masses (report/117, numerical)**: `beta,eps_D` peak at `m=2` for `m^2=0.01,0.1,100`; so even those fail first-chaos upper bound depending on mass.
- **Exact finite-`m` Wick witness (report, audited exact)**: single-site `:phi_0^m:` gives `alpha_m >= (1-q^m)/(a(1-(1/8)Σ_x rho_x^m))`, `q=535/752`, `rho in {1 x4, 76/517 x2, 13/517 x2}`; values `0.3157,...,0.9344` for `m<=8`, `0.953310058>110/117` at `m=9` (exact fraction verified), `0.9988966` at `m=20`, increasing to `1`.
- **SU(2) single plaquette (`PROVED`)**: every even moment increases: `E[X^2]=1+t_2`, `E[X^4]=2+3t_2+t_4`, ...; variance gap `t_2>0` for all `beta>0`; first-character truncation is strictly below full for every `k>=2`.
- **Valid equality cases (`PROVED` for product; `NUMERICAL` finite-chaos for massive)**: product `alpha_m=1` for all `m` (single-block sector equality; report); product `eps_X=sup=1/(2n+1)` attained at `m=1`; product `L=4` `||S||,eps_X` at `m=1`; product-Haar straight-path `S=delta^2=ell=0` all chaos; massive `m^2=1,M=6` `beta,eps_D,||S||,eps_X` max at `m=1` through `m=6` (not uniform in mass/aspect).

---

## 2. Exact reduced massive chaos method and rational PSD brackets (`PROVED`)

### 2.1 Exact reduction (`src/exact_reduced.py`)
For `C` rational (`C=I` product or `C=(m^2 I+L_periodic)^{-1}` massive, exact `Fraction`): `n=dim Sym^m(R^M)=C(M+m-1,m)`. We compute the exact Wick-monomial Gram `G` (`G[alpha,beta]=perm(C[alpha,beta])`, via exponential generating recurrence; no floating point). Let `V` (`n x r`, `r=C(L+m-1,m)`) be the coarse block-vector basis `∏(e_{2y}+e_{2y+1})^{b_y}`, `E_x` (`n x q_x`) the standard exterior-cube monomial bases over `x=0..M-1`, `E=[E_x]`, `q=Σq_x` (exterior sites `M-n'`, so `q_x=C(M-n'+m-1,m)`), `H=blockdiag(M^{-1}(E_x^T G E_x)^{-1})`. Then:
- `T_0 = I - E H E^T G`, `H^{-1}=blockdiag(M E_x^T G E_x)`; Woodbury gives `T_0^{-1} V = V + E H Y`, `(I-(E^T G E)H)Y=E^T G V`.
- Small rational matrices: `GB=V^T G V`, `M0=V^T G T_0 V`, `S0=V^T G T_0^{-1}V`, `Z=T_0^{-1}V`, `S2=Z^T G Z`, `M2=(T_0V)^T G T_0V`, `MB=V^T G T_B V` (coarse-cube exterior projections), `MS=V^T G S V`, `MA=V^T G A V` (fine-cube coarse projections).
- Certificates (`PSD` = exact symmetric-pivot rational PSD test; failure returns exact rational witness `z` with `z^T A z<0`):
  - `alpha`: `A(alpha)=(a*alpha-1)(H^{-1}-GE)-R`, `R=GE-GEV GB^{-1}GVE`; upper bracket `PSD(A(hi))`, lower `not PSD(A(lo))`. (Derived from `T_0^{-1}` compressed to `V^\perp`, not `T_0` compressed.)
  - `beta`: `PSD(lambda*GB*MB^{-1}*GB - S0)`.
  - `eps_D`: `PSD(M0-(1-e)*MB)`.
  - `delta^2`: `PSD(d*GB*MB^{-1}*GB - Yt)`, `Yt=S2-S0 GB^{-1}S0`, `d=a*delta^2`.
  - `ell`: `PSD(d*MB - Nt)`, `Nt=M2-M0 GB^{-1}M0`, `d=ell/a`.
  - `||S||`: `PSD(s*GB - MS)`; `eps_X`: `PSD(e*MA - MS)`.

`m=1` exact rational anchors at `L=4` (recomputed and PSD-checked at exact rational values; not PSD just below): `alpha=110/117`, `beta=880/741`, `eps_D=139/880`, `delta^2=4125/1415462`, `ell=513/176000`, `||S||=23547/13585`, `eps_X=7849/27115` (`PROVED`; `checks.py`).

### 2.2 Massive `M=6,L=3,n=2,n'=4,m^2=1` (`a=3/2`) exact rational brackets (`PROVED`)

Exact fractions are in `logs/m6_m2_m3_m4.log`, `logs/cert_m5_M6.log`, `logs/cert_m6_M6.log`, `tables/m6_massive_exact_brackets.csv`. Decimal view (mid/bracket):

| m | N | r,q | alpha | beta | eps_D | delta^2 | ell | ||S|| | eps_X |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6 | 3,12 | 0.91969621 | 1.16147760 | 0.13721062 | 0.00224975 | 0.00197996 | 1.60000001 | 0.36363637 |
| 2 | 21 | 6,18 | 0.95636703 | 1.11061294 | 0.08652029 | 0.01385450 | 0.01676595 | 1.02539477 | 0.21272997 |
| 3 | 56 | 10,24 | 0.97247297 | 1.09879050 | 0.07675384 | **0.01416597** | **0.01865369** | 0.69605572 | 0.14048101 |
| 4 | 126 | 15,30 | 0.98006176 | 1.08123412 | 0.06324888 | 0.01260500 | 0.01774918 | 0.48256872 | 0.09622562 |
| 5 | 252 | 21,36 | 0.98443118 | 1.06499439 | 0.05075204 | 0.01067213 | 0.01496762 | 0.33878036 | 0.06684981 |
| 6 | 462 | 28,42 | **0.98754177** | 1.05166398 | 0.04040090 | 0.00888947 | 0.01186198 | 0.24642600 | 0.04684211 |

Every table entry is bracketed by exact rational `lo<value<=hi` (width `<2e-7`; typically `~1e-8`), certified by exact PSD at `hi` and an exact negative rational witness at `lo`; report's double-precision M=6 rows `m=1..5` agree to `<=1.7e-8` (`NUMERICAL` cross-check). The `m=6` row is the first exact rational PSD result at massive chaos `m=6` (dim 462) in this campaign's 1D model; runtime `772 s`, `m=5` `105 s`.

---

## 3. Product Gaussian and SU(2) character audits (`PROVED`)

- `logs/product_fiber_audit.log` gives full exact `m=1..12` (`L=4`) and `m=1..6` (`L=8`) tables from our independent implementation; matches report/158/159 and report. Selected values in §0.3; exact chosen sectors verified in `checks.py`.
- `logs/su2_character_exact.log`/`.json`: t-series, fusion table, moment formulas, Bessel intervals, threshold bracket, positivity certificate as in §0.4. The `D<=1` truncated density is not a positive functional at `beta=2`; full density moments are positive because `t_n>0`.

---

## 4. Red-team findings and caveats

1. **Correct quantifier:** finite chaos truncation is a lower bound; only `c_1=sup_m c_m` yields an upper bound. Exact counterexamples enumerated in §1.
2. **Algebra trap (corrected here):** compression of `T_0^{-1}` vs inverse of compressed `T_0` for `alpha`; our exact criterion and code fix it; `beta` pencil uses `S_0`.
3. **Scope/quantifier flags:** all massive exact brackets are on `M=6,L=3` (outside legal window `L>=2n+4=8`); earlier working reports `L=4` massive `m=4,5` rows are also outside that legal window; legal-window massive `m>=5` remains `OPEN` (report only `m<=2` at `L=8`, `NUMERICAL`). No actual 4D SU(2) Wilson claim; SU(2) single-plaquette character chaos is a class-function toy.
4. **report float accuracy:** its M=6 `m=1..5` values differ from our exact brackets by up to `~1.7e-8` (e.g. `ell` m=1 `0.0019799512` vs exact `~0.001979962`); likely eigensolver/tolerance rounding. Our exact brackets supersede those printed digits for M=6.
5. **report "first chaos worst for `||S||`"** is false globally: legal-window massive `L=8,m=2` gives `||S||_2=3.3354>1.8294` (report, `NUMERICAL`); product `L=8` gives exact `||S||_3=9/4>1`.
6. **Sibling claims verified:** report m=9 Wick fraction, m=2 intervals (consistent with our independent exact code at m=1 and report anchors), SU(2) positivity witness, threshold bracket inside theirs; report/159 product tables and PSD/SOS claims consistent with our independent product fibers.
7. **OPEN:** general-`m` monotonicity/boundedness proofs for massive `delta^2, ell, alpha`; legal-window massive `m>=5`; massive `m>=7`; multi-plaquette/4D SU(2) Wilson character chaos; actual SDPI/H2 constants. Clay problem `OPEN`.

---

## 5. Files and reproducibility (all under `the working archive`, pure stdlib)

- `REPORT.md` - this report.
- `src/exact_reduced.py` - exact Fraction Gram/reduced matrices/Woodbury/PSD certificates; `src/test_exact.py` - single `(L,n,kind,m2,m)` exact bracketing driver (`python3 src/test_exact.py 3 2 massive 1 5`); `src/run_m6_low.py` - m=2,3,4 bracket log driver; `src/validate_exact.py` - m=1 L=4 exact anchor PSD checks.
- `src/product_fiber_audit.py` - independent exact product fiber tables (`logs/product_fiber_audit.log`).
- `src/su2_character_exact.py` - SU(2) formal series/fusion/Bessel intervals/positivity witness (`logs/su2_character_exact.log`, `.json`).
- `src/checks.py` - 110 exact assertions, all PASS (`logs/checks.log`): SU(2), Wick witness, product maxima, m=1 L=4 exact PSD anchors + negative witnesses, log bracket consistency.
- `logs/m6_m2_m3_m4.log`, `logs/cert_m5_M6.log`, `logs/cert_m6_M6.log` - exact fractions/PSD brackets for M=6 massive m=1..6; `tables/m6_massive_exact_brackets.csv` - table.
- Reproduce: `python3 the working archive` (~5 s); optional `python3 the working archive 3 2 massive 1 5` (~105 s) and `m=6` (~772 s, heavy).

---

## 6. Credits / external attribution

- Internal campaign sources (read-only, same campaign): report `PROJECTOR_EXACT.md`; report/111/112/113/114/115/116/117/118 reports and product-fiber/exact-projector code; report/158/159 reports/claims audited; report external survey.
- External method analogues only (no external code copied, no external claim used as a 4D input): an external public claim, periodic spin-one Haldane gap / purity bootstrap (Sept 24, 2026, `openai/math`); T. Grover, arXiv:2611.07400 (2026-11-05); rStation paper #4 total-purity recursion (AI-generated, unrefereed, no explicit licence, cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim YM package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `Yang--Mills-LLM-experiment` (no licence; cite only, no files copied); per report for full credit list (Goldstein-Guevara qed3-mass-gap Apache-2.0, bharathsrivats, ColinBundschu, etc.). No actual 4D SU(2) Wilson theorem is claimed.

## 7. Public submission

Submitted via `the release process/submit_public.py --wave report --slot report` to the private integrator inbox (see final reply/status; no `the public repository` edits).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
