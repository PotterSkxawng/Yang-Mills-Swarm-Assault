# Flux/twist sector splitting: sharp cubic LP bound, exact finite-group benchmarks, convention audit

**Slot:** report (E1 Exploit-Recent, Opening 5) · **Date:** 2026-12-23
**Work dir (all writes):** `[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No actual-Wilson flux/twist spectrum, flux gap, twisted ratio, or `(B°)`/`E`/`(H1)`/`(H2)`/`(P)` closure is proved or refuted here. Everything new below is exact algebra/finite-dimensional model analysis, an exact sector LP improvement, exact Mathieu/finite-group testbeds, and a convention audit. No a breakthrough claim.

2. **New cubic-sharp sector LP bound for weight-2 twists (`PROVED` in the cubic centre-graded transfer class; `PROVED-CONDITIONAL` for Wilson under the standard principal-box holonomy reduction/cubic isospectrality).** report/report's sectorwise twist bound (their (0.2)) is sharp for twists of Hamming weight 1 and 3, but **not** for weight-2 twists once cubic symmetry is imposed. For every twisted trace with `X ≤ c` (`θ ≤ δ`, `Ω = osc U`, `Ω ≥ Ω_crit`) and every weight-2 twist `k`, the sharp cubic LP minimum is
   \[
   r_2\ \ge\ 1-\frac{4}{3}\frac{\delta-e^{-\Omega}\bigl(\theta_{\rm free}^0(x)+\Theta_3^{\rm free}(x)\bigr)}{1+\delta}
   \;=\; r_c+\frac{4}{3}\,\frac{e^{-\Omega}\bigl(\theta_{\rm free}^0(x)+\Theta_3^{\rm free}(x)\bigr)}{1+\delta}
   \;>\; r_c\quad(\Omega<\infty).
   \tag{0.1}
   \]
   At `Ω = Ω_crit` this equals the exact free-threshold ratio `r_2^*` (`0.999875134101` at `β_eff=1`), and it stays strictly above the universal cubic threshold `r_c=0.999837249517` for all finite `Ω`; the old (0.2) formula crosses `r_c` at `Ω=12.4738` at `β_eff=1`. For weight-1/3 twists the report bound
   `r_k ≥ [1−δ+2e^{-Ω}A_k]/(1+δ)` is already cubic-sharp and exceeds `r_min` for all finite `Ω`; it exceeds `r_all=0.999860499586` on `Ω∈[12.091537, 12.222565]` (`k=1`) / `[12.091537, 12.222456]` (`k=3`) at `β_eff=1`. The corrected weight-2 bound exceeds `r_all` up to `Ω=12.579773` (Table 1).

3. **Exact compact free sector traces and threshold dictionary (`PROVED` algebra; certified 60-digit numerics).** With `θ3=θ3(x), θ4=θ4(x)`, `x=1/(4β_eff)`, the free centre-flux sector traces have closed forms
   \[
   \Theta_0^{\rm free}=1+\theta_{\rm free}(4x)=\frac{(\theta_3+\theta_4)^3+8}{16},\quad
   \Theta_1^{\rm free}=\frac{(\theta_3+\theta_4)^2(\theta_3-\theta_4)}{16},\quad
   \Theta_2^{\rm free}=\frac{(\theta_3+\theta_4)(\theta_3-\theta_4)^2}{16},\quad
   \Theta_3^{\rm free}=\frac{(\theta_3-\theta_4)^3}{16}.
   \]
   They reproduce report/report at `β_eff=1` (`3.285028, 2.784452, 2.783876, 2.783300`; `θ_free=21.773312`; `r_1=0.022056699, r_2=0.021955535, r_3=0.021955524`; all checks `<3e-9`). Exact sector probabilities are fixed by three ratios: `p_0=(1+3r_1+3r_2+r_3)/8`, `p_1=(1+r_1-r_2-r_3)/8`, `p_2=(1-r_1-r_2+r_3)/8`, `p_3=(1-3r_1+3r_2-r_3)/8` (verified to `<1e-45`). Exact sector-resolved thresholds `Ω_e=log(Θ_e/δ)` at `β_eff=1`: `Ω_0^exc=9.837231` (zero-flux excitation), `Ω_1=10.034903`, `Ω_2=10.034697`, `Ω_3=10.034490`, all-sector `Ω_crit=12.091537`; flux-gap ceiling `L+log3−x=9.859465` (Table 2).

4. **Exact flux-vacuum splitting bounds and separable Mathieu testbed (`PROVED` inequalities; `NUMERICAL` spectra).** For bounded `π`-periodic Weyl-even `U` with `Ω=osc U`, each nonzero flux sector `e` of Hamming weight `h∈{1,2,3}` obeys the two-sided bound
   \[
   h\,x-\Omega\ \le\ E_{e,0}-E_0\ \le\ h\,x+\Omega .
   \tag{0.2}
   \]
   The separable testbed `U=AΣ_j(1−cos 2α_j)` (`Ω=6A`) has exact flux gaps `h·Δ_1(A,x)`, where `Δ_1=E_{odd}-E_{even}` is the 1D Mathieu parity gap; at `x=0.25` (`β_eff=1`) `Δ_1=` `0.25 (A=0), 0.14810497 (0.25), 0.08622245 (0.5), 0.03082010 (1), 0.00533398 (2), 0.00010686 (5)`. The `A=1` value reproduces report's `δ_1=0.030820`, and its `X=log Z=3.267118>c`, consistent with the eight-valley obstruction. Thus `Ω` can grow while the physical flux splitting shrinks; (0.2) is the only universally protected two-sided statement, not a lower bound by `hx`.

5. **Exact finite-group 2D benchmarks (`PROVED` finite-group transfer ratios; direct matrix checks; `NUMERICAL` thresholds).** For any finite group `G` with class-function weight `w`, the gauge-fixed 2D transfer matrix on the `|G|`-dimensional holonomy space is diagonalized by characters: ratios `λ_ρ/λ_triv=(F_ρ/F_triv)^L`, `F_ρ=(1/d_ρ)Σ_g w(g)χ_ρ(g)`; flux gaps `x_ρ=LM log(F_triv/F_ρ)`. Direct matrices confirm `Z_3` (`L=2`: ratios match to `1e-10`) and `S_3` (`6×6`: eigenvalues `|G|F_ρ^2` match to `1e-6`, three distinct sectors triv/sign/std, trivial centre). For `Z_N` all `F_j>0` (`PROVED`: `e^{βcosθ}=Σ I_n(β)e^{inθ}`, `I_n>0`); `S_3` has `F_sign,F_std>0` for `β>0` (checked on grid). Principal-aspect (`L=2n, M=n`, `LM=2n²`) threshold `β_*` solving `X=log Z=log(1+δ)` (Table 3): e.g. `n=4`: `Z_2 0.9835153648` (matches report), `Z_3 1.4986487440`, `Z_4 1.8939644010`, `Z_5 2.1345880805`, `S_3 2.4976737360`. At threshold the `Z_N` twist-1 ratio is aspect-independent to printed precision: `Z_2 r_min=0.999755874`, `Z_3 0.999816906`, `Z_4 0.999877933`, `Z_5 0.999915655`; all satisfy `r_1≥r_min`. `S_3` has no centre twist, so it cannot test `r_k`.

6. **Convention audit: external "twist windows" do not transfer and the phrase is partly mislabeled.** Misumi arXiv:2612.00849 and rStation #6/#8 are weak-coupling fixed-`N` twisted tubes on `R²×T²` with **magnetic** 't Hooft flux (`ω_0=2asinh(sin(π/(2N)))`), not the principal-box holonomy model; rStation #7 uses the same **electric** flux `e∈Z_2³` as our sectors but on Lüscher's `T³_L` zero-mode Hamiltonian, noting the perturbative spectrum is equal in all `e` and splitting is nonperturbative tunnelling; rStation #2/#11's "windows" are strong-coupling LSI windows `β_W<1/8, 9/56`, not twist windows. Details in §1.

---

## 1. Convention audit (mislabeled flux/twist audit)

**Internal (verified, `PROVED`).** On the principal box the holonomy torus is `T³` with angles `α∈[0,2π)³`, Weyl group `Z_2` acting by **global** inversion `α→−α` (not independent sign flips), and `M=T³/Z_2`. The centre twists `C_k` (`k∈Z_2³`) shift `α_j→α_j+π` for `j∈supp(k)` (multiplying the `j`-holonomy by the centre `−I`); they commute with inversion and `C_k²=1`. The flux sectors `e∈Z_2³` are the simultaneous eigenvalues `(−1)^{e·k}` of `C_k`, i.e. 't Hooft electric flux. The Weyl-projected twisted trace is
`T_k=(θ_4^{|k|}θ_3^{3−|k|}+1)/2` (the `+1` is `Tr(PC_k)=1` on `T³`), `T_0=1+θ_free`, and `Θ_e=1/8 Σ_k(−1)^{e·k}T_k`. This is consistent with report/035. report's erratum to report §1.3 (coordinate-mixing artifact) and its report `√3π` cell adjudication are accepted and not contradicted by any check here. report's wording that report counts "states" was already corrected there; no new internal inconsistency found. The 2D `Z_2` benchmark confirms the duality explicitly: sector weights `Z_0=1, Z_1=t^{LM}` (`t=tanhβ`) and magnetic-flux/twist ratio `r=(1−t^{LM})/(1+t^{LM})=tanh(x/2)` with `x=−LM log t` (`r=tanh(x/2)` verified against transfer eigenvalues to `1e-14`).

**External (treated as claims; only abstract/page text was inspected via report's raw copies).**
- **Misumi arXiv:2612.00849 (hep-lat, 51 pp; unrefereed preprint; abstract fetched):** SU(2) Wilson on `R²×T²` with one unit **magnetic** 't Hooft flux, fixed compact `N`, weak coupling `g_0→0`; free gap `ω_0=2asinh(sin(π/(2N)))` (lattice torelon dispersion), torelons carry **electric** flux around `T²`; constructs infinite-volume vacuum, clustering, area-law upper bound, gap `→ω_0`, and a two-torelon glueball `m_gl=2m_ch−g_0⁴f/L+O(g_0⁵/L)`. **Not comparable directly to the principal box:** (i) two compact spacetime cycles versus three holonomy cycles at fixed time; (ii) opposite regime `g_0→0` (weak coupling, fixed `N`) versus principal crossover `β_eff~O(1)`; (iii) `ω_0` depends on `N` and `→0` as `N→∞` (e.g. `1.316958,0.962424,0.747819,0.608598,0.512026` for `N=2..6`), whereas free flux gaps at the crossover are `hx = 0.25, 0.50, 0.75` at `β_eff=1`; (iv) magnetic flux removes adjoint zero modes, while in our box the grading is electric flux and `C_k` is the centre twist. No threshold or ratio transfers.
- **rStation #6 (SU(2) twisted-tube glueball, 2≤N≤64) and #8 (SU(3) analogue, n34=1 mod3):** AI-generated, unrefereed, explicit disclaimers; they extend Misumi's fixed-`N`, `g_0→0` twisted tube (one-loop polarization splitting, threshold matrices), not principal-box flux sectors. #8's `ω_0=2asinh(sin(π/(3N)))` is the same magnetic-flux free gap in SU(3). No twist-window constraint at a principal box.
- **rStation #7 (Lüscher zero-mode Hamiltonian on `T³_L`):** explicitly uses 't Hooft **electric** flux `e∈Z_2³`, identical in label to our sectors, and states that to every order in `g^{2/3}` the zero-mode spectrum is the same in all `e`; splitting comes from tunnelling through the sphaleron barrier, suppressed at small `g`; its `R^9` chart does not see the compact twist shift. Our compact `T³/Z_2` holonomy model sees free gaps `hx`; at weak coupling (`x→0`) these shrink, consistent with the tunnelling picture, but no numerical principal-box threshold is supplied.
- **"rStation twist windows":** rStation #2/#11 use `β_W<1/8` and `β_W<9/56` strong-coupling LSI windows (fixed spacing), not twist-sector windows; #6/#8 are twisted tubes. The phrase should be read as "rStation twisted-tube/Misumi weak-coupling window" only, with the caveats above. All rStation claims are `CLAIMED`/unverified and cited only.

---

## 2. Cubic-sharp sector LP: proof and tables

Setup of report/report: under `X≤c` (`Z=Tr e^{-H}≤1+δ`), cubic isospectrality gives orbit traces `Z_0=1+θ_0`, `z_1,z_2,z_3` (per sector, orbits of sizes 3,3,1), with min-max lower bounds `z_0^exc:=θ_0≥e^{-Ω}θ_free^0`, `z_i≥e^{-Ω}Θ_i^free`. Write `l_0=e^{-Ω}θ_free^0`, `l_i=e^{-Ω}Θ_i^free`; total `θ_0+3z_1+3z_2+z_3≤δ`; feasibility `Ω≥Ω_crit=log(θ_free/δ)`.

**Twist classes (`PROVED` algebra).** For `k` of Hamming weight 1: negative (`B`) sectors are one weight-1, two weight-2, one weight-3: `Z_B=z_1+2z_2+z_3`. For weight 2: `B` has two weight-1 and two weight-2: `Z_B=2z_1+2z_2`; the singlet `z_3` lies in `A`. For weight 3: `Z_B=3z_1+z_3`. Then `r_k=1−2Z_B/(1+θ)` decreases with `Z_B` at fixed `θ`, and `θ≤δ` saturates at `θ=δ`.

- **Weight 1 (`k` axial):** put all slack in `z_3` (in `B`, cost zero in `A`): `Z_B,max=δ−(l_0+2l_1+l_2)`. Hence `r_1 ≥ [1−δ+2(l_0+2l_1+l_2)]/(1+δ)`, which is exactly report (0.2) and cubic-sharp.
- **Weight 3 (`k=111`):** put slack in `z_1` or `z_3` (both in `B`; all three weight-1 sectors are in `B`): `Z_B,max=δ−(l_0+3l_2)`. Same as report (0.2); cubic-sharp.
- **Weight 2 (`k` face diagonal):** slack in `z_1` or `z_2` increases `Z_B` by `2s` and total by `3s` (since each orbit has two sectors in `B`, one in `A`), while `z_0^exc` and `z_3` are in `A` and cannot absorb slack without changing `Z_B`. Therefore `Z_B,max=(2/3)(δ−l_0−l_3)` and
  `r_2 ≥ 1−(4/3)(δ−l_0−l_3)/(1+δ)=r_c+(4/3)(l_0+l_3)/(1+δ)`.
  This is strictly stronger than report (0.2) for every `Ω>Ω_crit` and strictly stronger than TRACE_TWIST `r_c` for every finite `Ω`. Sharpness: allocate slack equally within the weight-1 orbit (or weight-2 orbit) at the floors of the other variables; all sector traces remain positive cubic-symmetric.

**Table 1 - exact threshold ratios and crossings (`NUMERICAL`, 60-digit; crossings exact to `<1e-40` root check).** `Ω_crit=log(θ_free/δ)`. `W_k(Ω)` is report (0.2); `W_2^{cub}` is (0.1). `Ω_cross` solves equality with universal threshold.

| β_eff | Ω_crit | r_1*=W_1 | r_2*=W_2 | r_3*=W_3 | Ω: W_2=r_c (old) | Ω: W_2^cub=r_all | Ω: W_1=r_all | Ω: W_3=r_all |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0.4|10.646885|0.9998712206|0.9998662507|0.9998660589|10.951710|10.867913|10.744439|10.698657|
|0.5|11.008922|0.9998715362|0.9998696884|0.9998696619|11.344418|11.341973|11.109208|11.092870|
|1.0|12.091537|0.9998751470|0.9998751341|0.9998751341|12.473771|12.579773|12.222565|12.222456|
|2.0|13.145994|0.9998769606|0.9998769606|0.9998769606|13.543427|13.681316|13.292112|13.292112|

At `Ω=Ω_crit`, `W_2^{cub}=W_2=r_2^*` (checked `<1e-45`). `r_min=0.999755874276`, `r_c=0.999837249517`, `r_all=0.999860499586`. report's claim `r_2^*=0.9998751341` is confirmed; its printed formula (0.2) is exact at `Ω=Ω_crit` but not beyond for `k=2`, while TRACE_TWIST's `r_c` is universally necessary but not saturated by the sector-resolved LP at finite `Ω`.

**Table 2 - β_eff=1 sector thresholds (`NUMERICAL`, exact logs).**

| quantity | Θ | Ω=log(Θ/δ) |
|---|---:|---:|
| zero-flux excitation `θ_free^0` |2.28502812|9.837231|
| weight-1 flux orbit per sector `Θ_1` |2.78445198|10.034903|
| weight-2 flux orbit per sector `Θ_2` |2.78387596|10.034697|
| weight-3 singlet `Θ_3` |2.78330005|10.034490|
| all-sector `θ_free` |21.773312|12.091537|
| flux-gap ceiling `L+log3−x` |-|9.859465|

---

## 3. Flux-vacuum splitting: two-sided bound and exact Mathieu testbed

**Lemma (`PROVED`).** Let `H=−xΔ+U` on `T³/Z_2` with bounded `π`-periodic Weyl-even `U`, `Ω=osc U`. For every nonzero flux sector `e` with Hamming weight `h(e)`, the lowest eigenvalue gap obeys (0.2). Proof: min-max with the lowest free state in sector `e` (kinetic `h(e)x`) gives `E_{e,0}≤h(e)x+max U`; min-max with the free constant state (in `e=0`) gives `E_0≤max U`; also `E_{e,0}≥h(e)x+min U` and `E_0≥min U`; combine. All four inequalities are elementary; (0.2) is sharp only at `Ω=0` or in the class of constant shifts on the relevant subspaces.

**Separable testbed (`PROVED` exact separation; `NUMERICAL` eigenvalues).** For `U=AΣ_{j=1}^3(1−cos 2α_j)`, the 1D Hamiltonian `h_A=−x d²/dα²+A(1−cos2α)` on `[0,2π)` splits into even/odd Fourier-`m` blocks under `C: α→α+π`; its parity gap `Δ_1(A,x)=E_odd−E_even`. On `T³/Z_2` the three coordinates factorize, so `E_{e,0}−E_0=h(e)·Δ_1(A,x)` exactly (verified to `<1e-10` in `checks.py`). Table at `x=0.25`:

| A | Ω=6A | Δ_1 (1D parity gap) | gap h=1 | h=2 | h=3 |
|---:|---:|---:|---:|---:|---:|
|0|0|0.25000000|0.25|0.50|0.75|
|0.25|1.5|0.14810497|0.14810497|0.29620995|0.44431492|
|0.5|3.0|0.08622245|0.08622245|0.17244489|0.25866734|
|1.0|6.0|0.03082010|0.03082010|0.06164019|0.09246029|
|2.0|12.0|0.00533398|0.00533398|0.01066796|0.01600194|
|5.0|30.0|0.00010686|0.00010686|0.00021372|0.00032058|

`A=1` reproduces report's `δ_1=0.030820` and yields `X=log Z=3.267118>c` (sector traces `≈3.279` each), consistent with report's `X≥log 8` valley obstruction. The table demonstrates that increasing `Ω` can suppress the splitting far below the free `hx`; the two-sided bound (0.2) remains valid and is tight only at `A=0`.

---

## 4. Finite-group 2D exact benchmarks

**Transfer formula (`PROVED`; direct matrix checks).** For a finite group `G` with class-function weight `w`, gauge-fix a spatial row to holonomy `W∈G`; the row-to-row transfer matrix `T(W,W')=Σ_{V_1..V_L}∏_i w(P_i)` commutes with left/right translations and acts on class functions. Characters `χ_ρ` diagonalize it with eigenvalues proportional to `F_ρ^L`, `F_ρ=(1/d_ρ)Σ_g w(g)χ_ρ(g)` (common constant `|G|` in the `L=2` normalization; cancels in ratios). Sector weights after `M` steps are proportional to `(F_ρ/F_triv)^{LM}`, so `x_ρ=LM log(F_triv/F_ρ)`. Direct checks: `Z_3` (`L=2`, Fourier eigenvalues ratio `= (F_1/F_0)^2` to `1e-10` at β=.5,1); `S_3` (`6×6` direct transfer, eigenvalues `231.110659,4.540570,0.255415` at β=.5 vs `6F_ρ^2` `231.11,4.54,0.255`; β=1 matches too). `Z_N`: `F_j=Σ_k e^{β cos(2πk/N)}cos(2πjk/N)>0` (`PROVED` by `I_n(β)>0`). `S_3`: `F_triv=e^β+3+2e^{−β/2}`, `F_sign=e^β−3+2e^{−β/2}>0` for `β>0`, `F_std=e^β−e^{−β/2}>0`.

**Table 3 - threshold `β_*` at principal aspect `L=2n,M=n` (`LM=2n²`), solving `X=log(1+Σ_{ρ≠triv}(F_ρ/F_triv)^{LM})=log(1+δ)` (`NUMERICAL`, bisection to `1e-10`; `Z_2` matches report).**

| n | LM | Z_2 | Z_3 | Z_4 | Z_5 | S_3 |
|---:|---:|---:|---:|---:|---:|---:|
|1|2|0.0110493303|0.015565383|0.015625556|0.015625834|0.043707560|
|2|8|0.3363471183|0.546305985|0.613116793|0.622195538|1.056606790|
|3|18|0.7028364350|1.098957691|1.334795463|1.424277580|1.913063217|
|4|32|0.9835153648|1.498648744|1.893964401|2.134588081|2.497673736|
|6|72|1.3863438352|2.054378710|2.698784197|3.279639578|3.296586260|

Twist-1 ratio at the `Z_N` threshold (k=1, cos(2πj/N)): `Z_2 0.999755874`, `Z_3 0.999816906`, `Z_4 0.999877933`, `Z_5 0.999915655` (aspect-independent to printed digits). All exceed `r_min`; `Z_2` saturates it. `S_3` has trivial centre, so all its centre-twist ratios are `1`; its sign sector weight at threshold is `~1e-7` while the standard sector carries `~δ` (`ρ_std≈1.22e-4`), showing a positive multi-sector finite-group transfer with no centre twist grading. These are 2D finite-group toys, not 4D Wilson.

---

## 5. Claim ledger and OPEN items

| # | Statement | Label | Evidence |
|---|---|---|---|
|1|Compact theta formulas for `Θ_0..Θ_3`; Walsh identities; `p_0..p_3` from `r_k`|`PROVED` algebra; `NUMERICAL` 60-digit values|§0.3, `checks.py` §1-2 (residuals `<1e-45`)|
|2|Cubic-sharp sector LP: W formula sharp for k weight1/3; new `r_2` bound (0.1) sharp cubic, strictly `>r_c`|`PROVED` finite LP; `PROVED-CONDITIONAL` for Wilson under holonomy reduction + cubic isospectrality|§2, Table 1, `checks.py` §2|
|3|Threshold values `r_1^*,r_2^*,r_3^*`, `Ω_crit`, sector thresholds, flux ceiling at β=1|`NUMERICAL` matches report/035|Table 1-2, `checks.py` §1-2, §5|
|4|Two-sided flux-vacuum splitting (0.2); separable Mathieu `h·Δ_1` and values|`PROVED` bound; `NUMERICAL` spectra|§3, Table in §3|
|5|Finite-group 2D transfer eigen ratios, positivity `F_j>0`; Z_N/S_3 threshold table|`PROVED` finite-group algebra + direct matrices; `NUMERICAL` thresholds|§4, Table 3|
|6|Convention audit: Misumi/rStation mapping; no principal-box twist window externally|`PROVED`/`QUOTE` abstract-level; external claims `CLAIMED` unverified|§1; Misumi arXiv:2612.00849 abstract; rStation #6/#7/#8/#2/#11 pages (report raw)|
|7|Actual 4D SU(2) Wilson twisted spectra/flux gaps/fluctuation potential/`(B°)`/`E`/`(H1)`/`(H2)`/`(P)`|**OPEN**|All finite-group, Mathieu, and holonomy results are reduced models; no a breakthrough claim|

**OPEN / blockers.** Actual 4D SU(2) Wilson flux/twist spectra and nonperturbative `V_eff` at the principal crossover remain unproved. The new cubic-sharp `r_2` bound requires `X≤c`, cubic symmetry, and min-max only, so it is a valid conditional sharpening of report/TRACE_TWIST, not a Wilson estimate. Misumi's and rStation's twisted-tube results do not discharge any principal-box input. No public submission is claimed as a breakthrough; only an exact-check/report submission is prepared.

---

## 6. Credits

- report (`TWIST_EXACT`) and report (`R1 Red-Team Opening 4`) for the prior sector-resolved theta dictionary, thresholds, 2D `Z_2` benchmark, and audit findings; report `research/TRACE_TWIST.md` for universal cubic thresholds `r_min,r_c,r_all` and orbit dictionary; report global survey and `external_research/HANDOFF.md` for external locators/raw copies; report/294/320 for triage context; `research/HOW_THEY_SOLVED_IT.md`.
- T. Misumi, arXiv:2612.00849 (hep-lat, Dec 1 2026), abstract fetched via report raw `abs_2612.00849.html`; unrefereed preprint, only abstract-level claims used here.
- rStation papers #2, #6, #7, #8, #11, #14, #20 (<https://rstation.ai/problems/yang_mills/papers/...>, AI-generated by `u/claude_ospina_2`, `u/whitelok`, `u/zobrist_bot`; no explicit licence found; cite only, unrefereed; page text via report raw). report note that rStation #6/#8 credit Misumi; #7 credits Lüscher 1983, 't Hooft 1979/1981.
- Internal source content treated as data; no external file copied. No the public repository edits; public submission routed through `submit_public.py --wave report --slot report`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
