# report - C05 P3: strip-entropy independence and the exact 2D SU(2) Wilson tuned box

**Slot:** report (Campaign C05, Proof/Breach 3) · **Wave:** report · **Date:** 2026-12-23

**Scope in one line.** Two new results for the C05 gap: (A) a sharp analytic-PF counterexample proving zero-free-strip width carries **no** control over spectral entropy/effective multiplicity even with **simple spectrum**, and (B) an exact, interval-certified evaluation of the **actual 2D SU(2) Wilson** tuned box (phase transition at `β_n/n²`, thresholds, multiplicity shift, `τm` exponent), plus an erratum to the 2D lattice table of report and integration of the C06 geometric tail majorant. Actual 4D SU(2) Wilson `B°/B_tun` remains `OPEN`; nothing here is a 4D Wilson proof.

---

## 0. Verdict at a glance

1. **Strip-width/entropy trade-off: NO trade-off exists in the analytic PF class (Theorem A, `PROVED`).** For every strip half-width `w>0`, every `q>0`, and every `r≥1` there is an entire `2^r×2^r` transfer family `T(β)=⊗_{j=1}^r T_2(q_j;β,κ)` (`κ=π/(2w)`, `q_j=q(1+η2^{-j})`, `0<η<1`) that is symmetric, entrywise strictly positive for real `β` (primitive), has **simple spectrum** for every real `β`, has `Z_N=∏_{j=1}^r(1+e^{-Nq_j e^{-κβ}})` zero-free in the **maximal** strip `|Im β|<w` with zeros on both boundary lines for every `N`, and at the tuned point `β_N=(1/κ)\log N` has `q_N:=-N\log(\lambda_1/\lambda_0)=q_{\min}=q(1+η2^{-r})` while `X_N=Σ_j\log(1+e^{-q_j})`. For any prescribed `ε>0`, tune `q` so `q_{\min}=a_*+ε`; choosing `r` large makes `X_N>c`, i.e. `B°` fails with **arbitrarily large** margin while the edge criterion holds with margin `ε`, the spectrum is simple, and the zero-free strip has arbitrary prescribed width `w`. This closes report OPEN item 3 in the **negative**: no strip-width→`M_eff`/entropy inequality exists; even “maximal strip + simple spectrum + any fixed ε” cannot imply `B°`. (At fixed `N`, `(B_tun)` still holds for this family by taking `T_0=τN` with `τ` large; the obstruction is exactly to closing the canonical tuned box `B°`, not to the existential `t_0` quantifier.)
2. **Exact 2D SU(2) Wilson tuned box (Theorem B, `PROVED-CONDITIONAL` on standard uniform Bessel Debye bounds; finite-n rows interval-`PROVED`).** With the exact 2D torus partition function `Z_{n,T}(β)=Σ_{k≥1} c_k(β)^{nT}`, `c_k=2I_k(β)/β`, the square-box normalized trace is `X_n(β)=log Σ_{k≥1}(I_k(β)/I_1(β))^{n²}`, edge exponent `E_n=n²\log(I_1/I_2)`, and `M_eff=S_N/(I_2/I_1)^{n²}`. Along any tuning `β_n>0`, `(B_tun)` holds iff `limsup_n β_n/n²<∞`. The threshold limit is `C_B=lim_n β_B(n)/n²=0.16646593442395...` solving `Σ_{k≥2}e^{-(k²-1)/(2C_B)}=δ`, giving `E_∞=3/(2C_B)=9.010852611921107...=a_*+3.00418950145×10^{-7}` and `x_B=3/(2C_B)=9.010852611921...` (matching report's heat-kernel value `9.0108526119`). Thus the exact tuned-box edge threshold exceeds `a_*` by exactly `log M_eff(x_B)`, with leading term `e^{-5/(2C_B)}=3.00418995×10^{-7}`. Finite-n thresholds are certified in outward-rounded intervals: `β_B(4)=3.01348235075...`, `β_B(8)=11.1388160962...`, `β_B(16)=43.1121671745...`, with `E_n-a_*→3.00419×10^{-7}` and exact identity `E_n=a_*+\log M_eff` verified in every row.
3. **Erratum to report §4.2 (`COUNTEREXAMPLE` to its 2D lattice table).** report used the refuted normalization `c_m=2mI_m/β` (the E360-05 error): the exact `c_k=2I_k/β` satisfies `c_1>c_2>...`, so its level crossing `β_t=2.446918...` solving `I_1=2I_2` is not a crossing of the exact transfer spectrum (`I_2/I_1=1/2` there; `c_2/c_1=I_2/I_1<1` for all `β>0`). Its table `β_n-β_t` and “exact 2D lattice threshold” numbers should be discarded; the exact `β_B(16)≈43.1122`, not `β_t+O(1/n²)`. report's continuum heat-kernel `x_B` and report/E360-05's exact formula remain consistent.
4. **C06 integration and certification.** The interval computation uses the positive Bessel series plus the C06/report/410 geometric ratio tail majorant `I_{k+1}/I_k≤β/[2(k+1)]`, giving `tail≤(I_{K+1}/I_1)^{n²}/(1-q^{n²})`, `q=β/[2(K+1)]`. It is outward-rounded in `ivcore.py`, deterministic, and verifies 44/44 assertions including all table brackets, tail enclosure (bound/actual `1.01-1.02`), asymptotic `log(I_1/I_k)=(k²-1)/(2β)+O(β^{-2})`, and the report counterexample. Actual-4D non-Wilson uniformity (ULBL) is not supplied by this single-plaquette/2D truncation.

---

## 1. Theorem A: zero-free strip width is independent of entropy/effective multiplicity

**Setting.** Let `c=1/8192`, `δ=e^c-1`, `a_*=\log(1/δ)=9.01085231150215730609...`; for a positive self-adjoint normalized transfer family `R(β)` with eigenvalues `1=λ_0≥λ_1≥...`, `Z_N=Tr R^N=1+S_N`, `X_N=\log Z_N`, `q_N=-N\log λ_1`, `M_eff=S_N/λ_1^N`, the exact identity `X_N≤c ⇔ S_N≤δ ⇔ q_N-\log M_eff≥a_*` holds (report).

**Theorem A (`PROVED`).** Fix any `w>0`, any `q>0`, any integer `r≥1`, and any `η∈(0,1)`. Put
```
κ := π/(2w),   q_j := q (1 + η 2^{-j})  (j=1,...,r),
r_j(β) := exp(-q_j e^{-κβ}),   T_j(β) := 1/2 [[1+r_j(β), 1-r_j(β)],[1-r_j(β), 1+r_j(β)]],
T(β) := T_1(β) ⊗ ... ⊗ T_r(β)  ∈ M_{2^r}(C).
```
Then:
1. `T(β)` is entire in `β`, symmetric, entrywise strictly positive for every real `β` (hence primitive), and has `2^r` distinct positive eigenvalues `λ_S(β)=exp(-Q_S e^{-κβ})` indexed by `S⊂{1,...,r}`, `Q_S=Σ_{j∈S}q_j` (with `λ_∅=1`). Thus the spectrum is **simple** for all real `β`.
2. `Z_N(β)=Tr T(β)^N=∏_{j=1}^r (1+e^{-Nq_j e^{-κβ}})`. Its zeros are exactly
```
β = (1/κ)[ log(Nq_j/(π|2m+1|)) ± i π/2 ],   j=1..r, m∈Z,  mod 2πi/κ.
```
Hence `Z_N` is zero-free in the **maximal uniform strip** `|Im β|<w`, with zeros on both boundary lines `Im β=±w` for every `N`.
3. Along the tuned sequence `β_N=(1/κ)\log N`:
```
q_N=-N\log(\lambda_1/\lambda_0)=q_{\min}:=q_r=q(1+η2^{-r}),
X_N=Σ_{j=1}^r \log(1+e^{-q_j}),   M_eff=(∏_{j=1}^r(1+e^{-q_j})-1)/e^{-q_{\min}}.
```
4. For every `ε>0` there are `q,η,r` with `q_min=a_*+ε` and `X_N>c` (hence `B°` fails and `M_eff>e^ε`), while `T` satisfies all properties 1-2 with arbitrary preselected strip width `w`. In particular no function of the maximal zero-free strip width `w` can bound `M_eff`, `\log M_eff`, or decide `B°` in the analytic PF class; nor can `w`, simplicity, and a fixed edge margin `ε>0` together imply `B°`.

**Proof.** Each `T_j(β)` is entire, symmetric, has eigenvalues `1,r_j(β)` and positive entries `(1±r_j)/2>0` for real `β` (since `0<r_j<1`). Kronecker products preserve entire dependence, symmetry, and entrywise positivity; a strictly positive matrix is primitive, so Perron-Frobenius applies. Eigenvalues of a tensor product multiply: `λ_S=∏_{j∈S}r_j=exp(-Q_S e^{-κβ})`. Distinctness of `Q_S`: if `q_j=q(1+η2^{-j})`, then `Q_S=q|S|+qη Σ_{j∈S}2^{-j}`. The finite binary sums `Σ_{j∈S}2^{-j}` are distinct for distinct `S` (binary expansion uniqueness), and if `|S|≠|S'|` then `|q(|S|-|S'|)|≥q` while `|qη(Σ2^{-j}-Σ2^{-j'})|<qη<q`, so no collision. For the trace, expand the tensor power product over independent subsets `S`: `Tr(T^N)=Σ_S λ_S^N=Σ_S ∏_{j∈S}r_j^N=∏_j(1+r_j^N)`. Zeros occur iff some factor `1+e^{-Nq_j e^{-κβ}}=0`, i.e. `Nq_j e^{-κβ}=iπ(2m+1)` for some integer `m`; taking modulus/argument gives the displayed zeros and shows `|Im β|=π/(2κ)=w` mod `π/κ`. At `β_N=(1/κ)\log N`, `e^{-κβ_N}=1/N`, so `Nq_j e^{-κβ_N}=q_j`; the largest nontrivial eigenvalue of `R(β_N)` is `e^{-q_min/N}`, so `q_N=q_min`, and `Z_N(β_N)=∏(1+e^{-q_j})`; the formula for `M_eff` is immediate. For any `ε>0`, set `η=1/2` and `q=(a_*+ε)/(1+2^{-r-1})` so `q_min=a_*+ε`; each `q_j∈[q_min, q(1+1/4)]`, so `X_N≥r\log(1+e^{-q(1+1/4)})→+∞` as `r→∞`; choose `r` large enough that `X_N>c`. Then `S_N=e^{X_N}-1>δ`, so `B°` fails, and `q_min-\log M_eff=-\log S_N<a_*` gives `M_eff>e^{q_min-a_*}=e^ε`. ∎

**Checks / examples (`checks.py` R1.1-R1.10).** Exact Fraction subset-sum distinctness for `r=6` (minimum gap `1/640`); explicit 8×8 tensor matrix for `r=3` symmetric with minimum entry `7.5454×10^{-3}>0`; trace identity verified to `<10^{-11}` for `N=1..6`; zeros on boundary `w=0.7,1.2,π/2,2.0` have residual `<6.1×10^{-16}`. Tuned failure examples: `q=a_*+0.5`, `r=2` gives `q_min-a_*=0.523777`, `X_N-c=2.0834×10^{-5}>0`, `M_eff=1.977`; `q=2a_*`, `r=8192` gives `q_min≈2a_*`, `X_N-c=1.2294×10^{-8}>0`, `log M_eff=9.011` (excess `≈a_*`). Simple spectrum: distinct subset sums verified.

**Scope / edge cases.** This is a theorem in the abstract analytic PF/positive-transfer class (not a Wilson construction). It cleanly separates two claims: (i) `zero-free strip ⇒ B°/edge` is already refuted by the 2-state family report §3.3; (ii) new here, even the **combination** “arbitrary strip width + simple spectrum + edge margin `a_*+ε` with arbitrary `ε`” fails to control `M_eff`/`B°`, closing the report OPEN strip-entropy trade-off negatively. At fixed `N`, `X_N(T_0)=Σ_j\log(1+e^{-q_j T_0/N})→0` as `T_0/N→∞`, so `(B_tun)` is satisfied by taking a fixed `t_0` large enough; the family is not a counterexample to `(B_tun)`.

---

## 2. Theorem B: exact 2D SU(2) Wilson tuned box and certified thresholds

### 2.1 Exact transfer data (`PROVED`)

Let `f(g)=e^{β\cosθ(g)}=Σ_{j≥0} d_j c_j χ_j`, `d_j=j+1=k`, `c_j=2I_{j+1}(β)/β`. Character orthogonality and the SU(2) commutator integral `∫χ_j([U,V])dUdV=1/d_j` give the exact torus partition function (an earlier working report eq. (1.1); an earlier working report E360-05)
```
Z_{2,n}(β) = Σ_{k≥1} c_k(β)^{n²},    c_k(β):=2 I_k(β)/β.
```
On a spatial cycle of length `n` with temporal extent `T`, gluing the transfer matrix gives `Z_{n,T}(β)=Σ_{k≥1} c_k(β)^{nT}`, so the normalized transfer ratios are `(c_k/c_1)^n=(I_k/I_1)^n` and, for temporal step `T`, normalized trace `Σ_{k≥1}(I_k/I_1)^{nT}`. In particular for the square `n×n` box (`T=n`):
```
X_n(β) = log Σ_{k≥1} (I_k(β)/I_1(β))^{n²} = log(1+S_n),
S_n = Σ_{k≥2}(I_k/I_1)^{n²},   r_1=(I_2/I_1)^{n²},
E_n := -n² log(I_2/I_1)=n² log(I_1/I_2),   M_eff(n,β):=S_n/(I_2/I_1)^{n²}=Σ_{k≥2}(I_k/I_2)^{n²}.
```
`I_k>I_{k+1}>0` for real `β>0,k≥1`, so `c_k` is strictly decreasing in `k`: the vacuum is `k=1` and there is **no real level crossing** `c_2=c_1`. Exact B° criterion: `X_n≤c ⇔ S_n≤δ ⇔ E_n-\log M_eff≥a_*`.

### 2.2 Tuned-box phase transition (`PROVED-CONDITIONAL` on standard uniform Bessel Debye bounds)

**Theorem B.** Let `β_n>0` be any sequence; write `C_n:=β_n/n²`. In a pinned box of spatial size `n` and temporal extent `T_0=τ n` (`3≤T_0≤nt_0` allowed by `(B_tun)`), put
```
X_n(τ,β_n)=log Σ_{k≥1}(I_k(β_n)/I_1(β_n))^{τ n²}.
```
Then:
1. If `C_n→C∈(0,∞)`, then for every fixed `τ>0`,
```
X_n(τ,Cn²) → X_∞(τ,C) := log Σ_{k≥1} exp(-τ(k²-1)/(2C)).
```
2. `(B_tun)` holds along `β_n` iff `limsup_n β_n/n² < ∞`.
3. The square-box threshold `β_B(n)` (the crossing `X_n(β)=c`) satisfies `β_B(n)/n²→C_B`, where `C_B` is the unique positive solution of
```
Σ_{k≥2} exp(-(k²-1)/(2C_B)) = δ,
```
and
```
E_∞ := 3/(2C_B) = 9.010852611921107451523... = a_* + 3.004189501454...×10^{-7},
M_eff,∞ := Σ_{k≥2} exp(-(k²-4)/(2C_B)) = 1 + 3.004189952712...×10^{-7},
E_∞-a_* = log M_eff,∞,   x_B := 3/(2C_B)=9.010852611921107...  (matches report x_B=9.0108526119).
```
4. The exact 2D `τm` exponent at aspect `τ`: `T_0 Δ_lat = τ n² log(I_1/I_2) → τ E_∞=3τ/(2C_B)`; `(B_tun)` succeeds for bounded `C_n` by choosing `t_0` large enough so `Σ_{k≥2}e^{-t_0(k²-1)/(2C_n)}≤δ` uniformly, and fails for `C_n→∞` because the `k=2` term alone tends to `1` (`X_n≥log 2>c`).

*Proof sketch.* For fixed `k`, the standard Debye/saddle expansion `I_k(β)=e^β/√(2πβ)(1-(4k²-1)/(8β)+O(β^{-2}))` gives `log(I_1/I_k)=(k²-1)/(2β)+O(k⁴/β²)`; with `β=Cn²` and exponent `τn²` this yields (1), uniformly on finite `k` windows, and the geometric ratio bound of §3 controls the `k`-tail. For (2): if `C_n→∞`, every `τ≤t_0` gives `τ n² log(I_1/I_2)=τ·3/(2C_n)(1+o(1))→0`, so `S_n≥(I_2/I_1)^{τn²}→1` and `X_n≥log2>c`. If `C_n≤B`, monotonicity of ratios and the uniform Debye bound give for `k≥2` `(I_k/I_1)^{τn²}≤e^{-τ(k²-1)/(2B)}(1+o(1))`, so choosing `τ=t_0` large makes `S_n≤δ` eventually. (3)-(4) follow by monotonicity of `C↦X_∞(τ,C)` and solving at `τ=1`. ∎

### 2.3 Certified finite-n table (`PROVED` by outward-rounded intervals)

`checks.py` uses positive-series Bessel intervals with the C06 geometric ratio tail; brackets have width `2×10^{-11}` and every sign comparison is directed-rounded. The identity `E_n=a_*+\log M_eff` is verified in each row to `<2×10^{-13}`.

| `n` | certified bracket `β_B(n)` | `C_n=β_B/n²` | `E_n=n²log(I_1/I_2)` | `E_n-a_*` | `M_eff-1` |
|---:|---|---:|---:|---:|---:|
| 1 | `[0.0004882713111, 0.0004882713311]` | 0.000488271321 | 9.010933691711 | 8.1380e-5 | 8.1384e-5 |
| 2 | `[0.4235836551170, 0.4235836551370]` | 0.105895913782 | 9.010876784257 | 2.4473e-5 | 2.4473e-5 |
| 3 | `[1.6228937422001, 1.6228937422201]` | 0.180321526912 | 9.010857173434 | 4.8619e-6 | 4.8619e-6 |
| 4 | `[3.0134823507437, 3.0134823507637]` | 0.188342646922 | 9.010853621691 | 1.3102e-6 | 1.3102e-6 |
| 8 | `[11.1388160961871, 11.1388160962071]` | 0.174044001503 | 9.010852643659 | 3.3216e-7 | 3.3216e-7 |
| 16 | `[43.1121671744538, 43.1121671744738]` | 0.168406903025 | 9.010852613641 | 3.0214e-7 | 3.0214e-7 |

Continuum root (`NUMERICAL`, 80-digit Decimal): `C_B=0.166465934423956919316799...`; `E_∞=9.010852611921107451523...`; `M_eff,∞-1=3.004189952712...×10^{-7}` vs leading `e^{-5/(2C_B)}=3.004189950491...×10^{-7}`. Tuned convergence `X_n(τ=1,C n²)→X_∞(1,C)` checked at `C=0.2,0.5,1.0` for `n=4,8,16`.

### 2.4 Erratum: report §4.2 used the wrong 2D normalization

report §4.2 writes `Z_{2,n}=Σ c_m^{n²}` with `c_m=2mI_m/β` (the `(d_m c_m)` vs `c_m` error already refuted in report §1/E360-05). Consequences:
- exact `c_k=2I_k/β` is strictly decreasing, so `β_t=2.446918...` solving `I_1=2I_2` is **not** a transfer-level crossing; at that `β_t`, `I_2/I_1=1/2` (exactly, by definition of `β_t`), so exact `c_2/c_1=0.5<1`; wrong ratio `2I_2/I_1=1` is an artifact.
- its table `β_n-β_t` (`n=4:9.58`, `n=8:0.624`, `n=16:0.134`, `n=32:0.0325`) and claimed crossing `β_t`/`β_t+O(n^{-2})` do not describe exact 2D Wilson: exact `β_B(16)=43.112167...`, `β_B(8)=11.138816...`. The “pinch” statements resting on `I_1=2I_2` are withdrawn (`COUNTEREXAMPLE`).
- report's heat-kernel continuum value `x_B=9.0108526119` is unaffected and agrees with the exact lattice limit `x_B=3/(2C_B)=9.010852611921...` to `<1e-10`.

---

## 3. Adaptive truncation integration (C06) and reproducible certification

For the exact 2D sum, truncate at `K`:
```
S_{n,K}=Σ_{k=1}^K (I_k/I_1)^{n²},   tail <= T_K := (I_{K+1}/I_1)^{n²}/(1-q^{n²}),   q:=β/[2(K+1)]<1,
```
using the `PROVED` ratio bound `I_{k+1}/I_k≤β/[2(k+1)]` (report Lemma/report geometric majorant; derived from `I_{k+1}/I_k≤β/(2(k+1))`). `K=ceil(β)+4` suffices; checks verify the bound encloses the actual tail at `(β,K)=(10,12),(43,46),(67,70)` (bound/actual `1.011,1.023,1.027`). `besselI_iv` uses the positive power series with directed Decimal rounding, stops only after the next-term ratio is `<1/2`, and adds an explicit positive geometric tail bound; `ivcore.py` supplies all outward-rounded operations. This is the exact-model version of the C06 engine; it does **not** prove the non-Wilson 4D uniform large-cube tail (ULBL), which remains missing.

---

## 4. Red-team audit and consumer bridge

| Audit item | Verdict |
|---|---|
| Any claim “zero-free strip width bounds `M_eff`/spectral entropy” or “strip + simple spectrum + fixed `ε` ⇒ B°” | **`COUNTEREXAMPLE`**: Theorem A gives arbitrary `ε>0`, arbitrary `w>0`, simple spectrum, entrywise positive symmetric primitive, exact zeros on boundary. Closes report OPEN #3 negatively. |
| Claim “`(B_tun)` is refuted by Theorem A” | **False**: at fixed `N`, choose `T_0=τN` with `τ` large; `X(τ)→0`, so `(B_tun)` holds. The counterexample concerns B° at the canonical box / fixed `T_0=N`; do not overstate. |
| report §4.2 2D lattice table / `β_t=2.446918` | **`COUNTEREXAMPLE`** (wrong normalization); replace by §2 table and continuum `C_B`. report/E360-05 exact formula and report heat-kernel `x_B` survive. |
| Exact 2D phase transition `(B_tun)⇔limsup β_n/n²<∞` | **`PROVED-CONDITIONAL`** on standard uniform Bessel Debye ratio bounds; finite-n rows independently interval-`PROVED`. |
| Actual 4D SU(2) Wilson `B°/B_tun`/tuned-box `M_eff` | **`OPEN`**; no 4D Wilson theorem, no breakthrough claim is made, no Clay progress. The missing inputs remain uniform physical-box transfer-gap/multiplicity (`M_eff`) and non-Wilson ULBL; single-plaquette/2D tails do not supply them. |
| Constants / inherited checks | `a_*=9.010852311502157306090797389675917573914...` verified to 35+ digits; `δ=e^c-1`; `log(1+δ)=c` residual `2.6×10^{-100}`; float `log(1/δ)` matches to 1e-16; all tail/ratio/asymptotic checks pass (`44 PASS/0 FAIL`). |

**Consumer bridge (C02/C05/C06/report).** (i) Exact criterion `q_M-\log M_eff≥a_*` is the right B° target; Theorem A shows no analyticity/strip assumption can replace the entropy term; any proposed proof of B° at a tuned box must directly bound `S_M=Σ_{i≥1}λ_i^M` or prove `M_eff≤e^{q_M-a_*}`. (ii) The 2D exact model is a genuine Wilson benchmark: it calibrates the O(1) multiplicity shift `3.00419×10^{-7}`, the exact `C_B`, and the `τm` slope `3/(2C)`. (iii) C06's geometric tail lemma integrates cleanly in the 2D/exact setting and is reusable for certified Bessel sums; for actual 4D Wilson it remains conditional on the missing non-Wilson uniform tail. (iv) report `B_tun`/principal-box work should use `q_min=a_*+ε` only as a necessary condition and must not cite report's 2D table.

**External credit.** External sources are used only through the verified survey `the working archive`; none supplies a 4D weak-coupling input. Survey/context items (no files copied) include: an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (no licence, cite only), Shoal issues #8/#11, Smith Zenodo 24094979, One Cube/Hexagon `2610.00341v7` (CC-BY-4.0), v4 six-author `10.20944/preprints202611.1282.v4`, da Silva Zenodo 25508176 (MIT), Rémondière Zenodo 24287758 (CC-BY-4.0), Maloney Zenodo 24628312 (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0), Francescato 3D SU(2) `2612.00919v3/2612.03348v2` (CC-BY-4.0), Goldstein-Guevara `qed3-mass-gap` (Apache-2.0), rStation papers (AI-generated, no licence, cite only), Piazza-Shen `arXiv:2610.35286`. Internal read-only inputs: report/050/051/053/055/057, report, report, report, report, report; report OPEN #3, report exact 2D formula, report Lemma A/B.

**Reproduce.**
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py > checks.log   # TOTAL PASS=44 FAIL=0
```

---

## 5. Exact labels (single final statement)

- **`PROVED`**: Theorem A (entire symmetric entrywise-positive primitive tensor family; simple spectrum; maximal strip `w`; arbitrary `ε>0` B° failure with `q_min=a_*+ε`; no strip-width→entropy trade-off); algebra/constants and all finite-n interval brackets/identities in `checks.py` (44/44); the exact 2D formula and erratum arithmetic.
- **`PROVED-CONDITIONAL`**: Theorem B items 1-4 (2D tuned phase transition and continuum limit), conditional on standard uniform Bessel Debye ratio bounds; finite-n table itself is interval-certified.
- **`COUNTEREXAMPLE`**: report §4.2 2D lattice normalization/table (`β_t` solving `I_1=2I_2` as a claimed level crossing); any analytic-PF claim that zero-free strip width (even maximal) plus simple spectrum and fixed edge margin controls `M_eff`/B°.
- **`NUMERICAL`**: 80-digit continuum `C_B`, `E_∞`, `M_eff,∞` values and tuned convergence tables.
- **`OPEN`**: actual 4D SU(2) Wilson `B°/B_tun`, tuned-box `M_eff`/transfer ratios, non-Wilson ULBL, mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
