# Shape cancellation in 2D SU(2) Wilson block decimation, universal one-coupling nonclosure, and exact multi-loop couplings

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (2D SU(2) Wilson model class) - planar disk-patch decimation theorem and shape invariance.** For any finite connected simply connected union `P` of `n` square plaquettes with one boundary cycle of holonomy `V`, integrating all internal links gives
     `W_P(V;x) = sum_{k>=0} c_k(x)^n / d_k^{n-1} chi_{k/2}(V)`,
     with `d_k=k+1`, `c_k(x)=(k+1) I_{k+1}(2x)/x = sum_{m>=0}(k+1)x^{2m+k}/(m!(m+k+1)!)`, and Haar-normalized SU(2) characters. The result depends only on `n` and `V`, not on the shape or number of internal edges. In particular the `2x2` square block (`n=4`) has **exactly** the 4-plaquette-strip coefficient vector `b_k=c_k^4/d_k^3`: the dual-graph cycle produces **no** 6j recoupling factor and **no** extra `1/d_k` suppression. The naive internal-edge exponent is wrong (`E_int=4` would give `c_k^4/d_k^4`); the exact exponent is `E_int - V_int = n-1 = 3` (one interior vertex).
  2. **`PROVED` (2D SU(2) Wilson model class) - cylinder/annulus decimation theorem.** For an annular strip or `L x w` cylinder of `n=Lw` plaquettes with two boundary cycles `A,B` (genus 0, `b=2`), integrating all internal links gives
     `W_cyl(A,B;x) = sum_{k>=0} c_k(x)^n / d_k^n chi_{k/2}(A) chi_{k/2}(B)`,
     independent of aspect ratio/shape. Thus the `2x2` cylinder (`n=4`) is exactly equal to the `4x1` annular strip of area 4. The exact exponent is `n=E_int - V_int` (`6-2=4` for `2x2`), not the naive `E_int=6`.
  3. **`PROVED` (algebra) / `COUNTEREXAMPLE` to one-coupling Wilson closure - universal residual theorem for every spin `k>=2`.** For a boundary patch of `n>=2` faces with `b in {1,2}` boundary components, put `h=n+b-2` (`h=n-1` disk, `h=n` cylinder), `q_k=c_k^n/(d_k^h c_0^n)`. Matching the fundamental ratio `q_1=q(x)^n/2^h` (where `q=c_1/c_0=x-x^3/6+...`) fixes the unique analytic would-be Wilson coupling `y_P(x)=q^{-1}(q(x)^n/2^h)=x^n/2^h+O(x^{n+2})`. For every `k>=2` the normalized spin-`k` residual has strictly negative leading term
     `q_k(x) - c_k(y_P(x))/c_0(y_P(x)) = [ 1/((k!)^n (k+1)^h) - 1/(k! 2^{kh}) ] x^{kn} + O(x^{kn+2})`.
     The bracket is strictly negative for all `k>=2` and `n>=2` (proof via `2^k<(k+1)k!` for `k>=2`, and `4^k<(k+1)^2 k!` for `b=2`). Hence no simply connected patch or cylinder `n>=2` is a single-coupling Wilson class weight `A exp(y chi_{1/2}(V))` (resp. diagonal one-coupling cylinder weight) for any real `y`. New `b=2` coefficients include `-1/288 x^4` (`k=2`) and `-1/1152 x^6` (`k=3`) for the `L=2` annulus, and `-49/41472 x^8` (`k=2`), `-25/663552 x^12` (`k=3`), `-16747/26542080000 x^16` (`k=4`) for the `2x2` cylinder / `4x1` annulus; the `b=1` formulas reproduce the prior strip table (`-1/24 x^4`, `-19/3456 x^8`, `-13/41472 x^12`, ...).
  4. **`PROVED` - genuine multi-loop couplings for `b=2`.** `W_cyl=sum_k b_k chi_k(A)chi_k(B)` has diagonal double-character coefficient matrix `diag(b_k)` with `b_0,b_1>0`, rank `>=2`; hence it is not a product `F(A)G(B)` and `S=-log(W/W(e,e))` is not additive `f(A)+g(B)` for any `x>0`. The fundamental two-loop coupling is `sigma_{1/2,1/2}(x)=-x^n/2^n+O(x^{n+2})`; for the `2x2` cylinder / `4x1` annulus (`n=4`): `sigma_{1/2,1/2}=-x^4/16+x^6/24-x^8/48+79x^10/8640-551x^12/138240+...`, `sigma_{1,1}=49x^8/41472-19x^10/10368+521x^12/311040+...`, `sigma_{3/2,3/2}=-x^12/27648+...`, with exact off-diagonal mixed coupling `sigma_{1/2,3/2}=-19x^12/165888+...` and generated single-boundary `sigma_{1,0}=sigma_{0,1}=x^8/512+...`. The `L=2` row reproduces the prior annular-strip coefficients exactly (`sigma_{1/2,1/2}=-x^2/4+x^4/12-x^6/24+13x^8/540-3167x^10/207360+22577x^12/2177280+...`).
  5. **`PROVED` finite exact checks.** Exact finite-group tensor contractions on `S_3` and `Q_8` (independent of the character formulas) confirm disk exponent 3 and cylinder exponent 4; negative controls reject the naive exponents 4 and 6. Deterministic pure-stdlib `checks.py` -> `checks.log`: **`SUMMARY: PASS=478 FAIL=0`** (exact `Fraction` arithmetic, no file reads).
- **Scope:** exact 2D SU(2) Wilson lattice-gauge model class and finite-group (`S_3`, `Q_8`) checks only. This does **not** prove or refute actual 4D SU(2) Wilson `A_K`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `(UPT)`, seed `E`, the mass gap, or Clay; those remain `OPEN`. The 2D nonclosure results are lower-dimensional model-class statements and do not assert 4D `A_K` nonclosure.
- **Constants:** `c_0=1+x^2/2+x^4/12+x^6/144+...`, `c_1=x+x^3/3+x^5/24+...`, `c_2=x^2/2+x^4/8+x^6/80+...`; `2x2` disk = 4-strip: `a_1=-x^4/8+...`, `a_2=19x^8/3456-7x^10/864+373x^12/51840-155x^14/31104+6430871x^16/2090188800+...`, `a_3=-31x^12/82944+...`, `a_4=43339x^16/1492992000+...`; `2x2` cylinder = 4-annulus two-loop coefficients above; residual table below.
- **Files:** `REPORT.md` (this report), `checks.py`, `checks.log` (`SUMMARY: PASS=478 FAIL=0`).
- **One-line public summary:** Exact 2D SU(2) Wilson block decimation is shape/topology invariant: any simply connected `n`-plaquette patch equals the `n`-strip weight (the `2x2` block has no 6j/cycle factor), any two-boundary cylinder of area `n` equals the `n`-annulus weight, single-coupling Wilson closure fails in every spin `k>=2` with an explicit negative leading residual, and cylinders generate genuine exact multi-loop couplings.
- **Opening exploited:** the prior open-strip character-convolution/nonclosure theorem, the annular-strip two-loop decimation theorem, and the unfinished `2x2` square-block opening asking whether the dual-graph cycle produces a 6j recoupling or extra dimension factor beyond `c_k^4/d_k^3`. This attack is distinct from the campaign's proof and exploitation lanes and was not claimed elsewhere.
- **Ledger item moved:** **C10-L6** from "strip/annular-strip results only, `2x2` block open" to **complete 2D SU(2) planar disk/cylinder block-decimation laws, shape/topology invariance, universal all-spin Wilson nonclosure with exact residual formula, and exact two-loop/multi-loop coupling tables**; actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 1. Setup and elementary character algebra

Let `G=SU(2)` with normalized Haar measure `dg`, fundamental character `chi_{1/2}(g)=tr_fund(g)`, and denote `chi_k := chi_{k/2}` the character of the spin-`k/2` irrep, dimension `d_k=k+1`. For `x>0` let

`w_x(g)=exp(x chi_{1/2}(g)) = sum_{k>=0} c_k(x) chi_k(g)`,
`c_k(x)=(k+1) I_{k+1}(2x)/x = sum_{m>=0} (k+1) x^{2m+k}/(m!(m+k+1)!)`.

All coefficients are strictly positive for `x>0`, `c_0=1+x^2/2+...`, and `c_k=x^k/k!+O(x^{k+2})`. A plaquette with holonomy `U=prod_{e in boundary} U_e` carries weight `w_x(U)`.

We use two standard facts:
1. **Orthogonality/convolutions.** `int_G chi_k(U) chi_l(U^{-1}) dU = delta_{kl}` and for any `X,Y in G`
   `int_G chi_k(X U) chi_k(U^{-1} Y) dU = chi_k(XY)/d_k`.
2. **Length-`l` chain identity.** For any integer `l>=1` and `A,B in G`,
   `int_{G^l} chi_k(A g_1...g_l) chi_k(g_l^{-1}...g_1^{-1} B) dg_1...dg_l = chi_k(AB)/d_k`.
   Proof: put `h=g_1...g_l`; for fixed `h` there are `|G|^{l-1}` tuples `(g_1,...,g_{l-1})` with `g_l` determined, and the normalized product measure pushes forward to Haar measure on `h`; then apply the single-link identity. (For finite groups the same identity holds with normalized counting measure.) This is the local gluing rule below.

## 2. Exact planar patch decimation

### Theorem A1 (disk patches: shape invariance; `PROVED`)

Let `P` be a finite connected simply connected union of `n>=1` unit square plaquettes in the square lattice (no pinch boundary), with a single boundary cycle of holonomy `V`. Integrating all internal link holonomies gives

`W_P(V;x) = int_{SU(2)^{E_int}} prod_{p in P} w_x(U_p) dU_internal = sum_{k>=0} c_k(x)^n / d_k^{n-1} chi_k(V)`.

**Proof.** Expand every face weight in characters. For a fixed choice of face spin labels `k_p`, consider the contribution of a pure term `prod_p chi_{k_p}(U_p)`. Any connected simply connected polyomino has an ear decomposition: remove boundary squares one at a time whose intersection with the remaining patch is a single nonempty boundary arc (or reverse the order to build from one square by attaching squares along boundary arcs). For the base single square `n=1`, the weight is `sum_k c_k chi_k(V)`, i.e. coefficient `c_k^1/d_k^0`. Suppose `P` is obtained from `P'` (with boundary holonomy `V'`, `n-1` faces) by attaching a square along a boundary arc of length `l>=1` carrying holonomy `g_1...g_l`; the new square has outer boundary path with holonomy `g_l^{-1}...g_1^{-1} V_new` so that `V'` is expressed around the union. For a fixed face label `k` of the new square, the internal-link integral over the `l` shared links is exactly the length-`l` chain identity with `A,B` the remaining boundary segments; it forces the old face label to equal `k` (orthogonality) and produces `1/d_k` times the character `chi_k(V)` of the new full boundary loop. Thus each attached square multiplies the coefficient `c_k^n/d_k^{n-1}` by `c_k/d_k`. Induction gives the stated formula. Positivity of all `c_k` and boundedness `|chi_k(V)|<=d_k` make the series absolutely convergent for every `x>0`: for `n>=2`, each summand is at most `c_k(x)^2 (c_k(x)/d_k)^{n-2}`, and `sum_k c_k(x)^2 = c_0(2x) < infinity` by Peter-Weyl; the case `n=1` is the defining single-plaquette expansion. ∎

**Corollaries (`PROVED`).**
- The weight depends only on `(n,V)`, not on the polyomino shape or on `E_int`.
- For the `2x2` square block, `n=4`, Euler gives `E_int=4`, `V_int=1`, and `E_int - V_int = n-1 = 3`. Hence
  `W_{2x2}(V;x) = sum_k c_k(x)^4/d_k^3 chi_k(V) = W_4^{strip}(V;x)`.
  The dual-graph cycle contributes no factor; in particular there is no 6j symbol and no `1/d_k` suppression. The naive rule "one `1/d_k` per internal link" would give `c_k^4/d_k^4` and is false; it overcounts by one dimension factor per interior vertex (`E_int - V_int = n-1`), as confirmed exactly on `S_3` and `Q_8` below.
- More generally for a genus-zero patch with `b` boundary cycles, Euler's formula `(V_b+V_int)-(E_b+E_int)+n=2-b` with `V_b=E_b` gives `E_int - V_int = n+b-2`; the same gluing induction yields the expected `d_k^{-(n+b-2)}` exponent. Only `b=1,2` are needed below.

### Theorem A2 (cylinders / annular strips; `PROVED`)

Let `P` be an annular strip of circumference `L>=2` and width `1` (`n=L` plaquettes, `b=2`, boundary holonomies `A,B`) or more generally an `L x w` cylinder (`L>=2,w>=1`) of `n=Lw` plaquettes. Then

`W_cyl(A,B;x) = sum_{k>=0} c_k(x)^n / d_k^n chi_k(A) chi_k(B)`.

**Proof.** For width `1`, the prior annular-strip theorem (direct Schur orthogonality around the periodic chain) gives `W=sum_k c_k^L/d_k^L chi_k(A)chi_k(B)`, which is the claimed formula since `n=L`. To pass from width `w` to `w+1`, attach the `L` squares of the new row one at a time along boundary arcs of the top boundary (shared arc length 1 or 2 as the row is laid left-to-right); each attachment leaves `b=2` unchanged, adds one face, and by the chain identity of §1 multiplies the diagonal coefficient by `c_k/d_k`. Starting from width 1 exponent `L`, after `L(w-1)` attachments the exponent is `L+L(w-1)=Lw=n`, giving `c_k^n/d_k^n`. ∎

**Corollary (`PROVED`).** The `2x2` cylinder (`L=w=2,n=4`) has
`W_{2x2 cyl}(A,B;x)=sum_k c_k(x)^4/d_k^4 chi_k(A)chi_k(B)`,
exactly equal to the `4x1` annular strip (area `4`). Euler: `E_int=6`, `V_int=2`, `E_int-V_int=4=n`; the naive `d_k^{-6}` is false (rejected exactly on `S_3` below).

## 3. Universal one-coupling Wilson nonclosure for every spin `k>=2`

Let `P` be either a disk patch (`b=1`, `h=n-1`) or a cylinder/annulus (`b=2`, `h=n`), with `n>=2` faces and fixed boundary holonomies (`V` for `b=1`; `(A,B)` for `b=2`). Put `b_k=c_k^n/d_k^h`, `q_k=b_k/b_0=c_k^n/(d_k^h c_0^n)`. A single-coupling Wilson weight has normalized character ratios `q_k^{W}(y)=c_k(y)/c_0(y)`; in particular `q_1^{W}(y)=q(y)` where `q(x):=c_1(x)/c_0(x)=x-x^3/6+O(x^5)` satisfies `q(0)=0`, `q'(0)=1`, hence has a unique analytic compositional inverse `q^{-1}` near 0. (The same comparison applies to the diagonal character sector `chi_k(A)chi_k(B)` of a `b=2` patch.)

Since `b_1/b_0 = c_1^n/(2^h c_0^n) = q(x)^n/2^h`, matching the fundamental ratio defines the unique formal/analytic coupling

`y_P(x) = q^{-1}(q(x)^n/2^h) = x^n/2^h + O(x^{n+2})`.

### Theorem B (exact residual formula; `PROVED`)

For every integer `k>=2`,
`r_k(x) := q_k(x) - c_k(y_P(x))/c_0(y_P(x))`
`= [ 1/((k!)^n (k+1)^h) - 1/(k! 2^{kh}) ] x^{kn} + O(x^{kn+2})`.
The coefficient in brackets is strictly negative for every `k>=2` and `n>=2`. Consequently the normalized patch weight is not a single-coupling Wilson class weight for any real `y`; all higher-spin diagonal ratios are strictly under-generated at leading order.

**Proof.** `c_k(x)/c_0(x)=x^k/k!+O(x^{k+2})`; since `y_P~x^n/2^h`, `c_k(y_P)/c_0(y_P)=y_P^k/k!+O(y_P^{k+2})=x^{kn}/(k!2^{kh})+O(x^{kn+2})`. Meanwhile `q_k=(c_k/c_0)^n/d_k^h = x^{kn}/((k!)^n(k+1)^h)+O(x^{kn+2})`. Subtract. For the sign let `R=2^{kh}/((k!)^{n-1}(k+1)^h)`, so bracket `=(1/(k!2^{kh}))(R-1)`. For `b=1`, `h=n-1`, `R=[2^k/((k+1)k!)]^{n-1}` For the sign, `2^k<(k+1)k!` for `k>=2`: at `k=2`, `4<6`; if it holds at `k`, then `2^{k+1}<2(k+1)k!<(k+2)(k+1)k!=(k+2)(k+1)!` since `2<k+2`. For `b=2`, `h=n`, `R=k![2^k/((k+1)k!)]^n <= k![2^k/((k+1)k!)]^2 = 4^k/((k+1)^2 k!)` because the base is `<1` and `n>=2`; and `4^k<(k+1)^2 k!` for all `k>=2` (base `k=2:16<18`; if true for `k`, then `4^{k+1}<4(k+1)^2 k! < (k+2)^2(k+1)k!` since `4(k+1)<(k+2)^2`). Thus `R<1`, bracket `<0`. ∎

**Exact residual table** (verified by `Fraction` series to degree 16; leading coefficient shown as `c x^{kn}`):

| patch class | `n` | `h` | `k=2` (spin 1) | `k=3` (spin 3/2) | `k=4` (spin 2) |
|---|---:|---:|---|---|---|
| strip / any disk patch (`b=1`) | 2 | 1 | `-1/24 x^4` | `-1/72 x^6` | `-13/5760 x^8` |
| strip / `2x2` disk (`b=1`) | 4 | 3 | `-19/3456 x^8` | `-13/41472 x^12` | `-3367/331776000 x^16` |
| `2x3` disk (`b=1`) | 6 | 5 | `-211/497664 x^12` | - | - |
| `L=2` annulus (`b=2`) | 2 | 2 | `-1/288 x^4` | `-1/1152 x^6` | `-43/460800 x^8` |
| `2x2` cylinder / `4x1` annulus (`b=2`) | 4 | 4 | `-49/41472 x^8` | `-25/663552 x^12` | `-16747/26542080000 x^16` |

The first two rows reproduce the prior open-strip coefficients; the `L=2` row and `2x2` cylinder row are the new two-boundary exact residuals.

## 4. Effective actions and genuine multi-loop couplings

### 4.1 Disk block (`2x2` = 4-strip)

Expanding `S_P(V;x)=-log(W_P(V;x)/W_P(e;x))=sum_{k>=1} a_k(x) chi_k(V)` for `n=4,b=1` gives exact rational coefficients (through degree 16):
- `a_1=-x^4/8+x^6/12-x^8/24+79x^10/4320-437x^12/51840+...`
- `a_2=19x^8/3456-7x^10/864+373x^12/51840-155x^14/31104+6430871x^16/2090188800+...`
- `a_3=-31x^12/82944+...`, `a_4=43339x^16/1492992000+...`.

The leading spin-1 effective coupling is `+19/3456 x^8 = -r_2` (the log term `q_1^2/2` does not alter the leading term since `q_1~x^4`). This is the exact `2x2` square-block answer: identical to the 4-strip effective action, no cycle/6j correction.

### 4.2 Cylinder (`2x2` cylinder = `4x1` annulus): nonseparability and multi-loop couplings

For `n=4,b=2` (`2x2` cylinder / `4x1` annulus),
`W_cyl(A,B;x)=sum_k b_k chi_k(A)chi_k(B)`, `b_k=c_k^4/d_k^4>0`.
Suppose `W_cyl=F(A)G(B)` with bounded measurable positive `F,G`; then its double-character coefficient matrix factorizes as `F_a G_b` and has rank `<=1`. But `M_{a,b}=delta_{ab} b_a` has `M_{0,0}=b_0>0`, `M_{1,1}=b_1>0` and off-diagonal zeros, so the `2x2` minor `b_0 b_1` is nonzero; contradiction. Hence `W_cyl` is not separable and `S_cyl(A,B;x)=-log(W_cyl/W_cyl(e,e))` is not an additive single-boundary action `f(A)+g(B)` for any `x>0`. This is the multi-loop nonclosure mechanism.

Let `W_cyl(e,e)=sum_k b_k d_k^2`, and expand `S_cyl=sum_{a,b>=0} sigma_{a,b}(x) chi_a(A)chi_b(B)` (`sigma_{0,0}=0`). Exact rational series through degree 16 (all other terms absent by symmetry/degree):

| coefficient | exact series (`2x2` cylinder = `4x1` annulus) |
|---|---|
| `sigma_{1,1}` (`chi_{1/2}(A)chi_{1/2}(B)`) | `-x^4/16 + x^6/24 - x^8/48 + 79x^10/8640 - 551x^12/138240 + ...` |
| `sigma_{2,2}` (`chi_1(A)chi_1(B)`) | `+49x^8/41472 - 19x^10/10368 + 521x^12/311040 - ...` |
| `sigma_{3,3}` (`chi_{3/2}(A)chi_{3/2}(B)`) | `-x^12/27648 + ...` |
| `sigma_{1,3}=sigma_{3,1}` (mixed spin) | `-19x^12/165888 + ...` |
| `sigma_{2,0}=sigma_{0,2}` (single-boundary generated) | `+x^8/512 + ...` |

General leading term: `sigma_{1/2,1/2}(x)=-x^n/2^n+O(x^{n+2})` (`n>=2`). For `n=2` (`L=2` annulus) these reduce exactly to `sigma_{1/2,1/2}=-x^2/4+x^4/12-x^6/24+13x^8/540-3167x^10/207360+22577x^12/2177280+...`, `sigma_{1/2,3/2}=-x^6/288+...`, `sigma_{1,1}=x^4/288-...`, `sigma_{3/2,3/2}=x^8/2160-...`, reproducing the prior annular-strip table and extending it with the new `4`-area (2x2 cylinder) coefficients.

## 5. Exact computational certification

`checks.py` is pure Python 3 stdlib, deterministic, exact `Fraction` (no floating point, no file reads). `checks.log`: `SUMMARY: PASS=478 FAIL=0`.

- **Section A (series):** exact Bessel character series `c_0,c_1,c_2`, leading `x^k/k!`, positivity, Peter-Weyl `sum c_k^2=c_0(2x)` through degree 16, `q=c_1/c_0=x-x^3/6+...`.
- **Section B-C (patch laws):** exact equality of the `2x2` disk coefficient vector with 4-strip (`h=3`), rejection of naive `h=4`; exact equality of the `2x2` cylinder with 4-annulus (`h=4`), rejection of naive `h=6`; full exact bivariate character-log series for `n=2` and `n=4` cylinders, reproducing the prior annular rows and giving `sigma` coefficients above.
- **Section D (residual theorem):** fixed-point solution `q(y)=q_1` verified exactly; for `(n,h)=(2,1),(4,3),(6,5),(2,2),(4,4)` every `k` fits `r_k` with exact `Fraction` leading coefficient and degree `kn`; integer inequality certificates `2^k<(k+1)k!`, `4^k<(k+1)^2k!` for `k=2..24`, and ratio certificates `R<1` for `b=1,2`, `n=2..10`, `k=2..10`; negative controls reject tampered signs/coefficients.
- **Section E (finite-group exact contraction):** independent bucket-elimination contraction of the raw face weights directly from group multiplication tables, summing over all internal link assignments with normalized Haar counting measure.
  - `S_3` (order 6, irreps `1,1,2`) disk `2x2`: all pure irreps and all boundary holonomies `V`, plus a generic rational class function `a=(1,1/2,1/3)` all `V`: exact match to `sum_rho a_rho^4 chi_rho(V)/d_rho^3`; naive exponent 4 rejected (`S_3` standard at `V=e`: exact `1/4`, naive `1/8`).
  - `Q_8` (order 8, irreps `1,1,1,1,2`) disk `2x2`: standard 2D irrep all `V`, all other irreps at `e`: exact match exponent 3.
  - `S_3` cylinder `2x2`: all three pure irreps at `(e,e)` and `(transposition,transposition)` plus standard 2D irrep at all 9 class-representative `(A,B)` pairs: exact match to `sum_rho a_rho^4 chi_rho(A)chi_rho(B)/d_rho^4`; naive exponent 6 rejected.
- **Section F (inherited-constant audit):** exact `D_n` strip mismatch table (`n=2..5`), exact spin-3/2 strip residuals (`n=2..6`), leading annular coefficient, residual formula control.

## 6. Ledger change, credits, and scope

- **Opening exploited -> result -> ledger change.** Prior seeds proved open-strip decimation/nonclosure and annular-strip decimation with genuine two-loop coupling, leaving open whether a thicker/closed 2D block (e.g. `2x2`) produces an extra 6j recoupling or dimension factor, and whether all disk shapes agree. Result: exact planar disk and cylinder decimation laws, `2x2=4-strip`, `2x2 cylinder=4-annulus`, exact exponent `n+b-2=E_int-V_int` (interior-vertex cancellation), universal all-spin residual theorem for one-coupling Wilson closure, and exact two-loop/multi-loop tables. **C10-L6** moves from strip/annular-strip only to complete planar block laws and generated multi-loop couplings in the 2D SU(2) model class.
- **Credits (internal, read-only):** prior open-strip character-convolution and one-coupling nonclosure theorem; prior annular-strip formula and two-loop nonseparability theorem; unfinished `2x2` square-block opening exploration. No external material, no third-party code; pure stdlib exact arithmetic derived from definitions.
- **Scope guard.** Every theorem, counterexample/no-go, and table in this report is an exact statement for 2D SU(2) Wilson lattice gauge theory on square-plaquette patches or finite groups (`S_3`, `Q_8`). None is an actual 4D SU(2) Wilson theorem or counterexample. Actual 4D SU(2) Wilson `A_K`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `(UPT)`, seed `E`, mass gap, and Clay remain `OPEN`.

## 7. Final label table

`PROVED` = planar disk-patch shape-invariance theorem (`W_P=sum c_k^n/d_k^{n-1} chi_k(V)`); `2x2` block = 4-strip; cylinder/annulus theorem (`sum c_k^n/d_k^n chi_k(A)chi_k(B)`); `2x2` cylinder = `4x1` annulus; universal residual formula and strict negativity for all `k>=2`; cylinder nonseparability and exact two-loop/multi-loop tables; finite-group `S_3`/`Q_8` checks. `COUNTEREXAMPLE`/no-go = single-coupling Wilson closure for every planar boundary patch/cylinder `n>=2`, and naive internal-edge exponent (`E_int=4` disk, `E_int=6` cylinder). `OPEN` = all actual 4D SU(2) Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
