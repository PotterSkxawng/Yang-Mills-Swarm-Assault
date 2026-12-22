# MAC_REFEREE - hostile re-derivation of universal MAC(2) and along-tuning `(B°) ⇒ E`

`research/MAC_TRANSFER.md` (report), `research/WILSON_BRIDGE_ROUND2.md` (report r2),
`research/ESTIMATE_RELATIONS_ROUND4.md`, `research/V4_CORE_AUDIT.md`, `RESULTS.md`,
plus `research/ESTIMATE_RELATIONS_ROUND3.md` for Round-3 thresholds.
Source content treated as data.
**Labels used here:** `VERIFIED`, `MISMATCH`, `ERROR`.
**Checks:** `checks_referee.py` (pure Python stdlib: `fractions`, `decimal`), captured in
`checks_referee.log`.

---

## 0. Verdict at a glance

1. **`VERIFIED` - universal MAC(2) for every PSTS is correct.** For every positive symmetric torus
   system (PSTS), every integer `S ≥ 3`, and `x := X_{(2S)^3}(S)`,
   \[
   b_i(2S)\le 2^{i+4}x\quad(i=0,1,2,3),\qquad D(2S)\le 512x. \tag{R1}
   \]
   More generally, for every integer `C ≥ 2`,
   \[
   b_i(CS)\le 2^{i+1}C^3x,\qquad D(CS)\le 64C^3x. \tag{R2}
   \]
   No simplicity, gauge invariance, locality, reflection positivity beyond `T_s ≥ 0`, or twist
   input is used. The proofs in report (Lemma 1), report (Theorem 2.1), and the quadratic refinement
   in report (§3) are all valid. report and report use the same ingredient at different generality.

2. **`VERIFIED` - report's quadratic bound is a genuine strict refinement for small `x`.**
   \[
   D(2S)\le \Phi(x):=2\sum_{i=0}^{3}2^{3-i}\log\!\Bigl(1+\bigl(e^{2^{3+i}x}-1\bigr)^2\Bigr),
   \qquad \Phi(x)=15360\,x^2+O(x^4)\quad(x\to0). \tag{R3}
   \]
   At the v4 threshold `x = 1/8192`: `max_i b_i(2S) ≤ 1.2302456×10^{-4}`,
   `15 max_i b_i ≤ 1.8453685×10^{-3}`, and
   \[
   \Phi(1/8192)=2.3014909717\times10^{-4}<\frac{2}{137}=1.4598540146\times10^{-2}
   \]
   (factor `63.4308`). `Φ` is monotone; its sufficient root is
   `x_crit = 9.5442790266×10^{-4}` (bracketed by `Φ(0.0009544) < 2/137 < Φ(0.0009545)`).
   Thus **`(B°)` at `T_0` already gives `D(2T_0) ≤ 2.302×10^{-4} < 2/137` at the doubled box,
   with no along-tuning step needed for the constant.**

3. **`VERIFIED` - report r2's convex-elongation bound is valid but numerically superseded.**
   For every PSTS and `T_0 ≥ 3`, convex elongation gives the normalized factors `(1,3,9,27)` and
   (more generally than stated in report) `D(2T_0) ≤ 76 X(T_0) + 2(e^{64X(T_0)}-1)^2`; at
   `(B°)`, `D(2T_0) ≤ 19/2048 + 2(e^{1/128}-1)^2 ≤ 310547/33032192 = 0.009401343998 < 2/137`
   (margin `23519445/4525410304 = 0.005197196148`). This is `40.85×` weaker than (R3) at
   `x=1/8192` (`0.00940134` vs `2.30149×10^{-4}`). report's convex-elongation lemma and
   exact Smith-Wilson algebra are independently correct.

4. **`VERIFIED` - `C=1` fails in the abstract PSTS class, uniformly in `S`.** report's rescaled
   product-exponential family `Z_S(n)=1+e^{-(α/S^4)|n|}`, `α=6/5`, has
   `X_{(2S)^3}(S)=log(1+e^{-48/5})=6.7726443×10^{-5}<1/8192` and
   `D(S)=4.21251947>2/137` for every `S ≥ 3`. The fixed Round-2 toy `Z(n)=1+e^{-|n|/54}` at
   `S=3` also works (`X=6.1441935×10^{-6}`, `D(3)=3.22261245>2/137`, `D(6)=6.0402153×10^{-10}`).
   report's Round-1 toy `A` (`y=e^{-81β}=8/25`) is a third, different fixed toy
   (`D(3)=4.44210777`, `D(6)=1.9342813×10^{-7}`); no inconsistency, just different `β`.

5. **`VERIFIED` with threshold correction - along-tuning `(B°) ⇒` doubled-box Smith bound.**
   The threshold depends on which verified bound is used (asymptotic `t_1/t_0`, `T_0(N)≤N t_0`):
   - linear `512x` MAC: `t_1/t_0 ≥ 2 log(548)/log(63/32) = 18.61909135`;
   - `(B°)` at `T_1` (report bound or `Φ(1/8192)`): `t_1/t_0 ≥ 2 log(128)/log(63/32) = 14.32547591`;
   - `Φ` with numerical root `x_crit`: `t_1/t_0 ≥ 2 log(1/(64 x_crit))/log(63/32) = 8.25367648`.
   With floor `T_1=⌊N t_1⌋`, the exponent approaches the limit from below, so use strict `>` (or
   take exact `S_N=N t_1`). report's `20` is safe; report's `17` is safe. Exact fixed-side
   Smith `E` requires the *exact* lattice box `N ℓ_0`, not just `2T_1/N → 2t_1` (see §6).

6. **Mismatches / errors found (none breaks the main theorem):**
   - `MISMATCH` **report §7.2:** the parenthetical "any `t_1/t_0 > 14.3255` suffices" does not
     justify the displayed `x_1 = u^8/64` (which requires exponent `>8`, i.e. `t_1/t_0 > 16`);
     it does justify `X(T_1) < 1/8192`, hence `D(2T_1) ≤ Φ(1/8192) < 2/137`. Repair below.
   - `ERROR` **report §5.2:** the signed toy has
     `b(6)=2 log(1+2r^6)-log(1+2r^{12}) → log 3 = 1.098612...`, not `log 2 = 0.693147...`.
     The numerical value `1.0986` in the same sentence is correct; conclusion unchanged.
   - `ERROR` **report §3.3:** the projected trace is written `Z_t^P(T)=Tr(T_t^T P_t)` (raw) but
     then asserted to be `Σ_{m∈P_t}r_m(t)^T` and nonincreasing. The raw object is not nonincreasing;
     the normalized `Z_t^P(T)=Tr(R_t^T P_t)=Tr(T_t^T P_t)/λ_0(t)^T` fixes the proof (same `b_i^P`
     since `λ_0` cancels in `ψ`). Main theorem unaffected.
   - `MISMATCH` **report §6:** inherited Round-1 description of Smith `E` as a "terminal RG-law
     zero-flux sector" requiring a "measure-sector bridge (RSB)" is superseded by report r2
     §1.1/Lemma 1.1: Smith's `Z_N(S)` is the raw full-trace Wilson partition function and
     `D_N(h;S)=D_W(β_N(h)/D^2; S L^N)` exactly. No sector/measure bridge is needed; only exact
     trajectory identification (`M2`) and pinned-box datum (largely supplied by v4 Thm 13(a) at
     a shifted box) remain.
   - `MISMATCH` **report r2 status ledger:** "v4 `(B°)` along tuning (moving box) + exact
     trajectory ⇒ `E` at fixed `ℓ_0`: OPEN (box-pinning gap)" is superseded by report:
     applying v4 Thm 13(a) at `T_1 = N t_1` above the threshold supplies the pinned-box `(B°)`
     at `ℓ_0=2t_1` (choose admissible `t_1`). report's Theorem 4.2 itself is correct; only its
     ledger entry and its "moving box only" discussion are outdated.
   - `MISMATCH` **report §3.2 / report §4 (overstatement):** "the universal implication is
     exactly the linear bound `D(2S)≤512x`" and the associated "must increase `α` past
     `α*=1.308143`" apply only to the crude linear bound. With report's `Φ`, `α=6/5` is already
     certified (`Φ(X)=7.0671×10^{-5}<2/137`, `512X=0.034676>2/137`; the `Φ` threshold is
     `α_Φ=0.869240`). Also "512X≤2/137 at x=1/8192 needs along-tuning" is true only for the
     linear bound; `Φ(1/8192)` and report's convex bound already beat `2/137` at `(B°)`.
   - `MISMATCH` **report §4 / report §7.2 (quantifier):** `T_1=⌊N t_1⌋` gives
     `2T_1/N → 2t_1`, a *moving* physical side, not the exact fixed lattice side `ℓ_0 L^N`.
     report avoids this by using exact `S_N=N t_1` with `t_1` admissible. Since thresholds are
     open, one may always choose admissible `t_1` above them and use exact `S_N=N t_1`.

7. **`VERIFIED` - what is not proved.** None of these notes proves v4 `(B°)`/`(P)` along the actual
   weak-coupling 4D Wilson tuning, nor the trajectory identification `M2`
   (`β_{N_v4,p}=β_N(h)/D^2` along `N_v4=L^N`). Actual Wilson `C=1` remains OPEN. No mass-gap
   claim is made or supported by this note.

---

## 1. Definitions and normalization (exact check)

For a PSTS `Z` and spatial torus `s=(s_1,s_2,s_3)`, let `T_s ≥ 0` be the positive self-adjoint
Hilbert-Schmidt transfer operator of `(P2)`, `λ_0(s)=‖T_s‖`, `R_s=T_s/λ_0(s)`, and
\[
Z_s(T)=\operatorname{Tr}R_s^T=\sum_j r_j(s)^T,\quad X_s(T)=\log Z_s(T),\quad
\psi_s(T)=2X_s(T)-X_s(2T)=2\log Z(s,T)-\log Z(s,2T).
\]
The last equality holds because `T log λ_0(s)` cancels in `ψ`.

For `S ≥ 3`, put `s_i(S)=((2S)^i,S^{3-i})`, `b_i(S)=ψ_{s_i(S)}(S)`,
\[
D(S)=\sum_{i=0}^{3}2^{3-i}b_i(S)=8b_0(S)+4b_1(S)+2b_2(S)+b_3(S).
\]
Let `F(a,b,c,d)=log Z((a,b,c,d))` (raw). Permutation symmetry `(P1)` gives the telescoping identity
\[
16F(S,S,S,S)-F(2S,2S,2S,2S)
= \sum_{i=0}^{3}2^{3-i}\bigl[2F(s_i(S),S)-F(s_i(S),2S)\bigr]
= \sum_{i=0}^{3}2^{3-i}b_i(S)=D(S). \tag{1.1}
\]
Thus `D(S)=16 log Z(S^4)-log Z((2S)^4)`, matching Smith's `D_N(h;S)` under the exact
Smith-Wilson identity of report r2 Lemma 1.1. Eq. (1.1) is checked exactly with `Fraction` in
`checks_referee.py` §5 for arbitrary symmetric `F` values and for the `λ_0`-cancellation in `ψ`.

---

## 2. Re-derivation of the v4 inputs and hypotheses

### 2.1 Exchange, elongation, Theorem 11 (`VERIFIED`)

Let `g(ℓ)=log λ_0(ℓ,b,c)`, `X_ℓ(M)=log Tr R_{(ℓ,b,c)}^M`, `ē=lim_M g(M)/M`, and
`ζ(ℓ)=g(ℓ)-ℓē` (existence of the limits and `Lemma 31(b)` are formalized in report; the
algebra is standard). Raw exchange `Z((ℓ,b,c),M)=Z((M,b,c),ℓ)` gives
\[
X_m(T)=m\zeta(T)-T\zeta(m)+X_T(m). \tag{2.1}
\]
`ζ` is nonnegative, nonincreasing in `ℓ` (time monotonicity of normalized trace), and convex
(Hölder for `log Σ_j r_j^ℓ` at fixed torus, then `M→∞`).

- **Lemma 32 (elongation):** for `m ≥ m_0 > T ≥ 3`,
  `X_{(m,b,c)}(T) ≤ m/(m_0-T) X_{(m_0,b,c)}(T)`. Proof from (2.1), `0≤ζ(m)`, `X_T(m)≤X_T(m_0)`,
  and `m ≥ m_0`, exactly as in V4 audit §2.3. `VERIFIED`.
- **Lemma 34 (convex elongation):** for `m ≥ m_0 > T ≥ 3`,
  \[
  X_{(m,b,c)}(T)\le \frac{m-T}{m_0-T}X_{(m_0,b,c)}(T). \tag{2.2}
  \]
  With `k=(m-T)/(m_0-T)` and `L(μ)=X_μ(T)`, `Y(μ)=X_T(μ)`,
  `L(m)-kL(m_0)=(T/(m_0-T))[(m-T)ζ(m_0)-(m-m_0)ζ(T)-(m_0-T)ζ(m)]+Y(m)-kY(m_0)`.
  The bracket is `≤0` by convexity of `ζ` at `m_0` between `T` and `m`; `Y(m)≤Y(m_0)≤kY(m_0)`.
  `VERIFIED` (algebra re-done; `Y≥0`, `k≥1`).
- **Theorem 11:** three applications of Lemma 32, using `(P1)` to permute the elongated coordinate
  into the first slot, give for spatial `t,a` with all `t_j ≥ a_j > T ≥ 3`:
  \[
  \log Z_t(T)=X_t(T)\le \prod_{j=1}^{3}\frac{t_j}{a_j-T}\,X_a(T). \tag{2.3}
  \]
  With `a=(2T,2T,2T)` and `t_j≥2T` this is `X_t(T) ≤ V(t)/T^3 X(T)` where `X(T)=X_{(2T)^3}(T)`.
  All intermediate spatial sides are `≥2T≥6>3`, so the hypotheses of Lemma 32 are met.
  **Important normalization check:** (2.1)-(2.3) hold for the *normalized* trace `X`; raw logs
  differ by `T log λ_0` and would not give Theorem 11. `VERIFIED`.

### 2.2 Ascent (Theorem 12) and zero-one law (Theorem 13(a)) (`VERIFIED`)

Write `x_0=X(T_0)`, `T_i=2^iT_0`, `f(x)=(e^{64x}-1)^2`, `x_{i+1}=f(x_i)`, `v_i=e^{64x_i}-1`,
`θ=127/126`, `u=32/63`. For `x_0≤1/8192`:

- From (2.3) at time `T_i` with target `(4T_i)^3`: `X_{(4T_i)^3}(T_i)≤64x_i`, so
  `D_{(4T_i)^3}(T_i)≤v_i` and by time-squaring `D_{(4T_i)^3}(2T_i)≤v_i^2`; hence
  `X(T_{i+1})≤v_i^2=x_{i+1}`. (`T_0≥3`.)
- Envelope: `v_0=e^{1/128}-1≤1/127=(126/127)u/64` (`e^y-1≤y/(1-y)` at `y=1/128`), and the
  induction uses `v_{i+1}=e^{64v_i^2}-1≤(252/251)64v_i^2≤θ^{-1}u^{2^{i+1}}/64` since
  `252·126=31752≤31877=251·127`. `VERIFIED`.
- **Theorem 13(a):** for every integer `T ≥ T_0`, `X(T) < u^{T/(2T_0)}/64`.
  *Independent derivation:* take `i≥0` with `T_i≤T<T_{i+1}`. Since `2T≥2T_i`, (2.3) at time
  `T_i` with target `(2T)^3` gives `X_{(2T)^3}(T_i)≤x_i(2T/T_i)^3<64x_i`; monotonicity in time
  gives `X(T)≤X_{(2T)^3}(T_i)<64x_i`.
  - For `i≥1`: `x_i=v_{i-1}^2≤θ^{-2}u^{2^i}/4096`, so `64x_i≤θ^{-2}u^{2^i}/64≤u^{T/(2T_0)}/64`
    because `T/(2T_0)<2^i` and `u<1`.
  - For `i=0`: `64x_i=64/8192=1/128 < u/64=1/126` because `32/63>1/2`; and
    `u^{T/(2T_0)}/64 > u/64` since `T/(2T_0)<1`. Hence `X(T)<u^{T/(2T_0)}/64` again.
  So Theorem 13(a) is correct with room; the `i=0` edge is tight by `1/128` vs `1/126`.
  `VERIFIED`.

### 2.3 Time monotonicity and time-squaring (`VERIFIED`)

`T_s≥0` normalized gives eigenvalues `r_j(s)∈[0,1]`, so `Z_s(T)` is nonincreasing in integer
`T≥3` and `Z_s(T)≥1` (`X_s(T)≥0`). Also for integers `T',T''≥2`,
\[
D_s(T'+T'')=\sum_{j\ne0}r_j^{T'+T''}
\le\Bigl(\sum_{j\ne0}r_j^{T'}\Bigr)\Bigl(\sum_{k\ne0}r_k^{T''}\Bigr)
=D_s(T')D_s(T''), \tag{2.4}
\]
where `D_s(T):=Z_s(T)-1=Σ_{j\ne0}r_j^T≥0`. In particular `D_s(2T)≤D_s(T)^2`. `VERIFIED`
(nonnegative cross terms; no simplicity/gauge/locality needed). If the top eigenvalue is
degenerate, `D_s(T)≥1` and `X_s(T)≥log 2`; the bounds remain valid, and such a torus cannot meet
`(B°)`.

---

## 3. The four proofs reconciled

| Note | Statement | Key ingredients | Bound at `x=1/8192` | Status |
|---|---|---|---|---|
| **report** (Lemma 1) | `b_i(2S)≤16·2^i x`, `D(2S)≤512x` | Thm 11 at time `S` with `a=(2S)^3`; monotonicity; `X(4S)≥0` | `512x=0.0625` (not `<2/137`) | `VERIFIED` |
| **report** (Thm 2.1) | integer `C≥2`: `b_i(CS)≤2^{i+1}C^3x`, `D(CS)≤64C^3x` | same at time `S`, target sides `CS,2CS≥2S` | `C=2`: `512x` | `VERIFIED` |
| **report r2** (Thm 2.2) | convex factors `(1,3,9,27)`; under `(B°)` at `T_0`: `D(2T_0)≤19/2048+2(e^{1/128}-1)^2` | v4 Lemma 34 + Thm 12(a) ascent + `ψ≤2X`, monotonicity | `310547/33032192=0.00940134` | `VERIFIED`, superseded numerically |
| **report** (§3) | `D(2S)≤Φ(x)=O(x^2)` | Thm 11 at time `S` + time-squaring (2.4) + `ψ≤2X` | `2.3014910×10^{-4}` | `VERIFIED` (strongest) |

**Derivations in one line each.**

- report: `t=s_i(2S)` has `V(t)=2^{3+i}S^3` and sides `≥2S`; Thm 11 gives
  `X_t(S)≤2^{3+i}x`; monotonicity `X_t(2S)≤X_t(S)` and `X_t(4S)≥0` give
  `b_i(2S)=ψ_t(2S)≤2X_t(2S)≤2X_t(S)≤2^{4+i}x`; summing with the weights `2^{3-i}` gives
  `Σ_{i=0}^{3}2^{3-i}2^{4+i}x = 4·2^7 x = 512x`. `VERIFIED`.
- report: for `t=s_i(CS)` sides `CS` or `2CS` are `≥2S`; Thm 11 at time `S` with `a=(2S)^3`
  gives `X_t(S)≤(V(t)/S^3)x=2^iC^3x`; monotonicity `X_t(CS)≤X_t(S)`, `X_t(2CS)≥0`; hence
  `b_i(CS)≤2^{i+1}C^3x`, and `Σ_{i=0}^{3}2^{3-i}2^{i+1}C^3x = 4·2^4 C^3x = 64C^3x`.
  `VERIFIED`.
- report r2: at `T_0`, convex elongation (2.2) gives `X_{s_1'}(T_0)≤3x`, `X_{s_2'}(T_0)≤9x`
  (`s_i'=(4T_0)^i(2T_0)^{3-i}`); `ψ≤2X`, monotonicity `X_{s_i'}(2T_0)≤X_{s_i'}(T_0)` for `i≤2`;
  for `i=3`, Thm 12(a) gives `X_{(4T_0)^3}(2T_0)≤f(x)=(e^{64x}-1)^2`. Weighted sum:
  `16x+24x+36x+2f(x)=76x+2f(x)`. At `x=1/8192`, `f(x)=(e^{1/128}-1)^2≤(1/127)^2=1/16129`.
  `VERIFIED`.
- report: at time `S`, `X_{t_i}(S)≤2^{3+i}x` for `t_i=s_i(2S)`; put `u_i=e^{2^{3+i}x}-1`;
  `D_{t_i}(S)≤u_i`; time-squaring `D_{t_i}(2S)≤u_i^2`; `b_i(2S)≤2X_{t_i}(2S)≤2log(1+u_i^2)`;
  weighted sum is `Φ(x)`. `VERIFIED`.

**Numerical hierarchy at `x=1/8192`:**
`512x = 0.0625 > 0.00940134 (report) > 2.30149×10^{-4} (report Φ) > 2.79425×10^{-5} (Φ_conv, below).`
All are valid upper bounds; the numerical dominance of `Φ` at small `x` does not contradict the
linear bounds.

**Additional `VERIFIED` corollary (not in the source notes):** combining convex elongation (2.2)
with time-squaring (2.4) replaces report's Theorem-11 factors `(8,16,32,64)` by the convex factors
`(1,3,9,27)`. With `c=(1,3,9,27)`,
\[
D(2S)\le \Phi_{\rm conv}(x):=2\sum_{i=0}^{3}2^{3-i}\log\!\Bigl(1+\bigl(e^{c_i x}-1\bigr)^2\Bigr),
\qquad \Phi_{\rm conv}(x)=1870x^2+O(x^4).
\]
At `x=1/8192`: `Φ_conv=2.79425235×10^{-5}<2/137` (factor `522.4`), and its root is
`x_crit,conv=2.71157182×10^{-3}`. Proof: for `t_i=s_i(2S)`, double `i` sides of the source
`(2S)^3` at time `S` via (2.2): each side factor is `(4S-S)/(2S-S)=3`; for `i=0` it is `1`; total
`3^i`. Then `D_{t_i}(S)≤e^{3^i x}-1`, and (2.4), `ψ≤2X` finish. Relies on Lemma 34 (verified
above, not Lean-formalized per report report). If one trusts only Lemma 32/Thm 11, report's `Φ` is
the sharp source-note bound.

---

## 4. Constants and numerical checks (`VERIFIED`)

From `checks_referee.log`:

| Quantity | Value / exact form | Check |
|---|---|---|
| `Σ_i 2^{3-i}2^{i+1}` | `64` | exact `Fraction` |
| `Σ_i 2^{3-i}2^{i+4}` | `512` | exact `Fraction` |
| report bound | `310547/33032192 = 0.009401343998` | `< 2/137=0.014598540146` |
| report margin | `23519445/4525410304 = 0.005197196148` | exact |
| report `Φ(1/8192)` | `2.301490971685×10^{-4}` | `<2/137`, ratio `63.4308` |
| `max_i b_i(2S)` bound at `(B°)` | `1.230245637×10^{-4}` | `15× = 1.845368456×10^{-3}<2/137` |
| `x_crit` (`Φ(x)=2/137`) | `9.5442790265896×10^{-4}` | `Φ(0.0009544)<2/137<Φ(0.0009545)` |
| `Φ_conv(1/8192)` | `2.79425235232×10^{-5}` | optional corollary |
| `u=32/63` | `0.5079365079365` | exact |
| `r*=log(548)/log(63/32)` | `9.3095456728282` | `8u^{r*}=2/137` |
| `8u^{10}` | `0.00914501191504` | exact `8·32^{10}·137<2·63^{10}` |
| `8u^{9.5}` | `0.0128315630190` | exact via squaring |
| `2r*` (linear threshold) | `18.619091345656` | report/02 use `20` |
| `2log(128)/log(63/32)` | `14.325475908542` | report `14.3255`; report bound |
| `2log(1/(64x_crit))/log(63/32)` | `8.253676478543` | `Φ` root threshold |
| `u^8/64` | `6.92301793876×10^{-5}` | `<1/8192=1.220703125×10^{-4}` |
| `u^{10}/64` | `1.78613513966×10^{-5}` | report |
| `u^{1/2}/64` | `0.011135885080` | Round-3 `t_1=t_0` value |
| `30(e^{u^{1/2}/64}-1)^2` | `0.003761936643` | `<2/137` (Round-3 product-exponential) |

`Φ(x)` is checked by direct Decimal `exp/ln` at 70-digit precision; `Φ(1/8192)` matches
report's `2.3015×10^{-4}` and `max_i` table entries to all quoted digits. `x_crit` matches
report's `9.544279×10^{-4}` to 7 significant digits; our bracket certifies it.

---

## 5. `C=1` counterexamples (`VERIFIED`)

| Family | `X` at input cube | `D` at same side | `D` at doubled side | Verdict |
|---|---:|---:|---:|---|
| **report rescaled:** `Z_S(n)=1+e^{-(6/5)|n|/S^4}`, any `S≥3` | `log(1+e^{-48/5})=6.7726443×10^{-5}<1/8192` | `4.21251947>2/137` | `D(2S)=7.33949×10^{-8}` | uniform in `S`; kills `C=1` for any `S_0` |
| **Round-2 fixed toy:** `Z(n)=1+e^{-|n|/54}`, `S=3` | `log(1+e^{-12})=6.14419348×10^{-6}<1/8192` | `3.22261245>2/137` | `D(6)=6.04021527×10^{-10}` | kills `C=1` at one box |
| **report toy A:** `y=e^{-81β}=8/25`, `S=3` | `log(1+y^8)=1.0994512×10^{-4}<1/8192` | `4.44210777>2/137` | `D(6)=1.9342813×10^{-7}` | third fixed toy; not Round-2 `β=1/54` |

For the report family, `b_i(S)=2log(1+e^{-2^iα})-log(1+e^{-2^{i+1}α})`, `α=6/5`, giving
`b_0=0.43972878`, `b_1=0.16547624`, `b_2=0.01632441`, `b_3=0.00013545`; `8b_0=3.51783>2/137`
already. `S=3,5,17` give identical `X` and `D(S)` to 12 digits (script check). All are simple
reflection-positive PSTS (diagonal transfer operator `diag(1,e^{-aV(s)})`), with all twist ratios
`1` and neutral charge.

For `C=2`, these same toys are consistent: report's `Φ` gives `D(2S)≤7.0671×10^{-5}<2/137` at
`α=6/5` even though `512X=0.034676>2/137`; the linear-bound `α` threshold is
`α_lin=-1/8 log(e^{2/70144}-1)=1.308143014`, while the `Φ` threshold is
`α_Φ=-1/8 log(e^{x_crit}-1)=0.869240150`. The fixed toy gives
`D(6)=6.0402×10^{-10}≤Φ(X)=5.800186×10^{-7}≤512X=3.145827×10^{-3}`.

---

## 6. Along-tuning `(B°) ⇒` Smith bound: exact thresholds and box pinning

Let a PSTS family satisfy v4 `(B°)` along a tuning with `t_0>0`: for all large `N`, some integer
`T_0(N)` with `3≤T_0(N)≤N t_0` and `X(T_0(N))≤1/8192`. Fix `t_1>0`, `T_1=⌊N t_1⌋` (or exact
`S_N=N t_1`). For large `N`, `T_1≥T_0(N)` and v4 Thm 13(a) gives
\[
X(T_1)<\frac{u^{T_1/(2T_0(N))}}{64}
\le \frac{u^{(N t_1-1)/(2N t_0)}}{64}
=\frac{u^{t_1/(2t_0)}}{64}(1+o(1)). \tag{6.1}
\]
Therefore, choosing `t_1/t_0` above the relevant threshold, and applying the corresponding
universal bound at side `S=T_1`:

- **Linear `512x` proof** (report/02): need `8u^{t_1/(2t_0)}<2/137`, equivalent to
  `t_1/(2t_0) > log(548)/log(63/32) = 9.30954567`, i.e.
  `t_1/t_0 > 2 log(548)/log(63/32) = 18.61909135`. `t_1/t_0 = 20` gives exponent `≈10` and
  `D(2T_1)<8u^{10}=0.0091450119<2/137`; the finite-`N` safe exponent `9.5` gives
  `8u^{9.5}=0.0128315630<2/137`. `VERIFIED`.
- **`x≤1/8192` proofs** (report bound or report `Φ(1/8192)`): need
  `u^{t_1/(2t_0)}/64 ≤ 1/8192`, i.e. `t_1/(2t_0) ≥ log(128)/log(63/32)=7.16273795`, i.e.
  `t_1/t_0 ≥ 2log(128)/log(63/32)=14.32547591`. report gives `D≤0.00940134<2/137`; report gives
  `D≤2.3014910×10^{-4}<2/137`. report's parenthetical `14.3255` is this threshold. `VERIFIED`
  (with the `x_1=u^8/64` caveat, M1).
- **`Φ` with root `x_crit`:** need `u^{t_1/(2t_0)}/64 ≤ x_crit`, i.e.
  `t_1/t_0 ≥ 2log(1/(64x_crit))/log(63/32)=8.25367648`. This is the weakest threshold among the
  verified source-note bounds; `x_crit` is a numerical sufficient root (bracketed).
- **report's `t_1=17t_0`:** exponent `≥8.5-1/(2Nt_0)≥8.5-1/6=8.3333` (since `T_0≥3⇒Nt_0≥3`),
  hence `X(T_1)≤u^8/64=6.9230179×10^{-5}<1/8192` for large `N`; `D(2T_1)≤Φ(u^8/64)<2/137`.
  `VERIFIED`.

**Exact fixed-side Smith `E`.** Smith's raw defect is `D_N(h;ℓ_0)=16 log Z_N(ℓ_0)-log Z_N(2ℓ_0)`
at lattice side `n_N(ℓ_0)=ℓ_0 L^N` (`a_N=L^{-N}`). report r2 Lemma 1.1 gives exactly
\[
D_N(h;\ell_0)=D_W(\beta_N(h)/D^2;\,\ell_0L^N),\qquad
D_W(\beta;n):=16\log Z_W(\beta;n^4)-\log Z_W(\beta;(2n)^4), \tag{6.2}
\]
and with `T_0^{\rm Smith}(N)=\ell_0L^N/2`, `D_N(h;\ell_0)=D_{\rm iso}(2T_0^{\rm Smith}(N))`.
To feed (6.1) into (6.2) with a *fixed* `ℓ_0`, take `t_1=ℓ_0/2` admissible and use the exact box
`S_N=N_{\rm v4}t_1` with `N_{\rm v4}=L^{\rm depth}`. Then `2S_N=N_{\rm v4}\ell_0` exactly.
If instead one uses `T_1=⌊N t_1⌋`, one gets a moving physical side `2T_1/N→2t_1`, which does not
pin `D_N(h;\ell_0)` at fixed `ℓ_0`. Since all thresholds are strict/open, choose admissible
`t_1` above them; no loss. `VERIFIED` with this repair.

**What this does and does not close.**
- `VERIFIED` at the abstract PSTS/tuning interface: v4 `(B°)` along tuning (at `N_{\rm v4}=L^d`, all
  large `d`) plus exact Smith-Wilson identity and admissible `t_1/ℓ_0` above threshold implies
  Smith's `E`-shaped defect bound `D_N(h;ℓ_0)≤2/137` for all large `N`. Thus report r2's
  "box-pinning gap" is closed by combining v4 Thm 13(a) with its Theorem 2.2 / report `Φ`.
- **OPEN:** (i) the actual weak-coupling Wilson `(B°)`/`(P)` along tuning; (ii) the exact
  trajectory identification `M2` (`β_{N_{\rm v4},p}=β_N(h)/D^2` along `N_{\rm v4}=L^N`); (iii)
  exact admissibility of the chosen `ℓ_0,t_1` in Smith's sequence; (iv) actual Wilson `C=1`;
  (v) any mass-gap conclusion.

---

## 7. Mismatches, errors, overstatements (detailed with repairs)

1. **`MISMATCH` - report §7.2 threshold vs `x_1`.**
   Text: "Choose `t_1=17t_0` (any `t_1/t_0>2log128/log(63/32)=14.3255` suffices). Since ... the
   exponent is at least `8.5-1/(2Nt_0)>8` ... so `X(T_1)≤x_1:=u^8/64`."
   The `17t_0` claim is correct; the parenthetical threshold is not sufficient for `x_1=u^8/64`
   (needs exponent `>8`, i.e. `t_1/t_0>16`). For `14.3255<t_1/t_0≤16`, `X(T_1)` is only guaranteed
   `<1/8192`, not `≤u^8/64`. *Repair:* replace `x_1=u^8/64` by `x=1/8192` in the parenthetical
   argument; `Φ(1/8192)=2.3015×10^{-4}<2/137` still proves the theorem. Or keep `x_1` and state
   the threshold `t_1/t_0>16` (e.g. `17`). `VERIFIED` after repair.

2. **`ERROR` - report §5.2 signed-toy limit.**
   `Z(T)=1+r^T+(-r)^T`; for even `T`, `Z(T)=1+2r^T`; `b(6)=2log(1+2r^6)-log(1+2r^{12})
   → 2log3-log3=log3=1.098612...`, not `log2=0.693147...`. The accompanying value `1.0986` at
   `r=0.999` is correct (it is `log 3`). Conclusion (without `T_s≥0`, `X(3)=0` does not control
   `b(6)`) remains valid since `log3>2/137`; the displayed "`2log2−log2`" is wrong.

3. **`ERROR` - report §3.3 projected trace normalization.**
   The text defines `Z_t^P(T):=Tr(T_t^T P_t)` (raw), then says `Z_t^P(T)=Σ_{m∈P_t}r_m(t)^T` is
   nonincreasing and `X_t^P≥0`, and uses `X_t^P(CS)≤X_t^P(S)`. Under the literal raw definition,
   `Z_t^P(T)=λ_0(t)^T Σ_{m∈P_t}r_m(t)^T` is typically increasing, so `X_t^P(CS)≤X_t^P(S)` is false
   as stated. *Repair:* define `Z_t^P(T):=Tr(R_t^T P_t)=Tr(T_t^T P_t)/λ_0(t)^T`, and
   `X_t^P(T)=log Z_t^P(T)`. The projected `b_i^P` is unchanged (the `λ_0` terms cancel in `ψ`), and
   the chain `Z^P≤Z`, `X^P(CS)≤X^P(S)≤X(S)`, `b_i^P(CS)≤2X^P(CS)≤2^{i+1}C^3x` becomes valid.
   The projected theorem remains `PROVED-CONDITIONAL` on the (unverified) identification of
   Smith's zero-flux brackets with a commuting compression. Main theorem unaffected.

4. **`MISMATCH` - report §6's description of Smith `E`.**
   "Smith's literal `E` concerns the terminal RG-law zero-flux sector ... requires the
   box/measure/sector bridge (RSB) of WILSON_BRIDGE_IMPLICATIONS §4.4" is inherited from Round 1.
   report r2 §1.1 and Lemma 1.1 (direct Smith quote `SMITH_AUDIT` §3 / `E_ROUTES` §0) establish
   that `Z_N(S)=Z_{Λ_N(S),β_N(h)}` is the raw full-trace Wilson partition function, and (6.2)
   holds algebraically with no measure change. The zero-flux/twist split is an auxiliary spectral
   reading, not a change of `Z_N`. *Repair:* replace "measure/sector bridge" by "exact trajectory
   (`M2`) and pinned-box (`M3`, now supplied at a shifted admissible box via Thm 13(a)); see
   report r2." report's own §3.3 projected caveat is consistent with this corrected reading.

5. **`MISMATCH` - report r2 status ledger / box-pinning open.**
   report r2 §4.2-4.3 and the ledger list "v4 `(B°)` along tuning (moving box) + exact trajectory
   ⇒ `E` at fixed `ℓ_0`" as `OPEN` due to a box-pinning gap, and say a moving v4 `(B°)` gives
   defect only at moving `ℓ_N≤2t_0`. That is correct only if one uses the same `T_0(N)` as the
   pinned box. Applying v4 Thm 13(a) at `T_1=N t_1` for any admissible `t_1/t_0` above the
   threshold supplies `(B°)` at the pinned box `T_0^{\rm Smith}=ℓ_0L^N/2` (`ℓ_0=2t_1`), so the
   box-pinning gap is closed at the abstract PSTS/tuning interface (subject to `M2` trajectory
   identification). *Repair:* update the ledger; Theorem 4.2 and exact identity remain correct.

6. **`MISMATCH` (overstatement) - report §3.2 "exactly the linear bound" and `α*`.**
   report says "The universal implication is exactly the linear bound `D(2S)≤512x`" and that
   at `α=6/5` the `C=2` bound `512X=0.034676` is above `2/137`, becoming below only for
   `α>α*=1.308143`. That is true for the *linear* bound but not for the sharpest verified bound:
   report's `Φ(X)=7.0671×10^{-5}<2/137` at `α=6/5`; the `Φ` threshold is `α_Φ=0.869240`.
   Similarly report §4's "any proof attempting `512X≤2/137` at `x=1/8192` needs along-tuning"
   applies only to the linear `512x` bound; both `Φ(1/8192)=2.3015×10^{-4}` and report's
   `0.00940134` already fall below `2/137` at `(B°)` with no along-tuning. Along tuning is still
   needed to obtain a *fixed* physical side from a moving tuned box, not to make the constant
   small. No false theorem is asserted in report's formal statements; the "exactly" and sharpness
   language should be corrected.

7. **`MISMATCH` (quantifier) - floor boxes in report §4 / report §7.2.**
   Both set `T_1=⌊N t_1⌋` and claim `D(2T_1)≤2/137` at "the fixed physical side `2T_1/N→2t_1`".
   `2T_1/N` depends on `N`; Smith `E` requires one fixed `ℓ_0` for all depths `N`, i.e. exact
   lattice sides `n_N=ℓ_0L^N`. report correctly uses exact `S_N=N t_1` with admissible integer
   `t_1`, `ℓ_0=2t_1`. *Repair:* in report choose admissible `t_1=ℓ_0/2` above threshold
   and use `S_N=N t_1` exactly; then the pinned-box Smith identity (6.2) applies verbatim. The
   numerical bounds are unchanged (floor error `O(1/N)` is absorbed by the open margin).

8. **`VERIFIED` (minor precision):** report's `D(6)=6.04×10^{-10}` and report's
   `6.0402153×10^{-10}` agree to `6.0402153×10^{-10}` (report rounded `6.040217` in one place);
   report's `α*=1.308143014` and `D(S)=4.21251947` reproduce. report's `Φ(1/8192)=2.3014910×10^{-4}`,
   `max_i b_i=1.2302456×10^{-4}`, `15max=1.8453685×10^{-3}`, `x_crit=9.544279×10^{-4}` reproduce
   to all quoted digits. report's `K_max=16375808/6629019=2.470321476`, conservative ABW(`9/4`)
   bound `439579/33032192=0.013307594<2/137`, `19/2048+2/16129=310547/33032192` reproduce exactly.

---

## 8. Cleanest verified theorem

> **Theorem (referee's cleaned statement).** Let `Z` be any positive symmetric torus system
> (`(P1)`,`(P2)` of v4 §11.1), let `S≥3` be an integer, and put `x:=X_{(2S)^3}(S)` with
> `X_s(T)=log Tr R_s^T`.
>
> **(i) Linear all-`C` bound (`VERIFIED`, report).** For every integer `C≥2`,
> \[
> b_i(CS)\le 2^{i+1}C^3x\quad(i=0,1,2,3),\qquad D(CS)\le 64C^3x.
> \]
> In particular, for `C=2`, `b_i(2S)≤2^{i+4}x` and `D(2S)≤512x`.
>
> **(ii) Quadratic `C=2` bound (`VERIFIED`, report).** With
> \[
> \Phi(x):=2\sum_{i=0}^{3}2^{3-i}\log\!\Bigl(1+\bigl(e^{2^{3+i}x}-1\bigr)^2\Bigr)
> =15360x^2+O(x^4),
> \]
> \[
> b_i(2S)\le 2\log\!\Bigl(1+\bigl(e^{2^{3+i}x}-1\bigr)^2\Bigr),\qquad D(2S)\le \Phi(x).
> \]
> Hence at the v4 datum threshold `x≤1/8192`, `D(2S)≤Φ(1/8192)=2.30149×10^{-4}<2/137`
> (and `Φ(x)≤2/137` for all `x≤x_crit=9.5442790×10^{-4}`). Equivalently, in terms of `(B°)`:
> **`(B°)` at `T_0` implies `D(2T_0)<2/137` for every PSTS with no further hypothesis.**
>
> **(iii) Convex-elongation alternative (`VERIFIED`, report r2).** Convex elongation gives
> `X_{s_1'}(T_0)≤3x`, `X_{s_2'}(T_0)≤9x` and, via ascent,
> `D(2T_0)≤76x+2(e^{64x}-1)^2`; at `x≤1/8192` this is `≤310547/33032192=0.00940134<2/137`.
> (Combining it with time-squaring sharpens this to `Φ_conv(1/8192)=2.79425×10^{-5}`; optional.)
>
> **(iv) Sharpness (`VERIFIED` counterexample).** For `C=1` the implication fails in the simple
> reflection-positive PSTS class, uniformly in `S`: the report family with `α=6/5` has
> `X_{(2S)^3}(S)=6.7726443×10^{-5}<1/8192` and `D(S)=4.21251947>2/137` for every `S≥3`.
>
> **(v) Along-tuning consequence (`VERIFIED`, modulo exact box/admissibility).** If a PSTS family
> satisfies v4 `(B°)` along a tuning with `t_0>0`, then for any admissible `t_1` with
> `t_1/t_0` above the relevant threshold - `18.619091` for the linear `512x` bound,
> `14.325476` for `(B°)` at `T_1`/`Φ(1/8192)`, or `8.253676` for `Φ`'s root - setting
> `S_N=N t_1` (with `N` running over `L^d` in the Smith matching) and `ℓ_0=2t_1` gives
> `X(S_N)<u^{t_1/(2t_0)}/64` and `D(2S_N)≤Φ(1/8192)<2/137` (or the corresponding bound) for all
> large `N`. Under the exact Smith-Wilson identity `D_N(h;ℓ_0)=D_W(β_N(h)/D^2;ℓ_0L^N)`, this is
> the Smith-shaped defect bound at fixed `ℓ_0`, conditional only on the trajectory match `M2`;
> proving v4 `(B°)`/`(P)` for actual weak-coupling 4D Wilson and proving `M2` remain **OPEN**.

**No step uses** Wilson locality, gauge invariance, reflection positivity beyond `T_s≥0`,
simplicity, clustering, centre twists, block-spin maps, or any sector/measure bridge. The only
v4 inputs are the PSTS axioms, Lemma 31/32/34, Theorems 11, 12, 13(a), and the telescoping identity
(1.1). The `C=1` counterexample shows `C≥2` is the sharp *integer* aspect for this method and in
the abstract PSTS class; non-integer `1<C<2` is not analyzed by any note and remains open.

---

## 9. Files / reproducibility

- `MAC_REFEREE.md` - this note.
- `checks_referee.py` - pure-stdlib (`fractions`, `decimal`) independent checks; run with
  `python3 checks_referee.py`.
- `checks_referee.log` - captured output (exact rational identities, `Φ` table, `x_crit` bracket,
  thresholds, both `C=1` toys, uniform-in-`S` check, telescoping identity).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
