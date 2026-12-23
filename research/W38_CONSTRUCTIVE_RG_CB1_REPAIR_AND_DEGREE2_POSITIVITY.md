# report - Constructive RG bridge: sharp CB1 spectral repair, cumulant specification, and degree-2 spin-network positivity

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson theorem is claimed. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, `(H2)`, and the mass gap remain `OPEN`.

---

## 0. Verdict at a glance

1. **New sharp CB1 threshold theorem (`PROVED`, finite spectral algebra; exact rational certificate).** For any nonnegative/reflection-positive transfer spectrum normalized with top eigenvalue `1`, writing `X_T = log Z_{(2T)^3×T} − T log λ_1` and `ψ_T = 2 log Z_{(2T)^3×T} − log Z_{(2T)^4}`, one has `ψ_T ≥ g(X_T)`, `g(x)=2x−log(1+(e^x−1)²)`, with equality iff the subleading spectrum has rank 1 (rank-2 transfer spectrum). Since `g(1/8192) > 1/4097` with exact rational margin `> 4.4687×10⁻⁸` and `g(x_*)=1/4097` at `x_*=1.220479662138…×10⁻⁴ = 0.999816939224…/8192 < 1/8192`, **every** spectrum with `X_T ≥ 1/8192` (in particular `X_T=1/8192`, any rank and any multiplicity) has `ψ_T > 1/4097`. Thus the report rank-2 counterexample is the **best case**, not an exception: no rank/multiplicity hypothesis on subleading eigenvalues can repair `X_T≤1/8192 ⇒ ψ_T≤1/4097`.
2. **Repaired CB1 statement.** Three exact alternatives: (a) keep `X_T≤1/8192` and conclude only `ψ_T<1/4096`, so the CB1 telescope must allocate total error budget `≤1/4096` (per-step `1/(4096K)`); (b) strengthen to `X_T≤1/8194` (then `ψ_T<1/4097`, strict for `X>0`); (c) keep threshold `1/4097` with the exact purity criterion `Σ_{i≥2} y_i² ≥ e^{2X_T−1/4097}−1` (rank-2 suffices iff `X_T≤x_*`). A simple top-eigenvalue multiplicity `m≥2` already forces `X_T≥log m` and `ψ_T≥log m`, so both thresholds force simplicity. Rank-R Cauchy-Schwarz gives `ψ_T ≤ 2X_T−log(1+(e^{X_T}−1)²/(R−1))`; the upper bound increases with `R`, so larger rank never helps at `X_T=1/8192`.
3. **Exact cumulant/norm specification completed at the conditional level (`PROVED-CONDITIONAL` on standard KP/tree-graph).** `(REF)_KP + (CF)_SN ⇒ (UCA*) ⇒ E` with wrapping factor `32C` (or `17C` only under `e^{−ca n0}≤1/16`), `n0≥n0^crit(a,θ_*)` placed inside the existential order, `θ0+θ_W≤a/4`, and `n0^crit` defined by `32 C n0^4 e^{−ca n0}≤2/137`. The product reference×perturbation polymer lemma is isolated as Lemma 2; its standard tree-graph/KP input is named. Literal `(UCA)` and `E⇏(UCA*)` separations remain `COUNTEREXAMPLE` in the abstract positive-partition class; bare single-plaquette reference still fails at `β_eff=2.2`.
4. **Recoupling positivity: new proved class + new census (`PROVED` class; `NUMERICAL` census; global `OPEN`).** For every connected closed plaquette support whose touched links all have degree exactly 2 and which is orientable, the all-fundamental amplitude is exactly `I(A)=2^{L−E}>0` (and `2^{V−E}=2^{χ(A)−F}` for a closed square surface); this proves cube `1/16` and flat `2×2` torus `1/16` and extends positivity beyond all-fundamental degree-2 trees/cubes. Six-j signs remain indefinite (`{1/2,1/2,1;1/2,3/2,1}=−1/3`; twice-spins 1..3 scan: 81 nonzero, 41 negative); abstract non-embeddable `−1/8` stands. New random census: 425 supports on `2^4` (seed 7, 25 s) and 3,779 supports on `3^4` 3-chain boundaries weight ≤24 (seed 3, 25 s), **zero negatives**; combined with report's exhaustive 4,888 supports through weight 10, no lattice-embeddable negative support is known. Global sign `I(A)≥0` on all lattice-embeddable supports remains `OPEN`.
5. **Terminal landing actual Wilson:** `(CB0)` inequality part is still exactly the open scaled fine one-box bound; exact non-Wilson `β^8` mismatch `19/884736` (`8/27`) and connected bent `β^10` residual `3/524288` still rule out single-Wilson references; strong-coupling frontier `β≤0.3626/0.3633` sits ≥2.75× below crossover `≈1-2.2`. Actual Wilson `(CB0)`, `(CB1)`, `(UPT)` stay `OPEN`.
6. **Bridges to C07/C16/C17 (§5):** C07 positive gas equivalence gains a proved positive subclass but no FKG/BL; C16 O4c chain stays existence-side and separate from CB1; C17 `(SI+)`/L10 remains independent of terminal landing. All actual-Wilson roots are named `OPEN`.

---

## 1. Sharp CB1 spectral threshold theorem and repair

### 1.1 Setup and exact identities (`PROVED`)

Let `𝒯_S` be a positive transfer operator on spatial torus side `S`, with nonnegative eigenvalues `λ_1≥λ_2≥…≥0`, and `Z_{S^3×T}=Tr(𝒯_S^T)=Σ_i λ_i^T`. For the datum `ψ_T := 2 log Z_{(2T)^3×T} − log Z_{(2T)^4}` set `y_i := (λ_i/λ_1)^T` (`i≥2`, with the top eigenvalue understood multiplicity-free; degenerate top eigenvalues are counted in the sum), `W := Σ_{i≥2} y_i`, `Q := Σ_{i≥2} y_i²`. Then
\[
X_T := \log Z_{(2T)^3\times T} - T\log\lambda_1 = \log(1+W),\qquad
\psi_T = 2\log(1+W)-\log(1+Q) = 2X_T-\log(1+Q),
\]
with `0≤Q≤W²` and `W=e^{X_T}−1`. Consequently
\[
g(X_T) \le \psi_T \le 2X_T,\qquad g(x):=2x-\log\!\left(1+(e^x-1)^2\right).
\tag{1}
\]
Proof: `0≤Q≤(Σ y_i)²=W²` gives the lower bound; `Q≥0` gives the upper. Equality in the lower bound holds iff `Q=W²` iff at most one `y_i` is nonzero, i.e. the subleading transfer spectrum has rank 1 (rank-2 transfer operator); equality in the upper bound requires `Q=0`, only possible for `X_T=0` rank 1. For `x∈(0,\log2)`, `g'(x)=2(1-(e^x-1))/(1+(e^x-1)²)>0`; hence `g` is strictly increasing there.

### 1.2 Threshold theorem (`PROVED`; exact rational certificate)

Set `x_0:=1/8192`, `y_0:=1/4097`. Exact arithmetic:
\[
2x_0-y_0=\frac{1}{4096\cdot 4097}=\frac{1}{16781312},\qquad
\frac{1}{8191^2}<\frac{1}{16781312}.
\]
Since `e^{x_0}-1 < x_0/(1-x_0)=1/8191` (as `e^x < (1-x)^{-1}` for `0<x<1`) and `log(1+z)≤z`,
\[
g(x_0) \ge 2x_0-\frac{1}{8191^2} > \frac{1}{4097}.
\tag{2}
\]
An independent rigorous Fraction enclosure (Taylor bounds for `e^{x_0}` and alternating-series bounds for `log(1+z)`, `checks.py` A4-A5) certifies `g(x_0)−1/4097 > 4.4687×10^{-8}`. Because `g` is strictly increasing and `g(0)=0`:
\[
\boxed{\ \psi_T\le \frac1{4097}\ \Longrightarrow\ X_T < x_*,\quad g(x_*)=\frac1{4097},\quad
x_*=1.2204796621382701\ldots\times10^{-4}=\frac{0.999816939224\ldots}{8192}<x_0.\ }
\tag{3}
\]
Conversely, for any `X_T≥x_0`, `ψ_T≥g(X_T)≥g(x_0)>1/4097`: the implication `X_T≤1/8192 ⇒ ψ_T≤1/4097` fails for **every** positive spectrum (not merely rank-2), including infinite-rank spectra with arbitrarily many small eigenvalues. The report rank-2 witness `y_2=e^{1/8192}−1` attains the minimum possible `ψ_T=g(x_0)≈2.4412572202×10^{-4}`, already above `1/4097=2.4408103491×10^{-4}` by `4.47×10^{-8}`.

### 1.3 Rank and multiplicity hypotheses do not rescue `X_T≤1/8192` (`PROVED`)

1. **Top multiplicity.** If `λ_1` occurs with multiplicity `m≥2`, then (counting all top states in `Z`) `W≥m−1`, so `X_T≥log m`; moreover with `y_i≤1`, `Q≤W` and `ψ_T=2log(1+W)−log(1+Q)≥log(1+W)≥log m≥log2≫1/4097`. If instead one normalizes `X_T` excluding the top multiplet, the `log m` term survives with positive sign in `ψ_T` and still forces `ψ_T≥log m`. Thus both `X_T≤1/8192` and `ψ_T≤1/4097` force simple top eigenvalue; multiplicity is not a free repair parameter.
2. **Subleading rank.** For subleading rank `R−1` (so `R` total eigenvalues with nonzero weight), Cauchy-Schwarz gives `Q≥W²/(R−1)` and hence
\[
\psi_T\le 2X_T-\log\!\left(1+\frac{(e^{X_T}-1)^2}{R-1}\right).
\tag{4}
\]
The right side is increasing in `R` and tends to `2X_T`; its minimal value over `R≥2` is `g(X_T)` at `R=2`. At `X_T=x_0`, even the minimal value `g(x_0)` exceeds `1/4097`. Thus the failure is worst-case-independent: **rank-2 is the best possible spectrum and it fails; every higher-rank spectrum has larger `ψ_T`**. No upper bound on rank, no multiplicity count, and no gap-ratio signature can imply `ψ_T≤1/4097` from `X_T≤1/8192`.
3. **Exact purity criterion on the below-threshold interval.** For `X_T<x_*`, `ψ_T≤1/4097` is equivalent to
\[
Q=\sum_{i\ge2}(\lambda_i/\lambda_1)^{2T}\ \ge\ e^{\,2X_T-1/4097}-1,
\tag{5}
\]
and this is feasible only because `X_T≤x_*` ensures the RHS `≤W²`; a rank-2 spectrum saturates `Q=W²` and meets (5) exactly iff `X_T≤x_*`. For `X_T∈(1/8194,x_*]`, condition (5) is genuinely spectral, not a function of `X_T` alone (rank-∞ small-eigenvalue spectra can violate it while rank-2 satisfies it).

### 1.4 Corrected CB1 constants (`PROVED` arithmetic; actual Wilson `OPEN`)

The exact telescope of earlier working reports has total error budget `ε_*` and per-step budget `ε_*/m`; choosing `ε_*=1/4097` must be paired with a datum that actually bounds `ψ_T` (not `X_T≤1/8192`). Corrected alternatives:
- **X-route, threshold change:** `X_T≤1/8192 ⇒ ψ_T<1/4096` (strict for `X_T>0` since `Q>0`; supremum `1/4096` approached by spread spectra). Use total budget `ε_*=1/4096` and per-step `1/(4096m)`; at `m=811`, `1/(4096·811)=3.010×10^{-7}`.
- **X-route, stronger X:** `X_T≤1/8194` gives `ψ_T<1/4097` strictly (`2/8194=1/4097`, and `Q>0` for `X>0`); use total `1/4097` and per-step `1/(4097m)` (`3.010×10^{-7}` at `m=811`).
- **ψ-route:** assume `ψ_T≤1/4097` directly; it implies `X_T<x_*<1/8192`, strictly stronger than the report `X≤1/8192` datum.
- **Exact purity route:** `X_T<x_*` plus (5); at `X_T=x_*` rank-2 equality is allowed; at `x_*<X_T<1/8192` no spectrum works.

`checks.py` A1-A14 verify all constants, the exact rational inequality (2), the `x_*` bracket (3), rank monotonicity, and the `log2` top-multiplicity bound. This repairs the report `(CB1)` implication at the statement level; actual 4D Wilson `(CB0)`, `(CB1)`, `(UPT)` remain `OPEN` because the exact non-Wilson coarse action at crossover is not in any proved strong-coupling class.

---

## 2. Exact cumulant/norm specification and conditional bridge

### 2.1 Definitions (`PROVED` definitions; quantifier order fixed)

Fix `G=SU(2)`, odd block factor `L≥13`, `h≥h_F`, exact-shooting `β_N(h)`, lattice spacing `a_N=L^{-N}`, exact straight-path block pushforward, coarse side `n_0=ℓ_0/a_*` (`a_*=L^{m_*}`), and seed
\[
E:\quad \exists\ell_0\in2M_B\mathbb N\ \exists K\ \forall N\ge K:\quad D_N(h;\ell_0):=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)\le 2/137 .
\]
Let `𝒫` be connected finite sets of coarse plaquettes (`|γ|` plaquettes), compatibility `γ∩γ'=∅`, and for activities `z` define `‖z‖_a := sup_p Σ_{γ∋p}|z(γ)|e^{a|γ|}`.

> **`(UCA*_RT)`:** `∃a>0, θ_*≤a/4, m_*≥0, K≥m_*`, admissible `ℓ_0` and a single translation-invariant compatible activity family `z_*^{(N)}` on `𝒫` such that `n_0=ℓ_0/a_* ≥ n_0^{crit}(a,θ_*)`, for all `N≥K` the restricted expansion on every admissible torus `Λ_n` (`n≥n_0`) equals the exact terminal density, and `sup_{N≥K} sup_p Σ_{γ∋p}|z_*^{(N)}(γ)|e^{a|γ|}≤θ_*`.

> **`(REF)_KP`:** there is a fixed reference density `ρ_0` (single-plaquette action or any explicit fixed short-range reference) whose polymer activities `z_0` satisfy `‖z_0‖_a≤θ_0`; for a single-plaquette action `e^{-V_0(p)}=1+z_0(p)` and `‖z_0‖_a=sup_p|z_0(p)|e^a≤θ_0`.

> **`(CF)_SN` (connected spin-network cumulant norm, signed allowed):** relative to the fixed reference, `ρ_*^{(N)} ∝ ρ_0 e^{-W^{(N)}}`, and expanding `e^{-W^{(N)}}` in the exact gauge-invariant character/spin-network basis on face-connected supports `Λ` (including exact signed recoupling amplitudes `W_Λ(m)`, never a product-`N_e` surrogate) yields connected cumulant activities `z_1^{(N)}(Λ;m)` with `sup_{N≥K} sup_p Σ_{Λ∋p}\sum_m e^{a|Λ|}|z_1^{(N)}(Λ;m)|≤θ_W`, and `θ_0+θ_W≤a/4`.

**Lemma 1 (wrapping constant; `PROVED`).** If the standard Kotecký-Preiss finite-size bound holds with constants `C,c>0` depending only on `(a,θ)`, `|log Z_{Λ_n}−n^4 f|≤C n^4 e^{-c a n}`, then for `D=16 log Z_{n_0}−log Z_{2n_0}`,
\[
|D|\le 16 C n_0^4 e^{-ca n_0}+16 C n_0^4 e^{-2ca n_0}
\le 32 C n_0^4 e^{-ca n_0},
\]
with `17C n_0^4 e^{-ca n_0}` valid only when `e^{-ca n_0}≤1/16`. Defining `n_0^{crit}(a,θ_*)` by `32 C n_0^4 e^{-ca n_0}≤2/137` yields `D≤2/137`, i.e. `E`.

**Lemma 2 (reference×cumulant absorption; `PROVED-CONDITIONAL` on the standard KP/tree-graph lemma).** Under `(REF)_KP` + `(CF)_SN` with `θ_0+θ_W≤a/4` and `a` small enough for the standard tree-graph bound (or by absorbing the singleton reference marks `(1+z_0(p))` into the connected supports at exponent `a'=a/2` when `θ_0 e^{-a'}≤1/2`), the product `Ξ(z_0)Ξ(z_1)` is a single translation-invariant compatible polymer gas on `𝒫` whose total activities `z_*` satisfy `‖z_*‖_{a'}≤a'/4`. Hence `(REF)_KP + (CF)_SN ⇒ (UCA*_RT)` and, by Lemma 1 and `(UCA*_RT)⇒E` (standard KP finite-size theorem),
\[
\boxed{\ (REF)_{KP}+(CF)_{SN}\ \Longrightarrow\ (UCA^*_{RT})\ \Longrightarrow\ E.\ }
\tag{6}
\]
Every logical input of (6) is named: standard KP convergence/finite-size bound, the tree-graph/Ursell bound, and the definitions above. The implication is not a proof of `(CF)_SN` for actual Wilson: the RG-evolved reference and the absolute-majorant connected spin-network cumulant bound at the terminal box remain `OPEN`.

### 2.2 Exact separations and why reference-smallness is load-bearing (`COUNTEREXAMPLE`, inherited and re-checked)

- **Literal `(UCA)` fails:** independent torus bounds with `a=1, θ=0.1, n_0=2, u=0.01` satisfy `u e^a=0.027182≤0.1` yet `D=16 n_0^4 log(1+u)=2.547285>2/137`.
- **`E⇏(UCA*)` in the abstract positive-partition class:** KP norm `θ≤a/4` gives the pressure ceiling `log Z_n≤Σ_P|w(P)|≤n^4 θ e^{-a}≤n^4/(4e)`; the positive tower `Z_{N,n}=(1+N)^{n^4}` has `D_N(S)=0` for every side and `N` (so `E` holds with constant 0) but violates the ceiling for any fixed reference as `N→∞`. Thus `(UCA*)` is strictly stronger than `E` in that class, even with a fixed reference.
- **Bare single-plaquette reference fails at crossover:** at `β_eff=2.2`, `u=Z_p−1=0.740086`, `20 e u=40.235>1`, and exact single-face tests fail already at `β_c=0.534/1.009/1.983` (toy/2D/exact); `(CF)_SN` cannot be discharged around a bare single-plaquette reference at `β_eff=O(1)`.
- **Actual Wilson:** `(REF)_KP`, `(CF)_SN`, `(UCA*_RT)`, `E`, and the terminal-box cumulant bound are all `OPEN`.

---

## 3. Recoupling positivity: six-j signs, proved degree-2 class, and new census

### 3.1 Exact sign obstruction (`PROVED` algebra; inherited re-checks)

Exact Racah `6j` symbols are sign-indefinite: `{1/2,1/2,1;1/2,3/2,1}={1/2,1/2,1;1,1,1/2}=−1/3` and control `{1/2,1/2,1;1/2,1/2,1}=+1/6` (`checks.py` C1-C2). Scan of twice-spins `1..3`: 81 nonzero, 41 negative (`checks.py` C3); report scans give 180/363 for `1..4`. The 4-slot link tensor `T=P_0⊗P_0+(1/3)P_1⊗P_1` is positive in the spin-projector basis but its `δ/ε`-pairing-basis coefficients are `(+1/3,+1/3,−1/6,−1/6)`; local pairing positivity is dead, and the negative loop closure `2(−1)^{q/2}` is the genuine sign source. The abstract 4-plaquette support with 5 links (3 degree-4, 2 degree-2; every pair shares ≥3 links) has exact amplitude `−1/8` (`−β^4/128+O(β^5)` in `I_β`) and is not lattice-embeddable because two distinct lattice plaquettes share at most 1 link (`2` on `2^4`).

### 3.2 New positivity theorem for degree-2 orientable square networks (`PROVED`)

> **Theorem 3 (degree-2 orientable positivity; `PROVED`).** Let `A` be a finite nonempty connected set of plaquettes on a 4D torus (or finite lattice) such that every touched link belongs to exactly two plaquettes of `A`, and `A` is orientable in the sense that one can orient the plaquette boundaries so that at every shared link the two induced link directions are opposite. Let `E` be the number of touched links and `L` the number of cycles of the corner-link contraction permutation (equivalently, the number of loops in the δ-contraction graph). Then the all-fundamental Haar amplitude is
> \[
> I(A):=\int\prod_{p\in A}\chi_{1/2}(U_p)\,dU = 2^{L-E}>0.
> \tag{7}
> \]
> In particular, if `A` is a closed square surface (every vertex link is connected), then `L=V`, `E=2F` and
> \[
> I(A)=2^{V-E}=2^{\chi(A)-F}>0.
> \tag{8}
> \]

**Proof.** Orient faces compatibly with the chosen orientation. At each link `e` exactly two slots meet with opposite signs, and the normalized SU(2) Haar integral is
`∫_{SU(2)} U_{ab}(U^{-1})_{cd}\,dU = (1/2)\delta_{ad}\delta_{bc}`.
Thus the link pairing is the unique crossed-delta matching with weight `1/2` per link, contributing `2^{-E}`. Face trace contractions are delta edges; after contracting all link deltas, each connected cycle of the remaining slot permutation contributes a factor `tr(1_{2×2})=2`. There are `L` such cycles, so the integral is `2^L 2^{-E}=2^{L-E}>0`. For a closed square surface, cycles are indexed by lattice vertices (`L=V`), each face has 4 edges and each edge is shared by 2 faces (`E=2F`), and `χ=V−E+F=V−F`, giving `V−E=F−E=χ−F`. `∎`

`checks.py` C4-C6 verify cube `2^{8-12}=1/16`, flat `2×2` torus `2^{4-8}=1/16`, and positivity of the formula for all `1≤L<20, 1≤E<30`. The formula reproduces the exact earlier working reports evaluator values for all oriented degree-2 supports (cubes, planes, seams). Non-orientable degree-2 supports and supports with degree-4 or degree-6 links are outside Theorem 3; they are the remaining sign frontier.

### 3.3 New finite census and status of global sign (`NUMERICAL`; global `OPEN`)

- report exhaustive `2^4` census through weight 10: 4,888 connected closed supports, amplitudes `>0` at weights 4,6,8 and positive or zero (odd-degree) at weight 10; zero negative.
- New random census this slot (scripts `random_search2.py`, `search3d.py`; exact `Fraction` orientation-aware evaluator, imported read-only):
  - `2^4` torus, XOR of 1-6 cube boundaries and 0-2 coordinate 2-tori, weight `≤22`: **425** evaluated supports (seed 7, 25 s), all strictly positive, 0 negative, 0 zero.
  - `3^4` torus, XOR of 1-4 unit 3-cube boundaries, connected closed supports weight `≤24`: **3,779** evaluated supports (seed 3, 25 s), all strictly positive, 0 negative, 0 zero.
- Combined, no lattice-embeddable negative all-fundamental amplitude has been found (through weight 10 exhaustively on `2^4` and randomly through weight 24 on `3^4`). The abstract non-embeddable `−1/8` does not lift to these lattices. Global sign `I(A)≥0` for all lattice-embeddable connected closed supports remains `OPEN`; so does the stronger `(CF)_SN` absolute-cumulant bound.

---

## 4. Terminal landing `(CB0)/(CB1)` for actual Wilson: status and exact obstructions

- **Exact propagation (`QUOTE`/`PROVED` report Thm 1):** for exact isotropic `L`-block pushforward, `X_{(2T_0)^3}(T_0;A_coarse)=X_{(2ST_0)^3}(ST_0;A_fine)`, `ψ_{T_0}(A_coarse)=ψ_{ST_0}(A_fine)`, `γ_fine=γ_coarse/S`. Hence the inequality part of `(CB0)` is equivalent to the open scaled fine one-box bound; the extra content is membership of the exact non-Wilson coarse action in a controlled strong-coupling class.
- **Exact non-Wilson mismatch (`PROVED` series inherited):** one-step 4D coarse marginals `a_1=β^4/128−β^6/768+β^8/1536+O(β^10)`, `a_2=β^8/110592+O(β^10)`; matching `a_1` to a single Wilson `β_eff` predicts `a_2=β^8/32768`, ratio `8/27`, mismatch `19β^8/884736`; connected bent two-plaquette residual `3β^10/524288+O(β^12)`. Single-Wilson reference actions are impossible already at order `β^8`.
- **CB1 telescope:** `ψ_fine=ψ_coarse+Σ_r Δψ_r`, `|ΣΔψ_r|≤Σ_r(2ε_{r,1}+ε_{r,2})`; with the repaired §1 threshold use `ε_*=1/4096` for `X≤1/8192`, or `ε_*=1/4097` with `X≤1/8194`/purity/`ψ≤1/4097`. Bounding `‖W_r‖` alone is insufficient (time-slice residual costs `T^3`; scale-uniform tolerances `≲10^{-94}`-`10^{-1563}` in the star-box arithmetic).
- **Strong-coupling frontier:** available 4D certificates `β≤0.3626` or conditional `0.3633`/`β_*=0.04244`, far below crossover `≈1-2.2`; finite truncations are positivity-limited (`N_pos~α_*β`, `α_*=2.2334…`; `N_99~2√β`).
- **Actual 4D SU(2) `(CB0)`, `(CB1)`, `(UPT)`: `OPEN`.** No actual-Wilson counterexample is known; the repaired spectral inequalities do not supply crossover class membership.

---

## 5. Consumer bridges: C07, C16, C17 (exact dependency separation)

| Campaign | What this slot changes | What remains `OPEN` |
|---|---|---|
| **C07** non-KP polymer positivity | Theorem 3 gives a new **proved positive connected-support subclass** (oriented degree-2 square networks); exact equivalence (report) says a positive connected-support gas exists iff `I(A)≥0` for all connected closed supports, so a global sign theorem would complete positivity (but not FKG/BL). New census supports sign search. | Global `I(A)≥0` beyond degree-2 orientable; non-KP thresholds `β_KP≈1.4026`, `β_S≈1.4043`; no FK/FKG/BL gain; local positivity ceiling unchanged. |
| **C16** O4c/LOC2/23-pairing | No change to O4 chain; CB1 spectral repair is a terminal-landing budget statement independent of `(O4c)`. Keep `(O4a)+(O4b+)+(O4c)` conditional and distinct from `c2≤B_L`/`(P)`. | `(O4c)` print-only/conditional, `(O4-unif)`, `c2≤B_L`, `c2=B_L`, history independence; O4 does not feed Smith existence half or gap without `c2≤B_L+(P)`. |
| **C17** literal L10/(SI+)/Theorem T+ | Terminal landing `(CB0)/(CB1)` does not use literal L10 or `(SI+)`; our repair changes only the CB1 error budget/datum consistency. | Literal L10, `(SI+)`, `B_eff≤B_L/=B_L`, transient control; all `OPEN`. |

**Dependency DAG (acyclic):** `(REF)_KP + (CF)_SN ⇒ (UCA*_RT) ⇒ E`; `(UCA*_RT) ⇒` KP-size error `≤2/137`; `(CB0)_X/CB1 (repaired) ⇒ E` through exact block propagation/tuning; `(O4c)`/L10 are existence-side separate roots; `E ⇒` uniform gap/thermal trace (Smith) `⇒` mass gap conditional chain. Actual Wilson roots `(REF)_KP`, `(CF)_SN`, `(UCA*_RT)`, `E`, `(CB0)/(CB1)` are all `OPEN`.

---

## 6. Reproducibility and exact labels

- `checks.py` → `checks.log`: pure Python 3 stdlib, deterministic, reads no files, **25 PASS / 0 FAIL** (exact `Fraction`/90-digit `Decimal`: CB1 inequalities, `x_*` bracket, rank/multiplicity checks, wrapping arithmetic, `6j` signs, degree-2 surface formula).
- `explore_search.py`, `random_search2.py`, `search3d.py`, `search3d_planes.py`: exact all-fundamental amplitude search scripts (import read-only report `seamlib`/`sn_v3`); `search.log` records the latest short rerun; full reported runs: seed 7/25 s -> 425 positive on `2^4`; seed 3/25 s -> 3,779 positive on `3^4`.
- Inherited constants checked: `2/137=30/2055`; `1/8192<1/4097<1/4096`; `2/8192−1/4097=1/16781312`; `k=1/4097` vs `17/15`, `463` monomials, `M=4a+8=32` at `a=6` (unchanged; only cited as inputs to consumer bridges).

**Final labels:** `PROVED` - Theorem 1 (spectral threshold identities (1), universal failure at `X_T≥1/8192`, rank/multiplicity impossibility, corrected CB1 statements) and Lemma 1 (wrapping 32); Theorem 3 (degree-2 orientable spin-network positivity `2^{L−E}>0`) and exact `6j` sign values. `PROVED-CONDITIONAL` - Lemma 2 and chain `(REF)_KP+(CF)_SN ⇒ (UCA*_RT) ⇒ E` on standard KP/tree-graph; exact propagation/telescope statements on earlier working reports inputs. `NUMERICAL` - random census 425 (`2^4`) + 3,779 (`3^4`) positives, zero negatives; `x_*` decimal; `g(x_0)` margin. `COUNTEREXAMPLE` - abstract non-embeddable `−1/8`; literal `(UCA)` `D=2.547285`; `E⇏(UCA*)` tower; rank-2/universal CB1 obstruction (every spectrum `X_T≥1/8192` has `ψ_T>1/4097`); bare reference failure at `β_eff=2.2` (inherited). `OPEN` - global lattice sign `I(A)≥0` for all supports (in particular degree≥4/non-orientable); actual-Wilson `(REF)_KP`, `(CF)_SN`, `(UCA*_RT)`, `(CB0)`, `(CB1)`, `(UPT)`, `E`, `(O4c)`, literal L10, `(SI+)`, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
