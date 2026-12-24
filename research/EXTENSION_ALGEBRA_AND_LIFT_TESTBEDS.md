# Exact extension algebra, finite-box/finite-group lift testbeds, and minimal-oscillation non-uniqueness for the toron holonomy model

**Date:** 2026-12-24

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below concerns the reduced constant-mode / adjoint one-loop torus model, a finite-box lattice testbed, or finite-group toys. **Actual 4D SU(2) Wilson, `(B°)/(B_tun)`, `E`, and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** canonical SO(3) extension uniqueness/obstruction and lift-dependent noncommuting one-loop determinants (toron / principal-box effective-potential campaign), computation/certification lane.
- **Opening exploited:** prior exact K=84/K=210 toron Ritz and all-β local-chart obstruction; row-norm extension `F_row(V)=V_nz(phi(|v_1|),phi(|v_2|),phi(|v_3|))`; the grid-only (not proved) Weyl-cell range of `V_nz`; the single curvature-ratio-5 lift illustration; and the concurrent specialist proof report on the flat-chart lift fiber, heat-kernel coefficient `a_2=-(16/3)W`, `k=0` determinant ratio `325`, and nonexistence of a C¹ extension.
- **Claims and labels:**
  1. **`PROVED` - exact SO(3)-invariant polynomial algebra and non-uniqueness kernel.** For `G=V V^T` with simultaneous row rotations `V -> R V`, the `O(3)`-invariant polynomial ring is `R[e1,e2,e3]` with `e1=Tr G`, `e2=W(V)=sum_{i<j}|v_i x v_j|^2 >= 0`, `e3=det G=det(V)^2 >= 0`. Restriction to the commuting cone `W=0` (= rank `V <= 1`, rank `G <= 1`) has kernel exactly the ideal `(e2,e3)` and image `R[e1]`, `e1=sum alpha_i^2`. Therefore: no SO(3)-invariant polynomial extension of `V_nz` exists; every polynomial extension that exists lies in the infinite-dimensional affine family `p0(e1) + e2 A(e1,e2,e3) + e3 B(e1,e2,e3)` (explicit `e1` vs `e1+7 e2`); and no function of the eigenvalues/singular values of `G` alone can extend `V_nz`.
  2. **`PROVED` - rigorous rational-Fourier non-spectral witness.** The commuting points `d_A=(1/2,0,0)` and `d_B=(2/5,3/10,0)` have equal `e1=Tr G=pi^2|d|^2=pi^2/4`, while exact rational Fourier bounds with explicit tail prove `U_1l(d_A) in [1.584216325562, 1.636185286572]` and `U_1l(d_B) in [1.739112702825, 1.791081663835]`; hence `V_nz(d_A) < V_nz(d_B)` and `V_nz` is not a function of `Tr G` (nor of the spectrum of `G`).
  3. **`PROVED` (unconditional lower bound) / `PROVED-CONDITIONAL` (attainment) - minimal oscillation and explicit non-uniqueness at the minimum.** Every bounded SO(3)-invariant extension agreeing with `V_nz` on the commuting torus has oscillation `>= Omega_nz = sqrt(3) pi - Omega_1l = 3.374903941761...`, from `V_nz(0)=0` and `V_nz(1/2,1/2,1/2)=-Omega_nz` alone. Conditional on the Weyl-cell range `V_nz([0,1/2]^3) subset [-Omega_nz,0]` (currently `OPEN`/`NUMERICAL` in the campaign ledger), `F_row` attains oscillation exactly `Omega_nz`, and for every `0<eps<=Omega_nz` the explicit continuous family
     `F_eps(V) = F_row(V) + eps * [W/(1+W)] * F_row(V)(F_row(V)+Omega_nz)/Omega_nz^2`
     is a distinct bounded SO(3)-invariant extension agreeing on commuting triples whose range remains exactly `[-Omega_nz,0]` (oscillation `Omega_nz`). Thus minimal-oscillation extensions are non-unique with an explicit formula, not merely by an abstract bump.
  4. **`PROVED` - exact zero-momentum fiber determinants and lift ratios.** For `h_1=(pi/2)sigma_3`, `h_2=(pi/2)sigma_1` on orthogonal axes, `H(0)=-sum_i ad(h_i)^2 = pi^2 diag(1,2,1)`, `det=2 pi^6`; for the same-holonomy lift `h_1'=(5pi/2)sigma_3`, `H(0)=pi^2 diag(25,26,1)`, `det=650 pi^6`, ratio `325` (independently reproducing the concurrent proof report). For `theta_1=(4k+1)pi`, `theta_2=pi`, the ratios are `((4k+1)^2((4k+1)^2+1))/2 = 1, 325, 3321, 14365, 41905,...` (growth `~8k^4`), while the curvature-vector ratio is `5` (squared ratio `25`).
  5. **`PROVED` - exact finite-box L=4 lattice testbed (model).** On a 4^3 periodic adjoint lattice with rational SO(3) links `Rz(3/5,4/5)`, `Rx(3/5,4/5)`, `I` and massive covariant Laplacian `H_m(k)=(6+m)I - sum_i(e^{ik_i}R_i + e^{-ik_i}R_i^T)` (`k_i in {0,pi/2,pi,3pi/2}`, `m=1`), exact Gaussian-rational determinants over all 64 Fourier blocks satisfy: (i) for commuting links `(Rz(a), Rz(-a), I)`, the lift shift `R_1 -> D R_1 = Rz(a+pi)` (`D=diag(-1,-1,1)`) preserves the 4-step holonomy, is exactly a lattice gauge transformation `g(x)=D^{x_1}`, and gives equal determinants; (ii) for noncommuting links `(Rz(a), Rx(a), I)`, the lift shift preserves the 4-step holonomy `R_1^4=(R_1')^4` but changes the gauge-invariant plaquette trace from `1491/625` to `531/625` and changes the exact determinant (ratio `1.211864...`). In this finite-box model lift-invariance holds for commuting holonomies and fails for noncommuting ones.
  6. **`PROVED` (finite-group exact computation; TOY/testbed only).** Simultaneous-conjugation orbit counts on `G^k`: `S_3` `k=2` has 11 total / 8 commuting / 3 noncommuting orbits (18/36 commuting tuples), `k=3` has 49/21/28 (48/216 commuting triples); `Q_8` and `D_8` each have `k=2` 28/22/6 (40/64 commuting pairs), `k=3` 176/92/84 (176/512 commuting triples). The positive kernel dimensions count independent invariant functions vanishing on the commuting locus (finite-group non-uniqueness), and commuting tuples count flat connections.
  7. **`OPEN`.** Whole-cell proof or certified interval certificate of the Weyl-cell range of `V_nz`; a nonperturbative Ad-invariant noncommuting one-loop determinant; principal holonomy reduction; actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, mass gap and Clay.
- **Scope:** reduced constant-mode / adjoint one-loop torus model on the flat 9D chart and compact holonomy quotient; finite-box `L=4` adjoint lattice testbed; finite groups `S_3, Q_8, D_8` as toys. None is a 4D SU(2) Wilson lattice theorem.
- **Key constants:** `Omega_1l = 2.0664941509415617423521..23` (inherited certified bracket); `Omega_nz = sqrt(3)pi - Omega_1l = 3.374903941761...` (rational bracket `(3.374903941761, 3.374903941762)` certified here); `U_1l(1/2,0,0) in [1.584216325562, 1.636185286572]`, `U_1l(2/5,3/10,0) in [1.739112702825, 1.791081663835]`; `k=0` determinant ratio `325`; `L=4` noncommuting determinant ratio `1.211864...`; plaquette traces `1491/625` vs `531/625`; group orbit counts above.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**51 PASS / 0 FAIL**, ~6.4 s, pure Python 3 standard library, deterministic, reads no files).
- **One-line public summary:** Exact invariant-ring classification, a rational non-spectral witness, finite-box and finite-group lift testbeds, and explicit minimal-oscillation non-unique extensions for the reduced toron holonomy model.
- **Ledger status change:** the extension-uniqueness half gains an exact polynomial-kernel classification and non-spectral witness; the lift-dependence half gains exact finite-box and finite-group testbeds and an independent `k=0` ratio-325 certificate; minimal-oscillation attainment stays `PROVED-CONDITIONAL` on the still-open Weyl-cell range, while the oscillation lower bound and explicit minimal-oscillation-preserving non-uniqueness family are `PROVED`; actual 4D SU(2) Wilson remains `OPEN`.

---

## 1. SO(3)-invariant polynomial algebra (`PROVED`)

Let `V in R^{3x3}` have rows `v_1,v_2,v_3`; `SO(3)` acts by simultaneous row rotations `V -> R V`. Put `G=V V^T` (symmetric positive semidefinite, `G_{ij}=v_i·v_j`). The action becomes orthogonal conjugation `G -> R G R^T`. Since `G` is symmetric, `SO(3)` and `O(3)` invariants coincide and are generated by the elementary symmetric functions
`e1 = Tr G`,
`e2 = (1/2)[(Tr G)^2 - Tr G^2] = sum_{i<j} |v_i x v_j|^2 = W(V) >= 0`,
`e3 = det G = det(V)^2 >= 0`.
(`checks.py` verifies the identity `W=e2` and `det G=det(V)^2` exactly on 200 random integer matrices, and the rank-one identity `G_{ij}=alpha_i alpha_j`, `e2=e3=0`, `e1=sum alpha_i^2` on 100 random commuting triples.)

The commuting cone is `W=0`, equivalently all `v_i` parallel (rank `V<=1`, rank `G<=1`); for commuting triples `v_i=alpha_i e`, `G=alpha alpha^T` has only `e1=sum alpha_i^2` as nonzero elementary symmetric function. The restriction `rho: R[e1,e2,e3] -> R[e1]` sends `e2,e3 -> 0`, hence `ker rho` contains `(e2,e3)`. Conversely, if `p(e1,e2,e3)` vanishes on all rank-one matrices, then `p(t,0,0)=0` for all `t=sum alpha_i^2 >= 0`; a univariate polynomial vanishing on a half-line is identically zero, so `p=e2 A + e3 B`. Therefore
`ker rho = (e2,e3)`, `im rho = R[e1]`.
Consequences:
1. Polynomial extensions agreeing on the commuting cone exist only for functions of `e1`; whenever one exists (`p0(e1)`), all polynomial extensions are `p0(e1) + e2 A + e3 B`, infinite-dimensional and non-unique (`e1` and `e1+7 e2` agree on `W=0` and differ at `V=I`, where `(e1,e2,e3)=(3,3,1)`).
2. No polynomial SO(3)-invariant extension of `V_nz` exists, and no spectral-only function (eigenvalues/singular values of `G`) extends `V_nz`, because on the commuting cone such a function is a function of `e1=pi^2|d|^2`; Section 2 supplies an explicit rational counterexample.

This is an exact algebraic obstruction: it does not depend on the grid or on any numerical evaluation of `V_nz`.

---

## 2. Rigorous rational-Fourier non-spectral witness (`PROVED`)

The one-loop potential on the Weyl cell is
`U_1l(d) = pi^{-2} sum_{m in Z^3, m!=0} (1 - cos(2 pi m·d)) / |m|^4`, `d=(alpha/pi) in [0,1/2]^3`,
and `V_nz(d)=U_1l(d)-2 pi |d|`. On commuting triples `G=alpha alpha^T`, the only spectral invariant is `e1=Tr G=|alpha|^2=pi^2|d|^2`.

Take `d_A=(1/2,0,0)` and `d_B=(2/5,3/10,0)`. Both lie in `[0,1/2]^3` and satisfy `|d_A|^2=1/4=4/25+9/100=|d_B|^2`, so they have identical `e1=pi^2/4`, identical `e2=e3=0`, and differ only in the direction of `d`. `checks.py` encloses `U_1l` using exact rational arithmetic:
- a Machin rational bracket for `pi` (width `<=2e-50`) and a rational `sqrt(3)` bracket (width `<=1e-30`);
- exact rational Taylor enclosures of `cos(2 pi r/Q)` for rational residues `r/Q`, outward-rounded at `1e-22`;
- the finite Fourier box `|m_i|<=50` summed in integer fixed point (`scale=10^20`) grouped by residue, with the rigorous tail bound `0 <= sum_{|m|>M}(1-cos)/|m|^4 <= 2*4*pi/(M-1)` from the disjoint unit-cube integral.

The resulting rigorous enclosures are
`U_1l(1/2,0,0) in [1.584216325562, 1.636185286572]`,
`U_1l(2/5,3/10,0) in [1.739112702825, 1.791081663835]`.
Since the intervals are disjoint and ordered, `U_1l(d_A) < U_1l(d_B)`. Both points have `2 pi |d| = pi`, so `V_nz(d_A) < V_nz(d_B)` while `e1` (hence the entire spectrum of `G`) is equal. This is a machine-checked rational witness that no spectral/`Tr G`-only extension (polynomial or not) can agree with `V_nz` on the commuting cone. The exact rational inequalities are in `checks.log` (S2); the printed decimals are displays only.

---

## 3. Extensions, oscillation bounds, and minimal-oscillation non-uniqueness

### 3.1 Unconditional oscillation lower bound (`PROVED`)

Let `F` be any bounded SO(3)-invariant function on the constant-mode chart whose restriction to commuting triples equals `V_nz`. At `V=0` (commuting triple `alpha=0`) `V_nz(0)=0`; at the toron corner `V_c=diag(pi/2,pi/2,pi/2)` (commuting triple `alpha_i=pi/2`), `V_nz(1/2,1/2,1/2) = Omega_1l - sqrt(3) pi = -Omega_nz`. Using the inherited certified bracket `Omega_1l in [2.0664941509415617423521, 2.0664941509415617423523]` and the rational `pi` and `sqrt(3)` brackets, `checks.py` proves `3.374903941761 < Omega_nz < 3.374903941762`. Hence
`osc(F) = sup F - inf F >= F(0) - F(V_c) = Omega_nz`.
This does not use any global sign/range statement for `V_nz`.

### 3.2 Attainment and explicit minimal-oscillation-preserving family (`PROVED-CONDITIONAL` on the Weyl-cell range)

The row-norm extension is `F_row(V)=V_nz(phi(|v_1|),phi(|v_2|),phi(|v_3|))`, `phi(r)=min(r,pi-r)/pi`. It is continuous, Lipschitz, bounded, SO(3)-invariant (each `|v_i|` is invariant under simultaneous row rotations), and agrees with `V_nz` on every commuting triple (including the compact fold). If the Weyl-cell range `V_nz([0,1/2]^3) subset [-Omega_nz,0]` holds (currently `OPEN`/`NUMERICAL`; not proved here), then `F_row` has range exactly `[-Omega_nz,0]` and oscillation `Omega_nz`, so `Omega_nz` is the exact minimal oscillation over continuous SO(3)-invariant extensions.

For `0<eps<=Omega_nz` and `W=W(V)=e2(G)>=0`, define
`F_eps(V) = F_row(V) + eps * [W/(1+W)] * F_row(V)(F_row(V)+Omega_nz)/Omega_nz^2`.
Because `W/(1+W) in [0,1)` is bounded, continuous, SO(3)-invariant and vanishes exactly on the commuting cone, `F_eps` equals `F_row` on every commuting triple. For `t=F_row in [-Omega_nz,0]`, `t(t+Omega_nz) <= 0`, so `F_eps <= t <= 0`. The function `h(t)=t + eps*eta*t(t+Omega_nz)/Omega_nz^2` with `0<=eta<1` has derivative `1 + eps*eta*(2t+Omega_nz)/Omega_nz^2 >= 1 - eps*eta/Omega_nz >= 0` (since `|2t+Omega_nz|<=Omega_nz` and `eps<=Omega_nz`), so `h` is increasing on `[-Omega_nz,0]` with `h(-Omega_nz)=-Omega_nz`, `h(0)=0`; hence `F_eps in [-Omega_nz,0]`. It takes both endpoint values `0` (at `V=0`) and `-Omega_nz` (at the toron corner), so its oscillation is exactly `Omega_nz`. At any noncommuting point where `F_row` is strictly between the endpoints (for example rows of length `pi/3` along three mutually orthogonal axes, where `F_row=V_nz(1/3,1/3,1/3) in (-Omega_nz,0)` and `W=3(pi/3)^4=pi^4/27>0`), `F_eps(V) != F_row(V)`. This gives an explicit continuous family of distinct minimal-oscillation extensions, strengthening the prior existence-by-bump argument. `checks.py` verifies the range inequality on an exact rational grid of `(t,W,eps)` values (S1).

The concurrent specialist proof report proves that no `C^1` SO(3)/Weyl-invariant extension exists (nonzero Weyl-wall normal derivative and corner conical cusp); `F_row` is Lipschitz and remains the optimal regularity example. The present work does not reprove that analytic statement; it supplies the exact algebraic/testbed complements.

### 3.3 Inherited proof gap flagged (`ERRATUM`/scope)

Earlier toron reports label `V_nz <= 0` and the global minimum at the corner "PROVED" by citing a `2*pi` Lipschitz bound, while later audits and the campaign ledger list the whole-cell sign/range as `NUMERICAL`/`OPEN`. In particular, the displayed derivation "`U_1l>=0` and `|d|<=sqrt(3)/2` imply `V_nz >= Omega_1l - sqrt(3) pi`" is invalid: it yields only `V_nz >= -sqrt(3) pi = -5.4414`, not `-Omega_nz = -3.3749`; the lower bound requires an independent comparison (equivalently a global `2*pi` Lipschitz/gradient bound), and `F_row`'s exact range requires the upper bound too. We therefore keep the global range statement `OPEN`/`NUMERICAL` and label attainment `PROVED-CONDITIONAL`, not `PROVED`.

---

## 4. Lift dependence: exact fiber determinants and finite-box lattice testbed

### 4.1 Exact zero-momentum fiber determinants (`PROVED`)

Work in `su(2) ~ R^3` with `ad_A = 2[A]_x` (so `[A,B]=2 A x B`). For `h_i = i (theta_i/2) n_i·sigma`, `B_i=i ad(h_i)` is Hermitian with eigenvalues `±theta_i, 0` and `B_i^2=theta_i^2 (I - n_i n_i^T)`. At zero spatial momentum the constant-connection fluctuation operator is `H(0) = -sum_i ad(h_i)^2 = sum_i B_i^2 = (sum_i theta_i^2) I - sum_i theta_i^2 n_i n_i^T`. For orthogonal axes `n_1=e_3`, `n_2=e_1`, `n_3=0`, `H(0)=diag(theta_1^2, theta_1^2+theta_2^2, theta_2^2)`.
- `h_1=(pi/2)sigma_3` (`theta_1=pi`), `h_2=(pi/2)sigma_1` (`theta_2=pi`): `H(0)=pi^2 diag(1,2,1)`, `det=2 pi^6`.
- `h_1'=(pi/2+2pi)sigma_3=(5pi/2)sigma_3` (`theta_1=5pi`, same `exp(h_1')=exp(h_1)=i sigma_3`): `H(0)=pi^2 diag(25,26,1)`, `det=650 pi^6`.
- determinant ratio `=650/2=325`; for `theta_1=(4k+1)pi`, ratio `((4k+1)^2((4k+1)^2+1))/2` grows like `8k^4` (`1,325,3321,14365,41905` for `k=0..4`), unbounded over the lift fiber.
- curvature commutator `[h_1',h_2]=5[h_1,h_2]`: curvature-vector ratio `5`, squared-norm ratio `25` (`checks.py` checks the exact rational squares).

These are exact rational multiples of `pi^6`; `checks.log` records each identity. This independently reproduces the concurrent specialist report's `k=0` ratio `325` and heat-kernel/fiber results.

### 4.2 Exact finite-box L=4 adjoint lattice Laplacian (`PROVED`, finite model)

To go beyond a single Fourier mode, take a periodic `4^3` lattice, adjoint color `R^3`, and constant rational SO(3) link matrices
`Rz(a) = [[3/5,-4/5,0],[4/5,3/5,0],[0,0,1]]`, `Rx(a) = [[1,0,0],[0,3/5,-4/5],[0,4/5,3/5]]`, `I`, with `a=arccos(3/5)`.
The massive gauge-covariant lattice Laplacian is
`(H_m f)(x) = (6+m) f(x) - sum_i [ R_i f(x+e_i) + R_i^T f(x-e_i) ]`, `m=1`.
Because links are constant, Fourier transform on `Z_4^3` (phases `e^{2 pi i k_i/4}=i^{k_i}` in `{+1,+i,-1,-i}`, Gaussian rationals) gives the exact 3x3 blocks
`H_m(k) = (6+m) I - sum_i [ e^{i k_i} R_i + e^{-i k_i} R_i^T ]`, `k_i in {0,pi/2,pi,3pi/2}`.
Every determinant and the product over all 64 blocks are computed in exact rational arithmetic (`Fraction` real/imaginary pairs); the imaginary part is identically zero and the determinant is positive. `checks.py` computes both configurations and verifies:

1. **Commuting:** `(R_1,R_2,R_3)=(Rz(a),Rz(-a),I)`. Let `D=diag(-1,-1,1)=Rz(pi)` and `R_1'=D R_1=Rz(a+pi)`. Then `(R_1')^4=R_1^4` (same 4-step holonomy in direction 1). The site-dependent color rotation `g(x)=D^{x_1}` satisfies `g(x+e_i) R_i g(x)^{-1}` equal to `(R_1',R_2,I)` identically (because `D` commutes with all `R_i` and `D^4=I`), so this lift shift is an exact lattice gauge transformation. Consequently `det H_m` is exactly equal for the two configurations (`checks.log` S4).
2. **Noncommuting:** `(R_1,R_2,R_3)=(Rz(a),Rx(a),I)`. The same shift `R_1'=D R_1=Rz(a+pi)` again satisfies `(R_1')^4=R_1^4`, so the 4-step SO(3) holonomy around direction 1 is unchanged. But the plaquette `P=R_1 R_2 R_1^T R_2^T` has trace `1491/625` before and `531/625` after the shift; plaquette trace is gauge invariant, so the two link configurations are not gauge equivalent. The exact determinants differ: their exact rational ratio displayed to six decimals is `1.211864...` (`checks.log` S4).

Thus the finite-box lattice model exhibits sharply: lift shift of a commuting holonomy is a lattice gauge transformation with identical determinant; lift shift of a noncommuting holonomy preserves the global cycle holonomies but changes a gauge-invariant plaquette and the exact determinant. The mechanism is the nonzero curvature `[h_i,h_j]` of a constant noncommuting connection, which is not removable by a periodic adjoint gauge transformation. This is a finite-box toy testbed (smallest `L=4` permitting rational √-free lifts of the form `a -> a+pi`); it is not a 4D SU(2) Wilson theorem. It also shows why a flat-chart noncommuting "one-loop determinant" cannot be a function of the holonomy triple alone.

---

## 5. Finite-group testbed (`PROVED`, finite toys)

For a finite nonabelian group `G`, simultaneous conjugation `(x_1,...,x_k) -> (g x_1 g^{-1},...,g x_k g^{-1})` defines the invariant-function space on `G^k`. The commuting locus `C_k={(x_i): x_i x_j=x_j x_i}` is conjugation-invariant; an invariant function on `C_k` extends by zero on noncommuting orbits, so
`dim{invariant functions on G^k vanishing on C_k} = #(noncommuting orbits) = #(total orbits) - #(commuting orbits) >= 0`,
and `|Hom(Z^k,G)| = #(commuting k-tuples)` counts flat connections on a `k`-torus. Exact group-table enumeration (`checks.log` S5) gives:

| group | `k` | total orbits | commuting orbits | noncommuting orbits (kernel dim) | commuting tuples / total |
|---|---:|---:|---:|---:|---:|
| `S_3` (`|G|=6`) | 2 | 11 | 8 | 3 | 18 / 36 |
| `S_3` | 3 | 49 | 21 | 28 | 48 / 216 |
| `Q_8` (`|G|=8`) | 2 | 28 | 22 | 6 | 40 / 64 |
| `Q_8` | 3 | 176 | 92 | 84 | 176 / 512 |
| `D_8` (`|G|=8`) | 2 | 28 | 22 | 6 | 40 / 64 |
| `D_8` | 3 | 176 | 92 | 84 | 176 / 512 |

For every group the kernel is nonzero: invariant functions exist that vanish on all commuting tuples and are nonzero on noncommuting ones, the exact finite-group analogue of the continuous `(e2,e3)` kernel and non-uniqueness. Noncommuting tuples exist in all cases (no flat connection realizes them). These are **TOY** finite-group computations only; they make no claim about 4D SU(2) Wilson measures.

---

## 6. Scope audit: toy-to-Wilson and inherited overclaims flagged

1. **Grid ≠ proof.** The range `V_nz in [-3.374904,0]` on the Weyl cell was obtained on grids (and quoted as exact oscillation in early reports) while the campaign ledger now correctly lists the whole-cell sign/range as `NUMERICAL`/`OPEN`. The range is only used conditionally here; Section 3.3 records the invalid lower-bound derivation (`U_1l>=0` with `|d|<=sqrt(3)/2` gives `-sqrt(3)pi`, not `-Omega_nz`).
2. **Ratio 5 is curvature, not a determinant.** The single curvature-commutator norm ratio `5` is not itself a one-loop determinant ratio; the exact `k=0` fiber determinant ratio is `325` (independently certified here and in the concurrent specialist report). Even `325` is a fixed finite-momentum determinant of the flat-chart constant-connection operator, not a renormalized full 4D continuum determinant, and not a Wilson observable.
3. **"Not a function on the holonomy quotient" needs precision.** For noncommuting holonomies, the flat-chart lift-indexed operator `P_A` has lift-dependent curvature, heat coefficients and `k=0` spectrum; but a lattice-defined Hessian built from group links is a function of the group elements, and `F_row` is an explicit Ad-invariant extension on the compact quotient. The obstruction is to deriving a canonical determinant from flat-chart Lie-algebra lifts alone; existence of a nonperturbative Ad-invariant determinant remains `OPEN`.
4. **Regularity class matters.** `F_row` is continuous/Lipschitz, not `C^1`; the minimal-oscillation theorem is for continuous extensions and is conditional on the Weyl-cell range. The no-`C^1` cusp obstruction belongs to the concurrent specialist report; a statement "every SO(3)-invariant extension has oscillation >= Omega_nz" is unconditional, but "the exact minimum is attained" needs the range.
5. **Finite-box and finite-group testbeds are models/toys.** The `L=4` adjoint lattice determinant testbed is a finite-dimensional reduced model; `S_3/Q_8/D_8` orbit tables are finite-group toys. Neither is the 4D SU(2) Wilson lattice Boltzmann measure, `(B°)`, `(B_tun)`, `E`, or the mass gap.
6. **Actual 4D SU(2) Wilson remains `OPEN`.** No result here proves or refutes any actual 4D SU(2) Wilson statement, including the Clay mass gap.

---

## 7. Reproducibility

`checks.py` is pure Python 3 standard library, deterministic, reads no files; `checks.log` records **51 PASS / 0 FAIL** (~6.4 s). Sections:
- **S0:** Machin rational `pi` bracket (width `<=2e-50`); rational `sqrt(3)` bracket; `Omega_nz` bracket `(3.374903941761,3.374903941762)` from the inherited certified `Omega_1l` interval.
- **S1:** exact identities `W=e2`, `detG=det^2`, rank-one commuting cone, kernel `(e2,e3)` samples, `e1` vs `e1+7e2`, exact range check for `F_eps`.
- **S2:** exact rational Taylor `cos` enclosures (`cos(pi/2)=0`, `cos(2pi/5)=0.309016994...`, `cos(pi/10)=0.809016994...`); finite Fourier box `M=50` + rigorous tail bound; disjoint `U_1l` intervals at `d_A,d_B`; equal `|d|^2=1/4`; ordered `V_nz`.
- **S3:** exact fiber `H(0)` determinants `2` vs `650` (ratio `325`), lift sequence `1,325,3321,14365,41905`, curvature norm ratio `5`.
- **S4:** rational SO(3) rotations, commuting lift gauge identity, exact equal determinants; noncommuting lift equal `R_1^4`, differing plaquette traces `1491/625` vs `531/625`, differing exact determinants (ratio `1.211864...`).
- **S5:** finite-group orbit/tuple counts for `S_3, Q_8, D_8` at `k=2,3`.

Run: `python3 checks.py > checks.log`. No external code or data is imported.

---

## 8. Credits and scope of inputs

Inherited model, constants and definitions: the campaign's earlier toron/principal-box reports (exact `U_1l`/`V_nz` definitions, `Omega_1l` certified interval, `F_row`, grid range, ratio-5 illustration, K=84/K=210 Ritz background). The concurrent specialist proof report supplies the flat-chart lift-fiber/heat-kernel `a_2=-(16/3)W`, the no-`C^1` cusp theorem, and the independent `k=0` ratio `325`; this report cross-checks the `k=0` algebra and supplies distinct exact algebra and finite testbeds. No external 4D weak-coupling input, no unlicensed material, no external code; all computations use Python 3 stdlib only.

**Final labels:** `PROVED` for the invariant-ring kernel `(e2,e3)`, no polynomial/spectral extension, rational non-spectral witness, unconditional oscillation lower bound `Omega_nz`, exact fiber determinants/ratio `325`, exact finite-box lift testbed, exact finite-group orbit counts (TOY), and explicit `F_eps` range check. `PROVED-CONDITIONAL` for `F_row`/`F_eps` attaining minimal oscillation `Omega_nz` on the open Weyl-cell range. `OPEN` for the Weyl-cell range proof, nonperturbative Ad-invariant noncommuting determinant, principal holonomy reduction, and all actual 4D SU(2) Wilson statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
