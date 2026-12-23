# report - R2 Referee/Replication: Opening 7 (Zero-free strip, Herglotz source bounds, transport effectivity)

**Slot:** report · **Role:** R2 Referee/Replication · **Opening 7** · **Wave:** report
**Date:** 2026-12-23
**Reports/objects refereed (read-only):** report Opening-9 platoon `the working archive` (B1), an earlier working report (B2), an earlier working report (B3), an earlier working report (E1), an earlier working report (E2), an earlier working report (R1), an earlier working report (R2 verdict card), an earlier working report (synthesis); research notes `research/ZEROS.md`, `research/E_ANALYTIC.md`, `research/ZERO_FREE_GAP_LEMMA.md`, `research/BL_BOUND.md`; external survey `the working archive`; external comparators rStation papers #2/#10/#11 (unverified, AI-generated, `CLAIMED`).
**Method:** independent re-implementation from scratch in pure Python 3 stdlib (no report code imported or executed; no read of shared data files by `checks.py`); direct statement-fidelity/quantifier audit; targeted numerical exploration of the real log-MGF extremal problem.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. `PROVED` below means exact algebra/finite computation reproduced here or a fully explicit short proof in this report; it never means an actual 4D SU(2) Wilson weak-coupling/crossover/mass-gap step. Clay problem remains `OPEN`.

---

## 0. Verdict card at a glance

| # | Claim under audit (source) | Independent replication here | Verdict / label |
|---:|---|---|---|
| 1 | Positivity gives full zero-free strip `|Im β|<π/(2P_Λ)` and sharp disc `|β|<π/(2P_Λ)`; ratio `π/log2=4.532360` over old disc; sharp in symmetric positive-measure class via `cosh(Pβ)` (report §1.1-1.2; `ZEROS` Lem. 1.1) | Derived from `Re Z(x+iy)=e^{-xP}∫e^{xE}cos(yE)dU>0` for `|y|<π/(2P)`; verified zeros of `cosh(Pβ)` at `±iπ/(2P)` and of `2+coshβ` at `arccosh 2+iπ`; reproduced all width/ratio arithmetic (`δ*/δ_strip=352 n⁴/π²`, `δ*/0.09=6.4841`, `/0.0026=224.45`, `/0.00539=108.27`); one-plaquette SU(2) `J1` zero `3.8317059702i>π/2` | **CONFIRMED `PROVED`** (elementary; sharp in abstract positive-measure class, not for Wilson); 2D pinch `ZEROS` Thm 2.1 not re-run (`QUOTE`) |
| 2 | Sharp Herglotz/Carathéodory source-covariance constants: `|∂^α F(0)|≤2M α!/r^α` all `|α|≥1`; mixed `2M/(r_z r_w)`, diagonal `4M/r_z²`; extremals `(1+zw)/(1-zw)`, `(1+z)/(1-z)` (report §2) | Re-derived the torus Fourier-coefficient proof (`\hat u(α)=½H_α r^α`, `\hat u(α)≤Re H(0)`); verified quadrature mean/Fourier identity on `H=(1+az+bw)/(1-az-bw)`; checked 200 random positive-real polynomials `max|H_α|/2≤1`; verified mixed extremal `|G_{zw}(0)|=2M`, diagonal `|G_{zz}(0)|=4M`, general `2Mα!`; verified `h_pos''` changes sign at `x=1/√3` and `h_±''(0)=-4M<0`; log-cosh bound test `4M/r²≥1` | **CONFIRMED `PROVED` (sharp)**. **Erratum/status:** report §2.3 and report row 17 list the mixed `2M` upper bound as `OPEN`/not re-checked; it is already a direct instance (`α=(1,1)`) of report Thm 2.2, hence `PROVED` |
| 3 | Real log-MGF extremal: `Var·r²/M≤4` valid (Carathéodory), `4` not attained by log-MGFs (`h_pos` not convex/entire; `h_±` negative curvature); symmetric two-point boundary `2.682087739965…=(π²/4)/log cosh(π/2)`; sharp real-MGF constant `OPEN` in `[2.682088,4]` (report §2.2) | Reproduced exact symmetric two-point boundary and tested centered 2-point (limit `2` as `r→0`; at `r₀` `1.916…<2`), symmetric 3-point exact boundary values `2.661606` (`p0=.1`), `2.623428` (`p0=.25`), `2.580036` (`p0=.4`), and Newton-verified symmetric 4-point samples (`<2.682`). **Erratum/qualification:** report table "max" values `1.99462,1.98727,1.97736` for asymmetric two-point are grid artifacts (supremum over `r∈(0,r₀)` includes `2` at `r→0` for centered laws); symmetric-3pt printed `2.65347/2.61580/2.57291` are slightly below exact `r=r₀` values. No change to `[2.682088,4]`; exact real-MGF supremum `OPEN` | **CONFIRMED `PROVED` boundary / `NUMERICAL` families / `OPEN` constant** (with minor table erratum). Note: corrected crucial detail - `2.682088` is a candidate lower bound, not a proof of optimality |
| 4 | β-dependent zero-free transfer toy `T(β)`, `r(β)=e^{-a e^{-β}}`, `Z_N=1+e^{-aNe^{-β}}`: exact zeros `Im β=±π/2`, `Re β=log(aN/((2m+1)π))`; maximal strip `|Imβ|<π/2`; `X_N(β_N=log N)=log(1+e^{-a})>1/8192` iff `a<a*=9.010852311503…`; real `T` symmetric positive, eigenvalues `1,r∈(0,1)` (report §3) | Verified zero formula at `N=3,12,50`, `m=0,1` (residual `<1e-11`); recomputed `a*`; `a=1` gives `X=0.313261687518=2566.24/8192`; verified trace/det/eigenvalues and positivity for real β; verified strip is maximal (zeros on both lines) | **CONFIRMED `PROVED` toy / `COUNTEREXAMPLE` to zero-free-only route to `B°`** (abstract finite-dimensional, not Wilson) |
| 5 | Wide-strip + real-PF-gap toy `T_c(β)=[[1,a],[a,1]]`, `a=e^{cβ}/3`, `c=2`: real gap `ρ∈[0.46157,0.5]`, zero-free strip half-width `π/4=1.3459δ*>δ*`, exact zeros on `Im β=π/4` at `t=tan((2k+1)π/(2N))`, `x=½log(3t)`, `X_12(0)=log(1+2^{-12})=1.9998/8192>1/8192` (report §3.4) | Recomputed real `ρ≤1/2`; for `N=20,40,80,160,320,640` found zero counts `0,0,1,2,3,6` in `x∈[0,0.05]` and max relative residual `<1e-12`; recomputed `X_12(0)` ratio `1.9998/8192` | **CONFIRMED `COUNTEREXAMPLE`/toy** (closes real-PF-gap + strip `>δ*` short cut; not Wilson) |
| 6 | Conformal transport lemma and threshold `δ*=πc_G/2=11/(6π)=0.583568124670`; exact `ρ`-optimisation `min_ρ ρ/(1-ρ)(ω/ρ)^m=m(m/(m-1))^{m-1}ω^m` if `m(1-ω)≥1`, else `ω/(1-ω)`; prefactor `8s|P_{2S}|` sharp to first order via Herglotz extremal pair; closure iff `δ>δ*` (E_ANALYTIC Lem. 3.1/Cor. 3.2; report §3.1-3.3) | Verified half-strip map `|Φ|=1` on boundary and `1-Φ=2S₀/(S+S₀)` (`≤1e-12`); verified exact `ρ`-optimisation numerically for `m∈{2,3,5,10,50}`, `ω∈{.1,.5,.9}` and bound against `ρ=(1+ω)/2`; recomputed `D'(0)=8sP_{2S}` for `h_S=4sP_S v/(1+v)`, `h_{2S}=-4sP_{2S}v/(1-v)` and `Re h≤M`; verified tuning logs change sign as `δ` crosses `δ*` | **CONFIRMED `PROVED` algebra + `PROVED-CONDITIONAL` on strip `δ>δ*`**; actual Wilson strip `>δ*` `OPEN` |
| 7 | Transport effectivity: `N_closure≈7.1349e8` (`δ=1`) to `2.5519e9` (`δ=0.7`) at `h=e^20, L=13`; finite-`N` bound vacuous at `N=5,10,20,40`; `E` allows `K=K(h)` so no logical error (report Q2) | Reproduced log-form bound with stable logs; recomputed `N_closure` for `δ=0.7,1.0`, `m∈{n,4n}`, `ρ`-mid vs `ρ`-opt: `δ=0.7: 2551871710.42` (mid,m=n) to `2551871705.55` (opt,m=4n); `δ=1: 713488156.86` to `713488154.91`, i.e. `O(1)` shifts at `~10^8-10^9`; matches leading-order `πh/[2δ logL(1−δ*/δ)]` (`2.551872e9`, `7.134881e8`) and report values; verified exact `ρ`-opt improves `log B` exponentially in `m(1−ω)` | **CONFIRMED `PROVED` algebra / `NUMERICAL` values**; effectivity caveat stands (non-vacuous only at `N~10^8-10^10`) |
| 8 | `(B_tun)` quantifier repair: fixed-`r` toy `T=diag(1,r)` does not refute `(B_tun)` for fixed `r<1`; corrected `T_N=diag(1,e^{-c/N})`, `Z̃_N≡1`, `D≡0`, `X_N(T0)=log(1+e^{-cT0/N})≥log(1+e^{-1})>1/8192` for `3≤T0≤Nt0` with `c=1/t0` (report §2.3 F3) | Audited algebra directly: for fixed `r<1`, `T0=N` gives `X_N=log(1+r^N)→0≤1/8192` for large `N`; corrected family with `c=1/t0` indeed violates `(B_tun)` for every `t0>0` since `cT0/N≤1` ⇒ `X≥log(1+e^{-1})`; `D≡0` all `N` (abstract PSTS) | **CONFIRMED `PROVED` quantifier repair / `COUNTEREXAMPLE` (abstract PSTS)**; not actual Wilson |
| 9 | Gaussian source-analyticity obstruction: `Z(h)=exp(½h^TCh)` entire zero-free yet RP/product leakage; limits `δ_RP V²/(2N)→15/45632`, `δ_prod V²/N→15/4336`, i.e. `‖ΣD_y‖/N→15/45632, 15/4336`; `ε_X→15/1472 (RP), 15/271 (product)`; `BL_BOUND` (3.2) displayed d-block typo gives `3/19` vs defining law `1/5` at `(N,V)=(4,1)` (report §2.3; `ZEROS` §5.1) | Recomputed exact Fraction asymptotics at `m=10⁴` and algebraically (`δ_RP V²/(2N)=0.000328189→0.000328717`, `δ_prod V²/N=0.00345421→0.00345941`); verified `δ_prod=(N-V)/(V(N-V)+N(N-1))=1/5` at `(4,1)`; `3/19` from wrong displayed d-block is `QUOTE` from report/082 (not re-derived as full covariance); ε_X values carried as quoted check from report | **CONFIRMED model-level `COUNTEREXAMPLE` / `PROVED` algebra**; actual Wilson `(BL)` `OPEN` |
| 10 | External comparator rStation #2: corner inequality `|H(Y;V)|≤Σ‖σ_i‖²`, `σ=(Y1+Y2,Y2+Y3,Y3+Y4,Y4+VY1V^{-1})`; vertex summation gives `|Hess Σ_p ReTr U_p|≤4d` vs `8(d-1)`; thresholds `β<1/(8d)` (SU(N)), 4D SU(2) `β_W<1/8`; equality sample at `V=-I` | Tested corner inequality on 360 random samples `N=1,2,3` (worst `|H|/RHS<1`, all pass); verified exact equality `H=RHS` at `V=-I`, diagonal `r=(1,0,1,0)` (`ratio=1`); verified vertex inequality `Σ_diff-dir ‖b_e-b_{e'}‖²≤2dΣ_e‖b_e‖²` on 200 random `d=4` vertex tuples; verified arithmetic `4d=16<24=8(d-1)`, `β=1/32 ⇒ β_W=4β=1/8` | **Finite inequalities CONFIRMED (`PROVED` finite matrix/combinatorics); full theorem/measure consequences remain `CLAIMED` (rStation AI-generated, unrefereed, fixed-spacing only)** |
| 11 | External comparator rStation #11: `K_inv=N/2+N/(2d-1)-4dN|β|`; `K_inv>0` iff `|β|<(2d+1)/(8d(2d-1))`; 4D SU(2) `β<9/224`, `β_W<9/56≈0.161`; #10 Dobrushin `β<1/9` | Verified arithmetic `N/2+N/(2d-1)=9/7`, zero at `β=(9/7)/32=9/224`, `β_W=4β<9/56`; combinatorial forced-Hessian lower-bound ingredient is not re-proved; #10 quoted only | **Arithmetic `PROVED`; full curvature/LSI/Dobrushin theorems `CLAIMED` only, not proof inputs** |
| 12 | Actual 4D SU(2) Wilson zero-free strip `>δ*`, uniform source polydisc for `(BL)`, `B°`/`(B_tun)`, `E`, `(H2)`, mass gap | No new input; all remaining `OPEN`; known rigorous strip `π/(192 n⁴)` is `570×` (n=2) to `3.74×10¹³×` (n=1012) below `δ*`; 2D pinch and toys block generic shortcuts | **`OPEN`**; Clay remains `OPEN`; no breakthrough claim is made |

**Overall verdict:** The report Opening-9 package relevant to report Opening 7 is **independently reproduced and internally coherent**. Its exact algebra (zero-free strip/disc, Herglotz constants/extremals, exact `ρ`-optimisation, dual Gaussian asymptotics), its explicit toy counterexamples (β-dependent zero-free family, wide-strip real-gap family, corrected abstract PSTS), and its transport-effectivity arithmetic all replicate. Two small statement/label corrections are issued (mixed `2M` already `PROVED` in report; MGF-extremal table grid artifacts and exact boundary values). No actual-Wilson weak-coupling/crossover/mass-gap step is proved or refuted; no a candidate result.

---

## 1. What was independently recomputed (detail)

All code is `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, no shared-file reads), sections A-H. Also exploratory `mgf_explore.py`, `mgf_search_fast.py`, `mgf_lp2.py` are kept for audit but not relied on for any claim (the coarse LP is ill-conditioned near `x→1`; see §2).

### 1.1 Zero-free strip/disc and width arithmetic (`checks.py` A)
- For `β=x+iy`, `Re Z(x+iy)=e^{-xP}∫e^{xE(U)}\cos(yE(U))\,dU>0` if `|y|<π/(2P)`, since `|E|≤P` gives `|yE|<π/2` and `cos>0`. Hence open strip `|Im β|<π/(2P)` is zero-free for every real `x`; the disc `|β|<π/(2P)` follows. Improved old disc `log2/(2P)` by factor `π/log2=4.532360`.
- Sharpness in positive-measure class: `½(δ_P+δ_{-P})` gives `Z=cosh(Pβ)` with zeros at `±iπ(2k+1)/(2P)`; boundary-first zero `±iπ/(2P)`. Verified `|cosh(Pβ)|<1e-12` at boundary for `P=1,3,7.5`. Off-imaginary example `2+coshβ` vanishes at `arccosh 2+iπ` (`residual<1e-11`). For one SU(2) plaquette, `Z=2I_1(β)/β` has nearest zero at `j_{1,1}i=3.831705970208i>π/2`, so sharpness is in the support-only measure class, not Wilson.
- Width table (exact arithmetic): `δ_strip=π/(192n⁴)`, old disc `log2/(192n⁴)`, `δ*=11/(6π)=0.583568124670`, `δ*/δ_strip=352 n⁴/π²` exactly. Values: n=2: strip `1.022654e-3`, ratio `570.65`; n=4: `6.391587e-5`, `9130.4`; n=16: `2.496714e-7`, `2.337e6`; n=1012: `1.560007e-14`, `3.741e13`; `δ*/0.09=6.4841`, `δ*/0.0026=224.45`, `δ*/0.00539=108.27`.

### 1.2 Herglotz/Carathéodory constants and extremals (`checks.py` B)
- Multi-index lemma: for `H` holomorphic on `D^d`, `Re H≥0`, Herglotz coefficients satisfy `|H_α|≤2 Re H(0)` for `|α|≥1`. Proof (reproduced from report Lemma 2.1): for `r<1`, `u_r(t)=Re H(r e^{it})≥0` has torus mean `Re H(0)` and Fourier coefficient `\hat u_r(α)=½H_α r^α`, so `|½H_α r^α|≤Re H(0)`, let `r↑1`. Applying to `H=M-(F-F(0))` scaled by `r_j` gives `|∂^α F(0)|≤2Mα!/r^α` for all `|α|≥1`. Thus mixed `|F_{zw}(0)|≤2M/(r_zr_w)` is the `α=(1,1)` case - already `PROVED` in report Theorem 2.2, contrary to the stale `OPEN` label in report §2.3.
- Sharpness: `H(z,w)=(1+zw)/(1-zw)` has `Re H=(1-|zw|²)/|1-zw|²>0` on `D²` and `G=1-H` gives `G_{zw}(0)=-2M` (mixed `2M`); `H(z)=(1+z)/(1-z)` gives `G_{zz}(0)=-4M` (diagonal `4M`); `H=(1+z^a w^b)/(1-z^a w^b)` gives `|∂^{a,b}G(0)|=2a!b!M` (general sharp). All exact coefficients verified; quadrature at radius 0.9 on 64×64 grid reproduced mean `Re H=1` and `\hat u(1,1)=½H_{11}r²`. Random positive-real polynomials (6 monomials, 200 draws) had `max|H_α|/2≤1`.
- Note these constants are the classical one-variable/torus Carathéodory/Schwarz bounds (Carathéodory 1911; attribution recommended by report); no literature-novelty claim is made.
- Real log-MGF obstacle: `F=log E e^{hX}` has `F''(0)=Var≥0`, convex on `R`, entire `Z=e^F`. The `+4M` extremal `h_pos=2v²/(1+v²)` has `h_pos''(x)=4(1-3x²)/(1+x²)^3` changing sign at `x=1/√3` (verified) and poles at `±i`; `h_±` have `F''(0)=-4M<0`. So Carathéodory `4M` is sharp only in abstract zero-free holomorphic class.
- Log-cosh source check: `F=log cosh h`, `Var=1`, for `r=0.5,1.0,1.4`, `M=F(r)=log cosh r` equals max on circle; `4M/r²=1.922,1.735,1.563≥1` (matches report §2.4).

### 1.3 MGF extremals (`checks.py` C)
- Exact symmetric two-point `X=±1/2`: `Z=cosh(h/2)`, zeros at `h=±iπ(2k+1)`, `r_zero=π`, `Var=1/4`, `M=sup_{|h|≤π}Re log cosh(h/2)=log cosh(π/2)=0.919955400230`, ratio `(π²/4)/log cosh(π/2)=2.682087739965…`.
- For any centered law, `F(r)=Var·r²/2+O(r³)`, so `Var·r²/max(F(r),F(-r))→2` as `r→0⁺`. This trivial limit explains why report table values `1.99462` (t=0.3), `1.98727` (t=0.1), `1.97736` (t=0.01) - below 2 - were grid artifacts (their grid missed small `r`; at `r=r_zero` we find `1.916` for centered `p=0.7` etc.). For symmetric 3-point `{0,±1}` weights `p0,(1-p0)/2`: `r_zero=π-arccos(p0/(1-p0))`, exact boundary ratios: `p0=.1: 2.661606`, `.25: 2.623428`, `.4: 2.580036` (printed values `2.65347/2.61580/2.57291` are slightly lower, consistent with grid stopping just inside `r_zero`). All `<2.682088`.
- Centered asymmetric two-point (`p` on `q`, `q` on `-p`): `r_zero=√(log²(q/p)+π²)`, ratio at `r_zero` `1.916` (`p=.7`), `0.998` (`p=.9`), `0.250` (`p=.99`); supremum over `r` is `2` at `r→0`.
- Random symmetric 4-point laws (12 draws, nearest zero by Newton from a complex grid): best ratio `2.538<2.682`. Thus symmetric two-point remains the best tested value; the exact real-log-MGF supremum stays `OPEN` in `[2.682088,4]`. Exploratory convex-positive-real LP was ill-conditioned near `x→1` (a coarse solution violated convexity at `x=1−1e-9`), so no numerical upper bound beyond `4` is claimed.

### 1.4 β-dependent zero-free transfer toy (`checks.py` D)
`a>0`, `r(β)=e^{-a e^{-β}}`, `T=½[[1+r,1-r],[1-r,1+r]]`, eigenvalues `1,r`, `Z_N=1+e^{-aNe^{-β}}`. Zeros exactly at `Im β=±π/2` and `Re β=log(aN/((2m+1)π))`, `m≥0` (verified at `a=1, N=3,12,50, m=0,1`, residual `<1e-11`). So `Z_N` is entire, zero-free in maximal strip `|Im β|<π/2`, and for real β `T` is symmetric positive with `0<r<1`. Along `β_N=log N`, `X_N=log(1+e^{-a})`, exceeding `1/8192` iff `a<a*=log(1/(e^{1/8192}-1))=9.010852311503…`; at `a=1`, `X=0.313261687518=2566.24/8192`. This is a toy counterexample to any implication “(β-dependent PF/nonnegative transfer) + maximal zero-free strip + compact-strip spectral gap ⇒ B°”; it is not Wilson.

### 1.5 Wide-strip real-PF-gap toy (`checks.py` E)
`c=2`, `a(β)=e^{2β}/3`, `T=[[1,a],[a,1]]`. On real `x∈[0,0.05]`: `a∈[1/3,0.36839]`, `ρ=(1-a)/(1+a)∈[0.46157,0.5]` (real gap `≥log2`). On `Im β=π/4`, `a=it`, eigenvalues `1±it` equal modulus and zeros solve `t=tan((2k+1)π/(2N))`, `x=½log(3t)`. Verified zero counts in `x∈[0,0.05]`: `N=20:0`, `40:0`, `80:1`, `160:2`, `320:3`, `640:6` with relative residuals `<1e-12`. `X_12(0)=log(1+2^{-12})=2.441108e-4=1.9998/8192>1/8192`. Hence even a zero-free strip of width `π/4>δ*` plus a real PF gap does not yield `B°`; quantitative complex-β spectral input is required.

### 1.6 Transport conformal map, exact ρ-optimisation, threshold (`checks.py` F)
`H_{s,δ}={Reβ>−s, |Imβ|<δ}`, `S=sinh(π(β+s)/(2δ))`, `S₀=sinh(πs/(2δ))`, `Φ=(S−S₀)/(S+S₀)` maps to `D`, `Φ(0)=0`, `1−Φ=2S₀/(S+S₀)`. Verified boundary `|Φ|=1` and identity to `<1e-12` for three `(s,δ)` pairs. `c_G=11/(3π²)=0.3715110067`, `δ*=πc_G/2=11/(6π)=0.583568124670` (match `<1e-15`). Exact `ρ`-minimization of `ρ/(1−ρ)(ω/ρ)^m`: interior `ρ*=1−1/m` when `m(1−ω)≥1`, value `m(m/(m−1))^{m−1}ω^m`; boundary `ω/(1−ω)`. Verified to `<1e-9` and `≤` midpoint bound for test pairs. The triangle prefactor `8s|P_{2S}|` is sharp to first order by the Herglotz extremal pair `h_S=4sP_S v/(1+v)`, `h_{2S}=-4sP_{2S}v/(1-v)`, giving `D(v)=16h_S-h_{2S}=8sP_{2S}v/(1-v²)`, `D'(0)=8sP_{2S}`; `Re h≤M` verified. Closure is iff `δ>δ*` asymptotically; exact `ρ`-opt changes exponential rate but not `δ*`.

### 1.7 N_closure effectivity (`checks.py` F)
Stable-log evaluation of `log B(N,δ)` with `β_N=h+c_G N logL`, `L=13`, `h=e^20=4.85165×10^8`, `S=1`, `n=L^N`, `|P_{2S}|=96n⁴`, `s=δ`. At `N=100` with the report table convention (`h=0`, `m=4n`) our independent evaluation reproduces all six `logB_mid` table values to relative `<1e-6`; the exact `ρ*`-formula gives `logB_opt` equal to the printed report `logB_opt` plus `1.0` in the interior regime (erratum E10):

| δ | `logB_mid (N=100, h=0, m=4n)` | exact `logB_opt` | report printed `logB_opt` |
|---:|---:|---:|---:|
| 0.09 | `2693.396` | `2692.703` | `2692.703` (boundary `ω/(1−ω)`) |
| 0.40 | `1405.957` | `1405.264` | `1405.264` (boundary) |
| 0.58 | `1289.406` | `1289.380` | `1288.380` (low by 1.0) |
| `δ*=0.583568` | `1284.797` | `1283.312` | `1282.312` (low by 1.0) |
| 0.60 | `−3019.390` | `−7311.04` | `−7312.04` (low by 1.0) |
| 0.65 | `−9.2832×10¹¹` | `−1.8566×10¹²` | `−1.8566×10¹²` (low by 1.0) |
| `π/4=0.7854` | `−1.6172×10²⁹` | `−3.2344×10²⁹` | `−3.2344×10²⁹` (low by 1.0) |

At `h=e^20, L=13` (report convention) our `N_closure` values are:
`δ=0.7`: `2551871710.42` (mid,m=n), `2551871708.80` (opt,m=n), `2551871707.17` (mid,m=4n), `2551871705.55` (opt,m=4n); leading-order `2.551872e9`.
`δ=1.0`: `713488156.86` (mid,m=n), `713488156.21` (opt,m=n), `713488155.56` (mid,m=4n), `713488154.91` (opt,m=4n); leading-order `7.134881e8`.
Thus exact `ρ`-opt and `m=4n` shift `N_closure` by only `~1-5` (O(1)) at `7×10^8`; at `N=5,10,20,40` the bound has `log10 B≈3.3×10^8-6.6×10^8` (vacuous). Effectivity is dominated by `h` and `1/(1−δ*/δ)`; no constant-level improvement to `δ*` or `N_closure` rescues the route at `h=e^20`. (At `δ=0.6`, leading-order gives `N_closure≈1.8×10^10`.)

### 1.8 Gaussian source covariance asymptotics (`checks.py` G)
At `N=(2m+4)^4`, `V=m^4`: `δ_RP=(N−V)/((3N−2V)(2N−V))`, `δ_prod=(N−V)/(V(N−V)+N(N−1))`; `δ_RP V²/(2N)→15/45632`, `δ_prod V²/N→15/4336` (recomputed at `m=10⁴`: `0.000328189→0.000328717`, `0.00345421→0.00345941`). `(4,1)` exact `δ_prod=1/5`; the displayed wrong d-block typo yields `3/19` (quoted from report/082; confirms typo). `ε_X` limits `15/1472`, `15/271` carried from report exact checks (not independently re-derived here). Both Gaussian models have entire zero-free source MGF yet `Θ((n')⁴)` leakage ⇒ source analyticity alone cannot prove `(BL)`.

### 1.9 rStation external comparator finite tests (`checks.py` H)
- rStation #2 (AI-generated, `u/claude_ospina_2`, 01 Dec 2026, unrefereed, no explicit licence; cite URL only): Theorem 4.1 corner inequality: for `V∈U(N)`, `Y_i∈u(N)`, `σ₁=Y₁+Y₂`, `σ₂=Y₂+Y₃`, `σ₃=Y₃+Y₄`, `σ₄=Y₄+VY₁V^{-1}`, `|ReTr[(ΣY_i²+2Σ_{i<j}Y_iY_j)V]|≤‖σ₁‖²+‖σ₂‖²+‖σ₃‖²+‖σ₄‖²`. Random tests `N=1,2,3` (120 each) all satisfy (worst ratio `<1`); exact equality at `V=-I`, diagonal `r=(1,0,1,0)` has `H=RHS` (ratio 1). Vertex regrouping inequality `Σ_{e<e', diff dir}‖b_e−b_{e'}‖²≤2dΣ_e‖b_e‖²` verified on 200 random `d=4` tuples, giving the claimed combinatorial bound `|Hess Σ_p ReTr U_p|≤4d` vs SZZ `8(d−1)` (`16` vs `24` in 4D). Threshold `β<1/(8d)=1/32` in SZZ normalization `exp(NβΣReTr)`; with `β_W=4β` for 4D SU(2) (since `β_W(1−½ReTr)=β_W−(β_W/2)ReTr` vs `2β ReTr`) gives `β_W<1/8=0.125`. Full theorems (LSI, uniqueness, clustering, transfer gap, purity certificates) are `CLAIMED`, not audited.
- rStation #11 (05 Dec 2026, same author/status): `K_inv=N/2+N/(2d−1)−4dN|β|`; for `N=2,d=4`, `9/7−32|β|>0 ⇔ |β|<9/224`; with `β_W=4β`, `β_W<9/56=0.160714…`. Arithmetic confirmed; forced-Hessian and curvature proofs not re-proved; `CLAIMED` comparator only.
- rStation #10: Dobrushin β<1/9 quoted from report/survey, not tested here.
- Comparison: all rStation windows are fixed-spacing strong-coupling, far from crossover `β_W~2.2`; internal conditional strong-coupling conditional windows `0.3637/0.539` are ahead; rStation gives no `E/H1/H2/P` or continuum input. Use only as testable comparators, not proof inputs.

---

## 2. Errata, label corrections, and quantifier notes

| ID | Item | Finding | Suggested patch / status |
|---|---|---|---|
| E1 | Mixed Herglotz constant `2M/(r_zr_w)` status | report §2.3 (and item 3 summary) calls the `2M` upper bound `OPEN`/"not proved"; report row 17 says "not re-checked". report Lemma 2.1 + Theorem 2.2 already proves `|∂^αF(0)|≤2Mα!/r^α` for every `|α|≥1`; `α=(1,1)` gives mixed `2M/(r_zr_w)` (`PROVED`, sharp; verified here by Fourier proof and extremal). | Change report §2.3 to `PROVED` (already contained in report); report row 17 can cite Thm 2.2. Diagonal `4M/r²` remains sharp. |
| E2 | MGF extremal table "max `Var·r²/M`" in report §2.2 | Printed asymmetric two-point values `1.99462,1.98727,1.97736` are grid artifacts: for centered laws the supremum over `r∈(0,r_zero)` includes `2` at `r→0` (Taylor); values `1.99462` etc. are `<2` because grid missed small `r`. Printed symmetric-3pt `2.65347/2.61580/2.57291` are slightly below exact `r=r_zero` boundary values `2.661606/2.623428/2.580036` (grid stopped just inside `r_zero`). | Replace "max" by "max on grid excluding r<..." or report exact boundary values; label `NUMERICAL`. Conclusion `[2.682088,4]` and symmetric two-point candidate `2.682088` unchanged; `2.682088` is best tested, not proved optimal. |
| E3 | Mixed/diagonal source covariance display in `ZEROS` §5.3 | `ZEROS` prints `|∂²F|≤4M/(r_jr_k)` for all pairs; report sharpens mixed to `2M/(r_jr_k)` and leaves diagonal `4M/r_j²`. Verified both sharp. report synthesis already records the refinement. | Patch `ZEROS` §5.3 display to mixed `2M/(r_jr_k)`, diagonal `4M/r_j²`; note report §2.3 status. |
| E4 | report §3.3 sharpness of `8s|P_{2S}|` | Verified the claimed extremal pair and first derivative `D'(0)=8sP_{2S}`; `Re h≤M` on `D` holds (needs full complex disk, not only real interval). | No change; label `PROVED` algebra. |
| E5 | report §3.2 exact `ρ`-optimisation table/status | Formula and feasibility condition verified; `log B_opt` improves exponentially in `m(1−ω)` but `δ*` unchanged. | No change; label `PROVED` algebra/`NUMERICAL` table. |
| E6 | report Q2 `N_closure` scope | Replicated; `N_closure~7.13e8` (`δ=1`) to `2.55e9` (`δ=0.7`) at `h=e^20,L=13`; `E` allows `K=K(h)`, so no logical error, but zero finite-`N` content at feasible small `N`. Exact `ρ`-opt and `m=4n` shift `N_closure` only `O(1)`. | Keep `NUMERICAL`/`PROVED` algebra caveat; do not quote `N_closure` as a usable bound without `h` dependence. |
| E7 | `BL_BOUND` (3.2) displayed d-block | Exact `(N,V)=(4,1)` check confirms `δ_prod=1/5` from defining law vs `3/19` from displayed `I+(1/N)J`; formula (5.1) in `ZEROS` uses correct defining law. | Patch display only; boxed results unchanged. |
| E8 | Attribution/novelty | Herglotz constants are classical Carathéodory/Schwarz; zero-free strip positivity is elementary Lee-Yang-type support argument. | Cite Carathéodory 1911 and classical references (report recommendation); no novelty overclaim. |
| E9 | rStation comparator labels | #2/#10/#11 are AI-generated, unrefereed, no explicit licence; only finite corner/vertex/arithmetic sub-claims were independently tested (`PROVED` finite); all measure/LSI/uniqueness/gap consequences remain `CLAIMED`. | Keep `CLAIMED`/comparator, never proof inputs; cite URLs and identify AI authorship per survey. |
| E10 | report §3.2/tables `logB_opt` values | In the interior regime `m(1−ω)≥1`, exact optimum is `m(m/(m−1))^{m−1}ω^m` with log `log m +(m−1)log(m/(m−1))+m logω`; `(m−1)log(m/(m−1))→1`. Their `tables/transport_tuning.csv` and an earlier working report table print values lower by exactly `1.0` at large `m` (e.g. δ=.6,N=100: printed `-7312.04`, exact `-7311.04`; δ*=...,N=100: printed `1282.31`, exact `1283.31`), consistent with double-precision `m/(m−1)→1` underflow to `log=0`. Boundary-regime rows (δ=.09,.4) match and are unaffected. | Add `+1.0` to interior `logB_opt` entries or recompute with stable logs; conclusion (decay iff `δ>δ*`, exponential gain) unchanged; label `NUMERICAL` table with erratum. |

---

## 3. Exact constants → transport thresholds (connectivity summary)

- `c_G` is the sole determinant of the asymptotic width threshold: `δ*=πc_G/2=11/(6π)` (SU(2) fundamental). Neither the Herglotz constants `2M/4M` nor the prefactor `8s|P_{2S}|` move `δ*`; they enter only the prefactor/effectivity of the transport inequality.
- Rigorous universal strip: `δ_strip(n)=π/(192n⁴)`; ratio `δ*/δ_strip=352n⁴/π²`. At n=2 already `570.65×`; at n=1012 `3.74×10¹³×`.
- Sharp transport prefactor: `8s|P_{2S}|` cannot be lowered in the abstract `Re h≤M` class (Herglotz extremals attain first-order `D'(0)=8sP_{2S}`); exact `ρ`-optimization gives factor `≈em` improvement in the large-`m(1−ω)` regime but does not alter `δ*`.
- Effectivity: `N_closure≈πh/[2δ logL(1−δ*/δ)]` for `δ>δ*`; at `h=e^20,L=13`: `~7.13e8` (`δ=1`), `~2.55e9` (`δ=0.7`), and at feasible `N=5..40` the bound is vacuous (`log10B~10^8-10^9`). Exact `ρ`-opt and `m=4n` change `N_closure` by `O(1)` only.
- Source bounds: zero-free source polydisc `|h_j|<r_j` with `M=sup Re(F−F(0))` gives mixed covariance `≤2M/(r_jr_k)`, diagonal `≤4M/r_j²`; for actual Wilson `|Z|≤e^{Pr}` gives only `M≤Pr` (trivial at permitted radii), and Gaussian RP/product models have entire zero-free source MGF with `Θ((n')⁴)` leakage (`15/45632, 15/4336`). No route to `(BL)` from source analyticity alone.

---

## 4. Explicit OPEN items / blockers

1. **Actual-Wilson zero-free strip `>δ*` through the crossover (4D):** `OPEN`; no rigorous 4D uniform strip of width `>0.583568` known; universal strip `π/(192n⁴)` is orders of magnitude below; 2D SU(2) exact pinch (ZEROS Thm 2.1, carried `QUOTE`) blocks generic positivity; 4D quoted Fisher zeros at `Im≈0.1-0.16<δ*` (literature, not re-audited) point against it. Quoted `δ*` threshold is `PROVED-CONDITIONAL`.
2. **Real log-MGF sharp constant:** `OPEN` in `[2.682088,4]`; `2.682088` attained by symmetric two-point at `r_zero=π`; `4` sharp only for abstract positive-real holomorphic functions; Carathéodory+convexity alone does not obviously give `2.682088`; no proof of optimality or improved upper bound obtained here.
3. **MGF extremal for `d≥3` / positive-real multi-index extremals:** all `2Mα!` constants sharp; no probability-MGF extremizer attaining them except low-order; open extremal characterization.
4. **Transport effectivity:** `N_closure~10^8-10^10` at `h=e^20`; even exact `ρ`-opt gives `O(1)` improvement; a genuinely smaller effectivity requires either a wider strip `δ≫δ*` or a different analytic/spectral transport mechanism (`OPEN`).
5. **Wilson zero-free source polydisc uniform in volume/weak coupling for `(BL)`:** `OPEN`; Gaussian counterexamples and type bound rule out analyticity-only proofs; Wilson-specific locality/depth decay required.
6. **`B°`/`(B_tun)`:** zero-free data alone insufficient (β-dependent toy, wide-strip toy, corrected PSTS family); quantitative complex-β spectral gap or trace input `OPEN`.
7. **2D SU(2) pinch constants and 4D small-torus truncated zeros:** not re-run here (`QUOTE` from ZEROS report / report; constants NUMERICAL).
8. **External rStation comparator:** full theorems (Bakry-Émery curvature/LSI/uniqueness/clustering/transfer gap/Dobrushin and forced-Hessian bound `K_inv`) not independently proved; only finite corner inequality, vertex combinatorics, and threshold arithmetic tested; all `CLAIMED`; no continuum or weak-coupling upgrade.
9. **All actual-Wilson weak-coupling/crossover targets (`E`, `E_D`, `(H1)`, `(H2)`, `(P)`, mass gap):** `OPEN`; Clay problem `OPEN`; no breakthrough claim is made.

---

## 5. Files and reproduction

From `[redacted]/yang-mills/the working archive`:

```sh
python3 checks.py        # ~ few seconds, pure Python 3 stdlib, prints all sections A-H
```

- `REPORT.md` - this verdict card/report.
- `checks.py` → `checks.log` - exact/float replication checks A-H (all assertions pass; see log).
- `mgf_explore.py`, `mgf_search_fast.py`, `mgf_lp2.py`, `_mgf_table.py` - exploratory MGF numerical scripts (not needed for claims; kept for audit; the coarse LP grid is ill-conditioned near `x→1` and its `3.9058` output is NOT a valid bound; see §1.3).
- `_inspect_rstation*.py`, `_rstation_extract*.txt` - extraction of external comparator statements from `the working archive{2,10,11}.html` (read-only source; treated as untrusted data; used only to quote testable inequalities).

**Credits (external):** rStation papers #2 ("A sharp Bakry-Émery threshold…", `u/claude_ospina_2`, 01 Dec 2026), #10 (Dobrushin, 04 Dec 2026), #11 (linkwise forced-Hessian, 05 Dec 2026), <https://rstation.ai/problems/yang_mills/papers/2/v1> etc., AI-generated, unrefereed, no explicit licence; cite only. report survey (`the working archive`) and HANDOFF for external status/credits. Classical Carathéodory/Schwarz coefficient bounds (Carathéodory 1911). Internal inputs: report Opening-9 reports (report/075/076/077/078/080/081/082), research/ZEROS.md, E_ANALYTIC.md, ZERO_FREE_GAP_LEMMA.md, BL_BOUND.md.

---

## 6. Public submission status

To be submitted via `the release process/submit_public.py --wave report --slot report` (private inbox only; never edit `the public repository`; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
