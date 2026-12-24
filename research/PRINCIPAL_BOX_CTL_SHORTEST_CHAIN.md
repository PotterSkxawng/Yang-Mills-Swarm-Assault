# Principal-box limit `(CTL)_s`: shortest proof chain, exact cubic/Walsh reductions, and a sharp `t_U=p_0` obstruction for the unique missing Wilson input

## Integrator card

- **Claims / labels.**
  1. **Shortest chain (`PROVED`):** for every box scale `s>0`, `(CTL)_s ⇔ (U)_s ∧ (I)_s`, and exactly `(CTL)_s ⇔ (I)_s ∧ (U)_{s,(0,1)}`: under integer-time convergence `(I)_s`, uniform tightness on `[1,∞)` is automatic by log-convexity and all remaining uniform-tightness content is confined to `t∈(0,1)`.
  2. **Exact cubic/Walsh reductions (`PROVED`):** on cubic principal boxes the 8 centre sectors collapse to the 4 Hamming-weight orbits (`1+3+3+1`); the Walsh transform gives `δ_{e0}+L_{e,N}(t)=(1/8)Σ_k χ_e(k)Tr(C_k R_N^t)` for all `t>0`, so `(I)_s` is exactly convergence of the 8 centre-twisted normalized transfer traces at every positive integer `m`.
  3. **Sharp failing-lemma obstruction (`PROVED`/`COUNTEREXAMPLE`, abstract positive trace-class spectra):** for every rational `p_0=r/q∈(0,1)` there is an exact integer-multiplicity family with `(I)_s` convergence, `(B_tun)` at box `1`, and trace convergence for all `t≥p_0`, yet sharp tightness exponent `t_U=h_+=h_-=p_0` and `(CTL)_s` failure on `(0,p_0)`. Thus `(U)_{(0,1)}` is logically independent of `(I)` and of every fixed-time trace bound; it is the unique open Wilson input in the chain.
  4. **Sectorwise vs total traces (`PROVED` + `COUNTEREXAMPLE`):** `(P)` in every sector plus total trace tightness implies sectorwise `(CTL)`; without `(P)`, a cubic-orbit-symmetric compensated swap family has identical total traces `3e^{-t}` for all `N` (hence total `(CTL)`, `(U)`, `t_U=0`, and `(B_tun)` at box `11`) while four of eight sector traces fail at `t=1`. The "all `e`" quantifier of `(CTL)_s` is strictly stronger than total trace convergence even with exact cubic symmetry.
  5. **Inherited audit:** constants, floor criterion, PTE table, sharp-tail witness, 2D SU(2)/U(1)/`Z_q` benchmarks and the 4D `Z_2` `1³` `T=15` bound reproduce. Two errata recorded: the dossier shorthand `{Ns/L}<1/L` for the single-step floor criterion must read `{Ns}<1/L`; and `s_*=2.122598915422` is the leading `m=1`-only approximation while the true 2D SU(2) threshold is `2.1225989508054869…` (difference `3.54×10^{-8}` from `m≥2` terms).
- **Scope.** Every `PROVED` item is exact analysis, exact finite arithmetic, or an abstract positive trace-class spectral theorem. The sharp spectra in items 3-4 are abstract counterexamples, **not** actual 4D SU(2) Wilson dynamics. **Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)` and Smith `E` remain `OPEN`.** No Clay or top-tier/a breakthrough claim.
- **Constants.** `c=1/8192=2^{-13}=1.220703125×10^{-4}`; `δ=e^c−1=1.2207776338377108×10^{-4}`; `a_*=log(1/δ)=9.010852311502157…`; `2/137=0.0145985401459854`; `C_*=1708/25`, `C_*D_*=3416/3425`, `log(3425/3416)=0.0026311958…`; pinning margins `(32/63)^8/64≈6.9230179387639×10^{-5}<c` and `(32/63)^{15/2}/64≈9.7138354535×10^{-5}<c`; exact rational envelope `c<δ<c/(1−c)`.
- **Files.** `REPORT.md` (this note); `checks.py` (pure Python 3 stdlib, deterministic, no file reads, no network, no randomness) → `checks.log` (**7684 PASS / 0 FAIL**).
- **One-line public summary.** A complete short proof chain reduces the principal-box trace limit to integer-time convergence plus small-time uniform tightness, proves cubic-sector and Walsh-twist reductions, and isolates the small-time tightness lemma as sharp and unavoidable with exact rational families.
- **Opening exploited → result → ledger change.** earlier report Theorem 1 and earlier report Theorem AP give `(CTL)⇔(U)+(I)`; exploiting their proof shows `(I)` automatically supplies `(U)` on `[1,∞)`, leaving `(U)_{(0,1)}` as the single open input. earlier report's tightness exponent and earlier report's exact rational family (`p_0=3/4`) are generalized to every rational `p_0∈(0,1)`; earlier report's cubic-symmetry/Walsh dictionary and orbit bookkeeping are completed with the sector-swap obstruction. **C02-L1 status change:** from an unstructured open reduction to a line-locked two-input equivalence, an exact four-sector/twist dictionary, and a sharp obstruction locating the unique failing lemma `(U)_{(0,1)}`; actual-Wilson `(CTL)_s` remains `OPEN`.

---

## 1. Exact principal-box dictionary (quoted/re-derived)

Fix `s>0`, `N≥1`, lattice spacing `a_N=1/N`, `T_N:=⌊Ns⌋`, `s_N:=T_N/N→s`, spatial lattice torus side `2T_N` (physical side `2s_N`). Let `β_N→+∞` be a principal sequence with `ℓ(β_N)=log N+C(h)+o(1)` (`ℓ(β)=β/c_1−(51/121)log(1+β/4)`, `c_1=11/(3π²)`; `QUOTE` CONTINUUM_HAM), and let `R_{N,s}=T_N(β_N)/‖T_N(β_N)‖` be the normalized positive trace-class Wilson transfer operator on the gauge-invariant spatial Hilbert space (simple Perron eigenvalue `1`). With `H_{N,s}:=−N log R_{N,s}`, centre decomposition `e∈Z_2^3`, and ordered sector eigenvalues `E_{e,j}^{(N,s)}` (`j≥1` for `e=0` after removing the vacuum, `j≥0` for `e≠0`),
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad
\theta_N(t):=\sum_{e\in\mathbb Z_2^3}L_{e,N}^{(s)}(t),
\]
\[
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\!\bigl(1+\theta_N(s_N)\bigr).
\tag{1.1}
\]
These are exact finite-`N` identities (no approximation). For each fixed `s` define:
- `(CTL)_s`: for every `e∈Z_2^3` and every `t>0`, `L_{e,N}^{(s)}(t)→L_{e,\infty}^{(s)}(t)∈[0,∞)`.
- `(U)_s`: for every `e∈Z_2^3` and every `t>0`, `sup_N L_{e,N}^{(s)}(t)<∞` (equivalently `sup_N θ_N(t)<∞`).
- `(I)_s`: for every `e∈Z_2^3` and every integer `m≥1`, `L_{e,N}^{(s)}(m)` converges in `[0,∞)`.
- `(U)_{s,I}` for an interval `I⊂(0,∞)`: the bound in `(U)_s` restricted to `t∈I`.
- `(P)_s`: for every `e` and every fixed `j`, `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` (ordered finite spectral convergence; no escape).

All four are statements about actual 4D SU(2) Wilson under the principal tuning and remain `OPEN` except for the abstract equivalences and lower-dimensional/abstract models proved below.

---

## 2. The shortest complete proof chain for C02-L1 (`PROVED`)

### Theorem 1 (two-input equivalence; re-derived from earlier report/048)

For every fixed `s>0` and every sector `e`,
\[
(CTL)_{s,e}\iff (U)_{s,e}\wedge (I)_{s,e}.
\tag{2.1}
\]

**Proof (complete, self-contained).** `(CTL)⇒(U)` is boundedness of a convergent real sequence. `(CTL)⇒(I)` is immediate.

Conversely assume `(U)` and `(I)` in one sector, drop `e`. For each `N` put `E_{N,j}≥0` ordered with finite multiplicities and `L_N(t)=Σ_j e^{-tE_{N,j}}`. Fix `a>0` and `T>a`. The functions `F_N(z):=Σ_j e^{-zE_{N,j}}` are holomorphic on the half-plane `H_a={Re z>a}` and uniformly bounded there by `sup_N L_N(a)=:A_a<∞`. By Montel's theorem, every subsequence `F_{N_k}` has a subsubsequence converging locally uniformly on `H_a` to a bounded holomorphic `F`. If `F,G` are two subsequential limits, `D=F−G` is bounded holomorphic on `H_a` and vanishes at every integer `m>a` (hypothesis `(I)`). With `w=z−a`, the zeros `w_m=m−a` satisfy
\[
\sum_{m>a}\frac{\operatorname{Re}w_m}{1+|w_m|^2}
=\sum_{m>a}\frac{m-a}{1+(m-a)^2}=+\infty
\]
(terms are asymptotic to `1/m` for large `m`). The Blaschke uniqueness theorem for bounded holomorphic functions on a half-plane forces `D≡0`. Hence all subsequential limits agree and `F_N→F` locally uniformly on `H_a`. Evaluating at real `T>a` and letting `a↓0` gives convergence of `L_N(T)` for every `T>0`; finiteness follows from `(U)` (or from `|F(T)|≤A_T`). ∎

### Remark 2.0 (why this is the shortest chain)

The proof uses only `(U)` at positive times and convergence at the integers `m≥1`. No compactness, spectral-gap, positivity-improving, reflection-positivity or sector-coupling hypothesis is used. Thus any actual-Wilson proof of `(CTL)_s` must supply exactly the two inputs `(U)_s` and `(I)_s` (or an equivalent analytic replacement).

### Theorem 2 (sharp location of the open input: integer times saturate `[1,∞)`)

Fix `s>0` and a sector `e`. Assume `(I)_{s,e}`. Then:

1. **Automatic tightness on `[1,∞)`.** For every integer `m≥1` and every `t∈[m,m+1]`,
   \[
   L_{e,N}^{(s)}(t)\le L_{e,N}^{(s)}(m)^{\,m+1-t}\,L_{e,N}^{(s)}(m+1)^{\,t-m}.
   \tag{2.2}
   \]
   Consequently `sup_N L_{e,N}^{(s)}(t)<∞` for every `t≥1`; more precisely, if `M_m:=sup_N max(L_{e,N}(m),L_{e,N}(m+1))<∞` (finite by `(I)` and boundedness of convergent sequences), then `sup_N L_{e,N}(t)≤max(1,M_m)` on `[m,m+1]`.
2. **Exact splitting.** Under `(I)_{s,e}`,
   \[
   (CTL)_{s,e}\iff (U)_{s,e,(0,1)}.
   \tag{2.3}
   \]
3. **Convergence above `1` is also automatic from `(I)`.** If `(I)_{s,e}` holds, then `L_{e,N}^{(s)}(t)` converges for every `t≥1` (indeed locally uniformly on `(1,∞)`): apply Theorem 2 of earlier report (Müntz-Laplace propagation) at `t_0=a` with any `a>1`, using (2.2) for the uniform bound `sup_N L_N(a)<∞`.
4. **Full model form.** For `θ_N=Σ_e L_{e,N}` and the 8 sector traces,
   \[
   (CTL)_s\iff (I)_s\wedge (U)_{s,(0,1)}.
   \tag{2.4}
   \]

**Proof.** (1) For each fixed `N`, `L_N(t)=Σ_j (e^{-E_{N,j}})^t` is a sum of exponentials, so `t↦log L_N(t)` is convex (`log Σ a_j^t` is convex by Hölder; equivalently `L_N(θt_1+(1−θ)t_2)≤L_N(t_1)^θ L_N(t_2)^{1−θ}`). Put `θ=m+1−t∈[0,1]`, so `t=θ m+(1−θ)(m+1)`. Then `L_N(t)≤L_N(m)^θ L_N(m+1)^{1−θ}=L_N(m)^{m+1−t}L_N(m+1)^{t−m}`, giving (2.2). Since `(I)` makes both `L_N(m)` and `L_N(m+1)` convergent and hence bounded, `(U)` holds on `[m,m+1]`; `m≥1` covers `[1,∞)`. (2) Combine (1) with Theorem 1: `(CTL)⇔(U)∧(I)`, and under `(I)` the `[1,∞)` part of `(U)` is automatic, so only `(0,1)` remains. (3) Theorem 2 of earlier report gives convergence for `t>a` whenever `sup_N L_N(a)<∞` and `L_N(m)` converges for all integers `m>a`; with `a=1` and `(I)` this gives `t>1`, and `t=1` is `(I)` itself; taking `a↓1` or `a` arbitrary gives local uniformity on `(1,∞)` (Müntz-Szász on `(a,∞)`). (4) Take the conjunction over the eight sectors; `θ_N(t)≤Σ_e L_{e,N}(t)` and each `L_{e,N}≤θ_N`, so total and sectorwise `(U)` at each fixed `t` are equivalent. ∎

**Consequence (the exact failing lemma).** For actual 4D SU(2) Wilson along the principal tuning, the *entire* remaining content of `(CTL)_s` beyond integer-time convergence is:

> **`(L-UV)` (uniform small-time Wilson UV-tightness).** For every fixed `s>0`, every centre sector `e∈Z_2^3` (equivalently the four cubic Hamming-weight representatives of Theorem 3) and every `t∈(0,1)` (equivalently along one sequence `t_k↓0`),
> \[
> \sup_{N\ge1} L_{e,N}^{(s)}(t)<\infty .
> \tag{2.5}
> \]

Theorem 2 is sharp in the strongest sense: §4 constructs an integer-multiplicity family satisfying `(I)_s`, `(B_tun)` and convergence for all `t≥p_0` with `(U)_{(0,1)}` failing first at an arbitrary `p_0∈(0,1)`. Hence `(L-UV)` is logically independent of every fixed-time trace bound and of all integer moments.

**Counting form (`earlier report` Theorem 3.1, re-audited).** For a sector counting function `n_N(R):=#{j:E_{N,j}^{(s)}≤R}` and tightness exponent `t_U:=inf{t>0:sup_N L_N(t)<∞}`, layer cake gives
\[
L_N(t)=t\int_0^\infty e^{-tR}n_N(R)\,dR,\qquad
t_U=0\iff \forall\varepsilon>0\ \exists C_\varepsilon:\ \sup_N n_N(R)\le C_\varepsilon e^{\varepsilon R}.
\tag{2.6}
\]
The bound `sup_N n_N(R)≤C e^{hR}` with `h<t` yields `sup_N L_N(t)≤Ct/(t−h)` (sharp at `n_N(R)≈e^{hR}`). Thus `(L-UV)` is equivalently `t_U=0`, i.e. a uniform subexponential UV level-counting bound in every sector.

---

## 3. Exact cubic-orbit reduction and Walsh centre-twist dictionary (`PROVED`)

### Theorem 3 (sector/twist dictionary)

1. **Cubic orbit reduction.** On the cubic spatial torus `(2T_N)^3` with the standard Wilson action (`β_N` independent of spatial direction), every coordinate permutation `σ∈S_3` induces a unitary `U_σ` commuting with the transfer operator `R_{N,s}` and mapping centre sector `e` to `σ(e)`. Hence
   \[
   L_{e,N}^{(s)}(t)=L_{\sigma(e),N}^{(s)}(t)\qquad(t>0).
   \tag{3.1}
   \]
   The `S_3`-orbits on `Z_2^3` are the four Hamming-weight classes of sizes `1,3,3,1` (`000`, weight-1, weight-2, `111`). Therefore `(CTL)_s`, `(U)_s`, `(I)_s`, `(P)_s`, `(U)_{(0,1)}` each hold for all eight sectors iff they hold for the four representatives
   \[
   e\in\{000,\ 100,\ 110,\ 111\}.
   \tag{3.2}
   \]
2. **Walsh twist transform.** Let `C_k` (`k∈Z_2^3`) be the centre-twist unitary multiplying links in the three coordinate planes by `(−1)^{k_μ}`; `C_k` commutes with `R_{N,s}`, is self-adjoint, `C_k^2=1`, and acts on sector `e` by `χ_e(k):=(−1)^{k·e}`. Then for every real `t>0` and every `N`,
   \[
   \operatorname{Tr}(C_k R_{N,s}^{t})=\sum_{e\in\mathbb Z_2^3}\chi_e(k)\bigl(\delta_{e,0}+L_{e,N}^{(s)}(t)\bigr),
   \tag{3.3}
   \]
   \[
   \delta_{e,0}+L_{e,N}^{(s)}(t)=\frac18\sum_{k\in\mathbb Z_2^3}\chi_e(k)\operatorname{Tr}(C_k R_{N,s}^{t}).
   \tag{3.4}
   \]
   In particular, at integer `m≥1`, with `λ_0(T_N)=‖T_N‖` the Perron eigenvalue,
   \[
   \operatorname{Tr}(C_k R_{N,s}^{m})=\frac{\operatorname{Tr}(C_k T_N^{m})}{\lambda_0(T_N)^{m}},
   \tag{3.5}
   \]
   where `Tr(C_k T_N^m)` is the finite 4D torus partition function on spatial torus side `2T_N` and temporal extent `m` with centre twist `k` in the spatial planes, and the denominator is the `m`-th power of the top transfer eigenvalue.
3. **Final shortest chain.** Combining (2.4) and (3.4)-(3.5), for each `s>0`
   \[
   (CTL)_s\iff
   \Bigl[\forall k\in Z_2^3,\ \forall m\ge1:\ \operatorname{Tr}(C_k R_{N,s}^{m})\ \text{converges as }N\to\infty\Bigr]
   \ \wedge\
   \Bigl[\sup_N \theta_N(t)<\infty\ \ \forall t\in(0,1)\Bigr],
   \tag{3.6}
   \]
   with only the four sectors (3.2) required for the second bracket and only `k`-classes under the cubic symmetry for the first.

**Proof.** (1) Coordinate permutations are automorphisms of the hypercubic lattice preserving the Wilson weight and the orientation/orientation-reversal pattern (link inversion `U→U†` leaves `cos θ_p` unchanged), hence commute with the transfer kernel; they permute the three planes and therefore conjugate `C_k` and map the sector label `e=(e_1,e_2,e_3)` by permutation. Orbits are by Hamming weight. (2) On sector `e`, `C_k=χ_e(k) I`; summing gives (3.3); orthogonality of the `8×8` Walsh matrix `(χ_e(k))` gives (3.4) (exact `HH^T=8I`). Since `C_k` commutes with `R`, it commutes with `R^t`, and `R^m=T^m/λ_0^m` gives (3.5). (3) Substitute (3.4) into (2.4); `(I)_s` for all sectors is equivalent to convergence of `Tr(C_k R_N^m)` for all `k,m` by invertible Walsh transform at each `m`; total and sectorwise `(U)` are equivalent. ∎

**Scope note.** (3.1)-(3.5) are exact finite-`N` identities for actual Wilson at any `β_N`; they reduce bookkeeping but do **not** prove convergence of either bracket in (3.6) for 4D SU(2). For flux sectors the symmetry orbits coincide with the `S_3`/hyperoctahedral orbits used for twist subsets in earlier report; no factor-7 or sign-orbit shortcut is claimed.

---

## 4. Sharp obstruction: `(I)` carries nothing below `t=1`; `t_U` can be any `p_0∈(0,1)` (`PROVED` / `COUNTEREXAMPLE`)

### Theorem 4 (rational sharp-tightness family)

Fix rational `p_0=r/q∈(0,1)` in lowest terms, and let the physical box scale be `1` (any fixed box scale works by rescaling energies with `s`). Define, for each integer `N≥1`, a single-sector (neutral) positive finite-multiplicity spectrum:
- if `q|N`, write `N=qj` and put multiplicity `M_N:=2^{r j}` at energy `E_N:=N log 2 = qj log 2` (i.e. `M_N` equal excited levels);
- if `q∤N`, take the vacuum-only spectrum (no excited levels; `L_N≡0`).
All other sectors are vacuum-only (no excited levels).

Then:
1. **`(I)` holds with zero limit:** for every integer `m≥1` and all `N`,
   \[
   0\le L_N(m)\le 2^{j(r-qm)}\le 2^{-j}\le 2^{-N/q}\quad(q|N),\qquad L_N(m)=0\quad(q\nmid N),
   \]
   so `L_N(m)→0` for every `m≥1`.
2. **Exact trace formula and convergence set:** along `N=qj`,
   \[
   L_{qj}(t)=2^{j(r-qt)},\qquad
   L_N(t)=0\ \ (q\nmid N).
   \]
   Hence `L_N(t)→0` for every `t>p_0`; `L_{qj}(p_0)=1` for every `j` (so `L_N(p_0)` converges to `1` along the subsequence `q|N` and to `0` otherwise - in particular `(CTL)` already fails at the boundary if nonzero `N` with `q∤N` exist); and `L_{qj}(t)=2^{j(r-qt)}→∞` for every `t<p_0`. With all `N` considered, the convergence set in this sector is `(p_0,∞)` at best; if one restricts to the cofinal sequence `N=qj`, the convergence set is `[p_0,∞)` with divergence on `(0,p_0)`.
3. **Sharp tightness exponent:** `t_U=p_0`, `h_+=h_-=p_0` (for the measure `μ_N=2^{rj}δ_{N log2}` on `N=qj`).
4. **`(B_tun)` holds at box `1`:** since `r−q≤−1`, for `j≥13`, `L_{qj}(1)=2^{j(r−q)}≤2^{-j}≤2^{-13}=c`, and `log(1+L_N(1))<L_N(1)≤c`; `L_N(1)=0` when `q∤N`. Thus `X_N(1)<c` for every `N≥13q` (and `X_N(1)=0` for `q∤N`), so `(B_tun)` is satisfied at scale `1`.
5. **`(P)` fails by total escape:** `E_{N,1}=N log 2→∞` for `N=qj`; every ordered level escapes.
6. **Exact rational witness:** at `p_0=3/4` (`q=4,r=3`), `j=13`: `L_{52}(1)=2^{13(3−4)}=2^{-13}=c` and `X_{52}(1)=log(1+c)<c` (earlier report C4 special case).

**Consequences.**
- `(U)_{(0,1)}` in (2.4) cannot be dropped, weakened to convergence at any fixed finite set of times, or replaced by `(B_tun)`/`X_N(s)≤c` at any box scale: for every `p_0∈(0,1)` the family satisfies `(I)`, `(B_tun)` and convergence on `(p_0,∞)` while failing `(CTL)` on `(0,p_0)`.
- In the worst case, all positive integer moments see only `L_N(m)≤2^{-N/q}`; the entire small-time UV information is invisible to `(I)`.
- The exponent `t_U=p_0` can be placed anywhere in `(0,1)` (and by rescaling energies by `s`, in `(0,s)` at box scale `s`), so no universal upper bound `t_U≤p<1` follows from `(I)`/`(B_tun)`/spectral-gap structure alone. (For uniform `C^0` kernel convergence one has the separate ceiling `t_U≤1`, sharp by earlier report; for HS convergence `t_U≤2`.)

**Relation to earlier report/earlier report.** earlier report constructed the 2D U(1)/SU(2) gauge Poisson-character families with `t_U=c` and HS convergence; earlier report C4 recorded the rational `p_0=3/4` family. Theorem 4 is the exact rational-dyadic interpolation of that witness to every rational `p_0∈(0,1)` with explicit multiplicities `2^{rj}`, `(I)` convergence at every integer and `(B_tun)` at scale `1`; it is an abstract positive-spectrum family, not a claim about actual Wilson.

---

## 5. Sectorwise versus total trace convergence (`PROVED` + `COUNTEREXAMPLE`)

### Theorem 5 (when total tightness upgrades ordered convergence to sectorwise `(CTL)`)

If ordered finite spectral convergence `(P)_s` holds in every sector `e∈Z_2^3` and total trace tightness `sup_N θ_N(t)<∞` holds for every `t>0`, then `(CTL)_s` holds in every sector (and all sectors have infinitely many limit atoms). Equivalently, `(P)_s ∧ (U)_s` (sectorwise `(U)`) implies `(CTL)_s ∧ (P)_s`.

**Proof.** Fix a sector `e`. `(P)` gives for each fixed `j`, `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` with `E_{e,j}^{(\infty,s)}→∞`. For every `φ∈C_c([0,∞))` with compact support, choose `J` with `E_{e,J+1}^{(\infty,s)}>max supp φ+1`. For large `N`, `E_{e,J+1}^{(N,s)}>max supp φ+1`, so all terms `j>J` do not contribute to `∫φ dμ_N`; the finite sum over `j≤J` converges termwise to `Σ_{j≤J}φ(E_{e,j}^{(\infty,s)})`. Hence the counting measures `μ_{e,N}:=Σ_j δ_{E_{e,j}^{(N,s)}}` converge vaguely to the integer counting measure `ν_e:=Σ_j δ_{E_{e,j}^{(\infty,s)}}`. Total `(U)` implies sectorwise `(U)` (nonnegativity). Fix `t>0`; choose `t'=t/2`. Uniform tail bound:
\[
\int_{(R,\infty)}e^{-tE}d\mu_{e,N}\le e^{-(t/2)R}\int_{(R,\infty)}e^{-(t/2)E}d\mu_{e,N}\le e^{-(t/2)R}C_{t/2}\to0
\]
uniformly in `N`, and the same for `ν_e` since `L_{e,N}(t/2)` is bounded and its vague limit has Laplace transform at `t/2`? (Alternatively `ν_e`'s tail is bounded because `E_{e,j}^{(\infty,s)}` has counting bound `ν_e([0,R])≤liminf_N μ_{e,N}([0,R])≤e^{(t/2)R}C_{t/2}` by Portmanteau, giving the same tail bound.) Splitting `[0,R]` and `(R,∞)` and using vague convergence on the compact interval gives `L_{e,N}(t)→∫e^{-tE}dν_e∈[0,∞)`. Applying to all eight sectors gives `(CTL)_s`, and `ν_e([0,∞))=∞` gives `(P)`. ∎

**Remark.** The converse "total trace tightness + total trace convergence ⇒ sectorwise" is false: see Theorem 6. Note also that earlier report's `(CTL)⇔(U)+(V)` applied sectorwise already yields this; the point here is the exact hypothesis pair `(P)` + total `(U)` and its sharpness without `(P)`.

### Theorem 6 (cubic-symmetric compensated sector swap: total `(CTL)` does not imply sectorwise `(CTL)`)

There is an integer-multiplicity positive-spectrum family indexed by `N` with exact cubic-orbit symmetry and exact total trace `θ_N(t)=3e^{-t}` for every `N` and every `t>0`, such that:
1. **Total `(CTL)` holds literally:** `θ_N(t)=3e^{-t}→θ_\infty(t)` for all `t>0`; hence total `(U)` holds (`sup_N θ_N(t)=3e^{-t}`), `t_U=0`, `h_+=h_-=0`, all positive moments converge, and every `(B_tun)`-like total-trace bound holds at box `s=11` (`X_N(11)=log(1+3e^{-11})<3e^{-11}<c`, exact rational bound via `S_{16}(11)>3/c=24576`).
2. **Exact cubic symmetry:** within each Hamming-weight orbit the sector spectra are identical (three weight-1 sectors carry the same spectrum; three weight-2 sectors carry the same spectrum).
3. **Four of eight sectors fail `(CTL)`:** for a weight-1 sector, `L_{e,N}(1)=1/2` for even `N` and `0` for odd `N` (no limit); for a weight-2 sector, `L_{e,N}(1)=0` for even `N` and `1/2` for odd `N`; weight-3 is vacuum-only in both parities; the neutral sector is vacuum-only. Thus sectorwise `(CTL)_s` fails at `t=1` in all three weight-1 and all three weight-2 sectors, while the total trace is identically `3e^{-t}`.

**Proof / construction.** For even `N`: put one excited atom at energy `1` (multiplicity `1`) in each of the three weight-1 sectors; all other sectors vacuum-only. For odd `N`: put one excited atom at energy `1` in each of the three weight-2 sectors; all other sectors vacuum-only. Spectra are constant on each cubic orbit by construction and have integer multiplicities. Total excited trace `θ_N(t)=3e^{-t}` in both parities. Individual sector traces alternate `e^{-t}` and `0`. `3e^{-11}<c`: exact rational Taylor bound `e^{11}>S_{16}(11):=Σ_{k=0}^{16}11^k/k!>24576=3/c` (`checks.log`), so `X_N(11)=log(1+3e^{-11})<3e^{-11}<c`. ∎

**Consequence for C02-L1.** The "for all `e`" part of `(CTL)_s` is not a bookkeeping consequence of total trace convergence `X_N(s)→X_cont(s)` or of convergence of all total moments, even under exact cubic symmetry; it must be proved sectorwise (or via `(P)` + total `(U)`, Theorem 5). In particular, any argument proving only total trace convergence `L_{0,N}+3L_{w1,N}+3L_{w2,N}+L_{w3,N}` cannot conclude `(CTL)_s` without a separate non-cancellation/spectral-convergence input.

**Scope.** Theorems 5-6 are abstract positive trace-class/spectral results. The Theorem 6 family can be realized by positive finite-rank operators commuting with the cubic symmetry; rank-one smoothing makes kernels positivity improving without changing trace gaps, but no actual 4D Wilson realization is claimed.

---

## 6. What is now proved, what remains open for actual 4D SU(2) Wilson

**Established here (exact, not actual-Wilson):**
- `(CTL)_s ⇔ (U)_s ∧ (I)_s` (Theorem 1) and `(CTL)_s ⇔ (I)_s ∧ (U)_{(0,1)}` (Theorem 2); `(I)` alone gives all `t≥1`.
- Cubic symmetry reduces the eight sectors to four Hamming-weight representatives; the Walsh transform identifies `(I)_s` with convergence of the eight centre-twisted normalized transfer traces at all positive integers (Theorem 3).
- The sharp rational family with `t_U=p_0∈(0,1)`, `(I)`, `(B_tun)`, convergence on `[p_0,∞)` and failure on `(0,p_0)` (Theorem 4), proving `(U)_{(0,1)}` is indispensable and independent of every fixed-time trace bound.
- `(P)` sectorwise + total `(U)` ⇒ sectorwise `(CTL)` (Theorem 5); without `(P)`, exact cubic symmetry and literal total `(CTL)` do not imply sectorwise `(CTL)` (Theorem 6).
- Exact inherited audit (§7).

**Exact missing lemmas for actual 4D SU(2) Wilson (both `OPEN`):**
- **`(L-UV)` (equation (2.5)):** uniform small-time sector tightness `sup_N L_{e,N}^{(s)}(t)<∞` for `t∈(0,1)` (equivalently `t_U=0`, equivalently a uniform subexponential counting bound (2.6)) for the actual 4D Wilson transfer operator along the principal tuning, at every `s>0` and the four cubic sectors. This is the unique non-automatic input of the shortest chain.
- **`(L-TT)` (integer-time convergence):** convergence of `L_{e,N}^{(s)}(m)` for every integer `m≥1` and `s>0`, equivalently by Theorem 3 convergence of the eight centre-twisted normalized finite-torus traces `Tr(C_k R_{N,s}^m)` (equation (3.5)). Standard sufficient route: uniform convergence modulo constants of exact block-spin coarse actions plus uniform Schatten bounds (earlier report Theorem C; earlier report Lemma 2.1).

Neither `(L-UV)` nor `(L-TT)` is proved or refuted for actual 4D SU(2) Wilson at principal coupling. Known strong-coupling/KP-FVC results apply only at fixed small `β` (where total escape gives the trivial limit `L_{e,N}→0` and does not test principal tuning); the weak-coupling principal end has no rigorous UV-tail theorem; no actual-Wilson principal-tuned counterexample exists. The abstract counterexamples of §4-§5 and earlier report/044/046/047/048 do not satisfy actual 4D Wilson dynamics. Hence **actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` and the mass gap remain `OPEN`.**

---

## 7. Inherited-claim audit and errata

All items checked in `checks.py` (pure stdlib, deterministic; `checks.log`):

| Inherited claim | Source | Audit result |
|---|---|---|
| `c=1/8192`, `δ=e^c−1` rational bracket, `a*=log(1/δ)=9.010852311502157`, `log2>c`, `log2/c=5678.3`, `2/137`, `C*D*=3416/3425`, `log(3425/3416)=0.0026311958` | C03 dossier; earlier report/047/048 | PASS |
| Pinning margins `(32/63)^8/64<c`, `(32/63)^{15/2}/64<c` | earlier report C2 | PASS exact rational |
| `(CTL)⇔(U)+(V)⇔(U)+(I)`; Blaschke divergence `Σ(m−a)/(1+(m−a)²)=∞` | earlier report Thm 1; earlier report Thm AP | Proof re-read; no gap. PASS arithmetic dominance `≥(1/4)Σ1/m` |
| Log-convexity, derivative bound `|L'|≤A/(e(t−a))` sharp at atom `E=1/(t−a)`, grid Cauchy bound | earlier report T2 | PASS (Decimal spot checks and exact sharpness) |
| Floor criterion `T_{LN}=L T_N ⇔ {Ns}<1/L`; all-`K` ray `⇔N_0 s∈Z`; witness `L=3,N_0=2,s=7/10: T_6=4≠3T_2=3` | earlier report Thm 4; earlier report Prop. R5 | PASS on 6600 single-step and 756 all-`K` cases. **Erratum:** C03 dossier line 30 / C02 shorthand writes `{Ns/L}<1/L`; that is false (e.g. `N=2,s=3/10,L=2`: `{Ns/L}=3/20<1/2` but `T_4=1≠2T_2=0`); correct is `{Ns}<1/L`. The all-`K` statement `N_0 s∈Z` is correct. |
| Minimal PTE pairs `M=1..5` and differences `4/25, −9/128, 720/28561, −63/8000, 175/55296` | earlier report Thm 1 | PASS exact Fractions |
| R1 (`L_N(1/2)≥2^{N/2}`), R2 worst-case `L_N(1)<δ`, R4 (`L_N(t)→e^{-t}`) | earlier report R1/R2/R4 | PASS |
| earlier report sharp family `t_U=c=1/4`, growth for `t<c`; Schatten-tail Lemma 2.1 proof | earlier report §2-§4 | PASS proof read; excess trend positive at `K=20,40,80`, `t=0.2` |
| 2D SU(2) `X_cont(1)=0.131211355967…`, `s_*=2.1225989508054869…`, `C_X=0.004360188981882…` | earlier report; earlier report; earlier report | `X_cont(1)` and `C_X` PASS. **Adjudication:** true root including `m≥2` terms is `2.1225989508054869…`; the value `2.122598915422` quoted in earlier report/C02 dossier is the leading `m=1`-only value `sqrt(½log(1/δ))`, lower by `3.542×10^{-8}`; use `2.122598950805` (earlier report/earlier report). |
| 2D U(1) theta threshold `s_*=3.1151243140623…` at `γ=1` | earlier report Thm 5.1 | PASS; agrees with `sqrt(log(2/δ))` to `<10^{-4}` |
| 2D `Z_q` table `E_m^∞=4σs(1−cos(2πm/q))` (`q≥3`), `q=2:4σs`; tuned `N=64` max errors | earlier report Thm 3 | PASS for `q=2..6` (`<2×10^{-3}`) |
| 4D `Z_2` `1³`: `X(u,T)=log Σ C(3,k)u^{kT}`, `X(1/2,1)=3log(3/2)=1.216395`, first `T=15` | earlier report §4 | PASS exact/Decimal |

**No other inherited error was found in the C02-L1 chain.** All labels remain as in §0; no toy or abstract model is promoted to actual Wilson.

---

## 8. Label ledger

| Claim | Label | Location |
|---|---|---|
| `(CTL)_s⇔(U)_s∧(I)_s`; `(CTL)_s⇔(I)_s∧(U)_{(0,1)}`; automatic `[1,∞)` tightness and `t≥1` convergence from `(I)` | `PROVED` (abstract positive trace-class / re-derivation + rigorous consequence of earlier report/048/035) | §2 |
| Cubic orbit reduction (8→4) and Walsh twist transform `δ_{e0}+L_e=(1/8)Σχ Tr(C_kR^t)`; final form (3.6) | `PROVED` (exact finite-`N` identities for actual Wilson at any `β`) | §3 |
| Sharp rational `t_U=p_0∈(0,1)` family with `(I)`, `(B_tun)` at box 1, convergence on `[p_0,∞)`, failure on `(0,p_0)` | `PROVED` exact rational / `COUNTEREXAMPLE` (abstract positive spectrum) | §4 |
| `(P)` all sectors + total `(U)` ⇒ sectorwise `(CTL)`; cubic-symmetric compensated swap with total `(CTL)` but four failing sectors | `PROVED` / `COUNTEREXAMPLE` (abstract) | §5 |
| Actual-Wilson `(L-UV)` small-time uniformity and `(L-TT)` integer-time convergence | `OPEN` | §6 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap | `OPEN` | throughout |
| Inherited constants/benchmarks/PTE/floor; two errata (`{Ns/L}` shorthand; leading-text `s_*` value) | audited | §7 |

**Credits.** Internal lineage only: earlier report `CONTINUUM_HAM`; earlier report; earlier report; earlier report; earlier report; earlier report; earlier report; earlier report; earlier report; report C02/C03/C04 dossiers. No external data or unlicensed material used or copied. All checks are pure Python 3 standard library, deterministic, no file reads, no network.

**Reproduce.** From the slot directory: `python3 checks.py` → `checks.log`; final lines `SUMMARY CHECKS=7684 FAIL=0` and `ALL CHECKS PASSED`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
