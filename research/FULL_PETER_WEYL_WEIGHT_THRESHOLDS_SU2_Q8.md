# Full Peter-Weyl weight thresholds on SU(2): the class-function l² criterion is insufficient, with an exact Q8 counterexample

## Integrator card

- **Exact claims and labels (all model class; no actual 4D Wilson claim):**
  1. **`PROVED` (SU(2) full Peter-Weyl criterion).** Let `{v_{d,k}}_{k=1}^{d^2}` be a real orthonormal basis of the real `d^2`-dimensional matrix-coefficient block `W_d^R` of `L^2(SU(2),mu)` for irrep dimension `d>=2` (so `sum_{k=1}^{d^2} v_{d,k}(g)^2 = d^2` for every `g`). For weights `w=(w_d)_{d>=2}` define
     `||f||_{full,w} := sum_{d>=2} w_d sum_{k=1}^{d^2} |<f,v_{d,k}>|`,
     `C_full(w) := sup_{||f||_inf<=1} ||f||_{full,w}`, `Q(w) := sum_{d>=2} d^2 w_d^2`.
     Then `C_full(w) < infinity` **iff** `Q(w) < infinity`; if finite,
     `Q(w)^{1/2}/sqrt(3) <= C_full(w) <= Q(w)^{1/2}`.
     Moreover `C_full(w) = sup_{S finite, eps in {+-1}^S} ||sum_{j in S} eps_j w_{d(j)} v_j||_1`.
  2. **`PROVED` / `COUNTEREXAMPLE` (class criterion is strictly insufficient).** The class-function theorem (`C_SU2(w)<infinity` iff `sum w_d^2<infinity`) is lost on the full basis: the canonical class profile `w_d ~ 1/d` has `sum w_d^2 = pi^2/6 - 1 < infinity` but `Q(w)=sum d^2/d^2 = infinity`, so `C_full(w)=infinity`. For every truncation `D` there is a bounded sign function `f_D = sign(sum_{d=2}^D sum_k eps_{d,k} w_d v_{d,k})` with `||f_D||_{full,w} >= sqrt((D-1)/3) -> infinity`. For power profiles `w_d=d^{-p}`, the class threshold `p>1/2` moves to `p>3/2` (at `p=3/2` divergence is logarithmic; `p=2` works). The repaired normalized profile `w_d = (pi^2/6-1)^{-1/2} d^{-2}` has `Q=1`, hence `C_full<=1`; the `Omega`-scaled profile `w_d=(Omega sqrt(pi^2/6-1) d^2)^{-1}` has `Omega C_full<=1`.
  3. **`PROVED` finite exact / `COUNTEREXAMPLE` (Q8 full-basis model).** For `Q_8` with the displayed real orthonormal Peter-Weyl basis (three nontrivial 1D characters plus `chi_2` and three real 2D matrix-coefficient functions), exact enumeration of all `2^8=256` sign vertices gives the unweighted class constant `C_class(1)=7/4` and the full-basis constant `C_full(1)=9/4` (ratio `9/7`). At uniform per-basis weight `c`: at the class-normalized weight `c=1/2`, `C_class=7/8<1` but `C_full=9/8>1`; at the class sharp threshold `c=4/7`, `C_class=1` but `C_full=9/7>1`; at the class same-budget threshold `c*_RT=4/(7 Omega)`, `Omega C_class=1` but `Omega C_full=9/7>1`. Explicit rational full-basis counterexample at `c=1/2`: `h*=(1,1,1,-1,1,-1,1,-1)` (non-class; full unweighted norm `9/4`, class value only `3/4`), adapted reference `g=4/5` on `h*=+1`, `g=4/3` on `h*=-1`, `f_pm=g(1+-eps h*)` with `eps=919/10000`, `a=1`, `theta*=1/4`; then `e eps < 1/4` while `2 atanh(eps)*(9/8) > (9/4)(eps+eps^3/3) > 5/27 > 1/(2e)`, contradicting the two same-budget full `(CF)_SN` bounds.
- **Scope:** exact Hilbert-space/Peter-Weyl theorem for bounded real functions on `SU(2)`; finite-group Q8 one-site class-function model and the displayed real orthonormal basis; all statements are model-class. **No** actual 4D SU(2) Wilson terminal density, connected spin-network cumulant bound, lattice `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap, or Clay statement is proved; all remain `OPEN`. No toy/model statement is presented as an actual-Wilson theorem.
- **Constants:** `Q(w)=sum_{d>=2} d^2 w_d^2`; `C_full` sandwich `1/sqrt(3) <= C_full/Q^{1/2} <= 1`; `pi^2/6-1 = 0.644934...`; class profile `1/d`: `Q_D=D-1`; power thresholds `p>1/2` (class) vs `p>3/2` (full); repaired `1/d^2` profile `Q=1`; Q8 `C_class(1)=7/4`, `C_full(1)=9/4`, ratio `9/7`; `C_class(1/2)=7/8`, `C_full(1/2)=9/8`; `C_class(4/7)=1`, `C_full(4/7)=9/7`; `Omega C_full(4/(7 Omega))=9/7`; `eps=919/10000`, `(68/25)eps=62492/250000<1/4`, `(9/4)(eps+eps^3/3)=0.207357... > 5/27=0.185185... > 1/(2e)`; `27/10<e<68/25`.
- **Files:** `REPORT.md` (this report), `CLAIM.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=75 FAIL=0`, exit 0, pure Python 3 stdlib, deterministic, no file reads).
- **One-line public summary:** On the full Peter-Weyl basis of `SU(2)` the weighted character/coefficient contraction constant is finite exactly when `sum d^2 w_d^2 < infinity` (not the class-function `sum w_d^2 < infinity`), so the `w_d ~ 1/d` profile diverges; an explicit Q8 enumeration gives class constant `7/4` versus full-basis `9/4` and an exact rational same-budget counterexample to using the class-function threshold in the full basis.
- **Opening exploited:** the scope flag in the SU(2) truncation/tail report (class-function weights vs general matrix-valued/open-edge Peter-Weyl sectors: multiplicity `d_j^2`; `w_j=1/d_j` fails if `m_j=d_j`) together with the class-function SU(2) theorem (`C_SU2(w)<infinity` iff `sum w_d^2<infinity`, `||w||_2/pi <= C_SU2(w) <= ||w||_2`, profile `w_d~1/d`, same-budget criterion `Omega C<=1`) and the weighted Plancherel contraction theorem.
- **Ledger item moved:** **C10-L5** (UCA*/nonabelian character-basis and weight thresholds; exact norm contraction): the class-function SU(2) l² criterion is corrected for the full Peter-Weyl basis to the exact multiplicity-weighted criterion `sum d^2 w_d^2<infinity` with `1/sqrt(3)`-`1` sandwich, the `1/d` profile is refuted on the full basis, power threshold shifts `1/2 -> 3/2`, the repaired `1/d^2` profile is given, and the Q8 class same-budget thresholds are refuted on the full basis with an exact rational counterexample. Feeds **C10-L1** (weighted spin-network/cumulant norms: per-irrep weights must carry multiplicity; per-basis weights remain the safe form) and **C10-L7** (SU(2)/finite-group exact checks). Actual-Wilson `C10-L1/L2/L3/L4/L5/L6/L7/L8` targets remain `OPEN`.

---

## 1. Setup: class functions versus the full Peter-Weyl basis

Let `G=SU(2)` with normalized Haar measure `mu`. The irreducible unitary representations `pi_d` have dimensions `d=2j+1 in {1,2,3,...}`. Put `D^d_{alpha,beta}(g) = <e_alpha, pi_d(g) e_beta>`. Schur orthogonality gives that
`u^d_{alpha,beta} := sqrt(d) D^d_{alpha,beta}`, `1<=alpha,beta<=d`,
is an orthonormal basis of the complex coefficient space `W_d^C` (`dim_C W_d^C=d^2`) and the union over `d` is an orthonormal basis of `L^2(SU(2),mu)`. For every `g`, unitarity of `pi_d(g)` gives
`sum_{alpha,beta} |u^d_{alpha,beta}(g)|^2 = d sum_{alpha,beta} |D^d_{alpha,beta}(g)|^2 = d * d = d^2`.  (1.1)

All irreps of `SU(2)` are self-dual, so `W_d^C` is conjugation-stable. Its real-valued subspace `W_d^R={f in W_d^C: f real-valued}` has real dimension `d^2`: the conjugation `f -> bar f` is an antilinear involution whose fixed space complexifies to `W_d^C`. Choose a real orthonormal basis `{v_{d,k}}_{k=1}^{d^2}` of `W_d^R` for the real inner product `int f g dmu`. These `d^2` real vectors are also a complex orthonormal basis of `W_d^C`, so the diagonal of the block reproducing kernel is basis-independent:
`sum_{k=1}^{d^2} v_{d,k}(g)^2 = sum_{k=1}^{d^2} |v_{d,k}(g)|^2 = sum_{alpha,beta} |u^d_{alpha,beta}(g)|^2 = d^2` for all `g`.  (1.2)
(The equality holds for every choice of real orthonormal basis of the block; only its value `d^2` is used below.) For `d=1`, `v_{1,1}=1` and (1.2) reads `1=1`.

The class-function norm used in the prior SU(2) theorem has one character coefficient per irrep, `a_d(f) = int f chi_d dmu`, and weights `w_d` on the `chi_d` direction (the one-dimensional class subspace of `W_d^R`). The full Peter-Weyl norm has `d^2` orthonormal directions per irrep and weights `w_d` on each of them. Thus the same symbol `w_d` produces two different operator norms:
- class-function norm `||f||_{class,w} = sum_{d>=2} w_d |a_d(f)|` (valid on class functions; its operator constant is finite iff `sum w_d^2<infinity`);
- full Peter-Weyl norm `||f||_{full,w} = sum_{d>=2} w_d sum_{k=1}^{d^2} |c_{d,k}(f)|`, `c_{d,k}(f)=int f v_{d,k} dmu` (defined for all bounded functions on `SU(2)`, including non-class functions and scalar matrix-valued/open-edge coefficient sectors).

On a class function `f`, the non-class basis vectors are orthogonal to `f`, so `||f||_{full,w}=||f||_{class,w}` in an ONB containing `chi_d` (the class coefficient sits on the single `chi_d` vector). The divergence of the full operator constant `C_full(w)` at `w_d~1/d` is therefore caused entirely by non-class bounded functions, not by class functions.

For `w=(w_d)_{d>=2}>=0`, define
`C_full(w) := sup { sum_{d>=2} w_d sum_{k=1}^{d^2} |c_{d,k}(f)| : f:SU(2)->R bounded, ||f||_inf<=1 }`, `Q(w):=sum_{d>=2} d^2 w_d^2`.  (1.3)

---

## 2. Theorem: exact full Peter-Weyl criterion (`PROVED`)

> **Theorem 1 (full Peter-Weyl l²(d²) criterion).** Let `w=(w_d)_{d>=2}` be nonnegative.
> (a) `C_full(w)<infinity` iff `Q(w)=sum_{d>=2} d^2 w_d^2<infinity`.
> (b) If finite, `Q(w)^{1/2}/sqrt(3) <= C_full(w) <= Q(w)^{1/2}`.
> (c) Dual identity: `C_full(w) = sup_{S, eps} || sum_{j in S} eps_j w_{d(j)} v_j ||_1`, where `S` runs over finite subsets of the basis `{v_{d,k}}` and `eps_j in {+1,-1}`; `||.||_1` is the `L^1(SU(2),mu)` norm.

### Proof

**Upper bound.** For bounded real `f`, Cauchy-Schwarz over all basis coefficients `c_{d,k}(f)` and Parseval give
`sum_{d>=2} w_d sum_{k=1}^{d^2} |c_{d,k}(f)| <= (sum_{d>=2} w_d^2 * d^2)^{1/2} (sum_{d>=2} sum_{k=1}^{d^2} |c_{d,k}(f)|^2)^{1/2} <= Q(w)^{1/2} ||f||_2 <= Q(w)^{1/2} ||f||_inf`.
Taking the supremum proves the upper bound and `C_full(w)<infinity` whenever `Q(w)<infinity`.  (The trivial `d=1` coefficient is omitted; including it adds only a bounded `w_1` term and does not affect finiteness.)

**Dual identity.** Fix a finite set `S` of basis indices `j=(d(j),k)` and a sign vector `eps in {+1,-1}^S`. Let `h_{S,eps}=sum_{j in S} eps_j w_{d(j)} v_j`. For bounded real `f`,
`sum_{j in S} w_j |c_j(f)| = max_eps sum_j eps_j w_j c_j(f) = max_eps <f, h_{S,eps}>`.
Taking `sup_{||f||_inf<=1}` gives `sup_{||f||_inf<=1} |<f,h_{S,eps}>| = ||h_{S,eps}||_1` (attained by `f=sign(h_{S,eps})`), and maximizing over `eps` yields `sup_{||f||_inf<=1} sum_{j in S} w_j|c_j(f)| = max_eps ||h_{S,eps}||_1`. Taking the monotone supremum over finite `S` (all coefficients `c_j(f)` are absolutely summable under the weighted sum whenever the supremum is finite) proves (c).

**Lower bound.** Let `D` be a finite set of dimensions `d>=2`, and let `S_D` contain all `d^2` basis vectors of each block `d in D`. Let `eps_j` be independent Rademacher signs (`P(eps_j=+-1)=1/2`) and set
`X(g) := sum_{j in S_D} eps_j w_{d(j)} v_j(g)`.
For every fixed `g`, using (1.2),
`E_eps X(g)^2 = sum_{j in S_D} w_{d(j)}^2 v_j(g)^2 = sum_{d in D} w_d^2 sum_{k=1}^{d^2} v_{d,k}(g)^2 = sum_{d in D} d^2 w_d^2 =: Q_D`,
a constant independent of `g`. Expanding the fourth moment and using independence and `eps_j^2=1` gives
`E_eps X(g)^4 = 3 (sum_j a_j(g)^2)^2 - 2 sum_j a_j(g)^4 <= 3 Q_D^2`,  `a_j(g):=w_{d(j)} v_j(g)`.
Interpolation `||X||_2 <= ||X||_1^{1/3} ||X||_4^{2/3}` (from Hölder with exponents `3` and `3/2`) gives, for every `g`,
`E_eps |X(g)| >= ||X||_2^3 / ||X||_4^2 >= Q_D^{3/2}/(sqrt(3) Q_D) = sqrt(Q_D/3)`.
Integrating over `g` (probability measure `mu`):
`E_eps ||sum_{j in S_D} eps_j w_{d(j)} v_j||_1 = int E_eps |X(g)| dmu(g) >= sqrt(Q_D/3)`.
Hence some sign vector `eps` attains `||sum_j eps_j w_j v_j||_1 >= sqrt(Q_D/3)`. By the dual identity, `C_full(w) >= sqrt(Q_D/3)`.
If `Q(w)=infinity`, letting `D` exhaust `{d: w_d>0}` gives `C_full(w)=infinity`. If `Q(w)<infinity`, then `Q_D -> Q(w)` and `C_full(w) >= sup_D sqrt(Q_D/3) = sqrt(Q(w)/3)`. Combined with the upper bound, this proves (a)-(c). QED.

**Remarks.** (i) The `1/sqrt(3)` constant comes from the elementary fourth-moment Khintchine bound; the proof gives `1/sqrt(3)` sharp for that moment method and we do not claim it is the optimal constant in (b). The finiteness criterion `Q(w)<infinity` is exact and basis-independent within each irrep block (it depends only on `d^2`, not on the choice of real ONB). (ii) The pointwise identity (1.2) is the entire difference from the class-function theorem: there are `d^2` orthonormal coefficient directions per irrep, and a sign series spreads over all of them, making the variance `Q(w)` the sum of all `d^2 w_d^2`.

---

## 3. Consequences for SU(2) weights (`PROVED` / `COUNTEREXAMPLE`)

### 3.1 The canonical class profile `w_d ~ 1/d` diverges on the full basis

The weighted Plancherel / class-function profile is `w_d = c/d` (`w_d = (pi^2/6-1)^{-1/2}/d` normalized in class l²; see the prior weighted-Plancherel and class-function SU(2) reports). Its class sum is
`sum_{d>=2} w_d^2 = c^2 sum_{d>=2} 1/d^2 = c^2 (pi^2/6 - 1) < infinity`,
but for the full basis
`Q(w) = sum_{d>=2} d^2 (c/d)^2 = c^2 sum_{d>=2} 1 = infinity`.
By Theorem 1(a), `C_full(j/d)=infinity` for every `j>0`; no finite operator constant exists in the full Peter-Weyl basis. Quantitatively, for every `D`,
`Q_D = sum_{d=2}^D d^2 (c/d)^2 = c^2 (D-1)`,
so by the proof of Theorem 1 there is a bounded sign function `f_D = sign(sum_{d=2}^D sum_k eps_{d,k} (c/d) v_{d,k})` with
`||f_D||_{full,w} >= c sqrt((D-1)/3) -> infinity`.  (3.1)
This is an exact obstruction: the class-function weights cannot be promoted to the full basis; it is not a failure of any individual class function (for class functions the class norm is finite) but of the non-class matrix-coefficient directions with their `d^2` multiplicity. (Exact checks in `checks.py` A: `Q_D=c^2(D-1)` for `D=10,100,1000`; `S_D=sum 1/d^2` bracketed between `0.64` and `0.65`; repaired profile below.)

### 3.2 Power profile threshold: `p>1/2` becomes `p>3/2`

For `w_d = d^{-p}`:
- class criterion: `sum_{d>=2} d^{-2p}<infinity` iff `p>1/2`;
- full criterion: `Q(w)=sum_{d>=2} d^{2-2p}<infinity` iff `2-2p<-1` iff `p>3/2`.
At the boundary `p=3/2`, `Q=sum_{d>=2} 1/d=infinity` (harmonic divergence, proved by the block lower bound `H_{2^m}-1 >= m/2`), while for `p=2`, `Q=sum_{d>=2} 1/d^2=pi^2/6-1<1` converges. Thus `w_d=c/d` (`p=1`) sits strictly between the two thresholds: it is class-admissible (`p>1/2`) but full-inadmissible (`p<=3/2`). (Checks `A9`-`A13`, `E2`-`E4`.)

### 3.3 Repaired full-basis profiles

The profile
`w_d^{rep} := (pi^2/6-1)^{-1/2} d^{-2}`
has
`Q(w^{rep}) = (pi^2/6-1)^{-1} sum_{d>=2} d^{-2} = 1`,
hence by Theorem 1(b) `1/sqrt(3) <= C_full(w^{rep}) <= 1`. For the one-site same-budget transfer criterion `Omega C_full(w)<=1` (`Omega=atanh(1/(4e))/(1/(4e)) in [1.002833881185,1.002833887595]`), the scaled profile
`w_d^{RT} := (Omega sqrt(pi^2/6-1) d^2)^{-1}`
has `Q=1/Omega^2`, so `Omega C_full(w^{RT})<=1`; this is the full-basis replacement for the class-function `1/d` profile. More generally any `w` with `sum d^2 w_d^2<infinity` (e.g. `w_d=O(d^{-3/2-delta})`, `delta>0`) works. (Checks `A7`-`A8`.)

### 3.4 Lattice spin-network corollary (scope statement)

The safe weighted Plancherel contraction theorem on spin-network Hilbert spaces uses **per-basis-element** weights `w_alpha` and constant `C_w=(sum_alpha w_alpha^2)^{1/2}` (prior weighted-Plancherel report). Theorem 1 shows that assigning a weight per irrep `d` (rather than per basis element) carries an unavoidable `d^2` multiplicity on the full Peter-Weyl sector; on lattice gauge-invariant functions, multiplicities grow with the graph (at least the single-site block `d^2` appears in non-class sectors, and gauge-invariant multi-loop graphs have additional multiplicity). Therefore no class-function SU(2) profile `w_d ~ 1/d` may be quoted as a spin-network or cumulant `(CF)_SN` criterion without a multiplicity-weighted norm; the valid per-basis-element formulation and the actual-Wilson weighted `(CF)_SN` estimate remain as in the prior ledger (actual Wilson `OPEN`). This is a model-class obstruction for irrep-only weight schemes, not a statement about the 4D Wilson terminal density.

---

## 4. Finite-group exact result and Q8 full-basis counterexample (`PROVED` finite exact / `COUNTEREXAMPLE`)

### 4.1 Finite-group version

Let `G` be a finite group with irreps `rho` of dimension `d_rho` and real orthonormal matrix-coefficient basis `{v_{rho,k}}_{k=1}^{d_rho^2}` (for groups with self-dual irreps; for general finite groups one complexifies with Steinhaus phases and obtains the same criterion with constant `1/sqrt(2)`). On `G` with normalized counting measure, for every `g`, `sum_{k=1}^{d_rho^2} v_{rho,k}(g)^2=d_rho^2` by the same unitary/Frobenius identity `sum_{alpha,beta}|D^rho_{alpha,beta}(g)|^2=d_rho` times the normalization `d_rho`. Therefore Theorem 1's proof applies verbatim with `Q_G(w)=sum_{rho != 1} d_rho^2 w_rho^2`, `C_full(w)` sandwiched between `Q_G^{1/2}/sqrt(3)` and `Q_G^{1/2}`. The class-function operator constant `C_G(w)` (one coefficient per irrep, no `d_rho^2`) does not see this multiplicity. The dimension profile table is
| group | nontrivial irrep dimensions `d_rho` | `sum_{rho!=1} d_rho^2` |
|---|---|---:|
| Q8, D4 | `1,1,1,2` | 7 |
| S3 | `1,2` | 5 |
| Z3 | `1,1` | 2 |
| Z4 | `1,1,1` | 3 |
| Z2 | `1` | 1 |

For groups with all `d_rho=1` (abelian) full and class norms coincide; the discrepancy starts with any higher-dimensional irrep (`d^2 > 1`).

### 4.2 Q8 exact full-basis constant

Order Q8 elements as `(1,-1,i,-i,j,-j,k,-k)` and take the real orthonormal Peter-Weyl basis of the 7-dimensional nontrivial block:
- the three nontrivial 1D characters `chi_1,chi_2,chi_3`;
- the four real 2D-block functions
  `chi_2^2D = (2,-2,0,0,0,0,0,0)` (the 2D character),
  `phi_i=(0,0,2,-2,0,0,0,0)`,
  `phi_j=(0,0,0,0,2,-2,0,0)`,
  `phi_k=(0,0,0,0,0,0,2,-2)`.
Explicitly `chi_2^2D = Re(D_{11}+D_{22})`, `phi_i=2 Im D_{11}`, `phi_j=2 Re D_{12}`, `phi_k=2 Im D_{12}` for the 2D Q8 representation `D(i)=diag(i,-i)`, `D(j)=[[0,1],[-1,0]]`, `D(k)=[[0,i],[i,0]]`. These 7 functions are orthonormal under the normalized average over Q8 and satisfy `sum_{k=1}^7 v_k(g)^2=7` pointwise (the full regular `L^2(Q8)` kernel diagonal is `1+7=8=|Q8|`). Checks `D1`-`D10` verify the group table, character orthogonality, the explicit matrices, the ONB and the kernel identity.

For uniform per-basis weight `c`, define `Phi_f(f) = c sum_{k=1}^7 |<f,v_k>|`. This is a convex function of the eight real values `f(g)` on the compact box `[-1,1]^8` (sum of absolute values of linear functionals), so its maximum is attained at a sign vertex `f(g) in {+1,-1}`; all `2^8=256` sign vertices were enumerated exactly in `checks.py` D11-D13. Results:
- max class weighted constant (`c=1`): `C_class(Q8,1) = 7/4`, attained by the class sign function `f*=(1,-1,1,1,-1)` on classes `({1},{-1},{+-i},{+-j},{+-k})` with character coefficients `(1/4,1/4,1/4,-3/4,1/2)` and class l1 norm `7/4`;
- max full weighted constant (`c=1`): `C_full(Q8,1) = 9/4`, attained by the non-class sign function `h*=(1,1,1,-1,1,-1,1,-1)` on `(1,-1,i,-i,j,-j,k,-k)`; its class weighted value is only `3/4`, but its full-basis coefficients give `||h*||_{full,1}=sum_{k=1}^7 |<h*,v_k>|=9/4`. Ratio `C_full/C_class = 9/7`.

Consequently, for uniform per-basis weight `c`:

| weight `c` | class constant `C_class = 7c/4` | full constant `C_full = 9c/4` | verdict |
|---:|---:|---:|---|
| `1/2` (class-normalized, `sum w_rho^2=1`) | `7/8 < 1` | `9/8 > 1` | class contraction holds, full contraction fails |
| `4/7` (class sharp `C<=1`) | `1` | `9/7 > 1` | class sharp threshold fails on full basis |
| `c*_RT=4/(7 Omega)` (class same-budget) | `Omega C_class=1` | `Omega C_full=9/7>1` | class same-budget threshold fails on full basis |

All three `C_class` values and `C_full` values are exact rationals (the `Omega` cancels identically in the last row); `checks.py` D14-D17 verify them exactly.

### 4.3 Explicit rational same-budget counterexample at `c=1/2`

Take the uniform full-basis weight `c=1/2` (on all seven nontrivial basis elements; this is the class-normalized uniform weight of the prior finite-group table). Let
`h* = (1,1,1,-1,1,-1,1,-1)` on `(1,-1,i,-i,j,-j,k,-k)`, with `||h*||_{full,c}= (1/2)(9/4)=9/8`.
The sign split is `p_+ = 5/8` (five elements), `p_- = 3/8` (three elements). Define the adapted positive reference
`g = 4/5` on `{h*=+1}`, `g = 4/3` on `{h*=-1}`.
Then `mean(g) = (5/8)(4/5)+(3/8)(4/3) = 1/2+1/2 = 1`, `mean(g h*) = 1/2-1/2 = 0`, and `g>0`. Put `eps=919/10000`, `a=1`, `theta*=1/4`, and
`f_+ = g(1+eps h*)`, `f_- = g(1-eps h*)`, `w_pm = f_pm/g - 1 = +-eps h*`.
Since `eps<1`, `f_pm>0` and normalized (`mean f_pm=1`), and `sup|w_pm|=eps`. With `e<68/25` (certified rational Taylor bound),
`e^a sup|w_pm| = e eps < (68/25)(919/10000) = 62492/250000 < 1/4 = theta*`,
so both parities share the same KP activity family and satisfy the `(UCA*)` KP clause at `a=1`, `theta*=1/4`. Since `h*^2=1`,
`W_+ - W_- = -log(f_+/g) + log(f_-/g) = -log((1+eps h*)/(1-eps h*)) = -2 atanh(eps) h*`
pointwise, hence its full weighted norm is
`||W_+ - W_-||_{full,c} = 2 atanh(eps) ||h*||_{full,c} = 2 atanh(eps) (9/8)`.

Suppose full Peter-Weyl weighted `(CF)_SN` held for both parities with `theta_0+theta_W <= theta* <= a/4 = 1/4`, i.e. `||W_pm||_{full,c} <= e^{-a} theta_W`. Subtracting and applying the triangle inequality gives
`2 atanh(eps) (9/8) = ||W_+ - W_-||_{full,c} <= ||W_+||_{full,c}+||W_-||_{full,c} <= 2 e^{-1} theta_W <= (1/2)e^{-1} = 1/(2e)`.
On the other hand `atanh(eps) > eps + eps^3/3` (positive series), so the left side exceeds
`2 (eps + eps^3/3)(9/8) = (9/4)(eps + eps^3/3) > 5/27 > 1/(2e)`
(the middle inequality is an exact rational check; the last uses `e>27/10`, so `1/(2e)<5/27`). This is a contradiction. Therefore, at the class-normalized uniform weight `c=1/2` where the class-function model passes with `C_class=7/8<1` and `Omega C_class=0.87748<1`, the full Peter-Weyl basis fails same-budget transfer; the explicit rational `eps=919/10000` certificate closes the counterexample. (`checks.py` D18-D23 verify every rational step.)

At `c=4/7`, `C_full=9/7>1` directly violates `C_full<=1`; at `c*_RT=4/(7 Omega)`, `Omega C_full=9/7>1` violates the exact same-budget necessary condition `Omega C_full<=1` (the same adapted-reference construction with `eps` sufficiently close below `1/(4e)` gives a contradiction there as well). Thus none of the class-function equal-weight thresholds of the prior table may be used with the full Peter-Weyl norm.

---

## 5. Checks, reproducibility, and scope guards

`checks.py` is pure Python 3 standard library (only `fractions` and `itertools`), exact `Fraction`/integer arithmetic, deterministic, reads no files, no network. Run from the package root:
```
python3 checks.py > checks.log
```
Result: `SUMMARY: PASS=75 FAIL=0`, exit 0. Sections:
- **A (A1-A13):** exact partial/tail brackets for `S=sum_{d>=2}1/d^2=pi^2/6-1` (integral-test tails), `Q_full(D)=D-1` for `w_d=1/d` at `D=10,100,1000`, bounded class partial sums, repaired `1/d^2` partial `Q=S_D<1`, harmonic block lower bound `H_{2^m}-1>=m/2`, `p=3/2` divergence and `p=2` convergence.
- **B (B1-B11):** SU(2) d=2 quaternion realization: rational unit quaternions, pointwise Frobenius `sum|D|^2=2`, unitarity, `u=sqrt(2)D` gives `4=d^2`, real basis `v_k=2a_k` orthonormality/kernel `4=d^2`; d=3 SO(3) rotation matrices orthogonal with Frobenius `3` and kernel `9=d^2`; dimension pattern `1,4,9,16,25`.
- **C (C1-C7):** finite Rademacher fourth-moment identity `E X^4=3S^2-2 sum a^4 <=3S^2` and `E|X|^2>=S/3` checked exactly by sign enumeration; dual identity toy check on Z2; Cauchy-Schwarz illustration with block multiplicities `d^2`; pointwise kernel constant checks.
- **D (D1-D25):** Q8 group axioms and generators, character orthogonality, `f*` coefficients `(1/4,1/4,1/4,-3/4,1/2)` and class norm `7/4`; explicit 2D matrices and real ONB `{3 nontrivial 1D chars, chi2, phi_i, phi_j, phi_k}` verified orthonormal and pointwise kernel `7`; direct Fourier matrix of `f*` = `(1/4)I`; exhaustive `2^8=256` sign-vertex enumeration giving `C_class=7/4`, `C_full=9/4`; `h*` attaining full `9/4` with class value `3/4`; exact ratios at `c=1/2, 4/7, c*_RT`; adapted reference, positivity, activities, rational `e` bounds, `(68/25)eps<1/4`, and contradiction chain `(9/4)(eps+eps^3/3)>5/27>1/(2e)`; multiplicity table.
- **E (E1-E6):** corruption/sharpness controls: `1/d` passes class `S<1` and fails full `D-1`; `p=1/2` fails class; `p=3/2` passes class and fails full; `p=2` converges in full; sign-vertex and dimension controls.

**Scope guards.** Everything in this report is exact Hilbert-space/representation theory for `L^2(SU(2))` class/non-class bounded functions, or exact finite-group Q8 one-site class-function model arithmetic at the level of `UCA*` KP/polymer activities and connected `W_pm=-log(f_pm/g)` norms. No 4D lattice gauge-invariant spin-network construction, no actual-Wilson terminal density, no RG map `A_K`, no `(CB0)/(CB1)`, no seed `E`, no `(UPT)`, no mass gap, and no Clay statement is proved. No finite-group/model-class counterexample is presented as an actual 4D SU(2) Wilson counterexample. The class-function SU(2) theorem and the `W_square=phi(tr U_plaq)` class-function corollary (prior weighted-Plancherel report) remain valid as stated; only the promotion of class-function weights to the full non-class Peter-Weyl basis is obstructed here. The `Q8` full-basis result is for the real orthonormal Peter-Weyl basis displayed in §4.2; the finiteness criterion and the `1/sqrt(3)`-`1` sandwich hold in any blockwise real ONB, while the exact number `9/4` is computed in that displayed basis.

---

## 6. Opening -> result -> ledger change

- **Opening exploited:** the class-function SU(2) theorem (`C_SU2(w)<infinity` iff `sum w_d^2<infinity`; canonical profile `w_d~1/d`; same-budget threshold `Omega C<=1`) and its own scope flag that general matrix-valued/open-edge Peter-Weyl sectors carry multiplicity `d_j^2` (where `w_j=1/d_j` would fail if `m_j=d_j`), together with the weighted Plancherel contraction theorem.
- **Result:** exact full Peter-Weyl theorem `C_full(w)<infinity iff sum d^2 w_d^2<infinity` with `Q^{1/2}/sqrt(3) <= C_full <= Q^{1/2}` and dual sign-series identity; divergence of the `1/d` profile on the full basis with explicit bounded sign-function witness; exponent threshold shift `1/2 -> 3/2`; repaired `1/d^2` and `Omega`-scaled profiles; finite-group multiplicity theorem and exact Q8 enumeration `C_class=7/4` vs `C_full=9/4`; explicit rational full-basis same-budget counterexample at the class-normalized weight `c=1/2` (`eps=919/10000`, `a=1`, `theta*=1/4`) and exact refutation at the class sharp/same-budget thresholds.
- **Ledger change:** **C10-L5** moves from "class-function SU(2) l² criterion resolved (`sum w_d^2<infinity`)" to "full Peter-Weyl criterion resolved (`sum d^2 w_d^2<infinity`), class criterion strictly insufficient, canonical `1/d` profile refuted on full basis, repaired `1/d^2` profile, Q8 exact class-vs-full constants and rational same-budget counterexample"; **C10-L1** gains the multiplicity constraint for any irrep-only weighted spin-network norm (per-basis weights `C_w=(sum w_alpha^2)^{1/2}` remain the safe formulation); **C10-L7** gains exact SU(2) real-block and finite-group Q8 full-basis checks. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap remain `OPEN`.

**Final label table.** Full Peter-Weyl iff criterion, sandwich, dual identity, `1/d` divergence, power threshold, repaired profiles, finite-group multiplicity theorem: **`PROVED`** (model classes). Q8 exact `C_full=9/4`, class thresholds failing full basis, explicit rational same-budget counterexample: **`PROVED` finite exact / `COUNTEREXAMPLE`** (Q8 one-site full-basis model class). Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap, Clay: **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
