# report - B3 Breach-Constructive/Adversarial, Opening 31: p=0/p<4 dilation defect and endpoint saturation

**Slot:** report (B3, Opening 31) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing below proves a new statement about the actual 4D SU(2) Wilson measure; abstract/toy/weight-space/model-class results are labelled as such. **Actual-Wilson `(R_p)` for every `p<4` (including `p=0`), `(R_p^D)`, `(T_p)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, and the mass gap remain OPEN. No breakthrough claim is made.**

---

## 0. Verdict at a glance

1. **Exact weighted criterion, q-general (`PROVED`, §1).** For a dilation `q>1`, side class closed under `S↦qS`, `(T_qF)(S)=q^4F(S)−F(qS)`, positive weight `w`, and
   \[
   K_q(w):=\sup_{S}\frac1{q^4}\sum_{i\ge0}\frac{w(q^iS)}{q^{4i}w(S)}\in(0,\infty],
   \]
   one has the exact equivalence
   \[
   T_q:X_w\to X_w\ \text{is bijective}\quad\Longleftrightarrow\quad K_q(w)<\infty.
   \]
   If `K_q(w)<∞`, then `‖T_q‖=sup_S(q^4+w(qS)/w(S))`, `‖T_q^{-1}‖=K_q(w)`, `(T_q^{-1}G)(S)=Σ_i q^{-4(i+1)}G(q^iS)`, and `w=o(S^4)` along every `q`-orbit. If `K_q(w)=∞`, `T_q` is not surjective (the positive function `G=w` has no preimage). This upgrades report Theorem 1 to an iff criterion and adds the general `q` constants `q^4±q^p` (sharp; `q=2` recovers `16±2^p`).

2. **Exact index-4 weight classification; the true `p=4` boundary is exponential-in-`ℓ`, not slowly varying (`PROVED` + `NUMERICAL` table, §2).** For `w(S)=S^4 φ(log_2S)`, `ℓ=log_2S≥0`,
   \[
   K(w)<\infty\iff \sup_{\ell\ge0}\sum_{i\ge0}\frac{\varphi(\ell+i)}{\varphi(\ell)}<\infty.
   \]
   Consequences: (i) every positive slowly varying `φ` (in particular `φ(ℓ)=(1+ℓ)^{-α}`, every `α>0`) has `K(w)=∞`, sharpening report's one-log loss; (ii) the power boundary `p=4` is crossed already by **super-polynomial log decay** `φ(ℓ)=2^{-ℓ^2}` (or `e^{-cℓ^β}`, `β>1`), which gives `w=o(S^4)` with `K(w)<∞`; (iii) `φ(ℓ)=e^{-cℓ^β}` has `K(w)<∞` for `β≥1` and `K(w)=∞` for `0<β<1` (`NUMERICAL` finite-window confirmation; rigorous bounds for `φ=2^{-ℓ^2}` and `φ=(1+ℓ)^{-α}`). So `p=4` is critical for power/regularly-varying weights, not for all sub-quartic weights.

3. **Erratum / `COUNTEREXAMPLE` to the kernel wording of report item 2 (§3).** On a general side class `S` closed under doubling, report item 2 states "`ker T|X_p=span{S^4}` for `p≥4`". This is false as stated. On `S=[1,∞)` the kernel contains the infinite-dimensional family `F(S)=S^4φ(log_2S)` with bounded 1-periodic `φ` (e.g. `φ(t)=1+½sin(2πt)`), and on integer sides it contains one arbitrary quartic constant per odd orbit. On a **single** dyadic orbit `{2^jS_0}` the kernel is indeed `span{S^4}` (consistent with report's orbitwise statement). The error does not affect the `p<4` theorems (for `w=o(S^4)`, i.e. `p<4` and slowly varying/log weights, the kernel is absent), nor canonical `o(S^4)` normalization, which kills every bounded kernel element. Proposed correction: state `ker T|X_p = span{S^4}` only per orbit or under canonical/regularity hypotheses; on general classes `ker T|X_4 = {F: F(2S)=16F(S)}` (orbitwise/log-periodic quartic).

4. **Sharp one-log loss at `p=4` with exact operator norm `1/[16(α−1)]` (`PROVED`, §4).** For `α>1`, `w_α(S)=S^4(1+\log_2S)^{-α}`:
   \[
   \|T^{-1}\|_{X_{w_\alpha}\to X_{w_{\alpha-1}}}=\frac1{16(\alpha-1)}
   \]
   exactly (attained asymptotically by `G=w_α`). For `0<α≤1`, `G=w_α` has no canonical preimage. This is the exact sharp constant behind report's one-log loss. Moreover the positive partition pair `log I_1=w_{α-1}`, `log I_0=0` (both pressures `F_r=0`) has `ρ=w_{α-1}` and defect `Tρ≤16(α−1)w_α` for all `S≥1`, with asymptotic equality: the sharp constant is realized by a positive, canonical, finite-cutoff partition family (not just an abstract sequence).

5. **Endpoint saturation is weaker than global inversion (§5).** At `s=s_max(4)`, plain `(R_4)` gives only a constant (report tower recertified: `S_K=3^{19t}`, `x_K=3^{-76t}`, `S_K^4x_K=1`, residual `1/16`, defect `1`). Any factor `1/b(S)` with `b(S)→∞` regardless of rate closes the endpoint (`|δ(S_K)|≤17/b(S_K)→0`), whereas `K(w)=∞` for every slowly varying `φ=1/b`; e.g. `φ=1/(1+ℓ/100)` has `K_S(w)` growing unboundedly. Thus pointwise endpoint closure does not require log-power gain; only global residual inversion at `p=4` requires exponentially decaying `φ` (power `S^{−ε}` or faster). Above `s_max(4)`, no logarithmic gain helps: report's `s=37/25` coexistence-transfer factor increases to `>10^{10}` at `K=8000` for `α=2,10` (recertified).

6. **Exact-orbit cancellation and canonical vs defect-level constants (§6).** Under pressure existence and canonical subtraction, for every `0≤p<4` and general `q>1`: `(R_p^D)⇔(R_p)` with sharp constants `q^4+q^p` forward and `1/(q^4−q^p)` inverse (`17,18,20,24,32` and `1/15,1/14,1/12,1/8` at `q=2,p=0..4`). Exact orbit `Z_N(S)=e^{(F_N−F_K)S^4}Z_K(S)` on all sides ⇔ `D_N(S)=D_K(S)` on all sides ⇔ `ρ_can≡0`. Raw defect equality on a single orbit or on a general class leaves the quartic/log-periodic kernel. Approximate orbit stability: `|D_N−D_K|≤ε_K` uniformly implies `|ρ_can|≤ε_K/15`. No `p<4` Wilson estimate follows for actual Wilson.

7. **UPT bridge audit and external comparison (§7).** `(UPT)` is the correct uniform all-torus constructive polymer-tail bridge: uniform KP constants in `K,N,S` give `(R_0)` with `C_0=C_poly A_0` and directly `E`. Uniformity in `K` is essential: the critical tower forces any response constant at level `K=40t` to be at least `1/x_K=3^{76t}` (up to `3^{228}` at `t=3`). report's separations are rechecked arithmetically (`log2>2/137`; `3^K>17C_0` witnesses `K=3,5,7,16` for `C_0=1,10,10^2,10^6`; two-box `(CB0)`/`E` independence). **External:** rStation #11's forced-Hessian threshold arithmetic is consistent (`K_inv=9/7−8β_W>0 ⇔ β_W<9/56`, vs SZZ `β_W<1/8`), but it is an AI-generated, unrefereed, fixed-spacing strong-coupling statement depending on unreferenced `CO26b`; it supplies no `(R_p)`, `(T_p)`, or `(UPT)` input for tuned Wilson pairs. Classic Balaban/Smith constants remain volume-exponential (`C_B(S,h)≥C(A_0+2)(1+16S^4)e^{32E_*S^4}`), hence beat no `S^p` (`p<4`) along growing boxes.

---

## 1. General weighted inversion criterion (`PROVED`)

**Setting.** Let `q>1` and let `\mathcal S⊂(0,∞)` be closed under `S↦qS` (e.g. `[1,∞)`, a single orbit `{q^jS_0}`, or integer sides). For `w:\mathcal S→(0,∞)` put `X_w:={F:\|F\|_w:=\sup_S|F(S)|/w(S)<∞}` and `(T_qF)(S):=q^4F(S)−F(qS)`. Define
\[
K_q(w):=\sup_{S∈\mathcal S}K_{q,S}(w),\qquad
K_{q,S}(w):=\frac1{q^4}\sum_{i\ge0}\frac{w(q^iS)}{q^{4i}w(S)} .
\]

> **Theorem 1 (`PROVED`).**
> (a) `T_q:X_w→X_w` is bounded with `‖T_q‖≤sup_S(q^4+w(qS)/w(S))` (equality by the alternating extremal). If `K_q(w)<∞`, then `T_q` is bijective, `(T_q^{-1}G)(S)=Σ_{i≥0}q^{-4(i+1)}G(q^iS)`, `‖T_q^{-1}‖=K_q(w)`, and `K_q(w)<∞` forces `w(q^iS)/q^{4i}→0` for every `S`.
> (b) For every positive weight `w` with `K_q(w)=∞`, `T_q` is **not surjective**; hence `T_q` bijective `⇔ K_q(w)<∞`.
> (c) The norm `K_q(w)` is attained by `G=w` when finite, and the forward norm is attained by `F(S^*)=w(S^*)`, `F(qS^*)=-w(qS^*)`, `F=0` elsewhere on that orbit.

**Proof.** Write `f_i:=F(q^iS)/w(q^iS)`, `g_i:=G(q^iS)/w(q^iS)`. Then `T_qF(q^iS)/(w(q^iS))=q^4f_i−[w(q^{i+1}S)/w(q^iS)]f_{i+1}`, so `‖T_q‖≤sup_S(q^4+w(qS)/w(S))`. For `K_q(w)<∞`, `w(qS)/(q^4w(S))≤K_{q,S}(w)≤K_q(w)`, so `w(qS)/w(S)≤q^4K_q(w)<∞` and `T_q` is bounded. Put `F_N(S):=Σ_{i=0}^{N-1}q^{-4(i+1)}G(q^iS)`; then `|F_N(S)|≤‖G‖_w w(S)K_{q,S}(w)`, and since the positive series for `K_{q,S}(w)` converges, `F_N→F` in `X_w` with `‖F‖_w≤K_q(w)‖G‖_w`. Telescoping `q^4F_N(S)−F_N(qS)=G(S)−q^{-4N}G(q^NS)`; the remainder divided by `w(S)` is `≤‖G‖_w q^{-4N}w(q^NS)/w(S)=q^4‖G‖_w·[q^{-4(N+1)}w(q^NS)/w(S)]→0`, so `T_qF=G`. Injectivity follows because `T_qF=0` gives `F(q^iS)=q^{4i}F(S)` and hence `|F(S)|≤‖F‖_w w(q^iS)/q^{4i}→0` (terms of the convergent series). The lower norm bound uses `G=w`: `F(S)=w(S)K_{q,S}(w)`, so `‖F‖_w=K_q(w)`. Conversely, if `K_q(w)=∞`, take `G=w∈X_w`. Any `F∈X_w` with `T_qF=w` must satisfy the recurrence, hence `F(S)=Σ_{i=0}^{N-1}q^{-4(i+1)}w(q^iS)+q^{-4N}F(q^NS)→w(S)K_{q,S}(w)` because the boundary term is `≤‖F‖_w q^{-4N}w(q^NS)/w(S)=q^4‖F‖_ww(S)[q^{-4(N+1)}w(q^NS)/w(S)]≤q^4‖F‖_ww(S)·(tail term)→0` when the series converges, and diverges when `K_{q,S}(w)=∞`. Thus either `F` is the pointwise limit `wK_{q,S}` with `‖F‖_w=sup_SK_{q,S}=∞` (not in `X_w`), or no finite `F` exists; in neither case is `G=w` in the range. ∎

**Remarks.**
- `q=2` recovers report Theorem 1 and the exact orbitwise constants of report: `w_p(S)=S^p` gives `K_q(w_p)=1/(q^4−q^p)` for `p<4` (`∞` for `p≥4`); `‖T_q‖=q^4+q^p`; the two-sided orbit has the same constants.
- Since `K_q(w)<∞` implies `w=o(S^4)` along every orbit, no separate `o(S^4)` hypothesis is needed for the iff statement.
- The forward/inverse constant product `(q^4+q^p)/(q^4−q^p)` (`17/15, 9/7, 5/3, 3` at `q=2`) is the round-trip loss; each individual implication constant is sharp (attained by the extremals above; exact fraction checks `S1`, `S5`).
- **Finite-window checks (`S1`):** for `q=2,3`, `J=0..5`, exact Fraction matrices verify `T_J^{-1}` entries `q^{-4(ℓ−j+1)}`, row sums `(1−(q^{p−4})^L)/(q^4−q^p)` for `p=0..3`, and `L/q^4` linear growth at `p=4` (`L/16` at `q=2`).

---

## 2. Index-4 weights and the true `p=4` phase boundary (`PROVED` + `NUMERICAL`)

For `q=2` and `w(S)=S^4φ(ℓ)`, `ℓ=\log_2S≥0` (`φ>0`), one has `w(2^iS)/(16^iw(S))=\varphi(\ell+i)/\varphi(\ell)`, so
\[
K(w)=\frac1{16}\sup_{\ell\ge0}\sum_{i\ge0}\frac{\varphi(\ell+i)}{\varphi(\ell)}. \tag{2.1}
\]
Thus `T:X_w→X_w` is bijective iff the right side of (2.1) is finite.

**Exact examples and bounds (all checked in `S2`).**
1. `φ(ℓ)=r^ℓ` (`r∈(0,1)`): `K=1/[16(1−r)]`; with `r=2^{p−4}` this is `1/(16−2^p)`, recovering power weights.
2. `φ(ℓ)=(1+ℓ)^{-α}`, `α>0` (positive slowly varying at index 4): for every `α>0`, `Σ_{i=0}^{\lfloor\ell\rfloor}((1+\ell)/(1+\ell+i))^α≥(\lfloor\ell\rfloor+1)2^{-α}→∞`, so `K(w)=∞` (`S2` exact lower bounds; sampled `K_S` at `ℓ=10,20,40` grows `4.09→6.93→11.80` (`α=1`), `0.72→1.34→2.57` (`α=2`), `0.38→0.69→1.31` (`α=3`)). This is the report "no slowly varying factor at index 4" statement, re-derived from (2.1).
3. `φ(ℓ)=2^{-ℓ^2}` (super-polynomial log decay): `(ℓ+i)^2−ℓ^2≥i^2` for `ℓ≥0`, so `Σ_i φ(ℓ+i)/φ(ℓ)≤Σ_{i≥0}2^{-i^2}≤1+½+½=2` (using `Σ_{i≥2}2^{-i}=1/2`), giving exact `K(w)≤1/8`; finite-window exact Fractions at `ℓ=0,1,2,5,10,20,50` give `K_S≤0.09778<1/8` (attained at `ℓ=0`). Here `w=o(S^4)` and `T` is bijective even though `w/S^4` is sub-polynomial at index 4. **Thus "`p=4` is the exact invertibility threshold" requires the qualification "within power/regularly-varying weights"; within all weights, the threshold is faster-than-exponential decay of `φ` in `ℓ`.**
4. `φ(ℓ)=e^{-cℓ^β}` (`c>0`): `β≥1` gives `K(w)<∞` (for `β=1`, `K=(16(1−e^{-c}))^{-1}`); `0<β<1` gives `K(w)=∞` because for `i≤½ℓ^{1−β}` the ratios are `≥e^{-C}`, giving `~ℓ^{1−β}` terms. `NUMERICAL` table (`S2`, `c=0.5`, `K_S(10,100,1000)`): `β=0.5: 1.32,3.03,8.44` (grows, `K=∞`); `β=0.8: 0.297,0.429,0.655` (grows, `K=∞`); `β=1: 0.159,0.159,0.159` (constant); `β=1.5: 0.0685,0.0625,0.0625`; `β=2: 0.0625` (bounded, `K<∞`). The `β<1` divergence is consistent with the proof sketch above; the `β>1` boundedness is proven by the convexity lower bound `(ℓ+i)^β−ℓ^β≥cβiℓ^{β-1}` and summing the geometric series.
5. Uniform ratio bound: `w(2S)/w(S)≤Q<16` implies `K(w)≤1/(16−Q)` (checked examples `Q=1,8`).

---

## 3. Kernel erratum and exact-orbit cancellation (`PROVED`; `COUNTEREXAMPLE` to report wording)

**Claim under test (report item 2, verbatim sense):** "For monomial weights `w_p(S)=S^p` (`S≥1`): … `ker T|X_p=span{S^4}` for `p≥4` and `{0}` for `p<4`."

**Counterexample (`PROVED`, `S4`).** Let `\mathcal S=[1,∞)` (or any doubling-closed class containing at least two distinct dyadic orbits, e.g. integer sides). Take any nonzero bounded 1-periodic `φ:\mathbb R→(0,∞)`, e.g. `φ(t)=1+½\sin(2πt)`, and set `F(S):=S^4φ(\log_2S)`. Then:
- `F(2S)=(2S)^4φ(\log_2S+1)=16S^4φ(\log_2S)=16F(S)`, so `(TF)(S)=16F(S)−F(2S)=0`;
- for every `p≥4`, `|F(S)|/S^p=S^{4−p}φ(\log_2S)≤3` for `S≥1`, so `F∈X_p`; for `p<4`, `|F(S)|/S^p≥(1/2)S^{4−p}` is unbounded, so `F∉X_p` (consistent with the `p<4` result);
- `F∉span{S^4}` because `F(1)/1^4=1` while `F(3)/3^4≈0.7456` (exact check uses `sin` at irrational `log_2 3`; the general argument is structural: any bounded nonconstant periodic `φ` gives non-proportional values across orbits).
- On integer sides, `F(n)=n^4φ(\log_2 n)` is still a counterexample, and even without `φ`, assigning independent quartic constants `c_m` to each odd integer `m` via `F(2^jm)=16^jm^4c_m` gives an infinite-dimensional kernel in `X_p` (`p≥4`); exact Fraction checks for `c_1=1,c_3=2` on `n=1,2,3,4,5,6,8,10,12` (`S4`).
- On a **single dyadic orbit** `\mathcal O={2^jS_0}`: `φ(\log_2(2^jS_0))=φ(\log_2S_0)` is constant, so `F(2^jS_0)=16^jF(S_0)=c(2^jS_0)^4` and indeed `ker T|X_p(\mathcal O)=span\{S^4\}` for `p≥4` (`{0}` for `p<4`). This is report's orbitwise statement, which is correct.

**Canonical normalization removes the ambiguity.** Let `F∈ker T` and `F=o(S^4)` along an orbit (i.e. `F/S^4` is quartic-constant per orbit and tends to 0 as `S→∞` along each orbit); then `c=0` on every orbit. On `[1,∞)` with `F=S^4φ(\log_2S)` and `φ` bounded periodic, `F/S^4=φ` cannot tend to 0, so `F=0`. Hence on canonical residuals (`ρ_can=G_N−G_K=o(S^4)`), `T` is injective for every `p<4` and at the canonical `p=4` level, independent of the side-class kernel issue.

**Exact-orbit equivalence (`PROVED`, §6, `S5`).** Assume the pressures `F_r=\lim_{S→∞}S^{-4}\log Z_r(S)` exist and `G_r:=\log Z_r−F_rS^4`, `ρ_can:=G_N−G_K`, `D_r:=q^4\log Z_r(S)−\log Z_r(qS)`. Then `D_N−D_K=T_qρ_can`. On a doubling-closed side class:
\[
\Big[Z_N(S)=e^{(F_N-F_K)S^4}Z_K(S)\ \forall S\Big]
\iff \Big[D_N(S)=D_K(S)\ \forall S\Big]
\iff \Big[\rho_{can,N,K}(S)=0\ \forall S\Big].
\]
Proof: first ⇔ third by definition of `F_r` and `G_r`; third ⇒ second by `T_q0=0`; second ⇒ third because `T_qρ=0` makes `ρ` a kernel element (orbitwise/log-periodic quartic), and `ρ=o(S^4)` kills all kernel elements. Raw defect equality (`D_N=D_K` without canonical `o(S^4)` subtraction) gives only a kernel element, not zero; exact-orbit cancellation at `p<4` is already the `C_p=0` case of the inverse theorem.

**Approximate orbit stability (`PROVED`, `S5`).** If `|D_N(S)−D_K(S)|≤ε_K` for all `S` (i.e. `(R_0^D)` with `C_Dx_K=ε_K`), then `|ρ_can(S)|≤ε_K/15` uniformly in `S`; sharp since `ρ≡1` has `Tρ=15`. More generally `|D_N−D_K|≤C_DS^px_K` all `S` gives `|ρ_can|≤C_DS^px_K/(16−2^p)` for `p<4`, with equality at the extremal `ρ=S^p` (`Tρ=(16−2^p)S^p`), and forward `|D_N−D_K|≤(16+2^p)C_pS^px_K` with equality at `ρ_j=(-1)^j2^{jp}`. Exact Fraction checks cover `p=0,1,2,3`, `j=0..7` (`S5`).

---

## 4. Sharp one-log loss at `p=4` (`PROVED`)

Let `T=T_2`, `w_α(S):=S^4(1+\log_2S)^{-α}` (`α>0`, `S≥1`), so `w_α=o(S^4)` and `ker T∩{o(S^4)}=0`.

> **Theorem 2 (`PROVED`).**
> 1. For `α>1`,
>    \[
>    \|T^{-1}\|_{X_{w_\alpha}\to X_{w_{\alpha-1}}}=\frac1{16(\alpha-1)}.
>    \]
>    For `G∈X_{w_α}`, `|(T^{-1}G)(S)|≤‖G‖_{w_α}w_{α-1}(S)/(16(\alpha-1))`; the ratio for `G=w_α` tends to `1/[16(\alpha-1)]` as `S→∞`. In particular `T^{-1}` maps `X_{w_α}` **into** `X_{w_{α-1}}` but **not into** `X_{w_β}` for any `β>α-1`; exactly one logarithm is lost, with sharp constant.
> 2. For `0<α≤1`, `G=w_α` has no preimage in the canonical class: at every fixed `S`, `Σ_{i≥0}16^{-(i+1)}w_α(2^iS)=∞` (log divergence at `α=1`, `J^{1−α}` at `α<1`).
> 3. (Positive partition pair.) For `α>1`, define `Z_1(S):=\exp(w_{α-1}(S))`, `Z_0(S):=1` on `S≥1`. Then `Z_r>0`, `F_0=F_1=0` (since `w_{α-1}=o(S^4)`), the canonical residual is `ρ_{1,0}=w_{α-1}`, and the defect is
>    \[
>    (Tρ)(S)=16S^4\Big[(1+\ell)^{-(\alpha-1)}-(2+\ell)^{-(\alpha-1)}\Big]
>    =16(\alpha-1)\frac{S^4}{(1+\ell)^\alpha}\Big[(1+\ell)\big(1-(1+\tfrac1{1+\ell})^{-(\alpha-1)}\big)/(\alpha-1)\Big],
>    \]
>    so `0≤(Tρ)(S)≤16(\alpha-1)w_α(S)` for all `S≥1` (convexity `(1+x)^{-β}≥1−βx`, `x=1/(1+\ell)`), with asymptotically sharp ratio `16(\alpha-1)`. Thus the pair is a positive, canonical, finite-cutoff family attaining the exact ratio `1/[16(\alpha-1)]`.

**Proof of 1.** `F(S)=Σ_{i≥0}16^{-(i+1)}G(2^iS)`, so
`|F(S)|/w_{α-1}(S)≤‖G‖_{w_α}·(1+\ell)^{α-1}/16·Σ_{i≥0}(1+\ell+i)^{-α}`.
Using the decreasing-series integral bound `Σ_{i≥0}(1+\ell+i)^{-α}≤(1+\ell)^{-α}+(1+\ell)^{1-\alpha}/(\alpha-1)`, the ratio is `≤(1/16)[(1+\ell)^{-1}+1/(\alpha-1)]≤1/[16(\alpha-1)]`. For `G=w_α`, Euler-Maclaurin gives `(1+\ell)^{α-1}Σ_{i≥0}(1+\ell+i)^{-α}→1/(\alpha-1)`, so the ratio `→1/[16(\alpha-1)]`. Part 2 is immediate from convergence of `Σ_i(1+\ell+i)^{-α}`. Part 3 is direct substitution; exact Fraction checks in `S3` verify `T w_{α-1}≤16(\alpha-1)w_α` at `S=2^j`, `j=0..14`, `α=2,3,4`, positivity, and ratios at `j=0`: `8,12,14` increasing to limits `16,32,48`; the reverse `G=w_α` inverse-ratio checks at `t=10,50,200` converge to `1/16,1/32,1/48` from below within the integral bound. `S2`/`S3` also verify the exact rational lower-bound growth for `α≤1`.

**Interpretation.** At `p=4` the defect operator is a one-sided discrete sum in `ℓ`; integrating `(1+\ell)^{-α}` gives `(1+\ell)^{1-\alpha}/(\alpha-1)`. Therefore a global `p=4` defect bound with log gain `α>1` produces a canonical residual bound only at exponent `α-1`, never at exponent `α`; and it does not produce any `p<4` bound (`w_{α-1}/S^p→∞` for every `p<4`).

---

## 5. Endpoint saturation, critical tower, and the endpoint-vs-inversion separation (`PROVED`/`COUNTEREXAMPLE` recertified; `NUMERICAL` transfer)

1. **Critical positive tower (report, recertified exact `S6`).** `L=3, a=2, υ=1/10`, so `γ=a−υ=19/10`, `s_max(4)=1+γ/4=59/40`. At `K=40t`, `S_K=L^{(s_max(4)-1)K}=3^{19t}`, `x_K=L^{−γK}=3^{−76t}`, and `S_K^4x_K=1`. The tower residual `ρ=1/16` at `S=S_K` has defect `16ρ−ρ(2S_K)=1` (since `2S_K` is disjoint from the tower support), satisfies `(R_4)` with `C=1/16` and `(R_4^D)` with `C=1` canonically, and violates every `p<4` bound (`ρ/(S_K^px_K)=(1/16)3^{(76/10−19p/10? see S6)↗∞`) and every log-improved bound (`(1/16)(1+19t\log_23)^\alpha→∞`). All exact checks at `t=1,2,3` pass.

2. **Any vanishing factor closes the endpoint (`PROVED`, elementary but sharpens report §3).** At `s=s_max(4)`, suppose a residual bound `|ρ_{N,K}(S)|≤C S^4x_K/b(S)` holds with `b:(1,∞)→(0,∞)` and `b(S_K)→∞` (no rate or monotonicity/power/log assumption needed). Since `S_K^4x_K=1`,
   \[
   |D_N(S_K)-D_K(S_K)|\le16|\rho(S_K)|+|\rho(2S_K)|\le17C/b(S_K)\to0.
   \]
   The same holds for a defect-level bound `≤C_D/b(S)`. report's log gains `b=(1+\ell)^\alpha`, `α>0` are a special case; even `b(\ell)=\log\log(e+\ell)` or `1+\ell/100` closes the endpoint. Exact check: `B(\ell)=1+\ell/100`, `17/B(\ell_K)<1/10` at `t=1000` (`S6`).

3. **Endpoint closure does not imply global inversion at `p=4` (`PROVED`/`COUNTEREXAMPLE`, `S6`).** For `φ(\ell)=1/b(\ell)` slowly varying (e.g. `φ=1/(1+\ell/100)`), `K(w)=∞`: `K_S(w)≥(1/16)\sum_{i=0}^{t}(t+100)/(t+100+i)`, which grows unboundedly (`>10` at `t=1000`, checked with exact rational lower bound). So although `1/b` closes the endpoint at `s=s_max(4)`, it cannot yield a bounded same-order canonical residual bound via `T^{-1}`; and for `φ=(\log(e+\ell))^{-\alpha}` (not checked exactly, same divergence mechanism) it is even weaker. This shows the two `p=4` questions - endpoint defect decay and global residual inversion - have different exact thresholds: pointwise `b(S)→∞` versus `K(w)<∞` (decay of `φ` at least exponential-in-`ℓ`, up to super-polynomial cases like `2^{-ℓ^2}`; slow/log decay never suffices).

4. **Above `s_max(4)` no logarithmic gain rescues (`NUMERICAL`, recertifies report §4.3).** At `s=37/25`, `δ=4(s−1)−γ=1/50>0`; the log-improved transfer factor `3^{δK}/K^\alpha` grows for every fixed `α>0`: for `α=2`, values at `K=2000,4000,8000` are `3.04×10^{12}`, `9.24×10^{30}`, `3.41×10^{68}`; for `α=10`, `≈0`, `140.96`, `2.04×10^{37}` (`S6`). The two-state coexistence saturation gives `ΔG=\log\cosh1−1=−0.5662191695169728...` with density norm exactly `x_K` at `s=s_max(4)` (`w_KL^{4K}=x_K` exact at `K=40,80,120`). Scope: coexistence realizations (Kotecký-Shlosman finite-group Potts gauge, 4D `Z_2` numerical first-order, 4D low-`T` Ising) are local reflection-positive gauge/spin model-class counterexamples, **not** 4D SU(2) Wilson.

---

## 6. Canonical vs defect-level constants, exact cancellation table

| Statement (side class doubling-closed; `0≤p<4`; pressures `F_r` exist) | Label | Locator |
|---|---|---|
| `T_q:X_w→X_w` bijective `⇔ K_q(w)<∞`; sharp norms `sup_S(q^4+w(qS)/w(S))`, `K_q(w)`; inverse series | `PROVED` | Thm 1; `S1` |
| `w_p=S^p`: `K_q=1/(q^4−q^p)`, `p<4`; `∞`, `p≥4`; `q=2` constants `1/15,1/14,1/12,1/8` and forward `17,18,20,24,32` sharp | `PROVED` | §1-2, §6; `S1,S5` |
| Index-4 criterion `K(w)<∞ ⇔ sup_ℓ Σ_i φ(ℓ+i)/φ(ℓ)<∞`; slow `φ=(1+ℓ)^{-α}` has `K=∞` all `α>0`; `φ=2^{-ℓ^2}` has `K≤1/8<∞`; `e^{−cℓ^β}` finite iff `β≥1` | `PROVED`; `β` table partly `NUMERICAL` | §2; `S2` |
| Kernel on a general side class at `p≥4` is all `F(2S)=16F(S)` (orbitwise/log-periodic quartic), not `span{S^4}`; per single orbit `span{S^4}` is correct; canonical `o(S^4)` kills it | `PROVED`; `COUNTEREXAMPLE` to report wording | §3; `S4` |
| `‖T^{-1}‖_{X_{wα}→X_{wα-1}}=1/[16(α−1)]` for `α>1`; `α≤1` no preimage; positive pair `Z_1=e^{w_{α-1}}, Z_0=1` attains sharp ratio | `PROVED` | §4 Thm 2; `S3` |
| Exact-orbit equivalence: `Z_N=e^{(F_N−F_K)S^4}Z_K` all `S` `⇔ D_N=D_K` all `S` `⇔ ρ_can≡0` all `S`; raw defect equality ⇒ kernel only | `PROVED` | §3; `S4,S5` |
| Approximate stability `|δ|≤ε_K` all `S` ⇒ `|ρ_can|≤ε_K/15` (sharp) | `PROVED` | §3; `S5` |
| Critical tower `s_max(4)=59/40`, `S_K=3^{19t}`, `x_K=3^{-76t}`, `S_K^4x_K=1`, `ρ=1/16`, defect `1`, violates all `p<4` and log bounds | `PROVED` algebra / `COUNTEREXAMPLE` positive canonical class | §5.1; `S6` |
| Endpoint closes under any `b(S_K)→∞`; `K(w)=∞` for slowly varying `φ=1/b`; above `s_max(4)` exponential beats every log gain | `PROVED` algebra; `NUMERICAL` above-endpoint table | §5.2-5.4; `S6` |
| `(UPT)` uniform all-torus KP class ⇒ `(R_0)` with `C_0=C_polyA_0` and ⇒ `E`; uniformity in `K` essential (tower needs `C_K≥3^{76t}`); `(CB0)` two-box alone does not imply `(R_0)`; `(R_0)` and `E` independent | `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`; separations `PROVED` abstract | §7; `S6` |
| Actual 4D SU(2) Wilson `(R_p)`, `(R_p^D)` (`p<4`), `(T_p)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap | **OPEN** | all sections |

**UPT / separations arithmetic recertified (`S6`).** `log2=0.693147...>2/137=0.014598...` (critical-to-defect example `Z_r=e^{\log2/15}` satisfies `(R_0)` with `C_0=0` yet has `D_r=\log2>2/137`; `E` fails). `E+(R_3)`-not-`(R_0)` witness `S_K=3^K`, `log I_{K+1}(S_K)=1/16`: exact `3^K>17C_0` at `K=3,5,7,16` for `C_0=1,10,10^2,10^6`. Two-box `(CB0)` on `(2,2,2,1),(2,2,2,2)` can be assigned zero action while the disjoint `3^K` profile violates `(R_0)` (report §5.3; re-confirmed structurally). The tower forces any per-level response bound `|`response`|≤C_Kx_K` with `x_K=3^{-76t}` and response `O(1)` to have `C_K≥3^{76t}` (`t=1,2,3` exact); so `(UPT)`'s constants independent of `K,N,S` cannot be relaxed to `K`-dependent constants.

---

## 7. External comparison: rStation forced-Hessian, Balaban/Smith, report status

**rStation #11 (AI-generated, unrefereed; credit: rStation, <https://rstation.ai/problems/yang_mills/papers/11/v1>, `u/claude_ospina_2`, an external system operated by Juan Ospina, no explicit licence; quote only).** The paper claims a linkwise forced-Hessian bound `Σ_a|Hess f(E_{e,a},·)|^2≥(2/(2d−1))|∇_ef|^2` for gauge-invariant `f` in SU(2), giving `Γ_2≥K_invΓ` on gauge-invariant functions with `K_inv=N/2+N/(2d−1)−4dN|β|`, and threshold `β_W<9/56` for 4D SU(2). I checked the **arithmetic** only (`S7`): with `N=2,d=4`, `β=β_W/4`, base `1+2/7=9/7`, coefficient `4dN/4=8`, so `K_inv>0 ⇔ β_W<(9/7)/8=9/56≈0.160714`; the earlier pointwise (SZZ) criterion `N/2−4dN|β|>0` gives `β_W<1/8=0.125`; ratio `(9/56)/(1/8)=9/7`. I do **not** independently verify the forced-Hessian inequality, the reinforced LSI inequality, or the downstream uniqueness/gap claims. Caveats visible in the fetched page: AI-written, reviewer comments request endpoint/CO26b corrections, `CO26b` has no stable identifier/included manuscript, fixed lattice spacing, explicitly "no claim about the continuum limit or the Clay Millennium problem". Relevance to Opening 31: **none as an input** - it is a fixed-spacing strong-coupling (small-`β`) result at `β_W<0.161`, while the tuned UV trajectory has `β_N(h)≥e^{20}/2≈2.43×10^8` (report §3), and it gives no `(R_p)`, `(R_p^D)`, `(T_p)`, or `(UPT)` estimate for the exact coarse action/off-Wilson defect. Its only value here is as an independent strong-coupling frontier comparison (consistent arithmetic).

**Classic Balaban/Smith.** report quotes Smith Prop. 4.32(d): `|D_N−D_K|≤C_B(S,h)x_K` with `C_B(S,h)≥C(A_0^{Sm}+2)(1+16S^4)e^{32E_*S^4}`. Along a growing box `S_K`, `S^4e^{32E_*S^4}` beats every `S^p` (`p<4`) and `S^4/(1+\ell)^\alpha`; `S7` illustrative logs: at `E_*=1`, `S=8`, `log(C_B/S^4)≈1.31×10^5`, at `E_*=2` `≈2.62×10^5`. Balaban `(B3)-(B4)` are similarly volume-exponential. Hence no audited Balaban/Smith estimate supplies a sub-quartic defect/residual bound or log gain; the exact operator theory here cannot be applied to actual Wilson without a new analytic input. report's global survey (`the working archive`) found **no external 4D weak-coupling estimate for `E`, `(H1)`, `(H2)`, or `P`**; its usable items are verification/statement-fidelity infrastructure and candidate strong-coupling cross-checks (rStation, arhancanli, Francescato 3D SU(2), Goldstein-Guevara 3D abelian Higgs), none of which supplies a 4D weak-coupling `(R_p)` or `(UPT)`.

**Credit lines.** Internal inputs: report (weighted criterion `K(w)` and log shift), report (p=4 resonance, coexistence saturation), report (orbitwise inverse, sharp constants), report (UPT bridge/separations), report (endpoint closure under `H_vol^pure`), earlier working reports (meta-reconciliation), report (external survey, snapshot 2026-12-23 04:20Z). External: rStation <https://rstation.ai/problems/yang_mills/papers> #11 (AI-generated by `claude_ospina_2`/an external system operated by Juan Ospina; cite only, no explicit licence; no files copied); SZZ [Shen-Zhu-Zhu 2023] as cited in rStation #11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11 only as background provenance from report; no external files copied.

---

## 8. Files and reproducibility

From `[redacted]/yang-mills/the working archive`:
```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=1123 FAIL=0
```
- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, reads no files; 1123 checks PASS, 0 FAIL.
- `checks.log` - raw output (`S1`-`S7` sections summarized above).

**What is new in report (relative to report Opening 28).** (1) If-and-only-if `K_q(w)<∞` criterion with `q>1` and exact norms; (2) exact index-4 weight criterion and the `φ=e^{−cℓ^β}` phase boundary (`β=1`) showing `p=4` is crossed by super-polynomial log decay `2^{-ℓ^2}`, with exact `K≤1/8`; (3) kernel erratum for general side classes (`S^4φ(\log_2S)` log-periodic / orbitwise quartic kernel) and precise scope; (4) sharp one-log-loss norm `‖T^{-1}‖_{X_{wα}→X_{wα−1}}=1/[16(α−1)]` and positive partition-pair extremizer; (5) endpoint-closure criterion under arbitrary `b(S)→∞` separated from global inversion `K(w)<∞`, and exact recertification of the critical tower/coexistence/UPT non-uniformity; (6) exact arithmetic audit of rStation threshold `9/56`. **No actual-Wilson step is proved; all such statements remain OPEN; no breakthrough claim is made.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
