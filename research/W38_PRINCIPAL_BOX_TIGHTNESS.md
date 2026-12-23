# report - Principal-box limit: integer-moment tightness theorem, sharp escape counterexamples, anisotropic all-L block-spin equivariance, and exact 2D SU(2) / 3D Z2 testbeds

**Slot:** report (Campaign C03, Proof/Breach 1) · **Wave:** report
**Scope:** principal-box `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`; tightness/escape and all-`L` block-spin equivariance.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`. Every positive result below is an exact theorem about abstract positive spectra/counting measures or exact finite-dimensional/2D reduced models; **no actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)` or `E` claim is made.** Actual 4D Wilson stays `OPEN`.

---

## 0. One-screen verdict

1. **Actual 4D SU(2) Wilson along the principal tuning remains `OPEN`:** `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E` are all unproved and no actual-Wilson counterexample is constructed. Nothing here is a Clay/top-tier/a candidate result.
2. **New Theorem 1 (integer-moment tightness theorem for `(CTL)_s`, `PROVED` abstract).** Fix a centre sector and write `λ_{N,j}=e^{-E_{N,j}}∈(0,1]`, `L_N(t)=Σ_j λ_{N,j}^t`. Define the finite measures `σ_N:=Σ_j λ_{N,j} δ_{λ_{N,j}} = x μ_N` on `[0,1]`. If all integer-time traces `L_N(k)` converge finitely for every integer `k≥1`, then:
   - `σ_N` converges weakly on `[0,1]` to a unique finite measure `σ` with moments `∫x^k dσ=L_{k+1}` (`k≥0`, total mass `L_1`); `μ_N` converges vaguely on `(0,1]` to a counting measure `μ` with `σ|_(0,1]=xμ`;
   - **all real `t≥1` converge automatically**, `L_N(t)→∫x^{t-1}dσ`, without any tightness assumption;
   - `(CTL)` for all `t>0` is equivalent to uniform exponential tightness `(U)` (`∀t>0 sup_N L_N(t)<∞`), equivalently to boundedness/tightness at a sequence `t_k↓0`, equivalently to convergence of `L_N(t_k)` at a sequence `t_k↓0`.
   Under `(U)`, the escape atom at `λ=0` vanishes (`σ({0})=0`) and the limit is the Laplace transform of a locally finite counting measure. Thus the all-`t` `(CTL)_s` problem reduces exactly to **(I) integer-time trace convergence + (U) small-`t` tightness**; failure without `(U)` can occur only on `0<t<1` through UV mass near `λ=0`.
3. **Sharpness (`COUNTEREXAMPLE`, exact).** (a) Power-law cloud `N=m³`, `m²` levels at `λ=1/m³`: `L_N(t)=m^{2-3t}` converges at every integer `k≥1` (to 0) but diverges for every `t<2/3` (threshold `2/3`, `L_N(2/3)=1`). (b) Slow cloud: two levels at `1/2` plus `⌊N/log N⌋` levels at `1/N`: integer traces converge to `2^{1-k}`; `σ=δ_{1/2}` has no atom at 0 and the formal limit integral `∫x^{t-1}dσ=2^{1-t}` is finite for all `t>0`, yet `L_N(t)~N^{1-t}/log N→∞` for every `0<t<1`. So neither integer moments nor finiteness of the formal negative-moment integral suffices without uniform integrability/tightness.
4. **All-`L` block-spin equivariance (`PROVED`; extends report/036/039).** For the straight-path block map with arbitrary **anisotropic** integer block factors `L_μ≥2` and arbitrary block origins `r_μ`, on any compact connected gauge group, the coarse spatial Polyakov loop in direction `μ` equals the aligned fine Polyakov loop (up to cyclic conjugation), so centre characters and centre-sector labels agree for every `L_μ≥2`; `spec_{≠0}` and all sector traces are exactly equivariant. Exact 2D `Z_2` anisotropic rational check: `t_c=t^{L_xL_t}`, `r_f^{L_t}=r_c^S`.
5. **Quantifier erratum for ray-wise `(RG-LIM)` (`COUNTEREXAMPLE`, abstract spectra).** Convergence along every `2^K`-adic ray with the **same** ray limit for every starting `N_0` does **not** imply `(CTL)`: set `λ_N=1/2` except `λ_{N_j}=1/3` at `N_j=2^{2j}(2j+1)`; every ray is eventually `1/2` (limit `2^{-t}`), while the diagonal `N_j` has limit `3^{-t}`. Full `(CTL)` needs uniform cross-ray/cofinal control, not only ray-wise convergence/agreement.
6. **Certified testbeds (`PROVED` exact / `NUMERICAL` finite data, not 4D Wilson).** Exact 2D SU(2) tuning reproduces `β_N={24.4942,96.4987,384.4997,1536.4999}` (`N=4,8,16,32`), `E_{1/2}=2` exactly, `E_1→16/3`, `E_{3/2}→10`, flux traces converging to `0.135381…` at `t=1`, `X_cont(1)=0.13121136`. Exact 2+1D (3D spacetime) `Z_2` gauge transfer matrix on spatial `2×2` torus has 32 gauge orbits, exact rational traces at `t=2/5` matching float, and all 32 eigenvalues of symmetric `V^{1/2}KV^{1/2}` strictly positive (`min 0.916448`, `max 4261.633` at `β=0.4`).

---

## 1. Setting and inherited finite-`N` objects

Fix `s>0`, `N`, `T_N=⌊Ns⌋`, `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T‖=e^{-H_{N,s}/N}`, centre decomposition `e∈Z_2^3`, ordered levels `E_{e,j}^{(N,s)}≥0` (`j≥j_e`, `j_0=1` vacuum excluded, `j_e=0` for `e≠0`), and exact finite-`N` identities (`QUOTE`/`PROVED` report/`CONTINUUM_HAM`):

`L_{e,N}^{(s)}(t)=Σ_{j≥j_e} e^{-tE_{e,j}^{(N,s)}}`, `t>0`; `X_N(s)=log Tr R_{N,s}^{T_N}=log(1+Σ_e L_{e,N}^{(s)}(s_N))`.

Definitions (`QUOTE`): `(CTL)_s` = all `e` and all real `t>0`, `L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)<∞`; `(P)` = ordered finite level convergence in every sector (no escape); `(FV-LIM)` = `(CTL)_s` plus infinite-atom discrete Laplace limits; `(RG-LIM)_s` = convergence of exact fixed-coarse-spacing coarse-action traces along a block subsequence; `c=1/8192`, `δ=e^c−1`.

Fix one sector `e,s`, drop labels, and set
`λ_{N,j}:=e^{-E_{N,j}}∈(0,1]`, `μ_N:=Σ_j δ_{λ_{N,j}}` on `(0,1]`, `σ_N:=Σ_j λ_{N,j}δ_{λ_{N,j}}` (a finite measure: `σ_N([0,1])=L_N(1)<∞`), and
`L_N(t)=∫_{(0,1]} x^t dμ_N(x)=∫_{(0,1]} x^{t-1}dσ_N(x)` for `t>0`.

---

## 2. New Theorem 1 - integer moments plus small-time tightness equal `(CTL)_s`

> **Theorem 1 (`PROVED`, abstract positive counting spectra).** Assume
> **(I)** `L_N(k)→L_k∈[0,∞)` as `N→∞` for every integer `k≥1`.
> Then:
> 1. `σ_N` converges weakly on `[0,1]` to a unique finite positive Borel measure `σ` with `∫_{[0,1]}x^k dσ=L_{k+1}` (`k=0,1,2,…`) and total mass `σ([0,1])=L_1`; every atom of `σ` at `x∈(0,1]` has multiplicity `σ({x})/x∈ℕ`.
> 2. `μ_N→μ` vaguely on `(0,1]` for a counting measure `μ=Σ_{x>0}m(x)δ_x` (`m(x)∈ℕ`), with `σ|_(0,1]=xμ`. Let `m_0:=L_1−∫_0^1 x\,dμ(x)=σ({0})∈[0,L_1]` be the escape mass at `λ=0`. For every real `t≥1`,
>    `L_N(t)→∫_{[0,1]}x^{t-1}dσ(x)` (finite; at `t=1` this is `L_1` including `m_0`, at `t>1` the value at `x=0` is 0, so the limit is `∫x^t dμ`).
> 3. The following are equivalent:
>    (i) `L_N(t)` converges finitely for every real `t>0` (sector `(CTL)_s`);
>    (ii) `(U)`: `sup_N L_N(t)<∞` for every `t>0`;
>    (iii) `sup_N L_N(t_k)<∞` for some sequence `t_k↓0`;
>    (iv) `L_N(t_k)` converges finitely for some sequence `t_k↓0`.
>    If these hold, then `σ({0})=0`, `σ=xμ` on `[0,1]`, all real `t>0` converge to `L(t)=∫_{(0,1]}x^{t-1}dσ(x)=Σ_j λ_j^t`, and `L(t)` is the Laplace transform of a locally finite counting measure in `E=-log λ` with integer multiplicities.
>
> **Proof.** (1) `σ_N` are finite measures on compact `[0,1]` with total masses `L_N(1)→L_1`, hence tight; every subsequential weak limit `χ` satisfies `∫x^k dχ=L_{k+1}` for all `k≥0` by (I) and `x^k` continuous on `[0,1]`. Weierstrass density of polynomials in `C[0,1]` gives uniqueness of `χ=:σ`, hence `σ_N→σ` weakly. For atom multiplicities, on compact `B⊂(0,1]` we have `μ_N(B)=∫_B x^{-1}dσ_N≤(min B)^{-1}L_N(1)` uniformly; extracting a subsequence on which the integer `μ_N(B)` is constant and the finitely many atoms converge gives integer atoms, and a diagonal argument over a countable cover of `(0,1]` gives vague convergence `μ_N→μ` to a counting measure; on `B`, positive continuous `x` gives `∫φ\,dσ_N=∫xφ\,dμ_N→∫xφ\,dμ=∫φ\,d(xμ)`, so `σ=xμ` on `(0,1]`. The remaining mass at 0 is `m_0`. (2) For `t=1`, `L_N(1)=σ_N([0,1])→σ([0,1])=L_1`. For `t>1`, `x↦x^{t-1}` is continuous on `[0,1]` (value 0 at 0), so weak convergence gives `L_N(t)=∫x^{t-1}dσ_N→∫x^{t-1}dσ∈[0,∞)`. (3) (i)⇒(iv)⇒(iii) trivial; (iii)⇒(ii) because `x∈[0,1]` implies `x^t≤x^{t_k}` for `t_k<t`, so `sup_N L_N(t)≤sup_N L_N(t_k)<∞`; (ii)⇒(i): for any `t>0` choose `t_0∈(0,t)` and `C:=sup_N L_N(t_0)<∞`. For `t≥1`, (2) applies. For `0<t<1`, split at `ε∈(0,1)`: on `[ε,1]`, `x^{t-1}` is bounded continuous, so `∫_{[ε,1]}x^{t-1}dσ_N→∫_{[ε,1]}x^{t-1}dσ`; on `[0,ε)`, `∫_{[0,ε)}x^{t-1}dσ_N≤ε^{t-t_0}∫x^{t_0-1}dσ_N=ε^{t-t_0}L_N(t_0)≤Cε^{t-t_0}`, uniformly in `N`. Thus `(∫x^{t-1}dσ_N)` is Cauchy and bounded, and its limit `J_t` satisfies `∫x^{t-1}dσ≤J_t` (lower semicontinuity/truncation) and `J_t≤∫_{[ε,1]}x^{t-1}dσ+Cε^{t-t_0}→∫x^{t-1}dσ` as `ε↓0` (monotone convergence), so `J_t=∫x^{t-1}dσ<∞`. Finally `σ({0})=0` because if `t_0<1`, `σ_N([0,ε))≤ε^{1-t_0}L_N(t_0)≤Cε^{1-t_0}→0` uniformly, so `σ({0})=0`. Conversely (i)⇒(iv) with any `t_k→0`; (iv)⇒(iii) since convergent real sequences are bounded. The assertions about `μ` and the Laplace transform follow from (1)+(2)+(σ({0})=0). ∎

**Remark 1.1 (relation to report results).** report proved `(CTL)⇔(U)+(V)` (`V`=vague convergence) and Vitali propagation from a convergence set accumulating above `a`. Theorem 1 replaces `(V)` by the far more checkable **integer-time** convergence (I), and shows integer convergence already yields the full finite measure `σ` and all real `t≥1`; the only missing ingredient for `0<t<1` is uniform integrability/tightness `(U)`. report's finite-sampling barrier (PTE/Thue-Morse) remains valid: finitely many traces do not determine a spectrum; Theorem 1 uses **all** positive integers plus tightness.

**Remark 1.2 (what a proof of actual Wilson `(CTL)_s` now needs).** Either (a) prove `(I)` and `(U)` (or `(I)` plus `L_N(t_k)` convergence at a sequence `t_k↓0`), or (b) prove `(U)` plus convergence on an accumulating set (report Vitali). Under `(I)`, if `m_0>0`, then for `t>1` the limit excludes `m_0` while at `t=1` it includes `L_1`, so `(CTL)` fails at `t=1` by the jump; hence `(CTL)` forces `m_0=0`. Under `(CTL)`, report's escape dichotomy and `(P)⇔lim_{t↓0}L(t)=∞` in every sector remain exact.

---

## 3. Sharp counterexamples (`COUNTEREXAMPLE`, exact spectra)

All families are positive trace-class, normalized (divide by top eigenvalue or add a vacuum level at `E=0`), finite multiplicity at each `N`; they are abstract spectral sequences, not claimed to be actual 4D Wilson.

### 3.1 Power-law border cloud (`L_N(k)` converges for every integer `k`, `(CTL)` fails below threshold)

Let `N=m³` (`m→∞`), take `M_N=m²` levels all at `λ=1/N=1/m³` (`E=3 log m`). Then
`L_N(t)=M_N λ^t=m^{2-3t}`.
For every integer `k≥1`, `L_N(k)=m^{2-3k}→0` (`L_1=0`), so (I) holds with `σ=0` (all `σ`-mass escapes to 0). But:
`t>2/3: L_N(t)→0`; `t=2/3: L_N(t)=1` for all `m`; `t<2/3: L_N(t)→+∞`.
Thus `(U)` fails exactly on `[0,2/3)`, `(CTL)` fails for every `0<t<2/3`, while integer times and all `t≥2/3` converge. General power law `M_N=⌊N^α⌋` at `λ=1/N` gives threshold `t_c=α`; integer convergence holds iff `α<1`.

### 3.2 Slow cloud with no atom at 0 and finite formal negative-moment integral

Take two fixed levels at `λ=1/2` plus `M_N=⌊N/log N⌋` levels at `λ=1/N`. Then
`L_N(t)=2·2^{-t}+M_N N^{-t}=2^{1-t}+⌊N/log N⌋N^{-t}`.
For every integer `k≥1`: `k=1` gives `1+O(1/log N)→1`; `k≥2` gives `2^{1-k}+O(N^{1-k}/log N)→2^{1-k}`. So (I) holds and the limit measure is `σ=δ_{1/2}`: **no atom at 0**, `m_0=0`, and the formal integral `∫x^{t-1}dσ=2^{1-t}` is finite for all `t>0`. Nevertheless for every `0<t<1`, `⌊N/log N⌋N^{-t}~N^{1-t}/log N→+∞`, while for `t≥1`, `L_N(t)→2^{1-t}`. This proves that `(I)` plus atom-free `σ` plus finiteness of `∫x^{t-1}dσ` does not imply convergence at `t<1`; uniform integrability/tightness `(U)` is genuinely necessary. Numeric table (checks §S2): `t=0.5`: `2.68,3.51,12.26,73.80` at `N=10,100,10^4,10^6`; `t=1.5`: `0.8336,0.7281,0.7082,0.7072` approaching `2^{-0.5}=0.7071`.

### 3.3 Diagonal escape across dyadic rays (ray-wise `(RG-LIM)` is not `(CTL)`)

Fix `L=2`. Define one-level spectra `λ_N∈(0,1]` by `λ_N=1/2` except at `N_j:=2^{2j}(2j+1)` (`j≥1`), where `λ_{N_j}=1/3`. Then `L_N(t)=λ_N^t`.
For every fixed odd `m`, the ray `N_K=2^K m` contains at most one exception `N_j` (the odd parts `2j+1` are distinct), so `L_{N_K}(t)→2^{-t}` for every `t>0`; indeed every ray has the **same** ray limit `2^{-t}`. But along the diagonal `N_j→∞`, `L_{N_j}(t)=3^{-t}≠2^{-t}` for every `t>0`; full `(CTL)` fails. Consequently even "`(RG-LIM)` along every `N_0` ray with common ray limit" is logically insufficient for `(CTL)` without uniform cross-ray/cofinal control. (This is an abstract spectral-sequence counterexample, not an actual Wilson family; it isolates the quantifier gap in wording of the `(CTL)⇔(RG-LIM)` reformulation.)

---

## 4. All-`L` anisotropic block-spin equivariance (`PROVED`) and sharp 2D check

Let `G` be compact connected (e.g. `SU(2)` or finite abelian centre group), `A` a positive gauge-invariant action on the periodic 4D torus with sides `L_μ S_μ` (μ=0,1,2,3; μ=0 Euclidean time), with trace-class transfer operators. For integers `L_μ≥2` and block origins `r_μ∈{0,…,L_μ−1}`, define the straight-path block map
`V_{y,μ}:=∏_{j=0}^{L_μ−1} U_{x(y)+j e_μ,\,μ}`, where `x(y)_ν=L_ν y_ν+r_ν` for all `ν`, and push forward `e^{-(B_L A)(V)}:=∫_{Q_b^{-1}(V)}e^{-A(U)}dν_V(U)` with conditional Haar probability on the fibre.

**Proposition 2 (`PROVED`).** For every choice of integers `L_μ≥2` and origins `r_μ`:
1. `Z_fine=Z_coarse` torus-by-torus; by the Fredholm determinant/power traces, `spec_{≠0}(T_A^{M_0})` matches `spec_{≠0}(T_{B_LA})` on the blocked torus (for time blocking `M_0=L_0 M`), giving `E_{e,j}^{(N',s)}(B_LA)=E_{e,j}^{(N,s)}(A)` and `L_{e,N'}^{(s)}(t;B_LA)=L_{e,N}^{(s)}(t;A)` for all `t>0`.
2. **Same centre label for every `L_μ≥2`:** the coarse spatial Polyakov loop in direction `μ` on coarse site line `y` is the product of `L_μS_μ` fine spatial links in direction `μ` on one aligned fine line, traversing every link exactly once; sweeping the coarse cycle gives the fine Polyakov loop at `x_⊥=L_⊥y_⊥+r_⊥` up to a cyclic shift (conjugate holonomy). Centre characters are conjugation-invariant, so the coarse and fine centre holonomies agree in `Hom(π_1(T^3),Z(G))` and the same sector label `e` matches for every `L_μ≥2` (no oddness or coprimality condition).
3. Anisotropic `⇔` isotropic on the diagonal `L_μ=L`; the same-sector identity specializes to report/036/039's straightened-path result and generalizes it to anisotropic block factors, arbitrary origins, and arbitrary compact connected gauge group.

**Exact 2D `Z_2` rational check (`checks.py` §S4, `PROVED`).** On a 2D `Z_2` gauge torus spatial cycle length `L` has transfer ratios `r(L,β)=(tanhβ)^L`; blocking by spatial `L_x` and temporal `L_t` gives exact rational identity `t_c=t^{L_xL_t}` (`t=tanhβ`), `r_f^{L_t}=r_c^S` for all `S≥1`; checked with `t=3/5`, `L_x,L_t∈{2,3,4}`, `S∈{1,2,3,4}` (example `L_x=L_t=2`: `t_c=81/625`).

---

## 5. Certified computations (`checks.py`, 77 PASS / 0 FAIL)

### 5.1 2D SU(2) Wilson exact principal tuning (not 4D)

Solve `N²[−log(I_2(β_N)/I_1(β_N))]=σ` with `σ=s=1` via log-stable Bessel series: `β_N=24.4942, 96.4987, 384.4997, 1536.4999` for `N=4,8,16,32` (matches report values and `N²/β_N→2/3`); `E_{1/2}=2.000000000` exactly at every `N`; `E_1→16/3=5.3333…`; `E_{3/2}→10`. Flux-sector traces `L_{1,N}(t)` (half-integer `j`):
`t=0.25`: `0.692036,0.691599,0.691573,0.691572`; `t=0.5`: `0.374689,0.374630,0.374626,0.374626`; `t=1`: `0.135382,0.135381,0.135381,0.135381`; `t=1.5`: `0.0497874`; `t=2`: `0.0183156` - finite uniform values (tightness) and integer-time convergence to continuum sums. `X_cont(1)=log(1+flux+neutral)=0.13121136`, consistent with report threshold `s*=2.122598951`. Exact arithmetic checks §S0/S1/S2/S4; exact rational traces in §S5.

### 5.2 2+1D (3D spacetime) `Z_2` gauge transfer matrix on spatial `2×2` torus

Gauge-orbit reduction gives 32 orbits (all nonconstant orbits size 8; spatial 8 links, 4 plaquettes). We construct the symmetric transfer operator `S=V^{1/2}KV^{1/2}` with `t=tanhβ` (`V=cosh^P∏_p(1+tU_p)`, `K` from summing temporal links) and `M` on orbit indicators:
- `β=0.4`: `Tr T=9.3269093893e3`, `Tr T²=2.1491475512e7`.
- Exact rational at `t=2/5` (`β=atanh(2/5)`): `Tr M=2277077487616/244140625`, `Tr M²=1280991763604172131270656/59604644775390625`; matches direct float `t=2/5` to `<1e-9` (`PROVED` exact).
- All 32 eigenvalues of `S` are strictly positive (`min=9.164480e-1`, `max=4.261633e3`; top six `3.095e2, 4.329e2×2, 8.847e2×2, 4.262e3`), `Σeigs=Tr T`, `Σeigs²=Tr T²`; `Tr T(β=0.2)=4.879402e3`, `Tr T(β=0.8)=3.631150e4`. This certifies exact finite-group 3D transfer positivity/finite spectra used to test trace/tightness bookkeeping, not a 4D gauge statement.

### 5.3 Exact 2D `Z_2` face-subset expansion check

For `2×2` 2D `Z_2` torus, high-temperature expansion gives only empty/full face subsets (`P=LM`): `Z=2^{2P}\cosh^Pβ(1+(\tanhβ)^P)` factored; rational check at `t=1/3`, `P=4`: `Zfac=256(1+1/81)`. (Supports §4 rational block test.)

---

## 6. Red-team audit / errata

- **No error found in report/034/036/039 all-`L` sector matching for straight-path maps:** our Proposition 2 agrees with report §2.4/039 §2.1 and extends it to anisotropic factors, origins and general compact groups. The old report odd-`L` restriction is correctly retired for straight paths.
- **Quantifier wording fix (new):** report §2.3 says full `(CTL)_s` "additionally requires agreement (and floors) along every cofinal block sequence." Our §3.3 shows that even convergence along every `2^K`-adic ray with common ray limit `2^{-t}` does not imply `(CTL)` (diagonal escape `N_j=2^{2j}(2j+1)`), so one needs *uniform* cross-ray/cofinal control (e.g. diagonal convergence or uniform `(I)`/`(U)` bounds), not pointwise ray limit agreement alone. This is a quantifier refinement, not a contradiction of any report proved statement.
- **Theorem 1 vs report finite-sampling barrier:** no conflict: PTE(4,3)/Thue-Morse forbid replacing all integer times by finitely many samples; Theorem 1 assumes all `k≥1` plus `(U)` (or a small-`t` sequence). Check §S2 verifies both the PTE-type sharpness family and Theorem 1's exact boundary.
- **Theorem 1 vs report escape dichotomy:** under `(I)` alone, `σ({0})=m_0` can be positive and `L(t)` jumps at `t=1`; `(U)` kills `m_0`. Under full `(CTL)` the limit is continuous/Laplace of counting measure and `(P)⇔lim_{t↓0}L(t)=∞` (report/034). Check §S2 slow cloud confirms even `m_0=0` and formal finiteness do not give `(CTL)` without UI.
- **Inherited constants audited (checks §S0):** `c=1/8192`, `δ=1.2207776338377108e-4`, `a_*=9.010852311502157`; `log(3/δ)=10.109464600170`, `log(7/δ)=10.956762460557`. 2D SU(2) threshold and `β_N` match report; `X_cont(1)=0.13121136` (using vacuum+flux+neutral, not flux alone). 2D `Z_2` anisotropic identity reduces to report isotropic `t^{L²}` at `L_x=L_t=L`.
- **Scope caveats:** (i) Theorem 1/Proposition 2/§3 are exact abstract statements; they do not prove actual 4D Wilson `(I)`, `(U)`, `(CTL)` or `(P)`. (ii) §5.1 is exact 2D SU(2), §5.2 is exact 2+1D finite-group transfer, not 4D Wilson. (iii) The diagonal ray example is a spectrum sequence, not a block-spin-equivariant Wilson family; it only refutes the logical implication "ray-wise convergence ⇒ `(CTL)`".

---

## 7. Consumer bridge (C03/C04/C05/C06, mass-gap route)

- **To `(CTL)_s` / `(P)` / `(FV-LIM)`:** Theorem 1 gives the exact minimal split: prove integer-time convergence (I) and small-`t` tightness (U) (or `L_N(t_k)` convergence for `t_k↓0`). Then `(CTL)_s` is automatic, and `(P)`/`(FV-LIM)` reduce to the infinite-atom test `lim_{t↓0}L_{e}(t)=∞` in every sector (report/034). If only (I) is proved, all `t≥1` follow and only the UV window `0<t<1` remains; the escape mass `m_0` measures the `t=1` discontinuity.
- **To `(B_tun)`/C05:** `(B_tun)` needs only one finite-time trace inequality, not `(P)`; Theorem 1 shows integer-moment convergence gives the finite measure `σ` (moments `L(k+1)`), with `L(1)=m_0+σ((0,1])`, so all-`t` estimates at small `t` are not needed for `(B_tun)` but are needed for `(CTL)`. A jump `m_0>0` is compatible with single-time bounds and must be tracked in any trace-only proof.
- **To C04 flux sectors:** Theorem 1 is sector-by-sector (`e∈Z_2^3`); each sector has its own `σ_e`, escape mass `m_{e,0}`, and integer-moment limit; the earlier working reports twist-sector dictionaries can be applied independently without cross-sector compactness.
- **To `(RG-LIM)`/C03:** Proposition 2 gives exact anisotropic/all-`L` equivariance, so fixed-coarse-spacing coarse actions can be tested at any `L_μ≥2`; but §3.3 warns that ray-wise coarse convergence must be supplemented by uniform cross-ray control (or direct full-sequence convergence) to yield `(CTL)_s`.
- **To C06 adaptive truncation:** the finite measures `σ_N=Σ e^{-E}δ_{e^{-E}}` and their integer moments `L_N(k+1)` are natural observables for certified truncation; tail control in `σ_N` near 0 at fixed small `t_0` is precisely condition `(U)`, matching the additive-tail direction of report truncation lemmas.
- **Actual 4D Wilson remains `OPEN`:** no new Wilson estimate is proved; the missing inputs are `(I)` (convergence of all integer-time traces along actual principal tuning) and `(U)`/small-`t` tightness (uniform UV-tail/density control), or an equivalent compactness/analyticity input for exact coarse actions.

---

## 8. Reproducibility

From the slot directory run `python3 checks.py` (stdlib only, deterministic, reads no files); it prints **77 PASS / 0 FAIL** and exits 0. Sections: S0 constants; S1 sigma-moment/Newton identities; S2 power-law/slow-cloud/diagonal-ray exact counterexamples; S3 2D SU(2) tuning and sector traces; S4 2D Z2 anisotropic block ratios; S5 2+1D Z2 transfer matrix, exact rational traces, symmetric positivity and eigenvalue identities. Log saved as `checks.log`.

**Final labels.** Theorem 1, Proposition 2, and exact identities: `PROVED` (abstract/exact finite-dimensional). Counterexample families §3: `COUNTEREXAMPLE` (abstract positive spectra; not actual 4D Wilson). 2D SU(2)/3D Z2 numeric tables: `NUMERICAL`/exact finite computation. Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, `E`: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
