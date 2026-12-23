# report - Campaign C02 synthesis: sharp compression ceiling, sector trace-tail `T_cert`, and exact finite-box obstructions

**Slot:** report (Campaign C02 Chief, C00) · **Wave:** report · **Workdir:** `the working archive` (plus `campaigns/report/C02/DOSSIER.md`).
**Campaign target:** actual 4D SU(2) Wilson fixed-box transfer spectrum/trace at `β_eff=O(1)`; certified `X_cont ≤ 1/8192` or a proved finite-box impossibility with exact ceilings, plus truncation/tail bounds, flux/twist resolution, and 2+1D/3D testbeds.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No statement below is an actual 4D SU(2) Wilson principal-box theorem unless explicitly labelled `OPEN`.

---

## 0. Verdict at a glance

| # | Result | Label | Locator |
|---:|---|---|---|
| 1 | Actual 4D SU(2) Wilson principal-box `X_N(s) ≤ c=1/8192` at crossover, `X_cont ≤ c`, `(B_tun)`, `(P)`, `(U1)/(U2)`, mass gap | **OPEN** | §1, §5; inherited report/030 |
| 2 | Sharp two-block compression norm: `0≤K≤MI`, `D=D_P⊕D_Q`, `‖D_P^{1/2}‖≤a`, `‖D_Q^{1/2}‖≤b≤a` ⇒ `sup_K ‖T−PTP‖ = M a² b/(2a−b)` for `T=D^{1/2}KD^{1/2}`; exact 2-state extremizer | **PROVED** | §2; report Thm 1, independent chief proof/check; report replication |
| 3 | Sharp `(1,1,1)` tail `δ_N^sharp=e^{3β}c_0³√r_N/(2−√r_N)=δ_N^{report}/(4−r_N)`, `r_N=I_{N+2}/I_1`; no norm/positivity-only improvement below it; trace tail `e^{3β}Tr(DQ_N)` sharp in the same class | **PROVED** + explicit **COUNTEREXAMPLE** to any claimed improvement | §2; report, report `checks.py` |
| 4 | Recertified `(1,1,1)` conditional intervals at `β=0.05..0.5`, `N=2..4`: widths `0.250-0.259×` report; `X(1)` at `β=0.5,N=4` `[0.498479378,0.504169900]` | **PROVED-CONDITIONAL** (on exact truncated entries) | report `combined_sharp.csv`; quadrature entries still floating |
| 5 | Sector trace-tail all-`T` certificate at `β=1.5,2.0`, `nmax=4` on the 4D SU(2) `(1,1,1)` slice: `Δ_flux^lo(1.5)=0.6406/0.6380`, `T_cert(1.5)=17`; `Δ_flux^lo(2)=0.34336/0.34197`, `T_cert(2)=32` (report N5 / report q6 grids); `X_up(T_cert)<c<X_up(T_cert−1)` | **NUMERICAL** on stored truncated entries (tail algebra exact; conditional on exact entries) | §4; `code/sector_tcert.py` → `logs/sector_tcert.log` |
| 6 | Truncation ceiling at `nmax=4`: `Δ_flux^lo(2)=0.3434<0.35` (report target), `T_cert(2)=32>26=T_min`; nmax=5/6 or Wilson-specific tail needed | `PROVED` ceiling in norm-only class + **NUMERICAL** ceiling at nmax=4 | §2, §4; `code/explore_sharp_sector.py` |
| 7 | Fixed-box no-go at weak coupling: `16T⁴ε(β/2)≤3/32` ⇒ `X_{(2T)³}(T;β)≥0.659>2/137>c`; fixed lattice boxes `T=o((β/logβ)^{1/4})` fail `E`/`(B°)` (quoted v4 Prop. 108/report) | `PROVED` (quoted theorem) | §5 |
| 8 | Exact finite testbeds: 4D Z2 `2³` passes `X(1)≤c` only for `β<β*≈0.00318933` (24537c at crossover); 2+1D Z2 `4×4` principal `N=2` bracket `t∈(1/10,3/20)`; 2D SU(2) torus formula normalized | **PROVED** finite exact / `TOY` | §5; report/027, report |

---

## 1. Exact target dictionary

`c=1/8192=1.220703125e-4`, `δ=e^c−1=1.220777633837710765e-4`, `log(1/δ)=9.010852311502157…`, `log(3/δ)=10.109464600170…`.
For a positive transfer operator with normalized eigenvalues `1=r_0≥r_1≥…`:
`X_T=log Tr R^T=log(1+θ_T)`, `θ_T=Σ_{j≥1}r_j^T`; `X_T≤c ⇔ θ_T≤δ ⇔ ‖R^T−P_vac‖_1≤δ`.
Principal trajectory: `a_N=1/N`, spatial side `2Ns`, time `T_N=Ns`, `β_N→∞` along asymptotic freedom; `X_N(s)=log Tr R_{N,s}^{T_N}`; `X_cont(s)` requires `(P)` (**OPEN**).
All-`T` inequalities (`PROVED`): `r_1=e^{−Δ}`, `θ_T≤r_1^{T−k}θ_k`, `θ_T≤θ_k^{T/k}` for `1≤k≤T`.

---

## 2. Main theorem: sharp two-block compression norm and the exact norm-only ceiling (`PROVED`)

**Theorem 2.1 (sharp compression norm; independently proved in report Thm 1, checked here).** Let `H=H_P⊕H_Q`, `P` onto `H_P`, `D=D_P⊕D_Q≥0` with `‖D_P^{1/2}‖≤a`, `‖D_Q^{1/2}‖≤b≤a` (`a>0`), `0≤K≤MI` bounded self-adjoint, `T=D^{1/2}KD^{1/2}`, `B=PTP`. Then
\[
\|T-B\|\le \frac{Ma^2b}{2a-b},\qquad
\sup_{K}\|T-B\|=\frac{Ma^2b}{2a-b}.
\]
The supremum is attained on `C²` with `D=diag(a²,b²)`, `P=diag(1,0)`, `ϱ=a/(2a−b)`,
`K=M[[1−ϱ,q],[q,ϱ]]`, `q=√(ϱ(1−ϱ))` (`K≥0`, `det K=0` ⇒ `0≤K≤MI`).

*Proof (chief's independent reduction).* For unit `x=(u,v)`, put `d=⟨ŵ,K̂ŵ⟩∈[0,1]`, `ŵ=D_Q^{1/2}v/‖D_Q^{1/2}v‖`, `ζ=‖D_Q^{1/2}v‖/b∈[0,1]`. For any unit `u'∈H_P`, the 2×2 compression of `K/M` to `span{u',ŵ}` is between `0` and `I`, hence its off-diagonal `c'` obeys `|c'|²≤min(a'd,(1−a')(1−d))≤d(1−d)`; optimizing the scalar bound at `a'=1−d` gives `‖PKŵ‖≤M√(d(1−d))`. The block form of `T−B` gives
\[
|\langle(T-B)x,x\rangle|\le M\bigl(2ab\,\|u\|\,\zeta\sqrt{d(1-d)}+b^2\zeta^2 d\bigr).
\]
Set `η=ζ√d∈[0,1]`. Since `‖v‖≥ζ`, `‖u‖²≤1−ζ²`; AM-GM `ζ²+d≥2η` gives `(1−ζ²)(1−d)≤(1−η)²`, so `‖u‖√(d(1-d))≤√(1−ζ²)√(d(1-d))≤1−η`. Hence
`|\langle(T-B)x,x\rangle|≤M(2ab\,η(1−η)+b²η²)≤Ma²b/(2a−b)`, with quadratic maximum at `η=a/(2a−b)∈(0,1]`. Since `T−B` is self-adjoint, taking the supremum over unit `x` gives `‖T−B‖`; the explicit 2-state block attains equality (eigenvalue calculation `M(b²ϱ+√(b⁴ϱ²+4a²b²q²))/2=Ma²b/(2a−b)`). ∎

**Corollary 2.2 (sharp `(1,1,1)` norm tail).** On the 4D SU(2) `(1,1,1)` slice, `T=D^{1/2}KD^{1/2}`, `D=diag(∏_{i=1}^3 c_{n_i})`, `c_n=2I_{n+1}/β`, `0≤K≤e^{3β}I` (`K` multiplication by `W=ω([U,V])ω([V,W])ω([W,U])`, `0<W≤e^{3β}`). With character cutoff `n_i≤N`, `D_P^max=c_0³=a²`, `D_Q^max=c_{N+1}c_0²=b²=a²r_N`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)∈(0,1)`:
\[
\delta_N^\sharp(\beta)=e^{3\beta}c_0^3\frac{\sqrt{r_N}}{2-\sqrt{r_N}}=\frac{\delta_N^{report}}{4-r_N},\qquad
\rho_N^\sharp=\frac{\sqrt{r_N}}{2-\sqrt{r_N}}=\frac{\rho_N^{report}}{4-r_N}.
\]
Here `δ_N^{report}=e^{3β}c_0³(2√r_N+r_N)` (report), and `4−r_N∈(3,4]` is the exact improvement factor. **Ceiling (`PROVED`):** no bound using only `D_P^max`, `D_Q^max`, and `0≤K≤MI` can improve `δ_N^sharp`: the 2-state `K` above is an explicit `COUNTEREXAMPLE` to any such claim (report; independently verified in `code/checks.py`). The trace tail `Tr(QTQ)≤M Tr(D_Q)` is likewise exact in this class (`K=MP_Q`; earlier working reports Cor. 1). The sharp theorem strictly improves `ρ_N` (e.g. at `β=2`, `N=4`: `ρ=1.6114e-2` vs report `6.4441e-2`; `1%` cutoff `6→5`, `0.1%` `8→7`, `0.01%` `10→9`), but `ρ_N^sharp→1` as `β→∞` for fixed `N` (while `ρ_N^{report}→3`), so no fixed cutoff is uniform along weak-coupling tuning.

**Corollary 2.3 (sector sharp tail; new in this slot).** For a centre-flux sector `e∈Z_2³`, the retained and omitted `D`-maxima are
`a_e²=∏_{i=1}^3 c_{e_i}`, `b_e²=max_i c_{n_i^{next}(e_i)}∏_{j≠i}c_{e_j}` (`n_i^{next}(e_i)` = least integer `>N` of parity `e_i`), and Theorem 2.1 gives `δ_e^sharp=M a_e² s_e/(2−s_e)`, `s_e=b_e/a_e`. At `β=2,N=4`, sector `e=(1,0,0)`: `δ_e^sharp=17.36`; the sector trace tail is `M Tr(D_{Q,e})=4.588` (smaller!), so the trace-tail lemma beats the operator-norm bound for flux top eigenvalues at this cutoff (`logs/sharp_sector.log`). The two bounds are logically incomparable and both are sharp in the norm/positivity class.

---

## 3. Inherited exact state and errata (campaign ledger)

- **report**: `T=D^{1/2}KD^{1/2}`, state dims `15,99,421,1359` (`N=4` sectors `285,3×192,3×134,96`), `δ_N^{report}`, trace/tail theorem repaired by report E1 (Cauchy interlacing; `T−PTP` not PSD).
- **report**: trace-tail lemma `0≤Tr T−Tr T_P≤e^{3β}Tr(DQ_N)`, square-trace analogue, sector-wise; `Tr(DQ_N)` values; `λ_P`/`λ_P+δ` brackets; `Δ_flux^lo(2)=0.1343` report-tail bottleneck.
- **report/028/029/030 audits**: `ρ_N^{report}=2√r_N+r_N→3` as `β→∞` fixed `N` (E4: not 4); report upper bracket omitted `−t log(1−δ/L_B)` (E5); report Jensen `e^{3β/2}` invalid (correct `∫cosθ([U,V])=1/4`, `λ_B≥c_0³e^{3β/4}>1`); report norm-sharpness refuted, trace sharpness valid; quadrature-grid mismatch report vs report (5/10 rows); `T_min=⌈log(3/δ)/Δ_flux⌉` 0 mismatches on 121 finite-rank rows (`NUMERICAL`).
- **report/027/421**: exact 4D Z2 `2×2×2` certificates (`t=1/10,13/60,1/2`; crossing `β*≈0.00318933`; at `t=1/2` `X(1)=2.0853143`); 2+1D Z2 exact rational intervals (`2×2,2×3,2×4,3×3,4×4`); sharp purity theorem `G(1/450)=2log(15+4√14)=6.8001688`, `M_∞=1−e^{−2c}=2.44110825e-4`, rank-1 can exceed `1/4097`; 2D SU(2) torus `Z_n=e^{−βn²}Σ(a_m/(m+1))^{n²}` and thresholds `x_B=9.010852611921`, `x_D=5.611389482288`.
- **Binding caveat:** the 4D `(1,1,1)` truncated entries (earlier working reports/report) are deterministic floating quadrature, not interval arithmetic; report quadrature shifts `q5↔q6` at `β=2`: `X_1` −0.569%, `Δ_flux` +0.651%. All `(1,1,1)` brackets below remain conditional on exact entries.

---

## 4. New certified computation: sector trace-tail all-`T` certificate at `β=1.5, 2.0` (`nmax=4`)

**Method.** For each sector `e`, `T_e=D_e^{1/2}K_eD_e^{1/2}` with `0≤K_e≤e^{3β}I`. Use:
(i) sector trace-tail lemma: `Tr(Q_e T_e)≤e^{3β}Tr(Q_e D)`, so top flux eigenvalue `λ_e^F≤λ_e^P+e^{3β}Tr(Q_eD)` (min with report operator bound `(√λ_P+√μ_e)²`);
(ii) neutral second-level bracket via `(√λ_1^P+√μ_0)²`; `λ_0^F≥λ_0^P` by compression interlacing;
(iii) all-`T` split `θ_T=θ_0(T)+θ_f(T)` with `θ_s(k)=Tr_s(T_e^k)/λ_0^k (×−1 for vacuum)`, `k∈{1,2,4}`, and certified gaps `Δ_0^lo, Δ_flux^lo`: `θ_T≤θ_0(k)e^{−(T−k)Δ_0^lo}+θ_f(k)e^{−(T−k)Δ_flux^lo}`; sector trace powers bounded by trace-tail `U1,L1+dt`, `U2=L2+2L1dt+dt²`, `U4≤(L1+dt)^4`, `dt=e^{3β}τ_e`.
(iv) The exact Bessel/tail functions are those of earlier working reports; the script evaluates stored report `nmax=4` spectra (N5 grid) and independently parses report's `q6` full raw spectrum at `β=1.5,2.0` (2718 eigenvalues per coupling).

**Results** (`code/sector_tcert.py` → `logs/sector_tcert.log`; report/N5 and report/q6):

| `β` | grid | `λ_0^P` | `Δ_flux^lo` | `Δ_0^lo` | `T_cert` | `X_up(T_cert)` | `X_up(T_cert−1)` |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1.5 | N5 | 21.741702 | 0.640619 | 2.038901 | **17** | 7.868e-5 | 1.493e-4 |
| 1.5 | q6 | 21.900744 | 0.637954 | 2.009344 | **17** | 8.239e-5 | 1.559e-4 |
| 2.0 | N5 | 122.979397 | 0.343361 | 1.495530 | **32** | 1.017e-4 | 1.434e-4 |
| 2.0 | q6 | 125.485210 | 0.341975 | 1.454701 | **32** | 1.064e-4 | 1.498e-4 |

At `β=2`, `X_up(26)=7.98e-4` (N5) / `8.28e-4` (q6), both `>c=1.2207e-4`; sector details at `β=2`: `λ_e^hi=87.239` (flux `(1,0,0)`), `60.107` (`(1,1,0)`), `40.436` (`(1,1,1)`); trace tails `4.588, 6.211, 7.816`. Thus:
- **Improvement:** report tail gave `T_cert(2)=78` and `T_cert(1.5)=20`; the sector trace-tail split gives `T_cert(2)=32`, `T_cert(1.5)=17` (numerical `T_min=26,16`). This is a genuine certified-style all-`T` ceiling reduction at `nmax=4`, independent of the quadrature grid.
- **Exact ceiling at `nmax=4`:** `Δ_flux^lo(2)=0.34336<0.35` (report target) and `T_cert(2)=32>26`, so `nmax=4` does not reach `T_min`; raising to `nmax=5/6` (or a Wilson-specific tail beating the sharp norm-only ceiling) is necessary. The sector trace-tail bound is dominated by `λ_e^P+4.59` vs true gap `0.395`; the trace-tail term is 1.3% of `λ_e^hi`, and the next-level trace sum is limited by `θ_f` bounds.
- **Sharp-sector comparison** (`code/explore_sharp_sector.py` → `logs/sharp_sector.log`): replacing the trace-tail flux bound by `δ_e^sharp` alone gives `Δ_flux^lo(2)=0.2067`, `T_cert=51`; at `β=1.5`, `0.5661`, `T_cert=19`. So the sector compression bound does not beat the trace tail for top eigenvalues at `nmax=4`.
- **Trace-ratio check** (`explore_lambda0_ratio.py`): the positive-eigenvalue trace-ratio lower bound `λ_0≥Tr(T²)/Tr(T)` gives only `42.9` at `β=2` (vs `λ_0^P=122.98`), so compression interlacing `λ_0^F≥λ_0^P` is the better lower bound.

**Conditional status:** the floating stored entries are treated by padding (`2e-11` relative) in the style of report; no interval-certified quadrature for `nmax≥4` exists yet in this slot. Exact rational interval implementation (`code/cert_sector_tcert.py`) is exploratory and was not completed; the `NUMERICAL` label on the `T_cert` table is therefore strict. The tail theorem itself (`PROVED`) and the sharp theorem (`PROVED`) are exact.

---

## 5. Fixed-box obstructions and exact ceilings

1. **Norm/positivity ceiling (`PROVED`):** Theorem 2.1 + Corollary 2.2 + trace sharpness (Cor. 1) settle the optimal tail constants in the class `0≤K≤MI`; any further improvement at fixed cutoff must use Wilson-specific structure of `K` (Fourier decay of `W=ω([U,V])ω([V,W])ω([W,U])`, representation-shift bounds, or exact high-label trace bounds). This is the exact obstruction to `T_cert(2)→26` at `nmax=4` without new data.
2. **Fixed-lattice-box no-go at weak coupling (`PROVED`, quoted v4 Prop. 108 / report Thm 2.1-2.2):** for `β→∞`, `T≥3`, `16T⁴ε(β/2)≤3/32` ⇒ `X_{(2T)³}(T;β)≥0.659>2/137>c`; all boxes `T=o((β/logβ)^{1/4})` fail `E`/`(B°)`. Does not address the moving principal box `T_N=Ns` at `β_eff=O(1)`.
3. **Exact 4D Z2 `2³` (`PROVED` finite, `TOY`):** certified `X(1)` intervals at `t=1/10` (`[0.62499914,0.62499915]=5120c`), `13/60` (`[2.99523783,2.99523795]=24537c`), `1/2` (`[2.08531431,2.08531431]=17083c`); crossing `X(1)=c` bracketed at `t∈(1/630,1/625)`, `β*≈0.00318933`; passing window is `0.0072β_c`. Exact finite-box ceiling, not 4D SU(2).
4. **Exact 2+1D Z2 (`PROVED` finite, `TOY`):** `2×2,2×3,2×4,3×3,4×4` rational-`t` intervals; principal `N=2` `4×4` passes at `t=1/10` (`X(2)∈[5.52230e-5,5.52239e-5]<c`) and fails at `t=3/20` (`[1.33584e-3,1.33585e-3]>10.9c`); at 3D-Ising dual transition `t=4/11`, `X(1)=3.6079 (2.96e4c)`; no uniform-in-`L` threshold.
5. **Actual 4D SU(2) fixed-box impossibility at `β_eff=O(1)` with exact ceilings:** **OPEN**. What is proved is the finite-slice conditional failure `X(1)≫c` at `β≥0.05` (earlier working reports lower certified `X(1)` at `β=0.5,N=4` is `0.4985`, `4084c`), the norm-only truncation ceiling, and the weak-coupling fixed-box no-go. A theorem excluding all principal-box trajectories at crossover is still missing (as is any positive `X_cont≤c` bound).

---

## 6. Consumer bridges

- **`(B_tun)`/Smith `E`/MAC:** `X≤c ⇒ D≤Φ(c)=2.30149e-4<2/137`; weakest certified threshold `x_crit=9.544279e-4=7.82c`. The principal-box `X_cont≤c` input remains `OPEN`; `(P)` is still required. `X≤c ⇒ sE_1≥9.010852` and `1−Q≤1−e^{−2c}=2.441108e-4<1/4096`; purity is not stronger than trace (report).
- **C04 flux/twist:** sector-wise trace tails and sharp sector `δ_e^sharp`; `m_f=3` conditional `Δ_flux≥log(3/q*)` (`log(7/q*)` is not necessary, report erratum); sector maxima `a_e²,b_e²` give a reusable general-box bound.
- **C06 adaptive truncation:** `δ_N^sharp=e^{βP}c_0^L√r_N/(2−√r_N)` for any spatial lattice with `L` links and `P` plaquettes; sharp in the norm/positivity class; requires Wilson structure for further improvement.
- **C01/C03/C05/C12/C24:** no circular use of purity/gap as stronger than `X≤c`; quadrature gap for `nmax≥4` finite entries is the remaining finite-computation `OPEN` item.

---

## 7. Files, reproducibility, labels

Under `the working archive`: `code/checks.py` → `logs/checks.log` (**20 PASS / 0 FAIL**; constants, random feasible 2×2 contractions, exact extremizer at `r=1/100,1/4,9/10`, sharp-tail identity `4−r`, sector maxima, triplet-law check); `code/sector_tcert.py` → `logs/sector_tcert.log` (report N5 and report q6 T_cert tables); `code/explore_sharp_sector.py` → `logs/sharp_sector.log`; `code/explore_lambda0_ratio.py`; `code/cert_sector_tcert.py` (exploratory exact-rational attempt, not completed). `campaigns/report/C02/DOSSIER.md` is the live campaign ledger (only report writes it).
Credits: report (E3) for Theorem 1 and sharp-tail tables; report (X2) independent replication; report (E1) q6 raw spectra; report (B1) sector-split exploration; earlier working reports/report/027/028/029/030/421 inherited; external purity/3D comparators remain unrefereed/adjacent and supply no 4D Wilson input.

**Labels:** Theorem 2.1, Corollaries 2.2-2.3, sharpness counterexample, norm/trace ceilings, exact algebra: **PROVED**. Recertified `(1,1,1)` brackets: **PROVED-CONDITIONAL** on exact truncated entries. `T_cert(1.5)=17`, `T_cert(2)=32`, `Δ_flux^lo(2)=0.3434<0.35`, finite-grid spectra, 2+1D/4D Z2 testbed values: **NUMERICAL** / **PROVED** finite exact where stated. Actual 4D SU(2) Wilson principal-box `X_cont≤1/8192`, `(B_tun)`, `(P)`, `E`, mass gap, and a crossover fixed-box impossibility with exact ceilings: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
