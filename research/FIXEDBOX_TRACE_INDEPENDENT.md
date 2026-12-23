# Fixed-box trace at crossover: independent exact Z2, purity, and 4D tail certificates

**Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. **No actual 4D SU(2) Wilson fixed-box trace inequality is claimed.**

---

## 0. Verdict at a glance

| # | Claim | Label | Where |
|---:|---|---|---|
| 1 | Actual 4D SU(2) Wilson fixed-box trace `X_N(s) ≤ 1/8192` at principal crossover box | `OPEN` | throughout |
| 2 | Independent cycle-basis Z2 transfer `Z = S_site(β)^{VT} Tr(A^T)`, `A=diag(s^{|m|})C(s)`, `s=tanh β`; exact integer/FWHT traces; validated against exact brute closed-surface enumeration | `PROVED` | §1, `z2_independent.py`, `brute_surface.c` |
| 3 | Exact 3D Z2 gauge purity at principal doubling `N=1→2`, `s=1/2`: `Q = Tr A_{4×4}^2 / Tr A_{2×2}^8 = 178183607887501277892602044417 / 2531620701526296007140599957345281 ≈ 7.038321648×10^{-5}`, `1−Q≈0.999929616784`; fails D=3 thresholds 1/98 (Grover) and 1/19 (rStation) in the confined phase | `PROVED` finite exact; `NUMERICAL` scope (3D Z2 toy ≠ 4D Wilson) | §2, `compute_q.py`, `logs/compute_q_s12.log` |
| 4 | Independent exact-rational replication of report's 2×2 2+1D Z2 certified spectra via alternative operator/log intervals (10/10 rows; max `|ΔX1|=6.92×10⁻¹³`, `|Δgap01|=6.89×10⁻¹³`; at t=4/11, β=0.76214: `X1=1.380372536423`, `gap01=0.259011029248`) | `PROVED` | §3, `z2_cert.py`, `tables/z2_independent_2x2.csv` |
| 5 | Normalization repair of report 4D `(1,1,1)` combined intervals: `λ_B ≥ λ_low = c0³e^{−3β} > 0` (`PROVED` Rayleigh); corrected full-operator brackets show `X_full(1)` far above `c=1/8192` at all β∈{0.05,0.1,0.2,0.3,0.5}, N=3,4 (ratios 318×-3736×c) and `X_full(2)` above c at N=4 for β≤0.3 (3.9×-116.8×c) | algebra `PROVED`; intervals `PROVED-CONDITIONAL` on report quadrature floats | §4, `tail4d.py`, `tables/tail4d_corrected_intervals.csv` |
| 6 | Finite-box truncation ceiling on 4D `(1,1,1)` slice: fixed-slice full-operator trace is already far above `c` at β≥0.05; no character cutoff reaches `c` there. Ceiling is box/wrapping geometry, not rank cutoff | `PROVED-CONDITIONAL` (on exact truncated entries) | §4 |
| 7 | Independent exact scalar audit of rStation #4 `Ψ_D` recursion: closed-form `K_D=2^{D−1}(2^D−1)` and thresholds `2^{−2D−1}` verified D=2..8; success seeds `1/6,1/19,1/69,1/265`; Grover thresholds `1/18,1/98,1/450,1/1922,1/7938,1/32258,1/130050` D=2..8; failure seeds `1/5,1/18,1/68,1/264` (domain violation at j=2,5,7,10); gap lower bounds reproduce rStation printed constants to stated precision | scalar `PROVED`; external theorem `CLAIMED`/unrefereed (cite only) | §5, `purity_audit.py`, `logs/purity_audit.log` |
| 8 | Finite-box purity tests: exact 3D Z2 `Q(1×1×1→2×2×2)` and directional time purities `2×2,2×3` at rational s=1/10..3/4 all have defects far above purity thresholds; report 4D `(1,1,1)` directional time purity defect 0.0745-0.6063 > 1/450 | `PROVED` finite exact for Z2; `NUMERICAL` for report input | §5.2, `purity_finite_testbeds.py`, `tables/purity_finite.csv` |
| 9 | No top-tier/a breakthrough; no actual-Wilson estimate; no proof or counterexample to 4D crossover trace | `OPEN` | §7 |

---

## 1. Independent exact Z2 transfer formulation (`PROVED` algebra)

Let `G=Z2`, weight `w(σ)=e^{βσ}`, `c=cosh β`, `s=tanh β`, spatial torus `Lx×Ly` with `V=LxLy`, `E=2V`. In the Walsh-dual of the edge-spin transfer `K V`:
- `K=⊗_e [[e^β,e^{-β}],[e^{-β},e^β]]` has dual eigenvalues `(2c)^E s^{|m|}` (`m` an edge subset);
- `V=∏_p e^{βσ_p}=c^V ∏_p(I+sχ_{∂p})` acts on dual labels by `∏_p(I+s·shift_{∂p})`;
- gauge invariance selects even subgraphs `m` (cycle space of dimension `2^{V+1}`).

Hence `Z(Lx,Ly,T;β) = S_site(β)^{VT} Tr(A^T)` up to the per-site scalar `S_site(β)` fixed by the one-slice normalization (verified against exact closed-surface enumeration), with
`A = diag(s^{|m|}) C(s)`, `C(s)_{m,m'} = Σ_{S⊆plaquettes: ∂S=m⊕m'} s^{|S|}`.
The scalar cancels identically in the principal-box purity ratio
`Q = Z(2Lx,2Ly,2T)/Z(Lx,Ly,T)^8 = Tr(A_{2Lx,2Ly}^2)/Tr(A_{Lx,Ly})^8`.
For rational `s=p/q`, integer scaling by `q^{E+V}` gives exact integer matrices; `Tr A = arr[0]Σκ_m`; for `Tr A²` I use the exact FWHT autocorrelation identity
`Tr A² = Σ_d arr(d)² Σ_m κ_m κ_{m⊕d}` (`arr(d)=q^V C_{m,m⊕d}`, `κ_m=q^E s^{|m|}`), not dense Fraction matrices.
Validation: `brute_surface.c` enumerates all closed surface subsets of the 3D torus (`data_221.raw`, `data_222.raw`, `data_111.raw`), agreeing with the transfer trace ratios at `s=20/101`; the per-site scalar identity `S(2×2)=S(1×1)^4` holds exactly there. Our 2×2 operator reproduces earlier working reports normalized spectra after the half-angle map `t=tanh(β/2)`, `s=2t/(1+t²)` (§3).

---

## 2. Exact 3D Z2 purity test (`PROVED` finite exact)

For `Lx=Ly=4` (`n=2^{17}=131072`), `s=1/2`: exact integer/FWHT evaluation gives `Tr A_{4×4}≈17.0684985502`, `Tr A_{4×4}²≈2.24899331542`; `Tr A_{2×2}≈3.65649414062`. Therefore
`Q = Tr A_{4×4}²/Tr A_{2×2}^8 = 178183607887501277892602044417 / 2531620701526296007140599957345281 ≈ 7.038321648×10^{-5}`,
`1−Q = 2531442517918408505862707355300864 / 2531620701526296007140599957345281 ≈ 0.999929616784`.
β=atanh(1/2)=0.549306 is on the confined side of the 3D Z2 transition (β_c≈0.76), yet the purity certificate at this tiny base box fails the Grover D=3 threshold `1/98≈0.010204` and the rStation exact threshold `1/19≈0.052632` by a factor ~19-100. At `s=1/10` (β=0.100335, deeper strong coupling) the same exact ratio is `Q≈0.7178681210`, `1−Q≈0.2821318790` (still `>1/98`), approaching `Q→1` only as `s→0`; at `s=1/2` `1−Q` is large. This is a finite-size obstruction (the purity criterion is sufficient, not necessary) and a 3D Z2 testbed only, not a 4D SU(2) statement.

---

## 3. Independent certified 2+1D Z2 table (`PROVED` exact rational)

`z2_cert.py` builds integer-scaled `A=diag(s^{|m|})C(s)`, splits four homology sectors by the winding-generator bits, computes exact `Tr A^T` (T=1,2,4) using integer matrix powers, brackets each sector Perron root by exact integer power-iteration Collatz-Wielandt (`v=A^{12}1`), and encloses logs with fast fixed-point rational intervals (`interval_exact.py`). Results (`tables/z2_independent_2x2.csv`; `t=tanh(β/2)`, `s=2t/(1+t²)`):

| t | β=2atanh t | X1 | gap01 |
|---:|---:|---|---|
| 1/10 | 0.20067 | 0.174444886 | 3.15191893 |
| 49/200 | 0.50017 | 0.993440072 | 1.01938579 |
| 4/11 | 0.76214 | 1.380372536 | 0.259011029 |
| 6/13 | 0.99853 | 1.408562471 | 0.08293783 |
| 7/11 | 1.50408 | 1.390926227 | 0.00990001 |

All 10 rows match report's certified table (`logs/checks.log`: interval overlap on X1,X2,gap01,gap10,gap11; max differences `<7×10⁻¹³`). At the crossover row `t=4/11`, `X1≈1.3804` is ~1.13×10⁴ times `c=1/8192`, and gap01 closes toward the deconfined plateau at larger t; consistent with earlier working reports but independently derived. No 4D implication.

---

## 4. 4D `(1,1,1)` slice: normalization-repaired tail intervals (`PROVED` algebra; `PROVED-CONDITIONAL` on report floats)

report proved the truncation-tail theorem on the 4D `(1,1,1)` slice (`T=D^{1/2}KD^{1/2}`, `||K||≤e^{3β}`, `c_n=2I_{n+1}(β)/β`, `η_N=√(c_{N+1}c_0²)`, `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`, `Tr T−Tr(P_NTP_N)≤e^{3β}Tr(DQ_N)`, `Tr T^t−Tr(P_NTP_N)^t≤t||T||^{t−1}e^{3β}Tr(DQ_N)`). **Erratum/repair (`PROVED`):** report `combined_4d_intervals.py` proposed brackets using report spectra normalized by `λ_B=λ_max(P_NTP_N)` while applying the unnormalized `δ_N` as if `λ_B=1`. I prove the absolute lower bound
`λ_B ≥ λ_low := c_0(β)^3 e^{−3β} > 0`
from the constant gauge-invariant state: `⟨0|T|0⟩=c_0³∫K dU dV dW ≥ c_0³ e^{−3β}` since `K=ω([U,V])ω([V,W])ω([W,U])≥e^{−3β}` pointwise and Haar measure is normalized. With `Z_t=Tr(B^t)/λ_B^t` (report), `τ_t=t||T||^{t−1}e^{3β}Tr(DQ_N)`, `|λ_max(T)−λ_B|≤δ_N`:
`log Z_t − t log(1+δ_N/λ_low) ≤ X_full(t) ≤ log(Z_t+τ_t/λ_low^t) − t log(1−δ_N/λ_low)`,
where `X_full(t)=log(Tr T^t/λ_max(T)^t)`. Independently recomputed exact rational tail radii agree with report to relative `7.74×10^{-11}` (`logs/checks.log`). Corrected brackets (`tables/tail4d_corrected_intervals.csv`; `logs/tail4d.log`):

| β | N=4 `X1_full` lower | ratio to c=1/8192 | N=4 `X2_full` lower | ratio to c |
|---:|---:|---:|---:|---:|
| 0.05 | 0.0389603 | 319.2× | 0.0004725 | 3.9× |
| 0.10 | 0.0807399 | 661.4× | 0.0019136 | 15.7× |
| 0.20 | 0.1718688 | 1407.9× | 0.0074748 | 61.2× |
| 0.30 | 0.2704104 | 2215.2× | 0.0142548 | 116.8× |
| 0.50 | 0.4560549 | 3736.0× | −0.0200896 | (not certified) |

N=3 lower bounds on `X1_full` are also `>c` everywhere (`318.0×, 655.2×, 1364.9×, 2046.7×, 2428.3×`). At `β=0.5, N=2` the crude `λ_low` gives `δ/λ_low=1.028>1` so that row's lower bound is vacuous; N=4/N=3 close the full-operator statement because the full-operator bracket is independent of any further N. Thus:
- **Truncation ceiling (`PROVED-CONDITIONAL` on exact truncated entries):** on the 4D `(1,1,1)` slice at β≥0.05 the full operator has `X_full(1)>319c` (N=4 lower bounds); no character cutoff `N` can bring this fixed slice to `≤c`. The failure is geometric/wrapping (length-1 loops), not truncation rank.
- **All rows are lower bounds on the FULL non-truncated operator**, using only report CFG normalized traces as declared `NUMERICAL` input (relative padding `10^{-11}` + `10^{-14}`); a fully unconditional rational-quadrature evaluation of `P_NTP_N` remains `OPEN`.

---

## 5. Purity bootstrap/total-purity recursion independent audit

### 5.1 Scalar recursion (`PROVED` scalar; external theorem `CLAIMED`/unrefereed)

External source: rStation paper #4, *Total-purity recursion, arbitrary aspect ratios, a conditional third-law converse and gauge-invariant Wilson transfer matrices* (AI-generated by an external system/an external organization, operated by Juan Ospina, 2 Dec 2026; no explicit licence found; cite only). It extends an external public claim, *The periodic spin-one Haldane gap* (24 Sep 2026) and T. Grover, arXiv:2611.07400 (5 Nov 2026; cite author/arXiv). I independently implemented the map of Lemma 4.3 in exact rationals with directed 64-bit dyadic rounding (`purity_audit.py`; `logs/purity_audit.log`; rerun reproduced in `logs/checks.log`, 134 PASS):
`A_k=q^{2^{k−1}}∏_{μ<k}B_μ^{2^{k−1−μ}}`, `B_k=g(A_k)`, `g(p)=1−(1−p)²/(2p²)`, `Ψ_D(q)=∏_{k=1}^D B_k^{2^{D−k}}`.
Verified here:
- closed-form constants: `K_D=2^{D−1}(2^D−1)`, `δ*_D=2^{−2D−1}`, exact rational checks `E_D(δ*_D)≤K_D(δ*_D)²`, `K_D δ*_D<1/4` for `D=2..8` (ratios `3.38, 14.81, 61.64, 251.31, 1014.65, 4077.31, 16346.65`);
- success seeds `1−Q0=1/6,1/19,1/69,1/265` (D=2..5): iteration succeeds (`J=4,6,8,10`), lower gap bounds `/t0`: `0.20255798, 0.04151590, 0.00789794, 0.00154682` (rStation printed `0.2025, 0.0415, 0.00789, 0.00154`; all consistent at printed precision);
- Grover thresholds `δ=1/(2(2^D−1)²)` (`1/18,1/98,1/450,1/1922,1/7938,1/32258,1/130050`, D=2..8): iteration succeeds with `J=1`, gap lower bounds `1.35897191, 1.57362299, 1.65830459, 1.69669266, 1.71504017, 1.72401709, 1.72845805` (rStation printed `1.358,1.573,1.658,1.696`; D=6..8 all `>log2`);
- failure seeds `1−Q0=1/5,1/18,1/68,1/264` (D=2..5): upward-rounded iteration leaves the domain at `j=2,5,7,10`, verified;
- domain boundary `1/(1+√2)=√2−1≈0.414213562373` enclosed rationally.
This is a scalar audit only; rStation's analytic Theorem A (including multi-transfer regularization and gauge application) is `CLAIMED`/unrefereed and not independently formalized here. It supplies no 4D Wilson input.

### 5.2 Finite-box purity diagnostics (`PROVED` finite exact for Z2; `NUMERICAL` for report slice)

`purity_finite_testbeds.py` (`tables/purity_finite.csv`, exact rational `Q`):
- 3D Z2 `Q(1×1×1→2×2×2) = Tr A_{2×2}²/Tr A_{1×1}^8` at `s=tanhβ∈{1/10,1/5,1/3,1/2,3/5,2/3,3/4}`: `Q=0.1015874, 0.0127101, 0.00110877, 1.30076×10⁻⁴, 7.6049×10⁻⁵, 6.6277×10⁻⁵, 6.2236×10⁻⁵`; all defects `>1/98` and `>1/19`.
- 2+1D Z2 directional time purity `P_time=Z(2T)/Z(T)²=Tr A²/(Tr A)²` on `2×2` and `2×3`: at s=1/10 defects `0.0790` and `0.0641`; at s=1/2 `P=0.16378` (`2×2`) and `0.09569` (`2×3`); all defects `>1/18` / `>1/6`.
- 4D `(1,1,1)` slice directional time purity from report nmax=4 (`P1=Z2/Z1²`, declared numerical input): β=0.05..0.5 gives `1−P1=0.074525, 0.147487, 0.285565, 0.409370, 0.606313`, all far above `1/450` and `1/69`. At the crossover couplings the finite-box purity certificate fails strongly; this is consistent with (and independent evidence for) the trace-side conclusion in §4, not a 4D theorem.

---

## 6. Reproduction and files (all under `the working archive`)

- `interval_exact.py` - pure-stdlib exact rational interval arithmetic: Bessel enclosures, exp, fast fixed-point log, sqrt, directed dyadic rounding.
- `z2_independent.py` - independent cycle-space Z2 operator `A=diag(s^{|m|})C(s)`, exact integer/FWHT traces `Tr A, Tr A²`; `brute_surface.c` - exact 3D Z2 closed-surface enumerator.
- `z2_cert.py` - independent certified 2×2 exact-rational table with Collatz-Wielandt brackets; output `tables/z2_independent_2x2.csv`.
- `compute_q.py` - exact 3D Z2 principal purity `Q` at `s=1/2` (4×4×2 vs 2×2×1); output `logs/compute_q_s12.log`.
- `purity_audit.py` - exact scalar `Ψ_D`, Grover/rStation threshold audit; output `logs/purity_audit.log`.
- `purity_finite_testbeds.py` - finite purity tests; output `tables/purity_finite.csv`.
- `tail4d.py` - independent 4D `(1,1,1)` tail radii + `λ_low` repair; outputs `tables/tail4d_corrected_intervals.csv`, `logs/tail4d.log`.
- `checks.py` → `logs/checks.log` - **134 PASS / 0 FAIL**, pure stdlib.
- Reproduce: `python3 purity_audit.py; python3 tail4d.py; python3 z2_cert.py; python3 purity_finite_testbeds.py; python3 checks.py` (heavy `compute_q.py 1 2` ~3 min under shared load).

## 7. OPEN / blockers and non-overclaiming notes

- **Actual 4D SU(2) Wilson fixed-box trace at crossover `X_N(s)≤1/8192`: `OPEN`.** No proof or actual-Wilson counterexample delivered.
- **Unconditional 4D `(1,1,1)` truncated-matrix evaluation:** report entries are deterministic-quadrature doubles (`NUMERICAL`); interval-certifying `P_NTP_N` is an `OPEN` finite-computation gap.
- **4D principal-box/continuum transfer input:** `OPEN`; fixed 2⁴/4⁴ or (1,1,1) small tori do not reach the weak-coupling principal box.
- **External 3D SU(2) seeds (Francescato, Hexagon `2612.00919v3` / `2612.03348v2`, CC-BY-4.0, AI-generated, unrefereed `CLAIMED`):** not replayed here; adjacent-dimension only, never a 4D conclusion. External purity bootstrap (an external public claim Haldane; Grover arXiv:2611.07400; rStation #4, cite only) adapted after checking scalar hypotheses; no external claim is overclaimed.
- Credit: report, report, report internal reports/data (read-only); an external public claim Haldane gap (24 Sep 2026); T. Grover arXiv:2611.07400; rStation paper #4 (<https://rstation.ai/problems/yang_mills/papers/4/v1>, AI-generated, unrefereed, no explicit licence, cite only); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); no unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
