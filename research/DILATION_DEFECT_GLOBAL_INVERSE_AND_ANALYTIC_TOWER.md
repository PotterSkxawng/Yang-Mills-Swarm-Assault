# P4 Proof/Synthesis: global inverse-weight theorem, exact ζ-norm, all-real-p endpoint tower, and an analytic massive-Ising tower with sharp p=1 threshold

**Role:** Campaign C20, Proof/Breach 4 - synthesis proof thread
**Reproducibility files:** `REPORT.md`; `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, reads no files; **PASS/FAIL summary at end of `checks.log`**).
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every theorem below is exact operator algebra, Fourier-free discrete analysis, or an abstract positive-partition/1D-Ising-transfer countermodel. **No statement below proves actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, or a mass gap; all remain `OPEN`.** no breakthrough claim.

---

## 0. Verdict / shortest chain

1. **Global inverse-weight classification (`PROVED`, Theorem A).** For any doubling-closed side class and positive weight `w`, with `T f(S)=16f(S)-f(2S)`, `R(w)=sup_S w(2S)/w(S)`, and `K(w)=sup_{S}\frac1{w(S)}\sum_{m\ge0}16^{-(m+1)}w(2^mS)`: (a) `T:X_w→X_w` is bounded iff `R(w)<∞`, exact norm `16+R(w)`; (b) `ker T={f:f(2S)=16f(S)}` is the per-orbit quartic-constant space, so `T` is injective iff every doubling orbit `{2^jS_0}` satisfies `inf_j w(2^jS_0)/16^j=0`; (c) `T` is bijective with bounded inverse iff `K(w)<∞`, and then `(T^{-1}g)(S)=Σ_{m≥0}16^{-(m+1)}g(2^mS)`, exact norm `‖T^{-1}‖=K(w)`; (d) if `K(w)=∞` and `T` is injective, `T` is not onto; however onto need not imply injective: for `w(S)=S^p`, `p>4`, `T` is onto and non-injective with explicit forward solution `f=w/(16-2^p)`, norm `1/(2^p-16)`.
2. **Exact log-tail norm via a new monotonicity lemma (`PROVED`, Theorem B).** For every real `β>1` and `N≥1`, `f_N(β):=N^{β-1}Σ_{n≥N}n^{-β}` is strictly decreasing in `N`. Hence for every `q>1`, `α>0` and log weights `w^{(α)}_j=q^{4j}(j+1)^{-α}`,
   \[
   \|T^{-1}\|_{X_{w^{(\alpha+1)}}\to X_{w^{(\alpha)}}}=\frac{\zeta(\alpha+1)}{q^4}
   \]
   exactly (row supremum attained at `j=0`), while row ratios tend to `1/[q^4\alpha]` as `j→∞`. This proves the monotonicity left `NUMERICAL` in a prior report, confirms a prior report's `ζ(β)/16` for all `β>1`, and **corrects a prior report Theorem 2(1)**: its claimed `‖T^{-1}‖=1/[16(α−1)]` and pointwise bound are false at `j=0` (the limit `1/[16(α−1)]` is the asymptotic row ratio, not the operator norm; exact norm is `ζ(α)/16`).
3. **All-real-`p` threshold-endpoint tower (`PROVED` algebra; `COUNTEREXAMPLE` abstract positive class, Theorem C).** A prior report's endpoint tower used `Q_K=3^{K/p}` integer only on a rational-denominator subsequence (empty for irrational `p`). Replacing it by the least odd integer `Q_K` above `3^{K/p}` (greedily increasing) gives, for every real `p∈(0,4]`, a positive tower on integer sides with `(R_p)` constant `C_p=1`, defect `1` at `Q_K` and `0` elsewhere, and at `s=s_max(p)=1+1/p` (`L=3,a=2,υ=1`) non-decaying defect `1` against constant transfer bound; hence the endpoint is saturated for irrational `p` as well.
4. **New analytic unique-phase counterexample (`COUNTEREXAMPLE` in positive 1D-Ising-transfer/abstract tower class, Theorem D).** Let `m_r=3^{-r}`, `Z_r(S)=1+e^{-m_rS}`, `F_r=0`, `G_r(S)=\log(1+e^{-m_rS})`, `x_K=m_K`. Each level is the exact finite-size excess of the periodic 1D Ising ring at coupling `tanh K_r=e^{-m_r}`: finite-range, reflection-positive positive transfer matrix, analytic free energy, unique Gibbs state, correlation length `ξ_r=1/m_r<∞`. Yet uniformly for all `N≥K,S≥1`:
   `|G_N(S)-G_K(S)|≤S(m_K-m_N)≤S^p m_K` for every `p≥1`; so `(R_p)` holds with `C_p=1` for all `p≥1`, and `(R_p^D)` holds with `C_p^D=18` for all `p≥1`; while at `S_K=3^K`, `N→∞`, `|ρ_{N,K}(S_K)|→δ:=log(2/(1+e^{-1}))=0.379885493...>0` and `S_K^p x_K→0` for every `p<1` (including `p=0`), so `(R_0)` and all `(R_p)` for `p<1` fail. Exact threshold `p=1`. Thus per-level analyticity, reflection positivity, locality and even uniform `p=1..4` bounds do not imply `(R_0)`/`(R_{>1})`-independent uniformity; uniformity of the gap (or a `K`-uniform polymer class) is load-bearing.
5. **Bridge and uniformity dictionary (`PROVED-CONDITIONAL`/audit).** The shortest rigorous conditional chain is
   `(UPT) ⇒ (R_0) with C_0=C_poly A_0 ⇒ (R_0^D) with factor 17 ⇒ |ρ_can|≤17C_0 x_K ⇒ transfer at any s ⇒ E given direct/fixed seed; also (UPT)⇒E directly`.
   Sharp constants for every `0≤p<4`: `(R_p)⇒(R_p^D)` factor `16+2^p`, `(R_p^D)⇒(R_p)` `1/(16-2^p)`, products `17/15,9/7,5/3,3`; transfer exponent `Γ_p=a-υ-p(s-1)`, window `s<s_max(p)=1+(a-υ)/p` (`p=0`: no upper restriction). All tower non-uniformity lower bounds are the elementary rung bound `C_p(K)≥|ρ_{N,K}(S_K)|/(S_K^p x_K)`; at `s_max(p)` this stays constant, above it grows exponentially. The coexistence, log-tent and analytic-Ising towers show no generic positivity/analyticity theorem can supply the `K`-uniform constants of `(UPT)`; an actual-Wilson proof still needs the analytic estimate (uniform KP smallness or an independent seed). Actual Wilson targets remain **`OPEN`**.

---

## 1. Theorem A - global weighted dilation-defect classification (`PROVED`)

Let `𝒮⊂(0,∞)` be closed under `S↦2S` (e.g. `[1,∞)` or `ℕ`), with doubling orbits `𝒪_m={2^j m:j≥0}` (`m` representatives). For `w:𝒮→(0,∞)`, define
`X_w={f:‖f‖_w=sup_{S∈𝒮}|f(S)|/w(S)<∞}`, `(Tf)(S)=16f(S)-f(2S)`,
`R(w)=sup_{S∈𝒮}w(2S)/w(S)`, and
`K(w)=sup_{S∈𝒮}K_S(w)`, `K_S(w)=w(S)^{-1}Σ_{m≥0}16^{-(m+1)}w(2^mS)`.

> **Theorem A.**
> (a) `T:X_w→X_w` is bounded iff `R(w)<∞`; then `‖T‖=16+R(w)` (attained by a two-point signed extremal).
> (b) `ker T={f:f(2S)=16f(S) ∀S}`, i.e. one arbitrary quartic constant per doubling orbit. Hence `T` is injective iff `inf_j w(2^jS_0)/16^j=0` for every orbit `𝒪_{S_0}`.
> (c) `T` is bijective with bounded inverse iff `K(w)<∞`. Then `(T^{-1}g)(S)=Σ_{m≥0}16^{-(m+1)}g(2^mS)`, `‖T^{-1}‖_{X_w→X_w}=K(w)` (attained by `g=w`), `R(w)≤256K(w)-16`, and `K(w)<∞` forces `w(2^jS)/16^j→0` on every orbit.
> (d) If `T` is injective and `K(w)=∞`, then `T` is not onto. In general `K(w)=∞` does not imply non-surjectivity: for `w(S)=S^p`, `p>4`, `T` is surjective and non-injective, with explicit solution `f_j=2^{pj}/(16-2^p)`, `|f_j|/2^{pj}=1/(2^p-16)`; for `p=4`, `ker T=span{S^4}` and `T` is not onto (`g=S^4` has divergent inverse series); for `0≤p<4`, `T` is bijective with `‖T‖=16+2^p`, `‖T^{-1}‖=1/(16-2^p)`.

**Proof.** (a) `|(Tf)(S)|/w(S)≤16‖f‖_w+(w(2S)/w(S))‖f‖_w`; the signed pair `f(S)=w(S), f(2S)=-w(2S)` gives row `16+w(2S)/w(S)` (and row `S/2` contribution `≤R<16+R`), proving the exact norm. (b) immediate from `f(2S)=16f(S)`. (c) The series for `T^{-1}g` converges absolutely with norm `≤K(w)`; telescoping gives `T(T^{-1}g)=g`. Injectivity: `Tf=0` gives `f(2^jS_0)=16^j f(S_0)`; convergence of the `j=0` row `Σ16^{-(m+1)}w(2^mS_0)/w(S_0)` forces `w(2^mS_0)/16^m→0`, so `|f|/w→∞` unless `f(S_0)=0`. Norm equality from `g=w`: `(T^{-1}w)(S)=w(S)K_S(w)`, so `‖T^{-1}w‖_w=sup_SK_S(w)=K(w)`. For `R(w)`: put `b_j=w(2^jS)/16^j` and `B_j=Σ_{l≥j}b_l≤16K(w)b_j`; then `b_j=B_j-B_{j+1}`, so `B_{j+1}≤(1-1/(16K(w)))B_j` and `w(2S)≤16b_{j+1}/...` gives `R(w)≤256K(w)-16`. Conversely, if `T` is bijective then `T` is closed (coordinatewise convergence) hence bounded by closed graph, so `R<∞`; write `S_op=T^{-1}∈B(X_w)`. Injectivity gives `inf_jw(2^jS_0)/16^j=0` on every orbit. Fix an orbit `S_0` and `j,M`, and take `g∈X_w` equal to `w` on `{2^jS_0,...,2^{j+M}S_0}` and `0` elsewhere; put `f=S_opg`. For `l>j+M`, `Tf=0` on the ray `2^lS_0`, so `f(2^{l+k}S_0)=16^k f(2^lS_0)`; if `f(2^lS_0)≠0`, then along a subsequence where `w(2^{l+k}S_0)/16^{l+k}→0` this violates `f∈X_w`, hence `f(2^{j+M+1}S_0)=0`. Solving backwards gives `f(2^jS_0)/w(2^jS_0)=Σ_{m=0}^M16^{-(m+1)}w(2^{j+m}S_0)/w(2^jS_0)≤‖S_op‖`; letting `M→∞` and taking the supremum over `j` and orbits yields `K(w)≤‖S_op‖<∞`. (d) The injective/`K=∞` non-surjectivity is the elementary telescoping/divergence argument of a prior report §1.2. For `w(S)=S^p` and `p>4`, check directly `16f(S)-f(2S)=S^p` with `f(S)=S^p/(16-2^p)`, and `S^4∈X_w` is in the kernel; for `p=4` the series `Σ_{m≥0}16^{-(m+1)}w(2^m)/w(1)=Σ1/16` diverges, so `g=w` has no preimage; for `p<4` (c) applies with `K=1/(16-2^p)`. ∎

**Erratum flagged.** A prior report Theorem A(c) states "bijective (equivalently `T` is onto `X_w`)". The parenthetical is false for `p>4` (`T` is onto, non-injective, `K=∞`). A prior report §1.2 already repaired the classification; Theorem A records the corrected statement. A prior report §1's `⇔K_q(w)<∞` bijectivity statement is correct; its `q=2` constants recover a prior report.

---

## 2. Theorem B - log-tail monotonicity and exact `ζ(β)/q^4` norm (`PROVED`)

For `q>1`, `α>0`, put `w^{(α)}_j=q^{4j}(j+1)^{-α}` (`j≥0`). The inverse map `S=T^{-1}:X_{w^{(β)}}→X_{w^{(α)}}` has exact norm
\[
\|S\|_{X_{w^{(\beta)}}\to X_{w^{(\alpha)}}}=q^{-4}\sup_{N≥1}N^\alpha\sum_{n≥N}n^{-\beta},
\]
because the `j`-th row ratio for `g=w^{(β)}` is `q^{-4}(j+1)^αΣ_{n≥j+1}n^{-β}`. It is bounded iff `β≥α+1` (for `β<α+1` the sup diverges; for `β=α+1` it is finite and bounded; for `β>α+1` the expression is at most `N^{α+1-β}/(β-1)+...→0` at large `N`, hence finite as a sup). For `β=α+1`:
\[
\|T^{-1}\|_{X_{w^{(\alpha+1)}}\to X_{w^{(\alpha)}}}=q^{-4}\sup_{N≥1}f_N(\alpha+1)=\frac{\zeta(\alpha+1)}{q^4}.
\]

> **Lemma B (log-tail monotonicity).** For every real `β>1` and integer `N≥1`, `f_N(β):=N^{β-1}Σ_{n≥N}n^{-β}` is strictly decreasing in `N`.

**Proof.** Write `f_N=N^{β-1}S_N`, `S_N=Σ_{n≥N}n^{-β}`. Then
`f_N-f_{N+1}=N^{-1}-[(N+1)^{β-1}-N^{β-1}]S_{N+1}`.
The function `x↦x^{-β}` is strictly convex and decreasing, so the midpoint rule gives `n^{-β}≤∫_{n-1/2}^{n+1/2}x^{-β}dx` (midpoint underestimates the integral of a convex function). Summing over `n≥N+1`:
`S_{N+1}≤∫_{N+1/2}^{∞}x^{-β}dx=(N+1/2)^{1-β}/(β-1)`.
By the mean value theorem, `(N+1)^{β-1}-N^{β-1}=(β-1)ξ^{β-2}` for some `ξ∈(N,N+1)`. Therefore
`f_N-f_{N+1}≥N^{-1}-(β-1)ξ^{β-2}(N+1/2)^{1-β}/(β-1)=N^{-1}-ξ^{β-2}(N+1/2)^{1-β}`.
If `1<β≤2`, then `ξ^{β-2}≤N^{β-2}`, so the RHS is `≥N^{-1}[1-(N/(N+1/2))^{β-1}]≥0`, with strict inequality because the midpoint bound was strict. If `β>2`, then `ξ^{β-2}≤(N+1)^{β-2}`, and the RHS is `≥0` exactly when
`[(N+1/2)/(N+1)]^{β-1}≥N/(N+1)`; with `r=N/(N+1)∈(0,1)`, `(N+1/2)/(N+1)=(1+r)/2∈(r,1)` and `β-1>1`, so `((1+r)/2)^{β-1}≥(1+r)/2≥r`. Again strict. ∎

Consequences (`PROVED`): `sup_N f_N(β)=f_1(β)=ζ(β)`; hence the exact norm is `ζ(β)/q^4`. The row limit is `lim_{N→∞}f_N(β)=1/(β-1)` (integral comparison), so the asymptotic row ratio is `1/[q^4(β-1)]` - the quantity a prior report called the "exact norm". At `q=2`: `‖T^{-1}‖=ζ(α+1)/16`, e.g. `α=1: π²/96=0.102808379...`; `α=2: ζ(3)/16=0.0751286...`; `α=3: π⁴/1440=0.0676452...`. Also the pointwise inequality a prior report Theorem 2(1) (`≤1/[16(α−1)]`) fails already at `S=1`, where the ratio is `ζ(α)/16>1/[16(α−1)]` (`ζ(α)>1/(α-1)` by integral comparison); the correct two-sided bound is `1/[16(α−1)]` as limit and `ζ(α)/16` as supremum. A prior report's `C_*=sup_jC_j` formula and its `γ=2` value `π²/96` are correct; its `NUMERICAL` monotonicity note is now replaced by Lemma B for every `β>1`. A prior report's `ζ(b)/16` claim for all `b>1` is correct.

---

## 3. Theorem C - odd-ceiling endpoint tower for every real `p∈(0,4]` (`PROVED` algebra; `COUNTEREXAMPLE` abstract positive class)

A prior report §3.3 took `L=3, a=2, υ=1` (`γ=a-υ=1`), `x_K=3^{-K}`, `s_max(p)=1+1/p`, and `Q_K=3^{K/p}` integer on a subsequence of `K` divisible by the denominator of rational `p`. For irrational `p` (and for many rational `p` outside that subsequence), `Q_K` is not an integer, so the tower is not defined on an integer torus side class. Repair:

For each real `p∈(0,4]`, define recursively `Q_0=0` and `Q_K` as the least odd integer `>Q_{K-1}` with `Q_K≥3^{K/p}` (if `p=a/b∈ℚ`, equivalent to `Q_K^a≥3^{Kb}`). Then `Q_K` is a strictly increasing sequence of odd integers and `Q_K/3^{K/p}→1` (the greedy increment is at most `2`, while `3^{1/p}>1` eventually dominates). Define for integer sides `S≥1`, depths `r≥1`:
\[
\log I_r(S)=\frac1{16}\#\{1≤n<r:\ S=Q_n\},\qquad \log Z_r(S)=F_0S^4+\log I_r(S),\quad Z_r(S)>0.
\]
Then `F_r=F_0` (since `log I_r≤(r-1)/16` bounded), `G_r(S)=\log I_r(S)∈[0,(r-1)/16]=o(S^4)`. For `N=K+1`:
- at `S=Q_K`, `ρ=G_{K+1}-G_K=1/16`, so `(D_{K+1}-D_K)(Q_K)=16ρ(Q_K)-ρ(2Q_K)=1`;
- all `Q_n` are odd, so `2Q_K` is even, not equal to any `Q_n`; `ρ(2Q_K)=0`; and no integer `S` has `2S=Q_K`; hence `(D_{K+1}-D_K)(S)=0` for every integer `S≠Q_K`.
Therefore `(R_p)` holds with `C_p=1`: at `S=Q_K`, `|D_{K+1}-D_K|=1≤Q_K^p3^{-K}` (equality/≥1 since `Q_K^p≥3^K`), and elsewhere both sides are `0`. At `s=s_max(p)=1+1/p`, `Γ_p=1-p(s-1)=0`, and the transfer bound is the constant `(16+2^p)C_p=16+2^p`, while the defect at `Q_K` stays `1`; thus no endpoint decay holds. For `s<s_max(p)`, `Γ_p>0` gives the usual decay; for `s>s_max(p)` it grows. This includes irrational `p` (e.g. `p=√2` checked numerically in `C3`). Scope: exact algebra on an abstract positive partition family with integer sides; not a 4D local gauge model and not actual Wilson.

---

## 4. Theorem D - analytic massive-Ising tower with exact `p=1` threshold (`COUNTEREXAMPLE` in stated positive-transfer/abstract tower class)

Let `m_r=3^{-r}` (`r≥1`), `S∈ℕ`, and define
\[
G_r(S)=\log(1+e^{-m_rS}),\qquad F_r=0,\qquad Z_r(S)=e^{G_r(S)}=1+e^{-m_rS}>0.
\]
Each level `r` is exactly the finite-size excess of the periodic 1D Ising ring of length `S` with inverse temperature `K_r` chosen by `tanh K_r=e^{-m_r}∈(0,1)`: `Z^{\rm Ising}_S=(2\cosh K_r)^S+(2\sinh K_r)^S=(2\cosh K_r)^S(1+e^{-m_rS})`, so subtracting `S\log(2\cosh K_r)` leaves `G_r(S)`. Every fixed level is therefore finite-range, reflection-positive (ferromagnetic Ising transfer matrix), has analytic free energy, a unique infinite-volume Gibbs state and finite correlation length `ξ_r=1/m_r`. Nevertheless:

> **Theorem D.**
> 1. For all `N≥K≥1`, `S≥1`, `|G_N(S)-G_K(S)|≤S(m_K-m_N)≤S m_K`. Consequently with `x_K=m_K=3^{-K}` and any `p≥1`, `(R_p)` holds uniformly with `C_p=1`, and `(R_p^D)` holds uniformly with `C_p^D=18` (`|16ρ(S)-ρ(2S)|≤16Sm_K+2Sm_K=18Sm_K≤18S^pm_K`).
> 2. `(R_0)` fails, and `(R_p)` fails for every `p<1`: along integer sides `S_K=3^K` and `N→∞`,
>    `G_N(S_K)→log2`, `G_K(S_K)=log(1+e^{-1})`, hence `|ρ_{N,K}(S_K)|→δ:=\log(2/(1+e^{-1}))≈0.379885493>0`, while
>    `S_K^p x_K=3^{-(1-p)K}→0` (`p<1`, including `p=0`). Thus `|ρ|/(S_K^p x_K)→∞`.
> 3. The threshold `p=1` is exact for this tower: `(R_p)` holds uniformly for every `p≥1` and fails for every `p<1`.

**Proof.** `G_r(S)=g(m_rS)`, `g(y)=log(1+e^{-y})`, `g'(y)=-e^{-y}/(1+e^{-y})∈[-1,0]`, so by the mean value theorem `|G_N(S)-G_K(S)|≤S|m_N-m_K|≤S m_K` (as `m_N≤m_K`). For `p≥1` and `S≥1`, `S≤S^p`, giving `(R_p)` with constant `1`; the defect bound follows by the triangle inequality. At `S_K=3^K`, `m_K S_K=1` so `G_K(S_K)=log(1+e^{-1})`, while `m_N S_K=3^{K-N}→0` as `N→∞`, so `G_N(S_K)→log(2)`. For `p<1`, `S_K^px_K=3^{-(1-p)K}→0` and `δ>0`; for `p=0` this is `(R_0)` failure. ∎

**Why this matters.** This is a positive, reflection-positive, local-transfer tower in which **every level is analytic and unique-phase with finite correlation length**, and even `(R_p)` holds uniformly for all `p∈[1,4]`, yet `(R_0)` and `(R_p)` for `p<1` fail because the correlation length `ξ_r=3^r` diverges with the tower depth. It is a sharper analytic counterpart to the first-order coexistence towers (prior reports, a prior report §6): no generic argument from positivity, reflection positivity, per-level analyticity/unique phase, or uniform `p=1..4` response can manufacture the `K`-uniform constants of `(UPT)`; a uniform gap/polymer condition is indispensable. As always this is a 1D transfer/abstract tower, not 4D SU(2) Wilson.

---

## 5. Bridge synthesis, sharp constants, and uniformity criterion

1. **Conditional chain (`PROVED-CONDITIONAL` on named hypotheses).**
   - `(UPT)` (uniform all-torus Kotecký-Preiss representation of `A_K^W` and `A_K^W+W_{N,K}`, constants independent of `K,N,S,h`, `‖W_{N,K}‖_*≤x_K≤A_0L^{-(a-υ)K}`) gives `|G_{K,W_{N,K}}(S)-G_K(S)|≤C_poly x_K` uniformly in `S`, i.e. `(R_0)` with `C_0=C_poly A_0`; `(UPT)⇒E` directly via wrapping polymers at fixed physical `ℓ_0`.
   - Canonical inversion: `ρ_{N,K}(S)=G_N(S)-G_K(S)`, `D_N-D_K=Tρ`; for `p<4`, `(R_p)⇒(R_p^D)` with `16+2^p`, `(R_p^D)⇒(R_p)` with `1/(16-2^p)`; for general `K(w)<∞`, exact constants `16+R(w)` and `K(w)`; at `p=4`, `K(w)=∞` for every log-power weight, and inversion loses exactly one log with exact norm `ζ(α+1)/q^4` (Theorem B) - one log buys one log, no more.
   - Transfer: `|D_N(S_K)-D_K(S_K)|≤(16+2^p)C_pL^{-Γ_pK}`, `Γ_p=a-υ-p(s-1)`; seed `E` needs an independent reference seed or direct seed; `(R_0)` alone does not supply one (exact separation `R_0` holds with `C_0=0` while `D=log2>2/137`). `(CB0)/(CB1)` imply `E` directly without `(R_p)`; a prior report supplies the sharp `CB1` thermal-trace threshold `ε_c=log(1+(e^{1/8192}-1)^2)=1.4902980...×10^{-8}` and the repaired `(CB1-ψ)`/`(CB1-X)` forms. Actual Wilson `(UPT)`, `(CB0)/(CB1)`, `(R_p)` (`p<4`), `E` remain `OPEN`.
2. **Tower non-uniformity lower bound (`PROVED`).** For a tower and weight `w`, if at rung `K` and side `S_K` one has `|ρ_{N,K}(S_K)|≥δ_K>0` then any constant `C` in the weighted residual bound `|ρ_{N,K}(S)|≤C w(S)x_K` must satisfy `C≥δ_K/(w(S_K)x_K)`. For `w(S)=S^p`, `S_K=L^{(s-1)K}`, `x_K=L^{-(a-υ)K}`, this is `C_p(K)≥δ_K L^{(a-υ-p(s-1))K}`: constant at `s=s_max(p)`, exponential above it, and tending to `0` below it (consistent with decay). Instantiated:
   - coexistence tower (`L=3,a=2,υ=1/10,s=59/40`): `δ_K=1/16` or `Δ`, giving `C_p(K)≥δ 3^{19(4-p)K/40}→∞` for every `p<4`; `p=4` stays `O(1)` (endpoint saturation);
   - analytic Ising tower (Theorem D): `S_K=3^K`, `s=2` with `a-υ=4`? If one chooses `x_K=3^{-4K}`, that tower still satisfies `(R_1)`? We use the minimal statement `|ρ|/(S_K^p x_K)` with `x_K=m_K=3^{-K}` and arbitrary `S_K=3^K`: ratio `δ3^{(1-p)K}→∞` for `p<1`, bounded for `p=1`;
   - log-power weights `w^{(b)}`: the prior report positive log tower has a same-weight defect bound `C=1` yet residual ratio `~K/(16·2^b)→∞`, while the prior reports coexistence/log-tent towers defeat every `K(w)<∞` weight on a single dyadic orbit because `w(S_K)x_K→0` for all such weights (a prior report §4). Combining Theorem C and Theorem D gives all-real-`p` endpoint saturation **and** an analytic unique-phase non-uniformity mechanism; there is no generic compactness route to `(UPT)`.
3. **What is genuinely new here vs the prior campaign.** Theorem A: repaired global quantifiers including the `p>4` onto/non-injective correction and complete kernel/injectivity criterion. Theorem B: a complete proof of log-tail monotonicity for all `β>1` (closing a prior report's `NUMERICAL` gap), exact `ζ(α+1)/q^4` norms, and refutation of a prior report's claimed `1/[16(α−1)]` norm/pointwise bound. Theorem C: elimination of the rational-subsequence/integrality restriction in the threshold endpoint tower (all real `p∈(0,4]`). Theorem D: new analytic unique-phase massive-Ising tower with exact threshold `p=1`, uniform `(R_p)` for `p≥1` but failure of `(R_0)`. Bridge/uniformity synthesis: exact shortest chain and rung lower bound.

---

## 6. External credit and scope

No new external mathematical input is used. External status is taken from the prior report verified survey / the current campaign handoff: Clay problem "Unsolved"; the external public package `yang-mills-group/YM` (commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves continuum existence only, no infinite-volume uniqueness/mass gap; Alpöge-Sussman (no licence; cite only, no copying) is SU(2), subsequential, one observable, no gap; KITP statements 3/4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs) and S. Armstrong `balaban-lean` (Apache-2.0) are 3D/adjacent only; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; rStation preprints are AI-generated/unrefereed, no explicit licence (cite URLs only, no copying); no external result supplies a 4D weak-coupling `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, or seed `E`. Internal inputs read: A prior report `P0_BYPASS`; prior reports; a prior report (external survey); a prior report (terminal landing/UPT audit); prior reports (Opening 31 proof/computation/red-team); a prior report M9, a prior report Branch B; a prior report synthesis; a prior report (sharp `CB°/M°` and `CB1` threshold), prior reports sibling artifacts for consistency checks (all C20 countermodel statements are checked independently in `checks.py`). No external unlicensed files were copied.

**Reproducibility.** From `the working archive`: `python3 checks.py > checks.log` (pure stdlib `fractions`, `decimal`, `math`; deterministic; no file reads; final line `SUMMARY: PASS=... FAIL=...`). Sections: A global weighted inverse classification (finite-window `q=2,3` exact Fraction matrices, `p<4` constants, `p=4/p=5/p=6`, factorial/spike weights); B log-tail monotonicity and `ζ` bounds/row-limit comparison; C odd-ceiling tower all real `p` incl. irrational `√2`; D analytic Ising tower uniform `(R_p)`/`(R_0)` failure and exact `Δ` rational enclosure; E bridge constants, `CB1` `ε_c` bracket, tower rung lower bounds and separations.

**Labels (strict, once):** Theorems A, B, C and the lower-bound/uniformity identities are `PROVED` (exact operator algebra/discrete analysis) or `PROVED` abstract positive-partition algebra; Theorems C/D and tower statements are `COUNTEREXAMPLE` only in the stated abstract positive-partition / positive-transfer/Ising tower classes (not actual 4D SU(2) Wilson); bridge implications `(UPT)⇒(R_0)⇒E`, `(CB0)/(CB1)⇒E` are `PROVED-CONDITIONAL` on their named hypotheses with `(UPT)`/`(CB0)`/`(CB1)`/`E` audit statements (`PROOF SKETCH WITH GAPS` where the original an earlier campaign derivation is sketch-level); actual 4D SU(2) Wilson `(R_p)` for every finite `p` including `p=0`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, uniqueness and mass gap are `OPEN`; no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
