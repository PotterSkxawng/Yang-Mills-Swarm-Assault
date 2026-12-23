# Principal-box asymptotic, sectorwise block-spin equivariance, and the CTL_s / (P) / (FV-LIM) escape barrier

**Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN` (author-reported external claims are `CLAIMED`). No actual 4D SU(2) Wilson principal-tuning input is proved here.

---

## 0. One-screen answer

1. **Actual 4D principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, and `(B_tun)` remain `OPEN`.** Nothing here proves or refutes `(CTL)_s` for weak-coupling 4D SU(2) Wilson along the asymptotic-freedom tuning; no top-tier/a candidate result or continuum/mass-gap claim is made.
2. **Sectorwise block-spin equivariance holds for every block factor `L≥2`, not only odd `L` (`PROVED`; exact finite-group checks).** For the straight-path aligned block map `Q_b`, the coarse spatial centre holonomy equals the fine spatial centre holonomy on the aligned fine slice; hence
   \[
   \operatorname{spec}_{\neq0}\!\bigl(T_A(LS)^L\bigr)_{e}=\operatorname{spec}_{\neq0}\!\bigl(T_{\mathcal B_L A}(S)\bigr)_{e},
   \qquad E_{e,j}^{(N/L,s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A)
   \]
   with the **same** centre-sector label `e` for every `L≥2` (any compact gauge group with centre sectors dual to spatial 1-cycle twists). report's odd-`L` convention was sufficient but unnecessary. `checks.py B1-B3` verifies this by exact lattice enumeration for 2D `Z_2` gauge at `L=2` (even) and `L=3` (odd), and shows the naive `k→Lk` pullback would wrongly predict ratio `1` for `k=1,L=2`.
3. **Exact escape/finite-sum classification of `(CTL)_s` vs `(P)` vs `(FV-LIM)` (`PROVED`).** Under `(CTL)_s` (all sectors `e`, all `t>0`), the limit `L_{e,\infty}^{(s)}(t)` is the Laplace transform of a unique locally finite **counting measure** `ν_e=Σ_j δ_{E_{e,j}}`; ordered levels converge in `[0,∞]`, and the number `k_e∈ℕ∪{∞}` of surviving finite atoms determines everything:
   - `(P)` at `s` ⇔ `k_e=∞` for all `e` ⇔ `lim_{t↓0} L_{e,\infty}^{(s)}(t)=∞` for all `e` ⇔ no limit sector trace is a finite sum of exponentials.
   - If `k_e<∞`, exactly the `k_e` lowest levels survive; all higher levels escape to `+∞` (`k_e=0`: vacuum-only limit; `k_e=1`: single surviving level with limit `e^{-tE_1}`).
   - `(P)` together with `(CTL)_s` is exactly the spectral-trace content of `(FV-LIM)_s`: the limit is a discrete-spectrum self-adjoint `H^{(s)}` with compact resolvent and trace-class Gibbs semigroup.
   - Via exact blocking, `(CTL)_s` along `N_K=L^K N_0` is exactly finite convergence of the **fixed-coarse-spacing** traces `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` with `A_K^{(N_0)}=\mathcal B_L^K A_{W,\beta_{N_K}}` (report Cor. 1.2), and the limit measure/ordered levels are independent of the chosen cofinal block sequence whenever `(CTL)_s` holds.
4. **Logical independence and sharp barriers (`PROVED`/`COUNTEREXAMPLE`).**
   - `(CTL)_s` does **not** imply `(P)`: vacuum-only escape `E_{N,j}=\log N+j-1`, and single-atom escape `E_{N,1}=1`, `E_{N,j}=\log N+j-1` (`j≥2`), give finite limits `L(t)=0` and `L(t)=e^{-t}` while all higher ordered levels escape (`checks C1-C2`).
   - `(P)` does **not** imply `(CTL)_s`: a new simple-spectrum family with `E_{N,j}=j` (`j≤N`), `M_N=\lfloor e^{N^2}\rfloor` simple cloud levels in `(N,N+1)`, and tail `N+2+k` has ordered limits `E_j=j` for every fixed `j` (so `(P)` with a valid infinite discrete limit spectrum holds), while `L_N(t)≥M_N e^{-t(N+1)}→∞` for **every** `t>0` (`checks C4`). This strengthens the earlier working reports examples (which failed at small `t`/with large multiplicities) to simple eigenvalues and all `t>0`.
   - `(CTL)_s` at all `t>0` gives locally uniform convergence and an analytic limit on `Re t>0` (`PROVED`, elementary complete-monotonicity equicontinuity).
5. **Exact 2D SU(2) Wilson principal-tuning testbed (`PROVED` exact; `NUMERICAL` table).** Along the exact tuning `N²[-log(I_2(β_N)/I_1(β_N))]=σ`, `E_{1/2}=2σs` exactly, `E_j→(8σs/3)j(j+1)`, the limit traces are infinite non-finite exponential sums (`lim_{t↓0}=∞`), so `(CTL)_s` and `(P)` both hold in this reduced 2D model; threshold `s*=2.122598951/√σ` (`checks D1-D9`). This is 2D, not 4D.
6. **External comparators (all `CLAIMED`, audited from report; not replayed here).** Cohen's one-phase Lean equivalences (othermindset, no explicit licence found → cite only), an external public claim October/November packages (Oct pin `319ecd5`, Apache-2.0, 9,477 Lean files; existence only, explicitly no unique infinite-volume limit or gap), Alpöge-Sussman (no licence → cite only), Shoal #8/#11, and `arhancanli/yang-mills-mass-gap` (no licence → cite only; WIP conditional reduction threshold 0.058, "mass gap NOT proved") do not supply `(CTL)_s`, `(P)` or `(FV-LIM)`. Statement mismatches are listed in §5.

---

## 1. Definitions and exact finite-`N` setting

Fix `s>0`, `N`, lattice spacing `a_N=1/N`, spatial lattice torus side `2T_N` with `T_N=⌊Ns⌋` (`s_N=T_N/N→s`), time layers `T_N`. Let `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T_{(2T_N)^3}(β_N)‖` be the normalized positive Wilson transfer operator on gauge-invariant spatial wavefunctions, `H_{N,s}=-N log R_{N,s}≥0`, with centre decomposition `H_{N,s}=⊕_{e∈Z_2^3}H_{N,s,e}` and ordered eigenvalues `E_{e,j}^{(N,s)}`, `j≥j_e` (`j_0=1` vacuum removed, `j_e=0` for `e≠0`). For `t>0`
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}},\qquad
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}=\log(1+\sum_e L_{e,N}^{(s)}(s_N)).
\]
`QUOTE`/`PROVED` finite-`N` identities from report §1, report, report.

**Hypotheses (quoted definitions; all `OPEN` for actual 4D SU(2) Wilson along the principal tuning).**
- **`(CTL)_s`** (report Def. 2.2): for every `e∈Z_2^3` and every `t>0`, `L_{e,N}^{(s)}(t)` converges in `[0,∞)` as `N→∞`.
- **`(P)(s)`** (report §1.2; report §2.2): there is a self-adjoint positive `H^{(s)}` with compact resolvent on the continuum gauge-invariant spatial torus `(2s)^3`, eigenvalues `0=E_{0,0}<E_{0,1}≤…`, `E_{e,j}→∞` as `j→∞` with finite multiplicities, such that `E_{e,j}^{(N,s)}→E_{e,j}^{(s)}` finite for every `e,j` and no spectral weight escapes at fixed `s` (equivalently spectra converge without escape).
- **`(FV-LIM)(ℓ)`** (report Def. 2.1): for every centre sector `e` and every `t>0`, the renormalized finite-volume traces converge to those of a discrete-spectrum finite-volume continuum transfer operator `H_ℓ^∞` with compact resolvent and trace-class Gibbs semigroup.
- **`(RG-LIM)_s`** (report §0.2, Cor. 1.2): along `N_K=L^K N_0` with odd `L≥3`, the fixed-coarse-spacing traces `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` converge finitely for all `e,t>0`, where `A_K^{(N_0)}=\mathcal B_L^K A_{W,\beta_{N_K}}`.
- Principal tuning: `β_N` solves `ℓ(β_N)=\log N+C(h)+o(1)` (Smith exact-shooting tuning); at a fixed physical box `β_eff(s)=c_1(C(h)-\log s)+O(1)`. `(B_tun)` is `∃s>0∃N_0∀N≥N_0: X_N(s)≤c=1/8192`; constants `c=1/8192`, `δ=e^c-1=1.2207776338377108×10^{-4}`, `log(1/δ)=9.010852311502`.

---

## 2. Results

### 2.1 Theorem 1 - sectorwise block-spin equivariance for all `L≥2` (`PROVED`)

Let `G` be a compact connected gauge group, `A` a positive gauge-invariant action on the periodic 4D torus `Λ_{LS}` (with trace-class transfer operators, e.g. Wilson at any `β>0`), and, for any integer `L≥2`, let `Q_b` be the aligned straight-path block map
\[
V_{y,\mu}:=\prod_{j=0}^{L-1}U_{Ly+je_\mu,\mu}\quad(\mu=0,1,2,3),
\qquad
e^{-(\mathcal B_L A)(V)}:=\int_{Q_b^{-1}(V)}e^{-A(U)}\,d\nu_V(U),
\]
with `dν_V` the product conditional Haar probability on the fibre. Let `S=LS_f` and `M≥1` integer torus sizes. Then for every `L≥2`:
1. **Total nonzero spectrum:** `Tr(T_A(LS)^L)^M=Tr T_{\mathcal B_L A}(S)^M` for all `M≥1`, hence `spec_{≠0}(T_A(LS)^L)=spec_{≠0}(T_{\mathcal B_L A}(S))` and `λ_i(\mathcal B_L A,S)=λ_i(A,LS)^L` with multiplicities (report Thm 1.1, whose proof already works for all `L`).
2. **Sectorwise:** decompose the gauge-invariant spatial Hilbert space by the centre twists `k∈Hom(π_1(T^3),Z(G))` (dual to the centre sectors `e`). Since the straight-path map commutes with the aligned reflection/translation structure and the product of coarse links around any aligned spatial cycle at coarse time `y_t=0` is
   \[
   \prod_{x=0}^{S-1}V_{(x,0),\,\mu}=\prod_{n=0}^{LS-1}U_{n e_\mu,0},
   \]
   the coarse spatial holonomy (and equally any aligned spatial 2-cycle Wilson loop) equals the fine spatial holonomy on the aligned fine slice. Consequently the same centre twist `k` on the coarse torus lifts to the same twist `k` on the fine torus, **independent of `L`** (no factor `L` appears in the holonomy product because the blocks partition the cycle rather than repeat it). Therefore
   \[
   \operatorname{Tr}\bigl(P_e\,T_A(LS)^{LM}\bigr)=\operatorname{Tr}\bigl(P_e\,T_{\mathcal B_L A}(S)^M\bigr)\quad(\forall M\ge1),
   \]
   and by the Fredholm determinant on each sector,
   \[
   \boxed{\ \operatorname{spec}_{\neq0}\bigl(T_A(LS)^L\bigr)_{e}
   =\operatorname{spec}_{\neq0}\bigl(T_{\mathcal B_L A}(S)\bigr)_{e},\quad
   E_{e,j}^{(N',s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A)\ }
   \]
   with `N'=N/L` and the **same** `e` for every `L≥2`. Further `L_{e,N'}^{(s)}(t;\mathcal B_L A)=L_{e,N}^{(s)}(t;A)` for all `t>0`, and `X, ψ`, gaps and twists are equal.
3. **Refinement of report and general compact groups.** report restricted sectorwise matching to odd `L` (its proof considered a pullback factor `Lk`, which overcounts because coarse blocks subdivide each spatial cycle once). Its odd-`L` statement is true but strictly stronger than needed; for the aligned straight-path map the same-sector identity holds for every `L≥2`. For a general compact connected group `G` with centre `Z(G)` and centre sectors `e∈Hom(π_1(T^3),Z(G))` dual to spatial 1-cycle twists, the argument is identical: the coarse spatial cycle holonomy equals the fine spatial cycle holonomy at the aligned base point, so both the twist element and the centre sector are unchanged for every `L≥2` (no coprimality of `L` with `|Z(G)|` is required). Centre twists inserted around an aligned temporal cycle likewise match at the aligned base point.
4. **Exact verification (`checks.py B0-B3`, `PROVED` finite enumeration / `NUMERICAL` exact sum):** for 2D `Z_2` gauge (`w(p)=e^{β cos πp}`, `β=0.9`) brute-force enumeration of all `2^{2SM}` link configurations matches the exact character formula on test tori; for `L=2` (even) the exact coarse transfer eigenvalues reconstructed from `Z_coarse(1,1)=Z_fine(2,2)` and `Z_coarse(1,2)=Z_fine(2,4)` are `(539.882749, 142.126182)`, matching `(2^{3}Ŵ(0)^4, 2^{3}Ŵ(1)^4)` to `<10^{-9}`, with nontrivial-sector ratio `0.26325379=(tanh 0.9)^4` at **label `k=1`**, while the naive `k→Lk=0` rule would give `1`. For `L=3` (odd), `Z_coarse(1,1)=Z_fine(3,3)` matches `2^8(Ŵ(0)^9+Ŵ(1)^9)` and ratio `(tanh β)^9=0.04964128`. Labels `e` match for both parities.

### 2.2 Theorem 2 - trace-to-atoms dichotomy under `(CTL)_s` (`PROVED`; extends/repackages report Thm 2.1)

**Setup.** For each `e∈Z_2^3` define the counting measures on `[0,∞)`:
\[
\nu_{e,N}:=\sum_{j\ge j_e}\delta_{E_{e,j}^{(N,s)}}
\quad(\text{vacuum excluded in }e=0),\qquad
L_{e,N}^{(s)}(t)=\int_{[0,\infty)}e^{-tE}\,d\nu_{e,N}(E).
\]
Assume `(CTL)_s` and write `L_e(t):=lim_N L_{e,N}^{(s)}(t)∈[0,∞)`.

1. **Atomic limit and extended ordered convergence (`PROVED`; cf. report Theorem 2.1/Cor. 2.2).** For every `M>0` and fixed `t>0`, `ν_{e,N}([0,M])≤e^{tM}L_{e,N}(t)≤C_{e,t}e^{tM}` is uniformly bounded in `N`. Helly compactness plus `L_e(t)=∫e^{-tE}dν_e(E)` and Laplace uniqueness yield a unique locally finite **counting measure**
   \[
   \nu_e=\sum_{j\ge1}\delta_{E_{e,j}},\qquad 0\le E_{e,1}\le E_{e,2}\le\cdots\to+\infty,
   \]
   with `ν_{e,N}→ν_e` vaguely and `L_e(t)=Σ_j e^{-tE_{e,j}}` for all `t>0`. The ordered levels converge in the extended reals:
   \[
   E_{e,j}^{(N,s)}\longrightarrow E_{e,j}\in[0,\infty]\qquad(\forall j),
   \]
   where `E_{e,j}<∞` for `j≤k_e` and `E_{e,j}=+∞` for `j>k_e`, with `k_e:=ν_e([0,∞))∈ℕ∪{∞}`.
2. **Exact escape test / finite-sum criterion (`PROVED`).** For each `e`, the following are equivalent:
   \[
   k_e=\infty
   \iff E_{e,j}<\infty\ \forall j
   \iff L_e(t)\text{ is not a finite sum of exponentials } \textstyle\sum_{i=1}^m a_i e^{-t\lambda_i}\ (a_i\in\mathbb N_{\ge1})
   \iff \lim_{t\downarrow0} L_e(t)=+\infty.
   \]
   (Proof: if `k_e<∞`, `L_e(t)=Σ_{j=1}^{k_e}e^{-tE_{e,j}}` is a finite exponential sum with nonnegative integer multiplicities and limit `k_e` as `t↓0`; if `k_e=∞`, monotone convergence gives `lim_{t↓0}Σ_j e^{-tE_{e,j}}=∞`, and a finite sum has finite `t↓0` limit. Conversely, since `ν_e` is a counting measure, any finite exponential-sum Laplace transform forces finite support.) If `k_e=∞`, `L_e(t)~N_{E}(1/t)` type divergence; in particular `L_e` cannot extend continuously to `t=0`.
3. **Escape classification (`PROVED`).** Under `(CTL)_s`, exactly `k_e` excited levels in sector `e` survive at finite energy and, if `k_e<∞`, every higher ordered level obeys `E_{e,j}^{(N,s)}→+∞` (escape). In particular:
   - `k_e=0` for all `e`: vacuum-only limit `L_e≡0`, `X_cont(s)=0≤c`, but `(P)` fails completely (all levels escape).
   - `k_e=1` (one sector): single-atom limit `L_e(t)=e^{-tE_1}`, all higher levels escape.
   - Any finite `k_e`: the limit "Hamiltonian" has finite-rank excited space in sector `e`; `(P)` fails in that sector even though all `t>0` traces converge.
4. **Relation to `(P)` and `(FV-LIM)` (`PROVED`).** At fixed `s`:
   \[
   \boxed{\ (P)(s)\ \Longleftrightarrow\ (CTL)_s\ \text{and}\ \lim_{t\downarrow0}L_{e,\infty}^{(s)}(t)=+\infty\ \forall e\ }
   \]
   (the forward direction is the extended-real convergence theorem; the backward direction is item 2 plus local finiteness `E_{e,j}→∞`, which gives compact resolvent and trace-class Gibbs semigroup). Equivalently, **`(FV-LIM)_s` in spectral-trace form is exactly `(CTL)_s` plus the infinite-atom condition `k_e=∞` for all `e`**; `(CTL)_s` alone omits the no-escape condition (the loophole already flagged in report Remark 2.2a).
5. **Uniform convergence and analyticity (`PROVED`).** If `(CTL)_s` holds, then `L_{e,N}^{(s)}→L_e` uniformly on every compact `[a,b]⊂(0,∞)` (the functions are completely monotone, `|(L_{e,N})'(t)|≤L_{e,N}(t)/t≤C_{e,a}/a`, so Arzelà-Ascoli gives equicontinuity), and `L_e` is analytic on `Re t>0`. Hence shifted-time convergences `t_N→t>0` used in report Lemma 2.3 hold uniformly, and the finite-sum test can be checked on any sequence `t_k↓0`.
6. **Sharpness / independence (`COUNTEREXAMPLE`s; checks C1-C5).**
   - **`(CTL)_s` holds, `(P)` fails, `L(t)=0`:** `E_{N,j}=\log N+(j-1)` gives `L_N(t)=N^{-t}/(1-e^{-t})→0`, `E_{N,j}→∞` for all `j` (`checks C1`; already report §3.1).
   - **`(CTL)_s` holds, `(P)` fails, finite nonzero limit:** `E_{N,1}=1`, `E_{N,j}=\log N+(j-1)` for `j≥2` gives `L_N(t)=e^{-t}+N^{-t}/(1-e^{-t})→e^{-t}`, a **one-atom** limit, `k_e=1`, all higher levels escape (`checks C2`). This sharpens the finite-sum obstruction beyond the vacuum-only example.
   - **`(CTL)_s` holds, `(P)` holds:** `E_{N,j}=j+1/N` gives `L_N(t)=e^{-t/N}/(e^t-1)→1/(e^t-1)`, infinite counting measure with `lim_{t↓0}=∞` (`checks C3`).
   - **`(P)` holds, `(CTL)_s` fails for every `t>0` (new simple-spectrum counterexample):** set
     \[
     E_{N,j}=\begin{cases}
     j, & 1\le j\le N,\\
     N+\dfrac{m}{M_N+1}, & j=N+m,\ 1\le m\le M_N,\quad M_N:=\lfloor e^{N^2}\rfloor,\\
     N+2+(j-N-M_N-1), & j>N+M_N.
     \end{cases}
     \]
     The spectrum is strictly increasing and simple for every `N`, with `E_{N,j}→+∞` as `j→∞`. For each fixed `j` and `N≥j`, `E_{N,j}=j`, so `E_{N,j}→E_j=j<∞` for every `j`; thus `(P)` holds with the valid discrete limit spectrum `E_j=j`. But
     \[
     L_N(t)\ge\sum_{m=1}^{M_N}e^{-t(N+1)}=M_N e^{-t(N+1)}
     \ge e^{N^2-t(N+1)-1}\longrightarrow+\infty
     \]
     for **every** fixed `t>0`. Hence `(CTL)_s` fails at every `t>0` (`checks C4` logs `log10` lower bounds growing to `>10^5` for `N≤20`). report §3.3 and report had a related example with `⌊e^N⌋` levels at `E=N`, which fails `(CTL)_s` only for `0<t<1` and uses huge multiplicities; the cloud construction here gives simple eigenvalues and failure for all `t>0`.
   - **Both fail:** an alternating `O(1)` level `E_{N,1}∈{1,2}` gives two distinct limits `e^{-t}` vs `e^{-2t}` for every `t>0` (`checks C5`; report §3.1).
7. **What `(CTL)_s` does and does not give `(B_tun)` (`PROVED`/`QUOTE`).** Under `(CTL)_s`, if `X_cont(s)=lim_N X_N(s)=log(1+Σ_e L_e(s))≤c` (strict `<c`), then `(B_tun)` holds even if all `k_e<∞` (escape helps the upper bound). Conversely a trace limit that is a finite exponential sum is fully compatible with `(B_tun)` and with failure of `(P)`; hence no proof of `(CTL)_s` alone can establish a non-vacuous continuum finite-box spectrum. To upgrade `(CTL)_s` to `(P)`/`(FV-LIM)` one must prove the infinite-atom condition `k_e=∞` (equivalently non-finite-sum small-`t` divergence).

### 2.3 Fixed-coarse trace convergence along the principal tuning (`PROVED` equivalences; actual Wilson `OPEN`)

Combine Theorem 1 with report Cor. 1.2. Fix any `L≥2` (no oddness needed), integer `N_0` with `2sN_0∈ℕ`, `tN_0∈ℕ`, and set `N_K=L^K N_0`, `A_K^{(N_0)}:=\mathcal B_L^K A_{W,\beta_{N_K}}` on the fixed coarse torus of spacing `1/N_0`. Then:
1. **Exact equivalence**:
   \[
   (CTL)_s\ \text{along }\{N_K\}
   \iff \forall e\in Z_2^3,\ \forall t>0:\quad L_{e,N_0}^{(s)}\bigl(t;A_K^{(N_0)}\bigr)\ \text{converges finitely as }K\to\infty,
   \]
   with `L_{e,N_K}^{(s)}(t;A_{W,\beta_{N_K}})=L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` for every `K,e,t`.
2. **Same limit spectral data:** under `(CTL)_s` the coarse ordered levels equal the fine ones identically at each `K` (`E_{e,j}^{(N_0,s)}(A_K^{(N_0)})=E_{e,j}^{(N_K,s)}(A_{W,\beta_{N_K}})`) and converge to the same `E_{e,j}∈[0,∞]`; the coarse counting measures converge to the same `ν_e`. Full `(CTL)_s` along all `N` additionally requires agreement (and floors) along every cofinal block sequence `{L^K N_0}`; if two cofinal sequences give different trace limits, `(CTL)_s` fails.
3. **Sharpened fixed-coarse target:** `(CTL)_s` at fixed coarse spacing reduces to convergence of the exact coarse spectral traces `L_{e,N_0}(t;A_K)`; `(P)` additionally requires the limit not to be a finite exponential sum (equivalently `lim_{t↓0}L_{e,\infty}(t)=∞`). report's sufficient `(ALIM)_s`/`(UB)_s` (uniform compactness/convergence of the exact coarse local action densities plus Schatten bounds) remains a valid route to `(CTL)_s`, but the sharp minimal spectral target is the weaker `(RG-LIM)_s` plus the finite-sum test for `(P)`. No convergence of `A_K^{(N_0)}` or of its traces is proved for actual 4D SU(2) Wilson.

### 2.4 Exact 2D SU(2) Wilson principal-tuning testbed (`PROVED` exact/Bessel; `NUMERICAL` table)

In 2D pure SU(2) Wilson gauge the gauge-invariant spatial slice is the space of class functions of one holonomy; `e^{β cosθ}=Σ_{j∈½ℕ_0}a_j(β)χ_j(θ)`, `a_j=2d_jI_{2j+1}(β)/β`, transfer eigenvalues `e_j(β)^L` with `L=2Ns` spatial links, `e_j=a_j/d_j=2I_{2j+1}(β)/β`, normalized ratio `r_j=(I_{2j+1}(β)/I_1(β))^{2Ns}`, centre charge `(-1)^{2j}` (`QUOTE`/`PROVED` report §3; 2D not 4D).
- Tuning: for `σ>0`, let `β_N` solve `N²[-log(I_2(β_N)/I_1(β_N))]=σ`. Then `E_{1/2}^{(N,s)}=2σs` exactly for every `N`, and by Bessel asymptotics `E_j^{(N,s)}→(8σs/3)j(j+1)` for every fixed `j≥1/2`. (`checks D3-D5`: `N=4,8,16,32`, `σ=s=1`, `β_N≈24.494,96.499,384.500,1536.500`, `N²/β_N→0.66645→2/3`, `E_{1/2}=2.000000000`, `E_1→5.333332≈16/3`.)
- Sector traces converge to `L_{e,\infty}^{(s)}(t)=Σ_{j parity}exp(-t(8σs/3)j(j+1))` (`checks D6` at `t=0.5,1,2`). The limit is an infinite counting-measure Laplace transform, not a finite exponential sum; `L_1(t)~√(π/(a t))→∞` as `t↓0` with `a=8σs/3` (`checks D7`, `E1`: `t=10^{-3}: 33.85 vs 34.32`, `t=10^{-4}: 108.05 vs 108.54`). Thus `(CTL)_s` **and** `(P)` hold in this exact 2D SU(2) Wilson model (`PROVED` in 2D), illustrating the infinite-atom side of Theorem 2.
- Single-time trace `X_cont(s)=log Σ_{m≥0}e^{-(2σs²/3)m(m+2)}`; at `σ=1`, threshold `s*=2.122598951` solves `X_cont(s*)=c` (`checks D8`: `X(s*)=1.220703122983e-4` vs `c=1.220703125e-4`); `X_cont(1)=0.13121136`, `X_cont(2)=3.35×10^{-4}`, `X_cont(3)=4.5×10^{-7}` (`checks D9`). 2D fixed-`β` escape and oscillating-tuning failure are recorded in report §3.2 and report §5; they are not 4D results.

---

## 3. Checks / reproducibility

```sh
cd the working archive
python3 checks.py > checks.log   # pure stdlib; ends SUMMARY CHECKS=61 FAIL=0; ALL CHECKS PASSED
```
`checks.py` performs no file reads and writes nothing. Sections: `A` constants (`c`, `δ`, `log(1/δ)`, `x*`); `B` exact finite-group 2D `Z_2` gauge lattice enumeration (`2^{2SM}` configs) and exact character formula, including coarse eigenvalues for `L=2` even and `L=3` odd, plus the failure of the naive `k→Lk` pullback; `C` spectra for `(CTL)`/`(P)`/escape/finite-sum tests; `D` Bessel series/asymptotic cross-check and exact 2D SU(2) tuning (`N=4,8,16,32`), sector traces and threshold; `E` quadratic-tower growth and gap thresholds. All numerical entries are explicitly mathematical model/2D data, never 4D SU(2) Wilson data.

---

## 4. Relation to earlier working reports and external comparators

**Internal lineage (read, credited, not re-claimed as new).**
- report `CTL_RG`: exact block-spin power-trace/spectral equivariance (`PROVED`), RG-limit reformulation of `(CTL)_s`, RP preservation, escape families (abstract, 2D `Z_2`, 2D SU(2), fixed-strong-coupling 4D SU(2)); its odd-`L` sector convention is refined to all `L≥2` here.
- report `CONTINUUM_HAM`: finite-`N` renormalized Hamiltonian; `(CTL)_s` ⇒ atomic limit measures with integer multiplicities and extended-real ordered convergence; escape examples; single-time `(B_tun)` criteria.
- report `CTL_LIMIT`: spin-network dictionary, exact 2D SU(2) tuning and threshold, fixed-spin nonuniformity, escape examples.
- report `PRINCIPAL_BOX_ATTACK` / report `RENORMALIZED_SPECTRUM`: definitions of `(P)`, `(FV-LIM)`, principal-box criterion `X_cont(s)≤1/8192 ⇔ z+φ≤δ`.
- report `PRINCIPAL_BOX_BRIDGE`, report, report: quantifier audits; `(P)/(CTL)_s/(FV-LIM)/(RG-LIM)_s` are not part of finite-`N` equivalence and are not implied by `E`; report already noted low-level convergence does not imply trace convergence.
- report, report, report, report: 4D `(1,1,1)` truncation-tail and 2+1D/KS testbeds are `TOY`/`NUMERICAL` and cannot reach the weak-coupling principal box; no 4D principal-tuning input.

**External comparators (from `the working archive` and `external_research/HANDOFF.md`; snapshot 2026-12-23 04:20Z; all `CLAIMED` and not replayed here).** Credit and licence audit:

| Source (locator) | Claim / actual content | Licence / credit constraint | Relation to `(CTL)_s/(P)/(FV-LIM)` and statement audit |
|---|---|---|---|
| **Cohen, "One phase or many?"** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`) | In an external public claim's public Lean hierarchy, Lean proves equivalences: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; ~130 lemmas in 8 files; does not settle uniqueness. | Other Mindset / Alexander Ross Cohen (ORCID 0009-0006-2755-8313); no explicit licence found in report → **cite only, do not copy**. | `CLAIMED` (not replayed). About *uniqueness/number of phases* of the constructed infinite-volume theory. **Statement mismatch if conflated with `(CTL)_s`:** one-phase/unique heat-invariant vector neither implies nor is implied by convergence of the fixed-box renormalized finite-volume transfer traces; `(P)`/`(FV-LIM)` are finite-box spectral statements, while Cohen's equivalence is about multiplicity of the equilibrium/limit state. Neither supplies `E`, `(P)` or a gap. |
| **an external public claim October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (`submissions/openai-20261028/submission`) | 9,477 Lean files / 9,508 blobs, ~97.5 MB; Lean-checked construction of Wightman QFT from 4D Wilson lattice for every simple compact `G`; **README/KITP: no proof of unique infinite-volume limit and no mass gap**. | an external public claim, **Apache-2.0** (retain LICENSE/NOTICE/THIRD_PARTY; cite pin and Shoal #8). | `CLAIMED`/committee-validated existence only (KITP 3rd/4th statements). Does not assert `(CTL)_s`, `(P)`, `(FV-LIM)` for renormalized finite-box transfer spectra; no uniqueness/gap. Any use of its continuum limit as a premise for `(P)`/`(FV-LIM)` is a statement mismatch and a circularity hazard (report). |
| **an external public claim November 15 informal** (`an external public claim-informal-20261115`, `continuum-yang-mills-theory.pdf`, 9.1 MB) | Informal claimed continuum construction covering the three November constructions; not a Lean proof of mass gap. | an external public claim (repo terms); cite as informal, `CLAIMED`. | No finite-box trace convergence theorem usable here. |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` | SU(2) only, subsequential, single renormalized Lagrangian-density observable, OS axioms, asymptotic freedom; 12,591 Lean files; authors disclaim vetting; no gap. | **License None → cite only; do not copy files** (Shoal #11). | Subsequential existence only; does not give `(CTL)_s`/`(P)`/`(FV-LIM)` for tuned 4D SU(2) Wilson. |
| **Shoal** `shoal/yang-mills-mass-gap` (issues #8 V-2, #11 V-5) | Verification/reading project, not a proof; #11 full Alpöge build 12,589 modules ~9h54m, axioms `propext, Classical.choice, Quot.sound`, SU(2), one observable, subsequential; no mass gap; "never say half solved". | Cite Shoal and issue numbers; no copying from unlicensed Alpöge repo. | Verification protocol/statement fidelity only; no `E/H1/H2/P/(CTL)` input. |
| **arhancanli/yang-mills-mass-gap** (latest `8e419872`, 2026-12-23T02:16Z) | WIP conditional reduction relative to an external public claim 15 Nov; threshold 0.058; Lean `step-a` threshold 1/46; small box `2×4³` SU(2) up to `b≤0.91`; open transport/length-bound `σ<4.03`, `0<d≤0.2575`; claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, Higgs phase `D≥2.30`, `θ=π` `D≥4log(4/3)`, odd topological charge probability `≥0.34`); **README: "mass gap NOT proved"; internal AI referees only**. | **No LICENSE file → cite only, do not copy.** Credit Deep Bhattacharjee et al. v4, da Silva Jr, SYLforge, Misumi, Grover, an external public claim Haldane, Francescato as listed by author. | `CLAIMED`, unrefereed. Conditional finite-box *defect/purity* reduction (`D_ret≤0.058` seed open); not a proof of `(CTL)_s`, `(P)` or `(FV-LIM)`, and its obstruction list is not a counterexample to principal-tuned Wilson `(CTL)_s`. Do not import its thresholds as estimates for our trace criterion; statement-fidelity audit required before any comparison. |
| **Francescato 3D SU(2) Wilson** (Hexagon `2612.00919v3`, `2612.03348v2`) | 3D SU(2) transfer gap/unique periodic limit/area law for `0<β≤1.80` via computer-certified seeds + purity bootstrap; AI-generated, unrefereed, arithmetic/implementation hypotheses. | Hexagon CC-BY-4.0; cite A. Francescato. | 3D only; method/calibration, not 4D `(CTL)_s`. |
| **rStation #2/#4/#10/#11/#19** etc. and **Grover arXiv:2611.07400**, **an external public claim Haldane** | AI-generated strong-coupling LSI/purity-bootstrap claims (`β_W<9/56`, `1−Q≤1/69`, etc.); purity bootstrap finite-size criterion → gap. | rStation AI-generated, no explicit licence → cite only; Grover arXiv; an external public claim preprint cite. | `CLAIMED` fixed-spacing/strong-coupling or abstract purity criteria; no 4D weak-coupling principal-box trace convergence. |
| **Misumi arXiv:2612.00849**; **Shen arXiv:2611.39042**; **Piazza-Shen arXiv:2610.35286**; **Nissim arXiv:2510.22788** | `R²×T²` 't Hooft flux weak coupling fixed compact `N`; anisotropic semi-strong; 2D SU(N) LSI all couplings; U(N) 't Hooft/large-N. | Cite authors/arXiv. | Not 4D `R⁴` principal-box `(CTL)_s`; background/adjacent. |

**Statement-fidelity verdict on comparators:** none of the external sources proves or directly estimates `(CTL)_s`, `(P)`, `(FV-LIM)` for actual 4D SU(2) Wilson along the principal tuning. The an external public claim October package and Cohen's one-phase note concern existence/uniqueness of the limit theory; `(CTL)_s/(P)/(FV-LIM)` concern convergence of fixed-physical-box renormalized transfer spectra. arhancanli's work is a conditional one-box defect reduction with open seed and no licence; it is cite-only and cannot be used as an input.

---

## 5. OPEN / blockers

1. **Actual 4D SU(2) Wilson along the principal tuning:** `(CTL)_s` at any fixed `s>0` is `OPEN`; `(RG-LIM)_s`/fixed-coarse trace convergence is `OPEN`; `(P)` and `(FV-LIM)` are `OPEN`; `(B_tun)`/`E` remain `OPEN`. No actual-SU(2) principal-tuning counterexample is known.
2. **Minimal missing Wilson input:** at fixed coarse spacing `1/N_0`, prove convergence of the exact coarse spectral traces `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` along `A_K=\mathcal B_L^K A_{W,\beta_{L^K N_0}}` for all `e,t>0` (e.g. `(ALIM)_s`/`(UB)_s` or an all-spin tail), **and** prove the limit is not a finite exponential sum (equivalently `lim_{t↓0}L_{e,\infty}(t)=∞`) if a no-escape continuum finite-box spectrum `(P)` is required. For `(B_tun)` alone only one-time trace convergence with limit `<c` is needed and escape is harmless.
3. **What would refute `(CTL)_s` along the principal tuning:** nonconvergence of `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` at one `e,t>0` (e.g. oscillating `O(1)` coarse spectral datum or divergent trace); no such construction from actual Wilson RG is known.
4. **External claims not replayed:** Cohen one-phase Lean files, an external public claim Oct/Nov packages, Shoal build, arhancanli Lean, Francescato certificates, rStation `verify.py`, Grover/Haldane proofs - all remain `CLAIMED` in this report; report's 97/97 checks are metadata/statement checks, not Lean kernel replays. No licence was found for `arhancanli/yang-mills-mass-gap`, `Alpöge-Sussman`, or rStation; those are cite-only.

---

## 6. Ledger

| Item | Status | Where |
|---|---|---|
| Block-spin power-trace/spectral equivariance, all `L≥2`, total spectrum | `PROVED` (`QUOTE`/extension of report Thm 1.1) | §2.1(1) |
| Sectorwise block-spin identity with same centre label for all `L≥2`; odd-`L` restriction unnecessary | `PROVED`; exact finite-group check `Z_2`, `L=2` even and `L=3` odd | §2.1(2-4), checks B0-B3 |
| Atomic limit counting measure and extended-real ordered convergence under `(CTL)_s` | `PROVED` (repackaging report Thm 2.1/Cor 2.2) | §2.2(1) |
| Finite-sum / `lim_{t↓0}` criterion for `(P)` under `(CTL)_s`; number of surviving atoms `k_e`; escape classification | `PROVED` | §2.2(2-3) |
| `(P)(s) ⇔ (CTL)_s` + infinite-atom condition; `(FV-LIM)` spectral trace form equivalence | `PROVED` | §2.2(4) |
| Local uniform convergence and analyticity of `L_e(t)` under `(CTL)_s` | `PROVED` | §2.2(5) |
| Vacuum-only / one-atom / both / oscillation / finite-sum spectra | `COUNTEREXAMPLE`/`NUMERICAL` checks C1-C3, C5-C7 | §2.2(6) |
| `(P)` without `(CTL)_s` (simple spectrum, all `t>0`) | `COUNTEREXAMPLE` with proof; checks C4 | §2.2(6) |
| Fixed-coarse trace convergence dictionary along principal tuning, all `L≥2`, same limits | `PROVED` equivalence/extension of report Cor 1.2 | §2.3 |
| 2D SU(2) Wilson principal tuning: exact `(CTL)_s` & `(P)`, threshold `s*=2.122598951` | `PROVED` (2D Bessel; `NUMERICAL` table) | §2.4, checks D1-D9 |
| Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`/`E` | **OPEN** | §5 |
| External comparators: Cohen, an external public claim Oct/Nov, Alpöge-Sussman, Shoal, arhancanli, Francescato, rStation, adjacent papers | `CLAIMED`; licence/statement audit table | §4 |
| No actual 4D SU(2) counterexample and no top-tier/a candidate result mass-gap claim | stated | §0, §5 |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
