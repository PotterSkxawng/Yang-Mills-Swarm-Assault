# Canonical-subspace weighted-ray classification for the dilation-defect operator, with exact finite-horizon testbed

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (abstract weighted-ray operator algebra): exact four-way classification of `T_q f_j=q^4 f_j-f_{j+1}` restricted to the **canonical subspace** `C_w={f: f_j/(q^{4j}a_j)→0}`, where `w_j=q^{4j}a_j>0`, `K(w)=q^{-4}sup_j a_j^{-1}Σ_{m≥0}a_{j+m}`, `P_j=Σ_{l<j}a_l`, `Q(a)=sup_j P_j/a_j`:
     - kernel on `C_w` is `span{q^{4j}}` iff `a_j→∞`, and `{0}` otherwise;
     - `T:C_w→C_w` is surjective iff `K(w)<∞` or (`a_j→∞` and `Q(a)<∞`);
     - consequently: **bijective** iff `K(w)<∞` (norm `K(w)`); **surjective non-injective** iff `a_j→∞` and `Q(a)<∞` (kernel `span{q^{4j}}`, exact quotient modulus `q^{-4}sup_{0≤p≤q}(Σ_{l=p}^q a_l)/(a_p+a_{q+1})`, equal to the bounded-space quotient modulus); **neither** iff `a_j→∞` and `Q(a)=∞`; **injective non-surjective** iff `a_j↛∞` and `K(w)=∞`.
  2. `COUNTEREXAMPLE`/scope erratum (abstract canonical class): the inherited weighted-ray classification is stated on the bounded space `X_w={sup_j|f_j|/w_j<∞}`. It does **not** transfer verbatim to the canonical residual class `C_w` actually used in the dilation-defect theory. Sharp separations: at the resonant weight `a_j≡1` (`w_j=S_j^4`, `p=4`), `T` is **neither** on `X_w` (kernel `span{S^4}`) but **injective non-surjective** on `C_w` (kernel killed; harmonic defect `b_j=1/(j+1)∈C_w` has no canonical primitive); for bounded oscillating `a=(1,2,1,2,…)`, `T` is **neither** on `X_w` but **injective non-surjective** on `C_w`.
  3. `PROVED`/certified exact computation: pure-stdlib deterministic `Fraction` testbed, **609 PASS / 0 FAIL**, covering exact `T_J` inverse matrices (`q=2,J≤8; q=3,J≤5`), weighted row-sum norms, the `(J+1)/q^4` resonance, power/log/factorial/oscillating/spike weight families, explicit canonical non-surjectivity witnesses, the strict quotient example `M(a)=101/48<101/32`, and the positive non-uniformity tower (`K=1..6`).
  4. Actual 4D SU(2) Wilson `(R_p)` (`p<4`), log-defect bounds `b>1`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap: **`OPEN`**. No actual-Wilson claim is made.
- **Scope:** exact one-ray operator algebra on weighted sequences `(a_j>0)` with `R(w)=sup_j a_{j+1}/a_j<∞`, finite-horizon Dirichlet truncations, and abstract positive-partition tower spot checks. Not local 4D Wilson measures; no toy-to-Wilson transfer.
- **Constants:** `q^4=16` (`q=2`) and `81` (`q=3`); `K(w)=1/(q^4−q^p)` for `p<4` (`q=2`: `1/15,1/14,1/12,1/8`; `q=3`: `1/80,1/78,1/72,1/54`); `q=2` split `(J+1)/16`; `p>4` quotient modulus `1/(q^p−q^4)` (`q=2`: `1/16,1/48,1/112` for `p=5,6,7`; `q=3,p=5`: `1/162`); strict example `H=101/3`, `Q=101/2`, `M=101/48<101/32`; tower ratio `1/16`, collapse/scale constants unchanged.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (same submission directory; stdlib only, deterministic, reads no files).
- **One-line public summary:** The dilation-defect operator's weighted-ray classification is proved on the canonical vanishing subspace used by the defect theory, where the resonant `p=4` and bounded oscillating weights change class relative to the bounded weighted space, with exact witnesses and a 609-check finite-horizon certificate.
- **Opening exploited:** the bounded weighted-ray classification theorem (Theorem 1 / Corollary 1.1 of the weighted-ray classification report) and the quotient-norm/full-class theorems (Theorems 1-4 of the quotient-norm report) classify `T` on `X_w`, while the envelope inversion theorem, the finite-horizon envelope-diagonal report and the multi-ray tower theorem formulate the envelope/tower dichotomy for canonical residuals `o(S^4)`; the classification on the canonical subspace `C_w` was not proved, leaving a `p=4`/oscillating scope gap for consumers.
- **Ledger item moved:** `C15-L3` (defect envelope/weighted-ray classification/inverse-weight `K(w)` and tower dichotomy): canonical-subspace classification `PROVED`; inherited bounded-space statements retained and their scope sharpened; `p=4`/oscillating canonical reading corrected; envelope and tower constants unchanged; actual-Wilson instantiation remains `OPEN`.

---

## 0. Verdict at a glance

1. **Where the gap is.** With `w_j=q^{4j}a_j`, `X_w` is the bounded weighted space. Actual canonical residuals satisfy `ρ_j/S_j^4→0`, i.e. they lie in `C_w` (for `a_j=1`, `C_w=c_0` inside `X_w=ℓ∞`). The known four-way classification (bijective `K<∞`; injective non-surjective `K=∞, inf a=0`; surjective non-injective `K=∞, inf a>0, sup P/a<∞`; neither) is proved for `X_w`. It uses the bounded kernel vector `q^{4j}∈X_w` whenever `inf a>0`, and bounded test defects such as `b_j≡a_j`. Neither object is available in `C_w`: kernel membership requires `1/a_j→0` (`a_j→∞`), not `inf a_j>0`; finite-support defect sequences remain available, but `b_j≡a_j` is not canonical.
2. **Canonical theorem (`PROVED`).** On `C_w`:
   - `ker T = span{q^{4j}}` if `a_j→∞`, else `{0}`;
   - `T` is surjective iff `K(w)<∞` or (`a_j→∞` and `Q(a)<∞`);
   - four-way: **bijective** `⇔K(w)<∞`; **surjective non-injective** `⇔a_j→∞, Q(a)<∞`; **neither** `⇔a_j→∞, Q(a)=∞`; **injective non-surjective** `⇔a_j↛∞, K(w)=∞`.
   The inverse norm `K(w)` and the quotient modulus `M(a)=q^{-4}sup_{p≤q}(Σ_{l=p}^q a_l)/(a_p+a_{q+1})` are unchanged from the bounded theory.
3. **Concrete class changes (`COUNTEREXAMPLE` to verbatim transfer; scope erratum).**
   - `p=4` (`a_j≡1`, `w_j=S_j^4`): on `X_w`, `T` is neither injective (kernel `span{S^4}`) nor surjective (defect `b≡1`). On `C_w`, `T` is **injective** (kernel killed by `o(S^4)`) and **non-surjective** (defect `b_j=1/(j+1)∈C_w` has partial sums `S_j=H_j/16→∞`, no canonical primitive). So `p=4` is injective non-surjective on the canonical class, not "neither".
   - Bounded oscillating `a=(1,2,1,2,…)`: on `X_w`, kernel `q^{4j}` is bounded (`1/a_j∈{1,1/2}`), `K=∞`, `Q=∞` ⇒ neither. On `C_w`, `1/a_j` does not tend to `0`, so kernel zero; defect `b_j=a_j/(j+1)∈C_w` has divergent partial sums and bounded `a_j≤2`, so no canonical primitive ⇒ injective non-surjective.
   - `p>4`, `p<4`, log weights and factorial weights keep the same class as on `X_w`; for `p>4` the kernel vector is canonical (`1/a_j=r^{-j}→0`).
4. **What is not affected.** The envelope theorem `|ρ_j|≤(C/q^4)H(ε)S_j^4` and its finite-horizon sharpness `(J+1)/q^4` use finitely supported extremal profiles (canonical); the uniform tower dichotomy `sup_r H(ε^{(r)})<∞` and the positive non-uniformity tower use finitely supported ray blocks (canonical); the mixed power-log cross-weight constants are separate (not addressed here). All constants `1/(q^4−q^p)`, `(J+1)/q^4`, `ζ(b)/q^4`, `1/16` are unchanged.
5. **Actual 4D SU(2) Wilson status.** All actual-Wilson targets remain `OPEN`. Nothing here is a Wilson estimate, finite-volume Wilson computation, or Clay claim; the finite-horizon matrix checks and the tower spot checks are abstract operator algebra/positive-partition testbeds only.

---

## 1. Setting and definitions

Fix an integer `q≥2` (the block-doubling case is `q=2`, `q^4=16`). On a one-sided ray let `a_j>0` for `j≥0`, `w_j:=q^{4j}a_j`, and assume `R(w):=sup_j a_{j+1}/a_j<∞`. Define
```
X_w := { f=(f_j) : ‖f‖_w := sup_j |f_j|/w_j < ∞ },
C_w := { f : f_j/w_j -> 0 as j -> ∞ }        (closed subspace of X_w),
(Tf)_j := q^4 f_j - f_{j+1},
K_j(w) := w_j^{-1} Σ_{m≥0} q^{-4(m+1)} w_{j+m} = q^{-4} a_j^{-1} Σ_{m≥0} a_{j+m},
K(w) := sup_j K_j(w),   P_j := Σ_{l=0}^{j-1} a_l,   Q(a) := sup_{j≥0} P_j/a_j.
```
Write `f_j=q^{4j}u_j`, `g_j=q^{4j}b_j`. Then `f∈X_w ⇔ sup_j|u_j|/a_j<∞`, `f∈C_w ⇔ u_j/a_j→0`, and
```
(Tf)_j = g_j   ⇔   u_j - u_{j+1} = b_j/q^4   ⇔   u_j = c - S_j,  S_j := q^{-4} Σ_{l=0}^{j-1} b_l,
```
with free constant `c=u_0`. Since `R(w)<∞`, `T` maps `C_w` into `C_w`:
`g_j/(q^{4j}a_j)=q^4(u_j/a_j)(1 - (a_{j+1}/a_j)(u_{j+1}/a_{j+1})/(u_j/a_j))` more simply `q^4[u_j/a_j - (a_{j+1}/a_j)(u_{j+1}/a_{j+1})]→0`.

Inherited facts on `X_w` (weighted-ray classification Theorem 1; quotient-norm report Theorems 1-4): `ker T|X_w=span{q^{4j}}`; injective iff `inf_j a_j=0`; surjective iff `K(w)<∞` or `Q(a)<∞`; bijective iff `K(w)<∞`; and in the branch `K=∞, Q<∞` the exact quotient inverse norm is `q^{-4}H(a)` with `H(a)=sup_{0≤p≤q<∞}(Σ_{l=p}^q a_l)/(a_p+a_{q+1})`.

---

## 2. Theorem: canonical weighted-ray classification (`PROVED`)

> **Theorem 1.** Assume `a_j>0` and `R(w)<∞`.
> 1. **Kernel on `C_w`:** `ker(T|C_w) = span{q^{4j}}` if `a_j→∞` as `j→∞`; otherwise `ker(T|C_w)={0}`.
> 2. **Surjectivity on `C_w`:** `T:C_w→C_w` is surjective iff `K(w)<∞` or (`a_j→∞` and `Q(a)<∞`).
> 3. **Four-way classification on `C_w`:**
>    - bijective iff `K(w)<∞`; then `‖T^{-1}‖_{C_w→C_w}=K(w)` (sharp);
>    - surjective non-injective iff `a_j→∞` and `Q(a)<∞`; then `ker=span{q^{4j}}` and the exact quotient inverse norm is
>      `M_C(a)=q^{-4} sup_{0≤p≤q<∞}(Σ_{l=p}^q a_l)/(a_p+a_{q+1})`, equal to the bounded-space quotient norm;
>    - neither iff `a_j→∞` and `Q(a)=∞`;
>    - injective non-surjective iff `a_j↛∞` and `K(w)=∞`.
> 4. `K(w)<∞` implies `Σ_{l≥0}a_l<∞` and `a_j→0`; in particular the first and second branches are disjoint, and in the second branch `K(w)=∞` automatically.

**Proof.**

*(1) Kernel.* `Tf=0 ⇔ u_j≡c ⇔ f_j=cq^{4j}`. Membership in `C_w` is `f_j/w_j=c/a_j→0`. For `c≠0` this holds iff `1/a_j→0`, i.e. iff `a_j→∞`. ∎

*(2a) `K(w)<∞` gives a bounded bijective inverse on `C_w`.* Since `K(w)<∞`, the `j=0` row gives `q^{-4}a_0^{-1}Σ_{l≥0}a_l=K_0(w)≤K(w)<∞`; hence `a_j→0`. Let `g∈C_w`, so `b_j/a_j→0`, and set
`u_j:=q^{-4}Σ_{m≥0}b_{j+m}=q^{-4}Σ_{l≥j}b_l` (absolutely convergent). Then `u_j−u_{j+1}=b_j/q^4`, so `f_j=q^{4j}u_j` solves `Tf=g`. For every `ε>0` choose `M` with `|b_l|≤ε a_l` for `l≥M`. For `j≥M`,
`|u_j|/a_j ≤ (ε/q^4) a_j^{-1}Σ_{m≥0}a_{j+m} = ε K_j(w) ≤ ε K(w)`.
Hence `u_j/a_j→0`, so `f∈C_w`, and `T` is surjective. The kernel is zero by (1) because `a_j→0`; thus `T` is bijective. For `‖g‖_w≤1` (`|b_l|≤a_l`), `|u_j|/a_j≤q^{-4}a_j^{-1}Σ_{m≥0}a_{j+m}=K_j(w)≤K(w)`, giving `‖T^{-1}‖≤K(w)`. Sharpness: for each fixed `j` and `N≥j`, the finite-support defect `b^{(N,j)}_l:=a_l 1_{j≤l≤N}` belongs to `C_w` (its normalized sequence is `1` on a finite block and `0` afterwards, hence tends to `0`), has `‖g‖_w=1`, and its solution has `u_j/a_j=q^{-4}a_j^{-1}Σ_{l=j}^N a_l→K_j(w)` as `N→∞`. Supremizing over `j` gives `‖T^{-1}‖≥K(w)`. ∎

*(2b) `a_j→∞` and `Q(a)<∞` gives a surjective non-injective operator on `C_w`.* First `Σa_l=∞` (else `a_j→0`, contradicting `a_j→∞`) and `P_j→∞`: if `P_j` were bounded, then `P_j→P_∞>0` and `a_j≥P_j/Q` would force `P_{j+1}≥P_j+a_0/Q`, contradicting boundedness. Hence `a_j≥P_j/Q→∞`. Let `g∈C_w`, so `b_l/a_l→0`. Set `u_j:=-S_j=-q^{-4}Σ_{l<j}b_l`. For `ε>0` choose `M` with `|b_l|≤ε a_l` for `l≥M`; then for `j≥M`,
```
|u_j|/a_j ≤ q^{-4} a_j^{-1} ( Σ_{l<M}|b_l| + ε Σ_{l=M}^{j-1}a_l )
          ≤ q^{-4} ( (Σ_{l<M}|b_l|)/a_j + ε P_j/a_j )
          ≤ q^{-4} ( (Σ_{l<M}|b_l|)/a_j + ε Q(a) ).
```
Because `a_j→∞`, the first term tends to `0`; `limsup_j |u_j|/a_j ≤ ε q^{-4}Q(a)`. Letting `ε↓0` gives `u_j/a_j→0`, so `f∈C_w` and `Tf=g`. Surjectivity follows. The kernel is `span{q^{4j}}≠{0}` by (1), so `T` is surjective non-injective. ∎

*(2c) Necessity: `a_j→∞, Q(a)=∞` is not surjective.* Choose integers `j_1<j_2<…` with `P_{j_n}/a_{j_n}≥n^3` and `n^3 a_{j_n}≥2P_{j_1}` (possible because `Q(a)=∞`, `P_j→∞`, `a_j→∞`). Define `b_l:=a_l/k` for `l∈[j_k,j_{k+1})` (`k≥1`) and `b_l:=0` for `l<j_1`. Then `b_l/a_l∈{0,1/k}→0`, so `g∈C_w`; and for `n≥2`,
```
S_{j_n} = q^{-4} Σ_{k=1}^{n-1} (1/k)(P_{j_{k+1}}-P_{j_k})
        ≥ q^{-4} (1/(n-1)) (P_{j_n}-P_{j_1})
        ≥ q^{-4} (1/(n-1)) ( n^3 a_{j_n} - P_{j_1} )
        ≥ q^{-4} n^2 a_{j_n}     (for large n).
```
Thus `S_{j_n}/a_{j_n}→∞`. If a canonical solution existed, `u_j=c−S_j` with `u_j/a_j→0`; but `c/a_j→0` because `a_j→∞`, so `S_j/a_j = c/a_j - u_j/a_j→0`, a contradiction. Hence no canonical primitive; `T` is not surjective, and by (1) the kernel is nonzero: neither injective nor surjective. ∎

*(2d) Necessity: `a_j↛∞` and `K(w)=∞` is not surjective.* Here the kernel is zero by (1).

- **Case `Σa_l=∞`.** Choose consecutive blocks `B_k=[j_k,j_{k+1})` (`j_1=0`) with mass `Σ_{l∈B_k}a_l≥2^k` (possible since `Σa_l=∞`); define `b_l:=a_l/k` for `l∈B_k`. Then `b_l/a_l=1/k→0`, so `g∈C_w`, and `Σ_l b_l≥Σ_k 2^k/k=∞`, so the partial sums `S_j=q^{-4}Σ_{l<j}b_l→∞`. Since `a_j` does not tend to `∞`, there are `M>0` and infinitely many indices `j` with `a_j≤M`. Along those indices, for every finite `c`,
  `|c−S_j|/a_j ≥ (S_j−|c|)/M→∞`.
  Hence no finite `c` gives `u_j/a_j→0`; `T` is not surjective.
- **Case `Σa_l<∞`.** Then `a_j→0` and `T_j:=Σ_{l≥j}a_l→0`, and `K_j(w)=q^{-4}T_j/a_j`. Since `K(w)=∞`, choose `j_1<j_2<…` with `T_{j_n}≥n^2 a_{j_n}` and `T_{j_{n+1}}≤T_{j_n}/2`. Define `b_l:=a_l/n` for `l∈B_n:=[j_n,j_{n+1})`, and `b_l:=0` for `l<j_1`. Again `b_l/a_l→0`, so `g∈C_w`. Since `Σa_l<∞`, `Σ|b_l|<∞`, so `S_j→S_∞:=q^{-4}Σ_l b_l`; canonical `u_j/a_j→0` with `a_j→0` forces `c=S_∞` and `u_j=q^{-4}Σ_{l≥j}b_l`. At `j=j_n`,
  `u_{j_n}/a_{j_n} ≥ q^{-4} b_{j_n\text{-block}}/a_{j_n} = q^{-4}(1/n)(T_{j_n}−T_{j_{n+1}})/a_{j_n} ≥ q^{-4} T_{j_n}/(2n a_{j_n}) ≥ q^{-4} n/2 →∞`,
  so `u_j/a_j` does not tend to `0`; not canonical. Hence not surjective.

In both cases `T` is injective (kernel zero) and not surjective. ∎

*(3) Quotient norm in the `a_j→∞, Q(a)<∞` branch.* For `‖g‖_w≤1`, `b_l/a_l→0` and `S_j/a_j→0` (same `ε` estimate as in (2b)); every finite `c` yields a canonical `u_j=c−S_j` because `c/a_j→0` and `S_j/a_j→0`. Hence the infimum over canonical primitives is the same Chebyshev number `d_b=inf_{c∈R}sup_j|c−S_j|/a_j` as on `X_w`. Finite-support intervals `b_l=a_l 1_{p≤l≤q}` belong to `C_w` and achieve every interval ratio in `H(a)`; conversely `d_b≤q^{-4}max_{p≤q}(Σ_{l=p}^q a_l)/(a_p+a_{q+1})`. Therefore `M_C(a)=q^{-4}H(a)=M_{X_w}(a)`, with the exact interval formula of the quotient-norm theorem. ∎

*(4)* `K(w)<∞ ⇒ K_0(w)<∞ ⇒ Σa_l=q^4a_0K_0(w)<∞ ⇒ a_j→0`. In the branch `a_j→∞` this is impossible, so `K(w)=∞` there. ∎

---

## 3. Separation table: bounded space `X_w` versus canonical subspace `C_w`

Representatives (`q=2` unless noted; all exact rational sequences):

| weight `a_j` | `w_j=q^{4j}a_j` | `X_w` class (inherited) | `C_w` class (Theorem 1) | canonical witness / note |
|---|---|---|---|---|
| `q^{(p-4)j}`, `p<4` | `q^{pj}` | bijective, `K=1/(q^4−q^p)` | **bijective**, same `K` | inverse series canonical; `a_j→0` |
| `1` (`p=4`) | `q^{4j}=S_j^4` | **neither**; `ker=span{q^{4j}}`; defect `b≡1` fails | **injective non-surjective**; kernel zero; defect `b_j=1/(j+1)∈C_w` fails | partial sums `S_j=H_j/q^4→∞`; finite-support defects give canonical norm `(J+1)/q^4→∞` |
| `r^j`, `r=q^{p-4}`, `p>4` | `q^{pj}` | surjective non-injective, `M=1/(q^p−q^4)` | **surjective non-injective**, same `M`; kernel `q^{4j}∈C_w` since `1/a_j=r^{-j}→0` | interval ratios `(r^d−1)/((r−1)(r^d+1))↑1/(r−1)` |
| `(j+1)^{-b}`, `b>0` | `q^{4j}/(j+1)^b` | injective non-surjective, `K=∞` | **injective non-surjective**; witness `b_j=a_j/(j+1)∈C_w`, tail ratio `≥2^{-(b+1)}` | kernel ratio `(j+1)^b→∞` |
| `1,2,1,2,…` | `q^{4j}a_j` | **neither**: `inf a=1`, `K=∞`, `Q=∞` | **injective non-surjective**; kernel killed (`1/a_j` not `→0`); defect `b_j=a_j/(j+1)∈C_w` has `S_j≥H_j/q^4→∞` and `a_j≤2` | explicit class change |
| `2^{-j}` off powers of 2, `a_{2^n}=2^{-n}` | `q^{4j}a_j` | injective non-surjective (`Σa<∞`, `K=∞`) | **injective non-surjective**; witness `b_{2^n}=4^{-n}`, zero elsewhere, `b/a→0`, tail ratio at `2^n−1` `=2^{2^n-1-2n}/q^4→∞` | `Σa≤3`, `K=∞` at `j=2^n−1` |
| `1/(j+1)!` | `q^{4j}/(j+1)!` | bijective (`K<∞`, `K≤3/q^4`) | **bijective**, same | factorial domination `m!≥2^{m-1}` |

**Scope erratum (`COUNTEREXAMPLE` to verbatim transfer, not to the stated `X_w` theorems).** The weighted-ray classification Theorem 1 and Corollary 1.1 are correct as stated for `X_w`; the quotient-norm/full-class Theorems 1-4 are correct for `X_w`, and the quotient theorem survives on `C_w` in the `a_j→∞,Q<∞` branch. The erratum is for consumers who read the four-way table as the classification of canonical residuals `ρ=o(S^4)`: the `p=4` entry "neither; `ker T=span{16^j}`" and the bounded-oscillating "neither" entry are replaced on `C_w` by **injective non-surjective**, and the criterion for a nonzero kernel is `a_j→∞` (not `inf_j a_j>0`). The canonical weighted-equivalence theorem, the envelope inversion theorem (Theorem 2 of the finite-horizon envelope-diagonal report), and the tower dichotomy are unaffected because their extremal profiles are finitely supported (hence canonical); their "four-way classification" references must cite the `X_w` theorem, not a canonical-class claim.

---

## 4. Exact finite-horizon testbed (`checks.py`, 609 PASS / 0 FAIL)

Run from the submission directory:
```
python3 checks.py > checks.log
tail -1 checks.log      # SUMMARY: PASS=609 FAIL=0
```
All arithmetic is exact `Fraction`/integer; no floats, no file reads, no randomness.

- **S0 constants.** `q^4=16,81`; power inverse constants `1/15,1/14,1/12,1/8` (`q=2`) and `1/80,1/78,1/72,1/54` (`q=3`); forward/inverse products `17/15,9/7,5/3,3`; `2/2055=2/(15·137)`; arithmetic negative control `1/16−1/17=1/272`.
- **S1 finite-horizon matrices and row norms.** Exact `T_J·T_J^{-1}=T_J^{-1}·T_J=I` for `q=2, J=0..8` and `q=3, J=0..5`; for generic positive rational weights and `q=2,3`, `J∈{0,1,4,7}`, verifies `(T_J^{-1}w)_j/w_j` equals the exact row sum, the weighted sup norm equals the max row sum, and `T_J(T_J^{-1}w)=w`; exact resonance `max_j K_j^{(J)}=(J+1)/q^4` for `q=2,J≤8` and `q=3,J≤5`; exact finite-window geometric closed form `K_j^{(J)}=(1−q^{(p-4)(J-j+1)})/(q^4−q^p)` for `p=0..3`, `q=2,3`.
- **S2 bounded-space `X_w` representatives.** `p>4`: exact `Q(a)=1/(r−1)` monotonicity, interval ratio monotonicity and exact gap `2/((r−1)(r^d+1))`, `M=1/(q^p−q^4)`; `p=4`: kernel ratio `1`, defect `b≡1` drift `−39/q^4` for rational `c∈{−3,0,2,17}`; log weights `b=1..4`: exact row lower bound `K_j≥(j+1)/(2^b q^4)` at `j≤16`, kernel ratio growth, harmonic `H_{2^n}≥1+n/2` and `H_256>6`; oscillating `(1,2)`: `inf a=1`, `K_0^{(39)}≥20/q^4`, `P_j/a_j≥j/4` for `j<60`; factorial `a_j=1/(j+1)!`: `K_j<3/q^4` for `j<20`, `K_0` maximal.
- **S3 canonical-subspace `C_w` certificates.**
  - `p=4`: defect ratio `1/(j+1)→0`; harmonic partial sums `S_{2^n}≥(1+n/2)/q^4` (`n=0..8`), `S_256>6/q^4`; finite-support defects give canonical inverse norms `(J+1)/q^4` for `J∈{0,1,4,9,19}` and grow.
  - `p>4`: canonical kernel ratio `r^{-j}` strictly decreasing below `1/50` at `j=50`; interval ratio identity for `d=8`; finite-support canonical defect realizes interval ratios; quotient modulus table; strict example `a=(1,100,2,1000,2000,4000,…)`: `R=500`, `P_2/a_2=101/2`, tail formula `1−897/(1000·2^{j-3})`, `Q=101/2`, all checked intervals `≤101/3` attained at `[0,1]`, `M=101/48<101/32`, witness `b=(1,100,0,…)` with `S=(0,1/16,101/16,…)` and rational center `c=101/48` hitting `101/48` at `j=0,2` and slack at `j=1`.
  - Log weights `b=1..4` (`q=2,3`): witness `b_j/a_j=1/(j+1)→0`; exact lower bound `Σ_{l=j}^{2j}b_l / a_j ≥2^{-(b+1)}>0` for `j=1..40` (tail cannot be canonical); kernel ratio `(j+1)^b→∞`.
  - Oscillating `(1,2)`: witness `b_j/a_j=1/(j+1)→0`; `S_{2^n}≥H_{2^n}/q^4≥(1+n/2)/q^4` (`n≤6`), `S_64>4/q^4`; kernel ratio at even `j` equals `1` (not canonical).
  - Summable spike weight: partial sum to `300` `<3` with termwise domination giving `Σa≤2+1=3`; exact lower bounds `K_j` at `j=2^n−1` strictly increase for `n=1..8` and exceed `10^6` at `n=8`; witness `b_{2^n}=4^{-n}`, ratio `2^{-n}` strictly decreasing, tail ratios strictly increase for `n≥3` and exceed `10^{20}` at `n=8`; `a_j≤1/2` for `j=10..49` (`a→0`, injective on `C_w`).
- **S4 class-separation checks.** Explicit checks that `p=4` and oscillating kernel ratios are bounded on `X_w` but fail the `C_w` limit, while `p>4`, log weights, and `b=1` log have matching class structure.
- **S5 positive non-uniformity tower.** For `K=1..6`, `J_K=K+1`, `S_K=3^K`, `ε=1/(J_K+1)`, `δ_j=εS_{K,j}^4`, `ρ_j=S_{K,j}^4(J_K−j+1)/(16(J_K+1))`: exact identities `16ρ_j−ρ_{j+1}=δ_j` with `ρ_{J_K+1}=0`, defect ratio `=1/(K+2)`, `max ρ_j/S_j^4=1/16` at `j=0`, `H(ε)=1`, positivity, and `ρ_j/S_j^4=0` past `J_K` (canonical). The defect ratio strictly decreases to `0`.

---

## 5. Scope and toy-to-Wilson audit

| Item | True scope | Toy-to-Wilson status |
|---|---|---|
| Theorem 1 canonical classification | arbitrary positive weight sequences on one ray with `R(w)<∞` | pure operator algebra; applies wherever `D=Tρ` and `ρ=o(S^4)` are given; no Wilson input |
| `X_w` vs `C_w` separation (`p=4`, oscillating) | same | exact sequence-space counterexamples; **not** Wilson counterexamples and not a refutation of the `X_w` statements |
| Finite-horizon `T_J` checks | Dirichlet horizons `j=0..J` | finite-box shadow of the ray operator; no 4D lattice or Wilson measure |
| Strict quotient example `a=(1,100,2,…)` | abstract rational weight sequence | operator algebra only; sharpens the `K=∞,Q<∞` branch constant, no Wilson interpretation |
| Positive non-uniformity tower spot checks | abstract positive-partition family on disjoint rays | **toy/abstract**; refutes pointwise-vanishing arguments only in the abstract class, not actual Wilson |
| Log/spike/oscillating witnesses | rational sequences on `ℕ` | **abstract**; no finite-group or thermodynamic-limit claim |

No seed theorem here is an actual Wilson estimate; the only overclaim found is the potential consumer reading of the bounded-space four-way classification as a canonical-class statement, corrected by Theorem 1 and the §3 table. Consumers must cite the bounded-space classification theorem only for `X_w`, and use Theorem 1 above for canonical residuals. The finite-horizon checks certify exact rational algebra, not real-analytic estimates.

---

## 6. Ledger status change and minimal next inputs

- **Before:** `C15-L3` (defect envelope/weighted-ray classification/inverse-weight `K(w)` and tower dichotomy) carried the weighted-ray four-way classification on `X_w` (weighted-ray classification Theorem 1; quotient-norm Theorems 1-4) and the envelope/tower theorems for canonical residuals (envelope inversion theorem; finite-horizon envelope-diagonal report), with no classification of `T` on the canonical subspace `C_w` and a `p=4`/oscillating ambiguity for canonical consumers.
- **After:** Theorem 1 (`PROVED`, abstract weighted-ray operator algebra) gives the exact canonical-subspace classification, kernel criterion, surjectivity criterion, and exact inverse/quotient constants; §3 records the `p=4` and bounded-oscillating class changes (`COUNTEREXAMPLE` to verbatim transfer, scope erratum); the finite-horizon/log/spike/tower testbed passes `609/609` exact checks. **Actual 4D SU(2) Wilson `(R_p)` (`p<4`), log defect `b>1`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap remain `OPEN`.**
- **Consumer action:** replace any use of the `X_w` table on canonical residuals by Theorem 1; in particular `p=4` is injective non-surjective on `C_w` (not "neither"), a nonzero canonical kernel requires `a_j→∞` (not `inf a_j>0`), and the `K=∞,Q<∞` quotient modulus is unchanged. Envelope and tower constants `H(ε)/q^4`, `(J+1)/q^4`, `ζ(b)/q^4`, `1/16` remain valid.
- **Missing actual-Wilson input:** none supplied; an actual Wilson defect estimate with `H(ε)<∞` (equivalently cross-weight `K(S^4,S^4ε)<∞`) or a canonical `K(w)<∞` bound remains the open analytic target.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
