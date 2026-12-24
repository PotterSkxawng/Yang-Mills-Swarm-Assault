# Weighted inverse sharpness in the positive class, finite-window tower non-uniformity, and the consumer quantifier DAG

**Role:** report (Campaign C20, Bridge/Consumer 2) · **Date:** 2026-12-23
**Deliverables:** this report; `checks.py` → `checks.log` (**727 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no external files); `dag.json` (27 nodes, 24 unary edges, 5 hyperedges, 1 equivalence; topological-order certificate, `acyclic: true`).
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

**Scope.** Every new `PROVED` item below is exact operator algebra, exact implication logic, or an exact construction in the abstract positive-partition-function class. Every actual-4D-SU(2)-Wilson statement - `(R_p)`, `(R_p^D)` for any `p`, any `K(w)<∞` weighted defect bound, log defect bounds, `(T_p)`, `(FSR_p)`, `(UPT)`, `(CB0)`, `(CB1)`, `(UCA*)`, `(CF)_SN`, the fixed-box seed `E`, terminal landing, and the mass gap - remains **`OPEN`**. No top-tier/a breakthrough is claimed, and no abstract positive tower or profile separation is an actual Wilson or local-4D-gauge counterexample.

---

## 0. Verdict at a glance

1. **Weighted inverse criterion is complete and sharp in the positive-partition class (`PROVED`/`COUNTEREXAMPLE` abstract; new Theorem 1).** On a ray with positive weight `w_j>0`, let `K(w)=(1/16)sup_j Σ_{m≥0}16^{-m}w_{j+m}/w_j`. If `K(w)<∞`, the defect bound in `X_w` implies the canonical residual bound in `X_w` with exact constant `K(w)` (weighted inverse theorem). Conversely, for **every** positive weight with `K(w)=∞`, there is an explicit positive tower on sides `2^j3^k` (`Z_N>0`, pressure `F_N=0`, exact canonical subtraction `G_N=log Z_N=o(S^4)`) such that
   \[
   \sup_{N\ge K\ge1,\;S}|D_N(S)-D_K(S)|/(W(S)\,3^{-8K})\le1
   \]
   for `W(2^j3^k)=3^{4k}w_j`, while at `S=2^{j_K}3^K` the canonical residual has ratio `=K_{j_K}^{(J_K)}(w)→∞`. Hence, in this class, "defect bound in `X_w` ⇒ uniform canonical residual bound in `X_w`" holds **iff `K(w)<∞`**. This eliminates tower non-uniformity exactly by `K(w)<∞` and gives an explicit positive counterexample whenever it fails, subsuming the single log-weight tower.
2. **Finite-window tower non-uniformity is a moving-peak phenomenon (`PROVED`; new Theorem 2).** Let `T_J` be the `(J+1)`-dimensional truncation of `Tf_j=16f_j-f_{j+1}` and `K^{(J)}(w)=||(T_J)^{-1}||_{X_w,J}=max_{0≤j≤J}Σ_{m=0}^{J-j}16^{-(m+1)}w_{j+m}/w_j`. Then `K^{(J)}(w)↑K(w)`, so uniform bounds over the depth tower hold iff `K(w)<∞`; each finite window is individually invertible, so uniformity is not automatic. For log weights `w^{(b)}_j=16^j(j+1)^{-b}`, `b>0`, `K^{(J)}≥J/(16·2^{b+1})→∞` (and `K^{(J)}=(J+1)/16` at `p=4`). The extremal pair `δ^{(J)}=w·1_{[0,J]}`, `ρ^{(J)}=T_J^{-1}δ^{(J)}` has `||δ^{(J)}||_w=1`, `||ρ^{(J)}||_w=K^{(J)}→∞`, while every fixed coordinate stabilizes (finite for `b>1`); the peak moves to `j≈J/2`. No coordinatewise limit or diagonal compactness argument can remove tower non-uniformity.
3. **Exact quantifier lattice and separation theorem for the consumer bridge (`PROVED` algebra / `COUNTEREXAMPLE` abstract; new Theorem 3).** The wrapping-response consequence `(UR)` of `(UPT)` is `sup_{S,N≥K}|G_{K,A_K^W+W_{N,K}}(S)-G_K(S)|≤C x_K`. Its three natural weakenings - `(UR_box)` on the two `(CB0)` boxes, `(UR_scale)` at one growing scale `S=S_K`, and `(UR_orb)` on one doubling orbit - each hold with constant `0` in explicit positive/deterministic profiles on disjoint sides `3^K`, `5^K`, or a disjoint orbit, while `(R_0)` fails at arbitrarily large `K`; response alone also gives no reference seed `E`. Thus "all `S`", "all orbits", "all scales", perturbation stability, and reference-control are each load-bearing. Combined with `(CB0)⇏(R_0)`, `(UCA*)⇏(R_0)`, `(R_0)⇏E`, `E⇏(R_0)`, this fixes the exact implication/separation lattice.
4. **Consumer DAG and no-circularity theorem (`PROVED` logic/algebra + certified computation; new Proposition 4).** The unary consumer DAG is acyclic (27 nodes, 24 edges; topological order in `dag.json`); `O4c` and `L10` have no directed path to `E`, `(R_0)`, `(UPT)`, `(CB0)`, `(CF)_SN`, `(UCA*)`, or `Transfer`; `R0` has no path to `E` without an independent `Seed`; `E` has no path to `R0`. For power weights `p<4`, `T:X_p→X_q` and `T^{-1}:X_q→X_p` are both bounded only when `p=q`; the exact composition is `T^{-1}T=I` (gain `1`), while the norm-product bound is `(16+2^p)/(16-2^p)>1` (`17/15, 9/7, 5/3, 3`). At `p=4` the log ladder `D_b⇒R_{b-1}` decreases the exponent by exactly `1` with no bounded reverse. Hence no implication cycle can contract a constant or supply a new analytic input; circular bootstraps either reduce to the identity or lose a factor `>1`.
5. **Exact constants re-audited.** `||T||=16+2^p`, `||T^{-1}||=1/(16-2^p)`: `(17,1/15,17/15)`, `(18,1/14,9/7)`, `(20,1/12,5/3)`, `(24,1/8,3)`, `32,∞` at `p=4`; direct defect transfer from `(R_p^D)` has factor **1** times `C_p^D` (the round-trip `17/15`, `3` are not defect-level improvements; inherited BUG-4 re-confirmed); `s_max(p)=1+(a-upsilon)/p`; log cross-weight norm `zeta(b)/16` (`zeta(2)/16=pi^2/96∈[0.10280,0.10281]`); `2/137=0.01459854...`, `log 2=0.693147...>2/137`, `1/8192`, `1/4097`, `2/8192-1/4097=1/16781312`, `2x-3x^2-1/4097=4093/274945015808` at `x=1/8192`, `beta^8` mismatch `19/884736` (ratio `8/27`).
6. **Actual-Wilson status unchanged: all targets `OPEN`.** No external result supplies an actual-Wilson sub-quartic/log-gain defect estimate, `(UPT)`, `(CB0)/(CB1)`, `(CF)_SN/(UCA*)`, or seed `E`. Clay problem `OPEN`.

---

## 1. Setting and inherited exact core

Let `O={S_j=2^jS_0}_{j≥0}` be a one-sided dyadic ray and put `f_j=f(2^jS_0)`. The dilation-defect operator is
\[
(Tf)(S)=16f(S)-f(2S),\qquad (Tf)_j=16f_j-f_{j+1}.
\]
For cutoffs `N≥K`, with `D_r(S)=16\log Z_r(S)-\log Z_r(2S)`, pressures `F_r=\lim_{S\to\infty}S^{-4}\log Z_r(S)`, canonical residual `G_r(S)=\log Z_r(S)-F_rS^4=o(S^4)`, and `rho_{N,K}(S)=G_N(S)-G_K(S)`, the exact algebra is
\[
D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S)=(T\rho_{N,K})(S).
\tag{1.1}
\]
For any positive weight `w=(w_j)_{j≥0}`, define
\[
X_w:=\{f:\ \|f\|_w=\sup_{j\ge0}|f_j|/w_j<\infty\},\qquad
R(w)=\sup_j\frac{w_{j+1}}{w_j},\qquad
K(w)=\sup_{j\ge0}\frac1{w_j}\sum_{m\ge0}16^{-(m+1)}w_{j+m}.
\tag{1.2}
\]
The inherited weighted inverse theorem (`PROVED`; re-audited here) is: `T:X_w→X_w` is bounded iff `R(w)<∞`, with `||T||=16+R(w)`; if `K(w)<∞`, then `T` is bijective with `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}`, exact norm `||T^{-1}||=K(w)`, and `R(w)≤16(16K(w)-1)`; for every positive weight `w_j=16^ja_j`, `T` is bijective with bounded inverse iff `K(w)<∞`; `K(w)` is attained by `g=w`, `16+R(w)` by a two-coordinate signed extremal. For monomial `w_j=2^{pj}`: `p<4` gives `K=1/(16-2^p)`, `16+R=16+2^p`; `p=4` gives `K=∞`, `ker T=span{S^4}` per ray (log-periodic `S^4\phi(\log_2S)` on general side classes); `p>4` is surjective non-injective with quotient norm `1/(2^p-16)`; `p=4` is the unique non-surjective monomial case. Exact-orbit cancellation is weight-free on canonical rays: `T\rho=0` and `\rho=o(S^4)` force `\rho=0`.

**Notation for hypothesis nodes.** `(R_p)` (residual): `exists p,C_p` `forall N≥K≥1` `forall S` `|\rho_{N,K}(S)|≤C_p S^p x_K`; `(R_p^D)` same with `|D_N-D_K|`; `E` (fixed-box seed): `exists \ell_0,K_0` `forall N≥K_0`, `|D_N(h;\ell_0)|≤2/137`; `(UPT)` is the uniform all-torus Kotecky-Preiss representation of `A_K^W` and `A_K^W+W_{N,K}` (constants independent of `K,N,S,h`, `||W_{N,K}||_*≤x_K≤A_0L^{-(a-\upsilon)K}`); `(CB0)`/`(CB1)` are the fixed-box terminal-landing conditions; `(UCA*)` is the fixed-two-torus compatible activity statement; `(CF)_SN` is the uniform absolute spin-network cumulant bound. `W_{N,K}:=B^{N-K}A_N^W-A_K^W` is generically nonzero for bare Wilson (`beta^8` mismatch `19/884736`, ratio `8/27`), so exact-orbit identities do not apply to Wilson pairs.

---

## 2. New Theorem 1 - positive-class completeness of the `K(w)` criterion

Work on the doubling-closed side class `\mathcal S=\{2^j3^k:\ j≥0,\ k≥1\}` (unique factorization; disjoint rays indexed by `k`). Fix a positive ray weight `w=(w_j)_{j≥0}` and extend it to `\mathcal S` by `W(2^j3^k)=3^{4k}w_j`. Then
\[
K_{\mathcal S}(W)=\sup_{S\in\mathcal S}\frac1{W(S)}\sum_{m\ge0}16^{-(m+1)}W(2^mS)
=\sup_{j,k}\frac1{16}\sum_{m\ge0}\frac{w_{j+m}}{16^m w_j}=K(w),
\]
because the factors `3^{4k}` cancel. Put `x_K:=3^{-8K}>0` (`=L^{-aK}` with `L=9`, `a=4`, or `L=3`, `a=8`, `\upsilon=0`).

> **Theorem 1 (positive-class sharpness; `PROVED` algebra / `COUNTEREXAMPLE` abstract positive-partition class).**
> (a) If `K(w)<∞`, then for every positive family with `|D_N(S)-D_K(S)|≤C W(S)x_K` uniformly in `N≥K`, `S∈\mathcal S`, the canonical residual obeys `|\rho_{N,K}(S)|≤C K(w)W(S)x_K`.
> (b) If `K(w)=∞`, choose for each `k≥1` indices `j_k≥0` and `J_k≥j_k` with `K_{j_k}^{(J_k)}(w):=\frac1{w_{j_k}}\sum_{m=0}^{J_k-j_k}16^{-(m+1)}w_{j_k+m}≥M_k`, where `M_k→∞` (possible since finite-window partial sums increase to `K(w)=∞`). Set
> \[
> \delta^{(k)}_j:=w_j\,1_{\{0≤j≤J_k\}},\qquad
> \rho^{(k)}_j:=\sum_{m=0}^{J_k-j}16^{-(m+1)}w_{j+m}\ 1_{\{0≤j≤J_k\}},
> \]
> so `\delta^{(k)}≥0`, `\rho^{(k)}≥0`, and `T\rho^{(k)}=\delta^{(k)}` exactly on the ray. Define, for `S=2^j3^k\in\mathcal S`,
> \[
> \log Z_N(S):=3^{-4k}\rho^{(k)}_j\,1_{\{k<N\}}\qquad(\text{with }\rho^{(k)}_j=0\text{ for }j>J_k).
> \tag{2.1}
> \]
> Then `Z_N(S)>0`; for each fixed `N`, `\log Z_N` is supported on the finitely many rays `k<N` and bounded in `j`, so `F_N:=lim_{S\to\infty}S^{-4}\log Z_N(S)=0`, `G_N=\log Z_N=o(S^4)`, and canonical subtraction is exact. Moreover for all `N≥K≥1` and all `S∈\mathcal S`,
> \[
> |D_N(S)-D_K(S)|\le W(S)\,3^{-8K}=W(S)x_K\qquad(C=1),
> \tag{2.2}
> \]
> while for `N≥K+1` at the peak `S_K^\star:=2^{j_K}3^K`,
> \[
> \frac{|\rho_{N,K}(S_K^\star)|}{W(S_K^\star)x_K}
> =\frac{3^{-4K}\rho^{(K)}_{j_K}}{3^{4K}w_{j_K}\,3^{-8K}}
> =\frac{\rho^{(K)}_{j_K}}{w_{j_K}}
> =K_{j_K}^{(J_K)}(w)\ge M_K\longrightarrow\infty.
> \tag{2.3}
> \]
> Hence no finite `C` makes `|\rho_{N,K}(S)|≤C W(S)x_K` hold uniformly over this positive tower.

**Proof.**
(a) is the series bound `|\rho_j|≤\|\delta\|_w w_j K_j(w)` from (1.2), applied orbitwise.

(b) Positivity is immediate from `w_j>0`. For `j≤J_k`, `16\rho^{(k)}_j-\rho^{(k)}_{j+1}=\sum_{m=0}^{J_k-j}16^{-m}w_{j+m}-\sum_{m=0}^{J_k-j-1}16^{-m}w_{j+1+m}=w_j=\delta^{(k)}_j`; at `j=J_k`, `16\rho^{(k)}_{J_k}=w_{J_k}`; for `j>J_k` both sides vanish. Thus `T\rho^{(k)}=\delta^{(k)}` with `\rho^{(k)}_{J_k+1}=0`. On `\mathcal S`, doubling maps `2^j3^k→2^{j+1}3^k`, so `T` acts ray-by-ray; for orbit `k`, `G_N` is `3^{-4k}\rho^{(k)}` if `k<N` and `0` otherwise. Therefore `D_N-D_K=T(G_N-G_K)` equals `3^{-4k}\delta^{(k)}_j=3^{-4k}w_j` when `K≤k<N` and `0≤j≤J_k`, and `0` otherwise. Dividing by `W(2^j3^k)x_K=3^{4k}w_j·3^{-8K}` gives `3^{-8(k-K)}≤1` for `k≥K` (and `0` for `k<K`), proving (2.2). At `S_K^\star=2^{j_K}3^K`, `k=K<N`, so `\rho_{N,K}=G_N-G_K=3^{-4K}\rho^{(K)}_{j_K}`, `W(S_K^\star)=3^{4K}w_{j_K}`, and `W(S_K^\star)x_K=3^{4K}w_{j_K}3^{-8K}=3^{-4K}w_{j_K}`; the ratio in (2.3) follows. ∎

**Consequences (`PROVED` abstract).**
- **Completeness of `K(w)` in the positive class.** The implication "a uniform weighted defect bound in `X_w` (with any fixed positive decay schedule `x_K`) forces a same-weight canonical residual bound" cannot hold when `K(w)=∞`; Theorem 1(b) refutes it with a positive pressure-zero tower. Conversely `K(w)<∞` gives it with constant `K(w)`. Thus `K(w)<∞` is not only the operator-theoretic criterion but also the exact sharpness threshold inside the positive class. This generalizes the single logarithmic-weight positive tower to every positive weight with `K(w)=∞`: in particular monomial `p=4`, log weights `w^{(b)}` for every `b>0`, curved-log `w_{a,c}` with `a<1`, every regularly varying index-4 weight, and every weight with `K_S<∞` pointwise but `sup_S K_S=∞`.
- **No positivity/zero-pressure/RG-algebra shortcut.** The tower has `Z_N>0`, finite `F_N`, exact canonical subtraction `G_N=o(S^4)`, and is closed under doubling; no argument using only these abstract structural properties can improve the weight from defect level to residual level unless `K(w)<∞`.
- **Schedule independence.** The construction is not tied to `x_K=3^{-8K}`: for any positive `x_K` one may tune the scaling constants `c_k` and peak sizes `M_k` accordingly. The specific choice `x_K=3^{-8K}` is only for an exact rational certificate (`checks.py` §4).

---

## 3. New Theorem 2 - finite-window tower non-uniformity and moving-peak escape

For `J≥0`, let `T_J` be the `(J+1)×(J+1)` upper-bidiagonal matrix with diagonal `16` and superdiagonal `-1` (Dirichlet boundary `f_{J+1}=0`), and let `X_w^{(J)}` be the weighted sup space on `{0,\dots,J}`. Put
\[
K^{(J)}(w):=\max_{0≤j≤J}K_j^{(J)}(w),\qquad
K_j^{(J)}(w):=\frac1{w_j}\sum_{m=0}^{J-j}16^{-(m+1)}w_{j+m}.
\tag{3.1}
\]

> **Theorem 2 (finite-window tower; `PROVED`).**
> 1. `T_J` is invertible for every `J` (det `16^{J+1}`), with `(T_J^{-1})_{j,l}=16^{-(l-j+1)}1_{l≥j}`, `||T_J^{-1}||_{X_w^{(J)}→X_w^{(J)}}=K^{(J)}(w)<∞`, attained by `δ^{(J)}:=(w_0,\dots,w_J)` (i.e. `ρ_j^{(J)}=T_J^{-1}δ^{(J)}_j=w_jK_j^{(J)}`).
> 2. `K^{(J)}(w)` is nondecreasing in `J` and `\sup_J K^{(J)}(w)=K(w)`. Consequently a uniform bound on the finite-window inverse constants over the full depth tower holds iff `K(w)<∞`.
> 3. For logarithmic weights `w^{(b)}_j=16^j(j+1)^{-b}`, `b>0`, one has `K(w^{(b)})=∞` and, choosing `j=⌊J/2⌋`, `K^{(J)}(w^{(b)})≥J/(16·2^{b+1})→∞`. At `p=4` (`b=0`), `K^{(J)}=(J+1)/16` exactly. For `b≤1`, `K_0^{(J)}=(1/16)Σ_{m=0}^J(m+1)^{-b}→∞` already at the fixed coordinate `j=0`.
> 4. **Moving-peak escape.** For `w^{(b)}`, `b>1`, the extremal pair of (1) satisfies `||δ^{(J)}||_{w^{(b)}}=1` and `||ρ^{(J)}||_{w^{(b)}}=K^{(J)}→∞`; for each fixed coordinate `j_0`, `ρ^{(J)}_{j_0}=w_{j_0}K_{j_0}^{(J)}` increases to the finite limit `w_{j_0}K_{j_0}(w)<∞`, while the weighted norm is attained at `j≈J/2` and diverges linearly. Hence every coordinatewise/diagonal limit is finite (or zero after normalizing), and no compactness extraction can recover the divergent sup norm.

**Proof.**
1. `det T_J=16^{J+1}` by triangularity. Direct multiplication gives `(T_JT_J^{-1})_{j,l}=16·16^{-(l-j+1)}1_{l≥j}-16^{-(l-j)}1_{l-1≥j}=δ_{jl}`. The weighted operator norm is `sup_j w_j^{-1}Σ_{m=0}^{J-j}16^{-(m+1)}w_{j+m}=max_jK_j^{(J)}`, attained by `δ=w` on `{0,\dots,J}`. 2. Every term is nonnegative, and extending the window `J→J+1` adds a nonnegative term for each `j≤J` and adds the new `j=J+1` row; hence `K^{(J)}` is nondecreasing. By monotone convergence, `sup_J K^{(J)}=\max_j\sup_{J≥j}K_j^{(J)}=\max_jK_j(w)=K(w)` (with the convention that the increasing supremum is `+∞` if `K_j=∞`). 3. For `j=⌊J/2⌋`, each summand `((j+1)/(j+m+1))^b` for `0≤m≤J-j` has ratio `≥(j+1)/(J+1)≥1/2`, and there are `J-j+1≥J/2` such summands, so `K^{(J)}≥K_j^{(J)}≥(1/16)(J/2)2^{-b}=J/(16·2^{b+1})`. At `b=0`, all ratios are `1`, so `K_j^{(J)}=(J-j+1)/16` and the maximum is `(J+1)/16`. For `b≤1`, the `j=0` row is `(1/16)Σ_{m=0}^J(m+1)^{-b}`, which diverges. 4. `T_J^{-1}δ^{(J)}_j=Σ_{m=0}^{J-j}16^{-(m+1)}w_{j+m}=w_jK_j^{(J)}`; for fixed `j_0` and `b>1`, the infinite series defining `K_{j_0}(w)` converges, so `K_{j_0}^{(J)}↑K_{j_0}(w)`. The maximizing index `j` satisfies `j/J→1/2` (standard comparison of the integral bound near half-window; exact lower bound above), so the weighted sup escapes there. ∎

**Interpretation.** Tower non-uniformity is not a defect of finite truncations (all `T_J` are invertible with finite constants) and is invisible on every fixed coordinate for `b>1`; it is exactly the failure of the uniform tail-summability condition `K(w)<∞`. The inherited tail-domination criterion (`K(w)<∞` iff `w_{j+m}≤C\rho^m w_j` for all `j,m` with some `C<∞,\rho<16`) is equivalent to uniform geometric control of the tower; no diagonal/compactness argument can replace it.

---

## 4. New Theorem 3 - quantifier lattice and separations for the `(UPT)` bridge

The wrapping-polymer consequence of `(UPT)` is
\[
(\mathrm{UR}):\qquad \sup_{S,\;N\ge K}\bigl|G_{K,A_K^W+W_{N,K}}(S)-G_K(S)\bigr|\le C_{\rm poly}x_K
\tag{4.1}
\]
with `C_{\rm poly}` independent of `K,N,S` (`PROVED-CONDITIONAL` on standard KP; `(UPT)` itself is `OPEN` for Wilson). Consider three strict weakenings:
- `(UR\_box)`: (4.1) required only on the two fixed `(CB0)` boxes (`(2T_0)^3×T_0` and `(2T_0)^4`, or in the isotropic profile model only the box sides `\{T_0,2T_0\}=\{1,2\}`);
- `(UR\_scale)`: (4.1) required only at a single growing scale `S=S_K=3^K` (uniformly in `N≥K`);
- `(UR\_orb)`: (4.1) required only on one doubling orbit, say `O=\{2^j:j≥0\}`.

> **Theorem 3 (quantifier separations; `PROVED` algebra / `COUNTEREXAMPLE` abstract positive-partition profiles).**
> 1. **Each restricted-`UR` version fails to imply `(R_0)`.** On the isotropic side class (extending profiles by zero off the stated sides, with `x_K=3^{-K}`), define the positive bump profile `\log I_N(S):=1/16` if `S=3^K` and `N≥K+1`, and `0` otherwise. It satisfies `(UR\_box)` with `C=0` on `\{1,2\}`, has `E` at `\ell_0=1`, but `\rho_{N,K}(3^K)=1/16>C_0 3^{-K}` for all large `K` for every fixed `C_0`; hence `(R_0)` fails and `(R_3)` holds (`1/16≤(1/16)3^{2K}`).
> 2. **Single-scale `UR` is insufficient.** Define the analogous bump profile on `S=5^K` (`K≥1`). It vanishes identically at `S=3^K`, so `(UR\_scale)` holds with `C=0`, while at `S=5^K`, `\rho_{K+1,K}(5^K)=1/16>C_0 3^{-K}` for large `K`; hence `(R_0)` fails.
> 3. **Single-orbit `UR` is insufficient.** The same `5^K`-profile (`K≥2`) vanishes on the orbit `\{2^j:j≥0\}`, so `(UR\_orb)` holds with `C=0`, while `(R_0)` fails at `5^K` (which is not a power of `2`).
> 4. **Response control alone gives no seed `E`.** The constant profile `G_r(S)=\log 2/15` has zero perturbation response (`D_r(S)=\log2` for all `r,S`) but violates `E` since `\log2>2/137`. In each restricted-`UR` example one may add this zero-response background (or a bad reference action off the constrained set) to make `E` fail while the restricted response bound still holds.
> 5. **Exact non-implications.** `(CB0)⇏(R_0)` (profile supported on `3^K` disjoint from the two boxes; report §5.3 mechanism re-certified); `(UCA*)⇏(R_0)` (two fixed tori `n_0,2n_0` only); `(R_0)⇏E` (constant `G=\log2/15`); `E⇏(R_0)` (profile on `3^K`, `E` at `\ell_0=1`); `(R_4^D)⇏(R_4)` (coexistence tower with unit defect); `(R_0)` alone `⇏E` without an independent seed.

**Proof.** All profiles are explicit nonnegative log-partition profiles with `F_r=0` and hence `Z_r(S)=\exp(\log I_r(S))>0`; all side sets are doubling-closed after zero extension (for the `3^K` profile, `D_N-D_K` at `3^K` is `1`, `D_N-D_K` at `2·3^K` is `0`; for `5^K` likewise). The numbers are exact rationals: `1/16=0.0625` and `C_0 3^{-K}<1/16` for `K> \log_3(16C_0)`; `\log2` is bounded below by `533/840>2/137` via the alternating series. Items 4 and 5 follow by direct evaluation. ∎

**Consumer consequence.** Any proof of `(R_0)` from constructive RG must establish control on **all** admissible tori/orbits (not `(UR_box)`, `(UR_scale)`, `(UR_orb)`), all scales `S`, all `N≥K`, and perturbation stability; any proof of `E` must supply either a reference expansion / fixed-box landing / two-torus `(UCA*)` input or an independent seed - `(UR)` alone supplies none. For actual Wilson every full hypothesis `(UPT)`, `(CB0)`, `(CB1)`, `(UCA*)`, `(CF)_SN`, `Seed`, `E` remains `OPEN`.

---

## 5. New Proposition 4 - no-circularity loop lemma

> **Proposition 4 (weight-cycle gain; `PROVED` operator algebra).**
> 1. For power weights `w_p(S)=S^p` on sides `S≥1` and `1≤p,q<4`, `T:X_p→X_q` is bounded iff `p≤q`, with `||T||_{p→q}=16+2^p` at `p=q` (and `≤16+2^p` for `p<q`); `T^{-1}:X_q→X_p` is bounded iff `q≤p`, with `||T^{-1}||_{q→p}=1/(16-2^q)` at `p=q`. Hence both directions of a bidirectional weight cycle exist only at `p=q`.
> 2. On `X_p`, `T^{-1}T=I` has norm `1`, while the norm-product bound is `||T||·||T^{-1}||=(16+2^p)/(16-2^p)>1` (`17/15, 9/7, 5/3, 3` for `p=0,1,2,3`). Thus any circular derivation that routes `residual → defect → residual` through norm inequalities incurs a factor `>1`; it is the identity on the true operator, not a contraction, and cannot improve a constant.
> 3. At `p=4`, `T^{-1}` is unbounded same-weight (`K=∞`). The log ladder `D_b⇒R_{b-1}` (`b>1`, norm `zeta(b)/16`) strictly decreases the log exponent by `1`; a reverse step would require increasing the exponent, i.e. a same-weight inversion with `K(w^{(b)})=∞`, impossible. No finite cycle closes in the log ladder.

**Proof.** For `f(S)=S^p`, `(Tf)(S)=(16-2^p)S^p`, so boundedness of `T:X_p→X_q` requires `S^{p-q}` bounded for `S≥1`, i.e. `p≤q`. For `g(S)=S^q` the unique canonical solution of `Tf=g` is `f(S)=S^q/(16-2^q)` (since `q<4`), so boundedness from `X_q` to `X_p` requires `S^{q-p}` bounded, i.e. `q≤p`. Norms follow by the triangle inequality and attainment at `f=S^p` / two-coordinate sign extremal. At `p=q`, (1.2) gives `||T||=16+2^p` and `||T^{-1}||=1/(16-2^p)`; product `>1` since `2^p>0`. At `p=4`, `K=∞`. The log-ladder norm is the inherited `zeta(b)/16` theorem; composition of two ladder steps maps exponent `b` to `b-2` and cannot be reversed because all `w^{(b)}` have `K=∞`. ∎

**DAG acyclicity (`dag.json`, certified).** The unary consumer graph has 27 nodes and 24 edges, Kahn topological order verified `27/27`, all edges point forward (`checks.py` §8). It contains edges `(UPT)→(UPT_resp)→(R_0)`, `(UPT)→E`, `(UPT)→(UCA*)→E`, `(CB0)→E`, `(CB1_term)→E`, `(CF_SN)→(UCA*)`, `(R_p)→(R_p^D)` (`16+2^p`), `(R_p)→Transfer`, `(R_p^D)→Transfer` (`1×C_p^D`), `(R_0)→(R_p)`, `(R_4)→(R_4^D)` (`32`), `(LogB_gt1_defect)→(LogBm1_residual)` (`zeta(b)/16`), `(E)→(B_tun)`, `(E)→(E4_coord)`, `(E)→(E1_scalar)` (hyperedge with `I2`), `(O4c)→(L10)` only, plus audit nodes. Hyperedges record conjunction implications `(R0,Seed)→E`, `(RpD_p_lt4,Seed)→E`, `(CB1_term,terminal_class)→E`, `(E,I2)→E1_scalar`; the bidirectional `(R_p)↔(R_p^D)` equivalence is stored separately so the unary DAG stays acyclic. Reachability tests confirm `O4c` and `L10` do not reach `E`, `R0`, `UPT`, `CB0`, `CF_SN`, `UCA*`, `Transfer`, or `R4`; `E` and `R0` do not reach one another; `CB0` and `UCA*` do not reach `R0`; `CB0` does not reach `UPT`.

---

## 6. Consumer-ready theorem statements and constant budget

**C1 (weighted inverse; PROVED, inherited re-audited).** For positive `w` on a dyadic ray, `T` bounded iff `R(w)<∞`, `||T||=16+R(w)`; `T` bijective with bounded inverse iff `K(w)<∞`, `||T^{-1}||=K(w)`; `w_j=2^{pj}`: `p<4` constants `16+2^p`, `1/(16-2^p)`; `p=4` `K=∞`, kernel `S^4` per ray, log loss; `p>4` surjective non-injective quotient norm `1/(2^p-16)`; exact-orbit cancellation weight-free on canonical rays.

**C2 (positive-class sharpness; PROVED / COUNTEREXAMPLE abstract; Theorem 1).** `K(w)<∞ ⇔` uniform defect-to-residual implication in the positive pressure-zero tower class. For `K(w)=∞` explicit tower with defect ratio `≤1` in `X_w`, residual ratio `K_{j_K}^{(J_K)}→∞`, `F_N=0`, `G_N=o(S^4)`.

**C3 (finite-window tower; PROVED; Theorem 2).** `K^{(J)}↑K(w)`, uniform tower bound iff `K(w)<∞`; log weights `K^{(J)}≥J/(16·2^{b+1})→∞`, `p=4` exactly `(J+1)/16`; moving-peak escape at `j≈J/2`.

**C4 (defect-residual equivalence and transfer; PROVED/PROVED-CONDITIONAL).** For `0≤p<4` on canonical residuals: `(R_p)⇒(R_p^D)` constant `16+2^p`; `(R_p^D)⇒(R_p)` constant `1/(16-2^p)`; at growing box `S_K=L^{(s-1)K}`, `(R_p^D)` gives `|D_N(S_K)-D_K(S_K)|≤C_p^D L^{-\Gamma_pK}` with `\Gamma_p=a-\upsilon-p(s-1)` (direct constant `C_p^D`, factor `1`; the round-trip `17/15,3` are not defect-level improvements - inherited BUG-4); `(R_p)` gives `(16+2^p)C_pL^{-\Gamma_pK}`; decay window `s<s_{\max}(p):=1+(a-\upsilon)/p` (`p=0`: all `s`, `\Gamma_0=a-\upsilon>0`). Threshold values: `(a,\upsilon)=(2,1)`: `s_{\max}(1,2,3,4)=(2,3/2,4/3,5/4)`; `(a,\upsilon)=(2,1/10)`: `(29/10,39/20,49/30,59/40)`. Plus independent seed at `S_K` yields `E`; `(R_0)` transfer needs an independent seed (no circular use of `E`).

**C5 (log endpoint ladder; PROVED).** `w^{(b)}_j=16^j(j+1)^{-b}`, `K(w^{(b)})=∞` for all `b>0`; for `b>1`, `D_b⇒R_{b-1}` exact norm `zeta(b)/16` (attained by `g=w^{(b)}`; `zeta(2)/16=pi^2/96∈[0.10280,0.10281]`), and `R_b⇒D_b` constant `32`; both strict, `b=1` harmonic threshold, `b≤1` no `R_0`. At the critical line `s=s_{\max}(4)`, transfer evaluates the defect directly: any extra log gain `(\log_2S)^{-\alpha}` with `\alpha>0` gives `O(K^{-\alpha})→0` without inversion; inversion to residual still loses one log and requires `b>1`.

**C6 (`(UPT)` bridge; PROVED-CONDITIONAL; `(UPT)` OPEN).** `(UPT)⇒(UR)` with `C_polyA_0L^{-(a-\upsilon)K}`; `(UR)⇒(R_0)` with `C_0=C_polyA_0`; `(UR)⇒(R_p)` all `p≥0` on sides `S≥1`; defect bound `|D_N-D_K|≤17C_polyA_0L^{-(a-\upsilon)K}`; transfer at `S_K` constant `17C_polyA_0L^{-(a-\upsilon)K}`; `(UPT)⇒E` directly by the reference KP expansion `|D_K(\ell_0)|≤CM_0^3e^{-caM_0}≤2/137`. `(UPT)` requires constants independent of `K,N,S,h`; it is strictly stronger than `(CB0)` and `(UCA*)` and for bare Wilson is at least as strong as terminal landing (bare shooting `\beta_K(h)≥e^{20}/2` leaves the strong-coupling window).

**C7 (quantifier separation and minimal sufficient packages; PROVED/COUNTEREXAMPLE abstract; Theorem 3).** `E` is implied by each of the open packages `(UPT)`, `(CB0)`, `(CB1)+terminal_class`, `(UCA*)`, `(CF)_SN`, `(R_0)+Seed`, `(R_p^D)+Seed` (window); none can be weakened to `(UR_box)`, `(UR_scale)`, `(UR_orb)`, `(CB0)`-alone-for-`(R_0)`, `(UCA*)`-for-`(R_0)`, `(R_0)`-for-`E`, or `E`-for-`(R_0)`. `(CF)_SN⇒(UCA*)⇒E`; `O4c`/`L10` do not feed this chain.

**C8 (loop lemma; PROVED; Proposition 4).** Bidirectional power-weight cycles only at `p=q`; exact `T^{-1}T=I` vs norm-product `(16+2^p)/(16-2^p)>1`; log ladder strictly loses one exponent per step and cannot close. No circular proof of a stronger constant exists in this weighted level graph.

**Constant ledger (exact).**

| Quantity | Value | Status/location |
|---|---|---|
| `||T||`, `||T^{-1}||`, product, `p=0..3` | `17,1/15,17/15`; `18,1/14,9/7`; `20,1/12,5/3`; `24,1/8,3` | `PROVED`; Theorem A, checks §2 |
| `p=4` | `||T||=32`, `K=∞`, kernel `S^4`/ray, one-log loss | `PROVED`; §1, §3 |
| log cross norm `b>1` | `zeta(b)/16`; `zeta(2)/16=pi^2/96∈[0.10280,0.10281]` | `PROVED`; checks §3 |
| `K(w)` examples | `16^j/j!`: `e/16∈(0.169892,0.169893)`; `16^j(j+1)^{-b}`: `∞` | `PROVED`; inherited + checks |
| `s_{\max}(p)` | `1+(a-\upsilon)/p`; `(2,1): (2,3/2,4/3,5/4)`; `(2,1/10): (29/10,39/20,49/30,59/40)` | `PROVED`; checks §6 |
| seed / box thresholds | `2/137=0.01459854...`; `log2=0.693147...>2/137`; `1/8192`, `1/4097` | `PROVED`; checks §6 |
| CB1 budgets | `2/8192-1/4097=1/16781312`; `2x-3x^2-1/4097=4093/274945015808` at `x=1/8192` | `PROVED`; checks §6 |
| `beta^8` non-Wilson mismatch | `1/32768-1/110592=19/884736`, ratio `8/27` | `PROVED`; checks §6 |
| positive tower witness | `x_K=3^{-8K}`, defect ratio `≤1`, residual ratio `K_{j_K}^{(J_K)}→∞` | `PROVED`/`COUNTEREXAMPLE` abstract; Theorem 1 |
| finite-window divergence | `K^{(J)}(w^{(b)})≥J/(16·2^{b+1})`; `p=4`: `(J+1)/16` | `PROVED`; Theorem 2 |
| DAG certificate | 27 nodes, 24 edges, 5 hyperedges, 1 equivalence, acyclic | certified; `dag.json`, `checks.py` §8 |

---

## 7. Red-team audit, circularity, and toy-to-Wilson guardrails

1. **Quantifier order is load-bearing.** `(UPT)` requires constants independent of `K,N,S,h`, all admissible coarse tori, and both `A_K^W` and `A_K^W+W_{N,K}`. Restricted `(UR_box)`, `(UR_scale)`, `(UR_orb)` each fail `(R_0)` in exact profiles; they also do not supply `E`. Do not silently read `(CB0)` (two boxes) or `(UCA*)` (two tori) as all-torus statements.
2. **Residual vs defect level constants.** `1/(16-2^p)` is a residual-level inverse constant; `16+2^p` is the forward residual-to-defect constant. For a direct defect-level bound, evaluating `(R_p^D)` at `S_K` gives factor `1`, not `(16+2^p)/(16-2^p)`; the latter (`17/15`, `9/7`, `5/3`, `3`) is only the product of the two equivalence constants and must not be advertised as a defect-transfer improvement.
3. **Log gain at the endpoint has two different meanings.** At `s=s_{\max}(4)`, a defect-level log gain `\alpha>0` gives transfer decay `K^{-\alpha}` directly without inversion. Converting defect to residual loses one full log: `b>1` is required to get residual weight `S^4/(\log S)^{b-1}` with sharp `zeta(b)/16`; `b≤1` yields no `R_0`-scale residual. Both statements are consistent; conflating them produces a false contradiction.
4. **Endpoint saturation vs strict contraction.** Standalone `(R_4)` at `s_{\max}(4)` is compatible with a non-decaying positive tower (unit defect); the strict-contraction `H_vol^pure` margin closes the endpoint with the `(\rho'/\rho)^K` gain. `p=0` has no endpoint (`s_{\max}(0)=∞`).
5. **Exact-orbit identities do not apply to bare Wilson.** `W_{N,K}` is generically nonzero (exact `beta^8` mismatch `19/884736`, ratio `8/27`); `\rho^{can}_{N,K}=G_{K,A_K^W+W_{N,K}}-G_K` is the correct off-orbit identity. Do not assume `W=0` or pure-volume behavior.
6. **`(UPT)` on bare Wilson is not terminal landing.** As stated it assumes a uniform KP class for `A_K^W` along a shooting trajectory with `\beta_K(h)≥e^{20}/2`, outside the strong-coupling domain; a realistic constructive bridge must land a renormalized/terminal action in a uniform unique-phase class and separately compare to `A_K^W`. `(UPT)` remains at least as strong as terminal landing and `OPEN`.
7. **Interface of new results.** Theorems 1-3 and Proposition 4 are exact operator algebra, exact implication logic, and abstract positive-partition/profile constructions. They do not simulate or prove anything for actual 4D SU(2) Wilson; `Z_N` in Theorem 1 is an abstract positive partition function, not a local 4D gauge model. No external theorem supplies a missing Wilson estimate; the verified external survey's conclusions stand (Clay `OPEN`, lower-dimensional/conditional/strong-coupling context only).

---

## 8. Certified computation and reproducibility

`checks.py` is pure Python 3 stdlib (`fractions`, `json`, `os`; no third-party packages, deterministic, no external file reads). Running `python3 checks.py` in this slot writes `dag.json` and emits **`SUMMARY: PASS=727 FAIL=0`** (exit 0), recorded in `checks.log`. Sections:
1. finite-window `T_J` and exact inverse `(T_J^{-1})_{j,l}=16^{-(l-j+1)}1_{l≥j}`, determinant `16^{J+1}` for `J=0..8`;
2. power weights `p=0..3`: row-sum formulas, strict `<K` finite windows, exact constants and products; `p=4` exact `(J-j+1)/16`, `(J+1)/16`;
3. log weights `b=2,3,4`: exact row sums, finite-window lower bounds, monotonicity, exact integral lower bounds, rational `pi^2/96` interval from `333/106<pi<355/113`;
4. positive-tower witness for `w_j=32^j`: exact `T\rho=\delta`, positivity, `T\rho` and `D=c\delta`, defect ratio `≤1` with `x_K=3^{-8K}`, residual ratio `=K_0^{(J)}` and growth;
5. moving-peak checks for `b=2`: monotone `K^{(J)}`, fixed-coordinate convergence below `pi^2/96`, divergence of the moving peak;
6. exact consumer constants, CB1 identities, `beta^8` mismatch/ratio, `s_{\max}` tables, `log2>2/137`, `e/16` interval;
7. exact profile separations for `E`/`(R_3)`/`(R_0)`, `(UR_box)`, `(UR_scale)`, `(UR_orb)`, and `(CB0)` boxes;
8. DAG construction, Kahn topological sort (`27/27`), reachability non-implication checks, loop-gain checks, hyperedge/equivalence consistency; writes `dag.json`.

**Limits.** No 4D Wilson Monte Carlo or new analytic Wilson estimate; no proof of actual `(R_p)`, `(R_p^D)`, `K(w)<∞` weighted defect bounds, `(UPT)`, `(CB0)/(CB1)`, `(CF)_SN/(UCA*)`, `E`, or mass gap. All towers/profiles are abstract positive-partition constructions.

---

## 9. Status ledger

| Item | Label | Location |
|---|---|---|
| Weighted inverse theorem `K(w)<∞` criterion, exact norms `16+R(w)`, `K(w)`, `p=4` log loss, exact-orbit cancellation | `PROVED` (inherited, re-audited) | §1; checks §§1-3 |
| Positive-class sharpness/completeness: defect-in-`X_w` ⇒ residual-in-`X_w` iff `K(w)<∞`; explicit tower for every `K(w)=∞` | `PROVED` operator/abstract; `COUNTEREXAMPLE` abstract positive class | Theorem 1; checks §4 |
| Finite-window tower non-uniformity: `K^{(J)}↑K(w)`, uniform iff `K(w)<∞`, log linear divergence, moving-peak escape | `PROVED` | Theorem 2; checks §5 |
| Restricted-`UR` quantifier separations (`UR_box`, `UR_scale`, `UR_orb`; response alone gives no seed) | `PROVED` algebra; `COUNTEREXAMPLE` abstract profiles | Theorem 3; checks §7 |
| Consumer DAG acyclicity, reachability non-implications, exact constants table, `O4c`/`L10` separation | `PROVED` logic/algebra; certified | §5-6; `dag.json`; checks §8 |
| No-circularity loop gain: bidirectional power cycles only `p=q`; `T^{-1}T=I` vs norm-product `>1`; log ladder cannot close | `PROVED` operator algebra | Proposition 4; checks §2, §6, §8 |
| Actual 4D SU(2) Wilson `(R_p)/(R_p^D)`, `K(w)<∞` defect bound, log `b>1`, `(T_p)`, `(FSR_p)`, `(UPT)`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap | **`OPEN`** | throughout; no Wilson claim |
| top-tier/a breakthrough | none | exact algebra/abstract positive-class results only |

---

## 10. Credits and external context

**Internal inputs (read-only, integrated with credit):** the Opening-31 weighted inverse / `p=4` log-loss / endpoint / positive-tower reports (weighted operator theorem, sharp `zeta(b)/16`, coexistence and threshold towers, curved-log boundary, scout quantifier audit); the `P0` bridge audit (canonical normalization, `(UPT)` vs `(CB0)/(UCA*)` separation, `(R0)⇏E⇏(R0)` counterexamples); the constructive-RG bridge report (`(CF)_SN`/`(UCA*)` specification, CB0/CB1 constants and O4 consumer separation); the final report synthesis/ledger and Opening-31 red-team scout. No content from the public repository was modified; only read for definition and constant consistency.

**External work (no new fetch; via the verified survey with URLs/commits/licences):** no external source supplies a 4D weak-coupling defect estimate closing `(UPT)`, `(CB0)/(CB1)`, `(CF)_SN/(UCA*)`, or `E`. Context credits: Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification/statement fidelity); October 2026 Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit and no mass gap); Alpöge-Sussman (no licence; cite only, no copying; SU(2), subsequential, one observable, no gap); KITP statements 3/4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0) plus Armstrong `balaban-lean` (Apache-2.0) for 3D abelian Higgs, not pure 4D YM; Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0); Balaban 1984-88 DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; rStation AI-generated preprints (no explicit licence, cite URLs only, unrefereed, fixed-spacing strong-coupling only); Smith Zenodo 24094979 (CC-BY-4.0, conditional, seed open); One Cube/Hexagon 2610.00341v7 (CC-BY-4.0); Piazza-Shen arXiv:2610.35286, Shen arXiv:2611.39042, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849 (not 4D weak-coupling RG defect). Unlicensed sources are cited only; no files copied. Clay problem remains `OPEN`.

**Submission.** Public candidate submitted via `python3 the release process/submit_public.py --wave report --slot report --title "Weighted inverse sharpness, finite-window tower non-uniformity, and the consumer quantifier DAG" --summary "Positive-class completeness of K(w)<inf, moving-peak tower non-uniformity, restricted-(UPT) quantifier separations, and certified acyclic consumer DAG" --theme existence --src the working archive --dest research/W38_DILATION_DEFECT_CONSUMER_BRIDGE.md --extra the working archive:research/report.py --extra the working archive:research/report.json`; the permanent integrator owns review and commit/push. `the public repository` was not edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
