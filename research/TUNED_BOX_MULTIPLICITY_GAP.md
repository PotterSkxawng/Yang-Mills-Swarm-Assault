# report (C05 Campaign Chief) - Tuned-box multiplicity gap: exact entropy-truncation interface, certified 2D SU(2) calibration, fixed/slow-box obstruction, and 4D bounded-box evaluation

**Wave:** report · **Campaign:** C05 (zero-free → B°/tuned-box criterion for actual Wilson) · **Role:** Campaign Chief (C00)
**Files in slot:** `REPORT.md` (this synthesis), `checks.py` (pure Python 3 stdlib, deterministic, no file reads), `checks.log` (**30 PASS / 0 FAIL**).
**Campaign ledger (reads, read-only):** report (P1), report (P3), report (E2), report (E3), report (F2), report (S1); report..057, report, report; `research/B_ALONG_TUNING.md`, `research/BTUN_ALGEBRA.md`, `research/FIXEDBOX_ASYMPTOTICS.md`, `research/2D_ANALOG.md`, `research/ZERO_FREE_GAP_LEMMA.md`.
**Canonical labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every actual 4D SU(2) Wilson target (`(B_tun)`, `(B°)`, `(P)`, Smith `E`, mass gap) remains **`OPEN`**; no breakthrough claim is made is made. Lower-dimensional/solvable Wilson models and free fields are comparators only.

---

## 0. Verdict at a glance

1. **Exact tuned-box identity and margin dictionary (`PROVED`).** On a pinned principal box (spatial torus `(2T)^3`, time `T`, normalized positive transfer spectrum `1=r_0≥r_1≥…≥0`, `E_j=-T^{-1}\log r_j`, excited weights `b_j=r_j^T=e^{-sE_j}`), with `c=1/8192`, `δ=e^c-1=1.220777633837710765035…×10^{-4}`, `a_*=log(1/δ)=9.010852311502157306…`,
   \[
   X_T=\log\Big(1+\sum_{j\ge1}b_j\Big)\le c \iff S:=\sum_{j\ge1}b_j\le\delta
   \iff q_T-\log M_{\rm eff}\ge a_*,\quad q_T:=-\log b_1=sE_1,\quad M_{\rm eff}:=S/b_1.
   \]
   Exact margins: `d_B:=−log S=q_T−log M_eff`, and if `μ:=d_B−a_*=log(δ/S)`, then `q_T=a_*+log M_eff+μ` and `X_T−c=\log\!\big((1+\delta e^{-\mu})/(1+\delta)\big)`. The bare edge criterion `q_T≥a_*+ε` is exact iff `M_eff≤e^ε` (sharp fixed-rank threshold `a_*+log R`). Purity bracket (`PROVED`, report): `a_*+½log R_2≤a_*+log M_eff≤a_*+log R_2`, `R_2=S^2/Σb_j^2`; both endpoints sharp. This identity is the campaign's exact reduction: no zero-free input appears.
2. **Certified 2D SU(2) Wilson tuned-box calibration (independent rational-interval computation, `PROVED` spectrum + certified constants).** For the exact 2D SU(2) heat-kernel/principal transfer tower `Z(x)=Σ_{m≥0}e^{-x m(m+2)/3}` (`x=2σs²=3g²s²/4`; `x` is the edge exponent `τ E_1`), our independent rational fixed-point interval evaluation certifies
   \[
   x_B=9.010852611921107451523…,\quad x_B\in[9.0108526119211-4.55\times10^{-13},9.0108526119211+4.55\times10^{-13}],
   \]
   `x_B−a_*=log M_eff(x_B)=3.004189501454…×10^{-7}` (our certified `log M_eff` bracket `[3.004189501453,3.004189501455]×10^{-7}`; shift bracket `[3.00418723,3.00419178]×10^{-7}`), `M_eff(x_B)=1.00000030041899527…`, and `X(a_*)−c=3.6670020788…×10^{-11}>0`. Thus an exact Wilson gauge theory with lowest-level control fails the bare criterion at `x=a_*`; the multiplicity shift is load-bearing. All sibling certifications agree (report/072/075/084; report).
3. **Fixed/slow-box quantitative edge-exponent obstruction (`PROVED` from quoted v4 Thm 10).** If `c=β/2≥132`, `ε(c)=12(log c+5.42)/c`, `T≥3`, and `16T^4ε≤3/32`, then
   \[
   1-r_1\le\delta_T,\quad T\delta_T\le\frac{6}{31T}\le\frac{2}{31},\quad
   q_T=-T\log r_1\le\frac{186}{2821}=0.065934\ldots,\quad
   X_T\ge\log\!\frac{60}{31}=0.660357\ldots>\frac1{8192}.
   \]
   Hence `q_T` falls short of `a_*` by at least `8.944918…` and `X_T>c` by a factor `>1.9`. Along the actual AF tuning `β_N∼c_1\log N` (`c_1=11/(3π²)`), the v4 window is `T≤T_{\max}(N)=Θ((\log N/\log\log N)^{1/4})=o(Ns)` for every fixed `s>0`; the pinned tuned box lies strictly outside this rigorous obstruction zone.
4. **4D gapped-continuum `τm_phys` calibration (`NUMERICAL`, rigorous tails).** For free massive bosonic gases on `(2s)^3×s` (`μ=ms=τm_phys`), the exact threshold `X_g(μ_*)=c` is not `a_*` but `μ_*=a_*+log M_eff(μ_*)`: our independent sums give `g=1: μ_*=12.2374530987, M_eff=25.19387192, log M_eff=3.22660079`; `g=3: μ_*=13.4666961129, M_eff=86.12879579, log M_eff=4.45584380`. With report's `g=6` no-zero-mode shell: `M_*=14.1997347831`, edge `q=√(M_*²+π²)=14.5431108196`, `M_eff=252.71402365`; report lists `g=2,4,7,8` thresholds `13.014485,13.786589,14.406749,14.554336` and `M_eff=54.80,118.60,220.50,255.57`. A concrete 4D reflection-positive local free field therefore has `q≫a_*` yet fails `B°` below threshold. Local massless free Maxwell is a rigorous `COUNTEREXAMPLE` to generic local/RP routes: `X_{(2T)^3}(T)≥12[−\log(1−e^{−π})]=0.530105>c` for every `T≥3` (`QUOTE` report).
5. **Adaptive truncation-B° interface for C06 (`PROVED` abstract; sharp).** For normalized positive trace-class `A,B` (`‖A‖=‖B‖=1`) with `‖A−B‖_1≤ε`, `|Tr A^M−Tr B^M|≤Mε`. If a certified truncation has `X_B=log Tr B^M≤c−Δ` (`Δ>0`), then `X_A≤c` whenever
   \[
   \varepsilon\le \varepsilon_{\max}(M,\Delta):=\frac{e^c(1-e^{-\Delta})}{M}.
   \]
   Table: `Δ=10^{-4}` gives `ε_max=1.000072×10^{-7}, 1.000072×10^{-10}, 1.000072×10^{-13}` at `M=10^3,10^6,10^9`; `Δ=10^{-5}` gives `1.000117×10^{-8}, 1.000117×10^{-11}, 1.000117×10^{-14}`. The linear `M` factor is sharp for positive contractions: `A=diag(1,1−ε), B=diag(1,1)` has `|Tr A^M−Tr B^M|/‖A−B‖_1→M` (`999.5007` at `M=1000,ε=10^{-6}`). C06 must therefore supply a **volume-uniform transfer trace-norm or trace-power** bound, not only the single-plaquette expectation constant `η_N` (report values `η_{N_pos}=2.352×10^{-9},1.616×10^{-17},7.442×10^{-44},3.331×10^{-87}` at `β=10,20,50,100`; identified as the single-plaquette HS norm in report).
6. **Zero-free strips are strictly insufficient (`PROVED`/`COUNTEREXAMPLE` bundle).** Exact 2D SU(2) Wilson at `x=a_*` has `Z` entire, zero-free on `Re x>x_0=0.4865695…`, simple lowest level, yet fails `B°` by `3.667×10^{-11}` (report). report proves the sharp simple-spectrum tensor family with arbitrary prescribed strip width `w>0` and `q=a_*+ε` yet `X>c` for any `ε>0` by taking rank large (closing report OPEN item 3 negatively). report certifies exact rank-`d` witnesses (`d=3,ε=0.3`: `q=9.31085>a_*`, `d_B=8.61770<a_*`; `a_*+log2=9.70399949`, `a_*+log9=11.20807689`). report certifies a 16-state strictly positive Markov kernel with 15-state excited spectrum obeying gap/profile/higher moments/twists yet `M(1)/δ=1.2479724`. report gives the uniform-gap obstruction `E_1=…=E_R=m`, `R=⌈e^{ms}⌉`, where `d_edge=ms→∞` yet `d_B≤0<a_*` for all `s` (both `B°` and `(B_tun)` fail in the abstract box class).
7. **No actual 4D Wilson theorem/counterexample; exact missing input.** The unresolved step is a cutoff-uniform finite-box trace/multiplicity bound (`M_eff` or `S≤δ`) at one tuned box, equivalently `(U1)`/`(U2)` (`PROVED-CONDITIONAL` on `(P)` and gap+density; earlier working reports). All positive results here are finite algebra, lower-dimensional/solvable Wilson models, or free-field/gapped comparators.

---

## 1. Exact theorem package (`PROVED`)

### 1.1 Finite-box identity and implications
Let `R` be a positive self-adjoint trace-class transfer operator with normalized simple Perron eigenvalue `1`, spectrum `1=r_0≥r_1≥…>0`, box-time `M∈ℕ`, `b_j=r_j^M∈(0,1]`, `S_M=Σ_{j≥1}b_j`, `X_M=log Tr R^M=log(1+S_M)`. Then:
`X_M≤c ⇔ S_M≤δ ⇔ d_B:=−log S_M≥a_* ⇔ q_M−log M_eff≥a_*`, where `q_M=−M log r_1=−log b_1` and `M_eff=S_M/b_1=Σ_{j≥1}(r_j/r_1)^M`.
Proof: immediate from `e^c=1+δ` and monotonicity of `log`; `−log S_M=−log b_1−log(S_M/b_1)`. The normalization cancellation gives exact equivalence to the trace identity `X_{N,s}=log Tr R_{N,s}^{T_N}` of earlier working reports/report (quoted). The pinned `(B_tun)` equivalence is `QUOTE` v4 Thm 13(a) via report.

### 1.2 Exact margin, staircase, and necessary/sufficient criteria
Define `μ:=d_B−a_*=log(δ/S_M)`. Then `S_M=δe^{−μ}` and `q_M=a_*+log M_eff+μ`; `X_M−c=log((1+δe^{−μ})/(1+δ))`. In particular:
- `μ≥0` iff `B°`; `μ=0` is the exact boundary.
- `q_M≥a_*+log M_eff` is necessary and sufficient; the bare criterion `q_M≥a_*+ε` is equivalent to `B°` iff `log M_eff≤ε`.
- Staircase: `S_M≤δ ⇒ b_j≤δ/j ⇒ E_j≥(1/s)log(j/δ)` for every `j≥1`, and `N(E):=#{j:E_j≤E}≤δe^{sE}`.
- Gap+density: if `E_j≥m` and `N(E)≤Ae^{γE}` (`0≤γ<s`), then `S_s=∫e^{−sE}dN≤[A/(1−γ/s)]e^{−(s−γ)m}`, so `B°` holds if `(s−γ)m−log(A/(1−γ/s))≥a_*` (equivalently `sm≥a_*+log(A/(1−γ/s))`; earlier working reports).
- Rényi/purity sandwich (report): `1≤√R_2≤M_eff≤R_2≤R`, `R_2=S_M^2/Σb_j^2`; hence `a_*+½log R_2≤q_M^crit≤a_*+log R_2`, sharp at equal weights (upper) and one heavy state plus many vanishing states (lower); at fixed rank `R`, `M_eff≥R/[1+√((R−1)(R/R_2−1))]`.
- Attention to quantifiers: `(B_tun)` allows any fixed `t_0>0` and a box `T_0≤Nt_0`; the bare criterion at fixed box time and the fixed-`ε` criterion are strictly stronger/different (report/057; report; report).

### 1.3 No gap-only / no uniform-`ε` theorem (`PROVED` + `COUNTEREXAMPLE`)
For every `ε>0` choose `d>1+e^ε`; the symmetric strictly positive stochastic matrix `T_d(r)=rI+(1−r)J_d/d` (`r=e^{-(a_*+ε)/M}`) has eigenvalues `1` (simple) and `r` (multiplicity `d−1`), so `q_M=a_*+ε`, yet `X_M=log(1+(d−1)e^{−(a_*+ε)})=log(1+(d−1)(δe^{−ε}))>c` because `(d−1)e^{−ε}>1`. This is an entire/diagonalizable positive PF family for every fixed box time; it refutes any uniform fixed-`ε` edge criterion (report/055; report exact rational certificates). Allowing rank/time dependence defeats any criterion using only `τm_phys`: with `R` degenerate states at energy `m`, `q_M=τm` while `d_B=τm−log R`; choosing `R=⌈e^{ms}⌉` gives `q_M→∞` and `d_B≤0` (report).
The tensor-power and simple-spectrum strip families (report; report) further show that arbitrary zero-free strip width `w` and even simple spectrum do not bound `M_eff`; the exact 2D SU(2) Wilson tower gives a genuine reflection-positive gauge example at `x=a_*`.

---

## 2. Certified 2D SU(2) Wilson calibration (independent check)

**Tower (`PROVED` character expansion; `QUOTE` report/041/064, 2D_ANALOG, report/072).** On the principal-like 2D torus with spatial cycle `L=2Ns`, time `Ns`, `β_N=4N²/g²`, the exact gauge-invariant transfer eigenvalues are `λ_j=e_j(β)^{L}` (`j=0,1/2,…`), `e_j=a_j/(2j+1)`, `a_j=I_{2j}−I_{2j+2}=2(2j+1)I_{2j+1}/β` for `β=4N²/g²`; hence `Z_N(s)=Σ_{m≥0}e_m(β)^{2N²s²}` and `sE_m^{(N)}=−2N²s²\log(e_m/e_0)`. As `N→∞`, `sE_m^{(N)}→(x/3)m(m+2)`, `x=3g²s²/4=2σs²`, and `X_N(s)→X(x)=log Z(x)`, `Z(x)=Σ_{m≥0}e^{−x m(m+2)/3}`. Finite-`N` check of ours at `g²=1,s=3.5` (`x=9.1875`; `X_cont=0.000102305110608…`): `X_N=0.000095194224, 0.000100484037, 0.000101847101, 0.000102190436` for `N=4,8,16,32` (monotone, error `7.11×10^{-6},1.82×10^{-6},4.58×10^{-7},1.15×10^{-7}`, `O(N^{-2})` at fixed `g²,s`; independent of report's fixed-`σ` table which converges `O(N^{-4})`).

**Certified root (`PROVED` interval arithmetic).** Our `checks.py` implements outward-rounded rational/fixed-point intervals for `exp(−q)` (alternating Taylor with explicit remainder after reduction), `ln` (atanh series), and the finite-degree representation `Z(x)=1+t^3+t^8+t^{15}+t^{24}+t^{35}+…` with `t=e^{−x/3}` and geometric tail bound `t^{63}/(1−t^{17})`. It certifies: `Z(L)>e^c>Z(H)` for rational `L,H` with width `4.55×10^{-13}` around `x_B=9.010852611921107451523…`; `Z(a_*^{(hi)})>e^c`; and the shift/log-`M_eff` interval overlap. Exact identities:
`M_eff(x)=Σ_{m≥1}e^{−x(m(m+2)/3−1)}=1+e^{−5x/3}+e^{−4x}+…`, `log M_eff(x_B)=x_B−a_*` (since `e^{−x_B}M_eff(x_B)=δ`), `X(a_*)−c>0` because `M_eff(a_*)>1`.
Consequences: in this exact 2D Wilson gauge theory, `B°` holds iff `x≥x_B`, with explicit margin `x−x_B`; the bare edge criterion `x≥a_*` fails by `3.667×10^{-11}` in `X`; `M_eff(x_B)−1=3.00418995×10^{-7}=e^{−5x_B/3}(1+O(e^{−7x_B/3}))`; the zero-free half-plane boundary is `x_0=0.4865695…` (an earlier working report). This is **not** 4D Wilson; it is the exact solvable Wilson calibration requested by the campaign.

---

## 3. Quantitative fixed/slow-box obstruction in 4D (`PROVED` from quoted v4 Thm 10)

**Theorem.** Let `β≥264`, `c_0=β/2`, `ε=12(\log c_0+5.42)/c_0`, `T≥3`, and assume `16T^4ε≤3/32`. Then `1−r_1≤δ_T:=32T^2ε/(1−16T^4ε/3)`, and:
\[
T\delta_T\le\frac{6}{31T}\le\frac{2}{31},\qquad
\delta_T\le\frac{2}{93},\qquad
q_T=-T\log r_1\le\frac{T\delta_T}{1-\delta_T}\le\frac{186}{2821}=0.065934\ldots,
\]
\[
X_T\ge\log(1+(1-\delta_T)^T)\ge\log(1+1-T\delta_T)\ge\log\frac{60}{31}=0.660357\ldots>\frac1{8192}.
\]
Thus the edge-exponent shortfall is `a_*−q_T≥8.944918…`, and the trace exceeds `c` by at least a factor `60/(31e^c)=1.9352…`.

*Proof.* `QUOTE` v4 Thm 10 (`FIXEDBOX_ASYMPTOTICS` §2): under `16T^4ε<3`, `1−r_1≤32T^2ε/(1−16T^4ε/3)`. Since `16T^4ε≤3/32`, the denominator is `≥31/32`, so `δ_T≤(1024/31)T^2ε`; and `ε≤3/(512T^4)` gives `Tδ_T≤(1024/31)T^3ε≤(1024/31)(3/(512T))=6/(31T)`. For `T≥3`, `Tδ_T≤2/31` and `δ_T≤(Tδ_T)/T≤2/93`. Then `−T\log r_1≤−T\log(1−δ_T)≤Tδ_T/(1−δ_T)≤(2/31)/(91/93)=186/2821`. The trace bound follows from `Tr R^T=1+S_T` and the quoted lower bound `X_T≥\log(1+(1-\delta_T)^T)` (`FIXEDBOX_ASYMPTOTICS` Thm 2.2); `(1−δ_T)^T≥1−Tδ_T` by Bernoulli for `Tδ_T<1`. ∎

**AF-tuning window.** With the one-loop tuning `ℓ(β_N)=\log N+C(h)+o(1)`, `ℓ(β)=β/c_1−(51/121)\log(1+β/4)`, `c_1=11/(3π²)=0.371511…`, one has `β_N∼c_1\log N`, hence `ε(β_N/2)∼(24/c_1)\log\log N/\log N` and the theorem's window is
\[
T\le T_{\max}(N):=\Bigl(\frac{3}{512\,\varepsilon(\beta_N/2)}\Bigr)^{1/4}
=\Theta\!\Bigl(\Bigl(\frac{\log N}{\log\log N}\Bigr)^{1/4}\Bigr)=o(Ns)
\]
for every fixed `s>0`. Therefore: (i) every fixed lattice box and every slowly growing box (`o((\log N/\log\log N)^{1/4})`) is rigorously killed with the explicit constants above; (ii) the principal tuned box `T_N=Ns` is far outside this no-go zone, so this obstruction does not decide `(B_tun)` and no contradiction with the open status arises. Note the exact factor-16 correction to v4's condition (`16T^4ε`, not `T^4ε`; `FIXEDBOX_ASYMPTOTICS` §2) and the exact constants `6/31`, `186/2821`, `log(60/31)`.

---

## 4. 4D gapped/science benchmarks: `τm_phys` and `M_eff`

The campaign request "compute or tightly bound `τm_phys` and `M_eff`" is answered exactly in solvable 4D reflection-positive free massive gases (not interacting Wilson). On `(2s)^3×s`, for `g` real bosonic species of mass `m`, the exact normalized trace is
\[
X_g(\mu)=-g\sum_{n\in\mathbb Z^3}\log\bigl(1-e^{-\sqrt{\mu^2+\pi^2|n|^2}}\bigr),\qquad \mu=ms=\tau m_{\rm phys}.
\]
Our independent float/Decimal sum (shell cutoff `Nmax=18`, `k≤8`; tail negligible `≪10^{-15}`; cross-check report/085) solves `X_g(μ_*)=c`:

| `g` | `μ_*=τm_phys` | `M_eff=δe^{μ_*}` | `log M_eff=μ_*−a_*` | edge `q=τE_1` |
|---:|---:|---:|---:|---:|
| 1 | `12.2374530987` | `25.19387192` | `3.22660079` | `μ_*` (zero mode) |
| 3 | `13.4666961129` | `86.12879579` | `4.45584380` | `μ_*` (3 zero-mode states) |
| 6 (no zero mode, report) | `14.1997347831` | `252.71402365` | `5.53225851` | `√(μ_*²+π²)=14.54311082` |
| 2,4,7,8 (report) | `13.014485, 13.786589, 14.406749, 14.554336` | `54.80,118.60,220.50,255.57` | `4.0036,4.7754,5.3959,5.5435` | - |

All thresholds exceed the bare `a_*=9.0108523`; the discrepancy equals `log M_eff` exactly (for `g=1,3`, `q=μ_*` and `M_eff=δe^{μ_*}`; verify `12.2374530987−9.0108523115=3.2266007872=log25.19387192`). At `g=1, μ=a_*` (`q=a_*` exactly) one has `X_{scalar}(a_*)=2.042663×10^{-3}>16c` (report). This is the 4D multiplicity penalty: momentum-shell entropy (`M_{1p}=25.192314`, multi-particle `0.0015578`, report) is not optional. The massless free Maxwell obstruction (`X≥12[−log(1−e^{−π})]=0.530105>c` for every `T≥3`, `QUOTE` report/B_ALONG_TUNING) shows even local reflection-positive gauge dynamics can fail `(B_tun)` through unbounded secondary rank; the toron rotor drives `X→+∞` at small effective coupling.

---

## 5. Adaptive truncation-`B°` interface (C06 integration; `PROVED`)

**Theorem (trace-power marginal budget).** Let `A,B` be positive self-adjoint trace-class contractions on a Hilbert space with `‖A‖=‖B‖=1`, and let `M∈ℕ`. Then `|Tr(A^M−B^M)|≤M‖A−B‖_1`. If `X_B:=log Tr B^M≤c−Δ` (`Δ>0`) and `‖A−B‖_1≤ε_max(M,Δ)=e^c(1−e^{-Δ})/M`, then `X_A:=log Tr A^M≤c`.

*Proof.* `A^M−B^M=Σ_{k=0}^{M-1}A^k(A−B)B^{M-1-k}`; `|Tr A^k(A−B)B^{M-1-k}|≤‖A‖^k‖A−B‖_1‖B‖^{M-1-k}≤‖A−B‖_1`; sum gives `M‖A−B‖_1`. Then `Tr A^M≤Tr B^M+Mε≤e^{c−Δ}+e^c(1−e^{-Δ})=e^c`. ∎

**Sharpness.** For `A=diag(1,1−ε)`, `B=diag(1,1)`, `‖A−B‖_1=ε` and `|Tr A^M−Tr B^M|/ε=1−(1−ε)^M→M` as `ε↓0`; at `M=1000, ε=10^{-6}` the ratio is `999.5007` (our check). So no general trace-norm bound can remove the `M` amplification.

**Consumer table (`ε_max=e^c(1−e^{−Δ})/M`):**

| `M` | `Δ=10^{-4}` | `Δ=10^{-5}` |
|---:|---:|---:|
| `10^3` | `1.000072×10^{-7}` | `1.000117×10^{-8}` |
| `10^6` | `1.000072×10^{-10}` | `1.000117×10^{-11}` |
| `10^9` | `1.000072×10^{-13}` | `1.000117×10^{-14}` |

(All entries are computed in `checks.log` from `e^c(1−e^{−Δ})/M`; `e^{c}≈1.000122`.)

**Interface to C06.** report's exact additive single-plaquette majorant `η_N(β)=‖E_q−E_{q_N}‖_(L²)^*=(Σ_{n>N}(n+1)^2r_n(β)^2)^{1/2}` and the C06/report geometric ratio majorant (`r_{n+1}/r_n≤β/[2(n+2)]`, report tail `(I_{K+1}/I_1)^{n²}/(1−q^{n²})`) control only the **single-plaquette/class-function** block; report identifies `η_N=‖K_β−K_{β,N}‖_HS` for the central convolution operator. Reproducing the certified values at `N_pos(β)`: `η_N=2.352×10^{-9},1.616×10^{-17},7.442×10^{-44},3.331×10^{-87}` for `β=10,20,50,100`. For a 4D tuned box with time `M≈Ns` one needs a **volume-uniform transfer** `‖R−B‖_1` (or directly a positive trace-power/tail certificate). The table quantifies the requirement: a margin `Δ=10^{-4}` at `M=10^6` tolerates only `ε≤10^{-10}`, so a single-plaquette `η_N≈2.35×10^{-9}` (β=10,N=22) is already sufficient only up to `M~4×10^4`; one cannot substitute `η_N` for a 4D transfer norm. For the exact 2D SU(2) calibration, the truncation tail at `m≥7` is super-exponential (`e^{-x A_7}=3.58×10^{-82}` at `N=4`, report) and certified; the 2D table is unaffected. The 4D volume-uniform additive truncation lemma remains the C06 target (`OPEN` for actual Wilson).

---

## 6. Red-team audit, conflicts, errata, consumer bridge

- **Constants audited.** `c=1/8192`; `δ=1.220777633837710765035197…×10^{-4}` (our rational interval width `<10^{-120}`; report width `<1e-82`); `a_*=9.010852311502157306090797…`; stale 12-dp `9.010852311503…` (off `8.4×10^{-13}`) rejected by report mutation suite. Our independent certified `x_B` bracket and shift agree with report/072/075/084 to all quoted digits; `X(a_*)−c=3.6670020788×10^{-11}>0` consistent.
- **Erratum confirmed.** report §4.2's 2D lattice table (and its submission) used the wrong `c_m=2mI_m/β`, with spurious crossing `β_t=2.446918…`; the exact coefficient is `c_k=2I_k(β)/β` (report/064/053, report), so `β_B(16)=43.11216717…` and no crossing exists (`I_2/I_1<1` for all `β>0`). Our 2D finite-`N` check uses the exact `I_{m+1}/I_1` ratio and agrees with the corrected continuum tower. No surviving claim uses the old table.
- **Quantifier audit.** (i) `(B_tun)` is existential in `t_0`; the report two-state toy and fixed-`c` report sequence actually satisfy `(B_tun)` (take `t_0` large); only the single β-dependent family `h=e^{-β}/(1+β)` and dimension-growing `d_N=2^N` families fail for every `t_0` (report/057). (ii) A fixed-box proof is impossible (`v4 Prop 108/Thm 10`; our quantitative version §3). (iii) A zero-free strip, even maximal/entire half-plane + simple spectrum, does not imply `B°` (§1.3, §2). (iv) Truncated `X_N` is not monotone in cutoff and not an upper bound; the tail/positivity certificate is required (report).
- **Conflicts resolved.** P1/075/084 all identify the same exact 2D threshold and constants (within certified intervals); our independent root uses a different rational-interval method (Taylor/fixed point vs P1 Bessel positive series and report dyadic engine), so agreement is genuine replication. report's general strip family closes the report OPEN item negatively; report's purity chain and report's uniform-gap family are consistent with the master identity and sharpen the obstruction ledger. No actual-Wilson claim is upgraded.
- **Consumer bridge.** (I) mass-gap route `B°/(B_tun)`: exact identity gives the sole target `S_M≤δ` / `q_M−log M_eff≥a_*`; our §3 kills fixed/slow boxes with explicit constants; §5 states the exact truncation budget needed from C06/C02. Under `(P)_s` plus a uniform gap+density hypothesis at one box, the conditional margin in §1.2 closes `B_tun` (`PROVED-CONDITIONAL` on `(P)_s`+density; open). (II) Smith `E` via MAC(2)/`B_ALONG_TUNING` (`QUOTE`): any proved `(B_tun)` with uniform quantifiers feeds the existence chain; none is proved here. (III) Zero-free/Herglotz and adaptive truncation consumers: zero-free strips are retired as a substitute for `M_eff`; C06 must deliver the volume-uniform transfer-norm `ε_max` bound, not merely single-plaquette `η_N`. (IV) 2D/0+1D calibrations (`report/085`) test the exact identity and tail engine but do not transfer a 4D gap.
- **Labels (exact).** `PROVED`: identity/margins/staircase/Rényi sandwich; fixed/slow-box `q_T,X` bounds; truncation trace-power theorem and sharpness; 2D exact tower identities/interval certificates (spectrum quoted from report); `COUNTEREXAMPLE` abstract equal-gap/tensor/strip/Markov-kernel/uniform-gap families, 2D Wilson bare-criterion failure, 4D free Maxwell (quoted), fixed/slow-box trajectories; `NUMERICAL`: 2D finite-`N` Bessel table, free massive boson thresholds/`M_eff`, `β=10,20,50,100` truncation values; `PROVED-CONDITIONAL`: actual-Wilson implication under `(P)`+gap+density; `OPEN`: actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, `E`, mass gap, and volume-uniform 4D additive truncation. No top-tier/a breakthrough; Clay problem remains **OPEN**.

---

## 7. Reproducibility

`checks.py` (pure stdlib `fractions`/`decimal`/`math`; deterministic; no file reads) → `checks.log` **30 PASS / 0 FAIL** (exit 0). Sections: (1) rational-interval constants `c,δ,a_*` and comparison `a_*<13log2`; (2) certified 2D heat-kernel root bracket `x_B`, shift/`M_eff` certified overlap, and `X(a_*)>c`; (3) exact spectral entropy identity on rational spectra; (4) tensor-power, equal-gap, and growing-dimension counterexamples; (5) finite-`N` 2D SU(2) Bessel convergence at `s=3.5,g²=1` (`N=4,8,16,32`); (6) free massive scalar `g=1,3` roots and `M_eff/`shift identity; (7) v4 fixed/slow-box rational constants (`q_T≤186/2821`, `X≥log(60/31)`); (8) truncation-margin table and linear-`M` sharpness. Reproduce: `python3 checks.py` (≈10 s on the campaign host). No third-party packages, no network, no writes outside this slot; `the public repository` untouched.

**Final one-line status.** On the tuned box the exact criterion is `q_T≥a_*+log M_eff`; 2D SU(2) Wilson certifies the multiplicity shift `3.0041895×10^{-7}` and deltas the bare criterion, 4D free massive gases put `τm_phys` above `a_*` by `log M_eff` (`12.24-14.55`), fixed/slow boxes are rigorously killed (`q_T≤0.0659`, `X≥0.6604`), and adaptive truncation needs a volume-uniform trace-norm budget `ε≤e^c(1−e^{−Δ})/M`; actual 4D SU(2) Wilson `(B_tun)`/mass gap remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
