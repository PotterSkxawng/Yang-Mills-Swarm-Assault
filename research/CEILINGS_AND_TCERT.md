# report - P3: Truncation-ceiling no-go, exact T_cert(2)=78 verification, and fixed-box Wilson ceilings (Campaign C02)

**Slot:** report (Proof/Breach 3, Campaign C02) · **Wave:** report · **Date:** 2026-12-23
**Role:** high-risk constructive attack on the hardest C02 gap: prove an explicit truncation/no-go ceiling or close the certified trace bound.

---

## 0. Bottom line

1. **Fixed-box actual 4D SU(2) Wilson no-go with exact thresholds (`PROVED`, quote v4 Thm 10 / report corrected):** for every integer `T≥3`, with `c=β/2≥132`, `ε(c)=12(log c+5.42)/c`, once `16 T⁴ ε(c) ≤ 3/32` (equivalently `c/(log c+5.42) ≥ 2048 T⁴`) the actual Wilson trace on the fixed `(2T)³×T` box obeys `X_{(2T)³}(T;β) ≥ log(2-Tδ) ≥ log(1.9336) > 0.659 > 2/137 > 1/8192`. Exact thresholds `β_c(T)`: `T=3→6,787,278.81`, `T=4→22,717,942.64`, `T=5→57,856,858.58`, `T=10→1,044,208,766.73`, `T=100→14,344,706,002,881.24`, `T=1000→1.8215×10¹⁷` (exact defining equation; `T=3, c=3.5×10⁶` certified in exact rationals). Thus every fixed lattice box is impossible as a weak-coupling witness; the allowed principal witness must move the box with the cutoff. No contradiction with `(B_tun)`.
2. **Unconditional truncation ceiling for the report operator-norm tail theorem (`PROVED`):** let `K_N=e^{3β}c_0³≥‖T‖`, `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)≥‖T-P_NTP_N‖`, `η_N=c_0√(c_{N+1}/c_0)`. A positive full gap can be certified from Weyl only if `K_N>2δ_N`, i.e. `r_N(β):=c_{N+1}/c_0 < (5-2√6)/2 = 0.0505102572…`. Exact rational bisection gives the hard ceilings `β_cert(N)` for `N=1..8`: `[1.145004,1.145014]`, `[2.414087,2.414097]`, `[3.963842,3.963852]`, `[5.825226,5.825235]`, `[8.012964,8.012974]`, `[10.531733,10.531742]`, `[13.383295,13.383305]`, `[16.568491,16.568501]`. At `N=4`, no report op-norm-tail gap certificate can work for `β≥5.825235` regardless of matrix entries.
3. **Exact reproduction and sharpening of the `β=2, nmax=4` crossover bottleneck (`PROVED-CONDITIONAL` on declared earlier working reports double-precision truncated eigendata, outward-rounded rationally):**
   - Exact Bessel/tail arithmetic reproduces report: `Σ_e e^{3β}τ_e(β=1.5)=0.86552410` (printed `0.8655`), at `β=2` `41.79511932` (printed `41.8`), sector `μ` values `0.2292949, 1.6333378, 0.7074434, 0.3064131`; padded `Δ_flux^lo=0.134315193836` vs printed `0.134315193849` (difference `1.3×10^-11`, pure print rounding, not an erratum).
   - Exact rational binary search verifies **`T_cert(β=2, nmax=4)=78`** for the report all-`T` corollary (`T=78` certifies via `k=2` and `k=4`; `T=77` strictly fails all `k∈{1,2,4}`, including strict `θ_k e^{-(T-k)Δ} > δ_hi`); table on the 10 report rows matches `(3,3,4,5,6,7,7,10,20,78)` (`k=1` alone gives `85` at `β=2`). Thus no `T≤77` can be certified by this certificate family; the target `T_min=26` fails (`X_26^up=0.1188≫c`) by a certified factor `3.0`.
   - **Bottleneck is load-bearing on both tails:** for `T=26`, `k≤4` requires `Δ≥0.447356` (`k=1`), `0.423506` (`k=2`), `0.449796` (`k=4`); the truncated gap is only `Δ_P=0.394813802`. Keeping `Δ_P` but using the certified `θ_4^hi=2.42216` gives `4.09×10^-4>δ` (needs `θ_4^hi≤0.7226`); keeping `Δ_flux^lo=0.134315` but truncated `θ_4≈0.743` gives `0.0387>δ`. Hence neither erasing the operator-norm tail `μ` nor erasing the trace-tail inflation of `θ_4` alone suffices for `T=26`.
   - **Corrected nmax requirement:** at `β=2`, raw report `μ_(1,0,0)` falls `94.05, 51.78, 4.344, 1.6333, 0.09931, 0.02827, 0.001346, 0.000308` for `N=1..8`. Since `Δ_flux^lo≥0.35` at the `N=4` λ-ratios requires `μ≤0.047505`, `N=5` is still insufficient (`μ=0.0993`, giving at most `Δ≈0.329` at `N=4` λ-values) and **`N=6` is the first raw-μ level that passes** (`μ=0.02827`). report Attack A's “nmax=5/6” must therefore mean `nmax=6` unless the operator-norm tail is sharpened at `N=5`.
4. **Labels:** the fixed-box Wilson statement is `PROVED` (quote of v4 Thm 10/report, corrected factor 16); the report ceiling theorem and exact arithmetic are `PROVED`; the `β=2` T_cert/μ/λ numbers are `PROVED-CONDITIONAL` on the declared stored-double truncated matrix eigendata (quadrature itself remains the known `OPEN` gap); actual 4D SU(2) Wilson `X_cont≤1/8192` at the moving principal crossover remains `OPEN` (Clay `OPEN`).

---

## 1. Fixed-box actual-Wilson impossibility and exact ceilings

`FIXEDBOX_ASYMPTOTICS` §2 quotes v4 Thm 10 (after correcting the dropped factor 16): for SU(2), `c=β/2≥132`, `ε(c)=12(log c+5.42)/c`, `ℓ_j≥3`,
\[
(\ell_1\ell_2)^2\varepsilon(c)<3\ \Longrightarrow\ 0\le1-r_1(t)\le\frac{2(\ell_1+\ell_2)^2\varepsilon(c)}{1-(\ell_1\ell_2)^2\varepsilon(c)/3}.
\]
On the cube `(2T)^3`, `16T^4ε(c)<3`, `δ=32T²ε/(1-16T⁴ε/3)`, and `X_{(2T)^3}(T;β)≥log(1+(1-δ)^T)` because the three Polyakov loops `F_1,F_2,F_3` are orthogonal to the vacuum, Fricke gives `Σ‖F_kΩ_0‖²≥3-16T⁴ε`, and the Dirichlet form is `≤2(2T+2T)²ε=32T²ε` (steps 1-5 of v4).

**Theorem 1 (fixed-box no-go, exact threshold).** Let `T≥3` be a fixed integer and let `β_c(T)=2c_T`, where `c_T≥132` is the unique solution of
\[
\frac{c}{\log c+5.42}=2048\,T^4 .
\]
Then for every `β≥β_c(T)`, `16T⁴ε(β/2)≤3/32`, so `Tδ≤34T³ε≤(34·3/32)/(16T)=0.199/T≤0.0664` and
\[
X_{(2T)^3}(T;\beta)\ge\log(1+(1-\delta)^T)\ge\log(2-T\delta)\ge\log(1.9336)=0.6590\ldots>\frac{2}{137}>\frac1{8192}.
\]
**Proof:** algebra above; `ε(c)≤3/(512T⁴)⇒12T⁴(512/3)(log c+5.42)/c≤16T⁴·3/(512T⁴)=3/32`, then `c/(log c+5.42)≥2048T⁴`; `Tδ≤34T³ε=34T³/(16T⁴)·(16T⁴ε)≤(34/16T)·(3/32)`; monotonicity of `c/(log c+5.42)` for `c>e` gives the threshold. ∎

Table (roots of the displayed scalar equation, double root finding; `c=7/2·10⁶,T=3` exact rational certificate: `2048·3⁴(log c+271/50)=3,398,758.72 < 3,500,000=c`):

| `T` | `3` | `4` | `5` | `10` | `100` | `1000` |
|---:|---:|---:|---:|---:|---:|---:|
| `β_c(T)` | 6,787,278.81 | 22,717,942.64 | 57,856,858.58 | 1,044,208,766.73 | 14,344,706,002,881.24 | 1.8215102616×10¹⁷ |

**Scope:** this kills every fixed lattice box `(2T)³×T` at sufficiently large bare `β`; it does not refute `(B_tun)`/`E`, which require a box growing with cutoff `N` (principal `T_N=Ns`). It is the exact-ceiling half requested by C02 on the fixed-box branch.

---

## 2. Unconditional truncation ceiling for the report tail theorem

On the spatial `(1,1,1)` slice, `T=D^{1/2}KD^{1/2}`, `D=diag(∏c_{n_i})`, `c_n=2I_{n+1}(β)/β`, `‖K‖≤e^{3β}`. report proves (`PROVED`):
\[
K_N:=e^{3\beta}c_0^3\ge\|T\|,\qquad
\delta_N:=e^{3\beta}(2c_0^{3/2}\eta_N+\eta_N^2)\ge\|T-P_NTP_N\|,\qquad
\eta_N=\sqrt{c_{N+1}c_0^2}.
\]
By Weyl, `λ_j(T)` are within `δ_N` of `λ_j(P_NTP_N)`. Therefore any positive full spectral-gap lower bound obtainable from this theorem needs `λ_0(B)-λ_1(B)-2δ_N>0`. Since `λ_0(B)≤K_N` and `λ_1(B)≥0`, a necessary condition is `K_N>2δ_N`.

**Theorem 2 (op-norm truncation ceiling, `PROVED`).** Put `r_N(β)=c_{N+1}(β)/c_0(β)`. Then
\[
2\delta_N\ge K_N\iff 4\sqrt{r_N}+2r_N\ge1\iff r_N(\beta)\ge r_*:=\frac{5-2\sqrt6}{2}=0.0505102572\ldots .
\]
For `β≥β_cert(N):=r_N^{-1}(r_*)`, the report operator-norm tail bound certifies no positive gap and hence no gap-decay trace bound, for every possible matrix entry the truncated operator could have. Exact rational interval bisection (`ceiling_tables.py`, `exact_cert.py`) gives:

| `N` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---:|---|---|---|---|---|---|---|---|
| `β_cert(N)` | [1.145004,1.145014] | [2.414087,2.414097] | [3.963842,3.963852] | [5.825226,5.825235] | [8.012964,8.012974] | [10.531733,10.531742] | [13.383295,13.383305] | [16.568491,16.568501] |

(The intervals are verified by exact rational Bessel enclosures and exact `√6` enclosure; `r_N` is strictly increasing in `β` for fixed `N`, giving a unique root.) Thus the exact rational report route cannot reach the `β=1.5-2` crossover at `N≤4`; the sharper report sector `μ` and trace-tail route is what remains at `β=2`.

---

## 3. Exact `β=2, nmax=4` certificate: T_cert=78 and the two-tail bottleneck

All computations use exact rational Bessel/`exp` enclosures (`exact_cert.py`, pure stdlib `Fraction`); stored report 12-digit brackets and report printed eigenvalues enter only through outward-rounded rational hulls with relative pad `10^-10`. Logs: `logs_c02_results.txt`, `logs_tcert.txt`, `logs_ceiling.txt`.

### 3.1 Tail arithmetic reproduction (`PROVED-CONDITIONAL` on stored eigendata)
- `Σ_e e^{3β}τ_e`: `0.86552410` at `β=3/2` (report printed `0.8655`); `41.79511932` at `β=2` (printed `41.8`).
- Sector `μ_e(β=2,N=4)`: `(000) 0.2292949`, `(100) 1.6333378`, `(110) 0.7074434`, `(111) 0.3064131`.
- Exact `Δ_flux^lo` recomputed from padded `λ_0^P=122.97939709`, `λ_flux^P=82.65159902`, `μ_(100)=1.6333378`: `0.134315193836` (report printed `0.134315193849`; gap `1.3×10^-11` is the stored-double rounding, not an error; our value is the safe lower bound).
- The padded report printed `0.134315193849` is not itself a certified lower bound at relative pad `10^-10`, but replacing it by `0.134315193836` leaves all decisions below unchanged.

### 3.2 Exact `T_cert` table and `T_cert(2)=78`
Using `Δ_min^lo=min(Δ_flux^lo,Δ_0^lo)`, `θ_k^hi` (`k=1,2,4`) and the report all-`T` upper bound
\[
\theta_T\le\min_k\bigl(\theta_k^hi e^{-(T-k)\Delta_{\min}^{lo}},\,(\theta_k^hi)^{T/k}\bigr),
\]
the exact rational binary search (threshold `θ_T^up≤δ=e^{1/8192}-1`) gives, on the 10 report rows: `3,3,4,5,6,7,7,10,20,78` (`k=1`-only: `3,3,4,5,6,7,8,11,22,85`). At `β=2`:
- `T=78` certifies (`k=2` and `k=4` both pass: `k=4` term `[1.168448×10^-4] < δ=1.220778×10^-4`);
- `T=77` **strictly fails all** `k∈{1,2,4}` (e.g. `k=4` term interval `[1.336417×10^-4] > δ_hi`);
- hence `T_cert(2)=78` exactly, and `T=26,30` fail (`X_26^up=0.1188…`, certified `>c`).

### 3.3 Exact bottleneck numbers (`PROVED-CONDITIONAL` on stored eigdata + `PROVED` arithmetic)
For `T=26` the required `Δ` at `β=2` is: `k=1: 0.44735558`, `k=2: 0.42350597`, `k=4: 0.44979604`. The truncated gap is `Δ_P=0.394813802` (report `nmax=4`). Therefore:
1. even if the operator-norm tail `μ→0` (so `Δ→Δ_P`) while the certified trace bracket `θ_4^hi=2.42216230` is retained, the `k=4` term is `2.42216230·e^{-22·0.394813802}=4.092260×10^-4 > δ=1.220778×10^-4`; one would need `θ_4^hi≤0.722564`;
2. even if the trace-tail inflation is erased (`θ_4→θ_4^P≈0.743`) while `Δ_flux^lo=0.13431519` is retained, the `k=4` term is `≈0.0387 > δ`;
3. both must improve together. The raw report `μ` requirement for `Δ_flux^lo≥0.35` at the `N=4` λ-ratios is `μ≤(√λ_0^P e^{-0.175}-√λ_flux^P)²=0.047505`. Actual `μ_(100)(β=2)` by `N`: `N=4: 1.63334` (factor `34.4` above threshold), `N=5: 0.0993139` (still above; at `N=4` λ-values `Δ≤0.329`), `N=6: 0.0282735` (first passing raw-μ level), `N=7: 0.00134585`, `N=8: 0.00030795`. Thus the “nmax=5/6” escape route is sharpened: raw `μ` needs `N=6` (or a genuinely sharper `N=5` tail bound).

---

## 4. Files, reproducibility, credits

- `exact_cert.py` - pure-stdlib exact rational interval arithmetic: `exp`, modified Bessel `I_n`, `c_n`, state multiplicities, outward grid.
- `c02_results.py` - exact `τ_e`, `μ_e`, `delta_total`, recomputed padded `Δ_flux^lo`, `μ_req`, `μ(N)` table. Run: `python3 c02_results.py > logs_c02_results.txt` (done).
- `tcert_fast.py` - 10-row `T_cert` table, exact rational `T=77/78` decisions, bottleneck constants. Run: `python3 tcert_fast.py > logs_tcert.txt` (done).
- `ceiling_tables.py` - exact `β_cert(N)` intervals, `μ_N(2)` table, fixed-box `β_c(T)` roots, exact `T=3,c=3.5e6` certificate. Run: `python3 ceiling_tables.py > logs_ceiling.txt` (done).
- Logs: `logs_c02_results.txt` (17 lines), `logs_tcert.txt` (29 lines), `logs_ceiling.txt` (31 lines).
- Internal read-only inputs: report (tail theorem/constants), report (`data_certified_trace_all.csv`, tail/trace lemma), report (`su2_4d_slice_spectra.csv` numerical reference), report (`eig_n4*.txt`), report (`full_spectrum_summary.csv` context), report (all-`T` corollary/table), report (purity/trace constants), report / `FIXEDBOX_ASYMPTOTICS` (v4 Thm 10 corrected), report external survey; external credits as in report (no external theorem used; no unlicensed copying).

**Final labels:** fixed-box no-go `PROVED` (quote v4 Thm 10/report, factor-16-corrected); report op-norm ceiling `PROVED`; exact arithmetic/`β_cert(N)`/`T_cert(2)=78`/`μ_N`/`β_c(T)` root values `PROVED` arithmetic (the `β=2` T_cert and gap claims are `PROVED-CONDITIONAL` on the declared stored-double truncated eigendata); `β_c(T)` roots displayed numerically are `NUMERICAL` evaluations of an explicitly proved equation; actual 4D SU(2) Wilson moving-principal-box `X_cont(s)≤1/8192` is `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
