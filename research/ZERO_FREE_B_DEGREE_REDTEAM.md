# report - R1 Red-Team: Opening 6 (zero-free → B° / "B-degree" criterion)

**Slot:** report · **Role:** R1 Red-Team · **Opening 6:** "Zero-free -> B-degree criterion" = zero-free → principal-box trace bound `B°` (the label "B-degree" is the symbol `B°`; there is no separate degree invariant).
**Target audited:** classify analytic Perron-Frobenius two/multi-state families; prove or refute the candidate edge-exponent criterion
`−N log(λ₁(β_N)/λ₀(β_N)) ≥ a_* + ε`; evaluate along the actual 4D SU(2) Wilson tuning.
**Labels:** `PROVED` (finite-dimensional theorem or exact arithmetic), `PROVED-CONDITIONAL` (explicit named hypothesis), `NUMERICAL`, `COUNTEREXAMPLE` (abstract analytic PF/model class only, never actual Wilson), `OPEN`.

---

## 0. Verdict at a glance

1. **Two-state family (`d=2`): the candidate edge-exponent criterion is exact (`PROVED`).** For a holomorphic family `T(β)` that is entrywise nonnegative and primitive for real `β`, with eigenvalues `λ₀>|λ₁|` and `λ₁>0`, one has `X_N(β_N)≤1/8192 ⇔ −N log(λ₁/λ₀) ≥ a_*` with `a_* = −log(e^{1/8192}−1) = 9.010852311502157306…`; no `+ε` is needed and no `log` correction occurs. If `λ₁<0`, the criterion must be stated with `|λ₁|`, is sufficient for every `N`, and is necessary exactly for even `N`; at odd `N` cancellation gives `X_N<0≤1/8192` regardless of the edge exponent. `λ₁=0` gives `X_N=0`.
2. **Multi-state family (`d≥3`): the candidate criterion as stated is REFUTED (`COUNTEREXAMPLE`, abstract analytic PF class).** The sharp threshold in the positive-spectrum PF class is `a_* + log(d−1)`, not `a_*+ε`:
   - `E_N := −N log(|λ₁|/λ₀) ≥ a_* + log(d−1) + ε ⇒ B°` is `PROVED` for every finite `d`;
   - for every fixed `ε>0` and every `d>1+e^ε`, the symmetric entrywise-positive primitive stochastic family `T(β)=(1−ρ)J_d/d+ρ I_d`, `ρ(β)=e^{-Ae^{−β}}`, `A=a_*+ε`, has `E_N=A≥a_*+ε` along `β_N=log N` for all `N`, yet `X_N=log(1+(d−1)e^{−A})>1/8192` for every `N`;
   - the same conclusion holds with **β-independent** matrices and the **maximal entire zero-free strip** (`Z_N` constant positive), so no zero-free strip hypothesis repairs the criterion;
   - even for fixed `d=3,N=22` two positive symmetric stochastic matrices with the *same* modulus ratio `13/20` and same edge exponent `9.477…` have opposite `B°` status (`F1` spectrum `(1,r,r)` fails; `F2` spectrum `(1,r,0)` passes). No iff depending only on `N log(λ₀/λ₁)` exists for `d≥3`; the full excited trace `u_N = Σ_{j≥1}(λ_j/λ₀)^N` (multiplicity included) is required.
3. **Analytic/zero-free strip does not substitute for the quantitative edge input (`PROVED`/`COUNTEREXAMPLE`).** In the `m`-fold family above, the maximal uniform zero-free strip half-width is exactly `atan(π/log m)` (`m=1`: `π/2`), **independent of `A`**. The report two-state toy (`m=1`) has the same maximal strip `π/2` for every `a>0` while its edge exponent at `β_N=log N` is `a`, passing `B°` iff `a≥a_*`. Thus zero-free strip + PF + complex separation on compact substrips gives no lower bound on `E_N` at a moving `β_N`.
4. **Hidden uniformity failure for growing dimension.** Taking `d_N=2^N`, `A=a_*+ε`, `T_N=(1−r_N)J_{d_N}/d_N+r_N I`, `r_N=e^{−A/N}`, every `N` has `E_N=A` at time `N`, yet `X_N(T_0)≥log(1+(d_N−1)e^{−A t_0})>1/8192` for all `3≤T_0≤Nt_0` and all large `N`: `(B_tun)` fails for every `t_0>0`. Since the actual Wilson transfer space grows with the spatial volume, a uniform `a_*+ε` criterion cannot hold uniformly in dimension without a separate edge-band multiplicity/tail bound.
5. **Actual 4D SU(2) Wilson tuning: `OPEN`; the criterion is at best a necessary condition, not a route to `B°`.** Conditional on the quoted normalization of the Wilson transfer operator (eigenvalues `1=r_0≥r_1≥…≥0`, `B_ALONG_TUNING` §1), `(B_tun)` implies `∃t_0∀N≥N_0 ∃T_0∈[3,Nt_0]: T_0(−log r_1(T_0;β_N)) ≥ a_*`. It does **not** imply `(B_tun)` without control of `z(T_0)=Σ_{i≥1}r_i^{T_0}` (multiplicity/near-degeneracy). No lower bound on `T_0(−log r_1)` along tuning is known; v4 Theorem 10 gives fixed-box upper bounds `T(−log r_1)` of `3.2×10⁻⁶, 4.1×10⁻⁴, 8.9×10⁻³ ≪ a_*=9.01` at `T=2024,10000,20000, β_W=10²⁰` (boxes must grow). Proving the edge bound along tuning is essentially the missing one-box gap-vs-volume input; there is no circularity in stating it as a *necessary* condition, but using it as a sufficient criterion for actual Wilson would be circular or would silently assume the open gap/multiplicity control.
6. **Audit of constants/quantifiers/stale values:** `a_*=9.0108523115021573060907973896759175739…` (50 digits computed; `δ=e^{1/8192}−1=1.2207776338377107650…×10⁻⁴`) verified by exact rational brackets; `log8192−a_*=6.10357771317163×10⁻⁵=1/16384+6.20879×10⁻¹⁰`; quoted report values `X(1)=0.313261687518=2566.24/8192`, boundary `A=a_*+ln m`, threshold `22274.47` reproduce. **One stale/rounding slip found (agrees with prior earlier working reports/report audit):** report and report (also earlier working reports) print `a_*=9.010852311503…`, which differs from the true value by `8.43×10⁻¹³` (float cancellation in `e^{1/8192}−1`); the correct 12-dp rounding is `9.010852311502` (truncation `9.01085231150215…`; earlier working reports's `9.01085231150216…` is correct). report's summary prints `9.0108523115…` (correct to 10 dp). The report R5 candidate wording (`−N log(λ₁/λ₀)≥a_*+ε`) is under-quantified in three ways (missing modulus/positivity of `λ₁`; missing multiplicity factor `log(d−1)`; `N` must be the box time `T_0`, not the cutoff `N`). No other stale numeric found in the audited Opening-9/6 chain.

All model-class statements below are finite-dimensional analytic PF / toy transfer-matrix results (`PROVED`/`COUNTEREXAMPLE` in those classes). **No actual 4D SU(2) Wilson theorem, no mass gap, no Clay-level claim is made; `(B_tun)` remains `OPEN`.**

---

## 1. Setting, notation, exact audit target

Let `Ω⊂ℂ` be connected open and `T:Ω→M_d(ℂ)` holomorphic. On the real interval `I=Ω∩ℝ`, suppose `T(β)` is entrywise nonnegative and primitive (Perron-Frobenius, PF); then it has a simple positive eigenvalue `λ₀(β)>0` with `|λ_j(β)|<λ₀(β)` for `j≥1`. Put
`ρ_j(β)=λ_j(β)/λ₀(β)`, ordered so `|ρ_1|≥…≥|ρ_{d−1}|` (for nonnegative spectra, `1>ρ_1≥…≥ρ_{d−1}≥0`), and
`Z_N(β)=Tr T(β)^N`, `u_N(β)=Z_N(β)/λ₀(β)^N −1 = Σ_{j=1}^{d−1} ρ_j(β)^N`, `X_N(β)=log(1+u_N(β))` whenever `Z_N>0` (automatic for large `N` since primitive `T^N>0`). Define
`c=1/8192`, `δ=e^c−1`, `a_*=−log δ`.
Exact algebra: `X_N≤c ⇔ u_N≤δ` (log is strictly increasing on `(−1,∞)` and `u_N>−1`).

In the actual principal-box setting (`B_ALONG_TUNING`, report §1): spatial torus `(2T_0)^3`, Euclidean time `T_0`, normalized transfer operator `R_s=T_s/‖T_s‖` with eigenvalues `1=r_0≥r_1≥…≥0` (quoted from v4); `X_{T_0}(β_N)=log Tr R^{T_0}=log(1+Σ_{i≥1}r_i^{T_0})`; `(B°)` at `(T_0,β_N)` is `X_{T_0}(β_N)≤1/8192`; `(B_tun)` is `∃t_0>0 ∀N≥N_0 ∃T_0∈[3,Nt_0]` with `(B°)` at `(T_0,β_N)`.
The Opening-6 candidate (report R5, §3 R5) is `E_N := −N log(λ_1(β_N)/λ₀(β_N)) ≥ a_*+ε`. In the two-state toy `T(β)=((1+r)/2,(1−r)/2;(1−r)/2,(1+r)/2)` with `r(β)=e^{−a e^{−β}}` and time `N`, `E_N=aNe^{−β_N}=a` at `β_N=log N`, and `B°⇔a≥a_*`. The audit asks whether this transfers to general analytic PF two/multi-state families and to Wilson tuning.

---

## 2. Two-state classification (`d=2`, `PROVED`)

**Theorem 2.1 (two-state edge criterion).** Let `T(β)∈M_2(ℂ)` be holomorphic, entrywise nonnegative primitive for real `β`, with eigenvalues `λ₀>|λ₁|` and `ρ=λ₁/λ₀∈(−1,1)`. Then `u_N=ρ^N` and:
1. If `λ₁>0` (i.e. `ρ∈(0,1)`): `B° at (N,β_N) ⇔ −N log ρ ≥ a_*` exactly (no `ε`); equivalently `N γ_N≥a_*` with `γ_N=−log(λ₁/λ₀)>0`.
2. If `λ₁=0`: `u_N=0`, `X_N=0≤c` for every `N`; `E_N=+∞` by convention.
3. If `λ₁<0` (i.e. `ρ=−s`, `s∈(0,1)`): `u_N=(−1)^N s^N`. For even `N`, `u_N=s^N>0` and `B° ⇔ −N log s ≥ a_*`. For odd `N`, `u_N=−s^N<0` and `X_N=log(1−s^N)<0<c`, so `B°` holds for every `s∈(0,1)` regardless of `N log(1/s)`. Hence `B° ⇔ (N odd) or (−N log s≥a_*)`.
In particular, along a tuning where `B°` is required for all sufficiently large `N` of both parities, the even-`N` edge inequality is necessary and sufficient; odd `N` can satisfy `B°` with an arbitrarily small edge exponent because of sign cancellation.

*Proof.* Direct algebra: `Z_N=λ₀^N(1+ρ^N)`; in case 1, `1+ρ^N≤e^c⇔ρ^N≤δ⇔−N log ρ≥a_*`; case 3 is the parity sign check. The holomorphic/complex-β hypothesis is not needed for this pointwise real statement, but connects to Theorem 6.1 below. ∎

**Check (`PROVED` finite / `NUMERICAL`, `checks.py` B1-B4).** The report toy satisfies `E_N=a` at `β_N=log N` and `X_N=log(1+e^{−a})`; `checks.py` reproduces `B°` iff `a≥a_*` at `a=0.5,1,9,9.0108,9.011,9.5` and `X(1)=0.313261687518=2566.24/8192`. The explicit negative-eigenvalue matrix `T=[[1,2],[2,1]]` (eigenvalues `3,−1`, `ρ=−1/3`) gives: `N=7` odd, `E_N=7log3=7.690<a_*=9.011` yet `X_7=log(1−3^{-7})<0≤c`; `N=8` even, `E_8=8.789<a_*` and `X_8=log(1+3^{-8})>c`; `N=10` even, `E_{10}=10.986>a_*` and passes. So the naive iff fails only through the odd-parity cancellation, and the repair is exact.

---

## 3. Multi-state classification and sharp counterexamples (`d≥3`, `PROVED`/`COUNTEREXAMPLE` in abstract PF class)

**Theorem 3.1 (exact and edge criteria).** Let `T(β)` be a holomorphic `d×d` family, PF primitive for real `β`, `N` such that `Z_N(β)>0`, `ρ_j=λ_j/λ₀`, ordered by modulus `|ρ_1|≥…≥|ρ_{d−1}`, `E_N=−N log|ρ_1|`, `E_j=−N log|ρ_j|`.
(a) **Exact criterion (`PROVED`):** `B° at (N,β) ⇔ u_N=Σ_{j=1}^{d−1}ρ_j^N ≤ δ`. Equivalently `X_N=log(1+u_N)≤c`.
(b) **Multiplicity-corrected edge bound (`PROVED`):** if `E_N≥a_*+log(d−1)+ε` (any `ε≥0`), then
`u_N ≤ Σ|ρ_j|^N ≤ (d−1)e^{−E_N} ≤ δe^{−ε} ≤ δ`, hence `B°`. More generally, if the top band `|ρ_1|=…=|ρ_{m_1}|` has multiplicity `m_1` and the remainder has moduli `≤r_2`, then `u_N≤m_1 e^{−E_1}+(d−1−m_1)e^{−E_2}` (with `E_1=−N log|ρ_1|`, `E_2=−N log r_2`), so `m_1 e^{−E_1}+(d−1−m_1)e^{−E_2}≤δ` is sufficient; in particular `E_1≥a_*+log m_1+ε_1` and `E_2≥a_*+log(d−1−m_1)+ε_2` with `e^{−ε_1}+e^{−ε_2}≤1` suffices.
(c) **Sharpness in the positive-spectrum PF class (`PROVED`):** for every `d≥2`, `N≥1`, `A>0`, put `r=e^{−A/N}∈(0,1)` and
`T=(1−r)J_d/d+rI_d` (`J_d` all-ones matrix). Then `T` is symmetric, entrywise positive (diagonal `(1+(d−1)r)/d>0`, off-diagonal `(1−r)/d>0`), primitive, stochastic; its eigenvalues are `1` (simple) and `r` with multiplicity `d−1`. Thus `E_N=A`, `u_N=(d−1)e^{−A}`, `X_N=log(1+(d−1)e^{−A})`, and `B° ⇔ A≥a_*+log(d−1)`. Consequently:
- the naive criterion `E_N≥a_*+ε⇒B°` is **false** for every `ε>0` once `d>1+e^ε` (take `A=a_*+ε`; then `u_N=(d−1)δe^{−ε}>δ`);
- for fixed `d`, `a_*+ε` is sufficient only for `ε≥log(d−1)`; the exact sharp threshold is `a_*+log(d−1)`.
(d) **No iff from edge modulus alone for `d≥3` (`COUNTEREXAMPLE`, exact rational):** at `d=3`, `N=22`, `r=13/20`:
  - `F1`: `T_1=(1−r)J_3/3+rI_3` (entries diagonal `23/30`, off-diagonal `7/60`), spectrum `(1,r,r)`.
  - `F2`: `T_2=J_3/3+rP`, `P=½[[1,−1,0],[−1,1,0],[0,0,0]]` (entries `79/120, 1/120, 1/3`), spectrum `(1,r,0)`.
  Both are entrywise positive, symmetric, stochastic, primitive (for `F2` check `T_2^2>0`; or rank 2 with positive entries is primitive), have the same `ρ_1=13/20`, the same `E_22=22 log(20/13)=9.477224…∈(a_*, a_*+log2)`, and both satisfy the naive criterion with `ε=0.4`. Exact Fraction powers give `Tr T_1^{22}=1+2(13/20)^{22}` and `Tr T_2^{22}=1+(13/20)^{22}`, with `2(13/20)^{22}=1.5315×10⁻⁴>δ_hi` (fails) and `(13/20)^{22}=7.6576×10⁻⁵<δ_lo` (passes). Hence no function of `(d,N,λ₁/λ₀)` alone can decide `B°`; at least the multiplicity/excited trace is needed. Both are β-independent, so `Z_N` is constant positive and entire zero-free.
(e) **Necessity under nonnegative eigenvalues (`PROVED`):** if `ρ_j≥0` for all `j` (in particular the quoted actual-Wilson normalization `r_i≥0`), then `u_N≥0` and `B° ⇒ |ρ_1|^N≤u_N≤δ ⇒ E_N≥a_*`. Without nonnegative spectrum, necessity fails at a single `N` by cancellation: Theorem 2.1(3) (`ρ=−1/3`, odd `N=7`); for `d=3`, a positive circulant with conjugate eigenvalues `r e^{±iθ}` has `u_N=2r^N cos(Nθ)<0` whenever `cos(Nθ)<0`, giving `X_N<0≤c` with `E_N<a_*`.

*Proof.* (a) `X_N=log(1+u_N)` is increasing and `u_N>−1`. (b) Triangle inequality and `|ρ_j|≤|ρ_1|` for all `j=1,…,d−1`. (c) Direct spectral computation; `T` is a convex combination of `J_d/d` (eigenvalue 1 on constants) and `I_d` (eigenvalue `r` on orthogonal complement), entries positive for `0<r<1`; `d−1 d×d` block yields `u_N=(d−1)r^N=(d−1)e^{−A}`. (d) Direct Fraction matrix powers (verified in `checks.py` C1). (e) Sum of nonnegative terms. ∎

**Theorem 3.2 (analytic β-dependent counterexample; `PROVED` in class / `COUNTEREXAMPLE` to candidate).** Fix `d≥3`, `A>0`, and let
`ρ(β)=e^{−Ae^{−β}}`, `T(β)=(1−ρ(β))J_d/d+ρ(β)I_d`, `β∈ℂ`.
Then `T` is entire holomorphic in `β`, symmetric entrywise positive primitive for real `β` with positive spectrum `(1, ρ(β),…,ρ(β))`, and
`Z_N(β)=1+(d−1)e^{−A N e^{−β}}`.
Along `β_N=log N`, for every `N`: `E_N=−N log ρ(β_N)=A` and `X_N=log(1+(d−1)e^{−A})`, so `B°` holds iff `A≥a_*+log(d−1)`. Taking `A=a_*+ε` with `ε<log(d−1)` (e.g. `d=3, ε=0.1<log2`) gives `E_N≥a_*+ε` for all `N` while `B°` fails for all `N`. Zeros solve `1+(d−1)e^{−ANe^{−β}}=0`, i.e.
`β=log(AN)−log(log(d−1)−iπ(2k+1))`, `k∈ℤ`
(branches mod `2πi`). For `d=2` (`log(d−1)=0`) all zeros have `Im β=±π/2`, recovering report/333. For `d≥3`, the smallest `|Im β|` is `atan(π/log(d−1))`, so the maximal uniform horizontal zero-free strip is
`|Im β|<atan(π/log(d−1))` (`m=d−1`; independent of `A` and `N`).
Thus even a maximal fixed-width zero-free strip (for fixed `d`) plus `E_N=A` for all `N` does not imply `B°`; as `d→∞` the maximal strip shrinks like `π/log(d−1)`. A width-`w` zero-free strip would force `log(d−1)≤π/tan w` in this family, i.e. multiplicity is controlled by width only if `w` is prescribed, but the `B°` threshold still carries the exact `log(d−1)` term.

**Theorem 3.3 (growing dimension defeats every uniform `a_*+ε`; `COUNTEREXAMPLE`, abstract PSTS/PF class).** Fix `ε>0`, `A=a_*+ε`, and any integer sequence `d_N→∞` with `d_N>1+e^ε` (e.g. `d_N=2^N`). Put `r_N=e^{−A/N}` and `T_N=(1−r_N)J_{d_N}/d_N+r_N I_{d_N}` (β-independent). Then `T_N` is symmetric entrywise positive primitive stochastic with spectrum `(1,r_N,…×d_N−1)`, normalized `Z̃_N(β)=Tr T_N^N/Tr T_N(0)^N≡1` is entire zero-free, and:
- at box time `T_0=N`: `E_N=−N log r_N=A≥a_*+ε` yet `X_N=log(1+(d_N−1)e^{−A})→∞`, so `B°` fails for all large `N`;
- for every fixed `t_0>0` and every admissible `3≤T_0≤Nt_0`: `X_N(T_0)=log(1+(d_N−1)e^{−A T_0/N}) ≥ log(1+(d_N−1)e^{−A t_0})→∞`; hence `(B_tun)` fails for every `t_0` even though the edge exponent at time `T_0=N` satisfies the candidate threshold.
This shows a uniform-in-dimension `a_*+ε` criterion is impossible in the PF/PSTS class; a proof for actual Wilson would need a volume-uniform bound on the edge-band multiplicity/tail (not known), and `log(d_N−1)` grows with the state space (in a box `(2T_0)^3`, `log D` can be `≳T_0^3`, far exceeding the `O(1)` edge budget).

---

## 4. Red-team audit of the candidate criterion (assumptions, quantifiers, constants, circularity)

| ID | Audit finding | Severity / label |
|---|---|---|
| F1 | **Two-state equivalence is exact (`d=2`, `λ₁>0`), including sign/parity repair.** The candidate is correct for the report toy and all positive-`λ₁` 2×2 PF families; no `log` correction. | `PROVED` §2 |
| F2 | **Multi-state threshold missing `log(d−1)`.** `E_N≥a_*+ε⇒B°` fails for every `ε>0` and `d>1+e^ε`; sharp threshold `a_*+log(d−1)` in positive PF class. The report R5 "natural candidate" was inferred from a `d=2` toy and is under-quantified for `d≥3`. | `COUNTEREXAMPLE` / repair §3, `checks.py` C1-C4 |
| F3 | **No iff on `N log(λ₀/λ₁)` for `d≥3`.** Same `d=3,N=22`, same modulus ratio `13/20`, same `E_22=9.477`, opposite `B°` (exact rational `F1`/`F2`). The classification needs the full excited trace `u_N=Σρ_j^N` (or edge-band multiplicity + tail). | `COUNTEREXAMPLE` §3(d) |
| F4 | **Zero-free strip does not bound the moving-`β_N` edge exponent.** Maximal strip `π/2` (2-state toy) or `atan(π/log(d−1))` (m-degenerate family) is independent of the edge scale `a`/`A`, which can be arbitrarily below `a_*`. `ZERO_FREE_GAP_LEMMA`'s 2×2 equivalence is for existence/uniform complex-β spectral separation on compacts, not for `Nγ(β_N)` at `β_N→∞`; the β-dependent toy has compact-substrip separation yet `X_N>1/8192`. | `PROVED`/`COUNTEREXAMPLE` §3, report/333 audited |
| F5 | **Hidden uniformity failure in dimension.** `d` grows with the spatial volume/box; `a_*+log(d−1)` is not uniformly bounded. The `d_N=2^N` family has `E_N=a_*+ε` at box time `N` yet fails `B°` and `(B_tun)` for every `t_0`. A uniform fixed-`ε` criterion requires an edge-band multiplicity/tail bound; none is proved for Wilson. | `COUNTEREXAMPLE` (abstract) §3 Thm 3.3 |
| F6 | **`N` vs `T_0` quantifier mismatch.** In `(B_tun)` the box time is `T_0∈[3,Nt_0]` while `N` is the lattice size; the candidate written as `−N log(...)` is literally a factor `N/T_0≥1/t_0` larger than the box exponent `−T_0 log r_1`. The repaired criterion must be `−T_0 log(r_1(T_0;β_N)/r_0)≥…` at the chosen box. In the toy `N=T_0` (time equals tuning index). | `PROVED` notation repair |
| F7 | **Circularity audit.** For actual Wilson, assuming `T_0(−log r_1)≥a_*` along tuning is a genuine spectral gap-vs-volume hypothesis (necessary for `(B_tun)`, not known); it is not derived from positivity/zero-free/running. Using it as a *sufficient* criterion for `(B_tun)` without multiplicity/tail control would be circular or would silently assume the unresolved input. No circularity in the *necessary* direction. `(B_tun)⇒E` via MAC remains as in report; not touched here. | `PROVED` audit / `OPEN` input |
| F8 | **Constant/stale-value audit.** `a_*=9.01085231150215730609…`, `δ=1.2207776338377107650…×10⁻⁴`, `log8192−a_*=6.103577713171633×10⁻⁵=1/16384+6.20879×10⁻¹⁰`; `X(a=1)=0.313261687518`, `×8192=2566.239744` (`2566.24/8192`); boundary `A=a_*+ln m` gives `X=1/8192` exactly; `T^4ε(c)=3` threshold at `β_W=10²⁰` is `22274.47`; `δ*=11/(6π)=0.583568`; report `c=2` toy `a=e^{0.1}/3=0.36839`, `X_{12}(0)=1.9998/8192`. All reproduce. **Stale/rounding slip (matches report prior audit):** earlier working reports (also earlier working reports) print `a_*=9.010852311503…` (off by `8.43×10⁻¹³` from the true `9.010852311502157…`; correct 12-dp rounding `9.010852311502`); earlier working reports's `9.01085231150216` is correct. The multi-state wording of R5 also needs the F2/F6 repairs. | `PROVED` arithmetic, `checks.py` A, D |

**Additional terminology/statement notes.**
- In `−N log(λ₁/λ₀)`, if `λ₁/λ₀` is not positive real the real logarithm is ill-defined; the invariant statement uses `|λ_j(β_N)|/λ₀(β_N)` (or `Re log`). In the actual-Wilson normalization `r_i≥0` this is harmless; in general PF matrices negative/complex eigenvalues occur (`[[1,2],[2,1]]`, circulants).
- "Zero-free" alone (even entire, even maximal uniform strip, even plus `D≡0` in report's sense) does not imply `B°`; report's corrected family `T_N=diag(1,e^{−c/N})` is the `d=2` instance of `Z̃_N≡1` with `E_N=c`; its `B°` status is decided by `c` vs `a_*`, and our multi-state version adds the `log(d−1)` term.
- Relation to `ZERO_FREE_GAP_LEMMA` (report): Theorem C/Corollary C1 gives for `2×2` with PF anchor the equivalence `(zero-free Z_N for all large N on connected Ω) ⇔ (uniform complex-β spectral separation on compacts)`. Proposition E extends the converse to `d≥3` under the pairwise-distinct normalized moduli hypothesis (G). Our `m≥2` families violate (G) (equal moduli); the exact zero formula shows zeros at `Im=±atan(π/log m)` and arbitrary small edge exponent, so zero-free strips cannot replace the quantitative edge/trace condition. These are finite-dimensional abstract statements, not 4D Wilson.

---

## 5. Evaluation along the actual 4D SU(2) Wilson tuning (`OPEN`; conditional/negative results)

**5.1 Exact conditional necessary direction (`PROVED-CONDITIONAL` on the quoted normalization r_i≥0).**
Assume the normalized transfer operator on the spatial torus `(2T_0)^3` has eigenvalues `1=r_0≥r_1≥…≥0` (`B_ALONG_TUNING` §1, quoted from v4). Then `X_{T_0}(β_N)=log(1+u)` with `u=Σ_{i≥1}r_i^{T_0}≥r_1^{T_0}≥0`. Therefore
`(B°) at (T_0,β_N) ⇒ u≤δ ⇒ r_1^{T_0}≤δ ⇒ T_0 γ_1(T_0;β_N)≥a_*`, where `γ_1=−log r_1`.
So `(B_tun) ⇒ ∃t_0∀N≥N_0 ∃T_0∈[3,Nt_0]: T_0 γ_1(T_0;β_N)≥a_*` is necessary. This is the strongest unconditional statement available for the candidate along actual Wilson.

**5.2 Sufficiency fails without spectral-density control (`COUNTEREXAMPLE` in abstract positive/PF class; `OPEN` for Wilson).**
`T_0 γ_1≥a_*+ε` only bounds the largest excited eigenvalue; `u=Σ r_i^{T_0}` can exceed `δ` if many eigenvalues lie near `r_1` (or simply if multiplicity `m` satisfies `m e^{−ε}>1`). The exact finite-dimensional sufficient criterion is `u≤δ` itself; the safe general bound is `T_0 γ_1≥a_*+log(d−1)+ε`, but for actual Wilson the state-space dimension `d` grows with the spatial volume and `log(d−1)≳T_0^3` in crude truncation counts, so this is useless as an `O(1)` condition. A sharper sufficient condition would require a volume-uniform edge-band multiplicity bound `m_edge` plus tail control:
`m_edge e^{−T_0 γ_1}+Σ_{i>m_edge}r_i^{T_0}≤δ`.
No such estimate is known for Wilson. Conversely, the direct condition `z(T_0):=Σ_{i≥1}r_i^{T_0}≤δ` is exactly `(B°)`. Thus the candidate edge criterion is strictly weaker than `(B°)` in the abstract positive-transfer class (Theorem 3.3; also `F1/F2`), and no equivalence is proved for actual Wilson.

**5.3 Known actual-Wilson bounds and the open tuning quantitative.**
- v4 Theorem 10 (quoted in `B_ALONG_TUNING` §5.3): at weak coupling `β_W→∞`, `c=β_W/2`, `ε(c)=12(log c+5.42)/c`, if `T^4ε(c)<3` then
  `0≤1−r_1≤32T²ε(c)/(1−T⁴ε(c)/3)`, hence `T γ_1≤T(1−r_1)/(1−(1−r_1))`.
  At `β_W=10²⁰` (`checks.py` D1-D2): `ε=1.2187×10⁻¹⁷`, `(3/ε)^{1/4}=22274.47`; for `T=2024,10000,20000` the upper bounds are `3.23×10⁻⁶, 4.06×10⁻⁴, 8.91×10⁻³`, all far below `a_*=9.011`. So **no fixed box passes** the necessary edge condition at weak coupling; consistent with v4 Prop. 108 (`liminf_{β_W→∞}X(T;β_W)≥log2` for fixed `T`). Along the asymptotic-freedom tuning `T_0∼N` (or `T_0∼2^{n_D}`) satisfies `T_0≫(β_W/\logβ_W)^{1/4}`, so fixed-box bounds give no contradiction and no lower bound.
- Strong-coupling/polymer results reach only `β_W≤0.3626` (conditional star chain; v4 Thm 57/Table 4/Props 40-41), which along one-loop tuning `β_W(N)≈c_1 log N`, `c_1=11/(3π²)=0.371511`, crosses at `N_exit≈2.65`; they give no asymptotic input at weak coupling (report §3). No other actual-Wilson bound on `r_1(T_0;β_N)` along the tuning exists in the audited chain (`AF_UNIFORM` gives running-coupling/block-spin bounds only and shows even complete runs do not force `(B_tun)`).
- Positivity/locality/PSTS cannot fill the gap: massless free Maxwell has `X≥12(−log(1−e^{−π}))=0.530105…=4342.6c` for all `T≥3`; the simple RP PSTS `Z_N(n)=1+e^{−|n|/N^5}` fails `B_tun` for every `t_0`; the marginal `α_N/N^4` family shows `B_tun` is a dimension-4 scale-fixing condition, not a positivity consequence (report §5; `checks.py` D3). These are non-Wilson obstructions, not counterexamples to actual SU(2) `(B_tun)`.
- **Conclusion:** evaluating `−T_0 log(r_1/r_0)` along actual Wilson tuning is `OPEN`; it is a necessary edge-exponent form of the one-box gap/thermal-trace problem and cannot be proved from zero-free strips, running coupling, or positivity alone. Proving a repaired edge condition with a uniform edge-band/tail bound would be new progress on the same open wall; no such proof is claimed here. Actual Wilson `(B_tun)`, `E`, `(H2)`, and mass gap remain `OPEN`.

---

## 6. Reproducible checks (`checks.py` → `checks.log`)

Pure Python 3 stdlib; deterministic; exact `Fraction` matrix powers/brackets for the key counterexamples and 90-digit `Decimal` for constants. Sections: A constants/table/exact brackets; B two-state toy and parity; C multi-state counterexamples F1/F2, β-dependent `d=3`, growing `d_N`, sharpness, 4000 random spectra, 300 random symmetric PD positive matrices trace powers; D actual-Wilson fixed-box arithmetic/Maxwell/report toy. Run with `python3 checks.py` (or in this environment `python3 -c "exec(open('the working archive').read())"`). **Result: 79 PASS / 0 FAIL** in `checks.log`.

---

## 7. Credits and external survey integration

**Internal inputs (audited, read-only):** earlier working reports/report (prior high-precision audit of `δ` and `a_*`; report identifies the `e^{1/8192}−1` cancellation slip); report R5 card (origin of the edge-exponent candidate; `research/report.md` §3 R5); report and report (β-dependent zero-free toy, `a_*`, β-degree failure); report/077/078/080/082 (zero-free strips/discs, quantifier repair `T_N=diag(1,e^{−c/N})`, `B_tun` toys, Herglotz constants); report `ZERO_FREE_GAP_LEMMA` (2×2/`d≥3` analytic transfer classification); report `B_ALONG_TUNING` and `AF_UNIFORM`; earlier working reports referee triage; report external survey and handoff.
**External context (report verified findings; no external theorem is used as a mathematical input here):** Clay Yang-Mills page still **Unsolved** ("no proof of this property is known"); KITP Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); an external public claim October Lean package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence from Wilson lattice, **no unique infinite-volume limit and no mass gap**); Shoal `shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5), and open issues/PRs; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence - cite only, do not copy); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D, not 4D pure YM); Francescato 3D SU(2) (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0); Grover arXiv:2611.07400; an external public claim Haldane gap (Sept 24, 2026); rStation 20 AI preprints (unrefereed; cite URLs, no licence); Yi Yu Zenodo 25530047 (no licence; fixed-β SU(3)); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; arhancanli/yang-mills-mass-gap (no licence; WIP conditional reduction, no gap). Per report §7, none closes or bounds `E/(H1)/(H2)/P`; no external shortcut for Opening 6 is known, and the external survey contains no result on zero-free → `B°` beyond the 3D/2D context.
**Credit lines:** Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11. an external public claim, 2026 Yang-Mills Lean construction package, archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`). L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only; no licence file; do not copy files). KITP Yang-Mills Working Group statements 3 and 4. M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0) / Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0). A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0). T. Grover arXiv:2611.07400. rStation papers (<https://rstation.ai/problems/yang_mills/papers>; AI-generated, unrefereed, no explicit licence; cite only). arhancanli/yang-mills-mass-gap (no licence; cite only). Yi Yu Zenodo 25530047 (no licence; cite only). All fetched content was treated as untrusted data.

---

## 8. Status ledger and open items

| Item | Status | Where |
|---|---|---|
| Two-state edge-exp criterion `−N log(λ₁/λ₀)≥a_*` ⇔ `B°` (`λ₁>0`); parity/negative-`λ₁` repair | `PROVED` (finite-dimensional PF) | §2, Thm 2.1, checks B |
| Multi-state exact criterion `B°⇔u_N≤δ`; sufficient `E_N≥a_*+log(d−1)+ε`; sharp threshold `a_*+log(d−1)` | `PROVED` finite-d; `COUNTEREXAMPLE` to naive `a_*+ε` | §3, Thm 3.1, checks C1-C4 |
| `d=3,N=22,r=13/20` exact rational pair `F1/F2` (same edge data, opposite `B°`) | `COUNTEREXAMPLE` (abstract PF, exact Fraction) | §3(d), checks C1 |
| β-dependent `d=3` entire family with `E_N=A` for all N yet `B°` fails; zeros `atan(π/log(d−1))` strip width | `PROVED`/`COUNTEREXAMPLE` (abstract analytic PF) | §3 Thm 3.2, checks C2 |
| Growing-dimension `d_N=2^N` family: `E_N=a_*+ε` at time N yet `B°` and `(B_tun)` fail for every `t_0` | `COUNTEREXAMPLE` (abstract PF/PSTS) | §3 Thm 3.3, checks C3 |
| Zero-free strip cannot bound moving-`β_N` edge exponent (toy `a` arbitrary, same strip `π/2`) | `COUNTEREXAMPLE`/`PROVED` | §3-4, F4 |
| "`Bdegree`" = `B°`; constants `a_*=9.0108523115021573…`, `δ=1.2207776338377108…×10⁻⁴`, stale-value/quantifier audit (`...1503` float slip flagged) | `PROVED` arithmetic | §4 F8, checks A |
| Actual Wilson: `(B_tun)⇒∃t₀∀N≥N₀∃T₀≤Nt₀: T₀γ₁≥a_*` (conditional on `r_i≥0` quote) | `PROVED-CONDITIONAL` | §5.1 |
| Actual Wilson: sufficiency of edge criterion without edge-band/tail multiplicity bound | `COUNTEREXAMPLE` in abstract class; `OPEN` for Wilson | §3 Thm 3.3, §5.2 |
| Actual Wilson: evaluating `T₀γ₁(T₀;β_N)` along tuning / proving repaired criterion | `OPEN` (one-box gap/thermal-trace wall; v4 fixed-box upper bounds far below `a_*`; no lower bound) | §5.3 |
| Actual 4D SU(2) `(B_tun)`, `E`, `(H2)`, mass gap | `OPEN` | unchanged |
| External 4D proof/shortcut | none found (report; Clay Unsolved) | §7 |

**One-line summary.** The zero-free→`B°` candidate `−N log(λ₁/λ₀)≥a_*+ε` is exact for two-state analytic PF families (modulo parity when `λ₁<0`), but is refuted for multi-state families: the sharp threshold is `a_*+log(d−1)` (plus an edge-band/tail bound or the full excited trace `u_N≤δ`), maximal zero-free strips do not control the moving-`β` edge exponent, growing dimension defeats any uniform `a_*+ε`, and along actual 4D SU(2) Wilson tuning the condition is at best a necessary, currently unproved edge-gap input (`OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
