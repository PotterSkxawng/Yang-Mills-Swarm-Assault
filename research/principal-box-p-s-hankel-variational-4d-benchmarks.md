# earlier report - C02-L2 alternative route: Hankel-Prony no-escape criterion, variational window theorem, local 4D finite-atom counterexample, and 4D free-field infinite-atom benchmark

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) **Hankel-Prony atom criterion** (`PROVED`, conditional on inherited `(CTL)_s`): for any sector `e` and any arithmetic time grid `t0,2t0,3t0,...`, the limit trace sequence `a_n=L_{e,∞}(n t0)` has positive-semidefinite Hankel matrices `H_r=(a_{i+j+1})_{0≤i,j<r}`; `(P)_s` holds in sector `e` iff `det H_r^{(\infty)}>0` for every `r≥1`, equivalently `lim_N det H_r^{(N)}>0` for every `r`. A single vanishing limit determinant certifies finite atom count (failure of `(P)_s` in that sector). (2) **Finite-arithmetic-sample obstruction** (`PROVED`, exact rational positive spectra): two constant-in-`N` positive trace-class families with finite `(k=2)` vs infinite `(k=∞)` atoms agree at `t=1,2`; their `H_1` determinants agree, while `A` has `det H_2(A)=0` and `B` has `det H_2(B)>0`. More generally, equality at `n=1..M` fixes only Hankel matrices of size `r≤(M+1)/2`, so no finite arithmetic sample decides `(P)_s`. (3) **Variational / scaling-window criterion** (`PROVED`, under `(CTL)_s`): `(P)_s` in sector `e` holds iff for every `r` there exist `M_r<∞` and `r` orthonormal trial states (in sector `e`, plus the vacuum for `e=0`) whose continuum Rayleigh quotients `⟨ψ,-N log R_{N,s}ψ⟩≤M_r` eventually; equivalently at least `r` finite-`N` eigenvalues lie in the `N`-dependent window `[1-M_r/N+O(N^{-2}),1]` of the normalized transfer operator. A uniform lattice gap (`E_{e,j}^{(N)}≥NΔ`) gives ordered-level escape and, under `(CTL)_s`, `k_e=0`. (4) **Local 4D finite-k counterexample** (`COUNTEREXAMPLE`, 4D finite-group commuting-projector class; **not** actual SU(2) Wilson): the 3+1D `Z_2` gauge/toric-code projector transfer family on a growing 3-torus is local, gauge-invariant, reflection-positive and has exactly 8 flat-connection ground states, one in each centre sector `e∈F_2^3`; neutral sector `k_0=0`, each of the 7 flux sectors `k_e=1` zero-energy atom (`(CTL)` holds, `(P)` fails, `X_cont=log 8>c`). (5) **4D free-Maxwell Gaussian principal-box benchmark** (`PROVED` formula / `NUMERICAL` table; **not** Wilson): two-polarization 4D free Maxwell on the fixed 3-torus with reciprocal lattice `ω_m=π|m|/s` (`m≠0`) has `(CTL)_s` all `t>0` and `(P)_s` with `k=∞`; `log Z(t)~8π²/(45 t³)` as `t↓0`, so `L(t)=Z(t)-1→∞` at `t↓0`. (6) **Actual 4D SU(2) Wilson principal-tuned `(P)_s` remains `OPEN`**; the route isolates the exact missing actual-Wilson input as a uniform low-energy photon/massless-mode trial-state lemma `(PTL)_s` (§4.3), not proved here. |
| **Scope** | Theorems 1 and 4 are exact positive-spectrum/algebra statements conditional on inherited `(CTL)_s` or purely algebraic; Theorem 2 is an exact rational positive-spectrum collision; Theorem 3 is an exact min-max/scaling-window reformulation under `(CTL)_s`; Theorem 5 is a local 4D finite-group (`Z_2`) commuting-projector model in the zero-temperature/time-continuum projector limit; Proposition 6 is a 4D Gaussian free-field benchmark. None is a 4D SU(2) Wilson proof or counterexample. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap and Clay remain `OPEN`. |
| **Constants** | `c=1/8192=2^{-13}=1.220703125×10^{-4}`; `δ=e^c−1=1.2207776338377108×10^{-4}`; `a_*=log(1/δ)=9.010852311502157…`; pinning margin `(32/63)^8/64≈6.923×10^{-5}<c`; `log 2=0.693147…>c`; `log 8=2.079441…>c`; free-Maxwell leading constant `8π²/45=1.75459633797…`. |
| **Files** | `the working archive report/CLAIM.md`; `the working archive report/REPORT.md`; `the working archive report/checks.py` (pure Python 3 stdlib, deterministic, no file reads); `the working archive report/checks.log` (**91 PASS / 0 FAIL**). |
| **One-line public summary** | A Hankel-Prony determinant criterion and variational scaling-window characterization sharpen the no-escape/infinite-atom alternatives, while an exact local 4D finite-group projector model (7 finite flux atoms) and a 4D free-Maxwell Gaussian benchmark (`k=∞`) separate the two 4D mechanisms; actual SU(2) Wilson remains open. |
| **Opening exploited** | earlier report C1 (Laplace reconstruction/atomic limit measure under `(CTL)_s`), earlier report T3 (counting-function no-escape criterion), earlier report (atom dichotomy and finite-time non-identifiability), earlier report (fibre/OS reading; naive spatial-link identity refuted), plus the finite-group/2D benchmark anchor points. |
| **Ledger item moved** | **C02-L2** (actual-Wilson `(P)_s` / no-escape / infinite-atom alternatives): `OPEN → OPEN (sharpened report)` - new deterministic Hankel determinant criterion and finite-sample obstruction, new min-max/scaling-window criterion and uniform-gap escape corollary, new local 4D finite-group finite-k counterexample, new 4D free-field infinite-atom benchmark, exact missing actual-Wilson input named (`(PTL)_s`). Actual-Wilson `(P)_s` not proved or refuted. |

---

## 0. Verdict at a glance

1. **What is new relative to earlier report.** earlier report proved the atom dichotomy `k_e∈{0,1,…,∞}` under `(CTL)_s`, a 2D continuous-positive-gauge no-partial-escape theorem, an abstract tensor-product finite-k witness, and finite-time non-identifiability at `t=1,2`. The present note does not restate any of these. It adds (i) an exact **Hankel-Prony determinant criterion** for finite vs infinite atoms from an infinite arithmetic trace sequence, (ii) an exact rational collision with the same `t=1,2` data but different Hankel rank/finite-vs-infinite atoms, (iii) an exact **variational/min-max and scaling-window** formulation of `(P)_s` under `(CTL)_s` with a uniform-gap escape corollary, (iv) a genuinely local **4D** `Z_2` gauge commuting-projector transfer counterexample realising finite nonzero atom counts in flux sectors, and (v) a **4D** free-Maxwell/Gaussian principal-box benchmark realising `k=∞` with explicit mode spectrum and trace asymptotics.

2. **No actual-Wilson overclaim.** The local 4D finite-k model is a finite-group `Z_2` commuting-projector/zero-temperature limit, not 4D SU(2) Wilson at principal tuning; the free-Maxwell benchmark is a Gaussian free abelian field on the continuum/torus momentum lattice, not interacting SU(2) Wilson. The actual 4D SU(2) Wilson target `(P)_s` stays `OPEN`; §4.3 states precisely what a proof would need (`(PTL)_s`), and why no existing ingredient provides it.

3. **What the two 4D benchmarks show.** In 4D, local gauge invariance, positivity and reflection positivity do **not** by themselves force `k_e∈{0,∞}` (Theorem 5 gives a local 4D model with `k_e=1` in each flux sector). Conversely, a 4D massless free-field mode density realises `k=∞` (Proposition 6). The finite vs infinite alternative is therefore controlled by the `N`-dependent low-energy spectral window (Theorem 3), exactly the quantity that is inaccessible for actual 4D SU(2) Wilson along the principal tuning.

---

## 1. Inherited setting and definitions

Fix `s>0`, `a_N=1/N`, `T_N=floor(Ns)`, `s_N=T_N/N→s`, spatial lattice torus side `2T_N`, normalized positive trace-class Wilson transfer operator `R_{N,s}=T_{N,s}/||T_{N,s}||` on gauge-invariant wavefunctions, decomposed into centre sectors `e∈Z_2^3`, with ordered excited levels `E_{e,j}^{(N,s)}≥0` (`j≥j_e`, `j_0=1` neutral excluding the vacuum, `j_e=0` in flux sectors). Put
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad
X_N(s):=\log\Bigl(1+\sum_e L_{e,N}^{(s)}(s_N)\Bigr).
\]
`(CTL)_s`: for every `e` and every `t>0`, `L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)<∞`.
`(P)_s`: for every `e,j`, `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` (finite ordered limits, no escape).
`(B_tun)`: `∃s>0 ∃N_0 ∀N≥N_0: X_N(s)≤c=1/8192`.

We use the accepted inherited facts (quoted with credit): under `(CTL)_s`, for each sector there is a unique purely atomic locally finite counting measure `ν_e=Σ_{l=1}^{k_e}δ_{E_l^∞}` with **finite** integer multiplicities and no finite accumulation point, `L_{e,∞}^{(s)}(t)=∫e^{-tE}dν_e`, `k_e∈Z_{≥0}∪{∞}`, and `k_e=lim_{t↓0}L_{e,∞}^{(s)}(t)`; `(P)_s` in sector `e` iff `k_e=∞`; `n_{e,N}(M)=#{j:E_{e,j}^{(N,s)}≤M}→ν_e([0,M])` at continuity points `M` of `ν_e` (earlier report C1; earlier report T3; earlier report Thm 1). Also `(P)_s` and `(CTL)_s` are logically independent, and the actual 4D SU(2) Wilson family is `OPEN` on both.

**Denominator convention.** Since `E=-N log(λ/||T||)`, `L_{e,N}(t)=Tr((R_{N,s}|_{H_e})^{tN})-δ_{e,0}` where the trace includes the top eigenvector in sector `e`; the neutral vacuum is subtracted. Multiplicities are counted as separate `j`. In the flux sectors the sector top eigenvalue (if nonzero) is included as `j=0`, i.e. `j_e=0`; the empty flux sector has no atoms.

---

## 2. Theorem 1 - Hankel-Prony atom criterion (`PROVED`, conditional on `(CTL)_s`)

### Theorem 1
Assume `(CTL)_s` in a sector `e∈Z_2^3`. Fix any `t_0>0` and put
\[
a_n^{(N)}:=L_{e,N}^{(s)}(n t_0),\qquad a_n^{(\infty)}:=L_{e,∞}^{(s)}(n t_0)\qquad(n\ge1),
\]
and for `r≥1` define the `r×r` Hankel matrices
\[
H_r^{(N)}:=\bigl(a_{i+j+1}^{(N)}\bigr)_{0\le i,j\le r-1},\qquad
H_r^{(\infty)}:=\bigl(a_{i+j+1}^{(\infty)}\bigr)_{0\le i,j\le r-1}.
\]
Then:

1. `H_r^{(N)}` and `H_r^{(\infty)}` are positive semidefinite. `H_r^{(N)}` is the Gram matrix `V_N diag(x_{N,j}) V_N^T` with `x_{N,j}=(λ_{e,j}^{(N)}/||T_{N,s}||)^{t_0N}∈[0,1]` and `V_N=(x_{N,j}^i)_{i=0}^{r-1}`, so `det H_r^{(N)}>0` iff sector `e` has at least `r` distinct nonzero eigenvalues of `T_{N,s}`.
2. `H_r^{(\infty)}=Σ_{l=1}^{k_e} x_l\,v_l v_l^T` with `x_l=e^{-t_0E_l^∞}∈(0,1]`, `v_l=(1,x_l,\dots,x_l^{r-1})^T`. Its rank equals the number
   \[
   m_e:=\#\{E:\nu_e(\{E\})>0\}
   \]
   of **distinct** finite atom energies (multiplicities collapsed), truncated at `r`: `rank H_r^{(\infty)}=min(r,m_e)`.
3. Consequently
   \[
   (P)_s\text{ in sector }e
   \iff k_e=\infty
   \iff m_e=\infty
   \iff \det H_r^{(\infty)}>0\ \ \forall r\ge1
   \iff \lim_{N\to\infty}\det H_r^{(N)}>0\ \ \forall r\ge1.
   \]
4. **One-determinant failure certificate.** If `lim_N det H_r^{(N)}=0` for some `r≥1`, then `m_e≤r-1<∞`, and since `ν_e` is locally finite with finite multiplicities, `k_e<∞`; hence `(P)_s` fails in sector `e`. (If `k_e=K<∞`, then `det H_r^{(\infty)}=0` for all `r>K`; the rank only drops to `m_e`, and the finite multiplicities are recovered from the weights in the rank decomposition: e.g. `m` copies of one eigenvalue `x` give `a_1=m x`, `det H_2=0`.)

### Proof
For finite `N`, `a_n^{(N)}=Σ_{j≥j_e}(λ_{e,j}^{(N)}/||T||)^{n t_0 N}=Σ_j x_{N,j}^n`. Hence the `(i,j)` entry of `H_r^{(N)}` is `a_{i+j+1}^{(N)}=Σ_j x_{N,j}^{i+j+1}=Σ_j x_{N,j} x_{N,j}^i x_{N,j}^j`, proving the Gram representation and `rank H_r^{(N)}=#\{distinct nonzero x_{N,j}\}=#\{distinct nonzero λ_{e,j}^{(N)}\}` (truncated at `r`); positive semidefiniteness is immediate. Under `(CTL)_s`, `a_n^{(N)}→a_n^{(\infty)}=Σ_{l=1}^{k_e}(e^{-t_0E_l^∞})^n` since `e^{-t_0E}≤e^{-(t_0/2)E}·...`? More directly the Laplace reconstruction gives `L_{e,∞}(n t_0)=Σ_{l=1}^{k_e}e^{-n t_0E_l^∞}` with absolutely convergent sum for each `n≥1` (since `L_{e,∞}(t_0)<∞` dominates every term and `Σ_l e^{-n t_0E_l}≤Σ_l e^{-t_0E_l}<∞` for `n≥1`; for `E_l=0` treat as `e^0=1` and finite multiplicity). Hence entrywise convergence `H_r^{(N)}→H_r^{(\infty)}`, and determinant is a polynomial in the entries, so `det H_r^{(N)}→det H_r^{(\infty)}`. Grouping equal energies gives the weighted Vandermonde/Gram decomposition `H_r^{(\infty)}=Σ_{E}ν_e(\{E\})\,x_E v_E v_E^T` with distinct `x_E∈(0,1]`; its rank is `min(r,m_e)`, and a Vandermonde submatrix of size `s` with distinct nodes has nonzero determinant, so `det H_r^{(\infty)}>0` iff `m_e≥r`. Finally, local finiteness of `ν_e` means each atom has finite multiplicity (finite on every `[0,M]`), so `k_e=Σ_Eν_e(\{E\})<∞` iff `m_e<∞`. Combining proves item 3; item 4 follows from item 2 and the equivalence. ∎

### Corollary 1.1 (exact arithmetic examples, `checks.log` §1)
- Three atoms `x=(1/2,1/3,1/4)` (energies `log 2,log 3,log 4` at `t_0=1`): exact rational determinants satisfy `det H_1,det H_2,det H_3>0`, `det H_4=0`; the Cauchy-Binet identity `det H_r=Σ_{|S|=r}(∏_{i∈S}x_i)∏_{a<b∈S}(x_a-x_b)^2` is verified exactly for `r=1,2,3`.
- Infinite geometric atoms `x_l=2^{-l}`, `l≥1` (energies `l log 2`): `a_n=1/(2^n-1)` exactly rational; `det H_r>0` verified exactly for `r=1,...,5`.
- One atom `x=1/2`: `det H_1=1/2>0`, `det H_2=0` exactly - the vanishing determinant certifies finiteness. Multiplicity `3` at `x=1/2`: `a_n=3·2^{-n}`, `det H_1=3/2>0`, `det H_2=0`, and the weight `a_1/x=3` recovers the multiplicity.
- Escaping two-atom family `x=1/2,1/3` plus `y_M=1/M→0`: `det H_2^{(M)}→det H_2^{(\infty)}>0` (exact differences decrease and `<10^{-3}` at `M=1000`) while `det H_3^{(M)}>0` for every finite `M` but tends to `det H_3^{(\infty)}=0` (`<10^{-6}` at `M=1000`).

**Interpretation.** Theorem 1 converts `(P)_s` into an infinite sequence of scalar positivity tests on traces at an arithmetic time grid; this is an alternative to the Laplace-reconstruction/analytic route and is directly compatible with finite-`N` trace measurements. It is a *full-sequence* criterion: finitely many determinants are always satisfiable by finite-`k` spectra, as Theorem 2 shows.

---

## 3. Theorem 2 - finite-arithmetic-sample obstruction (`PROVED`, exact rational)

### Proposition 2
There exist two positive trace-class spectral families constant in `N` (hence satisfying `(CTL)_s` for every `s>0` with all-`t` convergence, uniform Schatten-`p` bounds for every `p>0`, and `t_U=0`) with **finite** vs **infinite** atom count in one sector that have identical traces at `t=1` and `t=2`:

- **Family `A` (finite, `k=2`):** two atoms at `x=1/4`, i.e. energies `E=log 4` (multiplicity `2`):
  \[
  L_A(t)=2\,(1/4)^t=2e^{-t\log4},\qquad L_A(1)=\tfrac12,\quad L_A(2)=\tfrac18.
  \]
- **Family `B` (infinite, `k=∞`):** one atom at `y_0=1/5` and the infinite geometric tower `y_l=(51/175)(1/35)^l`, `l≥0`:
  \[
  L_B(t)=(1/5)^t+\sum_{l\ge0}\Bigl(\frac{51}{175}\Bigr)^t\Bigl(\frac1{35}\Bigr)^{lt}
  =\Bigl(\frac15\Bigr)^t+\frac{(51/175)^t}{1-35^{-t}} .
  \]
  Then `L_B(1)=1/5+(51/175)/(1-1/35)=1/2` and `L_B(2)=1/25+(51/175)^2/(1-1/35^2)=1/8`, so `L_A(1)=L_B(1)=1/2` and `L_A(2)=L_B(2)=1/8`, while `L_A(3)=1/32≠L_B(3)` (exact rational check in `checks.log` §2).

At the Hankel level, `det H_1(A)=det H_1(B)=1/2>0`, but `det H_2(A)=0` (only one distinct atom energy) whereas `det H_2(B)>0` (infinitely many distinct atoms), exactly as Theorem 1 predicts.

**General finite-sample statement.** For any `M≥1`, if two spectra have equal traces at `t=n t_0` for `n=1,...,M`, then their Hankel matrices `H_r` coincide for `2r-1≤M`, i.e. for `r≤(M+1)/2`; hence no finite number of arithmetic trace samples determines `(P)_s`. Deciding `(P)_s` requires the full infinite Hankel rank (Theorem 1) or independent spectral/density-of-states input. This sharpens the `t=1,2` finite-time theme of earlier report Thm 4 to an explicit rank/finite-vs-infinite collision and links it to the Hankel criterion of §2.

**Label and scope.** `PROVED` (exact rational positive-spectrum algebra; not a 4D Wilson statement). The two families are constant in `N`, so they also satisfy `(B_tun)` at any large `s` where `L(s)` is small, consistent with earlier report Thm 1(5).

---

## 4. Theorem 3 - variational / scaling-window criterion and the missing actual-Wilson input

### 4.1 Min-max characterization (`PROVED`, under `(CTL)_s`)

Let `H_{N,s}:=-N\log R_{N,s}` on the finite-dimensional (lattice) gauge-invariant sector Hilbert space `H_{e,N}`. Define `N_{e,N}(M):=#{eigenvalues of H_{N,s}|_{H_{e,N}}\text{ counted with multiplicity and }\le M}`; the excited counting function is `n_{e,N}(M)=N_{e,N}(M)-δ_{e,0}` (neutral vacuum at `0` removed; in flux sectors `n=N`). By the Courant-Fischer min-max theorem,
\[
N_{e,N}(M)=\max\Bigl\{\dim V:\ V\subseteq H_{e,N},\ \sup_{\psi\in V,\ \|\psi\|=1}\langle\psi,H_{N,s}\psi\rangle\le M\Bigr\}.
\]
Under `(CTL)_s`, the counting criterion (earlier report T3) gives:
\[
(P)_s\text{ in sector }e
\iff \forall r\ge1\ \exists M_r<\infty:\ \liminf_{N\to\infty} n_{e,N}(M_r)\ge r
\]
\[
\iff \forall r\ge1\ \exists M_r<\infty:\ \text{for all large }N\text{ there exist }r\text{ orthonormal states in sector }e
\]
\[
\text{(plus the vacuum if }e=0\text{) with }\max_{\psi\in\operatorname{span}\{\phi_1,\dots,\phi_r\}}\langle\psi,H_{N,s}\psi\rangle\le M_r .
\]
Thus `(P)_s` is exactly the existence of arbitrarily large families of uniformly bounded-continuum-energy trial states; conversely, any proof of `(P)_s` must produce such variational subspaces (or an equivalent eigenvalue lower bound).

### 4.2 Scaling window and uniform-gap escape corollary (`PROVED`)

For a finite-`N` eigenvalue `λ` of `T_{N,s}` (normalized by `||T_{N,s}||`, so `R=T/||T||`), its continuum energy is `E=-N\log λ`. Then
\[
E\le M \iff \lambda\ge e^{-M/N}=1-\frac{M}{N}+O\Bigl(\frac{M^2}{N^2}\Bigr),\qquad
N(1-\lambda)\to E\quad\text{if }E_N\to E<\infty .
\]
Hence `(P)_s` in sector `e` is equivalent to an unbounded number of eigenvalues entering the `N`-dependent window `[1-M/N+O(N^{-2}),1]` for every `M` eventually; it is not a fixed-window statement. Consequences:

- **Uniform gap ⇒ escape.** If there is `Δ>0` and `N_0` such that every level `j≥j_e` in sector `e` satisfies `E_{e,j}^{(N,s)}≥NΔ` for all `N≥N_0`, then `n_{e,N}(M)=0` for every fixed `M<∞` and `N` sufficiently large; under `(CTL)_s`, the counting criterion gives `ν_e([0,M])=0` at all continuity points `M`, hence `ν_e=0`, `k_e=0`, `L_{e,∞}≡0`. (Without `(CTL)_s`/tail control, ordered-level escape alone does not imply `L_{e,∞}≡0`; the `(CTL)` hypothesis is used exactly to pass from levelwise escape to the count measure.)
- **Finite `k` escape** requires exactly `k` low modes with `N(1-λ/||T||)=O(1)` followed by a linear-in-`N` gap; **infinite atoms** require this for every `r`.
- In the local 4D `Z_2` projector model below, the top eigenvalue is exactly `1` with finite degeneracy, so `N(1-λ)=0` exactly and `k_e` equals the topological degeneracy count; in the free Maxwell benchmark, `ω_m=π|m|/s` yields infinitely many modes in the window as `N→∞` (the lattice cutoff grows).

### 4.3 Exact missing actual-Wilson input: the photon-trial-state lemma `(PTL)_s` (`OPEN`)

The variational criterion identifies a concrete alternative route to actual 4D SU(2) Wilson `(P)_s`:

> **`(PTL)_s` (photon-trial-state lemma, OPEN).** For every finite set `K` of spatial momenta/polarizations and every `ε>0`, there exist `N_0` and, for all `N≥N_0`, orthonormal gauge-invariant trial states `φ_1,...,φ_r` in the vacuum sector (plus vacuum), with `r=|K|` independent of `N`, such that
> \[
> \max_{\psi\in\operatorname{span}\{\phi_1,\dots,\phi_r\}}\langle\psi,H_{N,s}\psi\rangle\le \max_{k\in K}\omega(k)+\varepsilon ,
> \]
> where `H_{N,s}=-N\log R_{N,s}` and `ω(k)` are the physical continuum photon energies on the fixed 3-torus.

If `(CTL)_s` and `(PTL)_s` hold, Theorem 3 with the counting criterion implies `(P)_s` in the vacuum sector (indeed `k_0=∞`), because for every `r` one chooses `r` momenta in a bounded-energy box. **Why this is open for actual 4D SU(2) Wilson:** along the principal tuning `β_N→∞` with `ℓ(β_N)=log N+C(h)+o(1)`, a proof of `(PTL)_s` would require a uniform lower bound on the 4D Wilson transfer operator's low-lying spectrum of the same order as the continuum Yang-Mills photon density of states; no such bound is known, and the 2D positive-gauge concentration inequality does not extend to the 4D multi-link transfer operator (earlier report §3.3). This is the exact obstruction of the route, not an overclaim: `(PTL)_s` is not proved, and neither is `(P)_s` for actual Wilson. Proposition 6 below verifies the trial-state mechanism exactly in the free Maxwell Gaussian model; Theorem 5 shows a different 4D local mechanism (topological degeneracy) producing finite nonzero atoms without any massless dispersion.

---

## 5. Theorem 5 - local 4D finite-k counterexample: `Z_2` gauge commuting-projector transfer family (`COUNTEREXAMPLE`, local 4D finite-group class; not actual Wilson)

### 5.1 The model

Let `L≥2` and let the spatial lattice be the 3-torus `T^3_L` with `V=L^3` vertices, `E=3L^3` oriented edges (`(v,d)`, `d∈{x,y,z}`), and `P=3L^3` plaquettes. The Hilbert space is the space of gauge-invariant wavefunctions on `Z_2` edge spins (Gauss law at every vertex). Define the transfer operator
\[
T_L:=\prod_{p}T_p,\qquad T_p:=\frac{1+B_p}{2},
\]
where `B_p` is the `Z_2` magnetic plaquette operator (product of the four edge flips around plaquette `p`). This is the commuting-projector / zero-temperature (time-continuum) limit of the 3+1D `Z_2` Ising gauge transfer matrix; it is local, gauge-invariant, reflection-positive (the corresponding Hamiltonian `H=-Σ_p(1+B_p)/2` is a sum of commuting reflection-positive plaquette projectors and `T_L` is its zero-energy projector), and independent of the time step (exact zero correlation length; `R_L=T_L` since `||T_L||=1`). It is a degenerate projector limit, **not** a finite-temperature Wilson action and **not** SU(2).

### 5.2 Exact spectrum and centre sectors

`T_L` is the orthogonal projection onto gauge-invariant states with `B_p=+1` for all plaquettes, i.e. flat `Z_2` connections. Flat connections on `T^3` form `Z^1=ker(d_1:C^1→C^2)`, and modulo gauge `im(d_0:C^0→C^1)` their classes form `H^1(T^3;F_2)≅F_2^3`, so the ground-space dimension is `|H^1|=2^3=8`. The three noncontractible cycle parity operators `W_x,W_y,W_z` (Wilson loops) commute with `T_L` and furnish the centre decomposition `e∈F_2^3`; a flat connection modulo gauge is exactly an element of `H^1` with coordinates `e=(W_x,W_y,W_z)`, so **each centre sector contains exactly one ground state** (eigenvalue `1`), and all other eigenvalues of `T_L` vanish.

**Exact GF(2) verification (`checks.log` §3):**
- `L=2`: `V=8,E=24,P=24`; ranks `rank d_0=7`, `rank d_1=14`, `rank d_2=7`; `dim ker d_1=10=V+2`; the three cycle rows are independent modulo `im d_1` (`rank[d_1;cycles]=17=14+3`); explicit nullspace enumeration gives `1024=2^{10}` flat connections, with exactly `128=2^{V-1}` in each of the 8 centre sectors; since `|im d_0|=128=2^{V-1}`, each sector is exactly one gauge orbit, hence one ground state per sector.
- `L=3`: `V=27,E=81,P=81`; ranks `26,52,26`; `dim ker d_1=29=V+2`; cycle rank `52+3=55`; same orbit/sector dimension `81-55=26=V-1`; one ground state per sector.

### 5.3 Continuum spectral levels, `(CTL)` and failure of `(P)`

The finite-`N` dictionary applied to this family (choose spatial torus side growing with `N`, e.g. `L_N=2T_N`; `T_L` has exact spectrum `{0,1}` independent of `L` for every `L≥2`) gives normalized transfer eigenvalues `1` in each sector and `0` otherwise. Therefore continuum energies `E=-N\log λ` equal `0` on the 8 ground states and `+∞` on all other states. Counting excited levels as in §1:

- neutral sector `e=0`: one vacuum level `0`, no excited levels, so `L_{0,N}(t)=0`, `L_{0,∞}(t)=0`, `k_0=0`.
- each of the 7 flux sectors `e≠0`: one level at `E=0` (the sector ground state, counted as excited relative to the vacuum), so `L_{e,N}(t)=1` for all `N,t>0`, `L_{e,∞}(t)=1`, `k_e=1` finite.

Hence the limit measure is `ν_0=0`, `ν_e=δ_0` for `e≠0`; `(CTL)_s` holds (constant traces for all `t>0`), `(P)_s` **fails** (finite `k_e=1` in each of the 7 flux sectors), total excited atoms `Σ_e k_e=7`, and `X_cont(s)=log(1+7)=log 8=2.079441...>c` (so `(B_tun)` fails in this model; no conflict with the bottom-gap/zero-mode lemma of earlier report, which predicts `X_cont≥log2` whenever a zero-energy excited atom survives).

### 5.4 Scope and significance

This is a **valid counterexample in a local 4D gauge-invariant reflection-positive class** to any statement of the form "4D locality + positivity + gauge invariance + reflection positivity forces `k_e∈{0,∞}` or `(P)`". It does not refute anything about actual 4D SU(2) Wilson: the model is finite-group `Z_2`, at a commuting-projector/zero-temperature limit (degenerate top eigenvalue with exact topological ground states and infinite correlation length in time), outside the principal-tuned SU(2) Wilson class. It shows that finite nonzero atom counts in 4D are realizable by topological degeneracy and do not require nonlocality (contrast earlier report Prop 3 tensor-product witness); hence any actual-Wilson proof of `(P)` must use non-degenerate/continuous-group/principal-tuning structure beyond the abstract local axioms.

---

## 6. Proposition 6 - 4D free-Maxwell Gaussian principal-box benchmark (`PROVED` formula; `NUMERICAL` tables; not Wilson)

### 6.1 Definition

Fix `s>0`. On the spatial 3-torus of side `2s` consider the free Maxwell field in temporal gauge with reciprocal momenta
\[
k_m=\Bigl(\frac{\pi m_1}{s},\frac{\pi m_2}{s},\frac{\pi m_3}{s}\Bigr),\qquad m\in\mathbb Z^3\setminus\{0\},
\]
two transverse polarizations, and mode energies `ω_m=|k_m|=(π/s)|m|`. For a finite-`N` Gaussian transfer operator on the spatial momentum cutoff `M_N={m∈Z^3:\max_i|m_i|≤sN}` (or the standard lattice dispersion converging to `|k_m|` for fixed `m`), normalized with vacuum eigenvalue `1`, the excited eigenvalues are `exp(-(1/N)Σ_{m,λ}ω_m n_{m,λ})` for occupation numbers `n_{m,λ}∈Z_{\ge0}` not all zero, so continuum energies are `Σ_{m,λ}ω_m n_{m,λ}`, independent of `N` for modes inside the cutoff. This is the Gaussian/free-field limit of 4D Maxwell (two polarizations), not the compact `U(1)` or `SU(2)` Wilson model.

### 6.2 `(CTL)` and `(P)` with `k=∞` (`PROVED` within the Gaussian model)

The vacuum-subtracted trace is the free-boson partition function minus one:
\[
L_N(t)=Z_N(t)-1,\qquad Z_N(t)=\prod_{m\in M_N\setminus\{0\}}\bigl(1-e^{-t\omega_m}\bigr)^{-2},
\qquad L_\infty(t)=Z_\infty(t)-1,\quad
Z_\infty(t)=\prod_{m\in\mathbb Z^3\setminus\{0\}}\bigl(1-e^{-t\pi|m|/s}\bigr)^{-2}.
\]
For every `t>0` the lattice sum `Σ_{m≠0}e^{-t\pi|m|/s}<∞` (3D exponential lattice sum), so `Z_N(t)↑Z_\infty(t)<∞` and `(CTL)_s` holds at every `t>0`. For fixed ordered level `j`, only finitely many modes have energy below the `j`-th level; once `N` contains their momenta the level becomes independent of `N`, so ordered spectral convergence `(P)_s` holds. Every finite set of modes has finitely many bosonic occupation states below any energy `M` (because `ω_m≥π/s>0`), while the number of modes with `ω_m≤M` is `#{m: |m|≤Ms/π}→∞` as `M→∞`; hence `k=∞`. Equivalently, as `t↓0`,
\[
\log Z_\infty(t)=2\sum_{l\ge1}\frac1l\sum_{m\ne0}e^{-l t\pi|m|/s}
\sim \frac{8\pi^2}{45}\,t^{-3},
\]
so `L_∞(t)=e^{\log Z_\infty(t)}-1→∞` as `t↓0` and `k=lim_{t↓0}L_∞(t)=∞` (earlier report Thm 1). Thus Proposition 6 gives an exact 4D infinite-atom branch with explicit density of states and trial states (one-particle momentum states), realizing the variational route of §4.1 in the free theory.

### 6.3 Numerical checks (`checks.log` §4)

With `s=1`:
- exact shell counts `r_3(n)=#{m:|m|^2=n}` for `n=1..11` reproduce `6,12,8,6,24,24,0,12,30,24,24` (e.g. `r_3(1)=6`, `r_3(2)=12`, `r_3(3)=8`, `r_3(5)=24`); cumulative one-particle mode counts grow unboundedly (`146` modes by shell `10`, `170` by shell `11`);
- the first 120 single-particle continuum energies `π√n` agree for cutoffs `N=3` and `N=4` and differ for `N=2` (the cutoff removes `|m|=3` modes such as `(3,0,0)`), consistent with ordered spectral convergence;
- directed truncation with rigorous tail bound (max-shell count `24k²+2`, geometric majorant) gives `log Z(1)=0.9847...`, `log Z(0.5)=12.299...`, `log Z(0.25)=109.38...`, with tails `<1.7×10^{-14}` at `t=1`; `t^3 log Z(t)` increases toward `8π²/45=1.7545963...` (`0.985, 1.537, 1.709` at `t=1,0.5,0.25`), confirming the `t^{-3}` divergence as `t↓0`; `L(t)=e^{logZ}-1` grows (`1.68` at `t=1` to `>10^{47}` at `t=0.25`) and diverges.

**Scope.** `PROVED` statements are exact for this Gaussian free-field model; numerical entries are labelled `NUMERICAL`. It is not a 4D SU(2) Wilson result: it has no gauge self-interaction, no compactness, no principal-tuned coupling; its role is to exhibit the massless-mode density mechanism for `k=∞` in 4D and to make the missing `(PTL)_s` input of §4.3 concrete.

---

## 7. Consolidated ledger state for C02-L2

| Claim | Label | Scope | Evidence |
|---|---|---|---|
| Hankel-Prony atom criterion `(P) ⇔ det H_r^{(\infty)}>0 ∀r ⇔ lim_N det H_r^{(N)}>0 ∀r`; vanishing determinant certifies failure | `PROVED` (conditional on inherited `(CTL)_s`) | positive spectral families / sector traces; not actual Wilson | Theorem 1; `checks.log` §1 |
| Finite-arithmetic-sample collision: finite `k=2` vs infinite `k=∞`, exact `t=1,2` agreement, `H_1` same / `H_2` differs | `PROVED` | abstract positive spectrum, constant in `N` | Proposition 2; `checks.log` §2 |
| Min-max / scaling-window criterion; uniform-gap ⇒ ordered escape and (under `(CTL)`) `k_e=0`; `(PTL)_s` sufficient for `(P)` | `PROVED` under `(CTL)_s`; `(PTL)_s` `OPEN` | positive transfer operators / actual-Wilson conditional | Theorem 3 (§4) |
| Local 4D `Z_2` gauge commuting-projector transfer: 8 ground states, one per centre sector; `k_0=0`, `k_e=1` for 7 flux sectors; `(CTL)` holds, `(P)` fails | `COUNTEREXAMPLE` | local 4D finite-group commuting-projector/zero-temperature limit; **not** actual SU(2) Wilson | Theorem 5; GF(2) checks L=2,3; `checks.log` §3 |
| 4D free Maxwell (2 polarizations) Gaussian benchmark: `(CTL)` all `t`, `(P)`, `k=∞`, `logZ(t)~8π²/(45t³)` | `PROVED` formula / `NUMERICAL` table | 4D free Gaussian field on fixed torus; **not** Wilson | Proposition 6; `checks.log` §4 |
| Actual 4D SU(2) Wilson principal-tuned `(P)_s` | `OPEN` (sharpened) | actual 4D SU(2) Wilson | all above; missing input `(PTL)_s` (§4.3) |

**Opening → result → ledger change.** Exploiting the inherited atomic limit measure and counting criterion (earlier report C1, earlier report T3, earlier report) produced an exact algebraic Hankel-Prony criterion and finite-sample obstruction, an equivalent variational/scaling-window formulation with a uniform-gap escape corollary, a local 4D finite-group counterexample to any purely axiomatic 4D no-partial-escape claim, and a 4D free-field benchmark realizing the infinite-atom branch; `C02-L2` moves from `OPEN` to `OPEN (sharpened report)`, with actual 4D SU(2) Wilson `(P)_s` still `OPEN` and the exact missing input named as `(PTL)_s`.

---

## 8. Reproducibility and credits

From `the working archive report/`:
```sh
python3 checks.py > checks.log
```
Pure Python 3 standard library only, deterministic, reads no files. `checks.log`: **91 PASS / 0 FAIL** (sections: 0 inherited constants; 1 exact Hankel determinants, Cauchy-Binet, infinite geometric atoms, escaping family; 2 exact rational finite-vs-infinite collision; 3 GF(2) ranks/sectors for 4D `Z_2` toric code at `L=2,3` with explicit enumeration at `L=2`; 4 free-Maxwell mode counts, cutoff stability, trace table and tail bounds; 5 scaling-window algebra and exact min-max sanity).

**Internal credits/lineage.** Inherited finite-`N` dictionary, Laplace reconstruction and bottom-gap lemma (earlier report C1; earlier report); counting-function no-escape criterion T3 (earlier report); atom dichotomy, 2D positive-gauge no-partial-escape and tensor finite-atom witness (earlier report); finite-group/2D principal-box benchmarks and exact constants (earlier report/038, earlier report/030); fibre/OS reading and naive spatial-link counterexample (earlier report); consumer constants `c,δ,a_*` (earlier report/036). Standard facts used: Courant-Fischer min-max; Gram/Vandermonde rank; `H^1(T^3;F_2)=F_2^3` and flat `Z_2` connections = commuting-projector ground states; free-boson lattice trace asymptotics `Σ_{m∈Z^3\setminus0}e^{-λ|m|}~8π/λ^3`. No external data or unlicensed material copied.

**Scope guardrail (final).** All unconditional results are about positive spectral families / transfer operators, exact rational examples, a local 4D finite-group commuting-projector model, or a 4D Gaussian free field. **Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
