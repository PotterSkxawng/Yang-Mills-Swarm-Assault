# earlier report (C10 E2) - Certified terminal-landing budgets, 2D SU(2) Wilson counterexample to naive `(CB0)_X ⇒ (CB1)_ψ`, and all-`n` strip-decimation nonclosure

## Integrator card

- **Exact claims / labels:**
  1. **Rank-aware `(CB1)` terminal-landing feasibility region (PROVED, exact spectral algebra + certified rational intervals).** Let `b=1/8192`, `τ=1/4097`, terminal coarse datum `X_coarse ≤ b−δ` (`δ≥0`), total multi-step `ψ`-residual `E=Σ_r(2ε_{r,1}+ε_{r,2})≥0` (`E<τ`), and at most `m` excited transfer modes (`m∈ℕ`, or `m=∞`). With `h_m(x)=2x−log(1+(e^x−1)²/m)`, terminal landing `ψ_fine≤τ` is guaranteed iff
     `δ ≥ δ_min(m,E) := b − log y_max(m,K)`, `K=e^{τ−E}`, `y_max(m,K)=(√(K m(m+1−K))−K)/(m−K)`,
     equivalently `δ_min(m,E)=b−log[(√(K m(m+1−K))−K)/(m−K)]`. The region is sharp (attained at rank `m+1` equal excited weights). Rank-free limit `δ_min(∞,E)=1/33562624+E/2`; rank-1 (`m=1`) at `E=0`: `δ_min(1,0)=b−x_*` with `x_*=0.0001220479662138270111…`; `E=δ` gives exact threshold `E≥1/16781312` (recovers earlier report slack), and `E=0` recovers earlier report thresholds `c_m`. Certified table and enclosures in `certify.py` §B.
  2. **Erratum (PROVED arithmetic).** The earlier report value `x_*=0.0001220479661001864` is **not** a root of `g(x)=1/4097`: certified `g(x_123)−1/4097 < −2.273×10^{-13}`. The certified root is `x_*=0.0001220479662138270110…` (matches earlier report/129/131/135).
  3. **Certified 2D SU(2) Wilson lattice-gauge `COUNTEREXAMPLE` to the naive `(CB0)_X ⇒ (CB1)_ψ` reading (model class only; 4D OPEN).** At exact rational `β=69923/50000=1.39846`, box `T0=2` (ring `2T0×T0`), certified rational intervals give
     `X_T ∈ [1.22055487944381008993, 1.22055487944381008993]×10^{-4} < 1/8192=1.220703125×10^{-4}`,
     `ψ_T ∈ [2.44096076718225294061, 2.44096076718225294061]×10^{-4} > 1/4097=2.4408103490358799×10^{-4}`,
     and `ψ_T < 1/4096`, with `X`-margin `1.482×10^{-8}`, `ψ`-margin `1.504×10^{-8}` above `1/4097` and `4.455×10^{-8}` below `1/4096`. Effective rank parameter `m_eff∈(1,2)` (`1.000012749`), i.e. the 2D model sits near the rank-2 extremizer `g`. Sign-change brackets: `X=1/8192` at `β∈(1.398484,1.398485)`; `ψ=1/4097` at `β∈(1.39844,1.39845)`. Exact side-2 RG invariance `r_n→r_n^4` verified at `β=7/5,T0=2`; inherited earlier report 2D landing values reproduced. **No actual 4D Wilson statement is made.**
  4. **All-`n` 2D SU(2) strip-decimation nonclosure theorem and generated multi-loop couplings (PROVED, 2D model class; 4D analog OPEN).** For a strip of `n≥2` adjacent Wilson plaquettes, the exact decimated weight is `W_{n,x}(V)=Σ_j c_j(x)^n/d_j^{n−1} χ_j(V)` (`d_j=2j+1`, `c_j(x)=d_j I_{d_j}(2x)/x`). It is never a single-coupling Wilson weight `A exp(y χ_{1/2}(V))` near `x=0`: matching the spin-1/2 coefficient fixes analytic `y_n(x)` with `y_n(x)=x^n/2^{n−1}+O(x^{n+2})`, and the spin-1 mismatch has leading term
     `2^{-(2n−1)}((2/3)^{n−1}−1)·x^{2n} ≠ 0` for every `n≥2`;
     the spin-3/2 mismatch has leading term `2^{-(3n−2)}(3^{-n}−1/3)·x^{3n} ≠ 0`.
     For `n=2` this reproduces earlier report: `y_2=x²/2−x⁴/6+11x⁶/144−7x⁸/180+…`, spin-1 `−x⁴/24+x⁶/24−161x⁸/5760+23x^{10}/1440…`, spin-3/2 `−x⁶/72+x⁸/60−71x^{10}/5400…`. These mismatch characters `χ_j(V)` are the generated long-loop (multi-loop) couplings at orders `x^{2n}`, `x^{3n}`.
- **Scope:** exact finite/spectral/rational-interval algebra for any positive transfer operator (claims 1-2), and labelled 2D SU(2) Wilson model-class computations (claims 3-4). **Actual 4D SU(2) Wilson `A_K`, `(CB0)`, `(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap, Clay remain OPEN.**
- **Constants:** `b=1/8192`, `τ=1/4097`, `τ/2=1/8194`, `2b−τ=1/16781312`, `b−τ/2=1/33562624`, `x_*=1.220479662138270110…×10^{-4}`, `δ_min(1,0)=2.2346286173×10^{-8}`, `δ_min(∞,0)=2.9795048206×10^{-8}`.
- **Files:** `the working archive report/CLAIM.md`; `the working archive report/code/certify.py`; `the working archive report/logs/certify.log` (**36 PASS / 0 FAIL**, exit 0, pure Python 3 stdlib, deterministic, reads no files); this `REPORT.md`.
- **One-line public summary:** Certified rank-aware `(CB1)` terminal-landing budgets with a corrigendum, a certified exact 2D SU(2) Wilson model counterexample to the naive trace-to-purity threshold, and an exact all-`n` 2D strip-decimation nonclosure theorem.
- **Opening exploited:** earlier report/121/123/129/131 sharp `(CB1)` envelope/rank thresholds and slack; earlier report `MULTISTEP_RG` exact propagation and 2D side-2 RG spectrum; earlier report exact 2D torus landing; earlier report C25-02 2-plaquette 2D decimation nonclosure.
- **Ledger item moved:** **C10-L2** (new exact `(CB1)` feasibility region/budget certificate + earlier report erratum; computational contribution, actual-Wilson target still OPEN) and **C10-L6** (exact all-`n` 2D strip nonclosure theorem + generated multi-loop couplings; 4D analog OPEN). *Lane note:* LANES assigns slot earlier report to C10-L2 computation; LEDGER row C10-L6 also names lane earlier report; both are covered with distinct methods.

---

## 1. Rank-aware `(CB1)` terminal-landing budget theorem (PROVED)

### 1.1 Setup and inherited spectral envelope

For a positive trace-class transfer operator with simple top eigenvalue normalized to `1` and time-`T` excited weights `p_i=r_i^T∈(0,1]`, put `s=Σ_{i≥2}p_i`, `q=Σ_{i≥2}p_i²`, `X_T=log(1+s)`, `ψ_T=2log(1+s)−log(1+q)`. The sharp rank-`m` envelope (earlier report Theorem 1; earlier report Theorem 1) is
`g(X)≤ψ_T≤h_m(X)`, `h_m(x)=2x−log(1+(e^x−1)²/m)`, `g=h_1`,
attained at rank `m+1` with equal excited weights `p_i=(e^x−1)/m` (`m=1` is rank 2 and minimizes `ψ` at fixed `X`). Here `m` is the number of excited modes (total transfer rank `≤m+1`).

### 1.2 Exact feasibility region with terminal `X`-slack and multi-step `ψ`-residual

Fix `b=1/8192`, `τ=1/4097`. Suppose at the terminal rung the coarse trace datum satisfies `X_coarse ≤ b−δ` (`δ≥0`), the transfer rank satisfies `m_exc≤m`, and the multi-step `(CB1)` telescope (MULTISTEP_RG Theorem 2) gives `ψ_fine = ψ_coarse + Σ_r Δψ_r` with total residual `E=Σ_r(2ε_{r,1}+ε_{r,2})≥0` (`|ΣΔψ_r|≤E`). Then a sufficient (and, over the class of positive spectra, sharp) condition for `ψ_fine≤τ` is
`h_m(b−δ)+E ≤ τ`. (1)

> **Theorem 1 (`PROVED`).** Let `0≤E<τ`, `K:=e^{τ−E}>1`, `m∈ℕ`. Condition (1) holds iff
> ```
> δ ≥ δ_min(m,E) := b − log y_max(m,K),    y_max(m,K) = ( sqrt(K m (m+1−K)) − K ) / (m − K).
> ```
> Moreover `y_max(m,K)>1`, `δ_min(m,E)` is strictly increasing in `m`, and `lim_{m→∞} δ_min(m,E) = b − (τ−E)/2 = 1/33562624 + E/2`. For `m=1, E=0`, `δ_min(1,0)=b−x_*` where `x_*=log y_max(1,e^τ)` is the unique root of `g(x)=τ`. If the same `ε_*=δ=E` is used, feasibility is exactly `E≥1/16781312`.

**Proof.** Set `x=b−δ`, `y=e^x>1`. Since `∂_x h_m(x)=2(m−s)/(m+s²)` with `s=e^x−1`, `h_m` is strictly increasing for `s<m`, in particular on `(0,b]` where `s<1/8191<1≤m`. Thus `h_m(b−δ)≤τ−E=:M` is equivalent to
`y² ≤ K(1+(y−1)²/m) ⇔ (m−K)y²+2Ky−K(m+1) ≤ 0`. (2)
The quadratic in (2) has discriminant `4K m(m+1−K)>0` (since `m+1−K>0` for `K≈1` and `m≥1`; for general `K<2` at `E<τ` it holds for all `m≥1`), and its roots are `(−K±√(K m(m+1−K)))/(m−K)`. At `y=1` the left side equals `m(1−K)<0`; the other root is negative or `<1`, and the unique root `>1` is `y_max(m,K)` above (the formula is regular through `m=K` by continuity). Hence (2) holds for `1<y≤y_max(m,K)`, i.e. `x≤log y_max(m,K)`, which is `δ≥b−log y_max(m,K)`. Sharpness: at equality with rational-approximable `x`, the rank-`(m+1)` spectrum with `p_1=…=p_m=(e^x−1)/m` attains `ψ=h_m(x)=τ−E`; any smaller `δ` violates. Monotonicity in `m` follows from `h_m(x)` increasing in `m` (so its `M`-root `y_max` decreases, hence `δ_min=b−log y_max` increases). Limit: `√(K m(m+1−K)) = m√K (1+O(1/m))`, so `y_max→√K`, `log y_max→M/2=(τ−E)/2`. `m=1,E=0`: `h_1(x)=g(x)`, root `x_*`. `E=δ`: `E≥1/33562624+E/2 ⇔ E≥1/16781312`. ∎

**Certified numbers** (`certify.py` §B; midpoints of outward-rounded rational enclosures of width `<10^{-60}`):

| `m` | `c_m=log y_max(m,e^τ)` | `δ_min(m,0)` | `δ_min(m,10^{-5})` |
|---:|---:|---:|---:|
| 1 | `0.0001220479662138270111` | `2.2346286173e−8` | `5.02294420321e−6` |
| 2 | `0.0001220442416054957950` | `2.60708945042e−8` | `5.02636982621e−6` |
| 3 | `0.0001220430001704192854` | `2.73123295807e−8` | `5.02751161142e−6` |
| 10 | `0.0001220412622461690004` | `2.9050253831e−8` | `5.02911003588e−6` |
| 100 | `0.0001220405919304133396` | `2.97205695867e−8` | `5.0297265477e−6` |
| ∞ | `1/8194=0.0001220405174517939957` | `1/33562624=2.9795048206e−8` | `5.02979504821e−6` |

Checks B1-B8 verify: `c_1` rounds to `0.00012204796621382701`; earlier report's misprinted value fails the root equation; earlier report's `m=2,3,5,10,100` table agrees to `<2×10^{-16}`; the quadratic residual at `y_max` is `<10^{-35}`; strict monotonicity and exact limit; `δ_min(∞,E)=1/33562624+E/2`; and the sharpness witness `h_m(b−δ_min(m,E))=τ−E` with failure at `δ_min+10^{-9}`.

### 1.3 Consumer reading for `(CB1)`

- If a terminal `(CB0)_X` datum gives `X_coarse≤b` exactly (`δ=0`), no `E≥0` works at any finite `m` or at `m=∞`, because `δ_min(m,E)≥δ_min(∞,E)≥1/33562624>0`. Some positive trace slack `δ` or a direct `ψ` datum is necessary; the exact needed slack is Theorem 1.
- If terminal rank `≤m+1` is known, the exact slack is `δ_min(m,E)` (smaller for smaller `m`), improving the rank-free conversion budget `1/33562624+E/2`. If the same number `ε_*` is both `X`-slack and `ψ`-budget, the exact threshold is `ε_*≥1/16781312`, matching earlier report's arithmetic as the `m→∞` case.
- This is a terminal-landing **budget** theorem: it does not supply actual-Wilson class membership, the exact coarse action `A_K`, or a 4D bound (`A_K`, `(CB0)`, `(CB1)` remain OPEN).

---

## 2. Certified 2D SU(2) Wilson torus testbed (COUNTEREXAMPLE, 2D model class)

### 2.1 Exact formulas and certified interval arithmetic

For 2D SU(2) Wilson theory on an `n×m` torus (earlier report; earlier report; MULTISTEP_RG §3),
`Z_{n×m}(β)=(2/β)^{nm} Σ_{d≥1} I_d(β)^{nm}`. Viewing `n=2T0` as spatial ring and `m=T0` as time, the normalized transfer eigenvalues are `ρ_d=(2/β)^n I_d(β)^n`, `ρ_1=1`, so with `r_d(β)=I_{d+1}(β)/I_1(β)` and `s=Σ_{d≥1} r_d(β)^{2T0²}`, `q=Σ_{d≥1} r_d(β)^{4T0²}`:
`X_T=log(1+s)`, `ψ_T=2log(1+s)−log(1+q)`.

`certify.py` implements exact-`Fraction` rational interval arithmetic with outward rounding at 220 bits, Taylor enclosures for `exp`/`log`/`sqrt`, and Bessel series `I_n(β)=Σ_k (β/2)^{2k+n}/(k!(k+n)!)` with rigorous geometric tail bounds (`s_tail<4.1×10^{-105}`, `q_tail<1.7×10^{-209}` at the witness).

### 2.2 Certified witness and brackets

At `β=69923/50000=1.39846`, `T0=2`:
- `X_T ∈ [1.22055487944381008993, 1.22055487944381008993]×10^{-4} < 1/8192=1.220703125×10^{-4}` (margin `1.48×10^{-8}`);
- `ψ_T ∈ [2.44096076718225294061, 2.44096076718225294061]×10^{-4} > 1/4097=2.4408103490358799×10^{-4}` (margin `1.504×10^{-8}`);
- `ψ_T < 1/4096=2.44140625×10^{-4}` (margin `4.455×10^{-8}`); effective rank parameter `m_eff=(e^{X_T}−1)²/(e^{2X_T−ψ_T}−1) ∈ [1.000012749,1.000012749]`, i.e. the model sits near the rank-2 extremizer `g`.

Sign-change brackets: `X_T=1/8192` at `β∈(1.398484,1.398485)`; `ψ_T=1/4097` at `β∈(1.39844,1.39845)`; at `β=1.39`: `X_T<1/8192` and `ψ_T<1/4097`; at `β=1.4`: `X_T>1/8192` and `ψ_T>1/4096`. Exact side-2 block propagation `r_n→r_n^4` (MULTISTEP_RG (3.1)) gives equal certified `X_T≈2.288114093284481×10^{-16}` on the fine `(2·T0)` box and on the coarse `r_n^4` action at `β=7/5,T0=2`. Inherited earlier report landing values `X(0.3626,2)=4.3653×10^{-9}`, `X(1,2)=1.1079×10^{-5}`, `X(2.2,3)=1.0125×10^{-6}` are reproduced inside certified brackets.

**Interpretation (scope-locked).** This is a concrete exact lattice-gauge counterexample **in the 2D SU(2) model class** showing that `X_T<1/8192` does not imply `ψ_T≤1/4097`, and it automatically satisfies the sharp universal bound `ψ_T<1/4096`. It is consistent with the rank-2 lower envelope `g(X_T)>1/4097` at `X_T≈1/8192` (the 2D excited spectrum has one dominant mode, `m_eff≈1.000013`). It does **not** assert anything about actual 4D SU(2) Wilson `(CB0)/(CB1)`.

---

## 3. 2D SU(2) strip decimation and generated multi-loop couplings (PROVED, 2D model class)

### 3.1 Exact strip decimation law

For one 2D SU(2) Wilson plaquette `exp(x χ_{1/2}(U))=Σ_j c_j(x) χ_j(U)` with `c_j(x)=d_j I_{d_j}(2x)/x`, `d_j=2j+1`. Gluing `n` plaquettes in a chain along `n−1` shared links (outer holonomy `V=a_1⋯a_n`) and using Schur orthogonality `∫_G dg χ_{j_1}(Ag) χ_{j_2}(g^{-1}B)=δ_{j_1j_2} χ_{j_1}(AB)/d_{j_1}` forces all plaquette labels equal, each internal link contributing `1/d_j`:

> **Theorem 2 (`PROVED`).** The exact decimation of an `n`-plaquette 2D SU(2) Wilson strip is the single-loop class weight
> `W_{n,x}(V)=Σ_{j≥0} b_j^{(n)}(x) χ_j(V)`, `b_j^{(n)}(x)=c_j(x)^n/d_j^{n−1}`.
> For every `n≥2`, `W_{n,x}` is not a single-coupling Wilson weight `A exp(y χ_{1/2}(V))` for any real `y` and small `x≠0`. The spin-1/2 matching defines a unique analytic `y_n(x)=q^{-1}(q(x)^n/2^{n−1})` (`q=c_{1/2}/c_0=x−x³/6+O(x⁵)`), and the spin-1 and spin-3/2 residual couplings have leading terms
> `b_1^{(n)}/b_0^{(n)} − c_1(y_n)/c_0(y_n) = 2^{-(2n−1)}((2/3)^{n−1}−1) x^{2n}+O(x^{2n+2})`,
> `b_{3/2}^{(n)}/b_0^{(n)} − c_{3/2}(y_n)/c_0(y_n) = 2^{-(3n−2)}(3^{-n}−1/3) x^{3n}+O(x^{3n+2})`,
> both with strictly negative coefficients for all `n≥2`.

**Proof.** The strip law is the sequential fusion `W_n = W_{n−1} ⋆ W_1`: `c_j^{(n)} = c_j^{(n−1)}c_j/d_j = c_j^n/d_j^{n−1}`. Wilson form requires `b_j^{(n)}/b_0^{(n)} = c_j(y)/c_0(y)` for every `j`. At `j=1/2`, `c_{1/2}/c_0=q` with `q(x)=x+O(x³)`, `q'(0)=1`, so `q(y)=q(x)^n/2^{n−1}` has a unique analytic inverse `y_n(x)~x^n/2^{n−1}`. At `j=1`, `c_1(x)/c_0(x)=x²/2+O(x⁴)`, hence LHS `~(x²/2)^n/3^{n−1}=x^{2n}/(2^n3^{n−1})`, while RHS `~y_n²/2=x^{2n}/2^{2n−1}`; subtract: `2^{-(2n−1)}((2/3)^{n−1}−1)`. At `j=3/2`, `c_{3/2}/c_0=x³/6+O(x⁵)`: LHS leading `x^{3n}/(6^n4^{n−1})=x^{3n}/(2^{3n−2}3^n)`, RHS `y_n³/6=x^{3n}/(6·2^{3n−3})`, difference `2^{-(3n−2)}(3^{-n}−1/3)`. Both nonzero for `n≥2`. ∎

### 3.2 Exact series certificate and relation to earlier report

`certify.py` §D uses exact `Fraction` series through degree 20: builds `c_j` from the Bessel series, verifies Peter-Weyl `Σ_j c_j²=c_0(2x)` and `r(q)=x`, then for `n=2..6` composes `y_n=q^{-1}(q^n/2^{n-1})` and checks the leading residual orders/coefficients exactly (D5): `n=2: −1/24, −1/72`; `n=3: −5/288, −1/432`; `n=4: −19/3456, −13/41472`; `n=5: −65/41472, −5/124416`; `n=6: −211/497664, −121/23887872`. For `n=2` it reproduces earlier report exactly: `y_2(x)=x²/2−x⁴/6+11x⁶/144−7x⁸/180+241x^{10}/11520−2809x^{12}/241920+O(x^{14})`; spin-1 residual `−x⁴/24+x⁶/24−161x⁸/5760+23x^{10}/1440+…`; spin-3/2 residual `−x⁶/72+x⁸/60−71x^{10}/5400+…`. The residual `χ_j(V)` terms are the generated long-loop/multi-loop couplings of exact strip decimation at orders `x^{2n}`, `x^{3n}`. This is a 2D model-class theorem; it does not assert 4D `A_K` nonclosure or any 4D Wilson estimate (`A_K` for actual 4D Wilson remains OPEN).

---

## 4. Corruption / negative controls

All controls pass (`certify.py` §E): tampered `ψ≤1/4097` witness claim and wrong-`β` claims are rejected (E1); increasing slack beyond `δ_min` by `10^{-6}` violates `h_1≤τ` (E2); corrupted root `y_max(1+10^{-6})` gives strictly positive quadratic residual (E3); dropping the Bessel tail shifts the `X` interval by `7.78×10^{-10}` and is detected against the rigorous `D=12` enclosure (E4); sign-flipped strip coefficient `+1/24` rejected (E5); dropping `c_{1/2}²` breaks Peter-Weyl (E6).

## 5. Ledger status change and consumer bridge

- **C10-L2 (`A_K`, `(CB0)/(CB1)`, actual Wilson):** status remains **OPEN for actual 4D Wilson**; this slot adds a `PROVED` exact terminal-landing budget criterion (Theorem 1) with certified constants, an erratum to the earlier report `x_*` quote, and a labelled 2D SU(2) model-class `COUNTEREXAMPLE` to the naive `(CB0)_X⇒(CB1)_ψ` implication. No exact `A_K` construction or actual-Wilson class-membership input is supplied.
- **C10-L6 (2D strip decimation/nonclosure):** adds the `PROVED` 2D model-class all-`n` strip decimation theorem and generated multi-loop couplings; actual 4D analog remains **OPEN**.
- **Consumers:** C10 Chief/Deputy and earlier report live ledger G10; C10-L2/L6 lanes; earlier report reproducibility chain. earlier report should correct `x_*` to `0.0001220479662138270110…`.

## 6. Reproduce

```
cd [redacted]/yang-mills
python3 the working archive report/code/certify.py > the working archive report/logs/certify.log
```
Expected: `SUMMARY: PASS=36 FAIL=0`, exit 0. Pure Python 3 stdlib, deterministic, no file reads, no third-party packages.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
