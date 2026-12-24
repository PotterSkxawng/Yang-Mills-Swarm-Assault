# Principal-box trace limit: repaired shortest chain and a nontrivial-RG-limit reflection-positive obstruction

## Integrator card

- **Exact claims / labels:**
  1. **Shortest-chain equivalence + tail repair (`PROVED`, abstract positive trace-class / re-derived and repaired).** For every fixed `s>0` and sector `e`, `(CTL)_{s,e} ⇔ (I)_{s,e} ∧ (U)_{s,e,(0,1)}`; consequently, under ordered finite-level convergence `(P)_{s,e}`, one has `(CTL)_{s,e} ⇔ (U)_{s,e}`. The previously incomplete tail argument in the `(P)+total(U) ⇒ sectorwise (CTL)` step is replaced by an explicit counting/layer-cake lemma with tail bound `≤ 2C e^{-(t/2)R}`. Scope: abstract positive trace-class spectra; actual 4D SU(2) Wilson remains `OPEN`.
  2. **Nontrivial-RG-limit obstruction (`PROVED` structural properties / `COUNTEREXAMPLE` in model class).** Explicit 8-dimensional cubic-symmetric, centre-graded, strictly positive, symmetric PSD, reflection-positive circulant transfer operators `R_N` with excited eigenvalue `r_N = λ_N^{1/N}`, `λ_N=1/2` on primes and `1/4` on composites. They have simple top eigenvalue `1`, sevenfold excited level, uniform energy gap `≥ log 2`, `(U)` bound `7·2^{-t}`, uniform `(SCH_p)` bound `<8`, and exact `L^K`-block coarse spectrum on every geometric ray `{L^K N_0}` eventually constant equal to `(1/4)^{1/N_0}` (simple top `1`, sevenfold excited eigenvalue in `(0,1)`, coarse energy `log 4`) - a **nontrivial** limit coarse operator. Yet `(CTL)_s` fails at every `t>0` and `(P)` fails: prime and composite traces converge to `7·2^{-t}` and `7·4^{-t}`. Scope: finite-dimensional model class, **not** actual 4D Wilson.
  3. **Inherited audit / erratum (`ERRATUM`, repaired statement).** The inherited sector-swap family has an internal prose typo: an energy-`1` atom gives sector trace `e^{-1}` at `t=1`, not `1/2`; its total-trace-vs-sector conclusion survives unchanged (alternative energy-`log 2` normalization at box `15` also checked). Its `(P)+U` proof gap is repaired by claim 1.
- **Scope:** Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`. No actual-Wilson proof or actual-Wilson counterexample is claimed; the obstruction lives in a positivity/reflection-positive/cubic model class and is a no-go for proof routes, not a Clay claim.
- **Constants:** `c=1/8192=2^{-13}=1.220703125×10^{-4}`; `δ=e^c−1=1.2207776338377108×10^{-4}`; `a_*=log(1/δ)=9.010852311502157…`; `log 2/c=5678.2617…`; `log 2>c`; pinning margins `(32/63)^8/64=6.9230179388×10^{-5}<c`, `(32/63)^{15/2}/64=9.7138354535×10^{-5}<c`; `2/137>c`; `C_*D_*=3416/3425`; `log(3425/3416)=0.0026311958…`; new family: energy gap `log 2` (fine) / `log 4` (coarse limit), trace bound `7`, Schatten bound `8`.
- **Files:** `REPORT.md` (this note), `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, no file reads, **57 PASS / 0 FAIL**).
- **One-line public summary:** The shortest-chain reduction for the principal-box trace limit is audited and repaired, and a strictly positive reflection-positive cubic transfer family is constructed whose exact all-ray coarse limit is nontrivial yet whose trace limit fails.
- **Opening exploited:** the shortest-chain reduction `(CTL)_s ⇔ (I)_s ∧ (U)_{(0,1)}` and its two open inputs from the preceding campaign synthesis; the incomplete `(P)+U` tail step; and the reflection-positive all-ray obstruction whose coarse limit collapses to rank one. The new family fills the nontrivial-RG-limit loophole.
- **Ledger item moved:** principal-box thermodynamic trace-limit item `(CTL)_s` - obstruction side sharpened in a structurally admissible model class; shortest-chain proof repaired; actual-Wilson target remains `OPEN`.

---

## 1. Exact finite-`N` dictionary and shortest chain

Fix `s>0`, lattice spacing `a_N=1/N`, `T_N:=⌊Ns⌋`, `s_N:=T_N/N→s`, spatial torus side `2T_N`, and a principal sequence `β_N→+∞` with `ℓ(β_N)=log N+C(h)+o(1)`. Let `R_{N,s}=T_N(β_N)/‖T_N(β_N)‖` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions, with centre sectors `e∈Z_2^3`, `H_{N,s}:=-N log R_{N,s}`, ordered excited levels `E_{e,j}^{(N,s)}` (`j≥1` for `e=0` after removing the vacuum, `j≥0` for `e≠0`), and
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad
\theta_N(t):=\sum_{e\in\mathbb Z_2^3}L_{e,N}^{(s)}(t),\qquad
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\bigl(1+\theta_N(s_N)\bigr).
\tag{1}
\]
Define, for fixed `s` and sector `e`:
- `(CTL)_{s,e}`: `∀t>0`, `L_{e,N}^{(s)}(t)` converges in `[0,∞)`;
- `(U)_{s,e}`: `∀t>0`, `sup_N L_{e,N}^{(s)}(t)<∞`; `(U)_{s,e,I}` restricts to `t∈I`;
- `(I)_{s,e}`: `∀m∈ℕ_{≥1}`, `L_{e,N}^{(s)}(m)` converges in `[0,∞)`;
- `(P)_{s,e}`: ordered finite spectral convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for every fixed `j`.

All four are `OPEN` for actual 4D SU(2) Wilson at principal coupling except for the abstract equivalences below.

### Theorem 1 (shortest chain; `PROVED`, abstract)

For every fixed `s>0` and sector `e`,
\[
(CTL)_{s,e}\iff (I)_{s,e}\wedge (U)_{s,e,(0,1)}.
\tag{2}
\]
Moreover, under `(I)_{s,e}`: tightness on `[1,∞)` is automatic by log-convexity, and convergence holds for every `t≥1`.

*Proof.* `(CTL)⇒(U)∧(I)` is immediate (convergent sequences are bounded; integers are positive times). Conversely assume `(U)` and `(I)` in one sector, drop `e`, and set `L_N(t)=Σ_j e^{-tE_{N,j}}`. Fix `a>0`. The functions `F_N(z)=Σ_j e^{-zE_{N,j}}` are holomorphic on `H_a={Re z>a}` and uniformly bounded there by `A_a:=sup_N L_N(a)<∞`. By Montel's theorem every subsequence has a locally uniformly convergent subsubsequence; if `F,G` are two subsequential limits, then `D=F−G` is bounded holomorphic on `H_a` and vanishes at every integer `m>a`. With `w=z−a`, the zeros `w_m=m−a` satisfy
\[
\sum_{m>a}\frac{\operatorname{Re}w_m}{1+|w_m|^2}=\sum_{m>a}\frac{m-a}{1+(m-a)^2}=+\infty
\]
since terms are asymptotic to `1/m`. Blaschke uniqueness on the half-plane forces `D≡0`, so all subsequential limits agree and `F_N→F` locally uniformly on `H_a`. Letting `a↓0` gives convergence of `L_N(t)` for every `t>0`; finiteness follows from `(U)`.

For the automatic `[1,∞)` statement, log-convexity of `L_N` (Hölder on `Σ_j (e^{-E_{N,j}})^t`) gives, for `t∈[m,m+1]` with `θ=m+1−t∈[0,1]`,
\[
L_N(t)\le L_N(m)^{\,m+1-t}L_N(m+1)^{\,t-m}.
\tag{3}
\]
Since `(I)` makes `L_N(m),L_N(m+1)` convergent and bounded, `(U)` holds on every `[m,m+1]` with `m≥1`. Applying the real-variable Müntz-Laplace propagation to `a>1` and the integer values `m>a` gives convergence on `(1,∞)` (and locally uniformly there), while `t=1` is `(I)`. ∎

### Lemma T (tail repair for ordered convergence plus tightness; `PROVED`)

Fix a sector and `t>0`. Suppose `E_{N,j}→E_j∈[0,∞)` for every fixed `j` (ordered finite-level convergence) and `C:=sup_N L_N(t/2)<∞`. Then:
\[
\nu([0,R]):=\#\{j:E_j\le R\}\le C e^{(t/2)R}\quad(R\ge0),
\tag{4}
\]
\[
L_N(t)\longrightarrow L(t):=\sum_j e^{-tE_j}\in[0,C],\qquad
\sum_{j:E_j>R}e^{-tE_j}\le 2C e^{-(t/2)R}\quad(R>0).
\tag{5}
\]

*Proof.* Put `μ_N=Σ_j δ_{E_{N,j}}`. For every compact `K`, the counting bound `μ_N([0,R])≤e^{(t/2)R}L_N(t/2)≤C e^{(t/2)R}` (derive from `L_N(a)≥e^{-aR}μ_N([0,R])`, `a=t/2`) holds uniformly. For every `φ∈C_c([0,∞))`, ordered convergence gives `μ_N(φ)→ν(φ)` (split the finitely many levels below `max supp φ+1` from the tail), so `μ_N→ν` vaguely. Vague convergence plus the uniform compact bound gives `ν([0,R])≤limsup_N μ_N([0,R])≤C e^{(t/2)R}` for continuity `R`, hence for all `R` (4), and excludes finite accumulation of `ν`.

For the tail of `μ_N` at exponent `t`,
\[
\int_{(R,\infty)}e^{-tE}\,d\mu_N(E)\le e^{-(t/2)R}\int e^{-(t/2)E}\,d\mu_N(E)\le C e^{-(t/2)R}.
\tag{6}
\]
For the limit measure `ν`, Stieltjes integration by parts with `F(r):=ν([0,r])≤C e^{(t/2)r}` gives
\[
\int_{(R,M]}e^{-tE}\,d\nu(E)
=e^{-tM}F(M)-e^{-tR}F(R)+t\int_R^M e^{-tr}F(r)\,dr
\le C e^{-(t/2)M}+tC\int_R^M e^{-(t/2)r}\,dr
\le 2C e^{-(t/2)R}.
\]
Letting `M→∞` yields (5); the same bound integrated over `[0,∞)` also gives `L(t)<∞`. Splitting `L_N(t)` into a compact interval `[0,R]` (where vague convergence applies) plus the uniform tail (6), and using the `ν`-tail bound, lets `N→∞` and then `R→∞` to obtain `L_N(t)→L(t)` and `L(t)≤C` (since `e^{-tE}≤e^{-(t/2)E}` and `sup_N L_N(t/2)=C`). ∎

*Audit note.* The inherited proof of `(P)+total(U)⇒sectorwise (CTL)` left a parenthetical question about the `ν_e` tail. Lemma T supplies the missing argument. Its constant `2C` is explicit and depends only on `sup_N L_N(t/2)`.

### Corollary 2 (`PROVED`)

In every sector, `(P)_{s,e}` implies
\[
(CTL)_{s,e}\iff (U)_{s,e}.
\tag{7}
\]
Indeed `(CTL)⇒(U)`; conversely apply Lemma T with `t/2` under `(P)` and sector tightness from `(U)`.

---

## 2. Inherited audit and erratum

1. **Lemma T repairs the `(P)+U` proof** of the preceding synthesis without changing its statement: sectorwise `(P)` plus total `(U)` implies sectorwise `(CTL)`; under `(P)`, `(CTL)⇔(U)`.
2. **Erratum to the sector-swap family.** In the inherited cubic-symmetric compensated-swap construction, an excited atom of energy `1` and multiplicity `1` has `L_e(t)=e^{-t}`, hence at `t=1` the sector trace is `e^{-1}`, **not** `1/2` as one sentence states; the total trace `3e^{-t}` and the box-`11` bound `3e^{-11}<c` are consistent with energy `1`. Correcting `1/2` to `e^{-1}` preserves the conclusion (total trace converges identically while four sectors fail). If one insists on `L_e(1)=1/2`, use energy `log 2`; then total trace is `3·2^{-t}` and the exact bound `3·2^{-15}<c` holds at box `15`.
3. **Constants and finite identities rechecked.** `checks.py` S0-S1 verifies exact rational/Decimal enclosures for `c, δ, a_*, log 2, 2/137, C_*D_*,` both pinning margins, the 4D `Z_2` `1^3` threshold `T=15`, PTE(4,3) equal traces/difference, Walsh orthogonality, cubic orbit sizes `(1,3,3,1)`, log-convexity samples, exact floor criteria (5280 single-step + 504 ray cases), the floor witnesses, Blaschke divergence bound, the sharp rational `t_U=3/4` family, and the corrected sector-swap bound.
4. **Loophole in the earlier reflection-positive obstruction.** The earlier positivity-improving/reflection-positive family with fixed excited eigenvalue `r_N∈{1/2,1/4}` (respectively `1/4` composites) has `L^K`-block coarse eigenvalues `r_{N_K}^{L^K}→0` for every fixed excited level: its limit coarse operator is rank one. Hence it did not rule out a route that assumes all-ray `(RG-LIM)` with a **nontrivial** limit coarse operator. Section 3 closes that loophole.

---

## 3. Nontrivial all-ray coarse limit with failing full trace limit

Let `G=Z_2^3`, `|G|=8`, with characters `χ_e(g)=(-1)^{e·g}` (`e,g∈Z_2^3`). In the principal-box dictionary the physical time trace of a normalized transfer operator `R_N` is `L_{e,N}(t)=Tr(P_e R_N^{tN})` (equivalently `Σ_j e^{-tE}` with `E=-N log r`); the exact `L^K`-block coarse spectrum is `r^{coarse}_{K,j}=r_{N_K,j}^{L^K}` on the ray `N_K=L^K N_0`.

### Definition of the model family (`COUNTEREXAMPLE`, model class)

For `N≥2`, put
\[
\lambda_N:=\begin{cases}1/2,&N\text{ prime},\\ 1/4,&N\text{ composite},\end{cases}
\qquad r_N:=\lambda_N^{1/N}\in(0,1).
\tag{8}
\]
On `ℓ^2(G)` (dimension `8`, with `1=(1,\dots,1)` and all-ones matrix `J`), define the circulant
\[
R_N:=r_N I+\frac{1-r_N}{8}J.
\tag{9}
\]
Equivalently, `(R_N)_{gh}=a_N` if `g=h` and `b_N` if `g≠h`, with
\[
a_N=\frac{1+7r_N}{8}>0,\qquad b_N=\frac{1-r_N}{8}>0.
\tag{10}
\]

### Theorem 3 (structural properties; `PROVED`)

For every `N≥2`:
1. **Strict positivity, symmetry, PSD, spectrum.** `R_N` is real symmetric with all entries strictly positive; its eigenvalues are `1` (simple, eigenvector `1`) and `r_N` with multiplicity `7` (on `1^\perp`, where `J=0`). Hence `Tr R_N=1+7r_N`, `Tr R_N^p=1+7r_N^p` for every `p>0`, and `R_N` is positive semidefinite with top eigenvalue `1`.
2. **Positivity improving and reflection positive.** Strict positivity of entries makes `R_N` positivity improving with simple Perron eigenvalue `1`. As in the finite-chain realization lemma, the finite 1D nearest-neighbour chain with weights `∏ R_{σ_iσ_{i+1}}` is reflection positive at every bond because the reflected quadratic form reduces to `f^T R_N f≥0`.
3. **Cubic and centre-sector symmetry.** Coordinate permutations of `Z_2^3` preserve `0` and `G\{0}`, hence commute with `J` and `I`, so `R_N` is cubic symmetric. Translation by `k∈Z_2^3` has characters `χ_e`; `e=0` is the one-dimensional vacuum sector with eigenvalue `1`, and each of the seven nonzero centre sectors `e≠0` carries one excited state with normalized eigenvalue `r_N` and energy
\[
E_N:=-N\log r_N=\begin{cases}\log 2,&N\text{ prime},\\ \log 4,&N\text{ composite}.\end{cases}
\tag{11}
\]
The energy gap from vacuum is at least `log 2` uniformly in `N`. All three weight-`1`, three weight-`2`, and one weight-`3` sectors have identical spectra, respecting the cubic Hamming-weight orbits.
4. **Sector traces, tightness, Schatten bounds.** For every `e≠0`,
\[
L_{e,N}(t)=e^{-tE_N}=r_N^{tN}=\lambda_N^t,
\qquad \theta_N(t)=7\lambda_N^t,
\tag{12}
\]
and the neutral sector has no excited state. Hence `(U)` holds at every `t>0` with sharp upper bound
\[
\sup_N \theta_N(t)=7\cdot 2^{-t}<\infty,
\tag{13}
\]
and for every `p>0`, `sup_N Tr R_N^p=1+7\sup_N r_N^p≤1+7·2^{-p/2}<8` (uniform Schatten bounds).
5. **Failure of `(CTL)` and `(P)` at every `t>0`.** Along primes `N→∞`, `L_{e,N}(t)=2^{-t}`; along composites, `L_{e,N}(t)=4^{-t}`. These limits are distinct for every `t>0`, so sectorwise `(CTL)` fails for all seven nonzero sectors (and total trace fails) at every `t>0`. The ordered first excited energy oscillates between `log 2` and `log 4`, so `(P)` fails at `j=1`.

### Theorem 4 (nontrivial exact all-ray coarse limit; `PROVED`, model class)

Fix `L≥2`, `N_0≥1`, and the ray `N_K=L^K N_0`. Let `K_0:=1` if `N_0≥2` or `L` is composite, and `K_0:=2` if `N_0=1` and `L` is prime. For every `K≥K_0`, `N_K` is composite, and the exact `L^K`-block coarse operator on the fixed torus `N_0` has excited normalized eigenvalues
\[
(r_{N_K})^{L^K}
=\left(4^{-1/N_K}\right)^{L^K}
=4^{-1/N_0}
=:\lambda_{N_0}^{(c)}\in(0,1)\qquad(\text{multiplicity }7),
\tag{14}
\]
with top eigenvalue `1` simple. Thus the coarse action is **eventually constant and nontrivial**: its limit `A_\infty^{(N_0)}` has simple top `1`, sevenfold excited eigenvalue `\lambda_{N_0}^{(c)}\in(0,1)`, coarse energy `-N_0\log\lambda_{N_0}^{(c)}=\log 4`, and is itself a strictly positive PSD reflection-positive circulant `R(\lambda_{N_0}^{(c)})`. Its normalized Schatten bound is `1+7(\lambda_{N_0}^{(c)})^p<8` for every `p>0`. The exceptional `K=1` case `(N_0,L)=(1,\text{prime})` has coarse eigenvalue `(2^{-1/L})^L=1/2`, still converging to the eventual constant `1/4`. Along every ray the fine physical trace tends to the common limit `7·4^{-t}` for every `t>0`, and all-ray `(RG-LIM)` coarse spectra converge to a nontrivial limit, yet full `(CTL)` fails by Theorem 3(5).

*Proof.* The eigenvalue identity `R_N=r_N I+((1-r_N)/8)J` gives all spectral claims of Theorem 3. For Theorem 4, if `N_0≥2`, then `N_K=L^K N_0` has factors `L^K≥2` and `N_0≥2`, so it is composite for all `K≥1`; if `N_0=1`, then `N_K=L^K` is composite for `K≥2` (and also for `K=1` when `L` is composite). Hence for `K≥K_0`, `r_{N_K}=4^{-1/N_K}`, and (14) is exact algebra: `L^K/N_K=1/N_0`. The coarse eigenvalues are independent of `K` and of `L` for fixed `N_0`, giving eventual constancy. The remaining properties follow from `0<4^{-1/N_0}<1` and the explicit circulant form `R(\lambda)`. The trace limit is (12) with `\lambda_{N_K}=1/4` eventually. ∎

### Why this is stronger than the earlier reflection-positive example

In the earlier family the excited fine eigenvalue was a constant `r∈{1/2,1/4}` on primes/composites, so after `K` blocks it became `r^{L^K}→0`; its coarse limit was the rank-one vacuum operator. The present family uses `r_N=\lambda_N^{1/N}`, making the exact coarse eigenvalue `4^{-1/N_0}` constant in `K` and bounded away from `0` for every fixed coarse torus `N_0`, while physical energies stay `log 2`/`log 4` and `(U)`, uniform Schatten bounds, cubic symmetry, centre-sector decomposition, strict positivity and reflection positivity all hold. Therefore even all-ray `(RG-LIM)` with a nontrivial reflection-positive limit coarse action plus uniform small-time tightness `(U)` does not force full `(CTL)` without the integer-time/cross-ray convergence input `(I)` (equivalently, the failing lemma is `(L-TT)` when `(U)` holds; see below).

---

## 4. Actual 4D SU(2) Wilson status and precise open leaves

Nothing above proves or refutes actual-Wilson principal-tuned `(CTL)_s`. The shortest-chain reduction leaves exactly two actual-Wilson open inputs (both `OPEN`):

- **`(L-UV)`:** uniform small-time sector tightness `sup_N L_{e,N}^{(s)}(t)<∞` for `t∈(0,1)`, all `s>0` and the four cubic Hamming-weight sector representatives; equivalently `t_U=0`, equivalently a uniform subexponential level-counting bound.
- **`(L-TT)`:** integer-time convergence `L_{e,N}^{(s)}(m)` for every `m≥1`, all `s>0`, equivalently convergence of the eight centre-twisted normalized finite-torus traces at all positive integers via the Walsh transform.

Theorem 1 gives `(CTL)_s ⇔ (I)_s∧(U)_{(0,1)}`; Corollary 2 gives `(P)_s ⇒ [(CTL)_s⇔(U)_s]`; Theorem 4 shows that in the model class `(U)_s` plus nontrivial all-ray coarse limits are not sufficient without `(I)_s`. No actual-Wilson proof of `(L-UV)` or `(L-TT)` exists here; no actual-Wilson principal-tuned counterexample is constructed. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap and Clay remain `OPEN`.

---

## 5. Certified computation and reproducibility

`python3 checks.py > checks.log` (pure Python 3 standard library, deterministic, no file reads, no network). Result: **`SUMMARY PASS=57 FAIL=0`**, `ALL CHECKS PASSED`.

- **S0 (inherited constants/thresholds):** exact rational `c=1/8192`; Decimal brackets for `δ`, `a_*`, `log 2`, `log(3425/3416)`; `log 2>c`, `log 2/c∈(5678,5679)`; `2/137>c`; `C_*D_*=3416/3425`; exact rational pinning margins; 4D `Z_2` `1^3` threshold `T=15`; exact PTE(4,3) traces and difference `720/28561`.
- **S1 (inherited identities/audit):** exact Walsh `HH^T=8I`; cubic order orbits; log-convexity samples; exact floor criterion over 5280 cases and all-ray criterion over 504 cases; floor and dossier-typo witnesses; Blaschke term lower bound `m=2..2000`; exact rational `t_U=3/4` family and `j=13` boundary `L_{52}(1)=c`; exact `S_{16}(11)>24576=3/c` and erratum `e^{-1}≠1/2`; tail-repair inequality samples.
- **S2 (new family):** for `N=2..500`, exact symbolic `r_N^N=λ_N∈{1/2,1/4}`, energy identities `E_N=log 2`/`log 4`, `r_N<1`; exact `8×8` circulant matrix checks for `r=1/2,1/4,1/3,2/3` (symmetry, strict positivity, row sums, eigenvectors `1` and `1^\perp`, trace `1+7r`, PSD quadratic forms); exact Walsh diagonalization for `r=1/4`; prime/composite trace-limit separation at `t=0.5,1,1.5,2,3`; sector splitting; exact all-ray coarse exponent checks for `L=2..12`, `N_0=1..60`, `K≤8` (5275 cases), eventual constancy and nontriviality; coarse limit `λ=4^{-1/N_0}∈(0,1)`, energy `log 4`, trace `7/4` for `N_0=1..60`; Schatten and `(U)` bounds; `(P)` failure.

**Credits.** Internal lineage only: the preceding wave's shortest-chain synthesis (Theorem 1 setup, sharp rational family, sector-swap family), the positivity-improving/reflection-positive finite-chain realization lemma, and the seed transmission-operator/floor/constant audits. No external data or unlicensed material used or copied. All checks are exact rational arithmetic or documented 80-digit Decimal arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
