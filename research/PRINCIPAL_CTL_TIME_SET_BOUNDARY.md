# Principal-box `(CTL)_s`: shortest-chain audit, `(U)_a` limit-measure structure, and the bounded Blaschke-convergent boundary leaf

## Integrator card

- **Campaign / role:** Principal-box limit campaign (`C02-L1`) · Proof/Breach 1 (P1).
- **Exact claims and labels:**
  1. **Shortest-chain audit (`PROVED`, abstract positive trace-class; inherited statements re-derived and checked).** For every fixed physical box scale `s>0` and centre sector `e∈Z_2^3`, `(CTL)_{s,e} ⇔ (I)_{s,e} ∧ (U)_{s,e,(0,1)}`: integer-time convergence plus uniform tightness on `(0,1)` (earlier report, earlier report). Under `(P)_{s,e}`, `(CTL)_{s,e} ⇔ (U)_{s,e}` via the counting/layer-cake tail lemma. Cubic symmetry reduces the eight sectors to four Hamming-weight representatives; the Walsh transform identifies `(I)_s` with convergence of the eight centre-twisted normalized finite-torus traces at all positive integers. The precise actual-Wilson failing lemmas remain `(L-UV)` (uniform small-time sector tightness) and `(L-TT)` (integer-time twisted-trace convergence); both stay **`OPEN`** for actual 4D `SU(2)` Wilson.
  2. **New Theorem A - `(U)_a` limit-measure structure (`PROVED`, abstract positive trace-class).** Let `ρ_{N,j}∈(0,1]` be the excited eigenvalues of a positive trace-class contraction, `L_N(t)=Σ_j ρ_{N,j}^t`, and assume `(U)_a`: `sup_N L_N(a)≤A<∞`. Let `μ_N=Σ_j δ_{ρ_{N,j}}` be the counting measure and `ν_N(dρ)=ρ^a μ_N(dρ)`. Every weak-`*` subsequential limit `ν` of `ν_N` on `[0,1]` has the form
     `ν = m_0 δ_0 + Σ_{r∈S_ν} m_r r^a δ_r`, with `m_0≥0`, `m_r∈Z_{≥0}`, `S_ν⊂(0,1]` countable, and `#{r∈S_ν: r≥ε} ≤ ⌊A/ε^a⌋` for every `ε>0`. In particular, the `(U)_a`-admissible limit measures are exactly the `r^a`-integer atomic measures (plus arbitrary mass at `0`). Consequently `L_N(t)` converges for every `t>a` iff all weak limits agree on `(0,1]`.
  3. **New Theorem B - exact boundary-leaf reduction (`PROVED` equivalence; the bounded Blaschke-convergent leaf is reduced to an explicit admissible-annihilator lemma `(MA)_Λ`).** Fix `a>0` and `Λ⊂(0,∞)`. Say `(MA)_Λ` holds if there are distinct `r_i∈(0,1]` and nonzero integers `m_i∈Z` (countably many, finitely many `≥ε`) with `Σ_i |m_i| r_i^a<∞` and `Σ_i m_i r_i^{a+λ}=0` for every `λ∈Λ`. Then: for every positive trace-class family satisfying `(U)_a`, convergence of `L_N(a+λ)` for all `λ∈Λ` implies convergence on `(a,∞)` **iff** `(MA)_Λ` fails. If `(MA)_Λ` holds, an explicit alternating finite-atomic positive trace-class family satisfies `(U)_a`, converges at every `a+λ`, and fails convergence at some `t*>a`. For finite `Λ` solutions exist (exact example below); for infinite bounded Blaschke-convergent `Λ` (e.g. `Λ={1/k²}`), the existence of a compatible annihilator `(MA)_Λ` is the exact remaining **`OPEN`** leaf. The classical Müntz-Szász/Blaschke theorem gives only a general finite signed measure annihilator, not a compatible one; Theorem A shows why that does not settle `(MA)_Λ`.
  4. **Sharpness of the Müntz-Szász layer (`PROVED`, finite-measure Laplace class; not trace-class).** For every `Λ⊂(0,∞)` with `Σ_{λ∈Λ} λ/(1+λ²)<∞` there is a nonzero finite signed measure `σ` on `[0,1]` with `∫ x^λ dσ(x)=0` for all `λ∈Λ`. Splitting `σ=σ_+−σ_-` gives two distinct finite positive measures with identical Laplace transforms on `Λ` and different transforms elsewhere. This is a counterexample only in the unrestricted finite-measure Laplace class; it is **not** a positive trace-class `(U)_a` counterexample because its weights need not lie in `r^a Z` (Theorem A).
- **Scope:** Theorems A/B are abstract positive-trace-class/measure statements. The finite-measure sharpness statement is labelled exactly as such. **No result here proves or refutes actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, the mass gap, or Clay.** Actual-Wilson inputs `(L-UV)` and `(L-TT)` remain `OPEN`; the bounded-boundary leaf `(MA)_Λ` is an abstract propagation leaf, not an actual-Wilson input.
- **Constants (re-checked, pure stdlib):** `c=1/8192=2^{-13}=1.220703125×10^{-4}`; `δ=e^c−1` bracketed in `(1.2207776338377107e-4, 1.2207776338377108e-4)`; `a_*=log(1/δ)=9.010852311502157…`; `log 2>c` (`log2/c≈5678.26`); `2/137=0.0145985401459854>c`; `C_*=1708/25`, `C_*D_*=3416/3425`, `log(3425/3416)=0.002631195787865…`; pinning margins `(32/63)^8/64=6.9230179388×10^{-5}<c`, `((32/63)^{15/2}/64)^2=9.4358599×10^0<(1/8192)^2`; PTE(4,3) traces `2,18/13,14/13` and difference `720/28561` at `t=4`; sparse sums `{1+1/k²}` partial `K=24`: `1.0877172841…` with tail `≤1/24`; `{1+2^{-k}}` partial `K=40`: `0.8830930036…`; `{1+1/k}` bounded below by `(1/2)Σ1/k`.
- **Files:** `REPORT.md` (this note); `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, no file reads; **24 PASS / 0 FAIL**). Reproduce: `python3 checks.py > checks.log`.
- **One-line public summary:** The principal-box trace-limit shortest chain is audited, the exact `(U)_a` weak-limit structure is characterized (atoms are `r^a`-integer counting measures), and the bounded Blaschke-convergent time-set boundary leaf is reduced exactly to an admissible-annihilator lemma, with exact sharpness in the unrestricted finite-measure class.
- **Opening exploited → result → ledger status change.** Opening: the explicit `OPEN` leaf in earlier report Theorem E1 ("bounded infinite Blaschke-convergent time sets `S⊂(a,∞)` accumulating at boundary `a`, e.g. `S={1+1/k²}`, remain OPEN") and the earlier report/earlier report shortest chain `(CTL)_{s,e} ⇔ (I)_{s,e} ∧ (U)_{s,e,(0,1)}`. Result: Theorem A (new exact structure of `(U)_a` limit measures), Theorem B (exact iff reduction of boundary propagation to the compatible atomic annihilator `(MA)_Λ`, with explicit alternating trace-class counterexample if `(MA)_Λ` holds), and exact finite-measure sharpness. Ledger change: **C02-L1** propagation boundary leaf reduced to one explicitly stated, quantitatively structured lemma `(MA)_Λ`; inherited shortest-chain claims/constants independently re-verified; no actual-Wilson input is closed. All actual-Wilson targets remain **`OPEN`**.
- **Ledger item moved:** C02-L1 (propagation/time-set boundary and shortest-chain audit).

---

## 1. Exact principal-box dictionary and shortest chain

Fix `s>0`, `N≥1`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, spatial torus side `2T_N`, and a principal sequence `β_N→+∞` with `ℓ(β_N)=log N+C(h)+o(1)`. Let `R_{N,s}=T_N(β_N)/‖T_N(β_N)‖` be the normalized positive trace-class Wilson transfer operator on gauge-invariant wavefunctions, with simple Perron eigenvalue `1`; let `r_{N,j}∈(0,1]` be its excited eigenvalues (with multiplicity), `E_{N,j}=−N log r_{N,j}≥0`, centre sectors `e∈Z_2^3`, and
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e} e^{-tE_{e,j}^{(N,s)}}=\sum_{j\ge j_e}\rho_{e,N,j}^{\,t},\qquad \rho_{e,N,j}:=e^{-E_{e,j}^{(N,s)}}=r_{e,N,j}^{N}\in(0,1]\ \ (t>0).
\]
Note the shifted eigenvalue `ρ=r^N`, so abstract `L_N(t)=Σ ρ_{N,j}^t` corresponds to physical time `t`; `X_N(s)=log Tr R_{N,s}^{T_N}=log(1+Σ_e L_{e,N}^{(s)}(s_N))`. Define for each `s,e`:
- `(CTL)_{s,e}`: `∀t>0`, `L_{e,N}^{(s)}(t)` converges in `[0,∞)`;
- `(U)_{s,e,I}`: `sup_N L_{e,N}^{(s)}(t)<∞` for `t∈I`; `(U)_{s,e}=(U)_{s,e,(0,∞)}`;
- `(I)_{s,e}`: `L_{e,N}^{(s)}(m)` converges for every integer `m≥1`;
- `(P)_{s,e}`: ordered finite-level convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(∞,s)}<∞` for every fixed `j`.

### 1.1 Re-derived shortest chain (`PROVED`, abstract; earlier report, earlier report)

**Theorem 1.** For every fixed `s>0` and sector `e`:
\[
(CTL)_{s,e}\iff (U)_{s,e}\wedge (I)_{s,e}\iff (I)_{s,e}\wedge (U)_{s,e,(0,1)}.
\]
Under `(I)_{s,e}`, tightness on `[1,∞)` is automatic by log-convexity and convergence holds on `[1,∞)`. Under `(P)_{s,e}`, `(CTL)_{s,e} ⇔ (U)_{s,e}`.

*Proof audit.* `(CTL)⇒(U)∧(I)` is immediate. Conversely, drop `e`, put `L_N(t)=Σ_j e^{-tE_{N,j}}` with finite multiplicities and `E_{N,j}≥0`. For each `N`, `F_N(z)=Σ_j e^{-zE_{N,j}}` is holomorphic on `H_a={Re z>a}` for every `a>0` and uniformly bounded by `sup_N L_N(a)<∞` (from `(U)`). Montel gives locally uniform convergence of subsequences; two subsequential limits `F,G` differ by a bounded holomorphic `D` on `H_a` vanishing at all integers `m>a`. Shifting `w=z−a`, the Blaschke sum `Σ_{m>a}(m−a)/(1+(m−a)^2)=∞` (terms `~1/m`), so half-plane Blaschke uniqueness gives `D≡0`. Hence `F_N→F` locally uniformly on `H_a`, and `a↓0` yields convergence for every `t>0`.

For `(I)⇒` tightness on `[1,∞)`: `L_N(t)=Σ_j (e^{-E_{N,j}})^t`; Hölder gives, for `t=m+1−θ` with `θ∈(0,1)`, `L_N(t)≤L_N(m)^θ L_N(m+1)^{1−θ}`, so convergence of `L_N(m),L_N(m+1)` yields uniform bounds on `[m,m+1]`. Convergence on `t>1` also follows by applying the Müntz-Laplace argument with `a>1` and integer times `m>a`. For the `(P)+U` tail repair, the layer-cake count `ν([0,R])≤C e^{(t/2)R}` gives the explicit tail `Σ_{E_j>R}e^{-tE_j}≤2C e^{-(t/2)R}` (earlier report Lemma T; checked). ∎

**Sector/Walsh dictionary (`PROVED`, finite-`N` identities; earlier report Thm 3).** Cubic coordinate permutations make the eight sectors collapse to four Hamming-weight representatives `{000,100,110,111}`; centre twists `C_k` (`k∈Z_2^3`) act on sector `e` by `χ_e(k)=(−1)^{k·e}` and satisfy
\[
\delta_{e,0}+L_{e,N}^{(s)}(t)=\frac18\sum_{k\in Z_2^3}\chi_e(k)\operatorname{Tr}(C_k R_{N,s}^{\,t}),\qquad
\operatorname{Tr}(C_k R_{N,s}^{\,m})=\frac{\operatorname{Tr}(C_k T_N^m)}{\lambda_0(T_N)^m}\quad(m\in\mathbb N_{\ge1}),
\]
with `Tr(C_k T_N^m)` the twisted finite-torus partition function on spatial side `2T_N` and temporal extent `m`. Thus `(I)_s` is exactly convergence of the eight twisted normalized traces at every positive integer `m`.

**Actual-Wilson failing lemmas (`OPEN`, actual 4D SU(2) Wilson).** The two non-automatic inputs of Theorem 1 are:
- **`(L-UV)`:** for every fixed `s>0`, every sector `e` (four cubic representatives suffice), `sup_N L_{e,N}^{(s)}(t)<∞` for all `t∈(0,1)` (equivalently `t_U=0`, equivalently a uniform subexponential physical level-counting bound).
- **`(L-TT)`:** convergence of `L_{e,N}^{(s)}(m)` for every integer `m≥1`, `s>0`, `e`; equivalently convergence of the eight centre-twisted normalized finite-torus traces at every `m≥1`.

Both remain `OPEN` for actual Wilson at principal tuning. No actual-Wilson principal-tuned counterexample is known.

---

## 2. New Theorem A: exact structure of `(U)_a` weak limit measures

Let `(ρ_{N,j})_{j≥1}⊂(0,1]` have finite multiplicities, `L_N(t)=Σ_j ρ_{N,j}^t`, `μ_N=Σ_j δ_{ρ_{N,j}}` (counting measure; zero eigenvalues ignored), and assume `(U)_a`: `sup_N L_N(a)≤A<∞`. Set
\[
\nu_N(dρ):=ρ^a\,\mu_N(dρ).
\]
Then `ν_N` are finite positive Borel measures on `[0,1]` with total mass `L_N(a)≤A`.

**Theorem A (`PROVED`).** Every weak-`*` subsequential limit `ν` of `(ν_N)` on `[0,1]` is purely atomic on `(0,1]` of the form
\[
\nu=m_0\,\delta_0+\sum_{r\in S_\nu}m_r r^a\,\delta_r,
\]
where `m_0∈[0,A]`, `S_ν⊂(0,1]` is countable, `m_r∈Z_{≥0}` for every `r∈S_ν`, and for every `ε>0`
\[
\#\{r\in S_\nu: r\ge ε\}\le\left\lfloor\frac{A}{ε^a}\right\rfloor.
\]
Moreover `ν((0,1])=Σ_{r∈S_ν}m_r r^a≤A−m_0`, and `L_N(t)` converges for every `t>a` if and only if every two weak-`*` subsequential limits `ν,ν'` agree on `(0,1]` (equivalently have equal `∫r^{t−a}dν` for all `t>a`).

**Proof.** For `ε>0`, every eigenvalue `ρ_{N,j}≥ε` contributes at least `ε^a` to `ν_N([ε,1])≤L_N(a)≤A`; hence
\[
K_N(ε):=\#\{j:\rho_{N,j}\ge ε\}\le \left\lfloor A/ε^a\right\rfloor.
\]
Pass to a subsequence on which `K_N(1/m)` is eventually constant for `m=1,2,…` (diagonal extraction) and, for each `m`, the ordered list of the first `K_N(1/m)` eigenvalues in `[1/m,1]` converges in the compact set `[1/m,1]`. For `m=1` this already gives a finite list of limiting atoms in `[1,2]` (trivial) and, recursively, the list in `[1/m,1]` is finite; the resulting weak limit on `(0,1]` is the countable sum of atoms at cluster points `r` with weights `Σ_{i:ρ_i→r}r^a=m_r r^a`, where `m_r∈Z_{≥1}` is the size of the cluster. The counting bound follows from `K_N(ε)≤⌊A/ε^a⌋`. Mass at `0` is the only possible non-atomic/accumulation part and does not affect `∫r^{t−a}` for `t>a` (since `0^{t−a}=0`). Conversely, if all weak limits agree on `(0,1]`, then for each fixed `t>a` the function `r↦r^{t−a}` is continuous on `[0,1]` with value `0` at `0`, so `L_N(t)=∫r^{t−a}dν_N` has all subsequential limits equal and hence converges; if two limits differ on `(0,1]`, uniqueness of finite Laplace transforms on `(0,1]` (the sequence `r^n`, `n≥1`, already determines the measure on `(0,1]`) supplies `t>a` with different integrals, so convergence fails. ∎

**Remark A1 (why `(MA)_Λ` is not a mere measure-existence question).** A weak limit of `(U)_a`-tight counting measures is not an arbitrary finite measure: at each positive atom `r`, its weight must be an **integer multiple of `r^a`**. This quantisation is inherited from the counting measure `μ_N` and is absent in earlier report Theorem T1(a) and in classical Müntz-Szász/Blaschke counterexamples.

---

## 3. New Theorem B: exact reduction of the bounded Blaschke-convergent boundary leaf

Let `a>0`, `Λ⊂(0,∞)`. Call a family `{(r_i,m_i)}_{i}` an **admissible annihilator** and write `(MA)_Λ` if:

- `r_i∈(0,1]` are distinct, `m_i∈Z` are nonzero integers, `Σ_i|m_i|r_i^a<∞`, and for every `ε>0` only finitely many `r_i` satisfy `r_i≥ε`;
- `Σ_i m_i r_i^{a+λ}=0` for every `λ∈Λ`.

Equivalently, `ν_+−ν_-` is a difference of two finite positive atomic measures whose atoms have weights `|m_i|r_i^a`, each in `r_i^a Z_{≥0}`, and its Laplace transform vanishes on `a+Λ`.

**Theorem B (`PROVED`, abstract equivalence).** Fix `a>0`, `Λ⊂(0,∞)`. The following are equivalent:
1. For every positive trace-class family satisfying `(U)_a`, convergence of `L_N(a+λ)` for all `λ∈Λ` implies convergence of `L_N(t)` for all `t>a`.
2. `(MA)_Λ` fails (there is no nonzero admissible annihilator for `Λ`).

**Proof.** (2)⇒(1): Assume `(U)_a` and convergence on `a+Λ`. Let `ν,ν'` be any two weak-`*` subsequential limits of `ν_N=ρ^a μ_N`. Then `∫r^λ dν=∫r^λ dν'` for all `λ∈Λ`, so their difference, restricted to `(0,1]`, is an admissible annihilator with `m_r∈Z` (signed difference of the integer weights `m_r` from Theorem A; atom sets `r` may differ, so collect distinct radii and subtract integer multiplicities). By (2), `ν|_{(0,1]}=ν'|_{(0,1]}`. Theorem A gives convergence for all `t>a`.

(1)⇒(2) contrapositive: suppose `(MA)_Λ` holds with atoms `r_i`, integers `m_i`. Define finite positive counting measures `μ_{+,N}` (for even `N`) and `μ_{-,N}` (for odd `N`) using the first `N` indices:
- even `N`: for each `i≤N` with `m_i>0`, put `m_i` eigenvalues at `r_i`; for `m_i<0`, omit;
- odd `N`: for each `i≤N` with `m_i<0`, put `|m_i|` eigenvalues at `r_i`; for `m_i>0`, omit.
If some `r_i=1`, approximate it by `r_{N,i}=1−ε_N→1` along the block (with the same multiplicity `m_i`); all limits below depend only on `r_i^{a+λ}`, so this does not change them, while every finite-`N` top eigenvalue `1` remains simple. Add a simple vacuum eigenvalue `1` (one-dimensional neutral top sector) and define `L_N(t)=Σ_{j=1}^{\#\text{excited}}ρ_{N,j}^t`. Then `L_N(a)≤Σ_i|m_i|r_i^a<∞` for all `N` (`(U)_a`). For each fixed `λ∈Λ`, as `N→∞` along even and odd subsequences,
\[
L_N(a+λ)\longrightarrow \sum_{i:m_i>0}m_i r_i^{a+λ}
\quad\text{and}\quad
\sum_{i:m_i<0}|m_i|r_i^{a+λ},
\]
and these are equal by `Σ_i m_i r_i^{a+λ}=0`. Hence `L_N(a+λ)` converges to the common value for every `λ∈Λ`. Since the signed measure `σ=Σ_i m_i r_i^a δ_{r_i}` is nonzero and finite on `(0,1]`, its Laplace transform `∫r^{λ}dσ(r)` cannot vanish for every `λ>0` (otherwise σ=0 by uniqueness of finite Laplace transforms); choose `λ_*>0` with `∫r^{λ_*}dσ\ne0`. Then the even and odd subsequences of `L_N(a+λ_*)` converge to distinct values, so `L_N(a+λ_*)` does not converge; `(CTL)_{a}` (convergence at all `t>0`, in particular `a+λ_*`) fails. ∎

**Corollary B1 (endpoint cannot be rescued by boundary accumulation alone).** Under `(U)_{a−δ}` for some δ>0, convergence at any sequence `s_k↓a` forces convergence on `(a−δ,∞)`, hence at `a` and on `(a,∞)`: with `a'=a−δ`, `s_k−a'→δ>0`, so the Blaschke sum `Σ(s_k−a')/(1+(s_k−a')²)` diverges (terms tend to `δ/(1+δ²)>0`) and earlier report T1(a) applies. Thus the bounded boundary leaf is exactly the endpoint phenomenon where tightness is available only at `a`, not below.

**Corollary B2 (finite `Λ`; illustrative compatible annihilator).** `(MA)_Λ` can hold for finite nonempty `Λ`: for `a=1`, `Λ={1}` (time `t=2`), take `r_1=1/2` with `m_1=4` and `r_2=1/3` with `m_2=−9`. Then `4(1/2)^2=9(1/3)^2=1`, so `Σ m_i r_i^{a+λ}=0` at `λ=1`; the atom weights in `ν` are `m_i r_i^a=2` and `−3`. This gives an exact compatible finite-`Λ` annihilator (`checks.log` S4), consistent with the finite-time sharpness families of earlier report Theorem T1(b) for rational finite sets. For infinite bounded Blaschke-convergent `Λ` the status of `(MA)_Λ` is the explicit `OPEN` boundary leaf.

**Proposition B3 (what Müntz-Szász does and does not give; `PROVED`, finite-measure class).** Let `Λ⊂(0,∞)` with `Σ_{λ∈Λ} λ/(1+λ²)<∞` (in particular any bounded infinite set accumulating only at `0`, e.g. `{1/k²}`). By the Müntz-Szász theorem in Blaschke form, `span{x^λ: λ∈Λ}` is not dense in `C[0,1]`; Riesz-Markov gives a nonzero finite signed measure `σ` on `[0,1]` with `∫x^λ dσ(x)=0` for all `λ∈Λ`. Writing `σ=σ_+−σ_-` (Jordan decomposition) gives two distinct finite positive measures with identical Laplace transforms on `Λ` and different transforms at some `t>a`; equivalently alternating between finite atomic weak-`*` approximations gives a family of positive finite atomic measures with `(U)_a` (indeed total mass uniformly bounded) that converges on `Λ` and fails elsewhere **in the unrestricted finite-measure Laplace class**. However, such an `σ` need not satisfy the `r^a Z` atom-weight constraint of Theorem A, so this does not construct a positive trace-class counterexample and does not decide `(MA)_Λ` (indeed, for unbounded sparse `Λ` with `Σλ/(1+λ²)<∞`, earlier report Theorem E1 shows no `(U)_a` trace-class counterexample can exist, while Müntz-Szász still supplies a finite-measure annihilator; the two classes differ). ∎

**Exact status of the boundary leaf.** The leaf left `OPEN` by earlier report Theorem E1 is exactly `(MA)_Λ` for infinite bounded Blaschke-convergent `Λ`; Theorem B is its exact trace-class translation, and Proposition B3 shows that neither the Müntz-Szász finite-measure theorem nor bounded-holomorphic Blaschke uniqueness alone settles it. No claim of closure is made.

---

## 4. Inherited-claim audit and exact checks

All arithmetic and finite identities are re-checked independently in `checks.py` → `checks.log` (`24 PASS / 0 FAIL`, pure Python 3 stdlib, deterministic, no file reads).

| Inherited claim | Source | Audit result |
|---|---|---|
| `c=1/8192=2^{-13}`, `δ=e^c−1` rational interval, `a_*=log(1/δ)=9.010852311502157…`, `log2>c`, `2/137>c`, `C_*=1708/25`, `C_*D_*=3416/3425`, `log(3425/3416)=0.002631195787865…` | earlier working reports/report dossiers; earlier report; earlier report | PASS (exact Fractions / Decimal brackets) |
| Pinning margins `(32/63)^8/64<c`, `((32/63)^{15/2}/64)^2<(1/8192)^2` | earlier report C2; earlier report | PASS exact rational |
| `(CTL)_{s,e} ⇔ (I)_{s,e} ∧ (U)_{s,e,(0,1)}`; log-convexity on `[1,∞)`; Blaschke divergence `Σ(m−a)/(1+(m−a)^2)=∞`; layer-cake tail `2C e^{-(t/2)R}` | earlier report Thm 1-2; earlier report Thm 1/Lemma T; earlier report Thm 2; earlier report Thm AP | Proof re-read; no gap found. PASS log-convexity/monotone sample (`checks.log` S1) |
| Cubic 8→4 orbit reduction; Walsh twist transform; `(I)_s` = eight twisted normalized traces at integers | earlier report Thm 3; earlier report T4/T5 | Exact finite identities; no gap found |
| Sparse Blaschke terms `{1+1/k²}`: `λ/(1+λ²)≤1/k²`, tail `≤1/K`; `{1+2^{-k}}` partial `<1`; `{1+1/k}` `≥1/(2k)` divergent | earlier report §3; earlier report T1(a) | PASS exact Fraction checks (`S2`) |
| PTE(4,3): equal traces `t=1,2,3` (`2,18/13,14/13`), difference `720/28561` at `t=4` | earlier report T1(b); earlier report §4 | PASS exact Fractions (`S3`) |
| earlier report Theorem 6 sector-swap prose `L_e(1)=1/2` vs energy `1` gives `e^{-1}` | earlier report; earlier report erratum | Erratum already recorded by earlier report; corrected total trace `3e^{-t}` and box-11 bound stand. No new erratum |
| earlier report Theorem E1 (`(U)_a` + unbounded convergence set ⇒ convergence on `(a,∞)`) and Corollary 3 floor-correction | earlier report | Proof re-read; largest-atom dominance valid; Theorem A refines its limit-measure claim by recording the exact `r^a Z` quantisation. No contradiction with Müntz-Szász (finite-measure vs trace-class, Prop. B3) |
| Blaschke zero sequence `w_k=1−1/k²` (`k≥2`), `λ_k=−log w_k>0`, `λ_k/(1+λ_k²)≤2.5/k²` (k≤200) | new construction check | PASS (`S5`) |
| Compatible two-atom annihilator `4(1/2)^2=9(1/3)^2=1` at `a=1,t=2`; generic weight `3/7` at `r=3/4` not `r^1·integer` | new (`S4`, `S7`) | PASS exact Fractions |
| Finite grid null vector for exponents `1/j²` (`j≤10`, 11 nodes, 10 constraints), residual `4.8e-57` | new numerical sanity (`S6`) | PASS numerical (not a proof of `(MA)`) |

No additional inherited constant, sign, or quantifier error was found in the C02-L1 chain. **Scope lock:** all PASS checks are exact finite/rational arithmetic or finite-dimensional linear algebra; none is an actual 4D `SU(2)` Wilson estimate or theorem.

---

## 5. Labels, scope, and what remains open

| Claim | Label | Scope |
|---|---|---|
| Shortest chain `(CTL)_{s,e} ⇔ (I)_{s,e} ∧ (U)_{s,e,(0,1)}`; `(P)⇒[(CTL)⇔(U)]`; cubic/Walsh dictionary | `PROVED` (abstract positive trace-class; finite-`N` identities) | merged from earlier report/earlier report, re-derived and checked here; not actual 4D Wilson |
| Theorem A: `(U)_a` weak limit measures are `ρ^a`-integer atomic, bounded atom count in `[ε,1]`; convergence all `t>a` iff limits agree on `(0,1]` | `PROVED` (abstract positive trace-class/measure theory) | new; sharpens earlier report E1 limit-measure analysis |
| Theorem B: boundary propagation holds iff no admissible integer annihilator `(MA)_Λ` exists; explicit alternating positive trace-class counterexample when it exists | `PROVED` equivalence (abstract) | new; exact reduction of earlier report OPEN leaf |
| Corollaries B1-B2: tightness below `a` bypasses boundary; exact compatible finite-`Λ` annihilator | `PROVED` (abstract/exact) | new |
| Proposition B3: Müntz-Szász finite-measure counterexamples exist for finite Blaschke sum; not trace-class `(U)_a` counterexamples | `PROVED` (finite-measure Laplace class) | new sharpness; scope explicitly finite-measure, not positive trace-class |
| `(MA)_Λ` for infinite bounded Blaschke-convergent `Λ` (e.g. `Λ={1/k²}`) | **`OPEN`** | exact remaining abstract boundary leaf; not an actual-Wilson input |
| `(L-UV)` and `(L-TT)` for actual 4D `SU(2)` Wilson at principal tuning | **`OPEN`** | precise actual-Wilson failing lemmas; no actual-Wilson proof/counterexample |
| Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap, Clay | **`OPEN`** | unchanged |

**Credits (internal only; no external data or unlicensed material).** earlier report/046/047/048 seed theorems; earlier report shortest chain, cubic/Walsh dictionary, rational `t_U=p_0` family; earlier report reflection-positive finite-matrix realization (not used to overclaim); earlier report shortest-chain repair, Lemma T, nontrivial-RG obstruction; earlier report Theorem E1 and sparse-set tables; earlier working reports/report campaign ledgers/dossiers for constants and errata. All new mathematical statements above are stated in their exact abstract scope; no toy, finite-group, 2D, or model-class result is presented as an actual 4D Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
