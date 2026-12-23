# report - Opening 6 (E3 Exploit-Computation): Zero-free to B-degree criterion

**Slot:** report (Opening 6, E3 Exploit-Computation) · **Date:** 2026-12-23

**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every new positive result below is a finite-dimensional analytic fact, an exact identity, or an abstract transfer-family counterexample. **No actual 4D SU(2) Wilson estimate (`E`, `(B_tun)`/`B°`, `(H2)`, `(P)`, or mass gap) is proved or refuted here.** Actual Wilson `(B_tun)` remains `OPEN`.

---

## 0. Verdict at a glance

1. **Exact constants and the two-state iff (`PROVED`, high precision).** With `c=1/8192`, `δ=e^c−1`, and
   \[
   a_*:=\log(1/\delta)=\log\frac{1}{e^{1/8192}-1}=9.01085231150215730609\ldots,
   \]
   for a normalized two-state family `Z_N=1+e^{-A_N}` one has the **exact equivalence**
   \[
   X_N=\log Z_N\le c \iff M_N:=e^{-A_N}\le\delta \iff A_N\ge a_*.
   \]
   The candidate hypothesis `A_N ≥ a_*+ε` (fixed `ε>0`, all large `N`) is **sufficient** for `B°` with uniform relative margin `M_N≤δe^{-ε}`; it is **not necessary** for non-strict `B°` (equality `A_N=a_*` is allowed). With `ε=0`, `A_N≥a_*` is **necessary and sufficient** at each `N` in the two-state class. `a_*` printed as `9.010852311503` in report reports is off by `8.4×10⁻¹³`; the exact value above is certified by two independent evaluations (`Decimal.exp/ln` and a Taylor series; residual `1.1×10⁻⁸⁰`).

2. **Two-state classification and zero-free geometry (`PROVED`/`COUNTEREXAMPLE`).** For any holomorphic two-state PF family with `λ0>λ1>0` on the real axis, write `h(β)=log(λ0/λ1)`; then `Z_N=λ0^N(1+e^{-Nh})`, zeros occur exactly where `Nh(β)∈(2k+1)iπ`, and in the anchored two-state class the maximal all-large-`N` zero-free domain is the component of `{Re h>0}` (Joukowski theorem C of `ZERO_FREE_GAP_LEMMA`, re-used). The **same** maximal zero-free strip `|Im β|<πc/2` and compact-substrip spectral gap are realized by
   \[
   T_{a,c}(β)=\tfrac12\begin{pmatrix}1+r&1-r\\1-r&1+r\end{pmatrix},\qquad r(β)=e^{-a e^{-β/c}},\quad a>0,\ c>0,
   \]
   with `Z_N=1+e^{-aN e^{-β/c}}` and nearest exact zeros on `Im β=±πc/2` (all zeros at `±πc/2+2πcq`, `q∈ℤ`), for every `a>0`. Only the value `a` at the tuning sets `A_N=a` (for `β_N=c log N`); zero-free strip width/gap data alone cannot imply `B°` (`COUNTEREXAMPLE`, sharpening report's `c=1` toy).

3. **Actual two-loop SU(2) tuning refutes the criterion even for one excited state (`PROVED` asymptotic for the toy family, `NUMERICAL` table).** With the actual tuning `ℓ(β_N)=log N+O(1)`, `ℓ(β)=β/c1−(51/121)log(1+β/4)`, `c1=11/(3π²)=0.371511006689…` (so `β_N=c1 log N+c1(51/121)log log N+O(1)`), take `c=c1` in the family above. Its maximal zero-free strip is `|Imβ|<πc1/2=11/(6π)=0.583568124670…=δ_*`, the exact critical width of `V4_ZEROS_AUDIT` Prop. 74. Yet
   \[
   A_N=N h(β_N)=a\,N e^{-β_N/c1}=a\,e^{-C_N}\,(1+\beta_N/4)^{-51/121}
   =a\,e^{-C_N}\,\Theta((\log N)^{-51/121})\longrightarrow0
   \]
   for **every** `a>0`. Hence for every fixed `a>0`, `A_N<a_*` and `B°` fails for all sufficiently large `N`, despite the maximal uniform zero-free strip of critical width `δ_*` and a spectral gap on every compact substrip. (`PROVED` asymptotic; finite-`N` table in §4.3.) This is an abstract PF family, not actual Wilson.

4. **Multi-state classification: the edge criterion `A_N≥a_*+ε` is REFUTED for `d≥3` and repaired exactly (`PROVED` + `COUNTEREXAMPLE`).** For a reflection-positive/positive self-adjoint transfer family with normalized eigenvalues `1=λ0≥λ1≥…≥λ_{d−1}≥0` (zero eigenvalues omitted), put `A_{j,N}=−T_N log λ_j(β_N)`. Then
   \[
   B^\circ\text{ at }N \iff \sum_{j=1}^{d-1}e^{-A_{j,N}}\le\delta.
   \]
   Consequently the edge exponent `A_{1,N}=min_j A_{j,N}` obeys:
   - **necessary:** `B° ⇒ A_{1,N}≥a_*`;
   - **sharp sufficient shift:** `A_{1,N}≥a_*+\log(d-1)+ε ⇒ B°` (with margin `e^{-ε}`), and more generally `A_{1,N}≥a_*+\log R_N+ε` where `R_N` is the active excited rank, or the purity form `A_{1,N}≥a_*+\tfrac12\log R_N+ε` using `M(1)²≤R_N M(2)`;
   - **failure for the unshifted criterion:** for every `d≥3` and every `ε∈(0,\log(d-1))`, the symmetric positive PF matrix
     \[
     T_m(β)=r(β)I_m+(1-r(β))uu^\top,\qquad u=(1,\ldots,1)/\sqrt{d},\quad m=d-1,\quad r(β)=e^{-c e^{-β}},\quad c=a_*+ε,
     \]
     has simple Perron eigenvalue `1`, excited eigenvalue `r` of multiplicity `m`, is strictly positive for real `β`, has maximal zero-free strip `|Imβ|<y_0(m)=arctan(π/\log m)` independent of `c`, and satisfies the edge criterion `A_N=c≥a_*+ε` along `β_N=log N`, yet `M_N=m e^{-c}>δ` and `X_N>c`, so `B°` fails at every `N`. Exact threshold in this equal-multiplicity family is `c≥a_*+\log m` (sharp). A distinct-eigenvalue spectral counterexample exists too (§3.4): multiplicity is sufficient but not necessary.
   - The claimed dimension-free criterion `-N log(λ1/λ0)≥a_*+ε` is therefore **false for multi-state PF families** as stated, and **exact/iff (with `ε=0`)** only in the two-state class; the correct multi-state replacement needs the full excited-trace sum or a rank/multiplicity shift.

5. **Wilson tuning evaluation (`PROVED` arithmetic + `OPEN` actual input).** The only rigorous zero-free strip for actual Wilson on a principal box `(2T_0)^3×T_0` comes from positivity and has width `δ_pos=π/(2P)=π/(36T_0²)` (`P=18T_0²` plaquettes). Its deficit from the critical width is
   \[
   \frac{\delta_*}{\delta_{\rm pos}}=18c_1T_0^2=\frac{66}{\pi^2}T_0^2\ge 60.1848\quad(T_0\ge3),
   \]
   and grows as `(66/π²)N²s²` along a pinned box `T_0=Ns`. The v4 star chain exits the actual tuning at `N_exit=e^{0.3626/c1}=2.653857…`. No lower bound on `−T_0 log(λ1/λ0)` exists at weak coupling; the edge criterion would require `t_0 m_{\rm phys}≥a_*+ε` (or `+log R_N` for a multi-state rank `R_N`) with no proof. Actual Wilson `(B_tun)` remains `OPEN`; the abstract families above prove only that zero-free/positivity/strong-coupling data cannot supply it.

---

## 1. Setup, exact constants, and source fidelity

### 1.1 The target `B°`/`(B_tun)` and the proposed criterion

From `B_ALONG_TUNING` (0.1), `BTUN_ALGEBRA` (0.1)/(1.4), and `BTUN_SPECTRAL` (1.2)-(1.3) (`QUOTE`/`PROVED` algebra):

- `c=1/8192`, `δ=e^c−1=1.220777633836878×10⁻⁴`, `a_*=log(1/δ)=9.0108523115021573…` (high-precision value certified here; see §1.2).
- On a pinned principal box `T_N=Ns` (or integer `T_N≥3`, `s_N=T_N/N`), normalized transfer eigenvalues `1=ρ0>ρ1≥…≥0`, `b_j=ρ_j^{T_N}=e^{-s_N E_j}` with `E_j=−N log ρ_j`:
  \[
  X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\!\left(1+\sum_{j\ge1}b_j\right)\le c
  \iff M_N(1):=\sum_{j\ge1}b_j\le\delta .
  \]
- The report R5 candidate criterion is: along a tuning `β_N` (β-dependent reflection-positive transfer families: maximal zero-free strip, compact-strip uniform gap, PF normalized), require
  \[
  -T_N\log\frac{\lambda_1(\beta_N)}{\lambda_0(\beta_N)}\ge a_*+\varepsilon\qquad(\text{fixed }\varepsilon>0,\ \text{all large }N)
  \tag{1.1}
  \]
  and ask whether it implies `B°` (equivalently `(B_tun)`). Here `λ1` is the largest-modulus/slowest-decaying excited eigenvalue; in the RP class `1=λ0≥λ1≥λ2≥…≥0`.

### 1.2 Exact constants (`PROVED`, 80-digit Decimal, `checks.py` §0)

| Quantity | Exact / certified value |
|---|---|
| `c` | `1/8192 = 0.0001220703125` exactly |
| `δ=e^c−1` | `0.00012207776338377107650351967040531696…` |
| `a_*=log(1/δ)` | `9.0108523115021573060907973896759175739147584…` |
| `log(7/δ)=a_*+log7` | `10.956762460557…` (matches `BTUN_ALGEBRA` §1.3) |
| `a_*(m)=a_*+log m` | `m=2: 9.703999492062…`; `m=3: 10.109464600170…`; `m=7: 10.956762460557…`; `m=16: 11.783441033742…` |

Checks: (i) `delta` from `Decimal.exp` agrees with direct Taylor sum `Σ_{k≥1} c^k/k!` to `1.1×10⁻⁸⁰`; (ii) `exp(−a_*)=δ` and `log(1+exp(−a_*))=c` to `≤10⁻⁷⁰`; (iii) for every `m=1..16`, `log(1+m exp(−a_*(m)))=c` with residual `1.1×10⁻⁸⁰` and `m exp(−a_*(m))/δ=m` to machine precision.

**Minor erratum (`NUMERICAL`, affects no conclusion):** several report notes print `a_*=9.010852311503` (rounded to 12 decimals it is `9.010852311502`; the trailing `3` is off by `8.4×10⁻¹³`). All margins in the corpus are `≫10⁻¹²`, so no threshold changes.

---

## 2. Analytic Perron-Frobenius two-state classification (`PROVED`)

### 2.1 General two-state theorem

Let `Ω⊂ℂ` be connected open containing a real interval `I`, and let `T:Ω→M₂(ℂ)` be holomorphic, with for `β∈I` eigenvalues `λ0(β)>λ1(β)>0` (e.g. `T` symmetric entrywise positive, or primitive nonnegative with a real positive spectral branch; `T_{a,c}` below is the canonical realization). Normalize `λ0(β_N)` where convenient; define on a simply connected subdomain avoiding zeros
\[
h(β):=\log\frac{\lambda_0(β)}{\lambda_1(β)}\quad(\text{so }h>0\text{ on }I).
\]
Then:

1. **Trace identity.** For every integer `T_N=N` (or `T_N=Ns`):
   \[
   Z_N(β):=\operatorname{Tr}T(β)^N=\lambda_0(β)^N\bigl(1+e^{-N h(β)}\bigr).
   \]
   With `λ0` normalized to `1` on the real tuning, `Z_N=1+e^{-A_N}`, where `A_N:=N h(β_N)=−N log(λ1/λ0)`.
2. **Zero set.** `Z_N(β)=0 ⇔ N h(β)=iπ(2k+1)` (`k∈ℤ`) for nonzero `λ0`; all zeros are simple unless `h′` vanishes; zeros are invariant under the branch issues handled by the Joukowski function in `ZERO_FREE_GAP_LEMMA` Theorem C.
3. **Zero-free domain (anchored `2×2`).** By `ZERO_FREE_GAP_LEMMA` Theorem C/Corollary C1 (`QUOTE` verified result), `Z_N` is zero-free on a connected `Ω` for all large `N` iff `|λ1/λ0|<1` everywhere on `Ω` (given a strict-gap anchor), equivalently, with the real anchor, `Ω` lies in the component of `{Re h>0}` containing `I`. Thus the maximal all-large-`N` zero-free strip is determined by `{Re h>0}`, while the `B°` threshold is determined by the **value** `N h(β_N)` along tuning.
4. **Exact `B°` criterion (two-state).** At `N` (RP symmetric/positive class) with `M_N=e^{-A_N}`:
   \[
   X_N=\log(1+e^{-A_N})\le c \iff A_N\ge a_*,
   \qquad
   A_N\ge a_*+\varepsilon\Rightarrow M_N\le\delta e^{-\varepsilon}.
   \]
   If `B°` holds with uniform relative margin `M_N≤(1−η)δ`, then `A_N≥a_*+\log\frac1{1-\eta}`. Hence `A_N≥a_*+ε` is **sufficient but strictly stronger** than non-strict `B°`; the exact threshold at `ε=0` is necessary and sufficient. At `A_N=a_*`, `X_N=c` exactly, so no fixed `ε>0` follows from non-strict `B°`.

**Proof.** (1) Diagonalize/Jordan: `Tr T^N=λ0^N+λ1^N`. (2) `1+e^{-Nh}=0 ⇔ Nh=iπ(2k+1)`. (3) `ZERO_FREE_GAP_LEMMA` Theorem C (Joukowski `q=(trT)²/detT−2`, open mapping, anchor) - cited, not re-proved. (4) Monotonicity of `log(1+·)` and `e^{-A}≤δ ⇔ A≥log(1/δ)=a_*`; exactness at equality. ∎

### 2.2 Exponential two-state family: exact zero strip and threshold (`PROVED`)

For `a>0`, `c>0`, define
\[
h_{a,c}(β)=a e^{-β/c},\quad r(β)=e^{-h_{a,c}(β)},\quad
T_{a,c}(β)=\begin{pmatrix}\frac{1+r}{2}&\frac{1-r}{2}\\[2pt]\frac{1-r}{2}&\frac{1+r}{2}\end{pmatrix}.
\]
Then `T` is entire in `β`, symmetric, and for real `β`, `0<r(β)<1`, so `T` is entrywise strictly positive with eigenvalues `1` and `r(β)`. Moreover:
- `Z_N(β)=1+e^{-aN e^{-β/c}}`.
- **Exact zeros:**
  \[
  β=\log\frac{aN}{(2m+1)\pi}\pm i\frac{\pi c}{2}+2\pi i cq,\qquad m\ge0,\ q\in\mathbb Z
  \]
  (all simple; nearest zeros to the real axis are the `q=0,m=0` pair `Imβ=±πc/2`). Hence `Z_N` is entire, zero-free on `|Imβ|<πc/2` for all `N`, the strip is **maximal** (nearest zeros on both boundary lines for every `N`), and on every compact substrip `{Reβ≤B, |Imβ|≤πc/2−ε}`,
  \[
  |r(β)|=\exp\bigl(-a e^{-x}\cos y\bigr)\le \exp\bigl(-a e^{-B}\sin\varepsilon\bigr)<1,
  \]
  giving uniform complex-`β` spectral separation (`ZERO_FREE_GAP_LEMMA` Theorem A applies).
- **Tuning:** at one-loop `β_N=c log N` (with `T_N=N`), `A_N=N h_{a,c}(β_N)=a` for all `N`; hence `B°` holds at every `N` iff `a≥a_*`. At `a=1`, `X_N=log(1+e^{-1})=0.313261687518…=2566.24/8192≫1/8192`.
- **Zero-free geometry is essentially independent of `a`:** for fixed `c`, every `a>0` has the same maximal zero-free strip `|Imβ|<πc/2`, and a positive compact-substrip gap (the bound `exp(−a e^{-B}\sinε)` depends on `a` but is `<1` for every `a>0`). Yet `B°` changes at `a=a_*`. Thus **no hypothesis using only zero-free strip width + compact-substrip gap + PF positivity can imply `B°`**, even with exact `β`-dependence and maximal strip (`COUNTEREXAMPLE`; extends report's `c=1` toy and report's `π/4>δ_*` toy).

Numerical checks (`checks.py` §1): matrix positivity `min entry>0`, `Tr T^N=1+r^N` to `≤1.5×10⁻¹⁵`; exact boundary zero residuals `≤4.6×10⁻¹⁵` for `c∈{1,c1}`, `N=10,100,1000`, `k=0,1,2`; threshold sweep at `a=a_*±10⁻³` gives `X/c=1±10⁻³`.

---

## 3. Multi-state classification and refutation of the unshifted edge criterion

### 3.1 Exact sum rule and sharp edge bounds (`PROVED`)

Let `T(β)` be a holomorphic `d×d` family with, for real `β`, reflection-positive/positive self-adjoint normalized eigenvalues
\[
1=\lambda_0(β)>\lambda_1(β)\ge\cdots\ge\lambda_{d-1}(β)\ge0.
\]
(Eigenvalues may be analytically continued near the tuning; at real `β_N` they are real nonnegative.) Define `b_{j,N}:=\lambda_j(β_N)^{T_N}=e^{-A_{j,N}}`, `A_{j,N}:=−T_N\log\lambda_j(β_N)`, `M_N(r):=Σ_{j≥1} b_{j,N}^r`. Then:

1. **Exact criterion:** `Z_{T_N}=Tr T^{T_N}=1+Σ_{j=1}^{d−1}e^{-A_{j,N}}`, so
   \[
   X_N\le c \iff \sum_{j=1}^{d-1} e^{-A_{j,N}}\le\delta .
   \tag{3.1}
   \]
2. **Necessary edge bound:** `M_N(1)≥e^{-A_{1,N}}` where `A_{1,N}=min_j A_{j,N}=−T_N\log λ_1(β_N)` (largest excited eigenvalue). Hence `B° ⇒ A_{1,N}≥a_*`.
3. **Sharp dimension-dependent sufficient bound:**
   \[
   A_{1,N}\ge a_*+\log(d-1)+\varepsilon \implies M_N(1)\le(d-1)e^{-A_{1,N}}\le\delta e^{-\varepsilon}\implies B°.
   \]
   If the number of nonzero excited eigenvalues is `R_N≤d−1` (active rank), replace `d−1` by `R_N` (or `R_N−?` conventions: `R_N:=#{j≥1:b_{j,N}>0}` so `M≤R_N e^{-A_1}`).
4. **Purity/effective-rank sufficient form:** Cauchy-Schwarz gives `M_N(1)^2≤R_N M_N(2)≤R_N e^{-2A_{1,N}}`, hence
   \[
   A_{1,N}\ge a_*+\tfrac12\log R_N+\varepsilon\implies B°.
   \]
   This is the multi-state version of the `BTUN_ALGEBRA` purity sandwich; on `m` equal excited states it is an equality (`M(1)²=R_N M(2)`).
5. **General complex/non-RP caveat:** for non-symmetric positive PF matrices eigenvalues can be complex and trace cancellations can make `Z_N` small without edge decay; (3.1) with the algebraic sum `Σ λ_j^{T_N}` is still exact, but the modulus edge bound uses reflection positivity/positivity of eigenvalues. The Wilson transfer operator is positive self-adjoint (`QUOTE` Smith Prop. 3.5; `B_ALONG_TUNING` §1), so §3.1 is the relevant class.

### 3.2 Equal-multiplicity family: exact strip and exact threshold (`PROVED` + `NUMERICAL`)

Let `m=d−1≥1`, `u=(1,…,1)/√d∈ℝ^d`, and
\[
T_m(β):=r(β)I_d+(1-r(β))uu^\top,\qquad r(β)=e^{-c e^{-β}}\ (c>0).
\]
Then:
- For real `β`, `0<r<1`, all entries are `≥min(r,(1−r)/d)>0`; `T_m` is symmetric and strictly positive with eigenvalues `1` (simple, eigenvector `u`) and `r` with algebraic multiplicity `m` (on `u^\perp`). For `d=3` (`m=2`) the matrix entries are `(1+2r)/3` on the diagonal and `(1−r)/3` off-diagonal.
- `Z_N(β)=Tr T_m(β)^N=1+m r(β)^N=1+m e^{-cN e^{-β}}`.
- **Exact zeros:**
  \[
  cN e^{-β}=\log m-i\pi(2k+1),\quad k\in\mathbb Z
  \quad\Longleftrightarrow\quad
  β=\log\frac{cN}{\sqrt{(\log m)^2+\pi^2(2k+1)^2}}
  +iy_k+2\pi iq,\quad q\in\mathbb Z,
  \]
  with `y_k=\arctan\frac{(2k+1)\pi}{\log m}\in(-\pi/2,\pi/2)` (for `m>1`); for `m=1`, `\log m=0` and the nearest lines are `y=±π/2`. The closest zeros to the real axis are at
  \[
  |\operatorname{Im}β|=y_0(m)=\arctan\frac{\pi}{\log m},\qquad \pi\cot y_0(m)=\log m
  \]
  (for `m=1`, `y_0=π/2`). They are simple and occur for every `N`; hence the maximal all-`N` zero-free strip is `|Imβ|<y_0(m)`, independent of `c`, with uniform compact-substrip spectral gap (since `|r|<1` on `|Imβ|<π/2`, and `y_0(m)<π/2` for `m>1`).
- **Sharp `B°` threshold in this family:** along `β_N=log N`, `A_N=N c e^{-β_N}=c`, and (writing `1/8192` for the fixed `B°` constant)
  \[
  X_N=\log(1+m e^{-c})\le\frac1{8192} \iff m e^{-c}\le\delta
  \iff c\ge a_*+\log m.
  \]
  At `c=a_*+\log m`, `X_N=1/8192` exactly.

Table (`checks.py` §2; `y_0` and threshold `a_*(m)`):

| `m=d−1` | `y_0(m)` rad (deg) | `a_*(m)=a_*+\log m` | `M/δ` at `c=a_*(m)` |
|---:|---:|---:|---:|
| 1 | 1.570796 (90.000°) | 9.010852311502 | 1 |
| 2 | 1.353640 (77.558°) | 9.703999492062 | 2 |
| 3 | 1.234390 (70.725°) | 10.109464600170 | 3 |
| 4 | 1.155225 (66.190°) | 10.397146672622 | 4 |
| 5 | 1.097357 (62.874°) | 10.620290223936 | 5 |
| 7 | 1.016232 (58.226°) | 10.956762460557 | 7 |
| 10 | 0.938306 (53.761°) | 11.313437404496 | 10 |
| 16 | 0.847710 (48.570°) | 11.783441033742 | 16 |

Checks: exact zero residuals `≤4.0×10⁻¹⁵` for `m=2,3,5,7,16`, `N=10,100`, `k=0,1`; `π cot y_0−log m` residual `<10⁻¹²`; for `c=a_*+0.01` and every `m=2..16`, `A_N=c≥a_*+0.01` yet `M/δ=m e^{-0.01}∈[1.98,15.84]` and `X/c>1` (B° fails); threshold sharpness at `c=a_*(m)` checked for `m=1..16` with residual `≤1.1×10⁻¹⁹`.

### 3.3 Refutation of the unshifted criterion (`COUNTEREXAMPLE`, explicit)

For every `d≥3` and every `ε∈(0,\log(d-1))`:
- take `m=d−1`, `c=a_*+ε`, `T_m(β)` as §3.2;
- along one-loop `β_N=log N`, the edge exponent is `A_N=c=a_*+ε`, so the candidate condition `−N log(λ1/λ0)≥a_*+ε` **holds with equality** for every `N`;
- nevertheless `M_N=m e^{-(a_*+ε)}=m e^{-ε}\delta>\delta` (since `ε<\log m`), hence `X_N=\log(1+m e^{-ε}\delta)>c` and `B°` **fails at every `N`**;
- all structural hypotheses of R5 hold: analytic, entire, reflection-positive/positive self-adjoint, PF normalized, simple Perron eigenvalue, maximal uniform zero-free strip `|Imβ|<y_0(m)` (constant in `N`), uniform compact-substrip spectral gap.

Thus the unshifted criterion is **REFUTED** in the multi-state PF class, and the sharp sufficient shift for fixed dimension is `+\log(d-1)` (or `+\log R_N` active rank; `+\frac12\log R_N` with purity).

### 3.4 Multiplicity is not the only obstruction (`PROVED` spectral criterion + `NUMERICAL`)

For any positive spectrum with excited exponents `A_1=a_*+ε` and `A_2=A_1+η`, `B°` fails whenever `e^{-A_1}+e^{-A_2}>\delta`, i.e.
\[
e^{-ε}(1+e^{-η})>1 \iff \varepsilon<\log(1+e^{-η}).
\]
Equivalently for fixed `ε∈(0,\log2)` the second exponent can sit as far as `a_*+\log(1/(e^ε−1))` above `a_*` and still cause failure; e.g. `ε=0.1, η=1` gives ratio `e^{-0.1}(1+e^{-1})=1.237>1`. Table of `η_max=−\log(e^ε−1)` from `checks.py` §2.6: `ε=0.01→4.600166`, `0.1→2.252168`, `0.3→1.050226`, `0.5→0.432752`, `0.6→0.195870`. Such spectra admit strictly positive symmetric PF realizations on a right half-line via spectral functional calculus of a strictly positive symmetric matrix; the exact sum rule (3.1) is the general criterion either way.

---

## 4. β-dependent zero-free toys along the actual tuning

### 4.1 One-loop `c log N` tuning (generalizes report)

In `T_{a,c}` of §2.2, for any `c>0`:
- max zero-free strip `|Imβ|<πc/2`, exact zeros on boundary, compact-substrip gap;
- along `β_N=c log N` (`T_N=N`), `A_N=N a e^{-β_N/c}=a`, independent of `N`; `B°` iff `a≥a_*` (2-state), and iff `c_param≥a_*+\log m` in the equal-multiplicity family of §3.2 (where strip width is `y_0(m)`).
- This shows the two-state threshold `a_*` is exact and not improvable by any zero-free-strip/gap argument; it also shows report's `β_N=log N` matches `c=1` (whose strip `π/2` is wider than `δ_*`).

### 4.2 Actual two-loop SU(2) tuning: strip `=δ_*` yet edge exponent decays (`PROVED` asymptotic + `NUMERICAL` table)

The actual SU(2) tuning (`QUOTE` `B_ALONG_TUNING` §3, `PERT_SPECTRUM` §1, `V4_ZEROS_AUDIT` §1.8) has `ℓ(β_N)=log N+C(h)+o(1)` with
\[
c_1=\frac{11}{3\pi^2}=0.3715110066885718\ldots,\qquad
\ell(\beta)=\frac{\beta}{c_1}-\frac{51}{121}\log\!\left(1+\frac{\beta}{4}\right),
\]
and hence `β_N=c1 log N+c'' log log N+O(1)` with `c''=c1·51/121=17/(11π²)=0.15658728381088…`. Note
\[
\frac{\pi c_1}{2}=\frac{11}{6\pi}=0.5835681246702829\ldots=\delta_*,
\]
the critical width of `V4_ZEROS_AUDIT` Prop. 74 (`PROVED` identity, checked to 70 digits).

Now take the `T_{a,c}` family with `c=c1` and any `a>0`. Its maximal zero-free strip is exactly `|Imβ|<δ_*`; its nearest zeros are `Reβ=c1 log(aN/((2m+1)π))`, `Imβ=±δ_*` (with periodic copies `+2πic1q`), and it has uniform compact-substrip spectral separation for every `a>0`. Yet along the actual two-loop tuning,
\[
A_N=N h(β_N)=a N e^{-β_N/c1}
=a\,e^{-C(h)-o(1)}\left(1+\frac{\beta_N}{4}\right)^{-51/121}
=a\,e^{-C(h)-o(1)}\,\Theta\bigl((\log N)^{-51/121}\bigr)\longrightarrow0 .
\]
Thus for every fixed `a>0` and every `t_0` convention, `A_N<a_*` for all sufficiently large `N`; both the edge criterion and `B°` fail eventually. This is a **single-excited-state**, two-state PF counterexample with maximal zero-free strip exactly `δ_*`.

Finite-`N` table (`checks.py` §1.6; bisection solves `ℓ(β_N)=log N`, `C=0`; `A_N` for `a=1`):

| `N` | `β_N` | `β_N−c1 log N` | `A_N(a=1)` | `A_N/a_*` |
|---:|---:|---:|---:|---:|
| `10³` | 2.645805 | 0.079498 | 0.807360 | 0.0896 |
| `10⁶` | 5.264125 | 0.131511 | 0.701883 | 0.0779 |
| `10¹⁰` | 8.735703 | 0.181346 | 0.613772 | 0.0681 |
| `10³⁰` | 25.978467 | 0.315396 | 0.427862 | 0.0475 |
| `10¹⁰⁰` | 86.031162 | 0.487591 | 0.269159 | 0.0299 |
| `10²⁰⁰` | 171.679412 | 0.592270 | 0.203067 | 0.0225 |
| `10⁴⁰⁰` | 342.873079 | 0.698797 | 0.152444 | 0.0169 |

Fit of `log A_N` vs `log β_N` over the last interval: `−0.411` (approaching `−(51/121)·β/(β+4)≈−0.415`), consistent with the proved `(log N)^{-51/121}` decay. For `a=1`, `A_N<a_*` already from `N=10³` onward; for any fixed `a>0` the same eventual failure holds (take `N` large enough that `a(\log N)^{-51/121}<a_*`).

### 4.3 Contrast with report / report

- report's toy `T(β)` with `Z_N=1+e^{-aNe^{-β}}` is the case `c=1`; its nearest zeros `Imβ=±π/2` and `a_*=9.010852` are independently reproduced here (`checks.py` §1, max zero residual `4.6×10⁻¹⁵`). **Minor precision note:** equation (0.2) of report lists `Imβ=±π/2` without the periodic copies `+2πiq` (`q∈ℤ`) of the entire exponential zeros; the nearest-line and maximal-strip conclusions are unaffected (same for the multiplicity formula here, where period is `2πi`).
- report's `T_c(β)=[[1,a],[a,1]]`, `a=e^{2β}/3` has zero-free strip `π/4>δ_*` but fixed `N=12` check; it is a different family (a real-interval strip, not a tuning family), consistent with our §2.2: strip width alone does not set `B°`.
- Our `T_{a,c1}` sits exactly at the v4 Prop. 74 critical strip `δ_*` and shows the edge exponent can even decay to `0` under the two-loop `log log N` correction; no zero-free-strip-based route can certify `(1.1)` or `B°`.

---

## 5. Evaluation along actual 4D SU(2) Wilson tuning

### 5.1 What is rigorously known (`PROVED` arithmetic / `QUOTE`)

1. **Running coupling and tuning.** With `a_N=1/N`, `c1=11/(3π²)`, `ℓ(β_N)=log N+C(h)+o(1)`, `β_N=c1 log N+O(log log N)→∞`. All v4 star-chain bounds only reach `β_W≤β_2=0.3626` at fixed boxes; the leading tuning crosses at
   \[
   N_{\rm exit}=e^{β_2/c1}=e^{0.3626/0.371511006689}=2.653857\ldots,
   \]
   so the star chain supplies **zero** asymptotic input along tuning (`QUOTE` `B_ALONG_TUNING` §3; arithmetic rechecked).
2. **Positivity zero-free strip on a principal box.** On the torus `(2T_0)^3×T_0` there are `P=18T_0²` plaquettes (checked by direct sum over six coordinate planes for `T_0=1..7`). The positivity argument (an earlier working report, `QUOTE`) gives the full strip `|Imβ|<π/(2P)=π/(36T_0²)`. Thus
   \[
   \delta_{\rm pos}(T_0)=\frac{\pi}{36T_0^2},\qquad
   \frac{\delta_*}{\delta_{\rm pos}(T_0)}=18c_1T_0^2=\frac{66}{\pi^2}T_0^2\ge 60.1848\quad(T_0\ge3),
   \]
   and along a pinned box `T_0=Ns` the ratio is `(66/π²)N²s²→∞` (for `s=1`: `N=10→6.687×10²`, `10²→6.687×10⁴`, `10³→6.687×10⁶`, `10⁴→6.687×10⁸`). The known positivity strip is therefore **far narrower** than the critical `δ_*` (and the toy families' constant-width strips), and shrinks quadratically along tuning.
3. **Fixed-box weak-coupling obstruction.** v4 Prop. 108/Thm 10 (`QUOTE` `B_ALONG_TUNING` §5.3): for every fixed `T≥3`, `liminf_{β_W→∞}X_{(2T)^3}(T;β_W)≥log2≫1/8192`, so fixed boxes cannot satisfy `B°`; any proof must let `T_0→∞` at least like the moving box. Along tuning `T_0≤Nt_0`, `N≫(\beta/\logβ)^{1/4}` so no contradiction, but also no proof.
4. **Physical reading of (1.1).** On a pinned box `T_0=Ns`, `E_1^{(N,s)}=−N\logρ_1`, so `A_N=T_0E_1^{(N,s)}=s\,(N E_1^{(N,s)})=s\,m_{\rm phys}` (for a single lowest excited state with lattice gap `m_{\rm phys}/N`). The edge criterion is `t_0 m_{\rm phys}≥a_*+ε` (up to `s→t_0`), and for multi-state rank `R_N` the exact sum rule requires `Σ_{j}e^{-t_0 m_j}≤δ`, i.e. roughly `t_0 m_1≥a_*+\log R_N` (or `+\frac12\log R_N` from purity if only `M(2)` is bounded). Numerical threshold arithmetic: `a_*+0.01=9.020852`; `t_{0,\min}=(a_*+0.01)/m_{\rm phys}` ranges from `18.04` at `m_{\rm phys}=0.5` to `2.255` at `m_{\rm phys}=4`, `0.902` at `m_{\rm phys}=10`. This is only arithmetic, not a Wilson gap estimate.

### 5.2 Actual Wilson status (`OPEN`)

- No rigorous lower bound for `−T_0 log(λ1/λ0)` exists at weak coupling (the weak-coupling crossover/infrared bound is exactly the open one-box wall of `B_ALONG_TUNING`/`BTUN_SPECTRAL`). Hence (1.1) **cannot be evaluated or proved** for actual Wilson along tuning.
- No SU(2) counterexample to `B°` or to (1.1) is claimed; the abstract counterexamples only show that zero-free strips, PF positivity, compact-substrip gaps, fixed-box strong coupling, and the edge exponent alone (without multiplicity/rank control) cannot imply `B°`.
- **OPEN:** actual 4D SU(2) Wilson `(B_tun)`/`B°`, any positive uniform lower bound on `−T_0 log(λ1/λ0)` at weak coupling, effective-rank/multiplicity bounds on principal boxes, `(P)` continuum spectral control, `E`, `(H2)`, mass gap.

---

## 6. Reproducible checks

From `the working archive`:
```
bash run.sh        # runs: python3 checks.py  (pure Python 3.9 stdlib, <2 s)
```
- `checks.py`: §0 constants/Taylor series/thresholds (`m=1..16`); §1 two-state family matrix positivity/trace identity, one-loop tuning, threshold sweep, exact boundary-zero residuals, inside-strip/compact gap samples, two-loop tuning table and slope; §2 positive matrix realization (`m=2`), strip-width table `m=1..16`, exact `m`-state zero residuals, edge-criterion failure table `m=2..16`, sharp threshold at `a_*(m)`, purity equality, distinct-excitation window `η_max(ε)`; §3 torus plaquette count `P=18T_0²` for `T_0=1..7`, positivity strip/`δ_*` ratio table, star exit `N_exit`, pinned-box ratio growth, physical threshold arithmetic.
- `checks.log`: full captured output, **212 PASS / 0 FAIL** (the output tables above are copied from this log).
- `checks_results.json`: machine-readable constants, residuals, zero lists, strips, tuning table.

---

## 7. Status ledger

| Item | Status | Where |
|---|---|---|
| Exact constants `c,δ,a_*=log(1/δ)=9.010852311502157…`, `a_*(m)=a_*+log m` (80-digit, Taylor cross-check) | `PROVED` / high-precision `NUMERICAL` | §1.2, `checks.py` §0 |
| Minor report print erratum `...503` vs true `...502157` (`8.4e-13`) | `NUMERICAL` | §1.2 |
| Two-state classification: `Z_N=λ0^N(1+e^{-Nh})`, zeros `Nh=(2k+1)iπ`, max zero-free domain `{Re h>0}` (Joukowski, cited) | `PROVED` (uses `ZERO_FREE_GAP_LEMMA` Thm C) | §2.1 |
| Two-state exact `B°` iff `A_N≥a_*`; `A_N≥a_*+ε` sufficient with margin `δe^{-ε}`, not necessary for non-strict `B°` | `PROVED` | §2.1 |
| `T_{a,c}` family: exact zeros on `Imβ=±πc/2+2πcq`, maximal strip `|Imβ|<πc/2`, compact gap; same strip for all `a>0`; `B°` threshold `a≥a_*` at `β_N=c log N` | `PROVED` + `NUMERICAL` | §2.2, `checks.py` §1 |
| Actual two-loop tuning `ℓ(β_N)=log N+O(1)`; `T_{a,c1}` has max strip `πc1/2=11/(6π)=δ_*` and `A_N=Θ((log N)^{-51/121})→0` for every `a>0`; `B°` fails eventually | `PROVED` asymptotic + `NUMERICAL` table | §4.2, `checks.py` §1.6 |
| Multi-state exact sum rule `B° ⇔ Σ_j e^{-A_{j,N}}≤δ`; necessary `A_1≥a_*`; sharp shift `+\log(d−1)`/`+\log R_N`; purity `+\frac12\log R_N` | `PROVED` | §3.1 |
| Equal-multiplicity positive PF family `T_m=rI+(1-r)uu^T`; max strip `y_0(m)=arctan(π/\log m)`; exact threshold `c≥a_*+\log m`; unshifted `a_*+ε` criterion refuted for `2≤m` and `0<ε<\log m` | `PROVED` + `NUMERICAL` residual | §3.2-3.3, `checks.py` §2 |
| Distinct-eigenvalue spectral failure window `η<−\log(e^ε−1)` | `PROVED` / `NUMERICAL` table | §3.4, `checks.py` §2.6 |
| Actual Wilson principal box `P=18T_0²`; `δ_pos=π/(36T_0²)`; `δ_*/δ_pos=(66/π²)T_0²≥60.1848` (`T_0≥3`), grows as `N²s²`; star exit `N_exit=2.653857` | `PROVED` arithmetic | §5.1, `checks.py` §3 |
| Actual Wilson `B°`/`(B_tun)`, positive lower bound on `−T_0 log(λ1/λ0)` at weak coupling, rank/multiplicity control, `(P)`, `E`, `(H2)`, mass gap | `OPEN` | §5.2 |

**Bottom line.** Opening 6 is settled at the abstract analytic PF level: the two-state criterion `-N log(λ1/λ0)≥a_*` is **exact** (with `ε` giving a uniform margin), while the unshifted `a_*+ε` criterion is **false** in the multi-state class and the sharp repair is the full excited-trace sum rule / `+\log(d−1)` (or `+\log R_N`, or `+\frac12\log R_N` with purity) shift. Zero-free strips-even maximal and at the exact critical width `δ_*=11/(6π)` of the actual two-loop tuning-do not control the edge exponent (`T_{a,c1}` with any `a>0` fails eventually). Actual 4D SU(2) Wilson `(B_tun)` remains `OPEN`; no actual-Wilson claim is made. External context is taken from the report survey (Clay still unsolved; no external 4D input), with no external shortcut used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
