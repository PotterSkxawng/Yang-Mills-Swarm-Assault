# Finite-box holonomy-quotient determinants, full finite-torus lift ratios, and finite-group signature kernels for the toron extension problem

**Date:** 2026-12-24

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below concerns a reduced constant-mode/finite-box adjoint lattice model, a flat-chart finite-torus spectral operator, or a finite-group toy. **Actual 4D SU(2) Wilson, `(B°)/(B_tun)`, `E`, the mass gap and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** canonical SO(3) extension uniqueness/obstruction and lift-dependent noncommuting one-loop determinants (computation/certification lane; interface to nonzero modes / principal-box effective action).
- **Opening exploited:** the preceding wave's accepted extension/lift report and its exact-computation companion left the *nonperturbative Ad-invariant determinant* leaf open: flat-chart lift dependence was shown for the lift-indexed Lie-algebra operator `P_A`, while the row-norm extension `F_row` is only a function of the three individual class angles; the companion supplied one `L=4, m=1` lattice Hessian and one `k=0` fiber ratio `325`. This report computes exact group-link determinants at `L=2` and `L=4`, full finite-torus spectral determinants for all Fourier modes at `L=1,2,4`, a same-individual-traces/different-relative-orientation witness, an individual-link inversion symmetry, and an extended finite-group orbit/signature census.
- **Claims and labels:**
  1. **`PROVED` (exact finite-box computation).** For the periodic `L^3` adjoint lattice operator `H_m(k) = (6+m)I - sum_i (e^{ik_i}R_i + e^{-ik_i}R_i^T)` with constant rational SO(3) links:
     - `L=4, m=1` commuting lift `Rz(a) -> Rz(a+pi)` leaves the determinant exactly equal (gauge transformation), and noncommuting `(Rz,Rx,I)` lift changes it by the exact rational `5214665125857285410390060094122708456020233409 / 4303010132973908868379526232116851010303978689 = 1.211864477...`;
     - new `L=2` exact values: commuting base determinant `50898931120352409237/5`, and the `L=2, m=1` noncommuting lift ratio is exactly `1` (the `L=2` box is blind to this lift shift even though the plaquette trace changes from `1491/625` to `531/625`);
     - the noncommuting lift ratio at `L=4` depends on the mass: `m=0: 1.854292500...`, `m=1: 1.211864477...`, `m=2: 1.090991972...`;
     - a new same-individual-traces witness `(Rz,Ry,I)` vs `(Rz,R2p,I)` with `R2p = Rx Ry Rx^T` has `tr(Rz)=tr(Ry)=tr(R2p)=11/5`, but `tr(Rz Ry)=39/25 != 399/625 = tr(Rz R2p)`, plaquette traces `1491/625 != 1083171/390625`, and determinants differing by exact rational ratio `1375950629271429349091001009/1540180019353083648681640625 = 0.893370003...` at `L=2` and `0.921834933...` at `L=4`. Hence a nonperturbative group-link determinant is a simultaneous-conjugacy-invariant polynomial on SO(3)^3 that depends on relative orientation, not only on the three individual holonomy angles.
  2. **`PROVED` (exact finite-box counterexample to an overgeneralization).** The statement "lift invariance holds for commuting holonomies and fails for noncommuting ones" is not a theorem about all finite boxes: at `L=2, m=1` the noncommuting lift ratio is exactly `1` despite a changed plaquette trace. Lift detection is box-size- and mass-dependent.
  3. **`PROVED` (exact finite-torus spectral computation).** For the flat-chart finite-torus operator `P_A = -sum_j (i p_j + ad_{A_j})^2` on a periodic `L^3` torus with `p_j = 2 pi n_j/L`, the exact determinant factorizes as `pi^{6 L^3} * (positive rational)`. For `A_1=(pi/2+2 pi k)e_3`, `A_2=(pi/2)e_1`, `A_3=0`: `L=1` reproduces the `k=0` fiber sequence `[2,650,6642,28730,83810]` and ratios `1,325,3321,14365,41905`; `L=2` ratios relative to `k=0` are the exact integers `242539230279937500`, `26496013212042750491052861`, `3193275146259900217478668992000`, `16645056520876510293978108045426625` for `k=1,2,3,4`; `L=4` ratios at `k=1..4` are positive rationals exceeding `10^122, 10^185, 10^226, 10^255` and differ from `L=2`; the `L=2` double-direction lift `(k_1,k_2)=(1,1)` gives ratio `12448423537862539489289015625` and the two single-direction lifts are equal. Thus the full finite-volume lift ratio is unbounded, volume-dependent, and not a regulator-independent number.
  4. **`PROVED` (exact finite-group census, TOY/testbed only).** For `S_3, Q_8, D_8, A_4, S_4, A_5` at `k=2,3` (A5 at `k=2`) the simultaneous-conjugation orbit counts reproduce the inherited `S_3, Q_8, D_8` table and extend it to `A_4, S_4, A_5`. New signature counts show that individual conjugacy classes fail to distinguish simultaneous orbits, even on the commuting locus: for every tested pair, `E = T - S > 0`, `E_comm > 0`, and `S_comm < C`. Explicit `S_3` witness: the commuting pairs `(c,c)` and `(c,c^2)` of a 3-cycle `c` have the same individual classes but are distinct simultaneous orbits.
  5. **`PROVED` (exact symmetry).** On an isotropic periodic box with constant links, the group-link determinant is invariant under each individual link inversion `R_i -> R_i^T` (`i=1,2,3`), hence on diagonal commuting links it is an even smooth function of each individual angle. Therefore no determinant of this class can equal the toron one-loop remainder `V_nz` across its Weyl wall (where the normal derivative `-pi/|d|` is nonzero, inherited); this is consistent with the no-`C^1` extension obstruction and shows the cusp is not repaired by passing to a group-link determinant.
  6. **`OPEN`.** A canonical nonperturbative 4D/continuum Ad-invariant noncommuting determinant; principal holonomy reduction; actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, mass gap and Clay.
- **Scope:** finite-dimensional `L=2,4` adjoint lattice models, a finite-torus flat-chart spectral operator (Lie-algebra lift indexed), and finite-group orbit tables. None is the 4D SU(2) Wilson Boltzmann measure or a 4D Hessian.
- **Key constants:** `Omega_nz in (3.374903941761, 3.374903941762)`; `k=0` fiber determinants `2, 650, 6642, 28730, 83810`; `k=0` ratio `325`; `L=4, m=1` noncommuting lift ratio `5214665125857285410390060094122708456020233409/4303010132973908868379526232116851010303978689 = 1.211864477...`; `L=2` same-traces ratio `1375950629271429349091001009/1540180019353083648681640625 = 0.893370003...`; `L=4` same-traces ratio `0.921834933...`; `L=2` flat-box exact ratios listed above.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**75 PASS / 0 FAIL**, ~6.6 s, pure Python 3 standard library, deterministic, reads no files).
- **One-line public summary:** Exact finite-box and finite-torus determinants show that holonomy-quotient lattice determinants depend on relative noncommuting orientation and regulator/volume, that finite-box lift detection is box- and mass-dependent, and that individual conjugacy classes do not determine simultaneous orbits even on the commuting locus.
- **Ledger status change:** the nonperturbative Ad-invariant determinant leaf moves from "no explicit object" to "explicit finite-box Ad-invariant determinants exist, are not functions of individual angles, are individually inversion-invariant (so cannot match the cusp), and are non-canonical (depend on `L` and `m`; `L=2` can be blind to a lift that `L=4` detects)"; the finite-group kernel/non-uniqueness evidence is extended; the finite-box lift-failure statement is qualified by an exact counterexample at `L=2`; actual 4D SU(2) Wilson remains `OPEN`.

---

## 1. Setting and definitions

Let `SO(3)` act on the adjoint color `R^3`. For constant rational links `R_1,R_2,R_3 in SO(3)` on a periodic `L^3` lattice, define the massive gauge-covariant lattice operator on `f: (Z/LZ)^3 -> R^3`

`(H_m f)(x) = (6+m)f(x) - sum_{i=1}^3 [ R_i f(x+e_i) + R_i^T f(x-e_i) ],`

with Fourier transform `k_i = 2 pi n_i/L`, `n_i in {0,...,L-1}` giving the exact `3x3` blocks

`H_m(k) = (6+m)I - sum_i ( e^{i k_i} R_i + e^{-i k_i} R_i^T ).`

Because the links are constant, `D_m^L(R_1,R_2,R_3) = prod_{k} det H_m(k)` is an exact rational number for rational links and rational phases (`L=2`: phases `±1`; `L=4`: phases `±1, ±i`). It is invariant under simultaneous conjugation `R_i -> Q R_i Q^T` and under lattice gauge transformations, and is polynomial in the entries of the `R_i`. This is a **nonperturbative** finite-box determinant built from group elements, unlike the flat-chart Lie-algebra lift-indexed operator `P_A` below.

For the flat-chart operator, put `A_1 = pi a_1 e_3`, `A_2 = pi a_2 e_1`, `A_3 = 0` and `ad_{A_j} B = 2 A_j x B`. On the periodic `L^3` torus,

`P_A = -sum_{j=1}^3 ( i p_j + ad_{A_j} )^2,  p_j = 2 pi n_j / L,`

`= pi^2 sum_{j=1}^3 ( q_j I - i M_j )^2` in the basis of `R^3`, where `q_j = 2 n_j/L` and `M_j = ad_{a_j e_j}/pi` is an exact rational `3x3` matrix. Hence

`det P_A^{(L)} = pi^{6 L^3} * Q_L(a_1,a_2),  Q_L in Q, Q_L > 0.`

The lift `A_1 -> A_1 + 2 pi k e_3` sends `a_1 -> a_1 + 2k`; the base point is `a_1=a_2=1/2` (so `H(0)=sum_j B_j^2` has `L=1` determinant `2 pi^6`, verifying `a_1=a_2=1/2` in our normalization).

---

## 2. Exact finite-box group-link determinants (`PROVED`, finite model)

All values below are exact `Fraction` arithmetic from `checks.py` S1.

### 2.1 Reproduction and new `L=2` values

Use rational rotations with `cos=3/5, sin=4/5`:

`Rz = Rz(a) = [[3/5,-4/5,0],[4/5,3/5,0],[0,0,1]]`, `Rx = Rx(a)`, `Ry = Ry(a)`, and `D = Rz(pi) = diag(-1,-1,1)`.

- **Commuting lift:** `(Rz(a), Rz(-a), I)` and `(D Rz(a), Rz(-a), I)`. The shift is the lattice gauge transformation `g(x)=D^{x_1}`. Exact determinants are equal at both `L=2` and `L=4`; at `L=2` the common value is `50898931120352409237/5 = 1.0179786224070481847...e16`.
- **Noncommuting lift:** `(Rz(a), Rx(a), I)` and `(D Rz(a), Rx(a), I)`. The plaquette traces are `1491/625` and `531/625`, so the configurations are not gauge equivalent.
  - `L=2, m=1`: determinant ratio `= 1/1` exactly (both determinants equal `12253542732378911542.474555...`). This is a new exact **coarse-box blindness**: even though the plaquette trace changes, the `L=2` Hessian determinant is invariant under this lift shift.
  - `L=4, m=1`: base determinant `1.0532288178440429...e165`, shifted `1.2763705908736534...e165`, exact ratio
    `5214665125857285410390060094122708456020233409 / 4303010132973908868379526232116851010303978689 = 1.211864477356...`,
    reproducing the inherited `1.211864...` testbed value exactly as a rational number.
- **Mass dependence at `L=4`:** ratio `= 1.854292500...` (`m=0`), `1.211864477...` (`m=1`), `1.090991972...` (`m=2`). The ratio is not a regulator-independent number of the link configuration; it depends on the arbitrary mass parameter.

### 2.2 Same-individual-traces, different-relative-orientation witness (`PROVED`)

Let `R2p = Rx Ry Rx^T` (exact rational SO(3)). Then:

- `tr(Rz) = tr(Ry) = tr(R2p) = 11/5`, so `Rz, Ry, R2p` have identical individual rotation angle `a`, `cos a = 3/5`;
- `tr(Rz Ry) = 39/25 = 1.56`, whereas `tr(Rz R2p) = 399/625 = 0.6384`, so the triples `(Rz,Ry,I)` and `(Rz,R2p,I)` are not simultaneously conjugate;
- plaquette traces are `1491/625` and `1083171/390625`, also distinct.

Exact determinant ratios `D(Rz,R2p,I) / D(Rz,Ry,I)`:

- `L=2, m=1`: `1375950629271429349091001009 / 1540180019353083648681640625 = 0.893370003494...`;
- `L=4, m=1`: `0.921834933204...` (exact rational printed in `checks.log`).

**Consequence.** `D_m^L` is a simultaneous-SO(3)-conjugation-invariant polynomial function on `SO(3)^3` (a compact holonomy-quotient object). It is **not** a function of the three individual holonomy angles: triples with equal individual traces (equal individual class angles) have different determinants when their relative orientation changes. Therefore a nonperturbative Ad-invariant determinant generally carries noncommuting relative-orientation data (traces of products, plaquette invariants), and the individual-angle extension `F_row` is only one special class of Ad-invariant extensions, not a universal form forced by symmetry. This is an exact finite-box witness; it does not assert an actual 4D Wilson determinant.

---

## 3. Full finite-torus flat-chart spectral determinant (`PROVED`, exact model computation)

`checks.py` S2 evaluates `Q_L(a_1,a_2)` exactly over all `L^3` Fourier blocks for `L=1,2,4`, with `a_1=1/2+2k`, `a_2=1/2`, `k=0..4`.

- **`L=1`** (single zero-momentum block): `det/pi^6` values `2, 650, 6642, 28730, 83810`; ratios `1, 325, 3321, 14365, 41905`. This independently reproduces the `k=0` fiber sequence and ratio `325` from the earlier flat-chart algebra.
- **`L=2`** (8 Fourier modes): `Q_2 = det P_A^{(2)}/pi^{48}` is a positive integer for `k=0..4`. Ratios relative to `k=0` are exact integers:

  | lift `k` | exact ratio `Q_2(k)/Q_2(0)` | decimal |
  |---:|---|---|
  | 1 | `242539230279937500` | `2.4253923028e17` |
  | 2 | `26496013212042750491052861` | `2.6496013212e25` |
  | 3 | `3193275146259900217478668992000` | `3.1932751463e30` |
  | 4 | `16645056520876510293978108045426625` | `1.6645056521e34` |

  The double-direction lift `(k_1,k_2)=(1,1)` gives exact ratio `12448423537862539489289015625` (`1.2448423538e28`), strictly above either single-direction lift; the two single-direction lifts `(1,0)` and `(0,1)` have equal determinants, as expected from spatial-color coordinate symmetry on the isotropic box.
- **`L=4`** (64 Fourier modes): `Q_4` is a positive rational with non-1 denominator; ratios relative to `k=0` are exact positive rationals approximately `1.1545e122` (`k=1`), `6.7773e185` (`k=2`), `2.3317e226` (`k=3`), `1.1555e256` (`k=4`), strictly increasing and different from the `L=2` ratios.

**Consequence.** The full finite-volume flat-chart determinant (not just the `k=0` mode or a single local heat coefficient) is lift-dependent: changing `A_1 -> A_1 + 2 pi k e_3` at fixed holonomy multiplies the determinant by an unbounded, positive, volume-dependent rational factor. There is no lift-independent finite-volume determinant value for the flat-chart constant-connection operator; any renormalized continuum statement needs a lift/scheme prescription. This is a Lie-algebra spectral model, not a gauge-invariant finite-box determinant.

---

## 4. Inversion symmetry and evenness (`PROVED`, exact symmetry)

For constant links on an isotropic periodic box, `H_m(k)` with a single link replaced by its transpose satisfies

`H_m(k_1,...,k_i,...; R_i^T) = H_m(-k_1,...,-k_i,...; R_i)` (equivalently the complex conjugate/transpose relation), and the product over all `k` is invariant under the momentum relabeling `k_i -> -k_i`. `checks.py` S4 confirms exactly at `L=2,4`:

- `D_m^L(...,R_i^T,...) = D_m^L(...,R_i,...)` for `i=1,2` (and by symmetry any single link);
- on diagonal commuting links `(Rz(a),Rz(b),I)`, all four individual sign choices `(±a,±b)` have exactly equal determinants.

Consequently this finite-box determinant is smooth in each individual commuting angle and even at the Weyl wall. Since the inherited toron remainder `V_nz` has nonzero normal derivative `-pi/|d|` at the Weyl wall, no determinant of this group-link Hessian class can extend `V_nz` smoothly; the cusp obstruction is not an artifact of flat-chart coordinates. Individual-link inversion invariance also shows this determinant does not distinguish `g_i` from `g_i^{-1}` separately on commuting links; its noncommuting relative-orientation dependence (Section 2.2) is the only place the full simultaneous conjugacy class enters.

---

## 5. Finite-group orbit and individual-class signature census (`PROVED`, finite toys)

For a finite group `G`, simultaneous conjugation acts on `G^k`; let `T` be the number of orbits, `C` the number of commuting orbits, `K=T-C` the number of noncommuting orbits (dimension of invariant functions vanishing on the commuting locus). Let `S` be the number of distinct multisets of individual conjugacy classes realized by orbits, `E=T-S` the excess of simultaneous orbits over individual-class signatures, and `M` the maximum number of simultaneous orbits sharing one signature. Subscript `c` denotes the same statistics restricted to commuting orbits. Exact group-table enumeration (`checks.py` S3) gives:

| group | order | k | T | C | K | commuting tuples / total | S | E | M | S_c | E_c | M_c |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| S3 | 6 | 2 | 11 | 8 | 3 | 18/36 | 6 | 5 | 2 | 5 | 3 | 2 |
| S3 | 6 | 3 | 49 | 21 | 28 | 48/216 | 10 | 39 | 9 | 7 | 14 | 6 |
| Q8 | 8 | 2 | 28 | 22 | 6 | 40/64 | 15 | 13 | 2 | 12 | 10 | 2 |
| Q8 | 8 | 3 | 176 | 92 | 84 | 176/512 | 35 | 141 | 12 | 22 | 70 | 6 |
| D8 | 8 | 2 | 28 | 22 | 6 | 40/64 | 15 | 13 | 2 | 12 | 10 | 2 |
| D8 | 8 | 3 | 176 | 92 | 84 | 176/512 | 35 | 141 | 12 | 22 | 70 | 6 |
| A4 | 12 | 2 | 22 | 14 | 8 | 48/144 | 10 | 12 | 4 | 8 | 6 | 3 |
| A4 | 12 | 3 | 178 | 48 | 130 | 168/1728 | 20 | 158 | 24 | 13 | 35 | 9 |
| S4 | 24 | 2 | 43 | 21 | 22 | 120/576 | 15 | 28 | 4 | 11 | 10 | 2 |
| S4 | 24 | 3 | 681 | 84 | 597 | 504/13824 | 35 | 646 | 72 | 19 | 65 | 6 |
| A5 | 60 | 2 | 77 | 22 | 55 | 300/3600 | 15 | 62 | 10 | 10 | 12 | 4 |

Checks:

- all `S_3, Q_8, D_8` total/commuting/noncommuting orbit counts and commuting-tuple counts reproduce the inherited table exactly;
- `K>0` for every row: noncommuting invariant directions exist;
- `E>0`, `E_comm>0`, `S_comm<C` for every row: individual conjugacy-class data fail to distinguish simultaneous-conjugacy orbits, even among commuting tuples;
- explicit `S_3` witness: with `c=(0,1,2)` a 3-cycle, the commuting pairs `(c,c)` and `(c,c^2)` have `c` and `c^2` in the same individual conjugacy class, but are distinct simultaneous-conjugacy orbits.

**Scope note.** These are finite-group toys/testbeds, not 4D SU(2) Wilson gauge theory. They certify structurally that a "commuting torus parameterized by individual class angles" is a symmetry-reduced slice with extra individual-inversion identification, not the full commuting locus of the simultaneous conjugation quotient; individual angle data alone do not determine a simultaneous conjugacy class.

---

## 6. Scope audit and flags

1. **No toy-to-Wilson upgrade.** `D_m^L` is a 3D periodic adjoint lattice Hessian with constant rational links, mass `m`, and box size `L=2,4`. It is not a 4D SU(2) Yang-Mills Hessian, not a Wilson expectation, and not a continuum determinant. The flat-chart `P_A^{(L)}` is a Lie-algebra spectral model on a finite torus, not a gauge-invariant lattice operator. Finite-group tables are toys. No statement here proves or refutes any actual 4D SU(2) Wilson statement, `(B°)`, `(B_tun)`, `E`, mass gap or Clay problem.
2. **Qualification of the inherited finite-box lift statement.** The `L=4, m=1` noncommuting lift ratio `1.211864...` is confirmed exactly as a rational number. It must not be quoted as "noncommuting finite-box determinants always fail lift invariance": at `L=2, m=1` the same lift gives determinant ratio exactly `1` although the gauge-invariant plaquette trace changes (`1491/625` to `531/625`). The determinant ratio also changes with mass `m=0,1,2` at `L=4`. The correct general statement is regulator/box dependent detection, with `L=4, m=1` giving a nonzero ratio.
3. **"Function of the holonomy angles" needs a quotient specification.** `F_row` remains a continuous Ad-invariant function on the compact quotient depending only on the three individual class angles, so the earlier scope clarification that an Ad-invariant extension can exist is not refuted. The new exact witness shows a genuine group-link determinant on `SO(3)^3` is not determined by those individual angles alone: equal individual traces can give different determinants when relative orientation changes. Additionally the finite-group census shows individual class data fail to determine simultaneous orbits even on the commuting locus. Thus "the commuting torus" in the reduced model is an individually folded slice, not the entire commuting locus of `SO(3)^3/Ad`.
4. **Nonperturbative Ad-invariant determinant leaf.** It is partially answered at the finite-box level: explicit polynomial Ad-invariant group-link determinants exist and are computable exactly, but they are non-canonical (depend on `L`, `m`, discretization; individually inversion-invariant; cannot match the Weyl-wall cusp). A canonical continuum or 4D nonperturbative determinant remains `OPEN`.
5. **Full finite-volume lift dependence.** The exact `L=2,4` full-torus ratios upgrade the `k=0` ratio `325` and the local heat coefficient `a_2=-(16/3)W` to the whole finite determinant; the ratio grows unboundedly and is volume-dependent. No local finite counterterm analysis is needed for this finite-volume statement, and no canonical lift-independent value exists for the flat-chart operator.

---

## 7. Reproducibility

`checks.py` uses only Python 3 standard library (`math`, `fractions`, `itertools`, `time`), is deterministic, reads no files, and runs in about 6.6 s. `checks.log` records **75 PASS / 0 FAIL**. Sections:

- **S0:** rational `pi` and `sqrt(3)` brackets; inherited `Omega_1l` interval gives `Omega_nz in (3.374903941761, 3.374903941762)`; exact `k=0` fiber determinants `[2,650,6642,28730,83810]`, ratio `325`, sequence `[1,325,3321,14365,41905]`; `W(A)/pi^4` and `a_2/pi^4` ratios `25`.
- **S1:** exact rational SO(3) links; `L=2,4` commuting lift invariance; exact noncommuting lift values/ratios (including `L=2` blindness and exact `L=4` rational ratio); mass dependence `m=0,1,2`; same-individual-traces witness with exact traces, pair traces, plaquette traces, and exact determinant ratios at `L=2,4`.
- **S2:** exact full finite-torus flat-chart determinants `Q_L(a_1,a_2)` for `L=1,2,4`, lift `k=0..4`, exact integer `L=2` ratios, `L=4` rational ratios, double-direction lift check.
- **S3:** finite-group orbit/signature census for `S_3, Q_8, D_8, A_4, S_4, A_5` with exact `T,C,K,S,E,M` and commuting-subset counts; explicit `S_3` commuting witness.
- **S4:** exact individual-link inversion symmetry and commuting diagonal evenness checks at `L=2,4`.

Run: `python3 checks.py > checks.log`.

---

## 8. Credits and scope of inputs

Inherited model, definitions and constants: earlier toron/principal-box reports in this campaign (certified `Omega_1l` interval, flat-chart lift-fiber and `a_2=-(16/3)W` algebra, `k=0` ratio `325`, `L=4, m=1` lattice testbed, `S_3/Q_8/D_8` orbit counts, `F_row` extension context). This report independently revises/cross-checks the exact finite-box values, extends the box sizes and finite-group census, and adds the same-individual-traces witness and full finite-torus determinant. No external code, no third-party packages, no unlicensed material; all checks use Python 3 standard library only.

**Final labels:** `PROVED` for the exact `L=2,4` group-link determinant values/identities, same-individual-traces witness and relative-orientation dependence, `L=2` coarse-box lift blindness and mass dependence, full finite-torus flat-chart lift ratios and volume dependence, individual-link inversion symmetry and commuting evenness, and the finite-group census/signature facts (TOY/testbed scope). `OPEN` for the canonical 4D/continuum nonperturbative Ad-invariant determinant, principal holonomy reduction, and all actual 4D SU(2) Wilson statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
