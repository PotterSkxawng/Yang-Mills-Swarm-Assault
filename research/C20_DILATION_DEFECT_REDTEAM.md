# Dilation Defect, Log-Loss Norm, Positive Towers, and the `(UPT)` Bridge - C20 X1 Red-Team Report

**Campaign:** C20 (dilation defect, `(UPT)`, `(CB0)/(CB1)`, positive towers), role X1 adversarial/red-team.
**Date:** 2026-12-23.
**Deliverables:** this report; pure-stdlib deterministic checks `checks.py` → `checks.log` (**416 PASS / 0 FAIL**, reads no files).
**Status of actual 4D SU(2) Wilson problem:** `OPEN`; no breakthrough result is claimed and no Clay implication. All operator/tower/partition results below are exact algebra, exact functional analysis on weighted dyadic-orbit spaces, or abstract positive-partition counterexamples unless explicitly stated otherwise.

---

## 0. Verdict at a glance

1. **Confirmed core.** The weighted inverse-`T` theorem (`T:X_w→X_w` bijective iff `K(w)<∞`, exact norms `K(w)` and `16+R(w)`), monomial constants `16+2^p`, `1/(16−2^p)`, `p=4` resonance/kernel, one-log loss, exact `K(η)` integrality repair, repaired critical tower, coexistence tower, and exact `(R_0)⇏E`, `(CB0)⇏(R_0)`, `(UCA*)⇏(UPT)` separations survive adversarial audit.
2. **Erratum E1 (counterexample, exact).** report Theorem 2 states `‖T^{-1}‖_{X_{w_α}→X_{w_{α−1}}}=1/[16(α−1)]` for `α>1` and calls it exact. This is **false**. The exact norm is `ζ(α)/16` for every `α>1` (Theorem 1 below, agreeing with report, report, report). Counterexample: `α=2`, `S=1` (`j=0`), `G=w_α` gives ratio `ζ(2)/16=π²/96=0.102808379…`, versus claimed `1/16=0.0625`. More generally `ζ(α)≥1+1/(α−1)>1/(α−1)`. The value `1/[16(α−1)]` is only the limit of the pointwise ratio as `S→∞`; the report proof dropped the positive `(1+ℓ)^{-1}` term at `N=1` (`(1+1/(α−1))/16 > 1/[16(α−1)]`).
3. **Clarification (counterexample).** For `b>1`, `T` is **not** bounded as an operator `X_{w^{(b−1)}}→X_{w^{(b)}}` (single-site spike `ρ_j=w^{(b−1)}_j` at one `j=N` gives ratio `16(N+1)→∞`). The number `16(b−1)` is the sharp asymptotic ratio on the single positive profile `ρ=w^{(b−1)}`; it is not an operator norm. The forward/inverse product `ζ(b)(b−1)>1` is the correct sharp comparison.
4. **Erratum E2 (counterexample, exact).** report summary line 26 gives the inverse as `(T^{-1}g)_j=q^{-4}\sum_{l\ge j}g_l/q^{4l}` and claims `q^{4j}/(j+1)^2` inverts to `q^{4j}/(q^4(j+1))`. Both are wrong: the missing factor is `q^{4j}` (correct: `q^{-4}\sum_{m\ge0}q^{-4m}g_{j+m}=q^{4j}q^{-4}\sum_{l\ge j}q^{-4l}g_l`), and the exact telescoping defect is `q^{4j}/((j+1)(j+2))` (as report line 171 itself states). At `q=2,j=0`, the true inverse of `g_j=16^j/(j+1)^2` at `j=0` is `ζ(2)/16=0.102808…`, not `1/16`.
5. **Erratum E3 (base-`q` modulation).** report item 4 writes `1/(q^4(1−e^{-c}))=1/(q^4−q^{4−c})` for `L_j=e^{-cj}`. The second equality is false for `q≠e`; correct is `1/[q^4(1−e^{-c})]=1/(q^4−q^{4−c/\ln q})`. At `q=2,c=1`: true `0.0988735…`, claimed `1/8=0.125`. At `q=3,c=1`: true `0.0195306…`, claimed `1/54=0.0185185…`. report line 147 already has the correct base-`q` statement; the summary line is the erratum.
6. **Label upgrade E4 (proof, no error).** The phase boundary `φ(ℓ)=e^{-cℓ^β}` in report item 2 is rigorous, not merely `NUMERICAL`: `K<∞` for `β≥1` by superadditivity `(ℓ+i)^β≥ℓ^β+i^β`, and `K=∞` for `0<β<1` because for each fixed `M` the first `M` terms tend to `1` as `ℓ→∞` (so `K_S(w)≥M/16`, `M` arbitrary).
7. **Theorem 2 (orbit-rescaling non-uniformity).** `K(w)` is invariant under multiplying `w` by a positive constant on any single doubling orbit. Hence **any cross-orbit positive tower can be defeated by an admissible `K(w)<∞` weight**: rescaling `w` to be huge on the finitely/countably many tower orbits makes the weighted defect ratio tend to `0` while `K(w)=1/15`. Explicitly, the repaired critical tower (supported on distinct orbits of `3^{19K}`) is defeated by `w^*(3^{19K}2^j)=3^{100K}` (constant along `j`), `w^*=1` otherwise: `K(w^*)=1/15` and the peak residual ratio is `(1/16)3^{-24K}→0`. Therefore only a **single-orbit** tower (the report coexistence tower on `{2^j}`) can refute the entire `K(w)<∞` class. This leaves the critical tower's `p<4` and log-improved violations intact and sharpens its scope.
8. **Theorem 3 (one positive log tower defeats every `R_b`, `b>0`).** The report logarithmic tower at `b=1` is one positive canonical zero-pressure partition family satisfying the defect bound `D_1` with constant `1` and simultaneously violating every same-log residual bound `R_b`, `b>0`: at the peak `(N,K)=(K+1,K)`, `S=2^K3^K`, the ratio to `w^{(b)}` is `(1/16)(K+1)^b(H_{2K+1}−H_K)∼(1/16)(K+1)^b\log 2→∞`; at `j=0` the `b=1` residual has harmonic divergence. For `b>1`, `R_{b−1}` still holds with sharp constant `ζ(b)/16`, realizing the one-log loss positively.
9. **Bridge audit.** `(R_0)⇏E`, `E+(R_3)⇏(R_0)`, `(CB0)⇏(R_0)`, `(UCA*)⇏(UPT)` remain exact abstract separations. `(UPT)⇒(R_0)` requires the wrapping-polymer Lipschitz lemma (not proved from KP axioms; toy-only evidence), and `(UPT)` for the bare tuned Wilson action at `β_K≥e^{20}/2` is outside the known strong-coupling domain and at least as strong as `E`; the constructive replacement is uniform KP control of the RG-evolved terminal action on `n_0,2n_0`. For `(CB1)`, `X≤1/8192` does **not** imply `ψ≤1/4097` (rank-2 spectrum gives `ψ=2.441257×10^{-4}>1/4097`; best universal `ψ<1/4096`). Any `ψ`-telescope that substitutes `X+ε≤1/8192` for `ψ+ε≤1/4097` is invalid unless an independent `X`-route is proved; use `1/4096` on conversion or keep the routes separate.
10. **Actual-Wilson bottom line.** No actual 4D SU(2) Wilson `(R_p)` (`p<4` or log), `(R_0)`, `(T_p)`, `(UPT)`, `(CB0)`, `(CB1)`, seed `E`, or mass gap is proved. The corrections are to the exact operator/tower/bridge layer, not to Wilson.

---

## 1. Exact log-loss norm theorem and the report erratum

On a one-sided dyadic ray `S_j=2^j` put `(Tf)_j=16f_j−f_{j+1}` and, for `b>0`,
\[
w^{(b)}_j:=\frac{16^j}{(j+1)^b},\qquad X_{w^{(b)}}=\{f:\|f\|_{w^{(b)}}=\sup_{j\ge0}|f_j|/w^{(b)}_j<\infty\}.
\]

> **Theorem 1 (exact cross-log norm).** For every `b>1`:
> \[
> \|T^{-1}\|_{X_{w^{(b)}}\to X_{w^{(b-1)}}}=\frac{\zeta(b)}{16},
> \]
> attained by `g=w^{(b)}` at `j=0`. For every `b>0`, `K(w^{(b)})=∞` and `T` is injective (trivial kernel on the ray) but not surjective on `X_{w^{(b)}}`; the same-weight inverse is unbounded.

**Proof.** For `g∈X_{w^{(b)}}` the canonical inverse is `(T^{-1}g)_j=\sum_{m\ge0}16^{-(m+1)}g_{j+m}` (the boundary term vanishes because `w^{(b)}_{j+m}/16^{j+m}→0`). Hence, with `n=j+1`,
\[
\frac{|(T^{-1}g)_j|}{w^{(b-1)}_j}
\le \|g\|_{w^{(b)}}\frac1{16}n^{b-1}\sum_{k\ge n}\frac1{k^b}
= \|g\|_{w^{(b)}}\frac{h_b(n)}{16},
\qquad h_b(n):=n^{b-1}\sum_{k\ge n}k^{-b}.
\]
Use `k^{-b}=\Gamma(b)^{-1}\int_0^\infty t^{b-1}e^{-kt}\,dt` and substitute `u=nt` (`x=u/n`):
\[
h_b(n)=\frac{1}{\Gamma(b)}\int_0^\infty u^{b-2}e^{-u}\,\varphi(u/n)\,du,
\qquad \varphi(x)=\frac{x}{1-e^{-x}}.
\]
Now `φ` is strictly increasing on `(0,∞)` (since `1−(1+x)e^{-x}>0` for `x>0`) with `φ(0+)=1`. Therefore `h_b(n)` strictly decreases in `n`, with `h_b(1)=ζ(b)` and `lim_{n→∞}h_b(n)=\Gamma(b-1)/\Gamma(b)=1/(b-1)`. Thus the supremum is `h_b(1)/16=ζ(b)/16`, attained at `j=0` by `g=w^{(b)}` (whose inverse is canonical). The same-weight claims follow from `K_j(w^{(b)})=(1/16)\sum_{m\ge0}((j+1)/(j+1+m))^b≥(j+1)/(16(b-1))→∞` for `b>1` (and divergence at `j=0` for `b≤1`); kernel triviality and non-surjectivity are as in report Theorem 3. ∎

**Corollary (E1 certificate).** At `b=2`, `h_2(1)=ζ(2)=π²/6`, so the norm is `π²/96=0.102808379…`, while report claims `1/16=0.0625`. The rational certificate is `π>333/106` and exact partial sums plus integral tails give `ζ(2)/16>0.10279>1/16`. At `b=3,4`, `ζ(b)/16=0.0751285…, 0.0676452…`, all `>1/[16(b−1)]`.

**Forward-profile constant (not an operator norm).** For `ρ_j=w^{(b-1)}_j`,
\[
\frac{(Tρ)_j}{w^{(b)}_j}=16(j+1)\Bigl[1-\Bigl(1+\frac1{j+1}\Bigr)^{-(b-1)}\Bigr]\le 16(b-1)\quad(\text{convexity}),
\]
with limit `16(b−1)` as `j→∞`; this is the positive partition pair of report. It is not `‖T‖` between the weighted spaces: the single-site spike `ρ_j=w^{(b−1)}_j` at one `j=N` has `‖ρ‖=1` but `|(Tρ)_N|/w^{(b)}_N=16(N+1)→∞`, so `T` is unbounded `X_{w^{(b-1)}}→X_{w^{(b)}}`. Only the diagonal `X_{w^{(b−1)}}→X_{w^{(b−1)}}` (and the analogous `T: X_{w^{(b)}}→X_{w^{(b)}}` norm `32`) are operator norms.

**Adjudication.** report (`C_*=ζ(2)/16` at `γ=2`), report (Theorem 3, `ζ(b)/16` for all `b>1`), report (`ζ(β)/q^4` for `(α,β)=(1,2)` etc.), and this report agree. report Theorem 2 is the sole outlier and must not be exported.

---

## 2. Weighted inverse-`T` audit

Let `S` be closed under `S↦2S`, `w>0`, `(TF)(S)=16F(S)−F(2S)`, `X_w={F:sup_S|F(S)|/w(S)<∞}`, and
\[
K(w):=\sup_{S}\frac1{16}\sum_{i\ge0}\frac{w(2^iS)}{16^i w(S)},\qquad R(w):=\sup_S\frac{w(2S)}{w(S)}.
\]
The inherited theorem is confirmed: `T` is bounded iff `R(w)<∞` with `‖T‖=16+R(w)` (attained by `(−1)^i w`); `T` is bijective with bounded inverse iff `K(w)<∞`, then `(T^{-1}G)(S)=\sum_{i\ge0}16^{-(i+1)}G(2^iS)` and `‖T^{-1}‖=K(w)` (attained by `G=w`). The injectivity criterion is `inf_i w(2^iS)/16^i=0` on every orbit; when `K(w)=∞` and the weight is not dominated by a sub-quartic geometric tail, `T` fails surjectivity (`G=w` has no preimage in `X_w`). For `p<4`, `w_p=S^p` gives `R=2^p`, `K=1/(16−2^p)`, exact constants `(17,18,20,24)` and `(1/15,1/14,1/12,1/8)`, product `17/15,9/7,5/3,3`. At `p=4`, `ker T` on a general doubling-closed class is `{S^4φ(log_2 S):φ\ 1-periodic bounded}`, orbitwise `span{S^4}`; `p=4` is the unique non-surjective monomial case. For `p>4`, `T` is surjective non-injective with explicit preimage `F=−G/(2^p−16)` for `G=S^p` and quotient norm `1/(2^p−16)`. The tail-domination theorem (`K(w)<∞ ⇔ ∃C<∞,ρ<16: w_{j+m}≤Cρ^m w_j`) and the identity `∪_{K(w)<∞}X_w=∪_{p<4}X_p` are correct; `w_0=1, w_j=16^j·2·2^{-(j−1)^2}` has `R=32>16` yet `K≤5/16<∞`, so the local-ratio test is not necessary. The exact `p=4` harmonic row sums, finite-window inverse matrices (for `q=2,3`), and `w_j=16^j/j!` (`K=e/16`, `‖T‖=32`) and `w_j=16^j e^{-j^2}` (`K=(1/16)\sum e^{-m^2}=0.0866449…`) examples are rechecked in `checks.log`.

---

## 3. Slow variation, base-`q` correction, and phase boundary

- **No slowly varying rescue at `p=4`.** For `w_j=q^{4j}L_j` with `L_{j+m}/L_j→1` for each fixed `m`, each of the first `M+1` summands tends to `1`, so `liminf_j K_j≥(M+1)/q^4`; hence `K=∞`. For `w^{(b)}_j=16^j/(j+1)^b` this gives `K_j≥(j+1)/(16(b−1))→∞` for `b>1`.
- **Base-`q` geometric modulation (E3).** For `L_j=e^{-cj}`, `w_j=q^{4j}e^{-cj}` and
  \[
  K(w)=\frac1{q^4}\sum_{m\ge0}e^{-cm}=\frac{1}{q^4(1-e^{-c})}
  =\frac{1}{q^4-q^{4-c/\ln q}},
  \]
  simply the power weight with `p=4-c/\ln q`. The two exact brackets in `checks.log` separate this from `1/(q^4−q^{4−c})` at `q=2,3,c=1`.
- **Phase boundary for `φ(ℓ)=e^{-cℓ^β}`.** If `β≥1`, superadditivity `(ℓ+i)^β≥ℓ^β+i^β` gives `φ(ℓ+i)/φ(ℓ)≤e^{-ci^β}` and `K≤(1/16)\sum_i e^{-ci^β}<∞`. If `0<β<1`, for every fixed `M` and `i≤M`, `(ℓ+i)^β−ℓ^β→0` as `ℓ→∞`, so the first `M+1` terms tend to `1`, `K_S(w)≥(M+1)/16`, `K=∞`. This makes report item 2 fully rigorous; in particular `w=o(S^4)` is strictly weaker than `K(w)<∞` (super-polynomial log decay can give invertibility), and `p=0` is unique only among monomial powers.
- **Modulation rigidity.** For `P`-periodic `L_j`, weighted averaging over one period gives `sup_j K_j≥1/(q^4−ρ)` with equality iff `L` constant (Perron-Frobenius uniqueness of the positive eigenvector); `R(w)≥ρ` with equality iff `L` constant. For nonincreasing slowly varying `L`, dominated convergence gives `K=1/(q^4−q^p)` exactly; for nondecreasing nonconstant `L`, `K≥` the pure constant with strict inequality (some forward ratio exceeds `1`).

---

## 4. Positive towers: exact audit and new sharpness

All three tower families below are exact positive partition functions in the abstract positive-partition class; none is a local 4D gauge model and none is the Wilson measure.

1. **Critical tower (repaired report).** On `S=2^j3^{19m}`, `j≤0,m≥0`, set `log I_N(S)=(1/16)16^j` if `40m<N`, else `0`; `F_r=0`. Then `D_N(S)=16\log I_N(S)−\log I_N(2S)∈{0,1}` (equals `1` iff `j=0`, `40m<N`), canonical residual is `G_N=\log I_N`, and at `K=40t`, `S_K=3^{19t}`, `x_K=3^{-76t}`: `ρ=1/16`, `D_N−D_K=1`, ratio to `S^p x_K` is `(1/16)3^{19(4−p)t}` (`p=0,1,2,3`), and log-improved ratios grow like `(1/16)(1+19t\log_2 3)^2`. Exact Fraction checks for `N∈{1,39,40,41,80,81}`, `j∈{−3..2}`, `m∈{0,1,2}`, `t=1,2,3`, `p=0..3`.
2. **Coexistence tower.** Exact two-state response `Δ(1)=1−\log\cosh 1=0.566219169516…`, `J=15Δ−\log(1+e^{-2})=8.3663595317…`; with `x_r=L^{-(a−υ)r}`, `L=3,a=2,υ=1/10`, `s_{\max}(4)=59/40`, `S_K=3^{19K/40}`, `S_K^4x_K=1`; every `p<4` minimal constant is `S_K^{4-p}=3^{19(4−p)K/40}→∞`. On the single dyadic orbit `R_K=2^{\lceil19K/40\rceil}`, `w_r=R_r^{-4}`, the positive partition functions `Z_r(S)=e^{F_0S^4}2\cosh(w_rS^4)` are canonical with exact pressure `F_r=F_0+w_r`, satisfy `(R_4)` with `C=1` and `(R_4^D)` with `C=32`, and violate every weighted bound with `K(w)<∞` (report Theorem 4). Exact exponent arithmetic verified; `Δ>1/2` proved via rational `e` bounds `(cosh 1)^2<e`.
3. **Logarithmic tower (report Prop. 4 at `b=1`).** On `S=2^j3^k` (`j≥0,k≥1`), `J_k=2k`, `δ_j=16^j/(j+1)` (`0≤j≤J_k`), `ρ^{(J)}=T^{-1}δ`, set `f_N(2^j3^k)=3^{4k}ρ^{(J_k)}_j1_{k<N}`, `Z_N=e^{f_N}`. Then `Z_N>0`, `F_N=0`, `D_N−D_K` equals `3^{4k}δ_j` on active blocks and `0` otherwise, so `|D_N−D_K|/w^{(1)}(S)≤1`. For pair `(K+1,K)` at `S=2^K3^K`, `ρ_{\rm can}/w^{(b)}(S)=(1/16)(K+1)^b\sum_{m=0}^K(K+1+m)^{-1}≥(K+1)^b/32→∞` for **every** `b>0`. This single `b=1` tower therefore satisfies `D_1` with constant `1` while violating every `R_b`, `b>0` (and `R_0` at `j=0` via harmonic divergence). For `b>1`, `R_{b-1}` still holds with sharp `ζ(b)/16`, so the one-log loss is realized by a positive tower, not just linear profiles.

**Tower non-uniformity theorem (Theorem 2 of §0).** Let a tower have nonzero defects only on a family of pairwise non-doubling orbits `O_r` (e.g. `3^{19K}` for distinct `K`). Choose any positive base weight with `K<∞` (e.g. `w=1`, `K=1/15`) and multiply it by `A_r→∞` on `O_r` (constant along each orbit). Since `K_S(w)` depends only on ratios along the orbit, `K(w)` is unchanged (`=1/15`) and the weighted defect ratio at rung `r` is multiplied by `A_r^{-1}→0`. Hence no cross-orbit tower can violate all `K(w)<∞` weights; the report single-orbit coexistence tower is the minimal sharpness witness. The critical tower's `p<4`/monomial/log violations are unaffected (those weights are not constant along the orbit with such growth), but its non-refutation of general `K(w)<∞` weights must be stated.

**Minor audit note.** The report Thm 4 corollary phrase “exact-RG compatibility” is justified only for the algebraic canonical-defect identity `D_N−D_K=Tρ`; the coexistence tower is not shown to be a block-spin RG trajectory and satisfies no nonlinear RG flow relation beyond this algebra and thermodynamic normalization. Public text should say “canonical defect algebra” rather than implying an exact RG map.

---

## 5. Bridge audit: `(UPT)`, `(R_0)`, `E`, `(CB0)`, `(CB1)`

1. **`(UPT)⇒(R_0)⇒E`.** The formal implication uses a wrapping-polymer Lipschitz response `|G_{K,W}(S)−G_K(S)|≤C_{\rm poly}x_K` uniformly in `S`; this is plausible and checked only in a hard-core toy, not derived from the stated KP axioms (report label hardening: `PROOF SKETCH WITH GAPS`). Moreover `(UPT)` for the **bare** tuned Wilson action `A_K^W` at `β_K(h)≥e^{20}/2` demands a `K`-uniform unique-phase KP class on all coarse tori while `β_K→∞`, outside the known strong-coupling domain and at least as strong as `E`. A non-circular constructive bridge should apply uniform KP control to the **RG-evolved terminal/renormalized action** on `n_0,2n_0` (giving `(UCA*)⇒E`) or prove a free-energy-level `(T_p)`; as stated `(UPT)` is not progress on `E`.
2. **Exact abstract separations.** `log Z_r=\log2/15` gives `F_r=0`, `ρ=0`, `(R_0)` with `C_0=0`, but `D=\log2>2/137` (`ln2>1/2+1/8=5/8>2/137`), so `(R_0)⇏E`. The profile `log I_N(3^K)=1/16` for `N≥K+1` (0 off the orbit) gives `E` at `ℓ_0=1` and `(R_3)` with `C=1/16` while violating `(R_0)` for every finite `C_0` once `3^K>17C_0`; zero coarse action on the two `(CB0)` boxes `(2,2,2,1),(2,2,2,2)` plus this profile (boxes sides `≤2` disjoint from `{3^K}`, `K≥1`) gives `(CB0)⇏(R_0)`; the same disjoint-orbit profile satisfies `(UCA*)` on the fixed `n_0,2n_0` tori while failing `(R_0)`, so `(UCA*)⇏(UPT)` (given the fixed scale separation of the definitions).
3. **`(CB0)/(CB1)` threshold audit.** For a positive reflection-positive transfer spectrum with top eigenvalue normalized to `1`, writing `w=Σ_{i≥2}y_i=e^{X_T}−1`, `g(X_T)=2X_T−\log(1+(e^{X_T}−1)^2)≤ψ_T≤2X_T`. At `x=1/8192`: `g(x)≥2x−x²/(1−x/2)²=0.0002441257…>1/4097=0.0002440810…`, exact rational margin `4.469×10^{-8}` (`checks.log F2`). Thus `X_T≤1/8192` does **not** imply `ψ_T≤1/4097`; rank-2 spectrum `(1,e^x−1)` attains `X_T=1/8192` and `ψ_T=2.441257×10^{-4}>1/4097`. Best universal bound is `ψ_T<1/4096` (`2/8192=1/4096`), and `2/8192−1/4097=1/16781312`; conversely `ψ_T≤1/4097` implies `X_T<x_*=0.999816939/8192<1/8192`. Therefore any `(CB1)` proof that states “`ψ+ε_*≤1/4097` (or `X+ε_*≤1/8192`) and `Σ(2ε_{r,1}+ε_{r,2})≤ε_*`” must not substitute the `X` budget into the `ψ` telescope; either run an `X`-level telescope (with its own propagation lemma) or use `ψ+ε_*≤1/4096` when converting from `X`. `(CB0)` propagation to `E` remains conditional on exact block pushforward and a strong-coupling class for the exact non-Wilson coarse action at `β_eff=O(1)`; the exact `β^8` mismatch `8/27` (`19/884736`) rules out a single-`β_eff` Wilson reference.

---

## 6. Consumer bridge

- **C20/report export:** use the corrected log-loss norm `ζ(b)/16` (not `1/[16(b-1)]`), the corrected inverse formula with `q^{4j}` factor and telescoping defect `q^{4j}/((j+1)(j+2))`, and the corrected base-`q` modulation constant. Do not export report Theorem 2 or report line 26/27 wording.
- **Tower scope:** single-orbit coexistence tower is the sharp witness against all `K(w)<∞` weights; critical/log towers are sharp witnesses for power/log weights and endpoint non-closure; cross-orbit towers cannot refute general `K(w)<∞` weights (orbit-rescaling theorem).
- **Existence route:** the only non-circular path from this cluster to `E` is either (a) prove the exact non-Wilson coarse action at `β_eff=O(1)` lies in an explicit KP class giving `X≤1/8192` and gap `b`, or (b) prove `(UCA*)` via a single translation-invariant compatible terminal polymer family on `n_0,2n_0`, or (c) prove a direct one-box trace/gap theorem. `(UPT)` as stated is not a realistic bridge; `(R_0)` alone has no seed; `(CB1)` telescopes require an explicit free-energy comparison budget with the corrected `1/4096`/`1/4097` separation.
- **Statement fidelity:** all empty claims of actual-Wilson progress should remain `OPEN`; all `K(w)`, log-loss, tower and separation statements must be labelled exact operator algebra / abstract positive-partition class.

---

## 7. Reproducibility and final status

`checks.py` is pure Python 3 stdlib, deterministic, reads no files; `python3 checks.py` prints every PASS/FAIL and ends `SUMMARY: PASS=416 FAIL=0` (saved in `checks.log`). Sections: A (log-norm erratum, ζ/π rational brackets, monotonicity), B (power weights, finite-window inverses, `p>4`, spike weight), C (base-`q` erratum, slow variation, phase boundary), D (critical tower exact, orbit rescaling, coexistence exponents), E (logarithmic tower exact and all-`b` divergence), F (`(R_0)⇏E`, CB1 rank-2 rational certificate, `K_η` integrality), G (extra weight examples and inverse-formula erratum).

| Object | Status |
|---|---|
| Exact weighted inverse-`T` criterion/norms; corrected log-loss norm `ζ(b)/16`; base-`q` modulation; phase boundary `β=1`; orbit-rescaling theorem; single log tower defeating all `R_b`; critical/coexistence towers | `PROVED` (exact operator algebra / abstract positive-partition class) |
| report Theorem 2 `1/[16(α−1)]`; report summary inverse formula; report `q^{4−c}` formula; rank-2 `X→ψ` substitution | `COUNTEREXAMPLE` / corrected |
| `(UPT)⇒(R_0)⇒E` formal implication; `(CB0)⇒E`; `(CB1)⇒E` | `PROVED-CONDITIONAL` on named wrapping/KP/block-pushforward inputs; `(UPT)` implication `PROOF SKETCH WITH GAPS` |
| Actual 4D SU(2) Wilson `(R_p)`, `(R_0)`, `(T_p)`, `(UPT)`, `(CB0)`, `(CB1)`, `E`, mass gap, Clay problem | `OPEN` (no top-tier/a candidate result) |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
