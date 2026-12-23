# Principal-box CTL_s: slab free energy, tightness, UV pile-up, and purity sandwich

**Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance (independent method, agreement with B1 lineage)

1. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, `E` remain `OPEN`.** This report proves no 4D Wilson convergence and constructs no actual-SU(2) counterexample along the principal tuning. All new positive statements are exact finite/algebraic identities or abstract positive-transfer/2D-benchmark results.
2. **Agreement with prior exact identities (independent re-derivation).** The isotropic block-spin equivariance of report/report (odd `L` sectorwise; total trace all `L`) is recovered as the isotropic special case of a **general anisotropic straight-path block identity** (Theorem B1 below), and confirmed exactly in 2D `Z_2` Wilson where the transfer eigenvalues are closed-form (`PROVED`; checks S5).
3. **New independent formulation - slab/twisted free energy (`PROVED`).** `(CTL)_s` is reformulated purely in terms of bulk-subtracted twisted torus free energies
   `log Z_torus(k; mT_N) − m log Z_torus(0; T_N) = log(ζ_{k,N}(ms)/Z_{0,N}(s)^m)` (Theorem A1), with the exact centre-character Fourier dictionary. A sharp caveat: convergence of these ratios at all **integer** time multiples `m` is strictly weaker than `(CTL)_s`; fractional/small-time UV control is independent (Theorem E1 counterexample).
4. **New tightness/escape classification (`PROVED`).** If every excited trace is uniformly bounded at every `t>0` (`sup_N L_{e,N}(t)<∞`), the counting measures `μ_N=Σδ_{E_j}` are locally uniformly bounded and admit a subsequence converging to a purely atomic integer-multiplicity limit; along it `(CTL)_s` holds for **all** `t>0`. Failure of `(CTL)_s` under all-`t` bounds is therefore **only oscillation/non-uniqueness of limit spectra**, never a non-atomic limit. Under `(B°)` at one time `s` one gets uniform bounds only for `t≥s`, hence automatic subsequential `(CTL)` control on `[s,∞)` but **no** control on `(0,s)` (Theorem C1, Corollary C2).
5. **New counterexample to replacing all-`t` by integer/box times (`COUNTEREXAMPLE`, abstract positive trace class).** One excited level at `E_N=N` with multiplicity `M_N≈e^{c0 N}` (`c0=0.75`) has `L_N(t)→0` for every fixed `t>c0` (so all integer times, including `s=1`, give `X_N(1)→0`, hence `(B°)` and even `(B_tun)` hold at `s=1`), while `L_N(t)→+∞` for every `0<t<c0` (e.g. `L_N(0.5)≈e^{N/4}→∞`). A free-energy or RG proof checking only integer time extents does **not** establish `(CTL)_s`.
6. **New exact purity-defect sandwich (`PROVED`).** For every positive trace-class contraction with `Z(t)=1+θ(t)` and `P(t)=2log Z(t)−log Z(2t)` (temporal-doubling purity defect), one has **`X(t):=log Z(t) ≤ P(t) ≤ 2 X(t)`**. Hence `(B°)` at `s` (`X≤c=1/8192`) is sandwiched by the single-time purity thresholds: `P(s)≤c ⇒ B°` and `B° ⇒ P(s)≤2c=1/4096`; both endpoints are sharp. The band `(c,2c)` genuinely contains both B°-passing and B°-failing positive spectra (sharp examples in §6).
7. **External threshold audit (`CLAIMED` comparators only).** The temporal-doubling functional in our sandwich is exactly the one-box purity shape; `1/4096=2c` coincides with George's threshold number, while the claimed `0.058` (SYLforge/da Silva/arhancanli) is `475.136×c = 237.568×(2c)` and cannot be a `(B°)` trace threshold at that box: any temporal-doubling defect `≤1/8192` already forces B°, and any B° forces defect `≤1/4096`. `0.058` must be a different bootstrap seed with additional conclusions/constants, not a B° criterion. No licence permits copying arhancanli/rStation/Alpöge text; an external public claim Oct package is Apache-2.0 pin `319ecd5…`.

---

## 1. Exact setting and quoted definitions

Fix `s>0`. Along the principal tuning `ℓ(β_N)=log N+C(h)+o(1)` (`ℓ(β)=β/c1−(51/121)log(1+β/4)`, `c1=11/(3π²)`), `a_N=1/N`; spatial lattice torus side `2T_N`, `T_N=⌊Ns⌋`, temporal layers `T_N`; `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T‖`, `H_{N,s}=−N log R_{N,s}≥0` with centre decomposition `⊕_{e∈Z_2^3}H_{e}`; eigenvalues `E_{e,j}^{(N,s)}` (neutral vacuum `E_{0,0}=0`). For `t>0`:
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}},\quad j_0=1,\ j_{e\ne0}=0;\qquad
Z_{e,N}(t):=L_{e,N}^{(s)}(t)+\delta_{e,0}=\operatorname{Tr}_{\mathcal H_e}R_{N,s}^{tN}.
\]
`(CTL)_s` (`QUOTE` CONTINUUM_HAM Def. 2.2): for every `e` and every `t>0`, `L_{e,N}^{(s)}(t)` converges to a finite limit as `N→∞`. Under `(CTL)_s`, Theorem 2.2 of CONTINUUM_HAM gives ordered extended-real `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}` and the canonical finite-volume Hamiltonian; `(P)` is equivalent to **infinite atoms in every sector** (`QUOTE` Remark 2.2a). `(FV-LIM)(ℓ)` (`QUOTE` RENORMALIZED_SPECTRUM Def. 2.1) is literally the same all-`t`, all-sector trace convergence at fixed physical spatial torus shape `ℓ`, with `Z_{e,N}` replacing `L_{e,N}`: for the cubic shape `ℓ=(2s,2s,2s)`,
\[
(CTL)_s\iff (FV-LIM)((2s,2s,2s)),\qquad Z_{0,N}=1+L_{0,N},\ Z_{e\ne0,N}=L_{e,N}.
\]
`X_N(s):=log Z_{0,N}(s)=log(1+Σ_e L_{e,N}^{(s)}(s))`; `(B°)` at box `s` is `X_N(s)≤c:=1/8192` (eventual `N` or limit), `δ:=e^c−1=1.220777633838×10^{-4}`, `log(1/δ)=9.0108523115`. `(B_tun)` is `∃s>0∃N_0∀N≥N_0: X_N(s)≤c` (`QUOTE` CONTINUUM_HAM (0.4)). All `λ_j:=e^{-E_j}∈(0,1]` because `E_j≥0`.

---

## 2. Independent Method A - slab/twisted free-energy representation

### 2.1 Theorem A1 (centre-character Fourier dictionary; `PROVED`)

Let `C_k` (`k∈Z_2^3`) be the commuting centre-twist unitaries on the spatial Hilbert space, `Π_e=8^{-1}Σ_k(-1)^{e·k}C_k`. Define the twisted normalized traces
\[
\zeta_{k,N}(t):=\operatorname{Tr}\!\bigl(C_k R_{N,s}^{tN}\bigr)
=\sum_{e\in\mathbb Z_2^3}(-1)^{e\cdot k}Z_{e,N}(t),\qquad
Z_{e,N}(t)=\frac18\sum_{k}(-1)^{e\cdot k}\zeta_{k,N}(t).
\tag{2.1}
\]
For integer `m≥1` and `T_N=Ns` (assume integral; floors are `O(1/N)` in `s`), the raw twisted torus partition function `Z^{\rm tor}_{N}(k;mT_N):=Tr(C_k T_{N,s}^{mT_N})` obeys
\[
\log Z^{\rm tor}_{N}(k;mT_N)-m\log Z^{\rm tor}_{N}(0;T_N)
=\log\zeta_{k,N}(ms)-m\log Z_{0,N}(s)
=\log\frac{\zeta_{k,N}(ms)}{Z_{0,N}(s)^m}.
\tag{2.2}
\]
The leading Perron/vacuum factor `λ_1^{mT_N}` cancels identically. Consequently, with `G^{(s)}_{k,N}(t):=log ζ_{k,N}(t)−t log Z_{0,N}(s)`:
\[
(CTL)_s\iff \bigl[X_N(s)\text{ converges finitely}\bigr]\ \wedge\ \bigl[\forall k,\ \forall t>0:\ G^{(s)}_{k,N}(t)\text{ converges}\bigr].
\tag{2.3}
\]
At integer `t=ms`, `G^{(s)}_{k,N}(ms)` is given purely by raw torus partition functions via (2.2). At noninteger `t`, use the positive fractional power `R^{tN}` (analytic interpolation of Laplace traces).

**Proof.** (2.1) is finite characters orthogonality on `Z_2^3`. `T^{mT_N}=λ_1^{mT_N}R^{mT_N}` and `ms=mT_N/N`; divide by `Z_torus(0;T_N)^m=λ_1^{mT_N}Z_{0,N}(s)^m`; take logs. Then `ζ_{k,N}(t)=e^{G+t logZ_0(s)}`: convergence of `X_N(s)=logZ_{0,N}(s)` and all `G` is equivalent to convergence of all `ζ_{k,N}(t)`, and Fourier inversion is equivalent to convergence of all `Z_{e,N}(t)`, i.e. `(CTL)_s`. ∎

**Interpretation.** `(CTL)_s` is exactly convergence of the eight bulk-subtracted twisted slab free energies per unit spatial volume (with one-time normalization `X_N(s)`). This is a partition-function/free-energy formulation rather than a transfer-spectrum formulation; no transfer diagonalization is used beyond defining `R`. It is the natural interface for cluster-expansion, RG or reflection-positivity bounds on torus partition functions.

### 2.2 Theorem A2 (integer-time insufficiency; `COUNTEREXAMPLE`, see §5)

Convergence of `X_N(s)` and of all integer-multiple ratios (2.2) for all `k,m≥1` does **not** imply `(CTL)_s`: the positive spectrum of §5 has `X_N(1)→0` and `ζ_{k,N}(m)→1` for all integer `m≥1`, `k` (all levels neutral), yet `L_{0,N}(0.5)→+∞`. Hence any argument verifying only integer time extents (or only `t≥s`) must add small-time UV control (or analyticity plus uniform bounds on a left neighbourhood) to reach `(CTL)_s`. This is an exact statement-level audit of free-energy routes.

---

## 3. Independent Method B - anisotropic block-spin equivariance and its scope

### 3.1 Theorem B1 (anisotropic straight-path block identity; `PROVED`)

Let `L_0,L_1,L_2,L_3≥1` be block factors (time `0`, space `1,2,3`), and let `A` be any positive gauge-invariant action on the fine periodic four-torus of lattice lengths `(L_1 S_1,L_2 S_2,L_3 S_3; L_0 M)`. Define coarse link variables on the torus `(S_1,S_2,S_3;M)` by
\[
V_{y,\mu}:=\prod_{j=0}^{L_\mu-1}U_{\,L y+j e_\mu,\ \mu}\quad(\mu=0,1,2,3),
\tag{3.1}
\]
with `L y:=(L_1y_1,L_2y_2,L_3y_3,L_0y_0)`, conditional Haar probability `dν_V` on the fibre, and exact coarse action `e^{-(\mathcal B_{L_0,L_1,L_2,L_3}A)(V)}:=\int_{Q_b^{-1}(V)}e^{-A(U)}dν_V(U)`. Then
\[
Z^{\rm tor}_{\rm fine}\bigl((L_iS_i)_{i=1}^3;L_0M;A\bigr)
=Z^{\rm tor}_{\rm coarse}\bigl((S_i)_{i=1}^3;M;\mathcal B_{\mathbf L}A\bigr)\qquad(\forall M\ge1),
\tag{3.2}
\]
and therefore, in the nonzero spectrum of the positive trace-class transfer operators,
\[
\operatorname{spec}_{\ne0}\!\Bigl(T_A^{\rm fine}(L_1S_1,L_2S_2,L_3S_3)^{L_0}\Bigr)
=\operatorname{spec}_{\ne0}\!\Bigl(T_{\mathcal B_{\mathbf L}A}^{\rm coarse}(S_1,S_2,S_3)\Bigr),
\qquad r_i^{\rm coarse}=\bigl(r_i^{\rm fine}\bigr)^{L_0}.
\tag{3.3}
\]
For SU(2) centre flux sectors `e∈Z_2^3`, the coarse flux `e` pulls back to `(L_iL_j e_{ij})`; all three spatial block factors odd preserves the grading sectorwise. Total-trace identities hold for every `L_μ≥1`.

**Proof.** `Q_b` is a surjective compact-group homomorphism; Fubini over the Haar fibres gives (3.2) by definition of pushforward. With periodic time of `M` coarse layers, `Z_coarse(S;M)=Tr T_coarse(S)^M` while fine periodic time of `L_0M` layers is `Tr (T_fine(L S)^{L_0})^M`. Equal power traces for all `M≥1` determine the nonzero eigenvalue multiset via Fredholm determinants. ∎

### 3.2 Corollaries and comparison with B1 / prior reports

- **Isotropic `L_1=L_2=L_3=L_0=L` (`ALL L≥1`).** Theorem B1 reduces to report Theorem 1.1 / report §2.1, independently re-proved in operator/power-trace form: `spec_{≠0}(T_fine(LS)^L)=spec_{≠0}(T_coarse(S))`; for odd `L`, sectorwise invariant; physical energies `E_{e,j}^{(N/L,s)}(\mathcal B_LA)=E_{e,j}^{(N,s)}(A)` and all `L_{e,N}(t)` invariant, giving the exact `(RG-LIM)_s` reformulation of `(CTL)_s` at fixed coarse spacing `1/N_0`. This report agrees with and does not replace that formulation.
- **Spatial-only blocking (`L_0=1`, `L_i=L`) is genuinely different.** Then (3.3) gives **equality** (no power) `spec_{≠0}(T_fine(LS))=spec_{≠0}(T_coarse(S))` at the same temporal spacing `1/N`. Blocking space `K` times leaves the temporal layer cutoff fine (`1/N_K`): the coarse spatial action lives on the anisotropic lattice with spatial spacing `1/N_0` and temporal spacing `1/N_K→0`. So spatial-only blocking does **not** yield a fixed-spacing fixed-`t` formulation; it converts the limit into a long-time/fine-time-step statement. Isotropic blocking is the special choice that removes the temporal cutoff as well.
- **2D `Z_2` exact benchmark (`PROVED`; checks S5).** On an `n×T` torus, with transfer kernel `K(h,h')=Σ_{v∈{±1}^n}e^{βΣ_i h_ih'_iv_iv_{i+1}}` (Walsh-diagonalized; `n=2,3` explicitly checked), one has `X_{n,T}(β)=log(1+(tanhβ)^{nT})` and eigenvalue ratio `r=(tanhβ)^n` (verified to `≤1e-12`). With `tanhβ_c=(tanhβ_f)^{L_spL_t}`:
  `X_{L_spn_c,L_tT_c}(β_f)=X_{n_c,T_c}(β_c)` and `r_c=r_f^{L_t}` (checked for `(L_sp,L_t)=(2,2),(2,3),(3,2),(2,1),(1,2)`), an exact non-trivial anisotropic block identity including even factors. Fixed-`β` escape (`X→0`, `E_1=2N²s|log tanhβ|→∞`) and principal-like `tanhβ_N=e^{-σ/N²}` (`X=log(1+e^{-2σs²})`, `E_1=2σs` exactly; oscillating `σ_N∈{1,2}` fails `(CTL)` at `t=0.5`: `0.367879` vs `0.135335`) are independently confirmed.

---

## 4. Independent Method C - tightness/escape classification for `(CTL)_s` and `(P)`

Let a sector have excited energies `E_{N,j}≥0` (finite multiplicities) and `L_N(t)=Σ_j e^{-tE_{N,j}}` (`j≥j_e`), counting measure `μ_N=Σ_jδ_{E_{N,j}}`.

### 4.1 Theorem C1 (compactness under uniform exponential moments; `PROVED`)

Assume `M(t):=sup_N L_N(t)<∞` for every `t>0`. Then every subsequence of `N` has a further subsequence along which there is a purely atomic Radon measure `ν` on `[0,∞)` with no finite accumulation points, all atoms of positive integer multiplicity, such that for **every** `t>0`
\[
L_N(t)\longrightarrow \int_{[0,\infty)}e^{-tE}\,d\nu(E)<\infty.
\tag{4.1}
\]
In particular `(CTL)_s` holds along that subsequence. If all subsequential limits agree, `(CTL)_s` holds. Under (4.1), the limit is a valid finite-volume spectrum; `(P)` holds iff `ν([0,∞))=∞` (infinitely many atoms).

**Proof.** Fix `t0>0`. For `R>0`, `e^{-t0R}μ_N([0,R])≤L_N(t0)≤M(t0)`, so `μ_N([0,R])≤e^{t0R}M(t0)` uniformly; Helly's selection on compact intervals plus a diagonal over `R∈N` yields a subsequence with `μ_N→ν` vaguely, and the uniform local bound forces integer atoms with no finite accumulation (same portmanteau/finite-interval argument as CONTINUUM_HAM Thm 2.1). For any `t>0` choose `0<t0<t` and `0<t1<t0`. The weighted measures `ρ_N^{t0}:=Σe^{-t0E}δ_E` have total mass `L_N(t0)≤M(t0)` and tails
\[
\rho_N^{t0}(E>R)\le e^{-(t0-t1)R}L_N(t1)\le e^{-(t0-t1)R}M(t1)\to0\quad(R\to\infty),
\tag{4.2}
\]
uniformly in `N`; on compact intervals `e^{-t0E}` is bounded continuous, so `ρ_N^{t0}` converges weakly to `ρ^{t0}` with density `e^{-t0E}ν` and total mass `L(t0)`. Since `e^{-(t-t0)E}` is bounded continuous on `[0,∞)`,
\[
L_N(t)=\int e^{-(t-t0)E}\,dρ_N^{t0}(E)\longrightarrow\int e^{-(t-t0)E}\,dρ^{t0}(E)=\int e^{-tE}\,dν(E).
\tag{4.3}
\]
Passing to a countable sequence `t0↓0` and diagonalizing gives one subsequence working for all rational `t>0`, hence all `t>0` by the same argument. Uniqueness of the Laplace transform of finite measures on `[0,∞)` gives uniqueness of `ν`; infinite atoms ⇔ `(P)` by CONTINUUM_HAM Remark 2.2a. ∎

### 4.2 Quantitative tightness bounds (Corollary C1a; `PROVED`)

For any `0<t1<t0<R` and every `N`:
\[
\mu_N([0,R])\le e^{t1R}L_N(t1),\qquad
\sum_{E>R}e^{-t0E}\le e^{-(t0-t1)R}L_N(t1),
\tag{4.4}
\]
\[
\sum_j E_{N,j}^{\,k}e^{-t0E_{N,j}}\le\Bigl(\frac{k}{e(t0-t1)}\Bigr)^k L_N(t1)\quad(k\ge1).
\tag{4.5}
\]
(Checks S2 verify (4.4)-(4.5) numerically for deterministic spectra.) Thus uniform bounds at any `t1<t0` give tightness of the weighted `t0`-measure and all derivative bounds needed for local uniform convergence of Laplace transforms.

### 4.3 Corollary C2 (single-time B° gives partial compactness only; `PROVED`)

If `sup_N L_N(s)≤M_s<∞` (for example under `(B°)` at time `s`, where `L_N(s)≤δ`), monotonicity gives `sup_N L_N(t)≤M_s` for all `t≥s`. Theorem C1 applied on `t∈[s,∞)` (take `t1=s` for `t0>s`) shows:
- every subsequence has a further subsequence along which `L_{e,N}(t)` converges for all `t≥s` to a valid atomic spectrum;
- on `[s,∞)`, failure of `(CTL)_s` can only be **oscillation between distinct limit spectra**;
- **no uniform bound is obtained for `0<t<s`** (UV side), and `(CTL)_s` can fail there while `(B°)` and `(B_tun)` hold (Theorem E1 below).

### 4.4 Complete failure-mode table for a sequence of positive trace-class spectra

| Mode | Definition / detection | Consequence | Realization |
|---|---|---|---|
| I. Non-escape `(P)` | `(CTL)_s` holds and limit `ν` has infinitely many atoms in every sector | continuum `H^{(s)}` has infinite atoms all sectors; `(P)` true | free massive scalar; 2D SU(2) principal (`QUOTE` report) |
| II. Escape with `(CTL)_s` | limit `ν` has finitely many atoms in some sector (`lim_Rν([0,R])<∞`); ordered levels escape | `(CTL)_s` and all-`t` limits hold but `(P)` fails; vacuum-only possible; `(B°)` can hold vacuously | abstract `E_{N,j}=logN+(j−1)` (`QUOTE`/`PROVED`); 4D SU(2) `β=0` rank one; fixed strong coupling |
| III. Oscillation with all-`t` bounds | `sup_N L_N(t)<∞` ∀t, but subsequential limits differ (Theorem C1) | `(CTL)_s` fails by non-unique atomic limit; every subsequence limit exists | abstract alternating `O(1)` level; 2D tuned `σ_N∈{1,2}` |
| IV. Unbounded trace / tightness loss | `sup_N L_N(t0)=∞` for some `t0>0` | no finite bound at `t0`; local mass or low-energy pile-up; subsequence may diverge | UV multiplicity pile-up Theorem E1; atoms approaching 0 |
| V. UV-only pile-up | bounds hold for `t≥s` but fail on `(0,s)` | `(B°)` at `s`, integer-time and even `(B_tun)` can hold while `(CTL)_s` fails at small `t` | Theorem E1 (`c0=0.75`, `s=1`, fail at `t<0.75`) |

This table is the requested tightness/escape classification: under uniform all-`t` bounds, mode III is the **only** way `(CTL)_s` can fail; single-time `(B°)` controls only modes I-III on `[s,∞)` and leaves V open.

---

## 5. Theorem E1 - UV multiplicity pile-up counterexample (`COUNTEREXAMPLE`, abstract positive spectrum)

Fix `s0=1`, `0<c0<1` (e.g. `c0=0.75`). Let the excited spectrum at cutoff index `N≥4` be one level
\[
E_N=N\quad\text{with multiplicity }M_N:=\lfloor e^{c_0N}\rceil\ge1
\]
(all levels in the neutral sector; all other sectors empty/finite). Then
\[
L_N(t)=M_Ne^{-tN}=\Theta\!\bigl(e^{-(t-c_0)N}\bigr)
\begin{cases}
\to0, & t>c_0,\\
\to1\text{ (bounded)}, & t=c_0,\\
\to+\infty, & 0<t<c_0.
\end{cases}
\tag{5.1}
\]
In particular: for every fixed integer `m≥1`, `L_N(m)→0` (including `t=1`); `X_N(1)=log(1+L_N(1))~e^{-(1-c_0)N}→0≤c`, so `(B°)` at `s=1` and `(B_tun)` hold for all large `N`; the temporal purity defect `P_N(1)=2log(1+L_N(1))−log(1+L_N(2))~2e^{-(1-c_0)N}→0≤c`; and the free-energy ratios (2.2) at all integer multiples `m` converge to `0`. Yet at `t=0.5` (for `c0>0.5`), `L_N(0.5)≈e^{(c_0-0.5)N}→∞`, so `(CTL)_s` fails. Checks S3 (table: `c0=0.75`, `N=4..64`) verify `L_N(0.5)` grows to `8.9×10^6` at `N=64`, `L_N(0.75)→1`, `L_N(1),L_N(2),P_N(1)→0`.

**Positive/positivity-improving realization.** The diagonal normalized operator `R_N=diag(1,e^{-N},…,e^{-N})` (vacuum plus `M_N` copies) is positive trace class with simple top eigenvalue 1 and nonnegative spectrum. Standard rank-one smoothing `R_N^ε=(1−ε)R_N+ε|w⟩⟨w|` with strictly positive unit `w` gives strictly positive (positivity-improving) kernels; choosing `ε_N=e^{-2N}` perturbs eigenvalues by at most `ε_N` and changes `L_N(t)` at fixed `t>0` by `O(ε_NM_Ne^{...})` = `O(e^{-(2-t)N}(e^{c_0N}+1))→0` for `t>0` (e.g. `t=0.5`: `e^{-1.5N}e^{0.75N}→0`), preserving all conclusions. This is an abstract positive transfer family, **not** actual 4D Wilson.

**Consequence.** `(CTL)_s` (indeed any statement requiring all `t>0`, or even any `t<s`) is strictly stronger than `(B°)`, `(B_tun)` and integer-time free-energy convergence. UV control near `t↓0` is an independent necessary input.

---

## 6. Purity-defect sandwich and exact B° threshold pair

### 6.1 Theorem P1 (sandwich; `PROVED`)

Let `R` be a positive trace-class contraction on a separable Hilbert space with normalized eigenvalues `{1}∪{λ_j}_{j≥1}`, `0<λ_j≤1`, and set `Z(t):=Tr R^t=1+θ(t)`, `θ(t)=Σ_jλ_j^t`, `X(t):=log Z(t)`, `P(t):=2log Z(t)−log Z(2t)`. Then for every `t>0`
\[
\boxed{\ X(t)\ \le\ P(t)\ \le\ 2\,X(t)\ },\qquad
P(t)-X(t)=\log\frac{1+\theta(t)}{1+\theta(2t)}\ge0.
\tag{6.1}
\]
Both bounds are sharp and independent of dimension.

**Proof.** Since `0<λ_j≤1`, `θ(2t)=Σλ_j^{2t}≤Σλ_j^t=θ(t)`, so `Z(2t)≤Z(t)`, giving `P≥2logZ(t)−logZ(t)=logZ(t)=X`. Since `Z(2t)≥1`, `P≤2logZ(t)=2X`. Sharpness: many levels each of weight `λ≈1` (energies `≈0`) give `θ(2t)≈θ(t)`, `P≈X`; one or many tiny weights `λ_j→0` with `θ→0` give `θ(2t)≪θ(t)`, `P/X→2`. ∎

**Interpretation.** `P(A)=P(s)=2log Z_torus((2s)^3×s)−log Z_torus((2s)^3×2s)` is the exact **temporal-doubling purity defect** (spatial torus fixed, time doubled); the bulk Perron factor cancels identically in `2logZ(T)−logZ(2T)`. By (6.1), purity defect and thermal excited trace are equivalent up to the sharp universal factor 2. This is the exact statement behind the one-box/purity-bootstrap comparators.

### 6.2 Corollary P2 (sharp B° thresholds for the single-time purity defect; `PROVED`)

At box time `s`, let `θ=θ_N(s)`, `X=log(1+θ)`, `P=P_N(s)=log((1+θ)^2/(1+θ(2s)))` with `θ(2s)∈(0,θ²]` (or `0` in the limit of spread tiny weights; `θ(2s)≤θ²` by positivity of cross terms). Then:
\[
X\le c\ \Longrightarrow\ P\le 2c=\frac1{4096},
\qquad
P\le c=\frac1{8192}\ \Longrightarrow\ X\le c.
\tag{6.2}
\]
Both boundaries are sharp:
- **Approach to `P=2c` at `X=c`:** put `N_l` equal weights `λ=δ/N_l` (energies `s^{-1}log(N_l/δ)≥0`), so `θ=δ`, `X=c`, `θ(2s)=δ²/N_l→0`; then `P=2c−log(1+δ²/N_l)→2c`. Checks S1: `N_l=10,10³,10⁶` give `2c−P=1.49e-9,1.49e-11,1.49e-14`.
- **Approach to `P=c` at `X=c/2`:** spread weight `e^{c/2}−1` similarly over `N_l` levels gives `X→c/2`, `P→c`.
- **The band `(c,2c)` is genuinely ambiguous:** `P=c` exact root of minimum `P_min(θ)=log((1+θ)^2/(1+θ²))` occurs at `θ_s≈6.10389e-5≈δ/2` with `X≈c/2`; at `θ=δ` single level, `X=c` exactly and `P=2.441257220×10^{-4}∈(c,2c)`. Explicit B°-passing example: `X=0.8c` single level gives `P=1.953030×10^{-4}∈(c,2c)`; explicit B°-failing example: `θ=u_b=(δ+u_-)/2=1.22074039×10^{-4}>δ` gives `X=1.22074039×10^{-4}>c` yet `P=2.44133174×10^{-4}<2c`. Here `u_-=(1−√(1−η²))/η` with `η=e^{2c}−1=2.4417043×10^{-4}` is the small root of `2u/(1+u²)=η` (`u_-=1.22085217×10^{-4}=1.00006106δ`; `u_+=8191.0`, `log(1+u_+)=9.010913`). Thus `P≤2c` permits a tiny failure of B° only in `θ∈(δ,u_-]` (relative width `6.1e-5`) with maximal spectral concentration; `θ≥u_+` would give `X≥9.01` (massive failure).

Hence **single-time purity-bootstrap thresholds:** `(B_tun)` implies temporal-doubling defect `≤2c` at the witnessing box; defect `≤c` at one box implies `(B°)` there (and hence is sufficient for `(B_tun)`); the exact boundary is `2c=1/4096`.

### 6.3 Audit of quoted external thresholds (`NUMERICAL` arithmetic; external claims `CLAIMED`)

| Quantity | Value | `×c` | `×(2c)` | Audit note |
|---|---:|---:|---:|---|
| `c` (B° trace threshold; defect sufficient) | `1.220703125e-4` | 1 | 0.5 | exact rational `1/8192` |
| `2c` (defect necessary boundary) | `2.44140625e-4` | 2 | 1 | `=1/4096` |
| George Zenodo 23227070 threshold | `1/4096` | 2 | 1 | numeric coincidence with `2c`; **different functional** `16logZ(n⁴)−logZ((2n)⁴)` (spacetime-volume doubling), not our temporal `b=2logZ(s)−logZ(2s)`; no implication claimed; CC-BY-4.0 |
| SYLforge / da Silva / arhancanli `0.058` | `5.8e-2` | 475.136 | 237.568 | one-box purity seed for a different bootstrap conclusion, **not** a B° threshold; cannot be used as `P≤const⇒B°` at same box |
| arhancanli Lean step-a `1/46` | `2.1739e-2` | 178.09 | 89.04 | one-box test in Lean; claim, internal AI referees; no licence, cite only |
| arhancanli small box `2×4³` defect `0.0445`, valid `b≤0.91` | - | 364.5 | 182.3 | different box/coupling statement; cite only |

All external numbers are quoted from `[internal archive]` (§0, §4.1, §4.2); we did not replay their proofs. **Warning:** if `D_ret(L)=2logZ(L×(2L)³)−logZ((2L)⁴)` is literally the temporal-doubling defect of the box with spatial side `2L` and time `L` (as recorded by report), then on any positive transfer operator Theorem P1 applies verbatim and gives `X≤D_ret≤2X`; the sharp B° threshold at that box would be `c=1/8192`, not `0.058`. The `0.058` seed must therefore be used only through its own stated purity-bootstrap theorem (with its own hypotheses/conclusion), never cited as a B°/(CTL) criterion at the same box. Flagged as an audit mismatch to resolve before any public use.

---

## 7. Relation to `(P)`, `(FV-LIM)`, `(B_tun)` and external comparator audit

- **`(CTL)_s ⇔ (FV-LIM)((2s)^3)`** (`PROVED` dictionary in §1; the vacuum shift `Z_{0}=1+L_0` is the only difference). Under `(CTL)_s`, `(P)` is equivalent to infinite atoms in every sector (`QUOTE`; re-derived in Theorem C1/table I-II). The compactness theorem C1 shows that under uniform all-`t` bounds, non-convergence of `(FV-LIM)` is purely oscillation (mode III); UV/small-`t` bounds are needed to exclude mode V.
- **`(B_tun)`** is single-time `X_N(s)≤c` (`QUOTE`). By Corollary P2 it is sandwiched by single-time `P_N(s)≤c` (sufficient) and `P_N(s)≤2c` (necessary); it is strictly weaker than `(CTL)_s` (Theorem E1). Under `(CTL)_s`, `X_cont(s)<c` implies `(B_tun)` and `X_cont(s)>c` for all `s` disproves it at strict inequality (`QUOTE` CONTINUUM_HAM Thm 4.2).
- **Cohen, “One phase or many?” (2026-11-27)** (`CLAIMED`, not replayed): claimed Lean-checked equivalences inside the an external public claim public hierarchy (one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character-space singleton; condensates as phase differences). These concern **infinite-volume phase uniqueness/clustering** in the an external public claim construction, not finite-box trace convergence or UV tightness for `(CTL)_s`; no quantitative constant or implication for `(P)`/`(FV-LIM)` is supplied. Statement mismatch risk: “one phase” must not be conflated with “one principal box converges”. Cite Alexander Ross Cohen (ORCID 0009-0006-2755-8313), othermindset.com; no licence is asserted by report.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; Wightman QFT from 4D Wilson lattice for every simple compact G; README explicit: no unique infinite-volume limit and no mass gap; KITP 3rd/4th statements). It supplies existence/architecture, **not** `(CTL)_s`, `(P)` or finite-box trace convergence; no input used here.
- **an external public claim November 15 informal continuum construction** (`an external public claim-informal-20261115`, no mass gap) and **arhancanli/yang-mills-mass-gap** (WIP, created 2026-12-22, pushed 2026-12-23, latest `8e419872`; **no LICENSE → cite only, do not copy**; internal AI referees only; threshold `0.058`, Lean step-a `1/46`, small box `2×4³` `b≤0.91`, "mass gap NOT proved"; claimed obstructions `D(n)≥0.35n²`, Higgs `D≥2.30`, `θ=π` `D≥4log(4/3)`, odd topological charge `≥0.34`): `CLAIMED` comparators only; no implication for `(CTL)_s`/`(P)`; threshold mismatch flagged in §6.3.
- **Purity-bootstrap lineage** (`CLAIMED`/external; none replayed here): an external public claim Haldane gap (Sept 24 2026), T. Grover arXiv:2611.07400 (Nov 5 2026), rStation #2/#4/#10/#11/#20 (AI-generated, no explicit licence; cite URLs only), George Zenodo 23227070 (CC-BY-4.0), da Silva Jr Zenodo 25508176 (MIT, 10,172 modules built; seed `D_ret` OPEN), Maloney Zenodo 24628312 (CC-BY-4.0), Rémondière Zenodo 24287758 (CC-BY-4.0), Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, 3D SU(2)), Smith Zenodo 24094979 (CC-BY-4.0), One Cube Hexagon 2610.00341v7 (CC-BY-4.0), v4 Preprints `10.20944/preprints202611.1282.v4`. None proves 4D `(CTL)_s`/`(FV-LIM)`/gap; all remain `OPEN`.
- **Shoal** (`shoal/yang-mills-mass-gap`, issues #8 V-2 and #11 V-5, Apache-2.0 an external public claim LICENSE/NOTICE preserved) and **Alpöge-Sussman** (`ethanwsussman/Yang--Mills-LLM-experiment`, **no licence → cite only, do not copy**, SU(2)-only subsequential one observable, no gap): statement-fidelity/verification context only; no `(CTL)_s` input.

---

## 8. Reproducible checks (`checks.py` → `checks.log`; pure stdlib, deterministic, no file reads)

Run: `cd [internal archive] && python3 checks.py` (writes to stdout; captured in `checks.log`). **Result: `ALL CHECKS PASSED`.** Sections:
- **S0:** constants `c=1/8192`, `2c=1/4096`, `δ=e^c−1=1.220777633838e-4`, `log(1/δ)=9.010852311502`; boundary roots `u_-(2c)=1.22085216995e-4=1.000061056δ`, `u_+(2c)=8190.9999`, `log(1+u_+)=9.0109133`; `P_min(u)=c` roots `u_small=6.103888207e-5≈δ/2`, `u_large=1.6383e4`.
- **S1:** sandwich `X≤P≤2X` on 11 finite spectra/multiplicities; sharp `P/X→2` (single tiny weight) and `P/X→1` (unit-weight levels); spread-`δ` approach `P→2c` (`2c−P=1.49e-14` at `N=10^6`); ambiguity-window examples A (B° passes, `P∈(c,2c)`) and B (B° fails, `P<2c`); boundary `θ=δ` (`X=c`, `P=2.441257e-4`).
- **S2:** local count `μ_N([0,R])≤e^{t1R}L_N(t1)`, tail `Σ_{E>R}e^{-t0E}≤e^{-(t0−t1)R}L_N(t1)`, and derivative bounds `(k/(e(t0−t1)))^k L_N(t1)` for `k=1,2,3` verified on deterministic spectra.
- **S3:** UV pile-up table (`c0=0.75`, `M_N≈e^{0.75N}`): `L(.5)=2.71,7.38,20.1,54.6,403,2981,1.63e5,8.89e6` for `N=4..64`; `L(.75)→1`; `L(1),L(2),P(1)→0`; `X(1)=1.125e-7<c` at `N=64`.
- **S4:** 8-sector `Z_2^3` character Fourier transform and exact rational inversion; bulk-subtracted twisted free-energy identity.
- **S5:** 2D `Z_2` transfer matrix/Walsh eigenvalues for `n=2,3`: `X=log(1+tanh(β)^{nT})` to `≤1e-12`, eigenvalue ratios `1, tanh²β` (n=2) / `1, tanh³β` (n=3); anisotropic block identities `(L_sp,L_t)`; isotropic `L=2,3` total trace; fixed-`β` escape (`X→0`, `E1=24.70,98.81,395.23,1580.93,6323.71`); principal-like exact `X`/`E1` and oscillating-tuning split `0.367879` vs `0.135335`.
- **S6:** external threshold ratios (`0.058/c=475.136`, `0.058/(2c)=237.568`, `1/46`, `0.0445`, `0.91` coupling).

All checks are finite arithmetic/finite-spectrum/2D reduced-model verification; they are not 4D Wilson data.

---

## 9. Ledger and status

| Item | Label | Locator |
|---|---|---|
| Setting, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B°)`, `(B_tun)` definitions and thresholds | `QUOTE` | CONTINUUM_HAM §§0-4; RENORMALIZED_SPECTRUM §2.1; PRINCIPAL_BOX_ATTACK; report §1 |
| Twisted centre-character Fourier dictionary and free-energy identity (2.1)-(2.3) | `PROVED` | §2.1; checks S4 |
| Integer-time convergence insufficient for `(CTL)_s` | `COUNTEREXAMPLE` | Theorem A2/E1, §5; checks S3 |
| Anisotropic straight-path block equivariance (3.1)-(3.3); isotropic report/report case; spatial-only scope | `PROVED` | §3.1-3.2; checks S5 |
| Exact 2D `Z_2` transfer data, anisotropic block identity, fixed-`β` escape, principal/oscillating tuning | `PROVED`/`NUMERICAL` | §3.2; checks S5 |
| Compactness/tightness theorem under uniform all-`t` exponential moments; quantitative bounds; single-time B° partial control | `PROVED` | Theorem C1, C1a, C2 §§4.1-4.3; checks S2 |
| Complete failure-mode table I-V | `PROVED` classification + `COUNTEREXAMPLE` realizations | §4.4, §5 |
| UV multiplicity pile-up `E_N=N`, `M_N≈e^{0.75N}` | `COUNTEREXAMPLE` (abstract positive transfer class, not 4D SU(2)) | §5; checks S3 |
| Purity-defect sandwich `X≤P≤2X`; sharp thresholds `P≤c⇒B°`, `B°⇒P≤2c`; boundary examples | `PROVED` | §6.1-6.2; checks S0-S1 |
| External threshold audit (`0.058`, `1/46`, George `1/4096`, etc.) | `NUMERICAL` audit of `CLAIMED` comparators | §6.3; checks S6 |
| External comparators Cohen / an external public claim Oct / an external public claim Nov / arhancanli / purity lineage / Shoal / Alpöge | `CLAIMED`; no `(CTL)_s` input | §7 |
| Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, `E` | **`OPEN`** | §0, §4.4 |
| Actual 4D SU(2) principal-tuning counterexample | **`OPEN`** (not constructed) | §0 |

**Agreement with B1 lineage.** Independently derived exact identities agree with report / report / CONTINUUM_HAM: isotropic block-spin equivariance, reflection-positivity preservation (quoted), 2D `Z_2`/SU(2) benchmarks, abstract escape/oscillation families, and the `(CTL)_s ⇔ fixed-coarse trace convergence` reformulation. New in this slot: free-energy/twisted dictionary (A1), anisotropic block identity and spatial-only scope (B1), compactness-tightness classification and partial-control corollary (C1-C2), UV pile-up counterexample (E1), purity sandwich and sharp threshold audit (P1-P2). No Tier-1/a candidate result 4D claim is made.

---

## 10. Credit and licence ledger

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5); verification protocol/statement comparison only.
- **an external public claim**, 2026 Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; no uniqueness/gap); `an external public claim-YM-20261028` at `3456e5e`; `an external public claim-informal-20261115` `continuum-yang-mills-theory.pdf`; KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026).
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` - cite only; **no licence file**; do not copy files.
- **A. R. Cohen**, “One phase or many?” (2026-11-27), othermindset.com; claimed Lean equivalences inside an external public claim hierarchy; not replayed; cite only.
- **arhancanli/yang-mills-mass-gap** - WIP, **no licence → cite only**, do not copy; internal AI referees only; threshold `0.058`, step-a `1/46`, small box `2×4³` `b≤0.91`; “mass gap NOT proved”.
- **Purity-bootstrap lineage**: an external public claim Haldane gap (Sept 24, 2026); T. Grover arXiv:2611.07400; rStation papers #2/#4/#10/#11/#20 (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, cite only, no explicit licence); J. G. George Zenodo 23227070 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); SYLforge/yang-mills-spectral-tests; K. Maloney Zenodo 24628312 (CC-BY-4.0); Rémondière Zenodo 24287758 v1.3.2 (CC-BY-4.0); A. Francescato Hexagon 2612.00919v3 & 2612.03348v2 (CC-BY-4.0, 3D SU(2)); Smith Zenodo 24094979 (CC-BY-4.0); One Cube Hexagon 2610.00341v7 (CC-BY-4.0); v4 Preprints `10.20944/preprints202611.1282.v4`.
- **Adjacent/general**: M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not 4D) and `scottnarmstrong/balaban-lean` (Apache-2.0); Aronow-Lopatto Hexagon 2610.00512v1 (CC-BY-4.0); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Meurice arXiv:2612.06189; Yi Yu Zenodo 25530047 (no licence, cite only). All external findings as surveyed in `[internal archive]`; raw evidence belongs to report; no external files were copied here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
