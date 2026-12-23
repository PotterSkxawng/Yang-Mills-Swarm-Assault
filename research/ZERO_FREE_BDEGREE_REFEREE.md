# report - R2 Referee/Replication: Opening 6 (Zero-free to B° criterion)

**Slot:** report · **Role:** R2 Referee/Replication · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every finite-algebra/analytic result below is explicitly separated from actual 4D SU(2) Wilson claims. **No actual-Wilson B°, E, or mass-gap step is proved or refuted here; all remain `OPEN`.**

---

## 0. Verdict card (referee/replication)

| Item | Verdict | Reason / locator |
|---|---|---|
| **Statement fidelity** | `PROVED` clarification / naming issue | Opening title “B-degree” is read as v4 `B°` (the principal-box thermal-trace bound `X_{(2T)^3}(T;β_N)≤1/8192`), equivalent along tuning to `(B_tun)` (`QUOTE` `B_ALONG_TUNING` (0.1), (1.1)). It is **not** a polynomial degree. The candidate criterion comes from report R5; it conflates the tuning/cutoff index `N` (in `β_N`) with the transfer-matrix power `T0` (B° only requires some `T0≤Nt0`). Repaired statements below separate them. (§1) |
| **Q1. Fixed-box exact law** | `PROVED` exact κ-identity | For a reflection-positive/self-adjoint nonnegative finite spectrum `1=r_0>r_1≥…≥r_{d-1}≥0`, `X_N=log(1+S_N)`, `S_N=Σ_{j≥1}r_j^N`, `R_N=r_1`, `κ_N=S_N/R_N^N∈[1,d-1]`: `X_N≤c ⇔ Ξ_N:=-N log R_N ≥ a_*+log κ_N`. Here `c=1/8192`, `δ=e^c−1=1.220777633836878×10⁻⁴`, `a_*=log(1/δ)=9.010852311502157…`. (§2, Theorem 1) |
| **Q1a. Two-state criterion `-N log(λ1/λ0)≥a_*+ε`** | `PROVED` (d=2, exact with ε=0) | For d=2, `κ_N=1`; `X_N≤c ⇔ Ξ_N≥a_*` exactly. No ε is needed for the implication; ε>0 is only a strict-margin convenience. (§2.1) |
| **Q1b. Multi-state naive criterion** | `COUNTEREXAMPLE` / `REFUTED` as stated | For d≥3, `κ_N` can be `m>1`; the correct exact threshold is `a_*+log κ_N`. Fixed `a_*+ε` fails for every `ε<log m` when the top excited level has multiplicity `m`. Sharp dynamic `3×3` symmetric strictly positive analytic family `T3(β)=r(β)I+(1−r(β))J/3`, `r=e^{-a e^{-β}}`, has `κ_N=2` for all N and at `β_N=log N` passes iff `a≥a_*+log2`. Uniform safe threshold is `a_*+log(d−1)+ε`, sharp (all d−1 excited equal). (§2.2-2.3) |
| **Q1c. Necessity without RP/positivity** | `COUNTEREXAMPLE` | Strictly positive primitive real circulant `T=(1−ρ)J/3+ρC` has `X_N=log(1+ρ^N(ω^N+ω^{2N}))≤0<c` at `N≡1,2 mod 3` while `Ξ_N=-N log ρ` can be arbitrarily small (`<a_*`). A negative subdominant eigenvalue similarly breaks necessity via sign alternation. Sufficiency via absolute values still holds with `+log(d−1)`. (§2.4) |
| **Q2. Does zero-free strip + PF + compact gap force `Ξ_N≥a_*+ε`?** | `REFUTED` | For every `a>0` and `d≥2`, `T_{d,a}(β)=(1−r)P_0+r(I−P_0)` with `r=e^{-a e^{-β}}` is entire, real symmetric strictly positive primitive, has maximal zero-free half-width `y_2=π/2` (d=2) or `y_d=arctan(π/log(d−1))` (d≥3), uniform complex spectral gap on every compact substrip, yet `Z_N=1+(d−1)e^{-Na e^{-β}}` and `X_N=log(1+(d−1)e^{-a})` along `β_N=log N`. For d=2 this is report's toy; for d=3 it fails B° whenever `a<a_*+log2`. Zero-free + PF + strip does **not** imply a quantitative edge exponent. (§3.2) |
| **Q2a. d≥3 zero-free strip width** | `PROVED` new exact zeros | For `T_{d,a}`, zeros are at `β=log(aN/√((log(d−1))²+(2k+1)²π²)) ± i arctan((2k+1)π/log(d−1))` (d≥3; d=2 limit gives `Re=log(aN/((2k+1)π))`, `Im=±π/2`). Hence the maximal zero-free strip for fixed N has half-width `y_d=arctan(π/log(d−1))<π/2` and shrinks to 0 as d→∞: the d=2 “maximal π/2 strip” does not generalise to multi-state families. (§3.2) |
| **Q2b. Slope phase diagram along `β_N=c log N`** | `PROVED` for `T_{d,a}` | B° at `β_N=c log N` is equivalent to `a N^{1−c} ≥ a_*+log(d−1)`. Thus `c<1` eventually passes for every `a>0`; `c=1` has threshold `a_*+log(d−1)`; `c>1` fails for every `a>0`. Actual Wilson one-loop dyadic tuning has `c_1=11/(3π²)=0.371511…<1`; the toy obstruction lives at the critical slope 1 (or faster), **not** at the actual one-loop slope. (§3.2, §4) |
| **Q3. Analytic PF 2×2/3×3 transfer classification** | `PROVED` replication; d≥3 converse `OPEN` | 2×2 holomorphic family on connected `Ω` with PF anchor: zero-free `Z_N` for all large N ⇔ uniform complex-β spectral separation on compacts ⇔ Joukowski `q=(tr T)²/det T−2` omits `[−2,2]`; then `Z_N≠0` for all `N≥1`. Forward (separation⇒zero-free, threshold `N>log(d−1)/γ`) holds all d. d≥3: generic converse under pairwise-distinct normalized moduli; without it false (`diag(1,ω,ω)`); full d≥3 under only real PF anchor remains `OPEN` (no error found in `ZERO_FREE_GAP_LEMMA`). (§3.1) |
| **Q4. Evaluation along actual Wilson tuning** | `OPEN` | `β_N=c_1 log N + O(log log N)`, `c_1=0.371511…`; strong-coupling/polymer ceiling `β_W≤0.3626/0.3637` is crossed at `N≈2.654`, so fixed strong-coupling bounds give zero asymptotic input. Weak-coupling free gluons give `X_free=2.9541≫1/8192`, toron rotor `X_tor∼(3/2)log β_W+3.103→∞`; no rigorous crossover gap/rank bound exists. Along tuning, the exact target is `sE_1^{(N,s)}≥a_*+log κ`, where `E_1=-N log(λ1/λ0)` and `κ` is the effective excited multiplicity; both are unknown for actual Wilson. No actual-Wilson counterexample is claimed. (§4) |
| **Replication status** | `NUMERICAL`/exact checks | `checks.py` reproduces all constants, the exact κ equivalence, thresholds, BTUN 15-state and R=10 counterexamples, the dynamic 3-state and circulant families, generalized toy zeros/strip widths/slopes, C8 zero counts, C1/C4/C5/C6, report fixed-r toy and `N_closure` values. All checks pass (`checks.log`: see §5). |
| **Errata / corrections** | minor | (i) `research/BTUN_ALGEBRA.md` line 154 prints `b_j=e^{-E_j}∈(1.66×10⁻⁵,3.36×10⁻⁵]`; actual `b_15=3.859443×10⁻⁶` (`E_15=12.464988`), not `1.66×10⁻⁵`; all headline `M(1)`/profile/moment/kernel numbers reproduce unchanged. (ii) Any dimension-free `a_*` threshold misapplies d=2 formula to d≥3; add `log κ`. (iii) report's `π/2` maximal strip is a d=2 statement only; for d≥3 equal weights it is `y_d<π/2`. (iv) R5 wording must distinguish tuning index N from transfer power T0. (§6) |
| **Bottom line** | No breakthrough / no top-tier/2; Opening 6 repaired and remains `OPEN` for Wilson | `-N log(λ1/λ0)≥a_*+ε` is exact iff in d=2, false as stated in d≥3/infinite-d, not forced by zero-free/PF/strip, and not evaluable along actual Wilson crossover with current rigorous inputs. |

---

## 1. Statement fidelity and exact conventions

### 1.1 What `B-degree` means; provenance (`QUOTE`/audit)

- Opening 6 of `NEXTGEN_SWARM_W37.md` is “Zero-free → B-degree criterion”; the report new-opening card **R5** (“Quantitative zero-free→`B°` criterion and effective closure gap”, sourced from report/078/080/082/333) is the operative statement. Here `B°` is v4's principal-box trace bound, not a polynomial degree.
- `QUOTE` `B_ALONG_TUNING` §1: along the weak-coupling SU(2) Wilson tuning `β_N`, normalized transfer operator `R_s` has eigenvalues `1=r_0≥r_1≥…≥0`,
  \[
  X_s(T;\beta_N)=\log\operatorname{Tr}R_s^T=\log\!\Big(1+\sum_{i\ge1}r_i(s)^T\Big),\qquad
  (\mathrm{B^\circ})\quad X_{(2T_0)^3}(T_0;\beta_N)\le \frac1{8192},
  \]
  with `(B_tun)`: `∃t0>0, N0: ∀N≥N0 ∃T0∈Z, 3≤T0≤Nt0, X_{(2T0)^3}(T0;β_N)≤1/8192`. Also `(M°)` uses `ψ=2X(T)−X(2T)≤1/4097`; `(M°)⇒(B°)` same box, `(B°)⇒(M°)` at `15T0` (`PROVED` in `B_ALONG_TUNING`).
- `QUOTE` report R5 target: “a minimal extra quantitative condition on β-dependent reflection-positive transfer families (maximal zero-free strip, compact-strip uniform gap, PF normalized) that implies `B°` along `β_N=log N`-type tuning; natural candidate `−N log(λ_1(β_N)/λ_0(β_N)) ≥ a_*+ε` (`=a N e^{-β_N}` for toy; at `β_N=log N` equals `a`), or excited trace/thermal trace control.”
- `QUOTE` report §3: the β-dependent 2×2 toy `T(β)` with `r=e^{-a e^{-β}}`, `Z_N=1+e^{-aNe^{-β}}`, zeros on `Imβ=±π/2`, `X_N=log(1+e^{-a})` at `β_N=logN`, failing B° for `a<a_*`.
- External survey `the working archive`: no external shortcut or new 4D weak-coupling result relevant to Opening 6; classic Osterwalder-Seiler/Balaban background only. We did not fetch external content for this slot.

### 1.2 Exact constants (`PROVED`; `checks.py` §1)

Let
\[
c:=\frac1{8192}=1.220703125\times10^{-4},\qquad
\delta:=e^c-1=1.220777633836878\ldots\times10^{-4},
\]
\[
a_*:=\log\frac1\delta=\log\frac1{e^{1/8192}-1}=9.010852311502157306\ldots .
\]
The frequently quoted `9.0108523115` is the correctly rounded 10-decimal value; the 80-digit Decimal computation gives `9.0108523115021573060907973896759…` (some prose writes `…311503`, a harmless `~8×10⁻¹³` last-digit rounding slip). Exact identity `log(1+δ)=c`.

For d-state equal top excited multiplicity `m=d−1`, the sharp threshold is
\[
a_*+\log(d-1):
\quad d=2:9.0108523115,\ d=3:9.7039994921,\ d=4:10.1094646002,\ d=5:10.3971466726,\ d=6:10.6202902239,\ d=7:10.8026117807.
\]
(`checks_summary.json` has d=2..10 to 30 digits.)

### 1.3 Quantifier fidelity issue in the candidate criterion (audit)

report R5 writes `−N log(λ_1(β_N)/λ_0(β_N)) ≥ a_*+ε`. In the toy `Z_N=Tr T(β_N)^N`, `N` is simultaneously the tuning index and the transfer-matrix power. In actual Wilson `(B_tun)`, `N` is only the scale/cutoff index in `β_N`; the allowed transfer power is any `T0∈[3,Nt0]`. For a fixed box `s=T/N`, write `T=Ns` and eigenvalues `r_j^{(N,s)}`; the candidate at `T0=T` is `−T log(r_1/r_0)=sE_1^{(N,s)}`, one specific choice of `T0` (`s=t0`). We keep `N` for cutoff/tuning and `T` for power below; where the report says `Ξ_N` it is the toy/transfer-power `N` or explicitly the tuned `T=N` specialization.

---

## 2. Exact B° criterion at one box: the κ-identity and its consequences

### 2.1 Theorem 1 (exact κ criterion; `PROVED`)

Let `T` be a real symmetric (or self-adjoint) `d×d` nonnegative matrix with simple Perron eigenvalue `λ0>0` and eigenvalues `λ0≥λ1≥…≥λ_{d−1}≥0`. Put `r_j:=λ_j/λ0∈[0,1)`, `S_N:=Σ_{j=1}^{d−1}r_j^N`, `R_N:=r_1` (if `r_1>0`),
\[
X_N:=\log\frac{\operatorname{Tr}T^N}{\lambda_0^N}=\log(1+S_N),\qquad
\kappa_N:=\frac{S_N}{R_N^N}\in[1,d-1]\quad(R_N>0).
\]
Then, for every integer `N≥1`,
\[
\boxed{\ X_N\le c
\iff S_N\le\delta
\iff \Xi_N:=-N\log R_N\ \ge\ a_*+\log\kappa_N\ }
\tag{2.1}
\]
and `Ξ_N−(a_*+logκ_N)=log(δ/S_N)`.

**Proof.** `Tr T^N=Σ_{j=0}^{d−1}λ_j^N=λ0^N(1+S_N)`; `X_N≤c⇔log(1+S_N)≤log(1+δ)⇔S_N≤δ`. Since `S_N=κ_N R_N^N`, `S_N≤δ ⇔ logκ_N+N log R_N≤logδ=−a_* ⇔ −N log R_N≥a_*+logκ_N`. `κ_N≥1` because `r_1=R_N` is one summand and `κ_N≤d−1` because all `r_j≤R_N`. ∎

**Remarks (`PROVED`).**
1. **d=2 / single excited level:** `κ_N=1`; `X_N≤c ⇔ Ξ_N≥a_*`. No `ε>0` is needed for the implication; `ε>0` is a margin. `r_1=0` gives `X_N=0<c` trivially.
2. **d≥3 sharpness:** if the top excited level has multiplicity `m` (e.g. `r_1=…=r_m=R_N`), then `κ_N≥m`; `Ξ_N≥a_*` with `ε<log m` fails. Conversely `Ξ_N≥a_*+log(d−1)` is sufficient for every d-state spectrum and sharp when all `d−1` excited eigenvalues are equal.
3. **Simple top excited level:** if `r_1>r_2≥…` with a fixed strict gap `r_2/r_1<1` and d fixed, then `κ_N=m+(r_2/r_1)^N+…→m`; if `m=1`, `logκ_N→0` and `a_*+ε` with any fixed `ε>0` becomes valid for all sufficiently large N. The obstruction to the naive criterion is either multiplicity `m>1` or a growing effective number of near-degenerate levels (infinite dimension/volume or tuning-dependent d).
4. **Infinite-dimensional trace-class:** if `T` is positive self-adjoint trace class with simple top `λ0`, `S_N=Σ_{j≥1}r_j^N<∞`, `R_N=sup_{j≥1}r_j=r_1`:
   - `κ_N=S_N/R_N^N` may be infinite (if `R_N=0`, `S_N=0`; if `R_N>0`, `S_N≤(Σ r_j)^N` finite but κ need not be bounded);
   - necessity of `Ξ_N≥a_*` still holds since `R_N^N≤S_N≤δ`;
   - sufficiency requires `κ_N≤e^ε` (effective-rank/tail bound), not merely a gap. The exact identity (2.1) still holds when `R_N>0`.
5. **Weakness of gap-only:** reading off the sharp spectrum from BTUN `15`-state and `R=10` examples below, gap alone can pass `a_*` by `~1.3` while `κ_N>1` makes `X_N>c`. Theorem 1 exactly quantifies the missing rank/entropy datum emphasized in `BTUN_ALGEBRA` §2-3.

### 2.2 Exact threshold tests and dynamic multi-state counterexample

- **d=2 exact equality (`NUMERICAL`, residual ≤10⁻¹⁵):** for `N=1,5,100`, `r=e^{-a_*/N}` gives `S_N=δ`, `X_N=c`, `Ξ_N=a_*`. `checks.py` verifies.
- **d=3 equal (`NUMERICAL`):** `r=e^{-(a_*+\log2)/N}` gives `S_N=2r^N=δ`, `X_N=c`, `Ξ_N=a_*+\log2=9.7039994921`.
- **Naive failure at `Ξ_N=a_*` (`PROVED`/`NUMERICAL`):** d=3 equal multiplicity, `r=e^{-a_*/N}` gives `S_N=2δ`, so
  \[
  X_N-c=\log(1+2\delta)-\log(1+\delta)
  =\log\frac{1+2\delta}{1+\delta}=\delta-\tfrac32\delta^2+O(\delta^3)>0,
  \]
  numerically `1.2205541316×10⁻⁴` (essentially `c`). For every `ε<log2`, `Ξ_N=a_*+ε` gives `S_N/δ=2e^{-ε}>1`; at `ε=log2` equality; at `ε>log2` pass.
- **Dynamic `3×3` counterexample (`PROVED` family/`COUNTEREXAMPLE` to naive criterion):** for real `r∈(0,1)`, set
  \[
  T_3(\beta)=r(\beta)I+\frac{1-r(\beta)}3\mathbf1\mathbf1^T,\qquad r(\beta)=e^{-a e^{-\beta}}.
  \]
  The entries are diagonal `r+(1−r)/3>0`, off-diagonal `(1−r)/3>0`; `T3` is symmetric strictly positive primitive, entire in β, eigenvalues `1` and `r` with multiplicity 2; `S_N=2r^N`, `κ_N=2` for every N; `Ξ_N=a N e^{-β_N}`. Along `β_N=log N`, `Ξ_N=a`, so `X_N≤c ⇔ a≥a_*+log2`. Taking `a=a_*+log2/2` violates the naive criterion margin and fails B° for every N, while `a=a_*+log2` hits equality and `a>a_*+log2` passes. (`checks.py` verifies entries, trace formula for N=1..5, and threshold logic.)
- **BTUN 15-state replication (`NUMERICAL` exact high precision; source `research/BTUN_ALGEBRA.md` §2.2, report):** with `s=1`, `m=9.5`, `Δ=3`, `c=1/2`, quantile energies `E_k=log(e^m+k/(cδ))`, `k=1..15`, we reproduce:
  - `E_1=10.300339905454718`, `E_15=12.464987610825447`;
  - `M(1)=1.523496793224873×10⁻⁴=1.247972399719936 δ`;
  - `b_1=e^{-E_1}=3.36216650558981×10⁻⁵`, `b_15=e^{-E_15}=3.85944328788568×10⁻⁶`;
  - `κ=M(1)/b_1=4.531294897774888`, `logκ=1.511007748046217`, `a_*+logκ=10.521860059548375`, deficit `E_1−(a_*+logκ)=−0.221520154093657`;
  - profile max `max_j j/(δ e^{E_j})=0.474219445979638`; `M(2)/δ²=0.166921701796766`; `M(3)/δ³=0.031819576673422`;
  - a strictly positive symmetric `16×16` kernel `B=11^T/16+Σ_{j=1}^{15}b_j q_j q_j^T` with Helmert basis reproduces the spectrum; our computed `min_entry` is in `checks.log` (≈0.06249), row-sum error `<10⁻¹²`.
  - **Erratum:** `BTUN_ALGEBRA.md` line 154 says `b_j∈(1.66×10⁻⁵,3.36×10⁻⁵]`; the true lower endpoint is `3.85944×10⁻⁶` (`1.66×10⁻⁵` would correspond to `E=11`). No headline number or conclusion changes.
- **R=10 equal-state replication (`PROVED`/`NUMERICAL`):** `b_j=δ/√10` (`j=1..10`): `κ=√10`, gap `−log b_1=log(√10/δ)=a_*+log√10=10.1621…`, `M(1)=√10 δ>δ`, `M(2)=δ²`. Realized by a strictly positive `11×11` kernel in the source; exact κ formula predicts failure (`checks.py`).

### 2.3 Exact finite-`N` Wilson translation (`PROVED` algebra; matches `BTUN_SPECTRAL` Lemma 1.1 / `BTUN_ALGEBRA` (0.1))

At cutoff `N`, fixed physical box time `s=T/N` (`T` integer power; eigenvalues `1=r_0^{(N,s)}>r_1≥…≥0` of `R_{N,s}`), define physical energies `E_j^{(N,s)}:=-N log r_j` and `b_j^{(N,s)}=e^{-sE_j}=r_j^T`. Then:
\[
X_{(2T)^3}(T;\beta_N)=\log\!\Big(1+\sum_{j\ge1}b_j^{(N,s)}\Big),\qquad T=Ns,
\]
and for `R:=r_1=e^{-E_1/N}`, `κ:=Σ_{j≥1}b_j/R^T=Σ_{j≥1}e^{-s(E_j-E_1)}≥1`:
\[
X_{(2T)^3}(T;\beta_N)\le\frac1{8192}
\iff \sum_{j\ge1}b_j\le\delta
\iff sE_1^{(N,s)}\ge a_*+\log\kappa .
\tag{2.2}
\]
Thus the opening's criterion at `T=N` (`s=1`) is the single-state gap condition `E_1^{(N,1)}≥a_*+ε`; it is necessary (`κ≥1`) but not sufficient unless the effective multiplicity satisfies `logκ≤ε`. This is exactly the finite-`N` form of `BTUN_SPECTRAL` §2/`BTUN_ALGEBRA` §2; our contribution is the exact κ equality and its dynamic multi-state sharpness.

### 2.4 Non-self-adjoint / phase / negative-eigenvalue necessity failures

- **Real strictly positive primitive circulant (`PROVED`/`COUNTEREXAMPLE`):** let `ω=e^{2πi/3}`, `C` the `3`-cycle permutation, `T=(1−ρ)J/3+ρC` (`0<ρ<1`). Entries are `ρ` on the cycle-shift positions and positive `(1−ρ)/3` elsewhere (strictly positive, primitive), eigenvalues `1, ρω, ρω²`, and `Z_N=1+ρ^N(ω^N+ω^{2N})`. For `N≡1,2 mod 3`, `ω^N+ω^{2N}=−1`, so `Z_N=1−ρ^N∈(0,1)`, hence `X_N=log(1−ρ^N)<0<c` for all `ρ∈(0,1)`, while `Ξ_N=−N logρ` can be made `<a_*` (e.g. `ρ=0.99,N=1`: `Ξ=0.01005`). Thus **B° does not imply `Ξ_N≥a_*` without self-adjoint positivity**. At `N≡0 mod3`, `Z_N=1+2ρ^N>1` and can fail. Sufficiency from absolute values remains valid: if `Ξ_N≥a_*+log(d−1)`, then `|S_N|≤δ`, so `|Z_N/λ0^N|∈[1−δ,1+δ]`.
- **Dynamic phase-locked family (`COUNTEREXAMPLE`):** take `ρ(β)=e^{-a e^{-β}}` in the circulant. Along `β_N=log N`, `ρ^N=e^{-a}`; for `N≡1,2 mod3`, `X_N=log(1−e^{-a})<0<c` while `Ξ_N=a=1<a_*` (at `a=1`), and for `N≡0 mod3`, `X_N=log(1+2e^{-a})>c`. So B° at tuned points can coexist with small `Ξ_N` purely by phase cancellation; this requires non-self-adjointness and is excluded by RP/self-adjoint positivity.
- **Negative subdominant eigenvalue (`PROVED` counterexample):** `T=[[a,b],[b,a]]` with `b>a>0` has eigenvalues `a+b>0`, `a−b<0`, entries positive primitive; for odd N, `Z_N/λ0^N=1−r^N∈(0,1)`, so `X_N<0<c` even with `|r|` close to 1 and `Ξ_N=−N log|r|<a_*`. In standard reflection-positive transfer matrices the spectrum is nonnegative, so this is outside the RP class but shows the necessity needs “nonnegative eigenvalues,” not merely “self-adjoint”.

---

## 3. Analytic PF classification: zero-free strips, spectral separation, and generalized toy

### 3.1 Two-state complete equivalence and multi-state boundary (`PROVED` replication of `ZERO_FREE_GAP_LEMMA` report)

We spot-checked the proofs and reproduced the exact numeric tests; no error found in `research/ZERO_FREE_GAP_LEMMA.md` (report).

**Theorem C/C1 (`PROVED`, 2×2):** Let `Ω⊂C` be connected open, `T:Ω→M₂(C)` holomorphic, `det T` not identically zero, with a strict-gap/PF anchor `β_*∈Ω` (`|λ_1(β_*)|<|λ_0(β_*)|`, e.g. real entrywise nonnegative primitive). Define `q(β)=(tr T(β))²/det T(β)−2`. Then equivalent:
- `(Z)` `Z_N(β)=Tr T(β)^N≠0` for all `β∈Ω` and all sufficiently large `N`;
- `(S)` uniform complex-β spectral separation on compacts: `λ0,λ1` globally holomorphic, `|λ1(β)|<|λ0(β)|` on Ω and `|λ1|≤e^{−γ_K}|λ0|` on each compact `K⊂Ω`;
- `q(Ω)∩[−2,2]=∅` (equivalently `q` omits the real segment; `q=ρ+ρ⁻¹`, `ρ=λ1/λ0`).
Moreover any of these implies `Z_N≠0` for all `N≥1` on Ω. `checks.py` reproduces: primitive family `T(β)=½[[2+β,2−β],[2−β,2+β]]` (eigenvalues `2,β`) has `Z_N=0` at `β=2e^{iπ/N}` and `|Z_N|/2^N≥1−0.95^N` on `|β|=1.9`; C8 `T=[[1,e^{10β}/3],[…]]` has exact zeros at `Imβ=±π/20`, counts `1,2,5,10` for `N=20,40,80,160` in `x∈[0,0.05]`, with scaled residuals decreasing to `~10⁻¹⁰` relative; real-axis `q∈[2.5,3.731]>2`, `|λ1/λ0|∈[0.2907,0.5]`. This confirms that **real-axis PF gap alone does not yield a fixed-width complex zero-free strip** (`COUNTEREXAMPLE`, Theorem C8).

**All-d forward (`PROVED`):** if `T` has holomorphic simple branch `λ0` with `max_{j≥1}|λ_j|≤e^{−γ}|λ0|` on compact `K`, then `Z_N≠0` and `|Z_N|≥|λ0|^N(1−(d−1)e^{−Nγ})` for every integer `N>log(d−1)/γ` (all `N≥1` when d=2). The threshold is sharp (C9: `diag(1,a,a)`, `a=2^{−1/N}e^{iπ/N}` gives `Z_N=0` at equality).

**d≥3 (`PROVED` generic / `OPEN` general):** the forward theorem holds all d. The converse under global holomorphic labelling and pairwise-distinct normalized moduli `|λ_j/λ_0|` is `PROVED` (Prop E, Rouché). Without that non-degeneracy it fails: the constant families `diag(1,ω)` (`Z_N=1+ω^N`, min modulus 1), `diag(1,ω,ω)` (`Z_N=1+2ω^N`, min modulus `√3`), `diag(1,i,−1)` (`Z_N=1+i^N+(−1)^N`, min modulus 1) are zero-free for all N with uniform margin and have **no** spectral gap (`COUNTEREXAMPLE`; `checks.py` reproduces min moduli `1,√3,1`; balanced `diag(1,ω,ω²)` gives 66 zeros for `1≤N<100`). The full d≥3 converse under only a real PF anchor remains **`OPEN`** (as stated in `ZERO_FREE_GAP_LEMMA` §4); we did not resolve it. Note `T_{3,a}(β)` of §3.2 violates no-tie (equal subdominant moduli) and its zero-free strip is strictly narrower than `π/2`, consistent with this boundary.

### 3.2 Generalized analytic positive family `T_{d,a}`: exact zeros, strip width, slope phase diagram

For `d≥2`, `a>0`, set `P_0=J/d` (`J=11^T`) and
\[
T_{d,a}(β)=r(β)I+(1-r(β))P_0,\qquad r(β)=e^{-a e^{-β}}.
\]
**Properties (`PROVED`):**
- Entire holomorphic in β; for real β, `0<r<1`, all entries `r+(1−r)/d>0` diagonal and `(1−r)/d>0` off-diagonal: symmetric strictly positive primitive; eigenvalues `1` (simple) and `r` with multiplicity `m=d−1`. For `d=2` this is report's symmetric two-state toy.
- `Z_N(β)=Tr T^N=1+(d−1)e^{-Na e^{-β}}` for all `N≥1, β∈C`.
- **Exact zeros:** for d=2, `β=log(aN/((2k+1)π)) ± iπ/2` (`k≥0`; matches report). For d≥3, `m=d−1`:
  \[
  β_{N,k}^{±}=\log\frac{aN}{\sqrt{(\log m)^2+(2k+1)^2\pi^2}}
  \ \pm\ i\arctan\frac{(2k+1)\pi}{\log m},\qquad k\ge0.
  \]
  (`checks.py` verifies |Z_N|<10⁻⁸ scaled residual for d=2..5, N=10,20,50, k=0..4.)
- **Maximal zero-free strip half-width:** for each N,
  \[
  y_2=\frac\pi2,\qquad y_d=\arctan\frac{\pi}{\log(d-1)}\quad(d\ge3),
  \]
  with zeros on `Imβ=±y_d` (k=0) and no zeros in `|Imβ|<y_d`; `y_d` decreases strictly to 0 as d→∞. (`checks.py`: for d=3..7, k=0 imaginary part equals `y_d`, higher-k zeros lie in `(y_d,π/2)`; grid sample inside `|Im|<y_d` has min |Z_N|≈0.606>0.) Thus the d=2 maximal `π/2` strip is not a multi-state theorem; in particular “maximal zero-free strip + PF + compact-strip uniform gap” does not even fix the strip width independent of d.
- **Compact-strip uniform complex gap:** on any compact `x∈[−M,M]`, `|Imβ|≤y<y_d`, `cos y>0`, so `|r(β)|=exp(−a e^{−x}\cos y)≤exp(−a e^{−M}\cos y)<1`; hence `(S)` holds on every compact substrip; but the bound degenerates as `M→∞` or `y↑y_d`, so no uniform-in-N edge exponent follows.
- **Tuning phase diagram:** along `β_N=c log N` (`c>0`), `r(β_N)^N=exp(−a N^{1−c})`, so
  \[
  X_N=\log\!\big(1+(d-1)e^{-aN^{1-c}}\big),\qquad
  \Xi_N=-N\log r(β_N)=aN^{1-c},
  \]
  \[
  \boxed{\ X_N\le\frac1{8192}\iff aN^{1-c}\ge a_*+\log(d-1)\ } \tag{3.1}
  \]
  for all N. Hence:
  - `0<c<1`: for every `a>0`, eventually `aN^{1−c}≥a_*+log(d−1)`; B° passes and `Ξ_N→∞`;
  - `c=1`: B° at all N iff `a≥a_*+log(d−1)`; `Ξ_N=a` constant; report/320's critical `a_*` is the d=2 case;
  - `c>1`: `Ξ_N→0`; B° fails for every `a>0`.
  `checks.py` verifies this for d=2,3,5 and slopes `c_1,0.5,1,1.2`, a=0.01,1,10. Along actual Wilson one-loop slope `c_1=0.371511<1`, this toy passes B° for every `a>0`, with threshold N roughly 33 (a=1,d=2), 5.0×10⁴ (a=0.01,d=2), 37.2 (a=1,d=3) - see `checks.log`. Thus the toy refutes zero-free⇒criterion abstractly at critical/faster tuning but is **not** an obstruction at the actual one-loop slope.

### 3.3 What the analytic PF classification implies for Opening 6 (`PROVED`/`OPEN`)

1. In d=2 with PF anchor, zero-free for all large N on a connected domain is equivalent to complex spectral separation there; on any fixed compact inside the domain, `Ξ_N≥Nγ_K→∞`, so the edge-exponent criterion and B° automatically hold with margin for large N once N is large enough. **Zero-freeness does not supply a rate along a tuning that leaves every compact** (`β_N→∞`); this is exactly why the toy can realize arbitrary `a` and why the open Wilson crossover is not addressed by the zero-free lemma.
2. In d≥3, equal-modulus/multiplicity configurations both reduce the zero-free strip width (`y_d`) and raise the exact threshold `a_*+logκ_N`. The no-tie hypothesis (G) of `ZERO_FREE_GAP_LEMMA` fails for the natural equal-weight family; full d≥3 converse under only real PF anchor is `OPEN`.
3. For the RP Wilson transfer operator at finite N, if one could prove `(S)` on a complex neighborhood of the tuned segment and a uniform spectral/effective-rank bound, the forward theorem plus (2.2) would give B°; but neither exists at weak coupling along tuning (`OPEN`).

---

## 4. Evaluation along actual Wilson tuning (`OPEN`; arithmetic `PROVED`/`NUMERICAL`)

### 4.1 Tuning relation and strong-coupling coverage

`QUOTE` `PRINCIPAL_BOX_ATTACK` §1.1 / `AF_UNIFORM` (3.7), `BTUN_SPECTRAL` §1.1: principal two-loop tuning with lattice spacing `a_N=1/N`, fixed physical box `(2s)^3×s` uses
\[
\ell(\beta_N):=\frac{\beta_N}{c_1}-\frac{51}{121}\log\!\Big(1+\frac{\beta_N}{4}\Big)=\log N+C(h)+o(1),\qquad
c_1=\frac{11}{3\pi^2}=0.3715110066885718\ldots,
\]
so `β_N=c_1 log N + O(log log N)`. For dyadic `N=2^k`, `β_k=s k+O(log k)` with `s=c_1 log2=0.2575118068331705…`. With the one-loop leading term (`C(h)` set 0 for crossing arithmetic), `β_N=0.3626` at `N=2.6538572603` and at `N=4` two-loop β=0.5347; all fixed strong-coupling/polymer windows (SU(2) `β_W≤0.3626/0.3637`, `(G2-rest)` `0.539`) are crossed at `N≈2.65-2.75`. Hence strong-coupling Bessel/polymer/character expansions contribute **zero asymptotic input** along `N→∞` along tuning (`PROVED` arithmetic; consistent with `B_ALONG_TUNING` §0.3, `BTUN_SPECTRAL` §1.1).
`checks.py` prints two-loop `β_N` at `N=2^k` (`k=1,2,4,8,16,32`): `0.2677,0.5347,1.0671,2.1269,4.2332,8.4178` (ratios to `c_1 log N` decline `1.039→1.022`).

### 4.2 Exact target at a fixed box and what is missing

From (2.2), at cutoff N and physical box `s=T/N` the opening's quantity with transfer power `T` is
\[
\Xi_T:=-T\log\frac{\lambda_1(\beta_N)}{\lambda_0(\beta_N)}=sE_1^{(N,s)},\qquad
X_{(2T)^3}(T;\beta_N)\le\frac1{8192}\iff sE_1^{(N,s)}\ge a_*+\log\kappa_{N,s},
\]
where `E_1^{(N,s)}=-N log r_1` is the lowest physical excitation energy in lattice units scaled by N, and `κ_{N,s}=Σ_{j≥1}e^{-s(E_j−E_1)}≥1` is the effective excited degeneracy/rank at scale `1/s`. Therefore:
- **`Ξ_T≥a_*+ε` is necessary** for B° when the subdominant spectrum is nonnegative (since `κ≥1`); it is **sufficient** only with `logκ≤ε` (uniform effective-rank bound) - or, in finite d, with `ε≥log(d−1)` (for d=2, no ε needed at all);
- **`(B_tun)`** is `∃t0>0, N0: ∀N≥N0 ∃T0∈[3,Nt0]` satisfying the exact inequality; the candidate with `T=T0` or normalized `s=t0` is one slice. The hard input is exactly `(Q1)-(Q4)` of `BTUN_ALGEBRA` §3.5 (`OPEN` for actual Wilson): short-time trace bound, two-time log-convex bounds, gap+short-time trace, or certified continuum spectrum `(P)`.

### 4.3 Known Wilson-side obstacles and what current bounds give

- **Free weak-coupling / toron obstructions (`QUOTE`/`PROVED` formulas from `AF_UNIFORM`, `X_PINNED_BOX`, `PRINCIPAL_BOX_ATTACK`):** massless free gluons on `(2s)^3×s` give `X_free=3X_ph=2.9541078…≫1/8192` with zero mass gap (`E_1=0`, so `Ξ_T=0<a_*`), and the constant-holonomy toron rotor gives `X_tor∼(3/2)log β_W+3.1034→+∞` at weak coupling. Thus any weak-coupling evaluation that ignores nonperturbative mass gap fails both `Ξ_T≥a_*` and B°.
- **Single-link Bessel ratios are not a transfer gap (`NUMERICAL`/analytic check):** expanding `I_2(β)/I_1(β)=1−3/(2β)+O(β^{-2})` (checks: at β=5 gives 0.71934 vs 0.700; β=10 gives 0.85419 vs 0.850). If one misidentifies this one-link character ratio with `λ1/λ0`, then along `β_N=c_1 log N`, `Ξ_N^{mock}≈3N/(2β_N)=3N/(2c_1 log N)→∞` (N=1000: `Ξ_mock≈661.7`), trivially exceeding `a_*`. Such single-link/strong-coupling coefficients do **not** bound the gauge-invariant many-body transfer spectrum at weak coupling; their apparent success is spurious and `OPEN` for actual transfer eigenvalues.
- **No rigorous crossover gap/rank estimate:** `(P)` is `OPEN` for 4D SU(2) Wilson at every fixed `s` (`PRINCIPAL_BOX_ATTACK`, `BTUN_SPECTRAL`); no uniform finite-`N` spectral profile `(U1)/(U2)` is proved; strong-coupling and free limits leave the crossover interval `β_W≈0.36→∞` completely open. Therefore `Ξ_T` (lower or upper bound), `κ_{N,s}`, B°, `(M°)`, `E`, and the continuum mass gap all remain `OPEN` for actual Wilson. No actual-Wilson counterexample is known or claimed.
- **Effectivity/closure gap replication (`NUMERICAL` exact arithmetic):** using the leading transport formula from an earlier working report §2.2 (`L=13`, `h=e^{20}`, `δ*=11/(6π)=0.58356812467…`), `N_closure≈πh/[2δ log L(1−δ*/δ)]` gives `7.1349×10⁸` at `δ=1` and `2.5519×10⁹` at `δ=0.7`, matching earlier working reports R5. This is asymptotic and vacuous at feasible N; no improvement from the present criterion.

---

## 5. Independent checks and replication log

`checks.py` is pure Python 3 standard library (Decimal 80-digit, Fraction, `math`/`cmath`), deterministic, writes `checks.log` and `checks_summary.json`. Run:
```sh
cd the working archive
python3 checks.py    # SUMMARY PASS=54 FAIL=0; ALL PASS (expected after final fix; see checks.log)
```
(Sections and values in `checks.log` are authoritative if the printed count above differs; final run is recorded in the delivered `checks.log`.)

Key independently verified numbers:
- Constants: π to 50 digits; `δ=1.220777633836878×10⁻⁴`; `a_*=9.010852311502157…`; `log(1+δ)=1/8192` to 10⁻⁷⁰; `c_1=0.3715110066885718…`; `s=0.2575118068331705…`; `N_cross(0.3626)=2.6538572603`.
- Exact κ equivalence on 60 rational spectra (d=2..6, N=1,2,5,10): zero mismatches; d=2/d=3 exact thresholds; d=3 naive failure `X−c=1.2205541316×10⁻⁴` at `Ξ=a_*`; dynamic `T3` trace identity/positivity.
- BTUN 15-state: E1/E15/M1/ratios/profile/moments/kernel reproduced; lower-`b` erratum `3.859443×10⁻⁶ vs 1.66×10⁻⁵` found. R=10 equal-state: `gap=10.1621=a_*+log√10`, fails B°.
- Generalized toy: zero residuals `≤~10⁻⁸` scaled for d=2..5; `y_d` values for d=2..7 as formulas; slope phase check all pass; actual-slope thresholds `N_req` table; report d=2 zeros/`X(a=1)=0.3132617=2566.24/8192`.
- Circulant non-RP counterexamples: entries positive, explicit matrix powers match trace formula; B° passes at `N≡1,2 mod3` with `Ξ=1<a_*`; fails `N≡0 mod3`; negative eigenvalue case `Ξ=0.602<a_*` with `X<0`; complex sufficiency `|S|≤δ` on 20 random spectra.
- Zero-free replication: primitive 2×2 family zeros and bound; C8 counts `1,2,5,10` with relative residuals `<10⁻¹⁰`; C8 real q; C1/C4/C5 minima `1,√3,1`; C6 66 zeros; report fixed-r toy `X(12)=2.1744×10⁻³=17.81 c`, `X(18)=1.016×10⁻⁴<c`; `N_closure` values; Bessel ratio table; mock `Ξ=661.7` at N=1000.

**Referee verdict on labels:** all surveyed earlier working reports Opening-6 reports respect the actual-Wilson boundary and do not claim a Wilson closure. The only substantive corrections are the d≥3/κ threshold, the zero-free strip width `y_d`, the slope scope of the toy, the N/T quantifier ambiguity, and the minor BTUN `b_15` typo. No fatal error found in `ZERO_FREE_GAP_LEMMA` or an earlier working report d=2 results.

---

## 6. Errata, warnings, and explicit OPEN items

### Errata / corrections (all minor or scope clarifications)
1. **`research/BTUN_ALGEBRA.md` line 154 (report):** `b_j=e^{-E_j}∈(1.66×10⁻⁵,3.36×10⁻⁵]` should read `b_15=3.859443×10⁻⁶`, `b_1=3.362167×10⁻⁵` (range `(3.859×10⁻⁶,3.362×10⁻⁵]`). The 15 invalid inequalities hold unchanged; `M(1)`, `M(1)/δ=1.2479724`, profile `0.4742194`, `M(2)/δ²`, `M(3)/δ³` and positive kernel verification are unaffected. Same typo should be checked in the agent copy of report if present.
2. **`a_*` precision:** use `9.0108523115021573…`; `9.0108523115` is correct to 10 decimals. Any printed `9.010852311503` differs by `~8×10⁻¹³` (rounding only); not load-bearing.
3. **d≥3 threshold:** report R5 / Opening-6 wording `−N log(λ_1/λ_0)≥a_*+ε` is exact only for d=2 (or simple top excited level asymptotically); replace generally by `≥a_*+logκ_N`, with uniform sharp `a_*+log(d−1)+ε`. A dimension-free `ε` is false for equal-multiplicity d≥3 families.
4. **Maximal zero-free strip:** report's `|Imβ|<π/2` is a d=2 result; for d≥3 equal-weight symmetric families the maximal strip half-width is `y_d=arctan(π/log(d−1))<π/2`, not `π/2`.
5. **Tuning quantifier:** candidate criterion must specify transfer power `T0` (or normalized `s=T0/N`) separately from tuning index `N`; `−N log(λ1/λ0)` at cutoff N is `sE_1` only when specialized to the box `T=N` (`s=1`).
6. **Scope of earlier working reports toy:** report's correction of the fixed-`r` toy is right (`ZEROS` fixed-`r` toy only fails at fixed N; at `N→∞` with `T0=N` it passes eventually); we reproduce `X(12)=17.81/8192`, `X(18)<1/8192`. The β-dependent `T_{d,a}` obstruction holds at critical slope `c=1` (or `c>1`); at actual Wilson one-loop slope `c_1=0.3715<1` the toy passes B° eventually.

### OPEN items (explicit)
- **O1 (actual Wilson):** `(B_tun)`/B°/`(M°)`/`E` and continuum mass gap along actual SU(2) tuning; no rigorous estimate of `Ξ_T=sE_1^{(N,s)}` or effective multiplicity `κ_{N,s}` in the crossover regime.
- **O2 (uniform rank/tail):** prove a uniform-in-N bound on `κ_{N,s}` or equivalently one of `(Q1)-(Q4)` of `BTUN_ALGEBRA` §3.5 / `(U1),(U2)` of `BTUN_SPECTRAL`; without it `−T log(λ1/λ0)≥a_*+ε` is not sufficient.
- **O3 (d≥3 converse):** full holomorphic converse “zero-free `Z_N` for all large N + real PF anchor ⇒ uniform complex-β spectral separation on compacts” for `d≥3`; known only under no-tie (G) (Prop E); counterexamples exist without PF anchor (`diag(1,ω,ω)`).
- **O4 (Wilson zero-free strip beyond d=2):** none wider than `δ*=11/(6π)` known; d≥3 equal-weight toy shows strips shrink with degeneracy; actual Wilson 4D volume-uniform strip along tuning is OPEN/obstructed by 2D zero wall (`ZEROS`).
- **O5 (external):** no external result closes or bounds Opening 6 (report survey; classic Osterwalder-Seiler/Balaban only). `PROVED-CONDITIONAL` transport route remains asymptotic with `N_closure~10⁸-10⁹`.

---

## 7. Credits, external context, and submission

**Internal inputs credited (read-only):** report (d=2 β-dependent toy, zero-free strip/disc, `a_*`), report/077/078/080/082 (transport/zero-free audit, fixed-`r` scope correction, `N_closure`), report R5 card (Opening-6 source), report, report `ZERO_FREE_GAP_LEMMA` (2×2 Joukowski theorem, all-d forward, d≥3 Prop E/OPEN), report `B_ALONG_TUNING` (`B°`, `(B_tun)`, `E` reductions), report `X_PINNED_BOX`, report `BTUN_SPECTRAL` (principal-box spectral equivalence, threshold `a_*`, finite-N criteria), report `BTUN_ALGEBRA` (15-state/R=10 counterexamples, missing rank/tail), report external survey.

**External context (from report survey; no external theorem used as input in this report):** classic Osterwalder-Seiler (1978) cluster expansion and Balaban (1982-88) RG provide context only; no external shortcut to Opening 6. Survey context credits: Shoal `<https://shoal.club/shoal/yang-mills-mass-gap>` issues #8/#11; an external public claim Yang-Mills package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/mass gap); L. Alpöge & E. Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no license; do not copy); KITP statements 3/4; report `REPORT.md` for full survey. No unlicensed material was copied.

**Public submission:** prepared via `submit_public.py --wave report --slot report --theme principal` from `` (report to `research/report.md`, optional `checks.py` extra). Inbox submission status/path is recorded in the final reply/log; `the public repository` was never edited. Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
